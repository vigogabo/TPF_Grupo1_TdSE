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
 *
 * @file   : task_menu.c
 * @date   : Set 26, 2023
 * @author : Juan Manuel Cruz <jcruz@fi.uba.ar> <jcruz@frba.utn.edu.ar>
 * @version	v1.0.0
 */

/********************** inclusions *******************************************/
/* Project includes. */
#include "main.h"

/* Demo includes. */
#include "logger.h"
#include "dwt.h"

/* Application & Tasks includes. */
#include "board.h"
#include "app.h"
#include "display.h"
#include "task_setup_attribute.h"
#include "task_setup_interface.h"
#include "task_normal_attribute.h"
#include "task_temperature_attribute.h"
#include <stdio.h>
#include <string.h>

/********************** macros and definitions *******************************/
#define G_TASK_SET_CNT_INI			0ul
#define G_TASK_SET_TICK_CNT_INI		0ul

#define DEL_SET_XX_MIN              0ul
#define DEL_SET_XX_MED              50ul
#define DEL_SET_XX_MAX              250ul // era 500

#define SET_MIN_VAL                 1
#define SET_MAX_VAL                 9

#define EVENT_ERR_TICKS             5u   /* ~1s si DEL_SET_XX_MAX ~200ms */

/********************** internal data declaration ****************************/
task_setup_dta_t task_setup_dta =
{
    DEL_SET_XX_MIN,
    ST_SETUP_IDLE,
    EV_SETUP_IDLE,
    false,

    /* Guard */
    false,      /* SYS_ENABLED */

    /* UI */
    1,          /* id_param */
    2,          /* vehiculos_speed (tmp) */
    9,          /* vehiculos_block (tmp) */

    /* Params persistentes */
    2,          /* thr_speed */
    9           /* thr_block */
};


#define SETUP_DTA_QTY (sizeof(task_setup_dta)/sizeof(task_setup_dta_t))

/********************** internal functions declaration ***********************/
static int32_t clamp_i32(int32_t v, int32_t lo, int32_t hi);
static void lcd_print_line(uint8_t row, const char *text);

static void lcd_show_main(void);
static void lcd_show_idle(const task_normal_dta_t *nd, const task_temperature_dta_t *td, bool force_redraw);
static void lcd_show_menu1(const task_setup_dta_t *d, bool force_redraw);
static void lcd_show_edit_speed(const task_setup_dta_t *d, bool force_redraw);
static void lcd_show_edit_block(const task_setup_dta_t *d, bool force_redraw);
static void lcd_show_system_disabled(bool force_redraw);
static void lcd_show_error(const char *msg);

static bool validate_speed(int32_t cand_speed, int32_t thr_block);
static bool validate_block(int32_t thr_speed, int32_t cand_block);

/********************** internal data definition *****************************/
const char *p_task_setup   = "Task Setup (Tunnel Parameters)";
const char *p_task_setup_  = "Non-Blocking & Update By Time Code";

/********************** external data declaration ****************************/
uint32_t g_task_setup_cnt;
volatile uint32_t g_task_setup_tick_cnt;

/********************** internal runtime *************************************/
static uint32_t s_err_cnt = 0u;
static bool s_force_redraw = true;
static int32_t s_prev_id_param = -1;
static int32_t s_prev_edit_speed = -1;
static int32_t s_prev_edit_block = -1;
static int32_t s_prev_cars = -1;
static int32_t s_prev_speed = -1;
static int32_t s_prev_lm35 = -1;
static int32_t s_prev_temp_int = -1;
char l0[17];
char l1[17];

