module baud_rate_generator (
    input clk,
    input reset,
    output reg tx_en,
    output reg rx_en
);

    parameter clk_freq  = 100000000;
    parameter baud_rate = 9600;

    parameter divisor_tx = clk_freq / baud_rate;
    parameter divisor_rx = clk_freq / (16 * baud_rate);

    reg [13:0] tx_counter;
    reg [10:0] rx_counter;

    // Transmitter baud rate generation
    always @(posedge clk) begin
        if (reset) begin
            tx_counter <= 0;
            tx_en      <= 0;
        end
        else begin
            if (tx_counter == divisor_tx - 1) begin
                tx_en      <= 1;
                tx_counter <= 0;
            end
            else begin
                tx_counter <= tx_counter + 1'b1;
                tx_en      <= 0;
            end
        end
    end

    // Receiver baud rate generation (16x oversampling)
    always @(posedge clk) begin
        if (reset) begin
            rx_counter <= 0;
            rx_en      <= 0;
        end
        else begin
            if (rx_counter == divisor_rx - 1) begin
                rx_en      <= 1;
                rx_counter <= 0;
            end
            else begin
                rx_counter <= rx_counter + 1'b1;
                rx_en      <= 0;
            end
        end
    end

endmodule