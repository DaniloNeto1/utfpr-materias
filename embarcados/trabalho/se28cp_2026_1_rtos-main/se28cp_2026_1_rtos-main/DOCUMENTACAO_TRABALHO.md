# Documentação Técnica — Trabalho Final SE28CP
## Sistemas Embarcados com FreeRTOS — STM32G474RE (Nucleo-64)

> **Instruções de manutenção deste documento:**  
> Cada nova funcionalidade implementada deve ser adicionada como uma nova seção numerada.  
> Nunca substitua seções anteriores — este documento é cumulativo.

---

## 1. Task ADC + RMS (Hard Realtime)

**Data de implementação:** 2026-06-20  
**Sessão:** Implementação inicial da task de aquisição de sinal analógico com cálculo de valor eficaz (RMS).

---

### 1.1 Arquivos criados

#### `Core/Inc/adc_rms.h` — CRIADO

Header público do módulo ADC RMS. Expõe apenas o necessário:

```c
void  task_adc_rms(void *arg);   // corpo da task (registrar com xTaskCreate)
float adc_rms_get(void);          // leitura thread-safe do último RMS em Volts
```

**Por que não exportar `adc_rms_init()`?**  
A inicialização (criação de semáforo, mutex, calibração ADC, start DMA) é feita
internamente pela própria `task_adc_rms()` antes do seu loop principal — mesmo
padrão que `keyb_init()` é chamado dentro de `keyboard_task()`. Isso encapsula
o ciclo de vida do módulo e impede que código externo inicialize o ADC em ordem
errada (ex.: antes do scheduler estar rodando).

---

#### `Core/Src/adc_rms.c` — CRIADO

Implementação completa da task hard realtime. Estrutura interna:

| Símbolo | Tipo | Acesso | Finalidade |
|---------|------|--------|-----------|
| `adc_buf[200]` | `uint16_t[]` estático | DMA (escrita) + task (leitura) | Buffer duplo para amostras |
| `adc_sem` | `SemaphoreHandle_t` | ISR (give) + task (take) | Sincronização ISR→task |
| `adc_mutex_rms` | `SemaphoreHandle_t` | task adc (give/take) + outras tasks (take) | Proteção do resultado RMS |
| `adc_rms_value` | `volatile float` | task adc (escrita) + `adc_rms_get()` (leitura) | Resultado RMS em Volts |
| `adc_half` | `volatile uint8_t` | ISR (escrita) + task (leitura) | Indica qual metade processar |

---

### 1.2 Arquivos modificados

#### `Core/Inc/main.h` — MODIFICADO

**O que foi adicionado** (bloco `USER CODE BEGIN ET`):
```c
extern ADC_HandleTypeDef  hadc1;
extern TIM_HandleTypeDef  htim6;
```

**Por que aqui e não em `adc_rms.h`?**  
Os handles `hadc1` e `htim6` são declarados como variáveis globais em `main.c`
(gerado pelo CubeMX). Para que `adc_rms.c` os acesse, precisam de declaração
`extern`. O bloco `USER CODE BEGIN ET` em `main.h` é exatamente o local previsto
pelo CubeMX para tipos e declarações exportadas pelo módulo principal — qualquer
arquivo que incluir `main.h` passa a ter acesso.  
Colocar em `adc_rms.h` criaria dependência circular indesejada (adc_rms.h
dependendo de tipos HAL específicos, o que quebraria a portabilidade do header).

---

#### `Core/Src/main.c` — MODIFICADO

**1. Include adicionado** (bloco `USER CODE BEGIN Includes`):
```c
#include "adc_rms.h"
```

**2. Criação da task** (bloco `USER CODE BEGIN RTOS_THREADS`):
```c
xTaskCreate(task_adc_rms, "ADC RMS Task", 256, NULL, 7, NULL);
```

**Por que a task é criada aqui e não em `app_freertos.c`?**  
O `app_freertos.c` do projeto está vazio — todas as tasks são registradas
diretamente em `main.c`, no bloco `RTOS_THREADS`. Seguir o padrão existente
evita inconsistência e facilita a leitura do código.

---

### 1.3 Decisões de design

#### D1 — Por que Double Buffer (e não buffer simples)?

Com buffer único de 100 posições em modo DMA circular:
- O DMA termina de preencher a posição 99 → dispara `ConvCpltCallback`
- Imediatamente, o DMA reinicia e começa a sobrescrever a posição 0
- Se a task demorar qualquer tempo para acordar (latência de scheduler, jitter),
  ela lê dados corrompidos (mistura de amostras da janela anterior e da nova)

Com double buffer (posições 0–99 e 100–199):
- O DMA termina 0–99 → `HalfCpltCallback` → task lê 0–99 enquanto DMA preenche 100–199
- O DMA termina 100–199 → `ConvCpltCallback` → task lê 100–199 enquanto DMA preenche 0–99
- As duas metades nunca são acessadas simultaneamente por DMA e task → zero race condition

**Custo:** buffer usa 400 bytes de RAM (200 × `uint16_t`) em vez de 200 bytes.  
**Benefício:** determinismo absoluto, sem necessidade de desabilitar interrupções
ou copiar dados.

#### D2 — Por que Semáforo Binário (e não fila)?

A ISR precisa apenas sinalizar "evento ocorreu" — não precisa transmitir o dado
(o dado já está em `adc_buf[]`, acessível diretamente). Semáforo binário é o
mecanismo correto para sincronização pura de evento. Fila seria adequada se
precisássemos passar o índice da metade (valor), mas optamos por `adc_half`
(volatile) + semáforo para manter consistência com o padrão do projeto
(`uart_sem_tx` usa o mesmo idioma).

#### D3 — Por que Mutex para `adc_rms_value` (e não seção crítica)?

`adc_rms_value` é lida por tasks futuras (shell, display, etc.) — nunca por ISRs.
Mutex é o mecanismo correto para exclusão mútua entre tasks. Seção crítica
(`taskENTER_CRITICAL`) desabilita todas as interrupções e seria desproporcional —
prejudicaria o jitter do sistema inteiro só para proteger uma leitura de float.

#### D4 — Por que Prioridade 7?

Mapeamento de prioridades do projeto:

| Prioridade | Task | Classificação |
|-----------|------|---------------|
| 7 | `task_adc_rms` | **Hard Realtime** |
| 6 | `led_task` | Soft Realtime (LED visual) |
| 4 | `uart_rx` | Soft Realtime (resposta a input) |
| 3 | `uart_task`, `keyboard_task`, `defaultTask` | Best Effort |
| 1 | `sobra_cpu` | Background / Idle |

Hard realtime deve preemptar **qualquer** outra task imediatamente quando o
semáforo é dado pela ISR. Com prioridade 7, o `portYIELD_FROM_ISR` ao final
dos callbacks garante que a task ADC RMS seja escalonada antes de qualquer
outra task do sistema.

#### D5 — Por que Disparo por Hardware (TIM6) e não por Software (vTaskDelay)?

Esta é a distinção central entre hard realtime e soft realtime:

- `vTaskDelay(1)` depende do tick do FreeRTOS (1ms de resolução) **E** da
  disponibilidade do scheduler — jitter de ±1 tick em condições normais,
  potencialmente muito maior sob carga. Drift acumulado em 1 hora: indefinido.

- TIM6 com `Prescaler=169, Period=999, clock=170 MHz`:
  ```
  f_amostragem = 170.000.000 / (170 × 1000) = 1.000,000 Hz exatos
  ```
  O TRGO (Update Event) é um sinal de hardware puro — não passa pelo software,
  não sofre jitter de scheduler, não é afetado por seções críticas ou
  interrupções de menor prioridade. Latência ADC→DMA: determinística em
  ciclos de clock (nanosegundos).