const uint8_t degree_char[8] = {
    0b01100,
    0b10010,
    0b10010,
    0b01100,
    0b00000,
    0b00000,
    0b00000,
    0b00000
};
/********************** external functions definition ************************/
void task_setup_init(void *parameters)
{
    task_setup_dta_t *p_task_setup_dta;
    task_setup_st_t   state;
    task_setup_ev_t   event;
    bool              b_event;

	/* Print out: Task Initialized */
    LOGGER_LOG("  %s is running - %s\r\n", GET_NAME(task_setup_init), p_task_setup);
    LOGGER_LOG("  %s is a %s\r\n", GET_NAME(task_setup), p_task_setup_);

    g_task_setup_cnt = G_TASK_SET_CNT_INI;

    /* Print out: Task execution counter */
    LOGGER_LOG("   %s = %lu\r\n", GET_NAME(g_task_setup_cnt), g_task_setup_cnt);

    init_queue_event_task_setup();

    /* Update Task Setup Data Pointer */
    p_task_setup_dta = &task_setup_dta;

    /* Print out: Task execution FSM */
    state = p_task_setup_dta->state;
    LOGGER_LOG("   %s = %lu", GET_NAME(state), (uint32_t)state);

    event = p_task_setup_dta->event;
    LOGGER_LOG("   %s = %lu", GET_NAME(event), (uint32_t)event);

    b_event = p_task_setup_dta->flag;
    LOGGER_LOG("   %s = %s\r\n", GET_NAME(b_event), (b_event ? "true" : "false"));

    /* LCD 16x2 en modo 4 bits */
    displayInit(DISPLAY_CONNECTION_GPIO_4BITS);
    displayCustomCharCreate(1, degree_char);
    displayCharPositionWrite(0, 0);
    displayStringWrite("TdSE - TPF Tunel");

    displayCharPositionWrite(0, 1);
    displayStringWrite("Setup Ready");


    g_task_setup_tick_cnt = G_TASK_SET_TICK_CNT_INI;
}

