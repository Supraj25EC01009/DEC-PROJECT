module receiver (
    input wire clk,
    input wire rst,
    input wire rdy_clr,
    input wire clk_en,
    input wire rx,
    output reg rdy,
    output reg [7:0] data_out
);

    parameter start_state = 2'b00,
              data_state  = 2'b01,
              stop_state  = 2'b10;

    reg [1:0] state;
    reg [3:0] sample;
    reg [2:0] index;
    reg [7:0] temp_data;

    always @(posedge clk) begin
        if (rst) begin
            rdy      <= 1'b0;
            state    <= start_state;
            sample   <= 4'b0;
            index    <= 3'b0;
            data_out <= 8'b0;
            temp_data <= 8'b0;
        end
        else begin

            if (rdy_clr) begin
                rdy <= 1'b0;
            end

            if (clk_en) begin
                case (state)

                    // START BIT DETECTION
                    start_state: begin
                        if ((!rx) || (sample != 0)) begin
                            sample <= sample + 1'b1;

                            if (sample == 4'h8) begin
                                if (rx)
                                    sample <= 4'b0;
                            end

                            if (sample == 4'hF) begin
                                state     <= data_state;
                                index     <= 3'b0;
                                sample    <= 4'b0;
                                temp_data <= 8'b0;
                            end
                        end
                    end

                    // DATA RECEPTION
                    data_state: begin
                        sample <= sample + 1'b1;

                        if (sample == 4'h8) begin
                            temp_data[index] <= rx;
                        end

                        if (sample == 4'hF) begin
                            if (index == 3'h7) begin
                                state <= stop_state;
                            end
                            else begin
                                index <= index + 1'b1;
                            end
                        end
                    end

                    // STOP BIT DETECTION
                    stop_state: begin
                        sample <= sample + 1'b1;

                        if (sample == 4'h8) begin
                            state    <= start_state;
                            data_out <= temp_data;
                            rdy      <= 1'b1;
                            sample   <= 4'b0;
                        end
                    end

                    // DEFAULT STATE
                    default: begin
                        state  <= start_state;
                        sample <= 4'b0;
                    end

                endcase
            end
        end
    end

endmodule