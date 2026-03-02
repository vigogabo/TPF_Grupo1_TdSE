# Hardware - Sistema de Control de Tunel (STM32 Nucleo F103RB)

## Placa

| Campo       | Valor                  |
|-------------|------------------------|
| Placa       | STM32 Nucleo F103RB    |
| MCU         | STM32F103RBTx          |
| HAL define  | `BOARD = NUCLEO_F103RC` |

---

## Entradas digitales - Optoswitches (sensores de vehiculos y menu)

Los sensores de vehiculos y los botones de menu son **optoswitches** (fotointerruptores de ranura), no pulsadores.

| Ref  | Nombre logico     | Macro codigo     | Pin Nucleo | Puerto  | Pin GPIO    | Pull-up       | Funcion                                 |
|------|-------------------|------------------|------------|---------|-------------|---------------|-----------------------------------------|
| OS1  | Sensor auto entra | `BTN_CAR_IN`     | D11        | GPIOA   | GPIO_PIN_7  | R1 4K7 a 3V3  | Deteccion: un auto entro al tunel       |
| OS2  | Sensor auto sale  | `BTN_CAR_OUT`    | D10        | GPIOB   | GPIO_PIN_6  | R2 4K7 a 3V3  | Deteccion: un auto salio del tunel      |
| OS3  | Menu ESC          | `BTN_MEN_ESC`    | D12        | GPIOA   | GPIO_PIN_6  | R5 4K7 a 3V3  | Volver / cancelar en el menu de setup   |
| OS4  | Menu NEXT         | `BTN_MEN_NEXT`   | A2         | GPIOA   | GPIO_PIN_4  | R6 4K7 a 3V3  | Avanzar al siguiente item en el menu    |
| OS5  | Menu ENTER        | `BTN_MEN_ENTER`  | D2         | GPIOA   | GPIO_PIN_10 | R7 4K7 a 3V3  | Confirmar seleccion en el menu de setup |

> Componente: 450-1804-ND / 450-1140-ND (fotointerruptor de ranura).
> Activo en LOW (RESET): el haz de IR se interrumpe cuando un objeto pasa por la ranura.
> Todos los sensores tienen antirrebote por software (`DEL_BTN_XX_MAX = 50 ticks`).

---

## Entradas digitales - DIP Switches

| Ref  | Nombre logico  | Macro codigo   | Pin Nucleo | Puerto  | Pin GPIO    | Pull-up        | Funcion                                       |
|------|----------------|----------------|------------|---------|-------------|----------------|-----------------------------------------------|
| SW1-1| DIP Enable     | `DIP_ENABLE`   | A3         | GPIOB   | GPIO_PIN_0  | R8 10K a 3V3   | Habilita / deshabilita todo el sistema        |
| SW1-2| DIP Mode       | `DIP_MODE`     | A4         | GPIOC   | GPIO_PIN_1  | R9 10K a 3V3   | Cambia entre modo Normal y modo Setup         |
| SW2  | DIP Barrera    | `DIP_BARRIER`  | A5         | GPIOC   | GPIO_PIN_0  | R14 10K a 3V3  | Sensor de barrera del tunel (libre / ocupada) |

> SW1 es un DIP dual (2 posiciones) rotulado "SYS" en el esquematico.
> SW2 es un DIP simple rotulado "BARRIER".
> DIP cerrado = pin a GND = LOW (RESET).

---

## Entrada analogica - Sensor de temperatura

| Ref | Nombre logico   | Macro codigo | Pin Nucleo | Puerto | Pin GPIO    | Periferico | Canal | Funcion                          |
|-----|-----------------|-------------|------------|--------|-------------|------------|-------|----------------------------------|
| J1  | Sensor LM35     | `LM35`      | A0         | GPIOA  | GPIO_PIN_0  | ADC1       | IN0   | Medicion de temperatura ambiente |

> El LM35 entrega 10 mV/C. La conversion se realiza en `task_temperature`.
> Conectado a traves del conector J1.
> Tambien se lee el sensor de temperatura interno del STM32 por ADC.

---

## Salidas digitales - LEDs

| Ref  | Nombre logico      | Macro codigo        | Pin Nucleo | Puerto  | Pin GPIO    | R serie   | ON en       | Funcion                                           |
|------|--------------------|---------------------|------------|---------|-------------|-----------|-------------|----------------------------------------------------|
| D1   | LED Vel. Maxima    | `LED_MAX_SPEED`     | PB1        | GPIOB   | GPIO_PIN_1  | R10 1K    | HIGH (SET)  | Encendido: velocidad maxima permitida activa       |
| D2   | LED Vel. Minima    | `LED_MIN_SPEED`     | PB2        | GPIOB   | GPIO_PIN_2  | R11 1K    | HIGH (SET)  | Encendido: velocidad reducida al minimo            |
| D3   | LED Sistema Activo | `LED_SYS_ACTIVE`    | D15        | GPIOB   | GPIO_PIN_8  | R12 1K    | LOW (RESET) | Encendido: el sistema esta en modo Normal activo   |
| D4   | LED Sistema Inact. | `LED_SYS_INACTIVE`  | D14        | GPIOB   | GPIO_PIN_9  | R13 1K    | LOW (RESET) | Encendido: el sistema esta inactivo / en setup     |

