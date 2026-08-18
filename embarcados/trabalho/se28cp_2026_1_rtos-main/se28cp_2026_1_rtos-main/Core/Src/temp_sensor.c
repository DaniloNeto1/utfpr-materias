/*
 * temp_sensor.c
 *
 * Task SOFT REALTIME: leitura periódica da temperatura interna do STM32G474
 * via ADC5 (canal TEMPSENSOR_ADC5), sem nenhum componente externo.
 *
 * Disciplina : SE28CP — Sistemas Embarcados
 * Hardware   : STM32G474RE (Nucleo-64), ADC5 canal interno (sensor de temp.)
 * RTOS       : FreeRTOS via CMSIS-OS v1
 *
 * Visão geral do fluxo:
 *   [vTaskDelay 2s] ──acorda──► HAL_ADC_Start (software trigger)
 *                                      │
 *                               HAL_ADC_PollForConversion (~6 µs)
 *                                      │
 *                               HAL_ADC_GetValue → leitura bruta (12 bits)
 *                                      │
 *                        __HAL_ADC_CALC_TEMPERATURE (interpolação linear)
 *                                      │
 *                              temp_value (mutex) ◄── temp_get() / shell
 *                                      │
 *                               [vTaskDelay 2s] → repete
 *
 * Por que ADC5 e não ADC1?
 *   ADC1 já está em uso com DMA circular a 1kHz (task_adc_rms). Adicionar
 *   o sensor de temperatura ao ADC1 exigiria reconfigurar o sequenciador
 *   para múltiplos canais, expandir o double buffer e alterar a lógica já
 *   validada de adc_rms.c. O sensor de temperatura também está disponível
 *   no ADC5 (ADC_CHANNEL_TEMPSENSOR_ADC5), que é uma instância inteiramente
 *   independente — sem impacto no ADC1 e na task hard realtime.
 */

#include "main.h"       /* hadc5 (extern), tipos HAL                          */
#include "cmsis_os.h"   /* FreeRTOS via CMSIS-OS (SemaphoreHandle_t, etc.)    */
#include "temp_sensor.h"

/* -------------------------------------------------------------------------
 * Constante de referência analógica
 *
 * TEMP_VREF_MV: tensão Vref+ do ADC5 em milivolts.
 *
 * O sistema opera com Vref+ = 3,3 V. A calibração de fábrica foi gravada
 * com Vref = 3,0 V (TEMPSENSOR_CAL_VREFANALOG = 3000). A macro
 * __HAL_ADC_CALC_TEMPERATURE() recebe o Vref real em mV e normaliza a
 * leitura bruta para a escala da calibração antes de interpolar — por isso
 * passamos 3300 e não 3000. Sem essa normalização, o resultado seria ~10%
 * abaixo do valor correto (subestimaria a temperatura).
 * ------------------------------------------------------------------------- */
#define TEMP_VREF_MV  3300UL

/* -------------------------------------------------------------------------
 * Objetos IPC
 * ------------------------------------------------------------------------- */

/*
 * temp_mutex — mutex que protege temp_value.
 *
 * Mesmo padrão de adc_mutex_rms em adc_rms.c: temp_value é lida pela task
 * shell e escrita por task_temp — exclusão mútua entre tasks, nunca entre
 * task e ISR. Mutex é o mecanismo correto; desabilitar interrupções seria
 * desproporcional e prejudicaria o jitter do sistema.
 */
static SemaphoreHandle_t temp_mutex = NULL;

/* -------------------------------------------------------------------------
 * Variável compartilhada
 * ------------------------------------------------------------------------- */

/* Última temperatura medida em graus Celsius — acesso via temp_get() */
static volatile int32_t temp_value = 0;

/* =========================================================================
 * API PÚBLICA
 * ========================================================================= */

/*
 * temp_get — leitura thread-safe da temperatura atual
 *
 * Retorna o último valor medido. Usa mutex para garantir leitura atômica —
 * mesmo padrão de adc_rms_get(). Retorna 0 antes da primeira leitura
 * (primeiros 2 segundos após o scheduler iniciar).
 */
