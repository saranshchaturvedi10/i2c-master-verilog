module shift_reg_tb;

reg clk = 0;
reg reset = 1;
reg load = 0;
reg [7:0] data_in = 8'b10100101;
wire serial_out;

shift_reg uut (.clk(clk), .reset(reset), .load(load),
               .data_in(data_in), .serial_out(serial_out));

always #5 clk = ~clk;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, shift_reg_tb);
    #20 reset = 0;
    #10 load = 1;
    #10 load = 0;
    #120 $finish;
end

initial $monitor("time=%0t out=%b", $time, serial_out);

endmodule
