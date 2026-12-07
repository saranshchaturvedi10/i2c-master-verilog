module i2c_tx_tb;

reg clk = 0;
reg reset = 1;
reg go = 0;
reg [7:0] data = 8'b10100101;
wire scl, sda;
wire [3:0] state;
wire [2:0] bit_cnt;

i2c_tx uut (.clk(clk), .reset(reset), .go(go), .data(data),
            .scl(scl), .sda(sda), .state(state), .bit_cnt(bit_cnt));

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, i2c_tx_tb);
    #20 reset = 0;
    #20 go = 1;
    #10 go = 0;
    #400 $finish;
end

endmodule
