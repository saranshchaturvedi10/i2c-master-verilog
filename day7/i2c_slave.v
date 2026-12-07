module i2c_slave (
    input scl,
    input sda,
    output reg sda_s,
    output reg [7:0] rx_data
);

reg [3:0] cnt;

initial begin
    sda_s   = 1;
    rx_data = 0;
end

// START seen: SDA falls while SCL is high -> start counting from zero
always @(negedge sda) if (scl === 1'b1) cnt <= 0;

// on every rising clock edge: save the bit (first 8 pulses only), then count
always @(posedge scl) begin
    if (cnt < 8) rx_data <= {rx_data[6:0], sda};
    cnt <= cnt + 1;
end

// after the 8th bit, pull SDA low (ACK); after the 9th pulse, let go
always @(negedge scl) begin
    if (cnt == 8)      sda_s <= 0;
    else if (cnt == 9) sda_s <= 1;
end

endmodule
