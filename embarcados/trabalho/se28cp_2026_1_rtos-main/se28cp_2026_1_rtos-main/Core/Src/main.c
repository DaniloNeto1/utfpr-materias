/* USER CODE BEGIN Header */
/**
  ******************************************************************************
  * @file           : main.c
  * @brief          : Main program body
  ******************************************************************************
  * @attention
  *
  * Copyright (c) 2026 STMicroelectronics.
  * All rights reserved.
  *
  * This software is licensed under terms that can be found in the LICENSE file
  * in the root directory of this software component.
  * If no LICENSE file comes with this software, it is provided AS-IS.
  *
  ******************************************************************************
  */
/* USER CODE END Header */
/* Includes ------------------------------------------------------------------*/
#include "main.h"
#include "cmsis_os.h"

/* Private includes ----------------------------------------------------------*/
/* USER CODE BEGIN Includes */
#include <string.h>
#include <stdio.h>
#include "keyb.h"
#include "adc_rms.h"
#include "temp_sensor.h"
/* USER CODE END Includes */

/* Private typedef -----------------------------------------------------------*/
/* USER CODE BEGIN PTD */

/* USER CODE END PTD */

/* Private define ------------------------------------------------------------*/
/* USER CODE BEGIN PD */

/* USER CODE END PD */

/* Private macro -------------------------------------------------------------*/
/* USER CODE BEGIN PM */

/* USER CODE END PM */

/* Private variables ---------------------------------------------------------*/
ADC_HandleTypeDef hadc1;
ADC_HandleTypeDef hadc5;
DMA_HandleTypeDef hdma_adc1;

UART_HandleTypeDef hlpuart1;
DMA_HandleTypeDef hdma_lpuart1_tx;

TIM_HandleTypeDef htim6;

osThreadId defaultTaskHandle;
/* USER CODE BEGIN PV */
SemaphoreHandle_t uart_mutex_tx;
SemaphoreHandle_t uart_sem_tx;
QueueHandle_t 	  uart_queue_rx;

/*
 * Contador de software para runtime stats do FreeRTOS.
 * Incrementado +10 em vApplicationTickHook (1kHz) → resolução efetiva 10kHz.
 * Declarado extern em FreeRTOSConfig.h para uso nas macros portGET_RUN_TIME_*.
 * Wrap prático: 2^32 / 10 ≈ 119 horas — sem problema em uso normal.
 */
volatile uint32_t ulRunTimeCounter = 0U;

/*
 * Buffer estável para HAL_UART_Receive_IT.
 *
 * Por que estático e não local (stack)?
 *   HAL_UART_Receive_IT armazena o ponteiro deste buffer e o usa quando o
 *   próximo byte chega — potencialmente milissegundos depois da chamada.
 *   Uma variável local de stack seria inválida após o retorno da função.
 *   Variável estática tem endereço fixo durante toda a execução. ✓
 */
static uint8_t uart_rx_buf = 0U;
/* USER CODE END PV */

/* Private function prototypes -----------------------------------------------*/
void SystemClock_Config(void);
static void MX_GPIO_Init(void);
static void MX_DMA_Init(void);
static void MX_LPUART1_UART_Init(void);
static void MX_TIM6_Init(void);
static void MX_ADC1_Init(void);
static void MX_ADC5_Init(void);
void StartDefaultTask(void const * argument);

/* USER CODE BEGIN PFP */

/* USER CODE END PFP */

/* Private user code ---------------------------------------------------------*/
/* USER CODE BEGIN 0 */
typedef struct led_t_ {
	GPIO_TypeDef *port;
	uint16_t pin;
	TickType_t toggle_time;
}led_t;

void led_task(void *arg){
	led_t *led = (led_t *)arg;
	while(1){
		HAL_GPIO_TogglePin(led->port, led->pin);
		vTaskDelay(led->toggle_time);
	}
}



void HAL_UART_TxCpltCallback(UART_HandleTypeDef *huart)
{
  /* Prevent unused argument(s) compilation warning */
  UNUSED(huart);
  portBASE_TYPE teste = pdFALSE;

  xSemaphoreGiveFromISR(uart_sem_tx, &teste);
  portYIELD_FROM_ISR(teste);

}

void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart)
{
  /*
   * [ISR] Chamado pelo HAL após cada byte recebido via UART IT.
   *
   * uart_rx_buf já contém o byte recebido — o HAL o escreveu lá antes de
   * invocar este callback (em HAL_UART_IRQHandler → UART_RxISR_8BIT).
   * Não é necessário ler RDR manualmente: o HAL já o fez e a leitura extra
   * do RDR no código anterior era redundante (e potencialmente errática em
   * algumas revisões de silício).
   *
   * Re-arm: HAL_UART_Receive_IT desabilita a interrupção RXNE após cada
   * byte recebido. Sem re-armar aqui, apenas o 1º byte seria recebido.
   * Chamado dentro da ISR é seguro: HAL_UART_Receive_IT verifica o estado
   * do handle (já = READY após UART_EndRxTransfer) antes de reativá-lo.
   */
  portBASE_TYPE teste = pdFALSE;

  xQueueSendFromISR(uart_queue_rx, &uart_rx_buf, &teste);

  /* Re-arma para o próximo byte — recepção contínua sem intervenção da task */
  HAL_UART_Receive_IT(huart, &uart_rx_buf, 1U);

  portYIELD_FROM_ISR(teste);
}


