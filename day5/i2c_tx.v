module i2c_tx (
    input clk,
    input reset,
    input go,
    input [7:0] data,
    output reg scl,
    output reg sda,
    output reg [3:0] state,
    output reg [2:0] bit_cnt
);

localparam IDLE   = 0;
localparam START1 = 1;
localparam START2 = 2;
localparam SETUP  = 3;
localparam CLK_HI = 4;
localparam CLK_LO = 5;
localparam STOP1  = 6;
localparam STOP2  = 7;
localparam STOP3  = 8;

reg [7:0] shreg;

always @(posedge clk) begin
    if (reset) begin
        state   <= IDLE;
        scl     <= 1;
        sda     <= 1;
        bit_cnt <= 0;
        shreg   <= 0;
    end else begin
        case (state)
            IDLE: begin
                scl <= 1;
                sda <= 1;
                if (go) begin
                    shreg   <= data;
                    bit_cnt <= 0;
                    state   <= START1;
                end
            end
            START1: begin sda <= 0; state <= START2; end
            START2: begin scl <= 0; state <= SETUP;  end
            SETUP:  begin sda <= shreg[7]; state <= CLK_HI; end
            CLK_HI: begin scl <= 1; state <= CLK_LO; end
            CLK_LO: begin
                scl     <= 0;
                shreg   <= {shreg[6:0], 1'b0};
                bit_cnt <= bit_cnt + 1;
                if (bit_cnt == 7) state <= STOP1;
                else              state <= SETUP;
            end
            STOP1:  begin sda <= 0; state <= STOP2; end
            STOP2:  begin scl <= 1; state <= STOP3; end
            STOP3:  begin sda <= 1; state <= IDLE;  end
            default: state <= IDLE;
        endcase
    end
end

endmodule
