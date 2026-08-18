/*
 * adc_rms.h
 *
 * Interface pública da task hard realtime de leitura ADC + cálculo RMS.
 * Inclua este header em main.c para registrar a task e em qualquer
 * módulo que precise ler o valor RMS (ex: shell de comandos).
 */

#ifndef INC_ADC_RMS_H_
#define INC_ADC_RMS_H_

#include <stdbool.h>

/*
 * task_adc_rms — TAREFA HARD REALTIME
 *
 * Aguarda semáforo binário sinalizado pelo DMA (sem polling),
 * calcula o RMS de ADC_JANELA amostras e armazena o resultado
 * em variável global protegida por mutex.
 *
 * Uso: xTaskCreate(task_adc_rms, "ADC RMS", 256, NULL, 7, NULL);
 */
void task_adc_rms(void *arg);

/*
 * adc_rms_get — leitura thread-safe do último RMS calculado
 *
 * Retorna o valor RMS em Volts (ref. 3,3 V, 12 bits).
 * Pode ser chamada de qualquer task — protegida internamente por mutex.
 * Durante a pausa, retorna o último valor calculado antes de pausar (congelado).
 */
float adc_rms_get(void);

/*
 * adc_rms_pause — suspende o processamento da task_adc_rms
 *
 * A task para de calcular novos valores de RMS. O DMA/ADC continuam
 * operando em hardware — apenas o processamento das amostras é suspenso.
 * O último valor calculado fica congelado em adc_rms_value.
 *
 * Seguro chamar de qualquer task de prioridade < 7 (task_adc_rms).
 * Chamada de prioridade inferior garante que task_adc_rms está bloqueada
 * em xSemaphoreTake(adc_sem) — nunca segurando adc_mutex_rms.
 */
void adc_rms_pause(void);

/*
 * adc_rms_resume — retoma o processamento da task_adc_rms
 *
 * A task volta a processar amostras do DMA e atualizar adc_rms_value.
 */
void adc_rms_resume(void);

#endif /* INC_ADC_RMS_H_ */