> Circuito: Nucleo pin -> R (1K) -> LED anodo -> catodo -> GND.
> Los actuadores son manejados por `task_actuator` con estados: OFF / ON / BLINK / PULSE.
> Tiempos de parpadeo: `DEL_LED_XX_BLI = 500 ticks`, pulso: `DEL_LED_XX_PUL = 250 ticks`.

---

## Salida - Buzzer / Sirena

| Ref  | Componente       | Pin Nucleo | Puerto | Pin GPIO    | Driver              | ON en      | Funcion                                         |
|------|------------------|------------|--------|-------------|---------------------|------------|--------------------------------------------------|
| LS1  | SD1614T5-A1      | LD2 (D13)  | GPIOA  | GPIO_PIN_5  | T1 PN2222 + R15 4K7 | HIGH (SET) | Parpadeando: tunel bloqueado (capacidad maxima)  |

> Circuito: +5V -> LS1 (buzzer) -> colector T1 (PN2222) -> emisor GND.
> Base de T1 controlada por GPIO a traves de R15 (4K7).
> GPIO HIGH = transistor conduce = buzzer suena.

---

## Display LCD 16x2

| Campo         | Valor                                        |
|---------------|----------------------------------------------|
| Tipo          | LCD 16x2 alfanumerico (HD44780 compatible)   |
| Modo          | GPIO 4 bits                                  |
| Inicializacion| `displayInit(DISPLAY_CONNECTION_GPIO_4BITS)` |
| Manejado por  | `task_setup` (pantallas de setup e idle)      |
| Contraste     | R3 potenciometro entre VDD y GND a LCD V0    |
| Backlight     | R4 en serie con pin A (anodo) a +5V          |

### Conexiones LCD (segun esquematico)

| Senal LCD | Pin LCD | Pin Nucleo | Puerto | Pin GPIO    |
|-----------|---------|------------|--------|-------------|
| RS        | 4       | D8         | GPIOA  | GPIO_PIN_9  |
| RW        | 5       | GND        | -      | -           |
| EN        | 6       | D9         | GPIOC  | GPIO_PIN_7  |
| DB4       | 11      | D4         | GPIOB  | GPIO_PIN_5  |
| DB5       | 12      | D5         | GPIOB  | GPIO_PIN_4  |
| DB6       | 13      | D6         | GPIOB  | GPIO_PIN_10 |
| DB7       | 14      | D7         | GPIOA  | GPIO_PIN_8  |

> **IMPORTANTE**: Los pines del LCD cambiaron respecto al codigo actual (`display.c`).
> El codigo actual usa D7-D12; el esquematico usa D4-D9.
> Esto requiere actualizar `display.c` para reflejar el nuevo cableado.

### Pantallas definidas

| Estado FSM             | Linea 0                        | Linea 1                        |
|------------------------|--------------------------------|--------------------------------|
| `ST_SETUP_IDLE`        | `Autos = X`                    | `Vel max = X`                  |
| `ST_SETUP_MENU_MAIN`   | `SETUP MODE`                   | `Ent=Menu Esc=Out`             |
| `ST_SETUP_MENU_1`      | `>thr_speed` / ` thr_speed`    | `>thr_block` / ` thr_block`    |
| `ST_SETUP_MENU_2_SPEED`| `thr_speed= X`                 | `Next chg Ent ok`              |
| `ST_SETUP_MENU_2_BLOCK`| `thr_block= X`                 | `Next chg Ent ok`              |
| Error de validacion    | `ERROR`                        | mensaje (ej: `speed>=block`)   |

---

## Comunicacion UART (Debug / Logger)

| Senal     | Pin Nucleo | Puerto | Pin GPIO    |
|-----------|------------|--------|-------------|
| USART TX  | -          | GPIOA  | GPIO_PIN_2  |
| USART RX  | -          | GPIOA  | GPIO_PIN_3  |

Usado exclusivamente por `LOGGER_LOG()` para trazas de debug por puerto serie.

---

## Debug (SWD)

| Senal | Pin Nucleo | Puerto | Pin GPIO    |
|-------|------------|--------|-------------|
| TMS   | -          | GPIOA  | GPIO_PIN_13 |
| TCK   | -          | GPIOA  | GPIO_PIN_14 |
| SWO   | -          | GPIOB  | GPIO_PIN_3  |

