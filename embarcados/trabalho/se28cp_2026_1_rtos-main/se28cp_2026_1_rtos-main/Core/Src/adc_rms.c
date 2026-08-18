/*
 * adc_rms.c
 *
 * Task HARD REALTIME: leitura de ADC1 via DMA + cálculo de valor RMS.
 *
 * Disciplina : SE28CP — Sistemas Embarcados
 * Hardware   : STM32G474RE (Nucleo-64), ADC1 canal IN1 (PA0)
 * RTOS       : FreeRTOS via CMSIS-OS v1
 *
 * Visão geral do fluxo:
 *   TIM6 (1kHz, TRGO=Update) ──dispara──► ADC1 ──DMA──► adc_buf[]
 *                                                            │
 *                                           ISR HalfCplt / ConvCplt
 *                                                            │
 *                                              xSemaphoreGiveFromISR
 *                                                            │
 *                                                    task_adc_rms
 *                                                     (calcula RMS)
 *                                                            │
 *                                              adc_rms_value (mutex)
 *                                                            │
 *                                              adc_rms_get() ◄── outras tasks
 */

#include "main.h"       /* hadc1, htim6, UNUSED(), tipos HAL              */
#include "cmsis_os.h"   /* FreeRTOS via CMSIS-OS (SemaphoreHandle_t, etc) */
#include "adc_rms.h"
#include <math.h>       /* sqrtf()                                         */

/* -------------------------------------------------------------------------
 * Constantes de configuração
 * ------------------------------------------------------------------------- */

/*
 * ADC_JANELA: número de amostras por janela de cálculo RMS.
 *
 * Por que 100?
 *   - A 1kHz de taxa de amostragem, 100 amostras = 100 ms de janela temporal.
 *   - 100 ms é suficiente para capturar sinais de vibração / áudio / tensão AC
 *     (ex.: 60 Hz → 6 ciclos completos por janela = média estatisticamente
 *     estável), sem latência excessiva no resultado.
 *   - O custo computacional é baixo: 100 MACs float + 1 VSQRT (FPU hardware)
 *     em menos de 1 µs total no Cortex-M4 @ 170 MHz.
 */
#define ADC_JANELA  100U

/*
 * Tensão de referência e resolução do ADC para conversão em Volts.
 * ADC1 configurado em 12 bits (0–4095), referência interna 3,3 V.
 */
#define ADC_VREF    3.3f
#define ADC_MAXVAL  4095.0f

/* -------------------------------------------------------------------------
 * Buffer DMA — double buffer (ping-pong)
 *
 * Por que buffer duplo (2 × ADC_JANELA)?
 *   O DMA opera em modo CIRCULAR: ao chegar ao fim do buffer, reinicia do
 *   início automaticamente. Se usarmos um buffer único de ADC_JANELA amostras,
 *   assim que ConvCpltCallback dispara o DMA já está sobrescrevendo adc_buf[0]
 *   enquanto a task tenta lê-lo — race condition inevitável.
 *
 *   Com buffer duplo (200 posições):
 *     • DMA preenche posições   0–99  → HalfCpltCallback → task lê   0–99
 *       enquanto DMA preenche 100–199 (sem conflito)
 *     • DMA preenche posições 100–199 → ConvCpltCallback  → task lê 100–199
 *       enquanto DMA preenche   0–99  (sem conflito)
 *
 *   Resultado: zero cópia de dados, zero race condition, zero risco de overrun.
 * ------------------------------------------------------------------------- */
static uint16_t adc_buf[ADC_JANELA * 2U];

/* -------------------------------------------------------------------------
 * Handle da própria task — necessário para vTaskSuspend / vTaskResume
 *
 * Capturado com xTaskGetCurrentTaskHandle() no início de task_adc_rms,
 * antes do loop principal. Usado por adc_rms_pause() e adc_rms_resume()
 * chamados de keyboard_task (prioridade 3 < 7 desta task).
 * ------------------------------------------------------------------------- */
static TaskHandle_t adc_task_handle = NULL;

/* -------------------------------------------------------------------------
 * Objetos IPC (Inter-Process Communication)
 * ------------------------------------------------------------------------- */