#### D6 — Por que `HAL_ADCEx_Calibration_Start()` antes de `HAL_ADC_Start_DMA()`?

O STM32G4 possui um ADC com offset variável por lote de fabricação (até ±2 LSB
em 12 bits = ±1,6 mV com Vref=3,3V). A calibração de fábrica armazenada em
flash é aplicada automaticamente pelo HAL durante `HAL_ADC_Init()`, mas uma
calibração em tempo de execução corrige também variações de temperatura e tensão
no momento do uso. Para medição de RMS precisa, essa correção é relevante.
Deve ser chamada **antes** de `HAL_ADC_Start_DMA()` (ADC deve estar desligado).

> **Atenção à nomenclatura por família STM32:** no STM32G4 a função correta é
> `HAL_ADCEx_Calibration_Start()`. Em outras famílias (ex.: STM32H7) o nome é
> `HAL_ADCEx_Calibration_Run()` — são funções distintas, não intercambiáveis.

#### D7 — Por que `HAL_TIM_Base_Start()` (sem `_IT`) para o TIM6?

O TIM6 precisa apenas **contar e gerar TRGO** — não precisamos do callback
`HAL_TIM_PeriodElapsedCallback` para ele. `HAL_TIM_Base_Start_IT` habilitaria
a interrupção de overflow do TIM6, que invocaria `HAL_TIM_PeriodElapsedCallback`
(já usado em `main.c` para o TIM20/HAL tick). O código existente verifica
`htim->Instance == TIM20`, então TIM6 seria filtrado, mas gerar interrupções
desnecessárias é má prática. `HAL_TIM_Base_Start()` (sem IT) gera o TRGO via
hardware sem nenhuma interrupção de software.

---

### 1.4 Fluxo de execução completo

```
[Scheduler inicia]
        │
        ▼
task_adc_rms (prio 7) acorda e inicializa:
  1. xSemaphoreCreateBinary()   → adc_sem
  2. xSemaphoreCreateMutex()    → adc_mutex_rms
  3. HAL_ADCEx_Calibration_Run() → calibra ADC
  4. HAL_TIM_Base_Start()        → TIM6 começa a contar
  5. HAL_ADC_Start_DMA()         → DMA circular ativo
        │
        ▼
[loop] xSemaphoreTake(adc_sem, portMAX_DELAY)
        │  ← task fica em BLOCKED (0% CPU) até ISR sinalizar
        │
   [a cada 100ms]
        │
   [ISR DMA] HAL_ADC_ConvHalfCpltCallback  ou  HAL_ADC_ConvCpltCallback
        │   adc_half = 0 ou 1
        │   xSemaphoreGiveFromISR(adc_sem, ...)
        │   portYIELD_FROM_ISR(...)  ← preempta task de menor prio imediatamente
        │
        ▼
task_adc_rms acorda (prio 7 → preempta tudo)
  1. lê adc_half → aponta p para a metade correta do buffer
  2. calcula soma dos quadrados (loop 100× float MUL+ADD, FPU)
  3. sqrtf() → VSQRT.F32 (instrução FPU, ~14 ciclos)
  4. converte para Volts (* 3.3/4095)
  5. xSemaphoreTake(mutex) → adc_rms_value = resultado → xSemaphoreGive(mutex)
  6. volta para xSemaphoreTake(adc_sem) → BLOCKED novamente
```

---

### 1.5 Resumo das constantes

| Constante | Valor | Significado |
|-----------|-------|-------------|
| `ADC_JANELA` | 100 | Amostras por janela RMS |
| `ADC_VREF` | 3.3f | Tensão de referência (V) |
| `ADC_MAXVAL` | 4095.0f | Valor máximo ADC 12 bits |
| Stack task | 256 words | 1024 bytes (buffer em static, não na stack) |
| Prioridade | 7 | Maior prioridade do sistema |
| Taxa de atualização RMS | 100 ms | 1 resultado a cada ADC_JANELA amostras @ 1kHz |

---

---

## 2. Shell de Comandos (Soft Realtime)

**Data de implementação:** 2026-06-20  
**Sessão:** Transformação da task `uart_rx` em shell interativo via serial.

---

### 2.1 Correções aplicadas antes do shell

#### Bug crítico corrigido: `configMAX_PRIORITIES` (FreeRTOSConfig.h)

`configMAX_PRIORITIES = 7` define **7 níveis** de prioridade, com índices válidos de **0 a 6**. A `task_adc_rms` (seção 1) foi registrada com prioridade **7** — fora do range. O `configASSERT` do FreeRTOS teria travado o sistema em boot com `taskDISABLE_INTERRUPTS()` + `for(;;)`.

**Correção:** `configMAX_PRIORITIES` alterado de `7` para `8` (range 0–7 válido).

#### Bug corrigido: recepção UART não re-armava (main.c)

`HAL_UART_Receive_IT` desabilita a interrupção RXNE após receber os `N` bytes configurados. O código original chamava `HAL_UART_Receive_IT(&hlpuart1, &data, 1)` apenas uma vez na inicialização da task, e nunca re-armava. Resultado: somente o **primeiro byte** era recebido.

Adicionalmente, o callback original lia `huart->Instance->RDR` manualmente — redundante, pois o HAL já escreveu o byte no buffer (`uart_rx_buf`) antes de chamar o callback.

**Correção:** introduzido `static uint8_t uart_rx_buf` (endereço estável, não stack) e `HAL_UART_RxCpltCallback` agora re-arma com `HAL_UART_Receive_IT(huart, &uart_rx_buf, 1U)` após enviar o byte à fila. Recepção torna-se contínua sem intervenção da task.

---

### 2.2 Arquivos modificados

#### `Core/Inc/FreeRTOSConfig.h` — MODIFICADO

| Define adicionado | Valor | Finalidade |
|-------------------|-------|-----------|
| `configMAX_PRIORITIES` | `7` → `8` | Corrige bug de prioridade out-of-range |
| `configUSE_TRACE_FACILITY` | `1` | Necessário para `vTaskList()` |
| `configGENERATE_RUN_TIME_STATS` | `1` | Habilita contadores de tempo de CPU por task |
| `configUSE_STATS_FORMATTING_FUNCTIONS` | `1` | Habilita `vTaskList()` / `vTaskGetRunTimeStats()` com string |
| `INCLUDE_uxTaskGetStackHighWaterMark` | `1` | Exibe stack restante em `vTaskList` |
| `INCLUDE_eTaskGetState` | `1` | Exibe estado (R/B/S/X) em `vTaskList` |
| `portCONFIGURE_TIMER_FOR_RUN_TIME_STATS()` | macro DWT | Inicializa contador DWT |
| `portGET_RUN_TIME_COUNTER_VALUE()` | macro DWT | Lê DWT→CYCCNT / 17000 |

**Por que DWT para runtime stats e não um timer de periférico?**

Os timers disponíveis já têm donos: TIM6 (ADC trigger, seção 1) e TIM20 (HAL timebase). Alocar TIM2 ou TIM7 apenas para um contador de stats seria desperdício de recurso de hardware.

O DWT (Data Watchpoint & Trace) é um contador de ciclos de 32 bits embutido no núcleo Cortex-M4, configurável com 3 escritas de registrador. Não precisa de RCC, não aparece no `.ioc`, não conflita com nada. Resolução: 170 MHz ÷ 17.000 = **10 kHz** (1 tick = 100 µs), que é o mínimo recomendado pelo FreeRTOS (10× acima do tick do OS de 1 kHz). Wrap do CYCCNT a cada ~25 s — tratado corretamente pelo FreeRTOS via aritmética unsigned nas diferenças acumuladas.

