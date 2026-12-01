module Mux1(
	input  [31:0]Memoria_Datos,
	input  [31:0]ALU_Resol,
	input	     Control_MemPaReg,
	output [31:0]SalidaMux1
	);
	
	assign SalidaMux1 = Control_MemPaReg ? Memoria_Datos : ALU_Resol;
	
endmodule
