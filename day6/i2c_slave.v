module i2c_slave (
    input scl,
    input sda,
    output reg sda_s
);

reg [3:0] cnt;

initial sda_s = 1;

// START seen: SDA falls while SCL is high -> start counting from zero
always @(negedge sda) if (scl === 1'b1) cnt <= 0;

// count every rising edge of the clock
always @(posedge scl) cnt <= cnt + 1;

// after the 8th bit, pull SDA low; after the 9th pulse, let go
always @(negedge scl) begin
    if (cnt == 8)      sda_s <= 0;
    else if (cnt == 9) sda_s <= 1;
end

endmodule
