module Mux3(
	input  [31:0]Leer_Dato2,
	input  [31:0]Extension_Signo,
	input	     Control_RecursoALU,
	output [31:0]SalidaMux3
	);
	
	assign SalidaMux3 = Control_RecursoALU ? Extension_Signo : Leer_Dato2;
	
endmodule
