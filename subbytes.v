module subbytes(
input  [127:0] data_in,
output [127:0] data_out
);

sbox s0  (.in(data_in[7:0]),    .out(data_out[7:0]));
sbox s1  (.in(data_in[15:8]),   .out(data_out[15:8]));
sbox s2  (.in(data_in[23:16]),  .out(data_out[23:16]));
sbox s3  (.in(data_in[31:24]),  .out(data_out[31:24]));

sbox s4  (.in(data_in[39:32]),  .out(data_out[39:32]));
sbox s5  (.in(data_in[47:40]),  .out(data_out[47:40]));
sbox s6  (.in(data_in[55:48]),  .out(data_out[55:48]));
sbox s7  (.in(data_in[63:56]),  .out(data_out[63:56]));

sbox s8  (.in(data_in[71:64]),  .out(data_out[71:64]));
sbox s9  (.in(data_in[79:72]),  .out(data_out[79:72]));
sbox s10 (.in(data_in[87:80]),  .out(data_out[87:80]));
sbox s11 (.in(data_in[95:88]),  .out(data_out[95:88]));

sbox s12 (.in(data_in[103:96]), .out(data_out[103:96]));
sbox s13 (.in(data_in[111:104]),.out(data_out[111:104]));
sbox s14 (.in(data_in[119:112]),.out(data_out[119:112]));
sbox s15 (.in(data_in[127:120]),.out(data_out[127:120]));

endmodule