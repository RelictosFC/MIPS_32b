module Memoria_Instrucciones(
	input  [31:0]PC,
	output [31:0]Instruccion31_0
);

	reg[31:0] ROM [0:18];
	
	assign Instruccion31_0=ROM[PC/4];
	initial begin
		$readmemb("Memoria_Instrucciones.mem", ROM);
	end

endmodule
