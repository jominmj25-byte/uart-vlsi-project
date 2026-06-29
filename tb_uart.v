module tb_uart;
reg clk, rst, start;
reg [7:0] data;
wire tx_out;
wire [7:0] rx_data;
wire rx_valid;
uart_top uut (.clk(clk),.rst(rst),.start(start),
    .data(data),.tx_out(tx_out),
    .rx_data(rx_data),.rx_valid(rx_valid));
always #5 clk = ~clk;
initial begin
    $dumpfile("uart.vcd");
    $dumpvars(0, tb_uart);
    clk=0; rst=1; start=0; data=0;
    #20 rst=0;
    #10 data=8'hA5; start=1;
    #10 start=0;
    #20000;
    $display("RX Data: %h", rx_data);
    $display("RX Valid: %b", rx_valid);
    $finish;
end
endmodule