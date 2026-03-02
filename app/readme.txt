readme.txt
Proyecto Final – Taller de Sistemas Embebidos
Sistema de Control Inteligente de Túnel Vehicular

El presente proyecto consiste en el diseño e implementación de un sistema embebido para el control 
inteligente de un túnel vehicular. El sistema monitorea la cantidad de vehículos dentro del túnel, 
regula dinámicamente la velocidad máxima permitida y gestiona estados de advertencia y bloqueo en 
función del nivel de congestión.

El desarrollo se basa en una arquitectura Bare Metal (sin RTOS), utilizando un sistema basado en 
eventos (Event-Triggered System) y temporización no bloqueante (Update By Time). El núcleo del sistema 
está implementado mediante un scheduler cooperativo que ejecuta múltiples tareas independientes en forma 
periódica.

El sistema está compuesto por las siguientes tareas:

task_sensor
Lectura de entradas digitales con anti-rebote mediante máquina de estados.

task_normal
Lógica principal de control del túnel mediante máquina de estados finita (FSM).

task_setup
Menú interactivo para configuración de parámetros del sistema.

task_actuator
Control de LEDs indicadores y buzzer.

task_temperature
Medición de temperatura externa (LM35) e interna del microcontrolador.

Funcionamiento general del sistema:

El sistema puede habilitarse o deshabilitarse.
Se contabilizan los vehículos que ingresan y salen del túnel.
La velocidad máxima permitida se calcula dinámicamente según la cantidad de vehículos.
Si se supera el umbral de congestión, la velocidad se reduce progresivamente.
Si se alcanza el umbral de bloqueo, se activa una alarma sonora y señalización de advertencia.
Los parámetros de umbral pueden modificarse en tiempo de ejecución desde el menú Setup.
En el display LCD se muestran la cantidad de vehículos, la velocidad máxima actual y las temperaturas medidas.

Características técnicas:

Programación en lenguaje C.
Plataforma STM32.
Arquitectura modular basada en tareas.
Comunicación entre tareas mediante colas de eventos.
Temporización mediante interrupción SysTick.
Medición de WCET (Worst Case Execution Time) de cada tarea.

En resumen, el proyecto integra conceptos fundamentales de sistemas embebidos, diseño modular, 
máquinas de estados finitas y control basado en eventos, aplicados a un caso práctico de gestión 
inteligente de tráfico en un túnel vehicular.