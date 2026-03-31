module alu(
    input [63:0] a,
    input [63:0] b,
    input [3:0] opcode,
    output reg [63:0] result
);

always @(*) begin
    case(opcode)
        4'b0000: result = a + b;
        4'b0001: result = a - b;
        4'b0010: result = a & b;
        4'b0011: result = a | b;
        4'b0100: result = a ^ b;
        4'b0101: result = ~a;
        4'b0110: result = a << 1;
        4'b0111: result = a >> 1;
        default: result = 64'd0;
    endcase
end

endmodule