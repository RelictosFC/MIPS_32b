module ALU_Control(
	input      [2:0]Control,
	input 	   [5:0]Instruccion5_0,
	output reg [2:0]Operacion_ALU
	);
	
	always@(*) begin
		case(Control)
			3'b010:	begin
				case(Instruccion5_0)
					6'b100000: Operacion_ALU = 3'b010;//suma
					6'b100010: Operacion_ALU = 3'b110;//resta
					6'b100100: Operacion_ALU = 3'b101;//and
					6'b100101: Operacion_ALU = 3'b001;//or
					6'b101010: Operacion_ALU = 3'b111;//slt
					6'b100111: Operacion_ALU = 3'b100;//nor
					default: Operacion_ALU = 3'b000;
				endcase
			end
			3'b001: Operacion_ALU = 3'b110;//beq
			3'b011: Operacion_ALU = 3'b111;//slti
			3'b100: Operacion_ALU = 3'b101;//andi
			3'b101: Operacion_ALU = 3'b001;//ori
			3'b000: Operacion_ALU = 3'b010;//addi, lw, sw, *j
			default: Operacion_ALU = 3'b000;
		endcase
	end
endmodule
	
