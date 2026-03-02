/*
 * Copyright (c) 2026 Grupo 1.
 * All rights reserved.
 *
 * @file   : task_common_events.h
 * @date   : Feb 19, 2026
 * @author : Grupo 1
 * @version: v1.0.0
 *
 * Common system events shared between tasks.
 * These events are semantically equivalent across different task event enums.
 */

#ifndef TASK_INC_TASK_COMMON_EVENTS_H_
#define TASK_INC_TASK_COMMON_EVENTS_H_

/********************** CPP guard ********************************************/
#ifdef __cplusplus
extern "C" {
#endif

/********************** inclusions *******************************************/
#include "task_setup_attribute.h"
#include "task_normal_attribute.h"

/********************** macros ***********************************************/

/* Common system events - defined here to be used by both Setup and Normal FSM
 * These can be cast to task_setup_ev_t or task_normal_ev_t as needed
 */
typedef enum task_common_ev {
    EV_ENABLE = 250,      /* Enable system (Setup->IDLE, Normal->ACTIVE) */
    EV_DISABLE = 251,     /* Disable system (both FSM->OFF) */
    EV_SYS_SETUP = 252,   /* Switch to Setup mode (Setup->MENU_MAIN, Normal->IDLE) */
    EV_NOR_ENABLE = 253   /* Switch to Normal mode (Setup->IDLE, Normal->ACTIVE) */
} task_common_ev_t;

/* Helper macros to check for common events regardless of enum type.
 * These compare numeric values to handle events from different enums correctly.
 */

/* EV_ENABLE: Habilita todo el sistema (Setup->IDLE, Normal->ACTIVE)
 * Numeric value: 0 */
#define IS_EVENT_ENABLE(ev) \
    ((uint32_t)(ev) == (uint32_t)EV_ENABLE)

/* EV_DISABLE: Deshabilita todo el sistema (ambas FSM->OFF)
 * Numeric value: 1 (same as EV_NOR_DISABLE in normal enum) */
#define IS_EVENT_DISABLE(ev) \
    ((uint32_t)(ev) == (uint32_t)EV_DISABLE)

/* EV_SYS_SETUP: Cambia a modo Setup (Setup->MENU_MAIN, Normal->IDLE)
 * Numeric value: 3 */
#define IS_EVENT_SYS_SETUP(ev) \
    ((uint32_t)(ev) == (uint32_t)EV_SYS_SETUP)

/* EV_NOR_ENABLE: Cambia a modo Normal (Setup->IDLE, Normal->ACTIVE)
 * Numeric value: 1 */
#define IS_EVENT_NOR_ENABLE(ev) \
    ((uint32_t)(ev) == (uint32_t)EV_NOR_ENABLE)

/********************** typedef **********************************************/

/********************** external data declaration ****************************/

/********************** external functions declaration ***********************/

/********************** End of CPP guard *************************************/
#ifdef __cplusplus
}
#endif

#endif /* TASK_INC_TASK_COMMON_EVENTS_H_ */

/********************** end of file ******************************************/
