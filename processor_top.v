module processor_top(
    input clk,
    input reset,
    output [63:0] result
);

wire [63:0] pc_out;
wire [31:0] instruction;
wire [63:0] read_data1;
wire [63:0] read_data2;
wire [63:0] alu_result;
wire reg_write;
wire [3:0] alu_op;

pc pc1(clk, reset, pc_out);
instruction_memory im(pc_out[31:0], instruction);

control_unit cu(
    instruction[31:28],
    reg_write,
    alu_op
);

register_file rf(
    clk,
    reg_write,
    instruction[27:23],
    instruction[22:18],
    instruction[17:13],
    alu_result,
    read_data1,
    read_data2
);

alu alu1(
    read_data1,
    read_data2,
    alu_op,
    alu_result
);

assign result = alu_result;

endmodule