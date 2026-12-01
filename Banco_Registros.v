module Banco_Registros(
	input	     CLK,
	input        Reg_Write,
	input   [4:0]Leer_Registro1,
	input   [4:0]Leer_Registro2,
	input   [4:0]Escribir_Registro,
	input  [31:0]Escribir_Dato,
	output [31:0]Leer_Dato1,
	output [31:0]Leer_Dato2);
	
	reg [31:0] Registros [0:31];

	assign Leer_Dato1 = Registros[Leer_Registro1];
	assign Leer_Dato2 = Registros[Leer_Registro2];

	initial begin
		$readmemb("Banco_Registros.mem", Registros);
	end
	always @(posedge CLK) begin
        	if (Reg_Write && (Escribir_Registro != 5'd0) && (Escribir_Registro != 5'd1)) begin
        	    Registros[Escribir_Registro] <= Escribir_Dato;
        	end
    	end

endmodule	
