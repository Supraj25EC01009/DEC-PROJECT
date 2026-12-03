module uart_top (
    input clk,
    input rst,
    input wr_en,
    input rdy_clr,
    input [7:0] data_in,

    output rdy,
    output busy,
    output [7:0] led
);

    wire tx_clk_en;
    wire rx_clk_en;
    wire tx_temp;
    wire [7:0] data_out;

    // BAUD RATE GENERATOR
    baud_rate_generator BRG (
        .clk(clk),
        .reset(rst),
        .tx_en(tx_clk_en),
        .rx_en(rx_clk_en)
    );

    // UART TRANSMITTER
    transmitter TR (
        .clk(clk),
        .en(tx_clk_en),
        .wr_en(wr_en),
        .rst(rst),
        .data_in(data_in),
        .tx(tx_temp),
        .busy(busy)
    );

    // UART RECEIVER
    receiver RR (
        .clk(clk),
        .rst(rst),
        .rdy_clr(rdy_clr),
        .clk_en(rx_clk_en),
        .rx(tx_temp),
        .rdy(rdy),
        .data_out(data_out)
    );

    // DISPLAY RECEIVED DATA ON LEDs
    assign led = data_out;

endmodule