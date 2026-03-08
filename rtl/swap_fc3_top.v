// SWAP — Static Weight Asymmetric Pruning
// fc3 top-level with registered I/O for OpenLane timing analysis
// 64 INT8 inputs → 10 INT24 outputs, pipelined 1 stage
// Astropelion Labs — Nicholas Corvino — 2026

module swap_fc3_top (
    input  wire        clk,
    input  wire        rst_n,
    input  wire signed [7:0]  in0,  input wire signed [7:0]  in1,
    input  wire signed [7:0]  in2,  input wire signed [7:0]  in3,
    input  wire signed [7:0]  in4,  input wire signed [7:0]  in5,
    input  wire signed [7:0]  in6,  input wire signed [7:0]  in7,
    input  wire signed [7:0]  in8,  input wire signed [7:0]  in9,
    input  wire signed [7:0]  in10, input wire signed [7:0]  in11,
    input  wire signed [7:0]  in12, input wire signed [7:0]  in13,
    input  wire signed [7:0]  in14, input wire signed [7:0]  in15,
    input  wire signed [7:0]  in16, input wire signed [7:0]  in17,
    input  wire signed [7:0]  in18, input wire signed [7:0]  in19,
    input  wire signed [7:0]  in20, input wire signed [7:0]  in21,
    input  wire signed [7:0]  in22, input wire signed [7:0]  in23,
    input  wire signed [7:0]  in24, input wire signed [7:0]  in25,
    input  wire signed [7:0]  in26, input wire signed [7:0]  in27,
    input  wire signed [7:0]  in28, input wire signed [7:0]  in29,
    input  wire signed [7:0]  in30, input wire signed [7:0]  in31,
    input  wire signed [7:0]  in32, input wire signed [7:0]  in33,
    input  wire signed [7:0]  in34, input wire signed [7:0]  in35,
    input  wire signed [7:0]  in36, input wire signed [7:0]  in37,
    input  wire signed [7:0]  in38, input wire signed [7:0]  in39,
    input  wire signed [7:0]  in40, input wire signed [7:0]  in41,
    input  wire signed [7:0]  in42, input wire signed [7:0]  in43,
    input  wire signed [7:0]  in44, input wire signed [7:0]  in45,
    input  wire signed [7:0]  in46, input wire signed [7:0]  in47,
    input  wire signed [7:0]  in48, input wire signed [7:0]  in49,
    input  wire signed [7:0]  in50, input wire signed [7:0]  in51,
    input  wire signed [7:0]  in52, input wire signed [7:0]  in53,
    input  wire signed [7:0]  in54, input wire signed [7:0]  in55,
    input  wire signed [7:0]  in56, input wire signed [7:0]  in57,
    input  wire signed [7:0]  in58, input wire signed [7:0]  in59,
    input  wire signed [7:0]  in60, input wire signed [7:0]  in61,
    input  wire signed [7:0]  in62, input wire signed [7:0]  in63,
    output reg  signed [23:0] out0, output reg signed [23:0] out1,
    output reg  signed [23:0] out2, output reg signed [23:0] out3,
    output reg  signed [23:0] out4, output reg signed [23:0] out5,
    output reg  signed [23:0] out6, output reg signed [23:0] out7,
    output reg  signed [23:0] out8, output reg signed [23:0] out9
);

// Combinatorial fc3 computation with hardcoded weights
wire signed [23:0] comb0, comb1, comb2, comb3, comb4;
wire signed [23:0] comb5, comb6, comb7, comb8, comb9;

swap_fc3 fc3_inst (
    .in0(in0),   .in1(in1),   .in2(in2),   .in3(in3),
    .in4(in4),   .in5(in5),   .in6(in6),   .in7(in7),
    .in8(in8),   .in9(in9),   .in10(in10), .in11(in11),
    .in12(in12), .in13(in13), .in14(in14), .in15(in15),
    .in16(in16), .in17(in17), .in18(in18), .in19(in19),
    .in20(in20), .in21(in21), .in22(in22), .in23(in23),
    .in24(in24), .in25(in25), .in26(in26), .in27(in27),
    .in28(in28), .in29(in29), .in30(in30), .in31(in31),
    .in32(in32), .in33(in33), .in34(in34), .in35(in35),
    .in36(in36), .in37(in37), .in38(in38), .in39(in39),
    .in40(in40), .in41(in41), .in42(in42), .in43(in43),
    .in44(in44), .in45(in45), .in46(in46), .in47(in47),
    .in48(in48), .in49(in49), .in50(in50), .in51(in51),
    .in52(in52), .in53(in53), .in54(in54), .in55(in55),
    .in56(in56), .in57(in57), .in58(in58), .in59(in59),
    .in60(in60), .in61(in61), .in62(in62), .in63(in63),
    .out0(comb0), .out1(comb1), .out2(comb2), .out3(comb3),
    .out4(comb4), .out5(comb5), .out6(comb6), .out7(comb7),
    .out8(comb8), .out9(comb9)
);

// Output registers
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        out0<=0; out1<=0; out2<=0; out3<=0; out4<=0;
        out5<=0; out6<=0; out7<=0; out8<=0; out9<=0;
    end else begin
        out0<=comb0; out1<=comb1; out2<=comb2; out3<=comb3;
        out4<=comb4; out5<=comb5; out6<=comb6; out7<=comb7;
        out8<=comb8; out9<=comb9;
    end
end

endmodule
