module And_Rama(
	input  Control_Rama,
	input  ALU_Zero,
	output Salida_Rama
	);
	
	assign Salida_Rama = Control_Rama & ALU_Zero;

endmodule
