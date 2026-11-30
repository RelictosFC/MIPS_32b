module Banco_Registros(
	input        Reg_Write,
	input   [4:0]Leer_Registro1,
	input   [4:0]Leer_Registro2,
	input   [4:0]Escribir_Registro,
	input  [31:0]Write_Data,
	output [31:0]Leer_Info1,
	output [31:0]Leer_Info2);
	
	reg [31:0] Registros [0:31];

	assign Leer_Info1 = Registros[Leer_Registro1];
	assign Leer_Info2 = Registros[Leer_Registro2];

	initial begin
		$readmemb("Banco_Registros.mem", Registros);
	end
	always @(*) begin
        	if (Reg_Write) begin
        	    Registros[Escribir_Registro] = Write_Data;
        	end
    	end

endmodule	
