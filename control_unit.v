module control_unit(
    input [3:0] opcode,
    output reg reg_write,
    output reg [3:0] alu_op
);

always @(*) begin
    case(opcode)
        4'b0000: begin reg_write = 1; alu_op = 4'b0000; end
        4'b0001: begin reg_write = 1; alu_op = 4'b0001; end
        4'b0010: begin reg_write = 1; alu_op = 4'b0010; end
        4'b0011: begin reg_write = 1; alu_op = 4'b0011; end
        4'b0100: begin reg_write = 1; alu_op = 4'b0100; end
        4'b0101: begin reg_write = 1; alu_op = 4'b0101; end
        4'b0110: begin reg_write = 1; alu_op = 4'b0110; end
        4'b0111: begin reg_write = 1; alu_op = 4'b0111; end
        default: begin reg_write = 0; alu_op = 4'b0000; end
    endcase
end

endmodule