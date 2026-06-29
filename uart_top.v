module uart_top (
    input clk,
    input rst,
    input start,
    input [7:0] data,
    output tx_out,
    output [7:0] rx_data,
    output rx_valid
);
wire tx_wire;
wire tx_busy;
uart_tx tx_inst (.clk(clk),.rst(rst),.start(start),
    .data(data),.tx(tx_wire),.busy(tx_busy));
uart_rx rx_inst (.clk(clk),.rst(rst),.rx(tx_wire),
    .data(rx_data),.valid(rx_valid));
assign tx_out = tx_wire;
endmodule