/*
 * temp_sensor.h
 *
 * Interface pública da task soft realtime de leitura de temperatura interna.
 * Inclua este header em main.c para registrar a task e em qualquer módulo
 * que precise consultar a temperatura atual (ex: shell de comandos).
 *
 * Hardware : STM32G474RE — sensor de temperatura interno, ADC5 canal 4
 *            (ADC_CHANNEL_TEMPSENSOR_ADC5). Nenhum componente externo.
 */

#ifndef INC_TEMP_SENSOR_H_
#define INC_TEMP_SENSOR_H_

#include <stdint.h>

/*
 * task_temp — TAREFA SOFT REALTIME
 *
 * Lê a temperatura interna do STM32G474 via ADC5 a cada 2 segundos.
 * Usa vTaskDelay(pdMS_TO_TICKS(2000)) — sem polling, zero CPU consumida
 * entre leituras. Converte a leitura bruta para graus Celsius usando a
 * calibração de fábrica gravada em flash de sistema (TEMPSENSOR_CAL1/CAL2).
 *
 * Prioridade sugerida: 2 (abaixo de todas as tasks interativas).
 * Uso: xTaskCreate(task_temp, "Temp Task", 256, NULL, 2, NULL);
 */
void task_temp(void *arg);

/*
 * temp_get — leitura thread-safe da última temperatura medida
 *
 * Retorna o valor em graus Celsius (int32_t).
 * Protegida internamente por mutex — pode ser chamada de qualquer task.
 * Retorna 0 enquanto a primeira leitura não for concluída (primeiros 2s).
 */
int32_t temp_get(void);

#endif /* INC_TEMP_SENSOR_H_ */