---

## Lista de componentes (BOM)

### Resistencias

| Ref         | Valor | Funcion                              |
|-------------|-------|--------------------------------------|
| R1, R2      | 4K7   | Pull-up optoswitches OS1, OS2 a 3V3  |
| R5, R6, R7  | 4K7   | Pull-up optoswitches OS3-OS5 a 3V3   |
| R8, R9      | 10K   | Pull-up DIP SW1 (SYS) a 3V3         |
| R14         | 10K   | Pull-up DIP SW2 (BARRIER) a 3V3     |
| R10-R13     | 1K    | Serie LEDs D1-D4                     |
| R15         | 4K7   | Base transistor T1 (buzzer)          |
| R3          | Pot   | Contraste LCD                        |
| R4          | -     | Backlight LCD                        |

### Semiconductores

| Ref     | Componente                       | Funcion                        |
|---------|----------------------------------|--------------------------------|
| OS1-OS5 | 450-1804-ND / 450-1140-ND       | Fotointerruptores de ranura    |
| D1-D4   | LED (generico)                   | Indicadores de estado          |
| T1      | PN2222 (NPN)                     | Driver buzzer                  |

### Otros

| Ref  | Componente        | Funcion                        |
|------|-------------------|--------------------------------|
| SW1  | DIP dual          | Seleccion SYS (enable + mode)  |
| SW2  | DIP simple        | Seleccion BARRIER              |
| LS1  | SD1614T5-A1       | Buzzer piezoelectrico (+5V)    |
| J1   | Conector 3 pines  | Conexion sensor LM35           |
| LCD  | 16x2 HD44780      | Display alfanumerico           |

---

## Resumen de asignacion de pines

| Pin GPIO  | Puerto | Pin Nucleo  | Funcion asignada         | Dir | Ref  |
|-----------|--------|-------------|--------------------------|-----|------|
| PIN_0     | GPIOA  | A0 / LM35   | Sensor LM35 (ADC1/IN0)  | IN  | J1   |
| PIN_2     | GPIOA  | -           | USART TX                 | OUT | -    |
| PIN_3     | GPIOA  | -           | USART RX                 | IN  | -    |
| PIN_4     | GPIOA  | A2          | OS4 Menu NEXT            | IN  | OS4  |
| PIN_5     | GPIOA  | LD2 (D13)   | Buzzer (base T1)         | OUT | LS1  |
| PIN_6     | GPIOA  | D12         | OS3 Menu ESC             | IN  | OS3  |
| PIN_7     | GPIOA  | D11         | OS1 Sensor auto entra    | IN  | OS1  |
| PIN_8     | GPIOA  | D7          | LCD DB7                  | OUT | LCD  |
| PIN_9     | GPIOA  | D8          | LCD RS                   | OUT | LCD  |
| PIN_10    | GPIOA  | D2          | OS5 Menu ENTER           | IN  | OS5  |
| PIN_13    | GPIOA  | -           | SWD TMS                  | -   | -    |
| PIN_14    | GPIOA  | -           | SWD TCK                  | -   | -    |
| PIN_0     | GPIOB  | A3          | DIP Enable (SW1-1)       | IN  | SW1  |
| PIN_1     | GPIOB  | PB1 (LED1)  | LED Vel. Maxima          | OUT | D1   |
| PIN_2     | GPIOB  | PB2 (LED2)  | LED Vel. Minima          | OUT | D2   |
| PIN_3     | GPIOB  | -           | SWD SWO                  | -   | -    |
| PIN_4     | GPIOB  | D5          | LCD DB5                  | OUT | LCD  |
| PIN_5     | GPIOB  | D4          | LCD DB4                  | OUT | LCD  |
| PIN_6     | GPIOB  | D10         | OS2 Sensor auto sale     | IN  | OS2  |
| PIN_8     | GPIOB  | D15         | LED Sistema Activo       | OUT | D3   |
| PIN_9     | GPIOB  | D14         | LED Sistema Inactivo     | OUT | D4   |
| PIN_10    | GPIOB  | D6          | LCD DB6                  | OUT | LCD  |
| PIN_0     | GPIOC  | A5          | DIP Barrera (SW2)        | IN  | SW2  |
| PIN_1     | GPIOC  | A4          | DIP Mode (SW1-2)         | IN  | SW1  |
| PIN_7     | GPIOC  | D9          | LCD EN                   | OUT | LCD  |
| PIN_13    | GPIOC  | B1          | User Button (no usado)   | IN  | -    |

---

## Cambios respecto al codigo actual (board.h / display.c)