HAL_StatusTypeDef uart_send_rtos(char *string, uint32_t size, TickType_t timeout){
	HAL_StatusTypeDef ret = HAL_ERROR;
	if (xSemaphoreTake(uart_mutex_tx, timeout) == pdTRUE){
		if (HAL_UART_Transmit_DMA(&hlpuart1, (uint8_t *)string, strlen(string)) == HAL_OK){
			xSemaphoreTake(uart_sem_tx, portMAX_DELAY);
			ret = HAL_OK;
		}
		xSemaphoreGive(uart_mutex_tx);
	}
	return ret;
}

uint32_t cnt1 = 0;
void uart_task(void *arg){
	char *text = (char *)arg;
	while(1){
		if (uart_send_rtos(text, strlen(text), portMAX_DELAY) == HAL_OK){
			cnt1++;
		}
		//taskYIELD();
		vTaskDelay(500);
	}
}

/*
void console_task(void *arg){
	(void)arg;
	uint8_t dados[16];
	while(1){
		// 1. Limpa explicitamente qualquer flag de IDLE residual no hardware
		__HAL_UART_CLEAR_FLAG(&hlpuart1, UART_CLEAR_IDLEF);

		// 2. Opcional: Uma leitura rápida para garantir a limpeza em famílias antigas
		volatile uint32_t tmpreg = hlpuart1.Instance->ISR; // ou ->SR dependendo do modelo
		tmpreg = hlpuart1.Instance->RDR;                   // ou ->DR
		(void)tmpreg; // Evita aviso de variável não utilizada
		if (HAL_UARTEx_ReceiveToIdle_IT(&hlpuart1, dados, 16) == HAL_OK){
			//if (xSemaphoreTake(mutex, portMAX_DELAY) == pdTRUE){
				HAL_UART_Transmit(&hlpuart1, (uint8_t *)dados, strlen((char *)dados), 1000);
				//xSemaphoreGive(mutex);
			//}
		}
	}
}
*/

/* =========================================================================
 * SHELL DE COMANDOS — módulo interno de main.c
 *
 * Tamanho máximo de um comando digitado (bytes, incluindo '\0')
 * Tamanho do buffer de saída para vTaskList / vTaskGetRunTimeStats
 * ========================================================================= */
#define SHELL_CMD_SIZE   32U
#define SHELL_OUT_SIZE  800U

/*
 * shell_exec — despacha e executa o comando recebido
 *
 * Chamada de dentro da task uart_rx após acumular uma linha completa.
 * Todos os prints usam uart_send_rtos (mutex + DMA) — nenhum caminho
 * de saída bypassa o mecanismo thread-safe já existente no projeto.
 *
 * Por que não usar printf/HAL_UART_Transmit direto?
 *   uart_send_rtos já implementa exclusão mútua (uart_mutex_tx) e
 *   sincronização de conclusão do DMA (uart_sem_tx). Criar outro caminho
 *   de transmissão introduziria race condition com uart_task e uart_rx.
 *
 * Nota sobre %f no sprintf:
 *   newlib-nano (--specs=nano.specs) não suporta %f em sprintf por padrão
 *   sem adicionar -u _printf_float ao linker. O valor RMS é formatado
 *   manualmente separando parte inteira e fracionária.
 */
