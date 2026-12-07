module start_stop_tb;

reg scl = 1;
reg sda = 1;

initial begin
    $dumpfile("wave.vcd");
    $dumpvars(0, start_stop_tb);

    #20;
    sda = 0;
    #20;
    scl = 0;
    #20;

    sda = 1;
    #10 scl = 1;
    #10 scl = 0;
    #10;

    sda = 0;
    #10 scl = 1;
    #20;

    sda = 1;
    #20 $finish;
end

endmodule
