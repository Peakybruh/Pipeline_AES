module aes_top(
input clk,
input rst,
input [127:0] plaintext,
input [127:0] key,
output [127:0] ciphertext
);

// Round keys
wire [127:0] rk0,rk1,rk2,rk3,rk4,rk5,rk6,rk7,rk8,rk9,rk10;

// State wires
wire [127:0] state0,state1,state2,state3,state4;
wire [127:0] state5,state6,state7,state8,state9,state10;

// Key expansion
key_expansion k1(
.key(key),
.rk0(rk0),
.rk1(rk1),
.rk2(rk2),
.rk3(rk3),
.rk4(rk4),
.rk5(rk5),
.rk6(rk6),
.rk7(rk7),
.rk8(rk8),
.rk9(rk9),
.rk10(rk10)
);

// Initial AddRoundKey
assign state0 = plaintext ^ rk0;

// 9 AES pipeline rounds
pipeline_round r1(clk,state0,rk1,state1);
pipeline_round r2(clk,state1,rk2,state2);
pipeline_round r3(clk,state2,rk3,state3);
pipeline_round r4(clk,state3,rk4,state4);
pipeline_round r5(clk,state4,rk5,state5);
pipeline_round r6(clk,state5,rk6,state6);
pipeline_round r7(clk,state6,rk7,state7);
pipeline_round r8(clk,state7,rk8,state8);
pipeline_round r9(clk,state8,rk9,state9);

// Final AES round (no MixColumns)
aes_final_round r10(
.clk(clk),
.state_in(state9),
.round_key(rk10),
.state_out(state10)
);

// Cipher output
assign ciphertext = state10;

endmodule