static void shell_exec(const char *cmd)
{
	static char buf[SHELL_OUT_SIZE]; /* estático: não ocupa stack da task */
	char texto[80];

	if (strcmp(cmd, "help") == 0) {
		uart_send_rtos(
			"\r\nComandos disponíveis:\r\n"
			"  tasks    - lista tasks (nome, estado, prioridade, stack)\r\n"
			"  heap     - heap livre do FreeRTOS em bytes\r\n"
			"  runtime  - tempo de CPU consumido por cada task\r\n"
			"  rms      - valor RMS do ADC1 (PA0) em Volts\r\n"
			"  temp     - temperatura interna do chip em graus Celsius\r\n"
			"  help     - exibe esta mensagem\r\n",
			0U, portMAX_DELAY);

	} else if (strcmp(cmd, "tasks") == 0) {
		/*
		 * vTaskList escreve em buf uma tabela com: nome, estado (X/R/B/S/D),
		 * prioridade, stack high water mark e número da task.
		 * Requer: configUSE_TRACE_FACILITY=1, configUSE_STATS_FORMATTING_FUNCTIONS=1,
		 *         INCLUDE_uxTaskGetStackHighWaterMark=1, INCLUDE_eTaskGetState=1.
		 */
		uart_send_rtos(
			"\r\nNome                            Est  Prio  Stack  Num\r\n"
			"--------------------------------------------------------\r\n",
			0U, portMAX_DELAY);
		vTaskList(buf);
		uart_send_rtos(buf, 0U, portMAX_DELAY);

	} else if (strcmp(cmd, "heap") == 0) {
		sprintf(texto, "\r\nHeap livre: %u bytes\r\n",
				(unsigned int)xPortGetFreeHeapSize());
		uart_send_rtos(texto, 0U, portMAX_DELAY);

	} else if (strcmp(cmd, "runtime") == 0) {
		/*
		 * vTaskGetRunTimeStats escreve em buf: nome, ticks absolutos no DWT
		 * e percentual de CPU. Requer: configGENERATE_RUN_TIME_STATS=1,
		 * portGET_RUN_TIME_COUNTER_VALUE e portCONFIGURE_TIMER_FOR_RUN_TIME_STATS
		 * definidos (DWT @ 10kHz — veja FreeRTOSConfig.h).
		 */
		uart_send_rtos(
			"\r\nNome                            Ticks DWT    CPU%\r\n"
			"------------------------------------------------------\r\n",
			0U, portMAX_DELAY);
		vTaskGetRunTimeStats(buf);
		uart_send_rtos(buf, 0U, portMAX_DELAY);

	} else if (strcmp(cmd, "rms") == 0) {
		float rms = adc_rms_get();
		/* Formata float manualmente: separa parte inteira e 4 casas decimais */
		unsigned int v_int  = (unsigned int)rms;
		unsigned int v_frac = (unsigned int)((rms - (float)v_int) * 10000.0f + 0.5f);
		sprintf(texto, "\r\nRMS ADC1 (PA0): %u.%04u V\r\n", v_int, v_frac);
		uart_send_rtos(texto, 0U, portMAX_DELAY);

	} else if (strcmp(cmd, "temp") == 0) {
		/*
		 * Exibe a temperatura interna do chip medida pela task_temp via ADC5.
		 * temp_get() é thread-safe (mutex interno) — pode ser chamada do shell
		 * sem sincronização adicional.
		 * Usa %d com cast explícito para (int): int32_t e int têm o mesmo
		 * tamanho (32 bits) no Cortex-M4 — sem truncamento ou sinal perdido.
		 */
		int32_t t = temp_get();
		sprintf(texto, "\r\nTemperatura interna (ADC5): %d grC\r\n", (int)t);
		uart_send_rtos(texto, 0U, portMAX_DELAY);

	} else if (cmd[0] != '\0') {
		/* Comando não reconhecido — cmd tem no máximo SHELL_CMD_SIZE-1 chars */
		snprintf(texto, sizeof(texto),
				"\r\nComando desconhecido: '%s'. Digite 'help'.\r\n", cmd);
		uart_send_rtos(texto, 0U, portMAX_DELAY);
	}
	/* linha vazia (cmd[0] == '\0') é ignorada silenciosamente */
}

/* =========================================================================
 * uart_rx — SHELL DE COMANDOS (Soft Realtime)
 *
 * Recebe bytes de uart_queue_rx (populada por HAL_UART_RxCpltCallback),
 * acumula em buffer de linha e despacha comandos ao pressionar Enter.
 *
 * Por que modificar uart_rx e não criar nova task?
 *   uart_rx já tem toda a infraestrutura necessária: consome uart_queue_rx,
 *   usa uart_send_rtos, está na prioridade correta. Uma nova task consumindo
 *   a mesma fila exigiria sincronização adicional sem nenhum benefício.
 *
 * Prioridade: 4 (soft realtime — sem deadline estrito).
 *   Menor que task_adc_rms (7) e led_task (6): o shell nunca preempta
 *   tarefas críticas. Maior que uart_task (3) e sobra_cpu (1): resposta
 *   rápida ao usuário sem comprometer o sistema.
 *
 * Stack: 512 words (2048 bytes).
 *   vTaskList e vTaskGetRunTimeStats usam buf[] estático (não na stack),
 *   mas o mecanismo interno delas usa sprintf que aloca na stack do chamador.
 *   512 words dá margem confortável.
 * ========================================================================= */
