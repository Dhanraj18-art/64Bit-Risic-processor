module tb_processor;

reg clk;
reg reset;
wire [63:0] result;

processor_top uut(clk, reset, result);

always #10 clk = ~clk;

initial begin
    clk = 0;
    reset = 1;

    $dumpfile("processor.vcd");
    $dumpvars(0, tb_processor);

    #20 reset = 0;
    #200 $finish;
end

endmodule