module uart_rx (
    input clk,
    input rst,
    input rx,
    output reg [7:0] data,
    output reg valid
);
parameter CLKS_PER_BIT = 868;
reg [9:0] clk_count;
reg [3:0] bit_index;
reg [1:0] state;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data <= 0; valid <= 0;
        clk_count <= 0; bit_index <= 0; state <= 0;
    end else begin
        valid <= 0;
        case (state)
        0: if (rx==0) begin clk_count<=0; state<=1; end
        1: if (clk_count==CLKS_PER_BIT/2) begin clk_count<=0; state<=2; bit_index<=0; end
           else clk_count<=clk_count+1;
        2: if (clk_count==CLKS_PER_BIT) begin
               clk_count<=0; data[bit_index]<=rx;
               if (bit_index==7) state<=3;
               else bit_index<=bit_index+1;
           end else clk_count<=clk_count+1;
        3: if (clk_count==CLKS_PER_BIT) begin
               clk_count<=0; valid<=1; state<=0;
           end else clk_count<=clk_count+1;
        endcase
    end
end
endmodule