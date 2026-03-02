/*
 * @file   : task_temperature_attribute.h
 * @date   : Feb 12, 2026
 * @author : Grupo 1
 * @version: v1.0.0
 */

 #ifndef TASK_INC_TASK_TEMPERATURE_ATTRIBUTE_H_
 #define TASK_INC_TASK_TEMPERATURE_ATTRIBUTE_H_
 
 #ifdef __cplusplus
 extern "C" {
 #endif
 
 /********************** inclusions *******************************************/
 #include <stdint.h>
 #include <stdbool.h>
 
 /********************** typedef **********************************************/
 
 /* Task States */
 typedef enum task_temperature_st {
     ST_TEMP_IDLE,       // Waiting for timer
     ST_TEMP_MEASURE,    // Acquiring data from ADC
     ST_TEMP_CALCULATE   // Converting values to Float/Celsius
 } task_temperature_st_t;
 
 /* Task Data Structure */
 typedef struct {
     uint32_t tick;
     task_temperature_st_t state;
     
     // Raw ADC Values
     uint16_t adc_value_lm35;
     uint16_t adc_value_internal;
 
     // Processed Temperature Values (Celsius)
     float temp_lm35_c;
     float temp_internal_c;
 
 } task_temperature_dta_t;
 
 /********************** external data declaration ****************************/
 extern task_temperature_dta_t task_temperature_dta;
 
 #ifdef __cplusplus
 }
 #endif
 
 #endif /* TASK_INC_TASK_TEMPERATURE_ATTRIBUTE_H_ */