void uart_rx(void *arg)
{
	(void)arg;
	uint8_t c;
	char    linha[SHELL_CMD_SIZE];
	uint8_t idx = 0U;

	/* Arma a primeira recepção IT.
	 * A partir daqui, HAL_UART_RxCpltCallback re-arma automaticamente
	 * após cada byte — recepção contínua sem polling. */
	HAL_UART_Receive_IT(&hlpuart1, &uart_rx_buf, 1U);

	uart_send_rtos(
		"\r\n=== Shell SE28CP — SE28CP 2026/1 ===\r\n"
		"Digite 'help' para ver os comandos.\r\n"
		"SE28CP > ",
		0U, portMAX_DELAY);

	/*
	 * swallow_lf: flag que descarta o \n imediatamente após um \r.
	 *
	 * PuTTY (e terminais Windows) envia CRLF (\r\n) ao pressionar Enter.
	 * Sem este flag, o \r finalizaria o comando corretamente, mas o \n
	 * subsequente passaria pelo mesmo branch e enviaria "\r\n" + "SE28CP > "
	 * extras ao terminal — deslocando o cursor e fazendo a saída parecer
	 * ter um caractere fantasma antes do fechamento de aspas no resultado.
	 *
	 * Com o flag: \r processa o comando e arma swallow_lf; o \n seguinte
	 * é descartado silenciosamente. Um \n isolado (terminal Unix/Linux)
	 * ainda funciona normalmente (swallow_lf == 0).
	 */
	uint8_t swallow_lf = 0U;

	while (1) {
		/* Aguarda próximo byte na fila — bloqueante, sem polling */
		xQueueReceive(uart_queue_rx, &c, portMAX_DELAY);

		if (c == '\r') {
			/* CR: finaliza linha. Arma swallow_lf para descartar o \n
			 * seguinte caso o terminal envie CRLF (Windows/PuTTY). */
			swallow_lf = 1U;
			uart_send_rtos("\r\n", 0U, portMAX_DELAY);
			if (idx > 0U) {
				linha[idx] = '\0';
				idx = 0U;
				shell_exec(linha);
			}
			uart_send_rtos("SE28CP > ", 0U, portMAX_DELAY);

		} else if (c == '\n') {
			if (swallow_lf) {
				/* \n imediatamente após \r — segundo byte do CRLF,
				 * descarta silenciosamente */
				swallow_lf = 0U;
			} else {
				/* \n isolado (terminal Unix) — trata como Enter */
				uart_send_rtos("\r\n", 0U, portMAX_DELAY);
				if (idx > 0U) {
					linha[idx] = '\0';
					idx = 0U;
					shell_exec(linha);
				}
				uart_send_rtos("SE28CP > ", 0U, portMAX_DELAY);
			}

		} else {
			/* Qualquer outro caractere zera o flag CRLF */
			swallow_lf = 0U;

			if (c == '\b' || c == 0x7FU) {
				/* Backspace (0x08) ou DEL (0x7F) — ambos enviados por terminais */
				if (idx > 0U) {
					idx--;
					/* Sequência padrão: recua cursor, escreve espaço, recua de novo */
					uart_send_rtos("\b \b", 0U, portMAX_DELAY);
				}

			} else if (c >= 0x20U && c < 0x7FU) {
				/* Caractere ASCII imprimível */
				if (idx < SHELL_CMD_SIZE - 1U) {
					linha[idx++] = (char)c;
					/* Eco: envia o caractere de volta ao terminal */
					char eco[2] = {(char)c, '\0'};
					uart_send_rtos(eco, 0U, portMAX_DELAY);
				} else {
					/* Buffer cheio: descarta tudo e avisa */
					idx = 0U;
					uart_send_rtos(
						"\r\nErro: comando muito longo (max 31 chars)\r\nSE28CP > ",
						0U, portMAX_DELAY);
				}
			}
			/* Outros bytes de controle (ex: \x1B para setas VT100)
			 * são ignorados silenciosamente */
		}
	}
}

volatile int count = 0;
void sobra_cpu(void *argument)
{
  int i = 0;
  int result = 0;
  /* Infinite loop */
  for(;;)
  {
	for(i=0;i<1024;i++){
		result = result ^ i;
	}
	count++;
  }
}

void keyboard_task(void *arg){
	button_t button;
	bool adc_paused = false;   /* estado local do toggle: false = rodando */
	keyb_init();
	while(1){
		/* Bloqueia sem polling até chegar evento de botão na fila */
		keyb_read(&button, portMAX_DELAY);

		/* Defesa extra: ignora NO_BUTTON mesmo que chegue à fila por algum
		 * motivo futuro — o filtro primário está em debounce_callback (keyb.c). */
		if (button != NO_BUTTON) {
			/*
			 * Toggle: alterna entre pausar e retomar a task_adc_rms a cada
			 * pressionamento do botão físico (PC13 / BUTTON_A).
			 *
			 * adc_rms_pause() / adc_rms_resume() usam vTaskSuspend/vTaskResume
			 * internamente — seguros aqui pois keyboard_task (prio 3) só roda
			 * quando task_adc_rms (prio 7) está bloqueada em adc_sem.
			 *
			 * Durante a pausa, o comando 'rms' no shell continua funcionando:
			 * adc_rms_get() retorna o último valor calculado (congelado).
			 */
			if (!adc_paused) {
				adc_rms_pause();
				adc_paused = true;
				uart_send_rtos("\r\n[ADC PAUSADO] ultimo RMS congelado.\r\n",
						0U, portMAX_DELAY);
			} else {
				adc_rms_resume();
				adc_paused = false;
				uart_send_rtos("\r\n[ADC RETOMADO] atualizando RMS.\r\n",
						0U, portMAX_DELAY);
			}
		}
	}
}
/* USER CODE END 0 */

/**
  * @brief  The application entry point.
  * @retval int
  */