| Senal            | Codigo actual (board.h)  | Esquematico         | Cambio                         |
|------------------|--------------------------|---------------------|--------------------------------|
| DIP_ENABLE       | D2 (PA10)                | A3 (PB0) - SW1-1    | Pin cambio                     |
| DIP_MODE         | D4 (PB5)                | A4 (PC1) - SW1-2    | Pin cambio                     |
| BTN_CAR_IN       | A4 (PC1)                | D11 (PA7) - OS1     | Pin cambio + tipo (optoswitch) |
| BTN_CAR_OUT      | D5 (PB4)                | D10 (PB6) - OS2     | Pin cambio + tipo (optoswitch) |
| BTN_MEN_ENTER    | D6 (PB10)               | D2 (PA10) - OS5     | Pin cambio + tipo (optoswitch) |
| BTN_MEN_NEXT     | A2 (PA4)                | A2 (PA4) - OS4      | Sin cambio de pin, tipo cambio |
| BTN_MEN_ESC      | A3 (PB0)                | D12 (PA6) - OS3     | Pin cambio + tipo (optoswitch) |
| DIP_BARRIER      | A5 (PC0)                | A5 (PC0) - SW2      | Sin cambio                     |
| LCD DB4 (D4)     | D7 (PA8)                | D4 (PB5)            | Pin cambio                     |
| LCD DB5 (D5)     | D8 (PA9)                | D5 (PB4)            | Pin cambio                     |
| LCD DB6 (D6)     | D9 (PC7)                | D6 (PB10)           | Pin cambio                     |
| LCD DB7 (D7)     | D10 (PB6)               | D7 (PA8)            | Pin cambio                     |
| LCD RS           | D11 (PA7)               | D8 (PA9)            | Pin cambio                     |
| LCD EN           | D12 (PA6)               | D9 (PC7)            | Pin cambio                     |
| LED_MAX_SPEED    | PB1 (LED1)              | PB1 (LED1)          | Sin cambio                     |
| LED_MIN_SPEED    | PB2 (LED2)              | PB2 (LED2)          | Sin cambio                     |
| LED_SYS_ACTIVE   | D15 (PB8)               | D15 (PB8)           | Sin cambio                     |
| LED_SYS_INACTIVE | D14 (PB9)               | D14 (PB9)           | Sin cambio                     |
| BUZZER           | LD2 (PA5)               | LD2 (PA5)           | Sin cambio (agrego driver T1)  |
| LM35             | A0 (PA0)                | A0 (PA0) - J1       | Sin cambio                     |

---

## Parametros del sistema (valores por defecto en `task_normal_dta`)

| Parametro        | Variable          | Valor por defecto | Descripcion                                         |
|------------------|-------------------|-------------------|-----------------------------------------------------|
| Vel. maxima      | `param_v_max`     | 60                | Velocidad maxima permitida en el tunel (km/h)       |
| Vel. minima      | `param_v_min`     | 20                | Velocidad minima (piso) de reduccion (km/h)         |
| Umbral velocidad | `param_thr_speed` | 2                 | Autos en tunel para bajar un escalon de velocidad   |
| Paso de reduccion| `param_delta_v`   | 10                | Cuanto baja la velocidad por escalon (km/h)         |
| Umbral bloqueo   | `param_thr_block` | 10                | Cantidad de autos que bloquea el tunel              |

Formula de velocidad maxima calculada:

```
current_max_speed = param_v_max - param_delta_v * (cars_in_tunnel / param_thr_speed)
```

Los parametros `thr_speed` y `thr_block` son configurables desde el menu de setup (rango 1-9).

---

## Estados FSM - task_normal

| Estado               | Descripcion                              | Actuadores activos                    |
|----------------------|------------------------------------------|---------------------------------------|
| `ST_NORMAL_OFF`      | Sistema apagado                          | LED_SYS_INACTIVE ON, resto OFF        |
| `ST_NORMAL_IDLE`     | Esperando activacion del modo Normal     | LED_SYS_INACTIVE ON                   |
| `ST_NORMAL_ACTIVE`   | Activo, esperando que la barrera libere  | LED_SYS_ACTIVE ON                     |
| `ST_NORMAL_MAX_SPEED`| Velocidad maxima (tunel casi vacio)      | LED_MAX_SPEED ON, LED_MIN_SPEED OFF   |
| `ST_NORMAL`          | Velocidad reducida (intermedia)          | LED_MAX_SPEED ON                      |
| `ST_NORMAL_MIN_SPEED`| Velocidad minima alcanzada               | LED_MIN_SPEED ON, LED_MAX_SPEED OFF   |
| `ST_NORMAL_BLOCKED`  | Tunel lleno, bloqueado                   | LED_MIN_SPEED ON, BUZZER BLINK        |
