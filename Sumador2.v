module Sumador2(
	input  [31:0]Corrido2,
	input  [31:0]Suma1,
	output [31:0]Suma2
	);
	
	assign Suma2 = Corrido2 + Suma1;

endmodule