Endereços usados nas macros (mapa de memória fixo, ARM DDI 0403E):
- `0xE000EDFC` — `CoreDebug->DEMCR`, bit 24 = TRCENA
- `0xE0001000` — `DWT->CTRL`, bit 0 = CYCCNTENA
- `0xE0001004` — `DWT->CYCCNT` (contador de ciclos)

Usar endereços diretos evita qualquer dependência de `#include` no `FreeRTOSConfig.h`.

---

#### `Core/Src/main.c` — MODIFICADO

**O que mudou:**

1. `uart_rx_buf` (estático, `USER CODE BEGIN PV`): buffer de 1 byte para `HAL_UART_Receive_IT`
2. `HAL_UART_RxCpltCallback`: removida leitura redundante de RDR, adicionado re-arm
3. `uart_rx`: função completamente reescrita como shell de comandos
4. `shell_exec`: nova função estática inserida antes de `uart_rx`
5. `xTaskCreate(uart_rx, ...)`: stack aumentada de 128 → 512 words

---

### 2.3 Decisões de design

#### D1 — Por que modificar `uart_rx` e não criar nova task?

`uart_rx` já tem toda a infraestrutura necessária: consome `uart_queue_rx`, usa `uart_send_rtos`, e está na prioridade correta. Criar uma nova task consumindo a mesma fila seria possível apenas se as duas tasks pudessem coexistir — mas não faz sentido ter echo e shell ao mesmo tempo. A modificação in-place é a mudança mínima com o maior efeito.

#### D2 — Estrutura do parser de comandos

**Acúmulo de linha:** `xQueueReceive(uart_queue_rx, &c, portMAX_DELAY)` bloqueia a task até chegar o próximo caractere — zero polling, zero CPU consumida em espera. Cada byte é adicionado ao buffer `linha[32]` até `\r` ou `\n`.

**Dispatch:** `shell_exec(linha)` usa `strcmp` — O(n) com n ≤ 31, eficiente. Não há tabela de ponteiros de função (overhead desnecessário para 5 comandos).

**Backspace:** trata `\b` (0x08) e `\x7F` (DEL) — os dois códigos enviados por diferentes terminais (PuTTY, minicom, Terminal do CubeIDE).

**Overflow de buffer:** ao atingir 31 chars sem Enter, descarta tudo e imprime erro com novo prompt. Não causa UB (sem estouro de buffer).

**Caracteres ignorados:** bytes de controle (setas do VT100 como `\x1B[A`) são descartados silenciosamente — aceitável para um shell educacional sem histórico de comandos.

#### D3 — Por que `shell_exec` usa `uart_send_rtos` e não `HAL_UART_Transmit` direto?

`uart_task` e outras tasks transmitem concorrentemente via `uart_send_rtos`. Chamar `HAL_UART_Transmit` direto quebraria o mutex `uart_mutex_tx` e causaria corrupção de dados no DMA. Usar `uart_send_rtos` garante serialização de toda a saída UART pelo mesmo mecanismo já existente.

#### D4 — Por que `static char buf[800]` dentro de `shell_exec`?

`vTaskList()` e `vTaskGetRunTimeStats()` escrevem em um buffer fornecido pelo chamador. Com `configMAX_TASK_NAME_LEN = 32` e ~10 tasks, cada função produz ~600–700 bytes. Se `buf` fosse local (stack), a task precisaria de ~700 bytes extras de stack. Como variável `static`, reside no BSS (RAM de dados, não stack) e tem endereço fixo.

Custo: 800 bytes de RAM estática. Benefício: stack da task não precisa desse espaço.

Como há apenas uma instância da task shell (não há reentrância), variáveis `static` locais são equivalentes a globais privadas em termos de concorrência. ✓

#### D5 — Por que `%f` não é usado no `sprintf` para o RMS?

`--specs=nano.specs` (newlib-nano, usado pelo projeto para reduzir tamanho do binário) não inclui suporte a `%f` em `sprintf` por padrão. Para habilitar, seria necessário adicionar `-u _printf_float` ao linker, que aumenta ~5 KB o binário por incluir a implementação de float em software. Para um valor simples, a formatação manual (separar parte inteira e fracionária com `% u`) é mais eficiente.

#### D6 — Prioridade 4 para o shell

O shell é **soft realtime** — responde ao usuário, mas sem deadline estrito. A prioridade 4 é mantida da `uart_rx` original por ser tecnicamente correta:
- Menor que `task_adc_rms` (7) e `led_task` (6): nunca preempta tarefas críticas  
- Maior que `uart_task` (3), `keyboard_task` (3), `defaultTask` (3): resposta rápida ao usuário
- Muito maior que `sobra_cpu` (1): o shell sempre preempta o loop de medição de CPU

#### D7 — Stack 512 words para o shell

`vTaskList` e `vTaskGetRunTimeStats` usam `sprintf` internamente para formatar cada linha da tabela. Esse `sprintf` aloca na stack do **chamador** (a task shell). Com `configMAX_TASK_NAME_LEN = 32`, cada linha usa ~80 bytes de stack temporária. Mais os frames das chamadas aninhadas (`shell_exec` → `vTaskList` → `prvWriteNameToBuffer` → ...). 512 words (2048 bytes) dá margem conservadora. 128 words (512 bytes) seria insuficiente e causaria stack overflow silencioso.

---

### 2.4 Fluxo do shell

```
[usuário digita no terminal serial @ 115200 baud]
        │
        ▼
LPUART1 RX interrupt → HAL_UART_RxCpltCallback
  ├── xQueueSendFromISR(uart_queue_rx, &uart_rx_buf)
  └── HAL_UART_Receive_IT(huart, &uart_rx_buf, 1)  ← re-arm para próximo byte
        │
        ▼ (task uart_rx desbloqueada pelo portYIELD_FROM_ISR)
xQueueReceive(uart_queue_rx, &c, portMAX_DELAY)
        │
        ├── c == '\r' ou '\n'  → shell_exec(linha) → uart_send_rtos(resultado)
        ├── c == '\b' ou 0x7F  → idx--, uart_send_rtos("\b \b")
        ├── c >= 0x20 e < 0x7F → linha[idx++] = c, eco do char
        └── outros             → ignora silenciosamente
```

---

### 2.5 Resumo dos comandos

| Comando | Função FreeRTOS | Saída |
|---------|----------------|-------|
| `help` | — | Lista de comandos |
| `tasks` | `vTaskList(buf)` | Nome, estado, prioridade, stack livre, número |
| `heap` | `xPortGetFreeHeapSize()` | Bytes livres no heap FreeRTOS |
| `runtime` | `vTaskGetRunTimeStats(buf)` | Ticks de `ulRunTimeCounter` e % CPU por task |
| `rms` | `adc_rms_get()` | Valor RMS em Volts (4 casas decimais) |

---

---

### 2.6 Bug corrigido: comando `runtime` exibia percentuais >100%

**Sessão:** 2026-06-20 (correção pós-teste na placa)

**Sintoma observado na placa:**
```
Sobra CPU         2028705      20491%
```

**Causa raiz: wrap do DWT->CYCCNT em ~25 segundos**

A implementação original usava `DWT->CYCCNT / 17000` como `portGET_RUN_TIME_COUNTER_VALUE()`. O DWT->CYCCNT é um contador de 32 bits a 170 MHz — ele faz wrap (retorna a zero) a cada `2^32 / 170.000.000 ≈ 25,26 segundos`.

