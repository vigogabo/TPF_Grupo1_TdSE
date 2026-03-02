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
 * @file   : task_normal_interface.c
 * @date   : Set 26, 2023
 * @author : Juan Manuel Cruz <jcruz@fi.uba.ar> <jcruz@frba.utn.edu.ar>
 * @version	v1.0.0
 */

/********************** inclusions *******************************************/
/* Project includes. */
#include "main.h"
#include "task_normal_attribute.h"

/* Demo includes. */
#include "logger.h"
#include "dwt.h"

/* Application & Tasks includes. */
#include "board.h"
#include "app.h"

/********************** macros and definitions *******************************/
#define EVENT_UNDEFINED	(255u)
#define MAX_EVENTS		(16u)

/********************** internal data declaration ****************************/

/********************** internal functions declaration ***********************/

/********************** internal data definition *****************************/
struct
{
	uint32_t	head;
	uint32_t	tail;
	uint32_t	count;
	task_normal_ev_t	queue[MAX_EVENTS];
} queue_task_normal;

/********************** external data declaration ****************************/

/********************** external functions definition ************************/
void init_queue_event_task_normal(void)
{
	queue_task_normal.head  = 0u;
	queue_task_normal.tail  = 0u;
	queue_task_normal.count = 0u;

    for (uint32_t i = 0u; i < MAX_EVENTS; i++) {
    	queue_task_normal.queue[i] = (task_normal_ev_t)EVENT_UNDEFINED;
    }
}

void put_event_task_normal(task_normal_ev_t event)
{
    queue_task_normal.count++;
    queue_task_normal.queue[queue_task_normal.head++] = event;

    if (MAX_EVENTS == queue_task_normal.head) {
        queue_task_normal.head = 0u;
    }
}

task_normal_ev_t get_event_task_normal(void)
{
    task_normal_ev_t event;

    queue_task_normal.count--;
    event = queue_task_normal.queue[queue_task_normal.tail];
    queue_task_normal.queue[queue_task_normal.tail++] = (task_normal_ev_t)EVENT_UNDEFINED;

    if (MAX_EVENTS == queue_task_normal.tail) {
        queue_task_normal.tail = 0u;
    }

    return event;
}

bool any_event_task_normal(void)
{
    return (queue_task_normal.head != queue_task_normal.tail);
}

/********************** end of file ******************************************/
/*
 * task_normal_interface.c
 *
 *  Created on: Feb 19, 2026
 *      Author: Administrator
 */


