module Corrimiento_Izq2(
	input  [31:0]Extension,
	output [31:0]Corrido2
	);

	assign Corrido2 = Extension << 2;

endmodule
