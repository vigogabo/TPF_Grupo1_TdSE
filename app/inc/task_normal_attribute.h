/*
 * Copyright (c) 2026 Grupo 1 <Lipari, Juan Andrés; Luna, Lara Marco; Vigo Abad, Gabriel >.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without
 * modification, are permitted provided that the following conditions are met:
 *
 * 1. Redistributions of source code must retain the above copyright
 *    notice, this list of conditions and the following disclaimer.
 *
 * 2. Redistributions in binary form must reproduce the above copyright
 *    notice, this list of conditions and the following disclaimer in the
 *    documentation and/or other materials provided with the distribution.
 *
 * 3. Neither the name of the copyright holder nor the names of its
 *    contributors may be used to endorse or promote products derived from
 *    this software without specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
 * "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
 * LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
 * FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE
 * COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT,
 * INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES
 * (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
 * SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION)
 * HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT,
 * STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
 * IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
 * POSSIBILITY OF SUCH DAMAGE.
 *
 * @file   : task_normal_attribute.h
 * @date   : Set 26, 2023
 * @author : Grupo 1
 * @version	v1.0.0
 */

 #ifndef TASK_INC_TASK_NORMAL_ATTRIBUTE_H_
 #define TASK_INC_TASK_NORMAL_ATTRIBUTE_H_
 
 /********************** CPP guard ********************************************/
 #ifdef __cplusplus
 extern "C" {
 #endif
 

 /********************** inclusions *******************************************/
 #include <stdint.h>
 #include <stdbool.h>
 /********************** macros ***********************************************/
 
 /********************** typedef **********************************************/
 /* Normal Statechart - State Transition Table */
 /*State Transition Table - Normal.c
 
 ------------------------+-----------------------+-----------------------+-----------------------+--------------------------------------+
 | Current               | Event                 |                       | Next                  |                                      |
 | State                 | (Parameters)          | [Guard]               | State                 | Actions                              |
 |=======================+=======================+=======================+=======================+======================================|
 | ST_SYS_MENU_MAIN      | EV_SYS_MENU         	|                       | ST_SYS_MENU_1         |                                      |
 |-----------------------+-----------------------+-----------------------+-----------------------+--------------------------------------|
 | ST_SYS_MENU_1    		| EV_SYS_ESCAPE         |                       | ST_SYS_MENU_MAIN      | id_motor = 1 (REVISAR)               |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_NEXT           |                       | ST_SYS_MENU_1         | id_motor = (id_motor % 2) + 1        |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_ENTER          |                       | ST_SYS_MENU_2         |                                      |
 |-----------------------+-----------------------+-----------------------+-----------------------+--------------------------------------|
 | ST_SYS_MENU_2        	| EV_SYS_ESCAPE         |                       | ST_SYS_MENU_1         | task_motor = 1 (REVISAR)             |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_NEXT           |                       | ST_SYS_MENU_2         | task_motor = (task_motor % 3) + 1    |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_ENTER          | [task_motor == 1]     | ST_SYS_MENU_3_POWER   |                                      |
 |                       |                       +-----------------------+-----------------------+--------------------------------------|
 |                       |                       | [task_motor == 2]     | ST_SYS_MENU_3_SPEED   |                                      |
 |                       |                       +-----------------------+-----------------------+--------------------------------------|
 |						|						| [task_motor == 3]     | ST_SYS_MENU_3_SPIN    |                                      |
 |-----------------------+-----------------------+-----------------------+-----------------------+--------------------------------------|
 | ST_SYS_MENU_3_POWER	| EV_SYS_ESCAPE         |                       | ST_SYS_MENU_2         | cursor_power = 1 (REVISAR)           |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_NEXT           |                       | ST_SYS_MENU_3         | cursor_power = (cursor_power % 2) + 1|
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_ENTER          |                       | ST_SYS_MENU_3         | save_power_motor(cursor_power)       |
 |-----------------------+-----------------------+-----------------------+-----------------------+--------------------------------------|
 | ST_SYS_MENU_3_SPEED	| EV_SYS_ESCAPE         |                       | ST_SYS_MENU_2         | cursor_speed = 0 (REVISAR)           |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_NEXT           |                       | ST_SYS_MENU_3         | cursor_speed = (cursor_speed % 9)    |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_ENTER          |                       | ST_SYS_MENU_3         | save_speed_motor(cursor_speed)       |
 |-----------------------+-----------------------+-----------------------+-----------------------+--------------------------------------|
 | ST_SYS_MENU_3_POWER	| EV_SYS_ESCAPE         |                       | ST_SYS_MENU_2         | cursor_spin = 1 (REVISAR)            |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_NEXT           |                       | ST_SYS_MENU_3         | cursor_spin = (cursor_spin % 2) + 1  |
 |                       +-----------------------+-----------------------+-----------------------+--------------------------------------|
 |                       | EV_SYS_ENTER          |                       | ST_SYS_MENU_3         | save_spin_motor(cursor_spin)         |
 ------------------------+-----------------------+-----------------------+-----------------------+---------------------------------------
  * */
 
 /* Events to excite Task Normal */
 typedef enum task_normal_ev {  EV_NORMAL_IDLE,            // Idle, waiting for activation       
                                EV_NOR_BARRIER_OFF,     // Barrier Clear (No obstruction)
                                EV_NOR_BARRIER_ON,      // Barrier Interrupted (Obstruction)
                                EV_NOR_CAR_IN,          // Car entering
                                EV_NOR_CAR_OUT,          // Car exiting
                                EV_SYS_ENABLE = 250,      /* Enable system (Setup->IDLE, Normal->ACTIVE) */
                                EV_SYS_DISABLE = 251,     /* Disable system (both FSM->OFF) */
                                EV_MODE_NORMAL_DISABLE = 252,   /* Switch to Setup mode (Setup->MENU_MAIN, Normal->IDLE) */
                                EV_MODE_NORMAL_ENABLE = 253   /* Switch to Normal mode (Setup->IDLE, Normal->ACTIVE) */
                                } task_normal_ev_t;
 
 /* State of Task Normal */
 typedef enum task_normal_st {	ST_NORMAL_OFF,
                                ST_NORMAL_IDLE,         // System waiting for activation
                                ST_NORMAL_ACTIVE,       // Active, waiting for Barrier Clear
                                ST_NORMAL_MAX_SPEED,    // Max Speed allowed
                                ST_NORMAL,              // Speed dropping
                                ST_NORMAL_MIN_SPEED,    // Min Speed enforced
                                ST_NORMAL_BLOCKED       // Tunnel Full
                                } task_normal_st_t;
 
 typedef enum {NUL, ON,  OFF} task_motor_power_t;
 
 typedef enum {NULO, LEFT,  RIGHT} task_motor_spin_t;
 
 typedef struct {
    uint32_t tick;
    task_normal_st_t state;
    task_normal_ev_t event;
    bool flag;

    /* Operational Variables */
    int32_t cars_in_tunnel;    // Current vehicle count
    int32_t current_max_speed; // Calculated speed limit

    /* System Parameters */
    int32_t param_v_max;       // Maximum Speed Limit
    int32_t param_v_min;       // Minimum Speed Limit
    int32_t param_thr_speed;   // Cars needed to drop speed by delta_v
    int32_t param_delta_v;     // Speed reduction step
    int32_t param_thr_block;   // Max cars allowed (Blocking threshold)
    
    bool sys_enabled;          // Guard for System Enabled/Disabled
} task_normal_dta_t;
 
 /********************** external data declaration ****************************/
 extern task_normal_dta_t task_normal_dta;  
 
 /********************** End of CPP guard *************************************/
 #ifdef __cplusplus
 }
 #endif
 #endif /* TASK_INC_TASK_NORMAL_ATTRIBUTE_H_ */
 /********************** end of file ******************************************/