int main(void)
{

  /* USER CODE BEGIN 1 */

  /* USER CODE END 1 */

  /* MCU Configuration--------------------------------------------------------*/

  /* Reset of all peripherals, Initializes the Flash interface and the Systick. */
  HAL_Init();

  /* USER CODE BEGIN Init */

  /* USER CODE END Init */

  /* Configure the system clock */
  SystemClock_Config();

  /* USER CODE BEGIN SysInit */

  /* USER CODE END SysInit */

  /* Initialize all configured peripherals */
  MX_GPIO_Init();
  MX_DMA_Init();
  MX_LPUART1_UART_Init();
  MX_TIM6_Init();
  MX_ADC1_Init();
  MX_ADC5_Init();
  /* USER CODE BEGIN 2 */

  /* USER CODE END 2 */

  /* USER CODE BEGIN RTOS_MUTEX */
  /* add mutexes, ... */
  uart_mutex_tx = xSemaphoreCreateMutex();
  /* USER CODE END RTOS_MUTEX */

  /* USER CODE BEGIN RTOS_SEMAPHORES */
  /* add semaphores, ... */
  uart_sem_tx = xSemaphoreCreateBinary();
  /* USER CODE END RTOS_SEMAPHORES */

  /* USER CODE BEGIN RTOS_TIMERS */
  /* start timers, add new ones, ... */

  /* USER CODE END RTOS_TIMERS */

  /* USER CODE BEGIN RTOS_QUEUES */
  /* add queues, ... */
  uart_queue_rx = xQueueCreate(16, sizeof(uint8_t));
  /* USER CODE END RTOS_QUEUES */

  /* Create the thread(s) */
  /* definition and creation of defaultTask */
  osThreadDef(defaultTask, StartDefaultTask, osPriorityNormal, 0, 256);
  defaultTaskHandle = osThreadCreate(osThread(defaultTask), NULL);

  /* USER CODE BEGIN RTOS_THREADS */
  /* add threads, ... */
  static led_t led_green;
  led_green.port = LED_GPIO_Port;
  led_green.pin = LED_Pin;
  led_green.toggle_time = 500;
  xTaskCreate(led_task, "Tarefa do LED GREEN", 128, &led_green, 6, NULL);

  /*
  led_t led_red;
  led_red.port = LED_GPIO_Port;
  led_red.pin = LED_Pin;
  led_red.toggle_time = 250;
  xTaskCreate(led_task, "Tarefa do LED RED", 256, &led_red, 7, NULL);
  */
  /* Bloco comentado temporariamente para demonstração limpa do shell.
   * NÃO REMOVER: estas tasks demonstram exclusão mútua via uart_mutex_tx
   * entre múltiplas tasks concorrendo pelo mesmo periférico UART — veja a
   * seção 3 do DOCUMENTACAO_TRABALHO.md para a explicação completa.
   * Para reativar: descomentar as 4 linhas abaixo.                        */
  // static char *text1 = "Ola mundo da tarefa 1!\n\r";
  // static char *text2 = "Ola mundo da tarefa 2!\n\r";
  // xTaskCreate(uart_task, "UART Task 1", 128, text1, 3, NULL);
  // xTaskCreate(uart_task, "UART Task 2", 128, text2, 3, NULL);
  xTaskCreate(uart_rx, "UART RX", 512, NULL, 4, NULL);  /* shell: 512 words p/ sprintf interno do vTaskList */

  xTaskCreate(sobra_cpu,"Sobra CPU" , 128, NULL, 1, NULL);

  xTaskCreate(keyboard_task, "Keyb Task", 256,  NULL, 3, NULL);

  /* Task HARD REALTIME — maior prioridade do sistema (7).
   * Aguarda semáforo do DMA, calcula RMS de 100 amostras (100ms @ 1kHz).
   * Veja Core/Src/adc_rms.c para a documentação completa do design. */
  xTaskCreate(task_adc_rms, "ADC RMS Task", 256, NULL, 7, NULL);

  /* Task SOFT REALTIME — temperatura interna via ADC5 (prio 2).
   * Lê o sensor de temperatura embutido no chip a cada 2 segundos, sem
   * componente externo. Prioridade 2 = abaixo de todas as tasks interativas.
   * Veja Core/Src/temp_sensor.c para a documentação completa do design. */
  xTaskCreate(task_temp, "Temp Task", 256, NULL, 2, NULL);
  /* USER CODE END RTOS_THREADS */

  /* Start scheduler */
  osKernelStart();

  /* We should never get here as control is now taken by the scheduler */

  /* Infinite loop */
  /* USER CODE BEGIN WHILE */
  while (1)
  {
    /* USER CODE END WHILE */

    /* USER CODE BEGIN 3 */
  }
  /* USER CODE END 3 */
}

/**
  * @brief System Clock Configuration
  * @retval None
  */
