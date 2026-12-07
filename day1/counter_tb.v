module counter_tb;

reg clk = 0;
reg reset = 1;
wire [3:0] count;

counter uut (.clk(clk), .reset(reset), .count(count));

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, counter_tb);
    #100 reset = 0;
    #200 $finish;
end

initial $monitor("time=%0t count=%d", $time, count);

endmodule
