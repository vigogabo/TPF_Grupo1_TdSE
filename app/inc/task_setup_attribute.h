/*
 * Copyright (c) 2023 Juan Manuel Cruz <jcruz@fi.uba.ar> <jcruz@frba.utn.edu.ar>.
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
 * @file   : task_menu_attribute.h
 * @date   : Set 26, 2023
 * @author : Juan Manuel Cruz <jcruz@fi.uba.ar> <jcruz@frba.utn.edu.ar>
 * @version	v1.0.0
 */

#ifndef TASK_INC_TASK_SETUP_ATTRIBUTE_H_
#define TASK_INC_TASK_SETUP_ATTRIBUTE_H_

/********************** CPP guard ********************************************/
#ifdef __cplusplus
extern "C" {
#endif

/********************** inclusions *******************************************/
#include <stdint.h>
#include <stdbool.h>

/********************** macros ***********************************************/

/********************** typedef **********************************************/
/* Setup Statechart - State Transition Table */
/*State Transition Table - Setup.c

------------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------+
| Current               | Event                 | [Guard]                   | Next                   | Actions                                       |
| State                 |                       |                           | State                  |                                               |
|=======================+=======================+===========================+========================+===============================================|
| ST_SETUP_IDLE          | EV_SYS_SETUP          | [SYS_ENABLED]             | ST_SETUP_MENU_MAIN     | id_param = 1;                                  |
|                        |                       |                           |                        | (opcional) init temp cursors:                  |
|                        |                       |                           |                        | vehiculos_speed = thr_speed;                   |
|                        |                       |                           |                        | vehiculos_block = thr_block;                   |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_MAIN     | EV_SETUP_ESCAPE       |                           | ST_SETUP_IDLE          | id_param = 1;                                  |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_MAIN     | EV_SETUP_ENTER        |                           | ST_SETUP_MENU_1        | (displayClear)                                 |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_1        | EV_SETUP_ESCAPE       |                           | ST_SETUP_MENU_MAIN     | id_param = 1;                                  |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_1        | EV_SETUP_NEXT         |                           | ST_SETUP_MENU_1        | id_param = (id_param % 2) + 1;                 |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_1        | EV_SETUP_ENTER        | [id_param == 1]           | ST_SETUP_MENU_2_SPEED  | vehiculos_speed = thr_speed;                   |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_1        | EV_SETUP_ENTER        | [id_param == 2]           | ST_SETUP_MENU_2_BLOCK  | vehiculos_block = thr_block;                   |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_SPEED  | EV_SETUP_ESCAPE       |                           | ST_SETUP_MENU_1        | vehiculos_speed = 1;                           |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_SPEED  | EV_SETUP_NEXT         |                           | ST_SETUP_MENU_2_SPEED  | vehiculos_speed = (vehiculos_speed % 9) + 1;   |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_SPEED  | EV_SETUP_ENTER        | [vehiculos_speed < thr_block] | ST_SETUP_MENU_1    | thr_speed = vehiculos_speed;                   |
|                        |                       |                           |                        | (opcional) g_thr_speed = thr_speed;            |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_SPEED  | EV_SETUP_ENTER        | [vehiculos_speed >= thr_block] | ST_SETUP_MENU_2_SPEED | (no guarda / mostrar error)                |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_BLOCK  | EV_SETUP_ESCAPE       |                           | ST_SETUP_MENU_1        | vehiculos_block = 1;                           |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_BLOCK  | EV_SETUP_NEXT         |                           | ST_SETUP_MENU_2_BLOCK  | vehiculos_block = (vehiculos_block % 9) + 1;   |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_BLOCK  | EV_SETUP_ENTER        | [thr_speed < vehiculos_block] | ST_SETUP_MENU_1    | thr_block = vehiculos_block;                   |
|                        |                       |                           |                        | (opcional) g_thr_block = thr_block;            |
|-----------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------|
| ST_SETUP_MENU_2_BLOCK  | EV_SETUP_ENTER        | [thr_speed >= vehiculos_block] | ST_SETUP_MENU_2_BLOCK | (no guarda / mostrar error)                |
------------------------+-----------------------+---------------------------+------------------------+-----------------------------------------------+
 * */


/* Events to excite Task Menu */
typedef enum task_setup_ev {EV_SETUP_IDLE,
						    EV_SYS_NORMAL,
						    EV_SETUP_ENTER,
						    EV_SETUP_NEXT,
						    EV_SETUP_ESCAPE,
							EV_SYSTEM_ENABLE = 250,      /* Enable system (Setup->IDLE, Normal->ACTIVE) */
							EV_SYSTEM_DISABLE = 251,     /* Disable system (both FSM->OFF) */
							EV_MODE_SETUP_ENABLE = 252,   /* Switch to Setup mode (Setup->MENU_MAIN, Normal->IDLE) */
							EV_MODE_SETUP_DISABLE = 253   /* Switch to Normal mode (Setup->IDLE, Normal->ACTIVE) */
						} task_setup_ev_t;

/* State of Task Menu */
typedef enum task_setup_st {ST_SETUP_OFF,
							ST_SETUP_IDLE,
						   ST_SETUP_MENU_MAIN,
						   ST_SETUP_MENU_1,
						   ST_SETUP_MENU_2_SPEED,
						   ST_SETUP_MENU_2_BLOCK} task_setup_st_t;

/* Data of Task Setup */
typedef struct
{
	uint32_t		tick;
	task_setup_st_t	state;
	task_setup_ev_t	event;
	bool			flag;

	bool SYS_ENABLED;
	/* UI variables (cursor / edición) */
	int32_t id_param;            // 1 => SPEED, 2 => BLOCK
	int32_t vehiculos_speed;     // valor temporal edición (1..9)
	int32_t vehiculos_block;     // valor temporal edición (1..9)

	/* Parámetros configurados (salida de setup) */
	int32_t thr_speed;           // umbral de autos para bajar velocidad
	int32_t thr_block;           // umbral para bloquear túnel


} task_setup_dta_t;


/********************** external data declaration ****************************/
extern task_setup_dta_t task_setup_dta;

/********************** external functions declaration ***********************/

/********************** End of CPP guard *************************************/
#ifdef __cplusplus
}
#endif

#endif /* TASK_INC_TASK_SETUP_ATTRIBUTE_H_ */

/********************** end of file ******************************************/
