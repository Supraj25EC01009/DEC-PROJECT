module transmitter (
    input clk,
    input en,
    input wr_en,
    input rst,
    input [7:0] data_in,
    output reg tx,
    output busy
);

    parameter idle_state  = 2'b00,
              start_state = 2'b01,
              data_state  = 2'b10,
              stop_state  = 2'b11;

    reg [1:0] state = idle_state;
    reg [7:0] data;
    reg [3:0] index;

    always @(posedge clk) begin
        if (rst) begin
            tx    <= 1'b1;
            state <= idle_state;
            data  <= 8'b0;
            index <= 4'h0;
        end
        else begin
            case (state)

                // IDLE STATE
                idle_state: begin
                    tx <= 1'b1;

                    if (wr_en) begin
                        state <= start_state;
                        data  <= data_in;
                        index <= 4'h0;
                    end
                    else begin
                        state <= idle_state;
                    end
                end

                // START BIT
                start_state: begin
                    if (en) begin
                        tx    <= 1'b0;
                        state <= data_state;
                    end
                    else begin
                        state <= start_state;
                    end
                end

                // DATA TRANSMISSION
                data_state: begin
                    if (en) begin
                        tx <= data[index];

                        if (index == 4'h7) begin
                            state <= stop_state;
                        end
                        else begin
                            index <= index + 1'b1;
                        end
                    end
                end

                // STOP BIT
                stop_state: begin
                    if (en) begin
                        tx    <= 1'b1;
                        state <= idle_state;
                    end
                end

                // DEFAULT STATE
                default: begin
                    tx    <= 1'b1;
                    state <= idle_state;
                end

            endcase
        end
    end

    assign busy = (state != idle_state) ? 1'b1 : 1'b0;

endmodule