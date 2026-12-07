module i2c_check_tb;

reg clk = 0;
reg reset = 1;
reg go = 0;
reg [7:0] data = 0;

wire scl, sda_m, sda_s, ack_ok;
wire [3:0] state;
wire [7:0] rx_data;
wire sda = sda_m & sda_s;

integer errors = 0;

i2c_master m (.clk(clk), .reset(reset), .go(go), .data(data),
              .sda_in(sda), .scl(scl), .sda_out(sda_m),
              .ack_ok(ack_ok), .state(state));

i2c_slave s (.scl(scl), .sda(sda), .sda_s(sda_s), .rx_data(rx_data));

always #5 clk = ~clk;

// send one byte, wait, then check the result
task send_and_check(input [7:0] value);
begin
    data = value;
    @(negedge clk); go = 1;
    @(negedge clk); go = 0;
    #400;
    if (rx_data === value && ack_ok === 1'b1)
        $display("PASS: sent %h, slave got %h, ACK = %b", value, rx_data, ack_ok);
    else begin
        $display("FAIL: sent %h, slave got %h, ACK = %b", value, rx_data, ack_ok);
        errors = errors + 1;
    end
end
endtask

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, i2c_check_tb);
    #20 reset = 0;
    #20;
    send_and_check(8'hA5);
    send_and_check(8'h3C);
    send_and_check(8'hFF);
    if (errors == 0) $display("ALL TESTS PASSED");
    else             $display("%0d TEST(S) FAILED", errors);
    $finish;
end

endmodule
