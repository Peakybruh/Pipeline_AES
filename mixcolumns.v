module mixcolumns(
input  [127:0] data_in,
output [127:0] data_out
);

function [7:0] xtime;
input [7:0] b;
begin
xtime = (b<<1) ^ ((b[7]) ? 8'h1b : 8'h00);
end
endfunction

function [7:0] mul2;
input [7:0] b;
begin
mul2 = xtime(b);
end
endfunction

function [7:0] mul3;
input [7:0] b;
begin
mul3 = xtime(b) ^ b;
end
endfunction

wire [7:0] s0,s1,s2,s3;
wire [7:0] s4,s5,s6,s7;
wire [7:0] s8,s9,s10,s11;
wire [7:0] s12,s13,s14,s15;

assign {s15,s14,s13,s12,s11,s10,s9,s8,s7,s6,s5,s4,s3,s2,s1,s0} = data_in;

wire [7:0] o0,o1,o2,o3;
wire [7:0] o4,o5,o6,o7;
wire [7:0] o8,o9,o10,o11;
wire [7:0] o12,o13,o14,o15;

assign o0 = mul2(s0) ^ mul3(s1) ^ s2 ^ s3;
assign o1 = s0 ^ mul2(s1) ^ mul3(s2) ^ s3;
assign o2 = s0 ^ s1 ^ mul2(s2) ^ mul3(s3);
assign o3 = mul3(s0) ^ s1 ^ s2 ^ mul2(s3);

assign o4 = mul2(s4) ^ mul3(s5) ^ s6 ^ s7;
assign o5 = s4 ^ mul2(s5) ^ mul3(s6) ^ s7;
assign o6 = s4 ^ s5 ^ mul2(s6) ^ mul3(s7);
assign o7 = mul3(s4) ^ s5 ^ s6 ^ mul2(s7);

assign o8 = mul2(s8) ^ mul3(s9) ^ s10 ^ s11;
assign o9 = s8 ^ mul2(s9) ^ mul3(s10) ^ s11;
assign o10 = s8 ^ s9 ^ mul2(s10) ^ mul3(s11);
assign o11 = mul3(s8) ^ s9 ^ s10 ^ mul2(s11);

assign o12 = mul2(s12) ^ mul3(s13) ^ s14 ^ s15;
assign o13 = s12 ^ mul2(s13) ^ mul3(s14) ^ s15;
assign o14 = s12 ^ s13 ^ mul2(s14) ^ mul3(s15);
assign o15 = mul3(s12) ^ s13 ^ s14 ^ mul2(s15);

assign data_out = {o15,o14,o13,o12,o11,o10,o9,o8,o7,o6,o5,o4,o3,o2,o1,o0};

endmodule