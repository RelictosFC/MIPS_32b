module Memoria_Datos(
	input  CLK,
	input  Leer_Memoria,
	input  Escribir_Memoria,
	input  [31:0]Escribir_Datos,
	input  [31:0]Direccion,
	output [31:0]Leer_Datos
	);
	
	reg [31:0] Palabras [0:31];
	assign Leer_Datos = Leer_Memoria ? Palabras[Direccion/4] : 32'd0;
	
	initial begin
		$readmemb("Memoria_Datos.mem", Palabras);
	end

	always @(posedge CLK) begin
        	if (Escribir_Memoria) begin
           		Palabras[Direccion/4] <= Escribir_Datos;
        	end
    	end
	
endmodule	
