module aes_final_round(
input clk,
input [127:0] state_in,
input [127:0] round_key,
output reg [127:0] state_out
);

wire [127:0] sb;
wire [127:0] sr;

subbytes s1(state_in,sb);
shiftrows s2(sb,sr);

always @(posedge clk)
state_out <= sr ^ round_key;

endmodule
