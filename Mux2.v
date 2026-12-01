module Mux2(
	input  [31:0]Instruccion20_16,
	input  [31:0]Instruccion15_11,
	input	     Control_RegDst,
	output [31:0]SalidaMux2
	);
	
	assign SalidaMux2 = Control_RegDst ? Instruccion15_11 : Instruccion20_16;
	
endmodule
