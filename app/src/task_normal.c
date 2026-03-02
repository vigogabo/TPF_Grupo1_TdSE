/*
 * @file   : task_normal.c
 * @date   : Feb 12, 2026
 * @author : Grupo 1
 * @version: v1.0.0
 */

 #include "main.h"

 #include "logger.h"
 #include "app.h"
 #include "task_setup_attribute.h"
 #include "task_normal_attribute.h"
 #include "task_normal_interface.h"
 #include "task_actuator_attribute.h"
 #include "task_actuator_interface.h"
 #include "task_common_events.h"
 
 /********************** macros and definitions *******************************/
 #define G_TASK_NOR_CNT_INI      0ul
 #define G_TASK_NOR_TICK_CNT_INI 0ul
 
 #define DEL_NOR_XX_MIN          0ul
 #define DEL_NOR_XX_MAX          50ul 

/********************** internal data definition *****************************/
const char *p_task_normal 		= "Task Normal (Tunnel control system FSM)";
const char *p_task_normal_ 		= "Non-Blocking & Update By Time Code";
 
 /********************** internal data declaration ****************************/
 task_normal_dta_t task_normal_dta = {
     DEL_NOR_XX_MIN, 
     ST_NORMAL_ACTIVE,
	 EV_NORMAL_IDLE,
     false, 
     0,   // cars_in_tunnel
     60,  // current_max_speed
     60,  // param_v_max
     20,  // param_v_min
     2,   // param_thr_speed
     10,  // param_delta_v
     10,  // param_thr_block
     false // sys_enabled
 };
 
 /********************** external data declaration ****************************/
 uint32_t g_task_normal_cnt;
 volatile uint32_t g_task_normal_tick_cnt;
 
 /********************** internal functions ***********************************/
 
 /* Calculates max_speed based on formula:
  * max_speed = param_v_max - param_delta_v * (cars_in_tunnel / param_thr_speed)
  */
 static void update_speed_calculation(task_normal_dta_t *dta) {
     // 1. Safety clamp: El contador de autos no puede ser negativo
     if (dta->cars_in_tunnel < 0) dta->cars_in_tunnel = 0;
     
     // 2. Escenario: Tráfico fluido (Velocidad Máxima)
     if (dta->cars_in_tunnel <= dta->param_thr_speed)
     {
         dta->current_max_speed = dta->param_v_max;
     }
     // 3. Escenario: Congestión total (Velocidad Mínima)
     // Ahora el bloqueo total empieza desde (param_thr_block - 1)
     else if (dta->cars_in_tunnel >= (dta->param_thr_block - 1))
     {
         dta->current_max_speed = dta->param_v_min;
     }
     // 4. Escenario: Transición (Interpolación Lineal ajustada)
     else
     {
         // Definimos el nuevo punto de destino un auto antes del bloqueo
         int32_t target_block = dta->param_thr_block - 1;

         int32_t num = (dta->cars_in_tunnel - dta->param_thr_speed)
                       * (dta->param_v_max - dta->param_v_min);

         int32_t den = (target_block - dta->param_thr_speed);

         // Verificación de seguridad para evitar división por cero
         if (den > 0) {
             dta->current_max_speed = dta->param_v_max - (num / den);
         } else {
             // Si los umbrales están mal configurados (den <= 0),
             // por seguridad asignamos velocidad mínima.
             dta->current_max_speed = dta->param_v_min;
         }
     }
 }
 
 static void action_system_inactive(void) {
     // Baliza: Inactive LED ON, Active LED OFF
     put_event_task_actuator(EV_LED_XX_ON,  ID_LED_SYS_INACTIVE);
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_SYS_ACTIVE);
     
     // Limiters: OFF
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MAX_SPEED);
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MIN_SPEED);
     
     // Siren: OFF
     put_event_task_actuator(EV_LED_XX_OFF, ID_BUZZER);
 }
 
 static void action_system_active_idle(void) {
     // Baliza: Active LED ON
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_SYS_INACTIVE);
     put_event_task_actuator(EV_LED_XX_ON,  ID_LED_SYS_ACTIVE);
 }
 
 static void action_max_speed(void) {
     // Limiters: Max Speed ON, Min Speed OFF
     put_event_task_actuator(EV_LED_XX_ON,  ID_LED_MAX_SPEED);
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MIN_SPEED);
     
     // Siren: OFF
     put_event_task_actuator(EV_LED_XX_OFF, ID_BUZZER);
 }
 
 static void action_min_speed(void) {
     // Limiters: Max Speed OFF, Min Speed ON
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MAX_SPEED);
     put_event_task_actuator(EV_LED_XX_ON,  ID_LED_MIN_SPEED);
     
     // Siren: OFF
     put_event_task_actuator(EV_LED_XX_OFF, ID_BUZZER);
 }

 static void action_middle_speed(void) {
	 // Limiters: Max Speed OFF, Min Speed OFF
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MAX_SPEED);
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MIN_SPEED);
     
     // Siren: OFF
     put_event_task_actuator(EV_LED_XX_OFF, ID_BUZZER);
}
 
 static void action_blocked(void) {
     // Limiters: Max OFF, Min ON (as warning)
     put_event_task_actuator(EV_LED_XX_OFF, ID_LED_MAX_SPEED);
     put_event_task_actuator(EV_LED_XX_ON,  ID_LED_MIN_SPEED);
     
     // Siren: BLINK (Ululando)
     put_event_task_actuator(EV_LED_XX_BLINK, ID_BUZZER);
 }
 
 /********************** external functions definition ************************/
 
 void task_normal_init(void *parameters) {
	 	 task_normal_dta_t *p_task_normal_dta;
	     task_normal_st_t   state;
	     task_normal_ev_t   event;
	     bool              b_event;

	 	/* Print out: Task Initialized */
	     LOGGER_LOG("  %s is running - %s\r\n", GET_NAME(task_normal_init), p_task_normal);
	     LOGGER_LOG("  %s is a %s\r\n", GET_NAME(task_normal), p_task_normal_);

	     g_task_normal_cnt = G_TASK_NOR_CNT_INI;

	     /* Print out: Task execution counter */
	     LOGGER_LOG("   %s = %lu\r\n", GET_NAME(g_task_normal_cnt), g_task_normal_cnt);

	     init_queue_event_task_normal();

	     /* Update Task Normal Data Pointer */
	     p_task_normal_dta = &task_normal_dta;

	     /* Print out: Task execution FSM */
	     state = p_task_normal_dta->state;
	     LOGGER_LOG("   %s = %lu", GET_NAME(state), (uint32_t)state);

	     event = p_task_normal_dta->event;
	     LOGGER_LOG("   %s = %lu", GET_NAME(event), (uint32_t)event);

	     b_event = p_task_normal_dta->flag;
	     LOGGER_LOG("   %s = %s\r\n", GET_NAME(b_event), (b_event ? "true" : "false"));


	     g_task_normal_tick_cnt = G_TASK_NOR_TICK_CNT_INI;
     
	     // Set initial actuator state (System OFF)
	     action_system_inactive();
 }
 
 void task_normal_update(void *parameters) {
     task_normal_dta_t *p_dta = &task_normal_dta;
     bool b_time_update_required = false;
 
     g_task_normal_cnt++;
 
     __asm("CPSID i");	/* disable interrupts*/
     if (G_TASK_NOR_TICK_CNT_INI < g_task_normal_tick_cnt)
     {
        g_task_normal_tick_cnt--;
        b_time_update_required = true;
      }
      __asm("CPSIE i");	/* enable interrupts*/

      while (b_time_update_required)
      {
     		/* Protect shared resource (g_task_sensor_tick_cnt) */
     	__asm("CPSID i");	/* disable interrupts*/
     	if (G_TASK_NOR_TICK_CNT_INI < g_task_normal_tick_cnt)
     	{
     		g_task_normal_tick_cnt--;
     		b_time_update_required = true;
     	}
     	else
     	{
     		b_time_update_required = false;
     	}
     	__asm("CPSIE i");	/* enable interrupts*/

     	if (true == any_event_task_normal()) {
            p_dta->flag = true;
            p_dta->event = get_event_task_normal();
     	}
 
        // Global Guard: Deactivation / Error
		if ((p_dta->flag && (EV_SYS_DISABLE == p_dta->event)))
		{
				 p_dta->state = ST_NORMAL_OFF;
				 action_system_inactive();
				 p_dta->flag = false;
		}


		switch (p_dta->state) {
			case ST_NORMAL_OFF:
				/* EV_ENABLE habilita todo el sistema: Normal va directamente a ACTIVE */
				if(p_dta->flag && (EV_SYS_ENABLE == p_dta->event))
				{
					p_dta->sys_enabled = true;
					p_dta->state = ST_NORMAL_ACTIVE;
					action_system_active_idle();
					p_dta->flag = false;
					//LOGGER_LOG("Normal Mode: ACTIVE (System Enabled)\r\n");
				}
			break;
			case ST_NORMAL_IDLE:
				if (p_dta->flag && (EV_MODE_NORMAL_ENABLE == p_dta->event))
				{
					p_dta->sys_enabled = true;
					p_dta->state = ST_NORMAL_ACTIVE;
					action_system_active_idle();
					p_dta->flag = false;
					//LOGGER_LOG("Normal Mode: ACTIVE (System Enabled by Normal Button)\r\n");
				}
			break;
			case ST_NORMAL_ACTIVE:
					action_system_active_idle();
					if ((p_dta->flag && (EV_MODE_NORMAL_DISABLE == p_dta->event))){
						p_dta->state = ST_NORMAL_IDLE;
						action_system_inactive();
						p_dta->flag = false;
						//LOGGER_LOG("Normal Mode: IDLE (System Enabled by Setup Button)\r\n");
					}
					// Wait for Barrier OFF (Clear) to start
					if (p_dta->flag && (EV_NOR_BARRIER_OFF == p_dta->event)) {
						p_dta->state = ST_NORMAL_MAX_SPEED;
						action_max_speed();
						p_dta->flag = false;
						//LOGGER_LOG("Normal Mode: MAX_SPEED\r\n");
					}
			break;
			case ST_NORMAL_MAX_SPEED:
				if (p_dta->flag) {
					if (p_dta->event == EV_NOR_CAR_IN) {
						p_dta->cars_in_tunnel++;
						update_speed_calculation(p_dta);
					}
					if (p_dta->event == EV_NOR_CAR_OUT) {
						p_dta->cars_in_tunnel--;
						update_speed_calculation(p_dta);
					}

					// Guard: Speed dropped below Max
					if (p_dta->current_max_speed != p_dta->param_v_max) {
						p_dta->state = ST_NORMAL;
						action_middle_speed();
						//LOGGER_LOG("Normal Mode: MIDDLE_SPEED\r\n");
					}
					p_dta->flag = false;
				}
			break;

			case ST_NORMAL:
				if (p_dta->flag) {
					if (p_dta->event == EV_NOR_CAR_IN) {
						p_dta->cars_in_tunnel++;
						update_speed_calculation(p_dta);
					}
					if (p_dta->event == EV_NOR_CAR_OUT) {
						p_dta->cars_in_tunnel--;
						update_speed_calculation(p_dta);
					}

					// Guard: Back to Max
					if (p_dta->current_max_speed == p_dta->param_v_max) {
						p_dta->state = ST_NORMAL_MAX_SPEED;
						action_max_speed();
					}
					// Guard: Drop to Min
					else if (p_dta->current_max_speed == p_dta->param_v_min) {
						p_dta->state = ST_NORMAL_MIN_SPEED;
						action_min_speed();
						//LOGGER_LOG("Normal Mode: MIN_SPEED\r\n");
					}
					p_dta->flag = false;
				}
			break;

			case ST_NORMAL_MIN_SPEED:
				if (p_dta->flag) {
					if (p_dta->event == EV_NOR_CAR_IN) {
						p_dta->cars_in_tunnel++;
						update_speed_calculation(p_dta);
					}
					if (p_dta->event == EV_NOR_CAR_OUT) {
						p_dta->cars_in_tunnel--;
						update_speed_calculation(p_dta);
					}

					// Guard: Back up to Normal
					if (p_dta->current_max_speed != p_dta->param_v_min) {
						p_dta->state = ST_NORMAL;
						action_middle_speed();
						//LOGGER_LOG("Normal Mode: NORMAL\r\n");
					}
					// Guard: Blocked
					else if (p_dta->cars_in_tunnel >= p_dta->param_thr_block) {
						p_dta->state = ST_NORMAL_BLOCKED;
						action_blocked();
						//LOGGER_LOG("Normal Mode: BLOCKED\r\n");
					}
					p_dta->flag = false;
				}
			break;

			case ST_NORMAL_BLOCKED:
				if ((p_dta->flag) && (p_dta->event == EV_NOR_CAR_OUT)) {
						p_dta->cars_in_tunnel--;
						update_speed_calculation(p_dta);
					}

					// Guard: Unblock
					if (p_dta->cars_in_tunnel < p_dta->param_thr_block) {
						p_dta->state = ST_NORMAL_MIN_SPEED;
						action_min_speed();
						//LOGGER_LOG("Normal Mode: MIN_SPEED (Unblocked)\r\n");
					}
					p_dta->flag = false;

			break;

			default:
				p_dta->state = ST_NORMAL_IDLE;
				break;
			}
		}
}

