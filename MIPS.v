module MIPS(
	input        clk,
	input        reset,
	output [31:0]PC_ACTUAL,
	output [31:0]ALU_RESOL
	);
	
	
	wire[31:0]salidamux5;
	wire [31:0]salidamux4;
	wire [31:0]salidamux1;
	wire [31:0]leerdatos;
	wire salidarama;	
	wire [31:0]aluresol;
	wire zero;
	assign ALU_RESOL = aluresol;
	wire [31:0]salidamux3;
	wire [31:0]suma2;
	wire [31:0]corrido2;
	wire [2:0]operacionalu;
	wire [31:0]extendido;
	wire [4:0]salidamux2;
	wire [31:0]leerdato1, leerdato2;
	wire regdst, salto, rama, lectmem, mempareg, escrmem, recursoalu, escrreg, extensor;
	wire [2:0]aluop;
	wire [27:0]corrido1;
	wire[31:0] instruccion;
	wire [31:0]suma1;
	wire [31:0]pcactual;
	assign PC_ACTUAL = pcactual;
	
	PC pc(
		.CLK(clk),//entrada
		.Reset(reset),//entrada
		.PC_Actual(pcactual),//salida
		.Siguiente_PC(salidamux5)//entrada
	);
	
	Sumador1 sumador1(
		.PC(pcactual),//entrada
		.Suma1(suma1)//salida
	);
	
	Memoria_Instrucciones memoriainstrucciones(
		.PC(pcactual),//entrada
		.Instruccion31_0(instruccion)//salida
	);
	
	Corrimiento_Izq1 corrimientoizq1(
		.Instruccion25_0(instruccion[25:0]),//entrada
		.Corrido1(corrido1)//salida
	);
	
	Control control(
		.Instruccion31_26(instruccion[31:26]),//entrada
		.RegDst(regdst),//salida
		.Salto(salto),//salida
		.Rama(rama),//salida
		.LectMem(lectmem),//salida
		.MemPaReg(mempareg),//salida
		.ALU_Op(aluop),//salida
		.EscrMem(escrmem),//salida
		.RecursoALU(recursoalu),//salida
		.EscrReg(escrreg),//salida
		.Extensor(extensor)//salida
	);
	
	Mux2 mux2(
		.Instruccion20_16(instruccion[20:16]),
		.Instruccion15_11(instruccion[15:11]),
		.Control_RegDst(regdst),
		.SalidaMux2(salidamux2)
	);
	
	Banco_Registros bancoregistros(
		.CLK(clk),//entrada
		.EscrReg(escrreg),//entrada
		.Leer_Registro1(instruccion[25:21]),//entrada
		.Leer_Registro2(instruccion[20:16]),//entrada
		.Escribir_Registro(salidamux2),//entrada
		.Escribir_Datos(salidamux1),//entrada
		.Leer_Dato1(leerdato1),//salida
		.Leer_Dato2(leerdato2)
	);
	
	Extensor_Signo extensorsigno(
		.Instruccion15_0(instruccion[15:0]),//entrada
		.Extensor(extensor),//entrada
		.Extendido(extendido)//salida
	);
	
	ALU_Control alucontrol(
		.Instruccion5_0(instruccion[5:0]),//entrada
		.ALU_Op(aluop),//entrada
		.Operacion_ALU(operacionalu)//salida
	);
	
	Corrimiento_Izq2 corrimientoizq2(
		.Extendido(extendido),//entrada
		.Corrido2(corrido2)//salida
	);
	
	Sumador2 sumador2(
		.Corrido2(corrido2),//entrada
		.Suma1(suma1),//entrada
		.Suma2(suma2)//salida
	);
	
	Mux3 mux3(
		.Leer_Dato2(leerdato2),//entrada
		.Extendido(extendido),//entrada
		.RecursoALU(recursoalu),//entrada
		.SalidaMux3(salidamux3)//salida
	);
	
	ALU alu(
		.Leer_Dato1(leerdato1),//entrada
		.SalidaMux3(salidamux3),//entrada
		.ALU_Control(operacionalu),//entrada
		.ALU_Resol(aluresol),//salida
		.Zero(zero)//salida
	);
	
	And_Rama andrama(
		.Rama(rama),//entrada
		.Zero(zero),//entrada
		.Salida_Rama(salidarama)//salida
	);
	
	Memoria_Datos memoriadatos(
		.CLK(clk),//entrada
		.Leer_Memoria(lectmem),//entrada
		.Escribir_Memoria(escrmem),//entrada
		.Direccion(aluresol),//entrada
		.Escribir_Datos(leerdato2),//entrada
		.Leer_Datos(leerdatos)//salida
	);
	
	Mux1 mux1(
		.MemPaReg(mempareg),//entrada
		.Leer_Datos(leerdatos),//entrada
		.ALU_Resol(aluresol),//entrada
		.SalidaMux1(salidamux1)//salida
	);
	
	Mux4 mux4(
		.Suma1(suma1),//entrada
		.Suma2(suma2),//entrada
		.Salida_Rama(salidarama),//entrada
		.SalidaMux4(salidamux4)//salida
	);
	
	Mux5 mux5(
		.Corrido1(corrido1),//entrada
		.Suma1(suma1),//entrada
		.SalidaMux4(salidamux4),//entrada
		.Salto(salto),//entrada
		.SalidaMux5(salidamux5)//salida
	);

endmodule
