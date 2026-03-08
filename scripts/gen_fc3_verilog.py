import numpy as np

weights = np.load('swap_model_weights_int8.npy', allow_pickle=True).item()
fc3 = weights['fc3.weight']

# Apply same threshold
threshold = 7
fc3_pruned = fc3.copy()
fc3_pruned[np.abs(fc3_pruned) <= threshold] = 0

lines = []
lines.append("// SWAP — Static Weight Asymmetric Pruning")
lines.append("// fc3 layer: 64 inputs → 10 outputs")
lines.append("// INT8 weights hardcoded as synthesis-time literals")
lines.append("// Zero weights: multiplier structurally eliminated by Yosys")
lines.append("// Astropelion Labs — Nicholas Corvino — 2026")
lines.append("")
lines.append("module swap_fc3 (")
lines.append("    input  wire signed [7:0] in [0:63],")
lines.append("    output reg  signed [23:0] out [0:9]")
lines.append(");")
lines.append("")
lines.append("always @(*) begin")

zeros_total = 0
nonzero_total = 0

for neuron in range(10):
    lines.append(f"    // Neuron {neuron}")
    terms = []
    for i in range(64):
        w = int(fc3_pruned[neuron][i])
        if w == 0:
            zeros_total += 1
            # No term generated — structural elimination
        else:
            nonzero_total += 1
            terms.append(f"(in[{i}] * 8'sh{w & 0xFF:02x})")
    
    if terms:
        expr = " + ".join(terms)
        lines.append(f"    out[{neuron}] = {expr};")
    else:
        lines.append(f"    out[{neuron}] = 24'h0;")
    lines.append("")

lines.append("end")
lines.append("endmodule")

verilog = "\n".join(lines)
with open("swap_fc3.v", "w") as f:
    f.write(verilog)

print(f"Generated swap_fc3.v")
print(f"Zero weights (no multiplier): {zeros_total} ({zeros_total/640*100:.1f}%)")
print(f"Nonzero weights (multiplier): {nonzero_total} ({nonzero_total/640*100:.1f}%)")
print(f"Lines of Verilog: {len(lines)}")
