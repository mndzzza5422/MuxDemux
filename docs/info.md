<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the name of the image must contain ONLY letters, numbers, underscores, and periods.

-->

## How it works

El diseño combina un multiplexor 4:1 y un demultiplexor 1:4 para dirigir cualquiera de las 4 entradas digitales (`ui_in[3:0]`) hacia cualquiera de las 4 salidas (`uo_out[3:0]`):

- **Selección de entrada (`ui_in[5:4]`):** Elige una de las 4 entradas `ui_in[3:0]` y muestra su valor permanentemente en `uo_out[4]` (LED4).
- **Habilitación (`uio_in[0]`, BTN0):** Mientras está en `1`, envía el valor seleccionado hacia la salida elegida por `ui_in[7:6]` (`uo_out[3:0]`) y mantiene las otras 3 salidas en `0`. Si está en `0`, `uo_out[3:0]` quedan en `0` sin afectar `uo_out[4]`.

## How to test

El testbench en `test/test.py` prueba los patrones de entrada `ui_in[3:0]`, los 4 selectores de entrada `ui_in[5:4]`, los 4 selectores de salida `ui_in[7:6]` y los estados de habilitación `uio_in[0]` (`0` y `1`), verificando `uo_out[4:0]`.

## External hardware

Switches de entrada y selección, pulsador de habilitación y LEDs indicadores para las salidas y el valor seleccionado.