int32_t temp_get(void)
{
    int32_t val = 0;
    if (xSemaphoreTake(temp_mutex, portMAX_DELAY) == pdTRUE) {
        val = temp_value;
        xSemaphoreGive(temp_mutex);
    }
    return val;
}

/* =========================================================================
 * TASK SOFT REALTIME
 * ========================================================================= */

/*
 * task_temp
 *
 * Prioridade: 2 (mesma do Timer Service do FreeRTOS — "Tmr Svc").
 *
 * Por que prioridade 2?
 *   A temperatura interna é uma medição de background — sem deadline
 *   perceptível ao usuário e sem consequência funcional se atrasar alguns
 *   milissegundos. Deve ficar abaixo de TODAS as tasks interativas:
 *     - task_adc_rms (7): hard realtime, nunca pode ser preemptada
 *     - led_task     (6): feedback visual, latência perceptível ao olho
 *     - uart_rx/shell(4): resposta ao usuário, latência perceptível
 *     - keyboard_task(3): resposta ao botão, latência perceptível
 *     - defaultTask  (3): idle loop do CMSIS-OS
 *   Prioridade 2 coloca a task abaixo de tudo isso, sinalizando claramente
 *   que ela é a "menos urgente entre as tasks com trabalho real".
 *
 *   Por que não prioridade 1 (sobra_cpu)?
 *   sobra_cpu é um loop infinito SEM vTaskDelay — ela nunca bloqueia e queima
 *   CPU propositalmente para medir o processador disponível. task_temp tem um
 *   período definido (2s) e não deve competir com sobra_cpu no mesmo nível.
 *
 *   Convivência com Tmr Svc (prioridade 2):
 *   O Timer Service executa callbacks de timers de software (ex: debounce do
 *   botão, ~50ms). task_temp fica BLOCKED em vTaskDelay 2000ms — 99,9997%
 *   do tempo. Quando ambas ficam ready simultaneamente (improvável), o
 *   escalonador aplica round-robin e as duas completam em microssegundos.
 *   Não há problema prático.
 *
 * Stack: 256 words (1024 bytes).
 *   A task usa apenas variáveis locais simples (uint32_t, int32_t,
 *   HAL_StatusTypeDef) — sem buffers na stack. 256 words é conservadoramente
 *   confortável.
 */
