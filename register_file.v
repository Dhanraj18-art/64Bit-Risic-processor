module register_file(
    input clk,
    input reg_write,
    input [4:0] rs,
    input [4:0] rt,
    input [4:0] rd,
    input [63:0] write_data,
    output [63:0] read_data1,
    output [63:0] read_data2
);

reg [63:0] registers [31:0];

initial begin
    registers[0] = 64'd5;
    registers[1] = 64'd8;
    registers[2] = 64'd100;
    registers[3] = 64'd25;
    registers[4] = 64'd50;
end

assign read_data1 = registers[rs];
assign read_data2 = registers[rt];

always @(posedge clk)
begin
    if(reg_write)
        registers[rd] <= write_data;
end

endmodule