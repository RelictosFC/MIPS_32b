# MIPS_32b
Diseño y simulacion de una arquitecutra tipo MIPS de 32 bits

Herramientas usadas:
  -ModelSim
  -Icarus Verilog
  -Gtkwave

Simulacion y visualizacion de ondas(Linux iverilog/gtkwave):
1.- Tener todos los archivos .v y .mem en un mismo directorio.
2.- Compilar los archivos del directorio con el comando: _$iverilog -simulacion *.v_ .
3.- Luego ejecutar la simulacion: _vvp simulacion_ .
4.- Tras ejecutar la simulacion se podra ver gran parte de la informacion gracias a la funcion _$monitor_ de verilog pero
    tambien se generara un archivo .vcd para visualizar las ondas.
5.- Para visualizar las ondas usa el comando: _$gtkwave mips_simulacion.vcd_ .
_Nota: recuerda que todos los comandos se ejecutan estando en el directorio en donde se compilaron los archivos iniciales).


Simulacion y visualizacion de ondas(Windows modelsim):
1.- Agregar todos los archivos en un nuevo proyecto.
2.- Compilar.
3.- Simular.
_Mucho mas facil, mucho mas pesado_

VIDEO PRESENTACION: https://drive.google.com/file/d/1mmZ05jj5FwGWR9gGDGINsXUS4O0TMIkB/view?usp=drive_link