void SystemClock_Config(void)
{
  RCC_OscInitTypeDef RCC_OscInitStruct = {0};
  RCC_ClkInitTypeDef RCC_ClkInitStruct = {0};

  /** Configure the main internal regulator output voltage
  */
  HAL_PWREx_ControlVoltageScaling(PWR_REGULATOR_VOLTAGE_SCALE1_BOOST);

  /** Initializes the RCC Oscillators according to the specified parameters
  * in the RCC_OscInitTypeDef structure.
  */
  RCC_OscInitStruct.OscillatorType = RCC_OSCILLATORTYPE_HSE;
  RCC_OscInitStruct.HSEState = RCC_HSE_ON;
  RCC_OscInitStruct.PLL.PLLState = RCC_PLL_ON;
  RCC_OscInitStruct.PLL.PLLSource = RCC_PLLSOURCE_HSE;
  RCC_OscInitStruct.PLL.PLLM = RCC_PLLM_DIV6;
  RCC_OscInitStruct.PLL.PLLN = 85;
  RCC_OscInitStruct.PLL.PLLP = RCC_PLLP_DIV2;
  RCC_OscInitStruct.PLL.PLLQ = RCC_PLLQ_DIV2;
  RCC_OscInitStruct.PLL.PLLR = RCC_PLLR_DIV2;
  if (HAL_RCC_OscConfig(&RCC_OscInitStruct) != HAL_OK)
  {
    Error_Handler();
  }

  /** Initializes the CPU, AHB and APB buses clocks
  */
  RCC_ClkInitStruct.ClockType = RCC_CLOCKTYPE_HCLK|RCC_CLOCKTYPE_SYSCLK
                              |RCC_CLOCKTYPE_PCLK1|RCC_CLOCKTYPE_PCLK2;
  RCC_ClkInitStruct.SYSCLKSource = RCC_SYSCLKSOURCE_PLLCLK;
  RCC_ClkInitStruct.AHBCLKDivider = RCC_SYSCLK_DIV1;
  RCC_ClkInitStruct.APB1CLKDivider = RCC_HCLK_DIV1;
  RCC_ClkInitStruct.APB2CLKDivider = RCC_HCLK_DIV1;

  if (HAL_RCC_ClockConfig(&RCC_ClkInitStruct, FLASH_LATENCY_4) != HAL_OK)
  {
    Error_Handler();
  }
}

