`timescale 1ns / 1ps

module ALU (
    	input      [31:0]Leer_Dato1,
    	input      [31:0]SalidaMux3,
    	input       [2:0]ALU_Control,
    	output reg [31:0]ALU_Resol,
    	output           Zero
);

	assign Zero = (ALU_Resol==0);
	always @(*) begin
		case (ALU_Control)
			3'b010:  ALU_Resol = Leer_Dato1 + SalidaMux3;
			3'b110:  ALU_Resol = Leer_Dato1 - SalidaMux3;
			3'b101:  ALU_Resol = Leer_Dato1 & SalidaMux3;
			3'b001:  ALU_Resol = Leer_Dato1 | SalidaMux3;
			3'b111:  ALU_Resol = ($signed(Leer_Dato1) < $signed(SalidaMux3)) ? 32'd1 : 32'd0;
			3'b100:  ALU_Resol = ~(Leer_Dato1 | SalidaMux3);
			default: ALU_Resol = 32'd0;
		endcase
	end
endmodule
