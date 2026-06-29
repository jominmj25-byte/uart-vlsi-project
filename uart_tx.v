module uart_tx (
    input clk,
    input rst,
    input start,
    input [7:0] data,
    output reg tx,
    output reg busy
);

parameter CLKS_PER_BIT = 868;

reg [9:0] shift_reg;
reg [9:0] clk_count;
reg [3:0] bit_index;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        tx <= 1;
        busy <= 0;
        clk_count <= 0;
        bit_index <= 0;
        shift_reg <= {1'b1, data, 1'b0};
        busy <= 1;
        clk_count <= 0;
        bit_index <= 0;
    end else if (busy) begin
        if (clk_count < CLKS_PER_BIT - 1)
            clk_count <= clk_count + 1;
        else begin
            clk_count <= 0;
            tx <= shift_reg[bit_index];
            if (bit_index == 9)
                busy <= 0;
            else
                bit_index <= bit_index + 1;
        end
    end else
        tx <= 1;
end
endmodule