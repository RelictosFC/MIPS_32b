module Extensor_Signo(
	input      [15:0] Instruccion15_0,
	input             Extensor,
	output     [31:0] Extendido
);
	assign Extendido = Extensor ? {16'b0, Instruccion15_0} : {{16{Instruccion15_0[15]}}, Instruccion15_0};
	
endmodule
