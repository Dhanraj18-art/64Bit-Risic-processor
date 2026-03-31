module clock_divider(
    input clk_in,
    output reg clk_out
);

reg [25:0] counter = 0;

always @(posedge clk_in) begin
    counter <= counter + 1;
    clk_out <= counter[25];   // Slow clock for LED visibility
end

endmodule