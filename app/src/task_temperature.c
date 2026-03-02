/*
 * @file   : task_temperature.c
 * @date   : Feb 12, 2026
 * @author : Grupo 1
 * @version: v1.0.0
 */

/********************** inclusions *******************************************/
#include "main.h"
#include "logger.h"
#include "app.h"
#include "task_temperature.h"
#include "task_temperature_attribute.h"

/********************** macros and definitions *******************************/
#define G_TASK_TEMP_CNT_INI         0ul
#define G_TASK_TEMP_TICK_CNT_INI    0ul

/* Update Rate: Measure every DEL_TEMP_XX_MAX ms (1 second) */
#define DEL_TEMP_XX_MIN             0ul
#define DEL_TEMP_XX_MAX             1000ul 

/* Internal Temp Sensor Constants (from temp_interno.txt) */
#define AVG_SLOPE                   (4.3F)
#define V_AT_25C                    (1.43F)
#define V_REF_INT                   (1.2F) /* V_DD: 3.3V */
#define ADC_MAX_VAL                 (4095.0F)
#define V_DD                        (3.3F)

/********************** external data declaration ****************************/
extern ADC_HandleTypeDef hadc1; // Defined in main.c

/********************** internal data declaration ****************************/
task_temperature_dta_t task_temperature_dta = {
    DEL_TEMP_XX_MIN, 
    ST_TEMP_IDLE, 
    0, 0, 0.0f, 0.0f
};

/********************** external data declaration ****************************/
uint32_t g_task_temperature_cnt;
volatile uint32_t g_task_temperature_tick_cnt;

/********************** internal functions definition ************************/

static void measure_temperatures(void) {
    /* --- Read Rank 1 (LM35) --- */
    HAL_ADC_Start(&hadc1); // Trigger the 1st discontinuous conversion
    if (HAL_ADC_PollForConversion(&hadc1, 10) == HAL_OK) {
        task_temperature_dta.adc_value_lm35 = HAL_ADC_GetValue(&hadc1);
    }

    /* --- Read Rank 2 (Internal Sensor) --- */
    HAL_ADC_Start(&hadc1); // Trigger the 2nd discontinuous conversion
    if (HAL_ADC_PollForConversion(&hadc1, 10) == HAL_OK) {
        task_temperature_dta.adc_value_internal = HAL_ADC_GetValue(&hadc1);
    }
    
    HAL_ADC_Stop(&hadc1);
}

static void calculate_temperatures(void) {
    float v_sense;

    /* --- LM35 Calculation --- */
    /* 10mV por grado Celsius. V_out = ADC * (3.3 / 4095) */
    v_sense = (float)task_temperature_dta.adc_value_lm35 * V_DD / ADC_MAX_VAL;
    task_temperature_dta.temp_lm35_c = v_sense / 0.01f; 

    /* --- Internal Sensor Calculation --- */
    /* Fórmula de temp_interno datasheet */
    v_sense = (float)task_temperature_dta.adc_value_internal * V_DD / ADC_MAX_VAL;
    task_temperature_dta.temp_internal_c = ((V_AT_25C - v_sense) * 1000.0f / AVG_SLOPE) + 25.0f;
}

/********************** external functions definition ************************/

void task_temperature_init(void *parameters) {
    LOGGER_LOG("  %s is running\r\n", "task_temperature");

    g_task_temperature_cnt = G_TASK_TEMP_CNT_INI;
    g_task_temperature_tick_cnt = G_TASK_TEMP_TICK_CNT_INI;
    
    // Calibration
    HAL_ADCEx_Calibration_Start(&hadc1); 
}

void task_temperature_update(void *parameters) {
    task_temperature_dta_t *p_dta = &task_temperature_dta;
    bool b_time_update_required = false;

    g_task_temperature_cnt++;

    /* Critical Section: Tick Management */
    __asm("CPSID i");
    if (G_TASK_TEMP_TICK_CNT_INI < g_task_temperature_tick_cnt) {
        g_task_temperature_tick_cnt--;
        b_time_update_required = true;
    }
    __asm("CPSIE i");

    while (b_time_update_required) {
        /* Check Tick again */
        __asm("CPSID i");
        if (G_TASK_TEMP_TICK_CNT_INI < g_task_temperature_tick_cnt) {
            g_task_temperature_tick_cnt--;
            b_time_update_required = true;
        } else {
            b_time_update_required = false;
        }
        __asm("CPSIE i");

        /* Logic Update */
        if (DEL_TEMP_XX_MIN < p_dta->tick) {
            p_dta->tick--;
        } else {
            p_dta->tick = DEL_TEMP_XX_MAX; // Reset timer

            // Simple State Machine to Measure & Calculate
            switch (p_dta->state) {
                case ST_TEMP_IDLE:
                    // Timer expired, switch to measure
                    p_dta->state = ST_TEMP_MEASURE;
                    break;

                case ST_TEMP_MEASURE:
                    measure_temperatures();
                    p_dta->state = ST_TEMP_CALCULATE;
                    break;

                case ST_TEMP_CALCULATE:
                    calculate_temperatures();
                    
                    // Log for debugging (Optional)
                    //LOGGER_LOG("T_LM35: %.2f C, T_Int: %.2f C\r\n", p_dta->temp_lm35_c, p_dta->temp_internal_c);
                    
                    p_dta->state = ST_TEMP_IDLE;
                    break;

                default:
                    p_dta->state = ST_TEMP_IDLE;
                    break;
            }
        }
    }
}
