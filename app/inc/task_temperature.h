/*
 * @file   : task_temperature.h
 * @date   : Feb 12, 2026
 * @author : Grupo 1
 * @version: v1.0.0
 */

 #ifndef TASK_INC_TASK_TEMPERATURE_H_
 #define TASK_INC_TASK_TEMPERATURE_H_
 
 #ifdef __cplusplus
 extern "C" {
 #endif
 
 /********************** inclusions *******************************************/
 #include "task_temperature_attribute.h"
 
 /********************** external data declaration ****************************/
 extern uint32_t g_task_temperature_cnt;
 extern volatile uint32_t g_task_temperature_tick_cnt;
 
 /********************** external functions declaration ***********************/
 void task_temperature_init(void *parameters);
 void task_temperature_update(void *parameters);
 
 #ifdef __cplusplus
 }
 #endif
 
 #endif /* TASK_INC_TASK_TEMPERATURE_H_ */