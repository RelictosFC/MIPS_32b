module Corrimiento_Izq1(
	input  [25:0]Instruccion25_0,
	output [27:0]Corrido1
	);

	assign Corrido1 = {Instruccion25_0, 2'b00};

endmodule
