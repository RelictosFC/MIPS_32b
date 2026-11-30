module Memoria_Instrucciones(
	input  [31:0]Leer_Direccion,
	output [31:0]Instruccion31_0
);

reg[31:0] ROM [0:15];

assign Instruccion31_0=ROM[Leer_Direccion[5:2]];

initial begin
	$readmemb("Memoria_Instrucciones.mem", ROM);
end

endmodule
