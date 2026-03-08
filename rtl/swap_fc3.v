// SWAP — Static Weight Asymmetric Pruning
// fc3 layer: 64 inputs -> 10 outputs
// Astropelion Labs — Nicholas Corvino — 2026
module swap_fc3 (
    input wire signed [7:0] in0,
    input wire signed [7:0] in1,
    input wire signed [7:0] in2,
    input wire signed [7:0] in3,
    input wire signed [7:0] in4,
    input wire signed [7:0] in5,
    input wire signed [7:0] in6,
    input wire signed [7:0] in7,
    input wire signed [7:0] in8,
    input wire signed [7:0] in9,
    input wire signed [7:0] in10,
    input wire signed [7:0] in11,
    input wire signed [7:0] in12,
    input wire signed [7:0] in13,
    input wire signed [7:0] in14,
    input wire signed [7:0] in15,
    input wire signed [7:0] in16,
    input wire signed [7:0] in17,
    input wire signed [7:0] in18,
    input wire signed [7:0] in19,
    input wire signed [7:0] in20,
    input wire signed [7:0] in21,
    input wire signed [7:0] in22,
    input wire signed [7:0] in23,
    input wire signed [7:0] in24,
    input wire signed [7:0] in25,
    input wire signed [7:0] in26,
    input wire signed [7:0] in27,
    input wire signed [7:0] in28,
    input wire signed [7:0] in29,
    input wire signed [7:0] in30,
    input wire signed [7:0] in31,
    input wire signed [7:0] in32,
    input wire signed [7:0] in33,
    input wire signed [7:0] in34,
    input wire signed [7:0] in35,
    input wire signed [7:0] in36,
    input wire signed [7:0] in37,
    input wire signed [7:0] in38,
    input wire signed [7:0] in39,
    input wire signed [7:0] in40,
    input wire signed [7:0] in41,
    input wire signed [7:0] in42,
    input wire signed [7:0] in43,
    input wire signed [7:0] in44,
    input wire signed [7:0] in45,
    input wire signed [7:0] in46,
    input wire signed [7:0] in47,
    input wire signed [7:0] in48,
    input wire signed [7:0] in49,
    input wire signed [7:0] in50,
    input wire signed [7:0] in51,
    input wire signed [7:0] in52,
    input wire signed [7:0] in53,
    input wire signed [7:0] in54,
    input wire signed [7:0] in55,
    input wire signed [7:0] in56,
    input wire signed [7:0] in57,
    input wire signed [7:0] in58,
    input wire signed [7:0] in59,
    input wire signed [7:0] in60,
    input wire signed [7:0] in61,
    input wire signed [7:0] in62,
    input wire signed [7:0] in63,
    output reg signed [23:0] out0,
    output reg signed [23:0] out1,
    output reg signed [23:0] out2,
    output reg signed [23:0] out3,
    output reg signed [23:0] out4,
    output reg signed [23:0] out5,
    output reg signed [23:0] out6,
    output reg signed [23:0] out7,
    output reg signed [23:0] out8,
    output reg signed [23:0] out9
);
always @(*) begin
    out0 = (in0 * 8'sh25) + (in1 * 8'she1) + (in3 * 8'sh1d) + (in4 * 8'sh1c) + (in5 * 8'she7) + (in7 * 8'she1) + (in8 * 8'sh2b) + (in9 * 8'sh17) + (in10 * 8'sh11) + (in11 * 8'shb9) + (in13 * 8'sh0c) + (in16 * 8'shdb) + (in17 * 8'sh13) + (in18 * 8'sh12) + (in19 * 8'she2) + (in20 * 8'she2) + (in21 * 8'sh1e) + (in22 * 8'sh3a) + (in24 * 8'sh09) + (in25 * 8'sh0b) + (in26 * 8'shdb) + (in27 * 8'shcb) + (in28 * 8'shd5) + (in29 * 8'shd4) + (in30 * 8'shd3) + (in31 * 8'shf4) + (in32 * 8'sh34) + (in34 * 8'sh12) + (in35 * 8'shd8) + (in36 * 8'sh21) + (in39 * 8'sh1a) + (in40 * 8'shc8) + (in41 * 8'sh1e) + (in42 * 8'shaf) + (in43 * 8'sh2a) + (in44 * 8'shbb) + (in45 * 8'sh09) + (in46 * 8'shd8) + (in47 * 8'shc1) + (in48 * 8'shd9) + (in49 * 8'shf3) + (in50 * 8'shea) + (in52 * 8'sh1d) + (in54 * 8'sh1a) + (in55 * 8'sh32) + (in57 * 8'shde) + (in58 * 8'shf8) + (in59 * 8'sh38) + (in60 * 8'shc9) + (in61 * 8'she2) + (in62 * 8'shea) + (in63 * 8'sh25);
    out1 = (in0 * 8'shf0) + (in2 * 8'sh2c) + (in3 * 8'shef) + (in7 * 8'sh27) + (in8 * 8'shc3) + (in9 * 8'sh2f) + (in10 * 8'sh1a) + (in11 * 8'shd5) + (in12 * 8'sh1d) + (in13 * 8'sh08) + (in14 * 8'shce) + (in16 * 8'shd6) + (in17 * 8'shf2) + (in18 * 8'she7) + (in20 * 8'sh19) + (in21 * 8'sh14) + (in23 * 8'sh1f) + (in24 * 8'she5) + (in25 * 8'shf2) + (in26 * 8'sh1d) + (in28 * 8'sh0c) + (in29 * 8'she8) + (in31 * 8'she1) + (in32 * 8'sh37) + (in33 * 8'sh39) + (in34 * 8'she9) + (in35 * 8'she4) + (in36 * 8'sh29) + (in37 * 8'shc1) + (in38 * 8'sh0e) + (in39 * 8'shb6) + (in40 * 8'sh20) + (in41 * 8'shcd) + (in42 * 8'sh22) + (in43 * 8'shd4) + (in44 * 8'sh1c) + (in45 * 8'sh23) + (in46 * 8'she8) + (in47 * 8'sh28) + (in48 * 8'sh24) + (in49 * 8'shd0) + (in50 * 8'shf0) + (in51 * 8'sh2b) + (in52 * 8'shb9) + (in53 * 8'sh34) + (in55 * 8'she8) + (in56 * 8'shee) + (in57 * 8'shf3) + (in58 * 8'shf8) + (in59 * 8'sh2d) + (in60 * 8'sh2a) + (in61 * 8'shca) + (in62 * 8'sh08) + (in63 * 8'shdf);
    out2 = (in0 * 8'sh24) + (in1 * 8'shcb) + (in2 * 8'shd5) + (in3 * 8'sh2b) + (in4 * 8'sh0c) + (in5 * 8'shdb) + (in6 * 8'shef) + (in7 * 8'shc2) + (in8 * 8'sh30) + (in9 * 8'sh2f) + (in10 * 8'sha1) + (in11 * 8'she9) + (in12 * 8'shf5) + (in13 * 8'shf2) + (in15 * 8'shea) + (in16 * 8'sh17) + (in17 * 8'she1) + (in18 * 8'sh1a) + (in19 * 8'she3) + (in20 * 8'sh12) + (in21 * 8'sh28) + (in22 * 8'shf5) + (in23 * 8'sh0f) + (in24 * 8'sh1d) + (in27 * 8'shbc) + (in28 * 8'sh20) + (in29 * 8'shdc) + (in30 * 8'sh12) + (in31 * 8'sh0d) + (in32 * 8'sh0b) + (in34 * 8'sh27) + (in35 * 8'sh21) + (in36 * 8'shd3) + (in38 * 8'sh36) + (in39 * 8'she3) + (in40 * 8'sh09) + (in42 * 8'shec) + (in43 * 8'shec) + (in44 * 8'sh11) + (in45 * 8'sh23) + (in47 * 8'sheb) + (in48 * 8'sh36) + (in49 * 8'sh2e) + (in51 * 8'shd5) + (in52 * 8'shd4) + (in56 * 8'sh0e) + (in57 * 8'she7) + (in58 * 8'shc0) + (in59 * 8'shd9) + (in60 * 8'sh2d) + (in61 * 8'shde) + (in62 * 8'sh1a) + (in63 * 8'shbe);
    out3 = (in0 * 8'shd4) + (in1 * 8'sh32) + (in2 * 8'sha8) + (in3 * 8'she0) + (in4 * 8'sh18) + (in5 * 8'sh28) + (in7 * 8'sh1e) + (in8 * 8'sh0e) + (in9 * 8'sh08) + (in10 * 8'shf0) + (in11 * 8'sh11) + (in12 * 8'sh1a) + (in13 * 8'sh1f) + (in15 * 8'shc4) + (in16 * 8'sh28) + (in17 * 8'shf0) + (in18 * 8'shd1) + (in19 * 8'shf3) + (in20 * 8'shdd) + (in22 * 8'sh16) + (in23 * 8'shae) + (in25 * 8'sh2b) + (in26 * 8'sh2a) + (in27 * 8'sh13) + (in28 * 8'shee) + (in30 * 8'shda) + (in32 * 8'shed) + (in35 * 8'sh25) + (in36 * 8'sh2f) + (in37 * 8'sh10) + (in38 * 8'she9) + (in39 * 8'sheb) + (in40 * 8'sh21) + (in41 * 8'shf3) + (in43 * 8'shd4) + (in44 * 8'shd4) + (in45 * 8'sh0b) + (in46 * 8'sh1e) + (in47 * 8'shde) + (in48 * 8'shec) + (in49 * 8'shd4) + (in50 * 8'sh17) + (in51 * 8'shaf) + (in53 * 8'she5) + (in54 * 8'sh0d) + (in55 * 8'shee) + (in56 * 8'sh0f) + (in57 * 8'sh0e) + (in58 * 8'she6) + (in59 * 8'shc6) + (in60 * 8'she3) + (in61 * 8'shda) + (in62 * 8'sh25) + (in63 * 8'shd3);
    out4 = (in0 * 8'sh25) + (in1 * 8'shd9) + (in2 * 8'sh16) + (in3 * 8'shd9) + (in4 * 8'shf8) + (in5 * 8'shf6) + (in6 * 8'she0) + (in7 * 8'sh2a) + (in8 * 8'shf2) + (in9 * 8'sh2e) + (in10 * 8'sha1) + (in11 * 8'shc2) + (in13 * 8'she8) + (in14 * 8'shd3) + (in15 * 8'sh32) + (in17 * 8'she9) + (in20 * 8'shcd) + (in21 * 8'shf2) + (in22 * 8'shcd) + (in23 * 8'sh10) + (in24 * 8'she1) + (in25 * 8'sh37) + (in28 * 8'sh31) + (in29 * 8'sh0d) + (in30 * 8'shd7) + (in31 * 8'sh23) + (in33 * 8'sh14) + (in34 * 8'shb9) + (in35 * 8'shf2) + (in36 * 8'sh11) + (in37 * 8'she3) + (in38 * 8'she5) + (in39 * 8'shf5) + (in40 * 8'shd6) + (in41 * 8'sh09) + (in42 * 8'sh81) + (in43 * 8'sh18) + (in45 * 8'shae) + (in46 * 8'sh1a) + (in47 * 8'shd9) + (in48 * 8'she0) + (in49 * 8'sh2f) + (in50 * 8'shc3) + (in51 * 8'sh1f) + (in52 * 8'shac) + (in53 * 8'sh3b) + (in54 * 8'shf5) + (in55 * 8'shf6) + (in56 * 8'sh27) + (in57 * 8'sh3d) + (in58 * 8'shf3) + (in59 * 8'shcb) + (in60 * 8'shf3) + (in61 * 8'sh24) + (in62 * 8'sh0c) + (in63 * 8'sh2a);
    out5 = (in0 * 8'sh2c) + (in1 * 8'sh08) + (in2 * 8'sh23) + (in3 * 8'sh1f) + (in4 * 8'sh20) + (in5 * 8'shc6) + (in6 * 8'sh1c) + (in9 * 8'sh2c) + (in10 * 8'sh2b) + (in13 * 8'she4) + (in14 * 8'sh22) + (in15 * 8'shaf) + (in16 * 8'sh11) + (in17 * 8'sh0f) + (in18 * 8'shbe) + (in19 * 8'shf7) + (in20 * 8'sh27) + (in21 * 8'she3) + (in22 * 8'shc7) + (in23 * 8'she2) + (in24 * 8'shcf) + (in26 * 8'shee) + (in27 * 8'sh11) + (in28 * 8'shc0) + (in29 * 8'sh25) + (in30 * 8'sh32) + (in31 * 8'sh31) + (in32 * 8'sh11) + (in33 * 8'sh8d) + (in35 * 8'sh09) + (in36 * 8'she0) + (in37 * 8'shed) + (in38 * 8'she0) + (in39 * 8'she9) + (in40 * 8'shed) + (in41 * 8'shee) + (in42 * 8'sh4b) + (in43 * 8'sh28) + (in45 * 8'shd4) + (in47 * 8'sh2e) + (in48 * 8'she3) + (in49 * 8'sh19) + (in50 * 8'shee) + (in53 * 8'shcf) + (in54 * 8'sh19) + (in55 * 8'she6) + (in56 * 8'shc3) + (in57 * 8'she8) + (in59 * 8'shef) + (in60 * 8'sh31) + (in61 * 8'sh1d) + (in62 * 8'sh23) + (in63 * 8'sh0c);
    out6 = (in0 * 8'sh0a) + (in1 * 8'sh33) + (in2 * 8'shed) + (in3 * 8'shcf) + (in4 * 8'shd0) + (in5 * 8'sheb) + (in6 * 8'shed) + (in7 * 8'sh11) + (in8 * 8'sh14) + (in9 * 8'shae) + (in10 * 8'sh2f) + (in11 * 8'sh15) + (in13 * 8'shef) + (in14 * 8'sh0c) + (in15 * 8'shbb) + (in16 * 8'she2) + (in17 * 8'shdf) + (in19 * 8'shdc) + (in20 * 8'sh23) + (in22 * 8'sh09) + (in24 * 8'sh1a) + (in25 * 8'sh25) + (in26 * 8'shb9) + (in27 * 8'shc9) + (in28 * 8'sh1a) + (in29 * 8'shcb) + (in31 * 8'shaf) + (in32 * 8'shdc) + (in33 * 8'shc3) + (in34 * 8'sh13) + (in35 * 8'shc5) + (in36 * 8'sh11) + (in37 * 8'shf2) + (in38 * 8'sh2b) + (in39 * 8'sh2a) + (in40 * 8'shea) + (in41 * 8'shd0) + (in42 * 8'shf4) + (in43 * 8'shf2) + (in44 * 8'shd2) + (in45 * 8'shd3) + (in46 * 8'shc2) + (in47 * 8'sh22) + (in48 * 8'sh0f) + (in49 * 8'sh17) + (in50 * 8'shaa) + (in51 * 8'sh17) + (in52 * 8'shf2) + (in53 * 8'sh1f) + (in54 * 8'sheb) + (in55 * 8'sh15) + (in56 * 8'sh11) + (in57 * 8'shd1) + (in58 * 8'sh1a) + (in59 * 8'sh2c) + (in60 * 8'sh24) + (in61 * 8'sh20) + (in63 * 8'sh12);
    out7 = (in0 * 8'shdb) + (in1 * 8'shc5) + (in3 * 8'sh25) + (in4 * 8'shca) + (in5 * 8'sh14) + (in6 * 8'sh23) + (in7 * 8'shf0) + (in8 * 8'she7) + (in9 * 8'shcd) + (in10 * 8'sh0d) + (in11 * 8'sh31) + (in12 * 8'shec) + (in13 * 8'sh0d) + (in14 * 8'shba) + (in15 * 8'sh3a) + (in16 * 8'shcd) + (in17 * 8'sh38) + (in18 * 8'sh0e) + (in19 * 8'she3) + (in20 * 8'shc3) + (in21 * 8'sh12) + (in22 * 8'shc5) + (in23 * 8'sh08) + (in24 * 8'she8) + (in25 * 8'sh41) + (in26 * 8'she2) + (in27 * 8'she6) + (in28 * 8'sh11) + (in30 * 8'shdc) + (in31 * 8'sh21) + (in32 * 8'shd7) + (in34 * 8'shdb) + (in35 * 8'sh0f) + (in36 * 8'shab) + (in37 * 8'she1) + (in39 * 8'shf1) + (in40 * 8'sh21) + (in41 * 8'shf4) + (in42 * 8'sh32) + (in43 * 8'sh11) + (in45 * 8'sh3b) + (in46 * 8'sh15) + (in49 * 8'shf1) + (in51 * 8'sh2a) + (in53 * 8'shce) + (in54 * 8'sh2c) + (in55 * 8'sh17) + (in56 * 8'sh23) + (in57 * 8'shdc) + (in58 * 8'sh27) + (in59 * 8'she6) + (in61 * 8'sh1e) + (in62 * 8'shbe) + (in63 * 8'shd2);
    out8 = (in0 * 8'she1) + (in1 * 8'shb6) + (in2 * 8'shf6) + (in3 * 8'she4) + (in4 * 8'she9) + (in7 * 8'shcd) + (in8 * 8'sh23) + (in9 * 8'shcb) + (in11 * 8'sh12) + (in12 * 8'sh31) + (in13 * 8'shf4) + (in15 * 8'shf5) + (in17 * 8'sh25) + (in18 * 8'shf5) + (in19 * 8'sh0b) + (in20 * 8'sh34) + (in21 * 8'shbf) + (in22 * 8'sh1f) + (in23 * 8'sh2c) + (in24 * 8'sh32) + (in25 * 8'shca) + (in26 * 8'sh0b) + (in28 * 8'sh0c) + (in30 * 8'shcc) + (in31 * 8'shd0) + (in32 * 8'she4) + (in33 * 8'she3) + (in34 * 8'sh13) + (in35 * 8'shea) + (in37 * 8'sh13) + (in38 * 8'shc2) + (in40 * 8'sh17) + (in41 * 8'sh34) + (in42 * 8'shd0) + (in43 * 8'shc1) + (in44 * 8'sh12) + (in45 * 8'she0) + (in46 * 8'sh19) + (in48 * 8'shed) + (in49 * 8'sh2a) + (in51 * 8'sh18) + (in52 * 8'sh1f) + (in53 * 8'she2) + (in55 * 8'sh9c) + (in56 * 8'shd9) + (in57 * 8'sh16) + (in58 * 8'sh08) + (in60 * 8'she5) + (in61 * 8'sheb) + (in62 * 8'sh19) + (in63 * 8'sh2d);
    out9 = (in0 * 8'sheb) + (in1 * 8'she6) + (in2 * 8'sh35) + (in3 * 8'shce) + (in5 * 8'sh2b) + (in6 * 8'she8) + (in7 * 8'sh1c) + (in8 * 8'sh0f) + (in9 * 8'sh2e) + (in10 * 8'shf6) + (in11 * 8'shb4) + (in12 * 8'shc0) + (in13 * 8'shd2) + (in15 * 8'sh2d) + (in17 * 8'shcc) + (in18 * 8'shef) + (in19 * 8'shf3) + (in20 * 8'sh0f) + (in21 * 8'shc7) + (in22 * 8'sh15) + (in23 * 8'sh21) + (in24 * 8'shd8) + (in25 * 8'shb2) + (in26 * 8'sh1c) + (in27 * 8'sh28) + (in28 * 8'sh14) + (in29 * 8'sh28) + (in30 * 8'shee) + (in31 * 8'sh25) + (in32 * 8'sh17) + (in33 * 8'she9) + (in35 * 8'sh26) + (in36 * 8'sh0a) + (in37 * 8'sh19) + (in38 * 8'sh31) + (in39 * 8'sh2e) + (in40 * 8'shf5) + (in41 * 8'sh08) + (in42 * 8'sh0a) + (in44 * 8'sh29) + (in45 * 8'shec) + (in46 * 8'shde) + (in47 * 8'shc2) + (in48 * 8'shb8) + (in49 * 8'shf3) + (in50 * 8'sh32) + (in52 * 8'she2) + (in53 * 8'shd9) + (in54 * 8'sh11) + (in55 * 8'sh0a) + (in56 * 8'shf0) + (in57 * 8'shd5) + (in58 * 8'shee) + (in59 * 8'sh24) + (in60 * 8'shd9) + (in61 * 8'sh1d) + (in62 * 8'shf8) + (in63 * 8'sh18);
end
endmodule