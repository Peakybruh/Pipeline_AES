module aes_round(
input clk,
input [127:0] state_in,
input [127:0] round_key,
output reg [127:0] state_out
);

wire [127:0] sb;
wire [127:0] sr;
wire [127:0] mc;

subbytes s1(state_in,sb);
shiftrows s2(sb,sr);
mixcolumns s3(sr,mc);

always @(posedge clk)
state_out <= mc ^ round_key;

endmodule
