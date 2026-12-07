module i2c_gen_tb;

reg clk = 0;
reg reset = 1;
reg go = 0;
wire scl, sda;
wire [2:0] state;

i2c_gen uut (.clk(clk), .reset(reset), .go(go),
             .scl(scl), .sda(sda), .state(state));

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, i2c_gen_tb);
    #20 reset = 0;
    #20 go = 1;
    #10 go = 0;
    #120 $finish;
end

endmodule
