module i2c_master (
    input clk,
    input reset,
    input go,
    input [7:0] data,
    input sda_in,
    output reg scl,
    output reg sda_out,
    output reg ack_ok,
    output reg [3:0] state
);

localparam IDLE      = 0;
localparam START1    = 1;
localparam START2    = 2;
localparam SETUP     = 3;
localparam CLK_HI    = 4;
localparam CLK_LO    = 5;
localparam ACK_SETUP = 6;
localparam ACK_HI    = 7;
localparam ACK_LO    = 8;
localparam STOP1     = 9;
localparam STOP2     = 10;
localparam STOP3     = 11;

reg [7:0] shreg;
reg [2:0] bit_cnt;

always @(posedge clk) begin
    if (reset) begin
        state    <= IDLE;
        scl      <= 1;
        sda_out  <= 1;
        ack_ok   <= 0;
        bit_cnt  <= 0;
        shreg    <= 0;
    end else begin
        case (state)
            IDLE: begin
                scl <= 1;
                sda_out <= 1;
                if (go) begin
                    shreg   <= data;
                    bit_cnt <= 0;
                    ack_ok  <= 0;
                    state   <= START1;
                end
            end
            START1: begin sda_out <= 0; state <= START2; end
            START2: begin scl <= 0; state <= SETUP; end
            SETUP:  begin sda_out <= shreg[7]; state <= CLK_HI; end
            CLK_HI: begin scl <= 1; state <= CLK_LO; end
            CLK_LO: begin
                scl     <= 0;
                shreg   <= {shreg[6:0], 1'b0};
                bit_cnt <= bit_cnt + 1;
                if (bit_cnt == 7) state <= ACK_SETUP;
                else              state <= SETUP;
            end
            ACK_SETUP: begin sda_out <= 1; state <= ACK_HI; end
            ACK_HI:    begin scl <= 1; state <= ACK_LO; end
            ACK_LO: begin
                ack_ok <= ~sda_in;
                scl    <= 0;
                state  <= STOP1;
            end
            STOP1: begin sda_out <= 0; state <= STOP2; end
            STOP2: begin scl <= 1; state <= STOP3; end
            STOP3: begin sda_out <= 1; state <= IDLE; end
            default: state <= IDLE;
        endcase
    end
end

endmodule