/**
  * @brief ADC1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_ADC1_Init(void)
{

  /* USER CODE BEGIN ADC1_Init 0 */

  /* USER CODE END ADC1_Init 0 */

  ADC_MultiModeTypeDef multimode = {0};
  ADC_ChannelConfTypeDef sConfig = {0};

  /* USER CODE BEGIN ADC1_Init 1 */

  /* USER CODE END ADC1_Init 1 */

  /** Common config
  */
  hadc1.Instance = ADC1;
  hadc1.Init.ClockPrescaler = ADC_CLOCK_SYNC_PCLK_DIV4;
  hadc1.Init.Resolution = ADC_RESOLUTION_12B;
  hadc1.Init.DataAlign = ADC_DATAALIGN_RIGHT;
  hadc1.Init.GainCompensation = 0;
  hadc1.Init.ScanConvMode = ADC_SCAN_DISABLE;
  hadc1.Init.EOCSelection = ADC_EOC_SINGLE_CONV;
  hadc1.Init.LowPowerAutoWait = DISABLE;
  hadc1.Init.ContinuousConvMode = DISABLE;
  hadc1.Init.NbrOfConversion = 1;
  hadc1.Init.DiscontinuousConvMode = DISABLE;
  hadc1.Init.ExternalTrigConv = ADC_EXTERNALTRIG_T6_TRGO;
  hadc1.Init.ExternalTrigConvEdge = ADC_EXTERNALTRIGCONVEDGE_RISING;
  hadc1.Init.DMAContinuousRequests = ENABLE;
  hadc1.Init.Overrun = ADC_OVR_DATA_PRESERVED;
  hadc1.Init.OversamplingMode = DISABLE;
  if (HAL_ADC_Init(&hadc1) != HAL_OK)
  {
    Error_Handler();
  }

  /** Configure the ADC multi-mode
  */
  multimode.Mode = ADC_MODE_INDEPENDENT;
  if (HAL_ADCEx_MultiModeConfigChannel(&hadc1, &multimode) != HAL_OK)
  {
    Error_Handler();
  }

  /** Configure Regular Channel
  */
  sConfig.Channel = ADC_CHANNEL_1;
  sConfig.Rank = ADC_REGULAR_RANK_1;
  sConfig.SamplingTime = ADC_SAMPLETIME_2CYCLES_5;
  sConfig.SingleDiff = ADC_SINGLE_ENDED;
  sConfig.OffsetNumber = ADC_OFFSET_NONE;
  sConfig.Offset = 0;
  if (HAL_ADC_ConfigChannel(&hadc1, &sConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN ADC1_Init 2 */

  /* USER CODE END ADC1_Init 2 */

}

/**
  * @brief ADC5 Initialization Function
  * @param None
  * @retval None
  */
static void MX_ADC5_Init(void)
{

  /* USER CODE BEGIN ADC5_Init 0 */

  /* USER CODE END ADC5_Init 0 */

  ADC_ChannelConfTypeDef sConfig = {0};

  /* USER CODE BEGIN ADC5_Init 1 */

  /* USER CODE END ADC5_Init 1 */

  /** Common config
  */
  hadc5.Instance = ADC5;
  hadc5.Init.ClockPrescaler = ADC_CLOCK_SYNC_PCLK_DIV4;
  hadc5.Init.Resolution = ADC_RESOLUTION_12B;
  hadc5.Init.DataAlign = ADC_DATAALIGN_RIGHT;
  hadc5.Init.GainCompensation = 0;
  hadc5.Init.ScanConvMode = ADC_SCAN_DISABLE;
  hadc5.Init.EOCSelection = ADC_EOC_SINGLE_CONV;
  hadc5.Init.LowPowerAutoWait = DISABLE;
  hadc5.Init.ContinuousConvMode = DISABLE;
  hadc5.Init.NbrOfConversion = 1;
  hadc5.Init.DiscontinuousConvMode = DISABLE;
  hadc5.Init.ExternalTrigConv = ADC_SOFTWARE_START;
  hadc5.Init.ExternalTrigConvEdge = ADC_EXTERNALTRIGCONVEDGE_NONE;
  hadc5.Init.DMAContinuousRequests = DISABLE;
  hadc5.Init.Overrun = ADC_OVR_DATA_PRESERVED;
  hadc5.Init.OversamplingMode = DISABLE;
  if (HAL_ADC_Init(&hadc5) != HAL_OK)
  {
    Error_Handler();
  }

  /** Configure Regular Channel
  */
  sConfig.Channel = ADC_CHANNEL_TEMPSENSOR_ADC5;
  sConfig.Rank = ADC_REGULAR_RANK_1;
  sConfig.SamplingTime = ADC_SAMPLETIME_247CYCLES_5;
  sConfig.SingleDiff = ADC_SINGLE_ENDED;
  sConfig.OffsetNumber = ADC_OFFSET_NONE;
  sConfig.Offset = 0;
  if (HAL_ADC_ConfigChannel(&hadc5, &sConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN ADC5_Init 2 */

  /* USER CODE END ADC5_Init 2 */

}

/**
  * @brief LPUART1 Initialization Function
  * @param None
  * @retval None
  */
static void MX_LPUART1_UART_Init(void)
{

  /* USER CODE BEGIN LPUART1_Init 0 */

  /* USER CODE END LPUART1_Init 0 */

  /* USER CODE BEGIN LPUART1_Init 1 */

  /* USER CODE END LPUART1_Init 1 */
  hlpuart1.Instance = LPUART1;
  hlpuart1.Init.BaudRate = 115200;
  hlpuart1.Init.WordLength = UART_WORDLENGTH_8B;
  hlpuart1.Init.StopBits = UART_STOPBITS_1;
  hlpuart1.Init.Parity = UART_PARITY_NONE;
  hlpuart1.Init.Mode = UART_MODE_TX_RX;
  hlpuart1.Init.HwFlowCtl = UART_HWCONTROL_NONE;
  hlpuart1.Init.OneBitSampling = UART_ONE_BIT_SAMPLE_DISABLE;
  hlpuart1.Init.ClockPrescaler = UART_PRESCALER_DIV1;
  hlpuart1.AdvancedInit.AdvFeatureInit = UART_ADVFEATURE_NO_INIT;
  if (HAL_UART_Init(&hlpuart1) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_SetTxFifoThreshold(&hlpuart1, UART_TXFIFO_THRESHOLD_1_8) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_SetRxFifoThreshold(&hlpuart1, UART_RXFIFO_THRESHOLD_1_8) != HAL_OK)
  {
    Error_Handler();
  }
  if (HAL_UARTEx_DisableFifoMode(&hlpuart1) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN LPUART1_Init 2 */

  /* USER CODE END LPUART1_Init 2 */

}

/**
  * @brief TIM6 Initialization Function
  * @param None
  * @retval None
  */
static void MX_TIM6_Init(void)
{

  /* USER CODE BEGIN TIM6_Init 0 */

  /* USER CODE END TIM6_Init 0 */

  TIM_MasterConfigTypeDef sMasterConfig = {0};

  /* USER CODE BEGIN TIM6_Init 1 */

  /* USER CODE END TIM6_Init 1 */
  htim6.Instance = TIM6;
  htim6.Init.Prescaler = 169;
  htim6.Init.CounterMode = TIM_COUNTERMODE_UP;
  htim6.Init.Period = 999;
  htim6.Init.AutoReloadPreload = TIM_AUTORELOAD_PRELOAD_DISABLE;
  if (HAL_TIM_Base_Init(&htim6) != HAL_OK)
  {
    Error_Handler();
  }
  sMasterConfig.MasterOutputTrigger = TIM_TRGO_UPDATE;
  sMasterConfig.MasterSlaveMode = TIM_MASTERSLAVEMODE_DISABLE;
  if (HAL_TIMEx_MasterConfigSynchronization(&htim6, &sMasterConfig) != HAL_OK)
  {
    Error_Handler();
  }
  /* USER CODE BEGIN TIM6_Init 2 */

  /* USER CODE END TIM6_Init 2 */

}

/**
  * Enable DMA controller clock
  */
static void MX_DMA_Init(void)
{

  /* DMA controller clock enable */
  __HAL_RCC_DMAMUX1_CLK_ENABLE();
  __HAL_RCC_DMA1_CLK_ENABLE();

  /* DMA interrupt init */
  /* DMA1_Channel1_IRQn interrupt configuration */
  HAL_NVIC_SetPriority(DMA1_Channel1_IRQn, 5, 0);
  HAL_NVIC_EnableIRQ(DMA1_Channel1_IRQn);
  /* DMA1_Channel2_IRQn interrupt configuration */
  HAL_NVIC_SetPriority(DMA1_Channel2_IRQn, 5, 0);
  HAL_NVIC_EnableIRQ(DMA1_Channel2_IRQn);

}

/**
  * @brief GPIO Initialization Function
  * @param None
  * @retval None
  */
static void MX_GPIO_Init(void)
{
  GPIO_InitTypeDef GPIO_InitStruct = {0};
  /* USER CODE BEGIN MX_GPIO_Init_1 */

  /* USER CODE END MX_GPIO_Init_1 */

  /* GPIO Ports Clock Enable */
  __HAL_RCC_GPIOC_CLK_ENABLE();
  __HAL_RCC_GPIOF_CLK_ENABLE();
  __HAL_RCC_GPIOA_CLK_ENABLE();

  /*Configure GPIO pin Output Level */
  HAL_GPIO_WritePin(LED_GPIO_Port, LED_Pin, GPIO_PIN_RESET);

  /*Configure GPIO pin : PC13 */
  GPIO_InitStruct.Pin = GPIO_PIN_13;
  GPIO_InitStruct.Mode = GPIO_MODE_IT_RISING;
  GPIO_InitStruct.Pull = GPIO_PULLDOWN;
  HAL_GPIO_Init(GPIOC, &GPIO_InitStruct);

  /*Configure GPIO pin : LED_Pin */
  GPIO_InitStruct.Pin = LED_Pin;
  GPIO_InitStruct.Mode = GPIO_MODE_OUTPUT_PP;
  GPIO_InitStruct.Pull = GPIO_NOPULL;
  GPIO_InitStruct.Speed = GPIO_SPEED_FREQ_LOW;
  HAL_GPIO_Init(LED_GPIO_Port, &GPIO_InitStruct);

  /* EXTI interrupt init*/
  HAL_NVIC_SetPriority(EXTI15_10_IRQn, 5, 0);
  HAL_NVIC_EnableIRQ(EXTI15_10_IRQn);

  /* USER CODE BEGIN MX_GPIO_Init_2 */

  /* USER CODE END MX_GPIO_Init_2 */
}

/* USER CODE BEGIN 4 */

/*
 * vApplicationTickHook — tick hook do FreeRTOS (chamado a cada tick, 1kHz)
 *
 * Incrementa ulRunTimeCounter em 10 unidades por tick, dando resolução
 * efetiva de 10kHz para o runtime stats (10× acima do tick do OS, que é
 * o mínimo recomendado pelo FreeRTOS para percentuais representativos).
 *
 * Contexto: ISR do SysTick (via FreeRTOS port). Operação de 32 bits alinhada
 * é atômica no Cortex-M4 — sem necessidade de seção crítica.
 *
 * Habilitado por configUSE_TICK_HOOK = 1 em FreeRTOSConfig.h.
 */
void vApplicationTickHook(void)
{
  ulRunTimeCounter += 10U;
}

/* USER CODE END 4 */

/* USER CODE BEGIN Header_StartDefaultTask */
/**
  * @brief  Function implementing the defaultTask thread.
  * @param  argument: Not used
  * @retval None
  */
/* USER CODE END Header_StartDefaultTask */
void StartDefaultTask(void const * argument)
{
  /* USER CODE BEGIN 5 */
  /* Infinite loop */
  for(;;)
  {
    osDelay(1);
  }
  /* USER CODE END 5 */
}

/**
  * @brief  Period elapsed callback in non blocking mode
  * @note   This function is called  when TIM20 interrupt took place, inside
  * HAL_TIM_IRQHandler(). It makes a direct call to HAL_IncTick() to increment
  * a global variable "uwTick" used as application time base.
  * @param  htim : TIM handle
  * @retval None
  */
void HAL_TIM_PeriodElapsedCallback(TIM_HandleTypeDef *htim)
{
  /* USER CODE BEGIN Callback 0 */
  if (xTaskGetTickCount() >= 1000){
	  cnt1 = 0;
  }
  /* USER CODE END Callback 0 */
  if (htim->Instance == TIM20)
  {
    HAL_IncTick();
  }
  /* USER CODE BEGIN Callback 1 */

  /* USER CODE END Callback 1 */
}

/**
  * @brief  This function is executed in case of error occurrence.
  * @retval None
  */
void Error_Handler(void)
{
  /* USER CODE BEGIN Error_Handler_Debug */
  /* User can add his own implementation to report the HAL error return state */
  __disable_irq();
  while (1)
  {
  }
  /* USER CODE END Error_Handler_Debug */
}
#ifdef USE_FULL_ASSERT
/**
  * @brief  Reports the name of the source file and the source line number
  *         where the assert_param error has occurred.
  * @param  file: pointer to the source file name
  * @param  line: assert_param error line source number
  * @retval None
  */
void assert_failed(uint8_t *file, uint32_t line)
{
  /* USER CODE BEGIN 6 */
  /* User can add his own implementation to report the file name and line number,
     ex: printf("Wrong parameters value: file %s on line %d\r\n", file, line) */
  /* USER CODE END 6 */
}
#endif /* USE_FULL_ASSERT */
