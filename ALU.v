`timescale 1ns / 1ps

module ALU (
    	input      [31:0]Leer_Info1,
    	input      [31:0]Mux3,
    	input       [2:0]ALU_Control,
    	output reg [31:0]ALU_Resol,
    	output           Zero
);

    always @(*) begin
        case (ALU_Control)
            3'b010:  ALU_Resol = Leer_Info1 + Mux3;
            3'b110:  ALU_Resol = Leer_Info1 - Mux3;
            3'b000:  ALU_Resol = Leer_Info1 & Mux3;
            3'b001:  ALU_Resol = Leer_Info1 | Mux3;
            3'b111:  ALU_Resol = ($signed(Leer_Info1) < $signed(Mux3)) ? 32'd1 : 32'd0;
            3'b100:  ALU_Resol = ~(Leer_Info1 | Mux3);
            default: ALU_Resol = 32'd0;
        endcase
    end

    assign Zero = (ALU_Resol == 32'd0) ? 1'b1 : 1'b0;

endmodule