void task_setup_update(void *parameters)
{
	task_setup_dta_t *p_task_setup_dta;
	static task_normal_dta_t *p_task_normal_dta = &task_normal_dta;
	static task_temperature_dta_t *p_task_temperature_dta = &task_temperature_dta;
	bool b_time_update_required = false;

	/* Update Task Menu Counter */
	g_task_setup_cnt++;

    /* Protect shared resource (g_task_setup_tick) */
    __asm("CPSID i"); /* disable interrupts */
    if (G_TASK_SET_TICK_CNT_INI < g_task_setup_tick_cnt)
    {
        g_task_setup_tick_cnt--;
        b_time_update_required = true;
    }
    __asm("CPSIE i"); /* enable interrupts */

    while (b_time_update_required)
    {
        /* Protect shared resource (g_task_setup_tick) */
        __asm("CPSID i"); /* disable interrupts */
        if (G_TASK_SET_TICK_CNT_INI < g_task_setup_tick_cnt)
        {
       	 g_task_setup_tick_cnt--;
            b_time_update_required = true;
        }
        else
        {
            b_time_update_required = false;
        }
        __asm("CPSIE i"); /* enable interrupts */


        /* Update Task Setup Data Pointer */
        p_task_setup_dta = &task_setup_dta;

        /* Error countdown */
        if (s_err_cnt > 0u)
        {
            s_err_cnt--;
            if (s_err_cnt == 0u)
                s_force_redraw = true;
        }

        if (DEL_SET_XX_MIN < p_task_setup_dta->tick)
        {
            p_task_setup_dta->tick--;
        }
        else
        {
            p_task_setup_dta->tick = DEL_SET_XX_MAX;

            if (true == any_event_task_setup())
            {
                p_task_setup_dta->flag = true;
                p_task_setup_dta->event = get_event_task_setup();
            }
            else
            {
                p_task_setup_dta->flag = false;
                p_task_setup_dta->event = EV_SETUP_IDLE;
            }

            /* Si estamos mostrando error, ignoro inputs */
            if (s_err_cnt > 0u)
            {
                p_task_setup_dta->flag = false;
                p_task_setup_dta->event = EV_SETUP_IDLE;
            }

            if ((p_task_setup_dta->flag) && (p_task_setup_dta->event == EV_SYSTEM_DISABLE))
            {
               p_task_setup_dta->state = ST_SETUP_OFF;
               displayClear();
           	   p_task_setup_dta->flag = false;
           	   s_force_redraw = true;
            }


            switch (p_task_setup_dta->state)
            {
            	case ST_SETUP_OFF:
            		lcd_show_system_disabled(s_force_redraw);
            		s_force_redraw = false;
            		if(p_task_setup_dta->flag && p_task_setup_dta->event == EV_SYSTEM_ENABLE)
            		{
            			p_task_setup_dta->state = ST_SETUP_IDLE;
            			p_task_setup_dta->flag = false;
            			s_force_redraw = true;
            		}
            	break;

                case ST_SETUP_IDLE:
					//LOGGER_LOG("Setup: IDLE \r\n");

                	lcd_show_idle(p_task_normal_dta, p_task_temperature_dta, s_force_redraw);
                	s_force_redraw = false;
                    /* Entrar a setup */
                    if ((true == p_task_setup_dta->flag) &&
                        (EV_MODE_SETUP_ENABLE == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;

                        p_task_setup_dta->id_param = 1;
                        p_task_setup_dta->vehiculos_speed = clamp_i32(p_task_setup_dta->thr_speed, SET_MIN_VAL, SET_MAX_VAL);
                        p_task_setup_dta->vehiculos_block = clamp_i32(p_task_setup_dta->thr_block, SET_MIN_VAL, SET_MAX_VAL);

                        p_task_setup_dta->state = ST_SETUP_MENU_MAIN;
                        s_force_redraw = true;
                        displayClear();
                    }
                    break;

                case ST_SETUP_MENU_MAIN:
					//LOGGER_LOG("Setup: Menu Main \r\n");


                    if (s_force_redraw)
                    {
                        lcd_show_main();
                        s_force_redraw = false;
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_MODE_SETUP_DISABLE == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->id_param = 1;
                        p_task_setup_dta->state = ST_SETUP_IDLE;
                        s_force_redraw = true;
                        displayClear();
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ENTER == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->state = ST_SETUP_MENU_1;
                        s_force_redraw = true;
                        displayClear();
                    }
                    break;
                case ST_SETUP_MENU_1:
					//LOGGER_LOG("Setup: Menu 1 \r\n");

                	lcd_show_menu1(p_task_setup_dta, s_force_redraw);
                	s_force_redraw = false;

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ESCAPE == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->id_param = 1;
                        p_task_setup_dta->state = ST_SETUP_MENU_MAIN;
                        s_force_redraw = true;
                        displayClear();
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_NEXT == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->id_param = (p_task_setup_dta->id_param % 2) + 1;
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ENTER == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;

                        if (p_task_setup_dta->id_param == 1)
                        {
                            p_task_setup_dta->vehiculos_speed = clamp_i32(p_task_setup_dta->thr_speed, SET_MIN_VAL, SET_MAX_VAL);
                            p_task_setup_dta->state = ST_SETUP_MENU_2_SPEED;
                        }
                        else
                        {
                            p_task_setup_dta->vehiculos_block = clamp_i32(p_task_setup_dta->thr_block, SET_MIN_VAL, SET_MAX_VAL);
                            p_task_setup_dta->state = ST_SETUP_MENU_2_BLOCK;
                        }

                        s_force_redraw = true;
                    }
                    break;


					break;

                case ST_SETUP_MENU_2_SPEED:
					//LOGGER_LOG("Setup: Menu Speed \r\n");

                	lcd_show_edit_speed(p_task_setup_dta, s_force_redraw);
                	s_force_redraw = false;

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ESCAPE == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->vehiculos_speed = SET_MIN_VAL;
                        p_task_setup_dta->state = ST_SETUP_MENU_1;
                        s_force_redraw = true;
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_NEXT == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->vehiculos_speed = (p_task_setup_dta->vehiculos_speed % SET_MAX_VAL) + 1;
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ENTER == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;

                        if (validate_speed(p_task_setup_dta->vehiculos_speed, p_task_setup_dta->thr_block))
                        {
                            p_task_setup_dta->thr_speed = p_task_setup_dta->vehiculos_speed;
                            p_task_normal_dta->param_thr_speed= p_task_setup_dta->thr_speed;
                            p_task_setup_dta->state = ST_SETUP_MENU_1;
                            s_force_redraw = true;
                        }
                        else
                        {
                            lcd_show_error("speed>=block");
                            s_err_cnt = EVENT_ERR_TICKS;
                            s_force_redraw = false;
                        }
                    }
                    break;

                case ST_SETUP_MENU_2_BLOCK:
					//LOGGER_LOG("Setup: Menu Block \r\n");

                	lcd_show_edit_block(p_task_setup_dta, s_force_redraw);
                	s_force_redraw = false;

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ESCAPE == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->vehiculos_block = SET_MIN_VAL; /* como tu diagrama */
                        p_task_setup_dta->state = ST_SETUP_MENU_1;
                        s_force_redraw = true;
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_NEXT == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;
                        p_task_setup_dta->vehiculos_block = (p_task_setup_dta->vehiculos_block % SET_MAX_VAL) + 1;
                    }

                    if ((true == p_task_setup_dta->flag) && (EV_SETUP_ENTER == p_task_setup_dta->event))
                    {
                        p_task_setup_dta->flag = false;

                        if (validate_block(p_task_setup_dta->thr_speed, p_task_setup_dta->vehiculos_block))
                        {
                            p_task_setup_dta->thr_block = p_task_setup_dta->vehiculos_block;
                            p_task_normal_dta->param_thr_block= p_task_setup_dta->thr_block;
                            p_task_setup_dta->state = ST_SETUP_MENU_1;
                            s_force_redraw = true;
                        }
                        else
                        {
                            lcd_show_error("block<=speed");
                            s_err_cnt = EVENT_ERR_TICKS;
                            s_force_redraw = false;
                        }
                    }
                    break;

                default:
                    p_task_setup_dta->tick  = DEL_SET_XX_MIN;
                    p_task_setup_dta->state = ST_SETUP_IDLE;
                    p_task_setup_dta->event = EV_SETUP_IDLE;
                    p_task_setup_dta->flag  = false;
                    s_force_redraw = true;
                    break;
			}
		}
	}
}

