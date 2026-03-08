// SWAP Baseline — 4-element INT8 dot product
// Runtime weights — no constant propagation possible
// All 4 multipliers fully general
// Astropelion Labs — Nicholas Corvino — 2026

module swap_dot4_baseline (
    input  wire signed [7:0] in0,
    input  wire signed [7:0] in1,
    input  wire signed [7:0] in2,
    input  wire signed [7:0] in3,
    input  wire signed [7:0] w0,
    input  wire signed [7:0] w1,
    input  wire signed [7:0] w2,
    input  wire signed [7:0] w3,
    output wire signed [23:0] out
);

    assign out = (in0 * w0) +
                 (in1 * w1) +
                 (in2 * w2) +
                 (in3 * w3);

endmodule
