module Control(
	input      [5:0]Instruccion31_26,
	output reg 	RegDst,
	output reg 	Salto,
	output reg 	Rama,
	output reg      LectMem,
	output reg      MemPaReg,
	output reg [2:0]ALU_Op,
	output reg 	EscrMem,
	output reg 	RecursoALU,
	output reg 	EscrReg,
	output reg	Extensor
	);
	
	always @(*) begin
		case(Instruccion31_26)
			6'b000000: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b1_0_0_0_0_010_0_0_1_0;//tipo R
			6'b100011: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_1_1_000_0_1_1_0;//lw
			6'b101011: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_0_0_000_1_1_0_0;//sw
			6'b000100: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_1_0_0_001_0_0_0_0;//beq
			6'b000010: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_1_0_0_0_000_0_0_0_0;//j
			6'b001000: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_0_0_000_0_1_1_0;//addi
			6'b001010: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_0_0_011_0_1_1_0;//slti
			6'b001100: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_0_0_100_0_1_1_1;//andi
			6'b001101: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_0_0_101_0_1_1_1;//ori
			  default: {RegDst, Salto, Rama, LectMem, MemPaReg, ALU_Op, EscrMem, RecursoALU, EscrReg, Extensor} = 12'b0_0_0_0_0_000_0_0_0_0;
		endcase
	end
endmodule