O FreeRTOS coleta o tempo de cada task via **diferenças** consecutivas:
```c
task.ulRunTimeCounter += portGET_RUN_TIME_COUNTER_VALUE() - ulLastSwitchIn;
```
A subtração unsigned absorve o wrap corretamente para os contadores individuais. Porém, `vTaskGetRunTimeStats()` usa `portGET_RUN_TIME_COUNTER_VALUE()` como **denominador total**:
```c
% = task.ulRunTimeCounter / (portGET_RUN_TIME_COUNTER_VALUE() / 100)
```

Se o sistema rodou 3+ minutos (7 wraps de 25s) e o usuário digitou `runtime` 1 segundo após o 7º wrap:
- **Numerador** (`sobra_cpu.ulRunTimeCounter`): proporcional a ~3 minutos de CPU queimada
- **Denominador** (`portGET_RUN_TIME_COUNTER_VALUE()`): proporcional a **1 segundo** (desde o último wrap)
- **Resultado**: `3min_em_ticks / (1s_em_ticks / 100) ≈ 18000%`

A `sobra_cpu` em si não tem bug — ela queima CPU propositalmente (loop sem `vTaskDelay`, priority 1). O problema era exclusivamente no timer de referência.

**Correção: contador de software via `vApplicationTickHook`**

Substituído `portGET_RUN_TIME_COUNTER_VALUE()` por `ulRunTimeCounter`, um `volatile uint32_t` incrementado em `+10` a cada tick de 1ms (via `vApplicationTickHook`):

| Propriedade | DWT (anterior) | `ulRunTimeCounter` (atual) |
|-------------|---------------|---------------------------|
| Tipo | Hardware (32-bit @ 170MHz) | Software (32-bit @ 10kHz efetivo) |
| Wrap | ~25 segundos | ~119 horas |
| Resolução | 170MHz / 17000 = 10kHz | 10 unidades / tick = 10kHz |
| Percentuais | **Incorretos após 25s** | **Sempre corretos** |

**Arquivos modificados:**

`FreeRTOSConfig.h`:
- `configUSE_TICK_HOOK`: `0` → `1`
- `extern volatile uint32_t ulRunTimeCounter` adicionado no bloco do compilador
- `portCONFIGURE_TIMER_FOR_RUN_TIME_STATS()` → `do { ulRunTimeCounter = 0U; } while(0u)`
- `portGET_RUN_TIME_COUNTER_VALUE()` → `ulRunTimeCounter`

`main.c` (`USER CODE BEGIN PV`):
```c
volatile uint32_t ulRunTimeCounter = 0U;
```

`main.c` (`USER CODE BEGIN 4`):
```c
void vApplicationTickHook(void) {
    ulRunTimeCounter += 10U;
}
```

### 2.7 Bug corrigido: espaço fantasma e prompt duplo com terminal PuTTY (CRLF)

**Sessão:** 2026-06-20 (correção pós-teste na placa)

**Sintoma observado na placa:**

Ao digitar um comando inválido e pressionar Enter no PuTTY, a mensagem de erro aparecia com um espaço antes da aspa de fechamento:

```
SE28CP > taskz
Comando desconhecido: 'taskz '
SE28CP >
SE28CP >
```

Dois comportamentos anômalos simultâneos:
1. A string `'taskz'` era exibida como `'taskz '` — espaço fantasma antes do `'`
2. O prompt `SE28CP >` aparecia **duas vezes** consecutivas

---

**Causa raiz: PuTTY envia CRLF (`\r\n`), parser tratava ambos como Enter independentes**

O protocolo de terminais seriais usa `\r\n` (Carriage Return + Line Feed) como sequência de fim de linha. O PuTTY, ao usuário pressionar Enter, envia **dois bytes**: `0x0D` (`\r`) seguido de `0x0A` (`\n`).

O parser original usava:

```c
if (c == '\r' || c == '\n') {
    uart_send_rtos("\r\n", 0U, portMAX_DELAY);
    if (idx > 0U) { linha[idx] = '\0'; idx = 0U; shell_exec(linha); }
    uart_send_rtos("SE28CP > ", 0U, portMAX_DELAY);
}
```

Sequência de eventos ao pressionar Enter:

| Byte recebido | Ação do parser | Estado idx | Saída UART |
|---|---|---|---|
| `\r` | entra no `if` → executa `shell_exec("taskz")` → imprime resultado → imprime prompt | idx = 0 | `\r\nComando desconhecido: 'taskz'\r\nSE28CP > ` |
| `\n` | entra no `if` → idx==0 (skip exec) → imprime `\r\n` + prompt | idx = 0 (sem alteração) | `\r\nSE28CP > ` |

O segundo `\r\n` impresso pelo byte `\n` movia o cursor para a linha seguinte, então o segundo `SE28CP > ` aparecia numa linha separada. O **espaço fantasma** em `'taskz '` era na verdade o cursor já deslocado — o `'` de fechamento ficava na coluna seguinte à posição esperada, criando aparência de espaço extra quando copiado/fotografado do terminal.

**Por que `idx == 0` impede o `shell_exec` mas não impede o prompt duplo?**  
A condição `if (idx > 0U)` protege apenas a execução do comando. A emissão de `\r\n` + prompt acontecia incondicionalmente logo após, tanto para `\r` quanto para `\n` — resultando sempre em dois prompts.

---

**Correção: flag `swallow_lf` para descartar o `\n` seguinte a um `\r`**

```c
uint8_t swallow_lf = 0U;
while (1) {
    xQueueReceive(uart_queue_rx, &c, portMAX_DELAY);
    if (c == '\r') {
        swallow_lf = 1U;                            /* arma flag */
        uart_send_rtos("\r\n", 0U, portMAX_DELAY);
        if (idx > 0U) { linha[idx]='\0'; idx=0U; shell_exec(linha); }
        uart_send_rtos("SE28CP > ", 0U, portMAX_DELAY);
    } else if (c == '\n') {
        if (swallow_lf) {
            swallow_lf = 0U;                        /* descarta o \n do par \r\n */
        } else {
            /* \n standalone (Unix, minicom sem CRLF) — trata como Enter */
            uart_send_rtos("\r\n", 0U, portMAX_DELAY);
            if (idx > 0U) { linha[idx]='\0'; idx=0U; shell_exec(linha); }
            uart_send_rtos("SE28CP > ", 0U, portMAX_DELAY);
        }
    } else {
        swallow_lf = 0U;                            /* qualquer outro byte desfaz a flag */
        /* backspace e chars imprimíveis tratados aqui */
    }
}
```

**Por que o `else { swallow_lf = 0U; }` é necessário?**  
Se o usuário usar um terminal que envia apenas `\r` (sem `\n` — comportamento de alguns seriais antigos), a flag ficaria armada indefinidamente. Qualquer byte que não seja `\n` após um `\r` deve desfazê-la para não descartar um `\n` futuro legítimo.

**Compatibilidade mantida:**
- PuTTY / Tera Term (`\r\n`): `\r` processa o comando; `\n` é silenciosamente descartado ✓
- minicom / screen sem CRLF (`\n` apenas): `\n` sozinho processa o comando normalmente ✓
- Terminais que enviam apenas `\r`: `\r` processa; flag armada; próximo char qualquer desfaz ✓

**Arquivo modificado:** `Core/Src/main.c` — loop `while(1)` da task `uart_rx`.

---

## 3. Nota sobre concorrência na UART e desativação temporária das uart_task de exemplo

**Data:** 2026-06-20  
**Sessão:** Ajuste de demonstração pós-teste na placa.

---

### 3.1 O que foi observado

Ao testar o shell via PuTTY com as `uart_task` ativas, a saída do terminal aparecia assim:

