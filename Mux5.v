module Mux5(
    input  [27:0] Corrido1, 
    input  [31:0] Suma1,      
    input  [31:0] SalidaMux4,   
    input         Salto,       
    output [31:0] SalidaMux5      
);

    wire [31:0] Direccion_Salto;

    assign Direccion_Salto = {Suma1[31:28], Corrido1};

    assign SalidaMux5 = Salto ? Direccion_Salto : SalidaMux4;

endmodule