/*
 * adc_sem — semáforo BINÁRIO sinalizado pela ISR do DMA.
 *
 * Por que semáforo binário e não fila?
 *   - A task não precisa receber dados pela sincronização — o dado já está em
 *     adc_buf[], endereçado por adc_half. O semáforo é puro sinal de "evento
 *     ocorreu", que é exatamente o caso de uso de semáforo binário.
 *   - Semáforo binário tem overhead menor que fila e é safe para uso em ISR
 *     via xSemaphoreGiveFromISR.
 *   - Mesmo se a ISR disparar duas vezes antes de a task acordar (improvável
 *     com prioridade 7), o semáforo binário coalece os dois sinais em um — a
 *     task processa adc_half mais recente, perdendo no máximo uma janela de
 *     100 ms. Aceitável.
 */
static SemaphoreHandle_t adc_sem = NULL;

/*
 * adc_mutex_rms — mutex que protege adc_rms_value.
 *
 * Por que mutex e não desabilitar interrupções?
 *   adc_rms_value é lida por outras tasks (ex.: shell), não por ISRs.
 *   Mutex é o mecanismo correto para exclusão mútua entre tasks. Desabilitar
 *   interrupções seria excessivo e quebraria o determinismo do sistema.
 */
static SemaphoreHandle_t adc_mutex_rms = NULL;

/* -------------------------------------------------------------------------
 * Variáveis compartilhadas
 * ------------------------------------------------------------------------- */

/* Último RMS calculado em Volts — acesso via adc_rms_get() */
static volatile float adc_rms_value = 0.0f;

/*
 * adc_half — indica qual metade do buffer está pronta para leitura.
 *   0 → primeira metade (posições   0 a ADC_JANELA-1) — sinalizada por HalfCplt
 *   1 → segunda metade  (posições ADC_JANELA a 2*ADC_JANELA-1) — por ConvCplt
 *
 * Escrita somente pela ISR, lida somente pela task após acordar do semáforo.
 * A operação xSemaphoreTake inclui barreira de memória (DSB/ISB) no ARM,
 * garantindo que a task leia o valor atualizado pela ISR. 'volatile' reforça
 * que o compilador não pode cachear esse valor em registrador.
 */
static volatile uint8_t adc_half = 0U;

/* =========================================================================
 * CALLBACKS DO DMA — executados em contexto de INTERRUPÇÃO
 *
 * Regra de ouro de ISR: código mínimo, sem bloqueio, sem operações lentas.
 * Toda a lógica de processamento fica na task_adc_rms.
 * ========================================================================= */

/*
 * HAL_ADC_ConvHalfCpltCallback
 *
 * Chamado pelo DMA quando a PRIMEIRA metade do buffer (0–99) foi preenchida.
 * Neste instante o DMA já começou a preencher a segunda metade (100–199),
 * portanto a primeira metade é segura para leitura pela task.
 */
void HAL_ADC_ConvHalfCpltCallback(ADC_HandleTypeDef *hadc)
{
	UNUSED(hadc);
	BaseType_t pxHigherPriorityTaskWoken = pdFALSE;

	adc_half = 0U;  /* sinaliza: processar primeira metade */
	xSemaphoreGiveFromISR(adc_sem, &pxHigherPriorityTaskWoken);
	portYIELD_FROM_ISR(pxHigherPriorityTaskWoken);
}

/*
 * HAL_ADC_ConvCpltCallback
 *
 * Chamado pelo DMA quando a SEGUNDA metade do buffer (100–199) foi preenchida.
 * O DMA entra em modo circular e reinicia do índice 0, portanto a segunda
 * metade é segura para leitura pela task.
 *
 * ───────────────────────────────────────────────────────────────────────────
 * POR QUE O DISPARO É POR HARDWARE (TIM6) E NÃO POR SOFTWARE?
 *
 * Esta é uma tarefa HARD REALTIME: a taxa de amostragem DEVE ser determinística
 * e independente do escalonador do RTOS.
 *
 * Se usássemos vTaskDelay(1) na task para amostrar a cada 1ms:
 *   - O tick do FreeRTOS tem resolução de 1ms (configTICK_RATE_HZ=1000), mas
 *     a task pode ser preemptada por outra task de mesma ou maior prioridade.
 *   - Jitter típico de vTaskDelay: ±1 tick (±1ms) — inaceitável para RMS.
 *   - Drift acumulado causaria aliasing no cálculo espectral.
 *
 * Com TIM6 (Prescaler=169, Period=999, clock=170MHz):
 *   f_tick = 170.000.000 / (170 × 1000) = 1.000,00 Hz exatos
 *   O Update Event é gerado por hardware, independente do estado do software.
 *   O ADC é gatilhado diretamente pelo TRGO do TIM6 — latência constante e
 *   determinística, da ordem de nanosegundos (tempo de setup do ADC).
 *
 * A task acorda SOMENTE quando o DMA sinaliza o semáforo — sem polling,
 * sem busy-wait — e o FreeRTOS garante que ela preempta qualquer task de
 * prioridade inferior imediatamente após o portYIELD_FROM_ISR.
 * ───────────────────────────────────────────────────────────────────────────
 */