```
hOla mundo da tarefa 1!
elOla mundo da tarefa 2!
p
Comandos disponíveis:
  tasks   ...
```

O `h`, `e`, `l`, `p` digitados pelo usuário apareciam intercalados com as mensagens periódicas das `uart_task`. Em casos extremos: `"hOla mundo da tarefa 1!"` — o caractere `h` do comando `help` foi inserido no meio da string de outra task.

---

### 3.2 Por que isso acontece (e por que NÃO é um bug)

As tasks `uart_task 1`, `uart_task 2` e o shell (`uart_rx`) chamam `uart_send_rtos()` concorrentemente. O mecanismo de `uart_mutex_tx` garante **atomicidade por chamada**: cada `uart_send_rtos` completa sem que outra task entremeta bytes no meio da mesma string. Não há corrupção de dados.

O que acontece é **intercalação temporal entre chamadas distintas**:

```
t=0ms:   uart_task_1 adquire mutex → envia "Ola mundo da tarefa 1!\n\r" → libera
t=1ms:   shell (eco do 'h') adquire mutex → envia "h" → libera
t=2ms:   uart_task_2 adquire mutex → envia "Ola mundo da tarefa 2!\n\r" → libera
t=3ms:   shell (eco do 'e') adquire mutex → envia "e" → libera
...
```

No terminal, isso aparece como:
```
Ola mundo da tarefa 1!
hOla mundo da tarefa 2!
e
```

Isso é o **comportamento correto e esperado** de um sistema com múltiplas tasks compartilhando um recurso via mutex. A garantia do mutex é "sem corrupção de dados por chamada", não "ordem visual previsível entre tasks distintas". Para ordenação global previsível, seria necessário um mecanismo adicional (ex.: fila única de mensagens com task dedicada a envio) — fora do escopo deste trabalho.

**Distinção importante para a apresentação:**
- `uart_mutex_tx` resolve: bytes de uma mesma string jamais são entrelaçados com bytes de outra string
- `uart_mutex_tx` não resolve: qual task imprime primeiro quando várias querem imprimir ao mesmo tempo

---

### 3.3 Decisão tomada

As duas linhas de `xTaskCreate` das `uart_task` foram **comentadas** (não deletadas) em `main.c`:

```c
/* Comentado temporariamente para demonstração limpa do shell.
 * NÃO REMOVER: estas tasks demonstram exclusão mútua via uart_mutex_tx
 * entre múltiplas tasks concorrendo pelo mesmo periférico UART. */
// xTaskCreate(uart_task, "UART Task 1", 128, text1, 3, NULL);
// xTaskCreate(uart_task, "UART Task 2", 128, text2, 3, NULL);
```

**Por que comentar e não deletar?**
- O código das tasks (`uart_task`, `text1`, `text2`, `uart_mutex_tx`) permanece intacto para demonstrar concorrência sob demanda do professor
- Para reativar: descomentar as duas linhas. Nenhuma outra mudança necessária
- A intercalação visual é pedagogicamente interessante — demonstra que mutex resolve corrupção mas não ordem de escalonamento

---

---

## 4. Bug identificado e corrigido no código original: NO_BUTTON sendo enfileirado

**Data:** 2026-06-20  
**Sessão:** Teste na placa com pressionamentos rápidos e repetidos do botão físico.  
**Origem do bug:** código original do curso (`keyb.c` e `keyboard_task` — autor: gustavo, 27/mai/2026). Não introduzido pelo nosso trabalho.

---

### 4.1 Sintoma observado

Ao pressionar o botão (PC13, `BUTTON_A`) repetidamente e muito rápido, o terminal exibia ocasionalmente:

```
Button pressed: 3
```

O valor `3` corresponde a `NO_BUTTON` no enum de `keyb.h`:

```c
typedef enum button_t_ {
    BUTTON_A,     // 0 — único botão físico da Nucleo
    BUTTON_B,     // 1
    BUTTON_C,     // 2
    NO_BUTTON     // 3 — sentinela: "nenhum botão válido"
} button_t;
```

O comportamento normal é `Button pressed: 0`. O valor `3` indica que a variável `button` continha `NO_BUTTON` — a sentinela de inicialização — no momento da impressão.

O bug era **intermitente e raro**: aconteceu uma única vez durante sessão de pressionamentos rápidos em sequência. Em uso normal (cliques espaçados), nunca foi observado.

---

### 4.2 Diagnóstico: fluxo completo do botão

#### Configuração hardware (MX_GPIO_Init):

```
PC13: GPIO_MODE_IT_RISING, GPIO_PULLDOWN, EXTI15_10_IRQn prioridade 5
```

- `PULLDOWN`: pin em LOW quando botão solto
- `IT_RISING`: EXTI dispara apenas em borda de **subida** (quando botão é pressionado)
- Consequência: borda de **descida** (soltar o botão) não dispara EXTI — apenas o hardware de debounce do software lida com o evento

#### Fluxo normal de um pressionamento:

```
t=0ms    Pressiona → PC13 sobe (HIGH) → EXTI dispara
           HAL_GPIO_EXTI_Callback:
             DisableIRQ(EXTI15_10_IRQn)   ← bloqueia novos eventos
             xTimerStartFromISR(keyt)      ← one-shot 50ms
             portYIELD_FROM_ISR(...)

t=50ms   debounce_callback (Timer Task):
             button = NO_BUTTON            ← inicializa como sentinela
             if (PC13 == HIGH) → button = BUTTON_A   ← confirmado
             EnableIRQ(EXTI15_10_IRQn)
             xQueueSend(keyq, &button, 0)  ← envia BUTTON_A (0)

           keyboard_task:
             keyb_read(&button, portMAX_DELAY)
             sprintf → "Button pressed: 0"
             uart_send_rtos(...)            ← imprime normalmente
```

---

### 4.3 Causa raiz: dois problemas combinados

#### Problema 1 — `debounce_callback` sempre enfileira, inclusive `NO_BUTTON` (`keyb.c:30`)

```c
// código original — linha 30 de keyb.c
xQueueSend(keyq, &button, 0);   // ← chamado mesmo quando button == NO_BUTTON
```

A intenção do debounce é: "confirme após 50ms que o botão ainda está pressionado; só então registre o evento". A inicialização `button = NO_BUTTON` serve como sentinela — se o pino estiver LOW ao fim dos 50ms, `button` permanece como `NO_BUTTON`. O `xQueueSend` incondicional enfileira esse valor sentinela.

#### Problema 2 — `keyboard_task` não filtra `NO_BUTTON` (`main.c:427`)

```c
// código original — keyboard_task
keyb_read(&button, portMAX_DELAY);
sprintf(text, "Button pressed: %d\n\r", button);   // ← sem if (button != NO_BUTTON)
uart_send_rtos(text, strlen(text), portMAX_DELAY);
```

Qualquer valor recebido da fila — incluindo `NO_BUTTON=3` — é impresso verbatim.

---

### 4.4 Gatilho preciso: bounce elétrico no SOLTAR do botão

O motivo da raridade: a maioria dos releases vai diretamente HIGH→LOW sem borda de subida intermediária, mas **ocasionalmente o switch mecânico produz um pulso transitório** durante a descida.

