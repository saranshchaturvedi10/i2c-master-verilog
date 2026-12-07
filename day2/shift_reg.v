module shift_reg (
    input clk,
    input reset,
    input load,
    input [7:0] data_in,
    output serial_out
);

reg [7:0] shreg;

assign serial_out = shreg[7];

always @(posedge clk) begin
    if (reset)
        shreg <= 8'b0;
    else if (load)
        shreg <= data_in;
    else
        shreg <= {shreg[6:0], 1'b0};
end

endmodule
