`timescale 1ns / 1ps

module MIPS_tb;

    reg         clk;
    reg         reset;
    wire [31:0] PC_ACTUAL;
    wire [31:0] ALU_RESOL;

    integer ciclo;

    MIPS uut (
        .clk(clk),
        .reset(reset),
        .PC_ACTUAL(PC_ACTUAL),
        .ALU_RESOL(ALU_RESOL)
    );

    // Alias directos para visualizar $0 a $5 en GTKWave y en consola
    wire [31:0] reg_0 = uut.bancoregistros.Registros[0];
    wire [31:0] reg_1 = uut.bancoregistros.Registros[1];
    wire [31:0] reg_2 = uut.bancoregistros.Registros[2];
    wire [31:0] reg_3 = uut.bancoregistros.Registros[3];
    wire [31:0] reg_4 = uut.bancoregistros.Registros[4];
    wire [31:0] reg_5 = uut.bancoregistros.Registros[5];

    always #5 clk = ~clk;

    always @(negedge clk) begin
        if (!reset) begin
            ciclo = ciclo + 1;
            $display("Ciclo %2d | PC=%2d (0x%02h) | Instr=%h | ALUOp=%b OpALU=%b | RegDst=%b ALUSrc=%b Mem2Reg=%b RegW=%b MemR=%b MemW=%b Br=%b Jmp=%b Ext=%b | Zero=%b | ALURes=0x%h (%0d) | WB_Data=0x%h",
                ciclo,
                PC_ACTUAL, PC_ACTUAL,
                uut.instruccion,
                uut.aluop, uut.operacionalu,
                uut.regdst, uut.recursoalu, uut.mempareg, uut.escrreg,
                uut.lectmem, uut.escrmem, uut.rama, uut.salto, uut.extensor,
                uut.zero,
                ALU_RESOL, $signed(ALU_RESOL),
                uut.salidamux1
            );
            $display("         Regs -> $0=%0d | $1=%0d (0x%h) | $2=%0d | $3=%0d | $4=%0d | $5=%0d (0x%h)",
                $signed(reg_0), $signed(reg_1), reg_1, $signed(reg_2), $signed(reg_3), $signed(reg_4), $signed(reg_5), reg_5
            );
        end
    end

    initial begin
        $dumpfile("mips_simulacion.vcd");
        $dumpvars(0, MIPS_tb);

        clk   = 0;
        reset = 1;
        ciclo = 0;

        #7 reset = 0;

        fork : esperar_fin
            begin
                wait (PC_ACTUAL == 32'd72);
                #10;
                disable esperar_fin;
            end
            begin
                #1000;
                $display("TIMEOUT: El procesador no alcanzo PC=72.");
                disable esperar_fin;
            end
        join

        $display("\n--- VERIFICACION DE ESTADO FINAL (PC = %0d) ---", PC_ACTUAL);

        if (reg_0 === 32'd0)
            $display("[PASS] $0 ($zero) = 0 (ignoro escritura de lw)");
        else
            $display("[FAIL] $0 ($zero) = %0d (se esperaba 0)", reg_0);

        if (uut.memoriadatos.Palabras[0] === 32'd144)
            $display("[PASS] Memoria_Datos[0] = 144 (Fibonacci 5ta iteracion + sw)");
        else
            $display("[FAIL] Memoria_Datos[0] = %0d (se esperaba 144)", uut.memoriadatos.Palabras[0]);

        if (reg_2 === 32'd144)
            $display("[PASS] $2 = 144 (lw)");
        else
            $display("[FAIL] $2 = %0d (se esperaba 144)", reg_2);

        if (reg_3 === 32'd1)
            $display("[PASS] $3 = 1 (slt verdadero: 144 < 54469)");
        else
            $display("[FAIL] $3 = %0d (se esperaba 1)", reg_3);

        if (reg_4 === 32'd0)
            $display("[PASS] $4 = 0 (slti falso con inmediato negativo: 144 < -32753)");
        else
            $display("[FAIL] $4 = %0d (se esperaba 0)", reg_4);

        if (reg_5 === 32'h0000D4C5)
            $display("[PASS] $5 = 0x0000D4C5 (sub y extension con ceros en andi)");
        else
            $display("[FAIL] $5 = 0x%h (se esperaba 0x0000D4C5)", reg_5);

        $finish;
    end

endmodule