```
t=0ms    Pressiona → PC13 HIGH → EXTI (borda de subida)
           DisableIRQ, timer inicia (50ms)

t=50ms   Timer dispara → PC13 HIGH (ainda segurando) → button = BUTTON_A
           EnableIRQ → xQueueSend(BUTTON_A)
           ↳ "Button pressed: 0" impresso normalmente ✓

t=52ms   SOLTA o botão → PC13 começa a descer
           Bounce mecânico no contato: HIGH → LOW → HIGH (pulso breve) → LOW
                                                     ↑
                                        BORDA DE SUBIDA → EXTI dispara novamente!
           DisableIRQ, timer inicia (mais 50ms)

t=102ms  Timer dispara → PC13 LOW (botão solto há ~50ms) → button = NO_BUTTON
           EnableIRQ → xQueueSend(NO_BUTTON=3) ← BUG
           ↳ "Button pressed: 3" impresso ✗
```

**Por que é raro:** depende do padrão físico de bounce do switch específico do botão B1 da Nucleo. A maioria dos releases produz apenas borda de descida (HIGH→LOW direta). Apenas quando a mecânica produz um pulso transitório de HIGH durante o release uma segunda borda de subida ocorre — disparando o ciclo de debounce spurious.

---

### 4.5 Problema independente identificado: `xQueueSend` com timeout 0

Além do bug principal, o código original usava:

```c
xQueueSend(keyq, &button, 0);   // timeout = 0
```

Com timeout `0`, se a fila estiver cheia (16 itens — possível com pressionamentos muito rápidos), o evento é descartado silenciosamente sem nenhum aviso. Não causa o `NO_BUTTON` impresso, mas causa **perda silenciosa de cliques**, o que pode ser confuso durante testes.

---

### 4.6 Correções aplicadas

#### Correção 1 — Filtro em `debounce_callback` (`keyb.c`)

```c
// ANTES:
HAL_NVIC_EnableIRQ(EXTI15_10_IRQn);
xQueueSend(keyq, &button, 0);

// DEPOIS:
HAL_NVIC_EnableIRQ(EXTI15_10_IRQn);
/* Correção 1: envia à fila somente se um botão válido foi confirmado.
 * Sem este filtro, NO_BUTTON era enfileirado quando o pino estava LOW no
 * momento do disparo do timer (botão solto em < 50ms, ou bounce elétrico
 * no release gerando uma segunda borda de subida). */
if (button != NO_BUTTON) {
    /* Correção 2: timeout de 10ms em vez de 0.
     * Com timeout 0, xQueueSend descartava silenciosamente o evento se a
     * fila estivesse cheia (16 itens) — perda de clique sem nenhum aviso.
     * 10ms é suficiente para a keyboard_task drenar um item da fila sem
     * impacto perceptível na responsividade. */
    xQueueSend(keyq, &button, pdMS_TO_TICKS(10));
}
```

**Efeito:** `NO_BUTTON` nunca entra na fila. O bounce no release gera um ciclo spurious de debounce, mas o filtro descarta o resultado antes de enfileirar. A borda de subida spurious continua acontecendo no hardware — só o tratamento lógico foi corrigido.

#### Correção 2 — Defesa em `keyboard_task` (`main.c`)

```c
// ANTES:
keyb_read(&button, portMAX_DELAY);
sprintf(text, "Button pressed: %d\n\r", button);
uart_send_rtos(text, strlen(text), portMAX_DELAY);

// DEPOIS:
keyb_read(&button, portMAX_DELAY);
/* Defesa extra: filtra NO_BUTTON antes de imprimir.
 * O filtro primário está em debounce_callback (keyb.c), que não enfileira
 * NO_BUTTON. Esta verificação protege contra qualquer caminho futuro que
 * possa colocar NO_BUTTON na fila inadvertidamente. */
if (button != NO_BUTTON) {
    sprintf(text, "Button pressed: %d\n\r", button);
    uart_send_rtos(text, strlen(text), portMAX_DELAY);
}
```

---

### 4.7 Por que não corrigimos a causa raiz mecânica (bounce no release)

A causa raiz verdadeira é o bounce elétrico do switch na hora do soltar. Uma solução mais robusta poderia ser:

- Configurar EXTI em `IT_RISING_FALLING` e filtrar por estado do pino em ambos os callbacks
- Debounce por contagem: confirmar N leituras consecutivas idênticas antes de aceitar o estado
- Múltiplos timers com confirmação progressiva

No entanto, essa abordagem exigiria reescrever a lógica de `keyb.c` de forma mais significativa — inadequado dado que o código é do projeto original do curso e que a correção lógica (filtrar `NO_BUTTON`) já elimina completamente o sintoma observado sem risco de regressão.

A solução adotada é o **mínimo necessário e suficiente** para o escopo do trabalho:
- O bounce no release continua ocorrendo no hardware
- O ciclo spurious de 50ms do timer continua sendo gerado
- Mas o resultado (`NO_BUTTON`) é descartado antes de chegar à task de impressão

---

---

## 5. Ação do botão: pausar/retomar a leitura do ADC (Hard Realtime)

**Data de implementação:** 2026-06-20  
**Sessão:** Adição de interação entre keyboard_task (soft realtime) e task_adc_rms (hard realtime) via controle de ciclo de vida de task pelo RTOS.

---

### 5.1 Comportamento implementado

O botão físico B1 (PC13) agora funciona como **toggle de pausa/retomada** da task de processamento ADC:

| Pressionamento | Ação | Saída UART |
|---|---|---|
| 1º clique (ADC rodando) | Suspende `task_adc_rms` | `[ADC PAUSADO] ultimo RMS congelado.` |
| 2º clique (ADC pausado) | Retoma `task_adc_rms` | `[ADC RETOMADO] atualizando RMS.` |
| Cliques seguintes | Alterna entre os dois estados | — |

O comando `rms` no shell continua funcionando durante a pausa: `adc_rms_get()` retorna o último valor calculado antes da suspensão (congelado), pois `adc_rms_value` não é apagada — apenas não é atualizada enquanto a task está suspensa.

---

### 5.2 Decisão: DMA continua rodando durante a pausa

O ADC, DMA e TIM6 operam como pipeline de hardware completamente autônomo — sem intervenção de software para cada amostra. Durante a pausa, o buffer `adc_buf[]` continua sendo preenchido e sobrescrito ciclicamente pelo DMA. A task simplesmente não lê esse buffer.

A alternativa (parar o DMA com `HAL_ADC_Stop_DMA()`) teria custo significativo: risco de interrupção no meio de uma transferência DMA, necessidade de recalibrar o ADC ao retomar (`HAL_ADCEx_Calibration_Start`), e complexidade adicional sem benefício real. A pausa é no **processamento**, não na aquisição.

---

### 5.3 Decisão de design: `vTaskSuspend` / `vTaskResume` (não flag booleana)

Duas abordagens foram avaliadas:

**Opção A — Flag booleana protegida por mutex:**
```c
// task_adc_rms verificaria a flag a cada janela:
xSemaphoreTake(adc_sem, portMAX_DELAY);   // acorda a cada 100ms mesmo pausada
if (!adc_paused) { /* processa */ }        // polling implícito a 10Hz
```
Funcional, mas gera ativações desnecessárias da task a cada 100ms apenas para verificar a flag e voltar a dormir — **polling implícito**.

**Opção B — `vTaskSuspend` / `vTaskResume`:** ✓ escolhida  
A task suspensa não consome CPU alguma — permanece no estado Suspended até `vTaskResume` ser chamado. Zero ativações desnecessárias. Semântica precisa: a task literalmente para de existir para o scheduler até ser retomada.

#### Por que `vTaskSuspend` é seguro aqui — prova pelo escalonador

O risco teórico de `vTaskSuspend` é suspender uma task que segura um mutex, causando deadlock. A análise da janela crítica de `task_adc_rms`:

