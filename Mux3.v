module Mux3(
	input  [31:0]Leer_Dato2,
	input  [31:0]Extendido,
	input	     RecursoALU,
	output [31:0]SalidaMux3
	);
	
	assign SalidaMux3 = RecursoALU ? Extendido : Leer_Dato2;
	
endmodule