void HAL_ADC_ConvCpltCallback(ADC_HandleTypeDef *hadc)
{
	UNUSED(hadc);
	BaseType_t pxHigherPriorityTaskWoken = pdFALSE;

	adc_half = 1U;  /* sinaliza: processar segunda metade */
	xSemaphoreGiveFromISR(adc_sem, &pxHigherPriorityTaskWoken);
	portYIELD_FROM_ISR(pxHigherPriorityTaskWoken);
}

/* =========================================================================
 * API PÚBLICA
 * ========================================================================= */

/*
 * adc_rms_get — leitura thread-safe do valor RMS
 *
 * Retorna o último valor RMS calculado em Volts.
 * Usa mutex para garantir leitura atômica de um float de 32 bits
 * (em ARM Cortex-M4 a leitura de float alinhado é atômica em hardware,
 * mas o mutex deixa a intenção explícita e permite futuras extensões
 * onde múltiplos campos possam ser atualizados juntos).
 */
float adc_rms_get(void)
{
	float val = 0.0f;
	if (xSemaphoreTake(adc_mutex_rms, portMAX_DELAY) == pdTRUE) {
		val = adc_rms_value;
		xSemaphoreGive(adc_mutex_rms);
	}
	return val;
}

/* =========================================================================
 * TASK HARD REALTIME
 * ========================================================================= */

/*
 * task_adc_rms
 *
 * Prioridade: 7 (a mais alta do sistema).
 *
 * Por que prioridade 7?
 *   Hard realtime exige que a task processe cada janela de 100 ms antes que
 *   o DMA comece a sobrescrever a mesma metade do buffer na próxima volta.
 *   Com prioridade 7, esta task preempta imediatamente qualquer outra task do
 *   sistema (led=6, uart_rx=4, uart_task=3, keyboard=3, defaultTask=3,
 *   sobra_cpu=1) assim que o semáforo é dado pela ISR.
 *
 *   Na prática, com janela de 100ms e cálculo que leva < 10 µs, há margem
 *   ampla — mas a alta prioridade é correta por definição: hard realtime
 *   deve ter prioridade acima de qualquer soft realtime.
 *
 * Stack: 256 words (1024 bytes).
 *   O buffer adc_buf[] é estático (não está na stack). A task usa apenas
 *   variáveis locais simples (float, uint8_t, ponteiro, contador) —
 *   256 words é conservadoramente confortável.
 */
/* =========================================================================
 * API DE CONTROLE — pausa e retomada do processamento RMS
 * ========================================================================= */

/*
 * adc_rms_pause — suspende task_adc_rms via vTaskSuspend
 *
 * Por que vTaskSuspend é seguro aqui (e não causa deadlock)?
 *
 * task_adc_rms (prio 7) passa >99% do tempo bloqueada em
 * xSemaphoreTake(adc_sem, portMAX_DELAY). O único momento em que ela
 * segura adc_mutex_rms é durante uma escrita de float (~1 instrução)
 * imediatamente antes de xSemaphoreGive(adc_mutex_rms).
 *
 * adc_rms_pause() é chamada por keyboard_task (prio 3). O escalonador
 * FreeRTOS preemptivo garante: uma task de prioridade 3 só recebe a CPU
 * quando todas as tasks de prioridade > 3 estão no estado Blocked ou
 * Suspended. Portanto, no instante em que keyboard_task executa
 * vTaskSuspend(), task_adc_rms está SEMPRE bloqueada em adc_sem —
 * nunca segurando adc_mutex_rms. Deadlock é impossível por arquitetura.
 */
void adc_rms_pause(void)
{
	if (adc_task_handle != NULL) {
		vTaskSuspend(adc_task_handle);
	}
}

/*
 * adc_rms_resume — retoma task_adc_rms via vTaskResume
 *
 * A task volta imediatamente ao estado Blocked em xSemaphoreTake(adc_sem)
 * e retoma o processamento na próxima janela de DMA (≤ 100ms).
 */
