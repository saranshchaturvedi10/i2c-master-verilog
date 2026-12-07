module i2c_gen (
    input clk,
    input reset,
    input go,
    output reg scl,
    output reg sda,
    output reg [2:0] state
);

localparam IDLE   = 0;
localparam START1 = 1;
localparam START2 = 2;
localparam STOP1  = 3;
localparam STOP2  = 4;
localparam STOP3  = 5;

always @(posedge clk) begin
    if (reset) begin
        state <= IDLE;
        scl   <= 1;
        sda   <= 1;
    end else begin
        case (state)
            IDLE:   begin scl <= 1; sda <= 1; if (go) state <= START1; end
            START1: begin sda <= 0; state <= START2; end
            START2: begin scl <= 0; state <= STOP1;  end
            STOP1:  begin sda <= 0; state <= STOP2;  end
            STOP2:  begin scl <= 1; state <= STOP3;  end
            STOP3:  begin sda <= 1; state <= IDLE;   end
            default: state <= IDLE;
        endcase
    end
end

endmodule
