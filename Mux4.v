module Mux4(
	input  [31:0]Suma1,
	input  [31:0]Suma2,
	input	     Salida_Rama,
	output [31:0]SalidaMux4
	);
	
	assign SalidaMux4 = Salida_Rama ? Suma2 : Suma1;
	
endmodule
