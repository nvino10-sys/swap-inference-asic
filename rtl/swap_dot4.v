// SWAP — Static Weight Asymmetric Pruning
// 4-element INT8 dot product, pruned version
// Weights from fc3 neuron 0, epsilon=0.0240
// w[0]=37, w[1]=-31, w[2]=0 (PRUNED), w[3]=29
// w[2] multiplier structurally absent — no gate, no wire
// Astropelion Labs — Nicholas Corvino — 2026

module swap_dot4 (
    input  wire signed [7:0] in0,
    input  wire signed [7:0] in1,
    input  wire signed [7:0] in2,
    input  wire signed [7:0] in3,
    output wire signed [23:0] out
);

    // w[0] = 37  = 8'sh25
    // w[1] = -31 = 8'she1
    // w[2] = 0   → no logic generated
    // w[3] = 29  = 8'sh1d

    assign out = (in0 * 8'sh25) +
                 (in1 * 8'she1) +
                 (in3 * 8'sh1d);

endmodule