```
[BLOCKED em xSemaphoreTake(adc_sem)] ← >99,9% do tempo
    ↓ (ISR DMA dá o semáforo, a cada 100ms)
[RUNNING: loop de 100 MACs float, ~5µs]
    ↓
[TAKE adc_mutex_rms]
[adc_rms_value = rms_volts]    ← 1 instrução STR
[GIVE adc_mutex_rms]
    ↓
[BLOCKED em xSemaphoreTake(adc_sem)] ← volta ao estado normal
```

`keyboard_task` roda em **prioridade 3**. `task_adc_rms` roda em **prioridade 7**. O escalonador preemptivo do FreeRTOS garante: **uma task de prioridade inferior só recebe a CPU quando todas as tasks de prioridade superior estão no estado Blocked ou Suspended**.

Portanto, no único instante em que `keyboard_task` pode executar `vTaskSuspend()`, `task_adc_rms` está necessariamente no estado Blocked aguardando `adc_sem` — **nunca no bloco de 3 instruções que segura `adc_mutex_rms`**. O deadlock é impossível por construção arquitetural, não apenas improvável.

```
keyboard_task (prio 3) executa vTaskSuspend() apenas quando:
  └─ task_adc_rms (prio 7) está em estado Blocked (adc_sem)
       └─ adc_mutex_rms NÃO está sendo segurado
            └─ vTaskSuspend é 100% seguro ✓
```

---

### 5.4 Arquivos modificados

#### `Core/Inc/adc_rms.h` — MODIFICADO

Duas novas funções públicas adicionadas:

```c
void adc_rms_pause(void);    // suspende task_adc_rms via vTaskSuspend
void adc_rms_resume(void);   // retoma via vTaskResume
```

Cada função tem comentário explicando a garantia de segurança pelo escalonador.

#### `Core/Src/adc_rms.c` — MODIFICADO

**Nova variável estática:**
```c
static TaskHandle_t adc_task_handle = NULL;
```

**Captura do handle no início de `task_adc_rms`:**
```c
adc_task_handle = xTaskGetCurrentTaskHandle();  // antes de qualquer init
```

Por que `xTaskGetCurrentTaskHandle()` e não receber o handle de fora?  
A task captura o próprio handle no momento em que o scheduler a ativa pela primeira vez. Isso mantém o encapsulamento do módulo: `main.c` não precisa armazenar nem passar o handle — `adc_rms.h` continua expondo apenas a interface pública.

**Implementação das funções:**
```c
void adc_rms_pause(void)  { if (adc_task_handle) vTaskSuspend(adc_task_handle); }
void adc_rms_resume(void) { if (adc_task_handle) vTaskResume(adc_task_handle);  }
```

O guard `if (adc_task_handle != NULL)` protege contra chamada antes do scheduler iniciar (handle ainda NULL).

#### `Core/Src/main.c` — MODIFICADO (`keyboard_task`)

```c
void keyboard_task(void *arg){
    button_t button;
    bool adc_paused = false;   /* estado local do toggle */
    keyb_init();
    while(1){
        keyb_read(&button, portMAX_DELAY);   /* bloqueante, sem polling */
        if (button != NO_BUTTON) {
            if (!adc_paused) {
                adc_rms_pause();
                adc_paused = true;
                uart_send_rtos("\r\n[ADC PAUSADO] ultimo RMS congelado.\r\n", ...);
            } else {
                adc_rms_resume();
                adc_paused = false;
                uart_send_rtos("\r\n[ADC RETOMADO] atualizando RMS.\r\n", ...);
            }
        }
    }
}
```

`adc_paused` é variável **local** da task — não há concorrência (só `keyboard_task` a lê e escreve). Sem necessidade de mutex ou seção crítica.

---

### 5.5 Interação entre tasks demonstrada

Esta funcionalidade demonstra dois conceitos de RTOS simultaneamente:

**1. Controle de ciclo de vida de task via API do RTOS**  
`keyboard_task` (soft realtime, prio 3) controla a execução de `task_adc_rms` (hard realtime, prio 7) usando `vTaskSuspend` / `vTaskResume` — tarefas de diferentes classificações temporais interagindo via objetos do RTOS.

**2. Separação entre aquisição e processamento**  
A pausa demonstra que o pipeline de hardware (TIM6 → ADC → DMA) é independente do scheduler de software. O RTOS controla apenas o processamento das amostras, não a aquisição — conceito central em sistemas embarcados de tempo real.

---

---

## 6. Tarefa de Temperatura Interna (Soft Realtime)

**Data de implementação:** 2026-07-03  
**Sessão:** Adição de leitura periódica do sensor de temperatura interno do STM32G474 via ADC5, sem nenhum componente externo.

---

### 6.1 Arquivos criados

#### `Core/Inc/temp_sensor.h` — CRIADO

Header público do módulo. Expõe apenas o necessário:

```c
void    task_temp(void *arg);  // corpo da task (registrar com xTaskCreate)
int32_t temp_get(void);         // leitura thread-safe em graus Celsius
```

Mesmo padrão de encapsulamento de `adc_rms.h`: a inicialização é interna à própria task, e a interface pública é mínima.

---

#### `Core/Src/temp_sensor.c` — CRIADO

Implementação completa da task soft realtime. Estrutura interna:

| Símbolo | Tipo | Acesso | Finalidade |
|---|---|---|---|
| `temp_mutex` | `SemaphoreHandle_t` | task temp (give/take) + outras tasks (take) | Proteção do resultado |
| `temp_value` | `volatile int32_t` | task temp (escrita) + `temp_get()` (leitura) | Temperatura em °C |
| `TEMP_VREF_MV` | `#define 3300UL` | constante | Vref real do sistema em mV |

---

### 6.2 Arquivos modificados

#### `Core/Inc/main.h` — MODIFICADO

Adicionado ao bloco `USER CODE BEGIN ET`:
```c
extern ADC_HandleTypeDef  hadc5;
```

Mesmo padrão do `extern hadc1` já existente: `hadc5` é declarado em `main.c` pelo CubeMX e precisa ser visível para `temp_sensor.c`.

#### `Core/Src/main.c` — MODIFICADO

1. **Include adicionado** (`USER CODE BEGIN Includes`):
   ```c
   #include "temp_sensor.h"
   ```

2. **Comando `temp` adicionado ao shell** (`shell_exec`):
   ```c
   } else if (strcmp(cmd, "temp") == 0) {
       int32_t t = temp_get();
       sprintf(texto, "\r\nTemperatura interna (ADC5): %d grC\r\n", (int)t);
       uart_send_rtos(texto, 0U, portMAX_DELAY);
   ```

3. **Listagem do `help` atualizada** com a nova linha:
   ```
   temp     - temperatura interna do chip em graus Celsius
   ```

4. **Criação da task** (`USER CODE BEGIN RTOS_THREADS`):
   ```c
   xTaskCreate(task_temp, "Temp Task", 256, NULL, 2, NULL);
   ```

---

### 6.3 Decisões de design

#### D1 — Por que esta tarefa foi adicionada (motivação)

O enunciado do trabalho exige demonstrar tarefas soft realtime com leitura periódica de sensores. O STM32G474 possui um sensor de temperatura interno acessível via ADC, com calibração de fábrica gravada em flash de sistema — sem necessidade de nenhum componente externo. Esta task demonstra:

- Tarefa soft realtime com período definido por `vTaskDelay`
- Uso de recurso de hardware que coexiste com o ADC1 já em operação
- Calibração de fábrica e conversão de leitura bruta para grandeza física
- Mais um exemplo de produtor/consumidor via mutex (padrão já usado por `adc_rms_value`)

#### D2 — Por que ADC5 e não ADC1

