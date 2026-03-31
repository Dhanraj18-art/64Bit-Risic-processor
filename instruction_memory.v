module instruction_memory(
    input [31:0] addr,
    output [31:0] instruction
);

reg [31:0] memory [0:15];

initial begin
    // opcode rs rt rd
   memory[0] = 32'b0000_00001_00010_00011_0000000000000; // ADD R3 = R1 + R2
memory[1] = 32'b0001_00011_00010_00100_0000000000000; // SUB R4 = R3 - R2
memory[2] = 32'b0010_00001_00010_00101_0000000000000; // AND
memory[3] = 32'b0011_00001_00010_00110_0000000000000; // OR
memory[4] = 32'b0100_00001_00010_00111_0000000000000; // XOR
memory[5] = 32'b0110_00001_00000_01000_0000000000000; // Shift Left
memory[6] = 32'b0111_00001_00000_01001_0000000000000; // Shift Right
end

assign instruction = memory[addr];

endmodule