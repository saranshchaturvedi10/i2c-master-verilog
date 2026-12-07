module i2c_master_tb;

reg clk = 0;
reg reset = 1;
reg go = 0;
reg [7:0] data = 8'b10100101;

wire scl, sda_m, sda_s, ack_ok;
wire [3:0] state;
wire sda = sda_m & sda_s;

i2c_master m (.clk(clk), .reset(reset), .go(go), .data(data),
              .sda_in(sda), .scl(scl), .sda_out(sda_m),
              .ack_ok(ack_ok), .state(state));

i2c_slave s (.scl(scl), .sda(sda), .sda_s(sda_s));

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, i2c_master_tb);
    #20 reset = 0;
    #20 go = 1;
    #10 go = 0;
    #500 $finish;
end

endmodule