void adc_rms_resume(void)
{
	if (adc_task_handle != NULL) {
		vTaskResume(adc_task_handle);
	}
}

/* =========================================================================
 * TASK HARD REALTIME
 * ========================================================================= */

void task_adc_rms(void *arg)
{
	(void)arg;

	/* -----------------------------------------------------------------
	 * Inicialização — executada uma única vez antes do loop principal
	 * ----------------------------------------------------------------- */

	/*
	 * Captura o handle da própria task para uso em adc_rms_pause/resume.
	 * Deve ser a primeira instrução antes de qualquer outro código de init,
	 * pois adc_rms_pause() pode ser chamada assim que o scheduler inicia.
	 */
	adc_task_handle = xTaskGetCurrentTaskHandle();

	/* Cria os objetos IPC desta task */
	adc_sem       = xSemaphoreCreateBinary();
	adc_mutex_rms = xSemaphoreCreateMutex();

	/* Calibração do ADC — recomendada pela ST para STM32G4 antes do
	 * primeiro uso; elimina offset de até ±2 LSB causado por variações
	 * de processo. Deve ser chamada com o ADC desligado (antes de Start).
	 * Nota: no STM32G4 a função é HAL_ADCEx_Calibration_Start (não _Run,
	 * que existe em outras famílias como H7). */
	HAL_ADCEx_Calibration_Start(&hadc1, ADC_SINGLE_ENDED);

	/* Inicia o TIM6 em modo base (sem interrupção de timer — não queremos
	 * HAL_TIM_PeriodElapsedCallback para TIM6, apenas o TRGO para o ADC). */
	HAL_TIM_Base_Start(&htim6);

	/*
	 * Inicia o ADC em modo DMA circular.
	 *   - hadc1: handle do ADC1 (configurado no CubeMX com trigger=TIM6_TRGO)
	 *   - adc_buf: buffer destino das amostras DMA
	 *   - ADC_JANELA * 2: tamanho total do buffer (double buffer)
	 *
	 * A partir daqui o hardware opera de forma totalmente autônoma:
	 *   TIM6 Update Event → dispara ADC → DMA copia resultado → repete
	 * Nenhuma intervenção de software é necessária para cada amostra.
	 */
	HAL_ADC_Start_DMA(&hadc1, (uint32_t *)adc_buf, ADC_JANELA * 2U);

	/* -----------------------------------------------------------------
	 * Loop principal — processamento de cada janela RMS
	 * ----------------------------------------------------------------- */
	while (1) {
		/*
		 * Aguarda sinal da ISR do DMA — BLOQUEANTE, sem polling.
		 * A task permanece em estado "Blocked" (não consome CPU) até
		 * que HalfCpltCallback ou ConvCpltCallback dê o semáforo.
		 */
		xSemaphoreTake(adc_sem, portMAX_DELAY);

		/*
		 * Lê adc_half uma única vez após acordar.
		 * Isso é seguro porque a ISR só modifica adc_half ANTES de dar
		 * o semáforo, e xSemaphoreTake inclui barreira de memória ARM
		 * (garante que lemos o valor mais recente, não um valor cacheado).
		 */
		uint8_t  half = adc_half;
		uint16_t *p   = &adc_buf[(half == 0U) ? 0U : ADC_JANELA];

		/* ---------------------------------------------------------
		 * Cálculo do RMS:
		 *   RMS = sqrt( (1/N) * Σ(xi²) )
		 *
		 * O Cortex-M4 possui FPU (Floating Point Unit) com instrução
		 * VSQRT.F32 — sqrtf() é executada em hardware em ~14 ciclos,
		 * sem chamar biblioteca de software.
		 * --------------------------------------------------------- */
		float soma = 0.0f;
		for (uint32_t i = 0U; i < ADC_JANELA; i++) {
			float amostra = (float)p[i];
			soma += amostra * amostra;
		}
		float rms_raw    = sqrtf(soma / (float)ADC_JANELA);
		float rms_volts  = rms_raw * (ADC_VREF / ADC_MAXVAL);

		/* Atualiza o valor global protegido por mutex */
		if (xSemaphoreTake(adc_mutex_rms, portMAX_DELAY) == pdTRUE) {
			adc_rms_value = rms_volts;
			xSemaphoreGive(adc_mutex_rms);
		}
	}
}
