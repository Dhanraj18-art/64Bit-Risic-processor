module top_fpga(
    input clk,           // 100 MHz FPGA clock
    input reset,         // Push button
    output [7:0] led     // 8 LEDs available on board
);

wire slow_clk;
wire [31:0] result;

// Clock divider
clock_divider clk_div (
    .clk_in(clk),
    .clk_out(slow_clk)
);

// 16-bit Processor
processor_top16 cpu (
    .clk(slow_clk),
    .reset(reset),
    .result(result)
);

// Display lower 8 bits on LEDs
assign led = result[7:0];

// If you want upper 8 bits use this instead:
// assign led = result[15:8];

endmodule