O ADC1 está em operação contínua com DMA circular a 1 kHz, disparado pelo TIM6 (task hard realtime). Adicionar o canal de temperatura ao ADC1 exigiria:

- Reconfigurar o sequenciador de ADC1 para 2 canais (`ScanConvMode = ENABLE`)
- Expandir `adc_buf[]` de 200 para 400 posições (ou usar scan com razão de decimação)
- Ajustar os callbacks `HalfCplt`/`ConvCplt` para identificar qual canal está em cada metade
- Alterar a lógica do double buffer em `adc_rms.c`

O sensor de temperatura também está disponível no ADC5 (`ADC_CHANNEL_TEMPSENSOR_ADC5` = canal 4 interno do ADC5), uma instância completamente independente. O ADC5 estava livre no projeto. Usar o ADC5 mantém o ADC1 e `adc_rms.c` intactos, sem risco de regressão na task hard realtime.

#### D3 — Escolha de prioridade 2 e justificativa

Hierarquia de prioridades do projeto após esta implementação:

| Prioridade | Task | Classificação |
|---|---|---|
| 7 | `task_adc_rms` | Hard Realtime |
| 6 | `led_task` | Soft Realtime (visual) |
| 4 | `uart_rx` (shell) | Soft Realtime (resposta ao usuário) |
| 3 | `keyboard_task`, `defaultTask` | Best Effort |
| **2** | **`task_temp`**, `Tmr Svc` | **Soft Realtime periódico / baixa urgência** |
| 1 | `sobra_cpu` | Background puro |

`task_temp` foi colocada em prioridade 2 pelas seguintes razões:

- **Abaixo de todas as tasks interativas:** uma leitura de temperatura que atrase 1–2 ticks não tem consequência perceptível. O usuário não sente diferença entre "temperatura atualizada a cada 2,000s" e "a cada 2,001s".
- **Acima de `sobra_cpu` (prio 1):** `sobra_cpu` é um loop infinito sem `vTaskDelay` — ela nunca bloqueia e queima CPU propositalmente para medir o processador disponível. Uma task com trabalho real (mesmo que mínimo) não deve competir no mesmo nível que um idle queimador.
- **Convivência com Timer Service (também prio 2):** `task_temp` fica BLOCKED em `vTaskDelay(2000ms)` por 99,9997% do tempo. Quando acorda e executa (~6 µs de polling ADC), o Timer Service está idle. No improvável caso de colisão simultânea, o escalonador aplica round-robin — ambas completam em microssegundos sem impacto observável.

#### D4 — Como funciona a calibração de fábrica

Durante a produção do chip, a ST mede a leitura do ADC do sensor de temperatura em dois pontos e grava os valores brutos em flash de sistema (região protegida, não apagável pelo usuário):

| Macro | Endereço | Condição de medição | Valor típico |
|---|---|---|---|
| `TEMPSENSOR_CAL1_ADDR` | `0x1FFF75A8` | 30°C, Vref=3,0V | ~1340 LSB |
| `TEMPSENSOR_CAL2_ADDR` | `0x1FFF75CA` | 130°C, Vref=3,0V | ~1754 LSB |

A conversão aplica interpolação linear entre os dois pontos:

```
T = (raw_norm − CAL1) × (130 − 30) / (CAL2 − CAL1) + 30

onde raw_norm = raw_leitura × Vref_sistema / Vref_calibração
             = raw × 3300 / 3000
```

**Por que normalizar pelo Vref?**  
A leitura bruta do ADC é proporcional à tensão na entrada: `raw = V_sensor × 4095 / Vref`. Se o sistema usa Vref=3,3V mas a calibração usou 3,0V, um mesmo `raw` corresponde a tensões ligeiramente diferentes. A normalização `raw × 3300/3000` converte o raw medido a 3,3V para o equivalente que teria sido lido a 3,0V — permitindo usar diretamente os valores CAL1/CAL2.

Sem essa normalização, o erro seria de aproximadamente +10°C em todo o range de medição.

A macro `__HAL_ADC_CALC_TEMPERATURE(3300, raw, ADC_RESOLUTION_12B)` implementa toda essa lógica internamente, usando `TEMPSENSOR_CAL1_ADDR`, `TEMPSENSOR_CAL2_ADDR` e `TEMPSENSOR_CAL_VREFANALOG` (3000) definidos em `stm32g4xx_ll_adc.h`.

#### D5 — Por que o tempo de execução fica bem abaixo de qualquer limite

A task `task_temp` executa o seguinte trabalho a cada ciclo de 2 segundos:

| Etapa | Tempo estimado |
|---|---|
| `HAL_ADCEx_Calibration_Start` (só na init, 1x) | ~10–50 µs |
| `HAL_ADC_Start` | < 1 µs (write de registrador) |
| `HAL_ADC_PollForConversion` | (247,5 + 12,5) ciclos / 42,5 MHz ≈ **6,1 µs** |
| `HAL_ADC_GetValue` + macro + mutex | < 1 µs |
| `HAL_ADC_Stop` | < 1 µs |
| **Total por ciclo** | **≈ 10 µs** |

Proporção de CPU usada: 10 µs / 2.000.000 µs = **0,0005%** — essencialmente zero. Por isso, a task pode ser colocada em qualquer prioridade sem impacto mensurável nas outras tasks.

Isso também justifica o uso de **polling** em vez de interrupção para aguardar a conversão: esperar 6 µs sincronamente é imperceptível para um período de 2 segundos, e evita a complexidade de criar semáforo + ISR + callback para uma espera trivial.

---

### 6.4 Fluxo de execução

```
[Scheduler inicia]
        │
        ▼
task_temp (prio 2) acorda e inicializa:
  1. HAL_ADCEx_Calibration_Start(&hadc5) → calibra ADC5
  2. xSemaphoreCreateMutex()             → temp_mutex
        │
        ▼
[loop] vTaskDelay(pdMS_TO_TICKS(2000))
        │  ← task fica em BLOCKED (0% CPU) por 2 segundos
        │
   [a cada 2s]
        │
        ▼
task_temp acorda (prio 2):
  1. HAL_ADC_Start(&hadc5)              → disparo por software
  2. HAL_ADC_PollForConversion(10ms)    → espera ~6µs
  3. HAL_ADC_GetValue()                 → raw (0–4095, 12 bits)
  4. __HAL_ADC_CALC_TEMPERATURE(3300, raw, 12B) → graus Celsius
  5. xSemaphoreTake(mutex) → temp_value = temp_c → xSemaphoreGive(mutex)
  6. HAL_ADC_Stop(&hadc5)
  7. vTaskDelay(2000ms) → BLOCKED novamente
```

---

### 6.5 Resumo das constantes

| Constante | Valor | Significado |
|---|---|---|
| `TEMP_VREF_MV` | 3300 | Vref+ do ADC5 em mV (3,3V) |
| Período da task | 2000 ms | Atualização da temperatura |
| Sampling time ADC5 | 247,5 ciclos | Mínimo obrigatório para canais internos |
| Clock ADC5 | 42,5 MHz (PCLK/4) | 170 MHz ÷ 4 |
| Tempo de conversão | ≈ 6,1 µs | (247,5 + 12,5) / 42,5 MHz |
| Stack task | 256 words | 1024 bytes (sem buffers na stack) |
| Prioridade | 2 | Abaixo de todas as tasks interativas |
| `CAL1_ADDR` | `0x1FFF75A8` | Flash de sistema: leitura ADC a 30°C |
| `CAL2_ADDR` | `0x1FFF75CA` | Flash de sistema: leitura ADC a 130°C |

---

*— Próximas seções serão adicionadas conforme novas funcionalidades forem implementadas.*
