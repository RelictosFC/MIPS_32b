`timescale 1ns / 1ps

module PC (
    input  wire        CLK,
    input  wire        Reset,        
    input  wire [31:0] Siguiente_PC, 
    output reg  [31:0] PC_Actual
);

    initial begin
        PC_Actual = 32'd0;
    end

    always @(posedge CLK) begin
        if (Reset)
            PC_Actual <= 32'd0;
        else
            PC_Actual <= Siguiente_PC;
    end

endmodule
