module Mux5(
    input  [27:0] Numero_Corrido, 
    input  [31:0] Numero_Suma1,      
    input  [31:0] Entrada_Mux4,   
    input         ControlJump,       
    output [31:0] SalidaMux5      
);

    wire [31:0] Jump_Address;

    assign Jump_Address = {Numero_Suma1[31:28], Numero_Corrido};

    assign SalidaMux5 = ControlJump ? Jump_Address : Entrada_Mux4;

endmodule