/********************** internal functions definition ************************/
static int32_t clamp_i32(int32_t v, int32_t lo, int32_t hi)   // usada para que thr_speed y thr_block nunca salgan de su rango
{
    if (v < lo) return lo;
    if (v > hi) return hi;
    return v;
}

static void lcd_print_line(uint8_t row, const char *text)     // Escribe una línea completa del LCD
{
    char buf[17];
    memset(buf, ' ', sizeof(buf));
    buf[16] = '\0';

    for (uint8_t i = 0; i < 16 && text[i] != '\0'; i++)
        buf[i] = text[i];

    displayCharPositionWrite(0, row);
    displayStringWrite(buf);
}

static void lcd_show_main(void)                               // Muestra la pantalla principal del setup
{
    displayClear();
    lcd_print_line(0, "SETUP MODE");
    lcd_print_line(1, "Ent=Menu Esc=Out");
}

static void lcd_show_idle(const task_normal_dta_t *nd, const task_temperature_dta_t *td, bool force_redraw)// Muestra la pantalla con los parametros de operacion
{
    int temp_ext = (int)td->temp_lm35_c;
    int temp_int = (int)td->temp_internal_c;

    /* 1. Draw static template on entry */
    if (force_redraw) {
        displayClear();
        char l0[17], l1[17];
        snprintf(l0, sizeof(l0), "Autos:%2ld Ex:%2d%cC", (long)nd->cars_in_tunnel, temp_ext, 1);
        snprintf(l1, sizeof(l1), "V.max:%2ld In:%2d%cC", (long)nd->current_max_speed, temp_int, 1);

        displayCharPositionWrite(0, 0);
        displayStringWrite(l0);
        displayCharPositionWrite(0, 1);
        displayStringWrite(l1);

        s_prev_cars = nd->cars_in_tunnel;
        s_prev_speed = nd->current_max_speed;
        s_prev_lm35 = temp_ext;
        s_prev_temp_int = temp_int;
    }
    /* 2. Partial updates */
    else {
        char val_str[4];

        if (nd->cars_in_tunnel != s_prev_cars) {
            snprintf(val_str, sizeof(val_str), "%2ld", (long)nd->cars_in_tunnel);
            displayCharPositionWrite(6, 0);
            displayStringWrite(val_str);
            s_prev_cars = nd->cars_in_tunnel;
        }

        if (temp_ext != s_prev_lm35) {
            snprintf(val_str, sizeof(val_str), "%2d", temp_ext);
            displayCharPositionWrite(12, 0);
            displayStringWrite(val_str);
            s_prev_lm35 = temp_ext;
        }

        if (nd->current_max_speed != s_prev_speed) {
            snprintf(val_str, sizeof(val_str), "%2ld", (long)nd->current_max_speed);
            displayCharPositionWrite(6, 1);
            displayStringWrite(val_str);
            s_prev_speed = nd->current_max_speed;
        }

        if (temp_int != s_prev_temp_int) {
            snprintf(val_str, sizeof(val_str), "%2d", temp_int);
            displayCharPositionWrite(12, 1);
            displayStringWrite(val_str);
            s_prev_temp_int = temp_int;
        }
    }
}