void task_temp(void *arg)
{
    (void)arg;

    /* -----------------------------------------------------------------
     * Inicialização — executada uma única vez antes do loop principal
     * ----------------------------------------------------------------- */

    /*
     * Calibração do ADC5 em tempo de execução.
     *
     * O STM32G4 possui offset de fabricação variável (até ±2 LSB em 12 bits).
     * HAL_ADCEx_Calibration_Start() mede e corrige esse offset para as
     * condições atuais de temperatura e tensão.
     *
     * Deve ser chamada com o ADC parado (antes de HAL_ADC_Start).
     * Mesmo procedimento de adc_rms.c para o ADC1.
     */
    HAL_ADCEx_Calibration_Start(&hadc5, ADC_SINGLE_ENDED);

    /*
     * Criação do mutex.
     *
     * Criado aqui (dentro da task, após o scheduler iniciar) e não em main(),
     * seguindo o mesmo padrão de adc_rms.c: o módulo gerencia seu próprio
     * ciclo de vida, sem depender de ordem de inicialização externa.
     */
    temp_mutex = xSemaphoreCreateMutex();

    /*
     * Nota sobre o delay de estabilização do sensor (ADC_TEMPSENSOR_DELAY_US):
     *
     * O sensor de temperatura requer 120 µs de estabilização após o bit TSEN
     * ser setado no registrador ADC_CCR. Esse bit é configurado pelo HAL
     * durante MX_ADC5_Init() → HAL_ADC_ConfigChannel(), chamada em main()
     * ANTES do osKernelStart(). Entre MX_ADC5_Init() e a primeira execução
     * desta task (inicialização do scheduler + outras tasks), decorrem vários
     * milissegundos — muito além dos 120 µs exigidos. Nenhum delay adicional
     * é necessário aqui.
     */

    /* -----------------------------------------------------------------
     * Loop principal — leitura a cada 2 segundos
     * ----------------------------------------------------------------- */
    while (1) {
        uint32_t         raw    = 0U;
        HAL_StatusTypeDef status;

        /*
         * Dispara conversão por software (ADC_SOFTWARE_START).
         * Sem DMA, sem trigger de hardware — a task controla diretamente
         * quando cada leitura acontece, o que é correto para soft realtime
         * com período de 2 segundos.
         */
        HAL_ADC_Start(&hadc5);

        /*
         * Aguarda fim da conversão por polling.
         *
         * Tempo de conversão esperado:
         *   (247,5 ciclos de amostragem + 12,5 ciclos de conversão)
         *   / (42,5 MHz clock ADC) ≈ 6,1 µs
         *
         * Timeout de 10 ms é ~1600× maior que o esperado. Em condições
         * normais nunca expira; protege apenas contra falha catastrófica
         * de hardware sem travar o sistema indefinidamente.
         *
         * Por que polling e não interrupção (HAL_ADC_Start_IT)?
         *   Para uma leitura de 6 µs a cada 2000 ms, o overhead de criar
         *   e gerenciar um semáforo + ISR é desproporcional. Polling síncrono
         *   é mais simples, mais legível e correto para este caso de uso.
         */
        status = HAL_ADC_PollForConversion(&hadc5, 10U);

        if (status == HAL_OK) {
            raw = HAL_ADC_GetValue(&hadc5);

            /*
             * Converte leitura bruta (12 bits, 0–4095) para graus Celsius
             * usando a calibração de fábrica gravada em flash de sistema:
             *
             *   TEMPSENSOR_CAL1_ADDR (0x1FFF75A8): valor ADC a 30°C, Vref=3,0V
             *   TEMPSENSOR_CAL2_ADDR (0x1FFF75CA): valor ADC a 130°C, Vref=3,0V
             *
             * Fórmula (interpolação linear entre os dois pontos de calibração):
             *
             *   raw_norm = raw * TEMP_VREF_MV / 3000   ← normaliza para 3,0V
             *   T = (raw_norm - CAL1) * (130 - 30) / (CAL2 - CAL1) + 30
             *
             * A normalização compensa que nosso Vref (3,3V) difere do Vref
             * usado na calibração (3,0V): sem ela, a leitura bruta seria ~10%
             * maior que a escala da calibração, introduzindo ~10°C de erro.
             *
             * A macro __HAL_ADC_CALC_TEMPERATURE() implementa exatamente essa
             * fórmula, usando os valores CAL1/CAL2 diretamente dos endereços
             * de flash definidos em stm32g4xx_ll_adc.h.
             */
            int32_t temp_c = __HAL_ADC_CALC_TEMPERATURE(
                TEMP_VREF_MV, raw, ADC_RESOLUTION_12B);

            /* Atualiza a variável global protegida por mutex */
            if (xSemaphoreTake(temp_mutex, portMAX_DELAY) == pdTRUE) {
                temp_value = temp_c;
                xSemaphoreGive(temp_mutex);
            }
        }
        /* Em caso de timeout (HAL_TIMEOUT), temp_value permanece com o
         * valor da última leitura bem-sucedida — comportamento correto:
         * melhor manter o último valor válido que substituir por zero. */

        HAL_ADC_Stop(&hadc5);

        /*
         * Bloqueia por 2 segundos — task em estado Blocked, sem consumir CPU.
         *
         * Por que pdMS_TO_TICKS(2000) e não vTaskDelay(2000) direto?
         *   vTaskDelay(N) recebe ticks, não milissegundos. Se configTICK_RATE_HZ
         *   for alterado (ex: de 1000 para 500 Hz), vTaskDelay(2000) passaria a
         *   esperar 4s em vez de 2s. pdMS_TO_TICKS() converte ms para ticks
         *   usando configTICK_RATE_HZ — o período permanece correto independente
         *   da configuração do tick.
         */
        vTaskDelay(pdMS_TO_TICKS(2000U));
    }
}
