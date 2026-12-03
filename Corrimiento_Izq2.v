module Corrimiento_Izq2(
	input  [31:0]Extendido,
	output [31:0]Corrido2
	);

	assign Corrido2 = Extendido << 2;

endmodule
