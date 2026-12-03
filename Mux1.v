module Mux1(
	input  [31:0]Leer_Datos,
	input  [31:0]ALU_Resol,
	input	     MemPaReg,
	output [31:0]SalidaMux1
	);
	
	assign SalidaMux1 = MemPaReg ? Leer_Datos : ALU_Resol;
	
endmodule