static void lcd_show_menu1(const task_setup_dta_t *d, bool force_redraw) // Muestra el menú de selección de parámetro
{
	/* 1. Draw static template on entry */
	    if (force_redraw) {
	        displayClear();
	        lcd_print_line(0, " thr_speed");
	        lcd_print_line(1, " thr_block");
	        s_prev_id_param = -1; /* Force the cursor to draw the first time */
	    }

	    /* 2. Update just the cursor if it moved */
	    if (s_prev_id_param != d->id_param) {
	        displayCharPositionWrite(0, 0);
	        displayStringWrite(" ");
	        displayCharPositionWrite(0, 1);
	        displayStringWrite(" ");

	        displayCharPositionWrite(0, (d->id_param == 1) ? 0 : 1);
	        displayStringWrite(">");

	        s_prev_id_param = d->id_param;
	    }
}

static void lcd_show_edit_speed(const task_setup_dta_t *d, bool force_redraw)    // Muestra la pantalla de edición de thr_speed
{
	/* 1. Draw static template on entry */
	    if (force_redraw) {
	        displayClear();
	        lcd_print_line(0, "thr_speed=");
	        lcd_print_line(1, "Next chg Ent ok");
	        s_prev_edit_speed = -1;
	    }

	    /* 2. Update just the number (Starts at Col 10) */
	    if (s_prev_edit_speed != d->vehiculos_speed) {
	        char val_str[4];
	        snprintf(val_str, sizeof(val_str), "%2ld", (long)d->vehiculos_speed);
	        displayCharPositionWrite(10, 0);
	        displayStringWrite(val_str);
	        s_prev_edit_speed = d->vehiculos_speed;
	    }
}

static void lcd_show_edit_block(const task_setup_dta_t *d, bool force_redraw)    // Idem pero para thr_block
{
	/* 1. Draw static template on entry */
	    if (force_redraw) {
	        displayClear();
	        lcd_print_line(0, "thr_block=");
	        lcd_print_line(1, "Next chg Ent ok");
	        s_prev_edit_block = -1;
	    }

	    /* 2. Update just the number (Starts at Col 10) */
	    if (s_prev_edit_block != d->vehiculos_block) {
	        char val_str[4];
	        snprintf(val_str, sizeof(val_str), "%2ld", (long)d->vehiculos_block);
	        displayCharPositionWrite(10, 0);
	        displayStringWrite(val_str);
	        s_prev_edit_block = d->vehiculos_block;
	    }
}

static void lcd_show_system_disabled(bool force_redraw)
{
    if (force_redraw) {
        displayClear();
        lcd_print_line(0, "Sistema");
        lcd_print_line(1, "Desactivado");
    }
}


static void lcd_show_error(const char *msg)                   // Muestra mensaje de error
{
    displayClear();
    lcd_print_line(0, "ERROR");
    lcd_print_line(1, msg);
}

static bool validate_speed(int32_t cand_speed, int32_t thr_block)   // Si no se cumple, no guarda el valor.
{
    return (cand_speed < thr_block - 1);
}

static bool validate_block(int32_t thr_speed, int32_t cand_block)   // Si no se cumple, no guarda el valor.
{
    return (thr_speed < cand_block - 1);
}

/********************** end of file ******************************************/
