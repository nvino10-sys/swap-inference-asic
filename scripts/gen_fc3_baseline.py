# Generates swap_fc3_baseline.v
# Same fc3 computation but weights are runtime inputs
# Yosys cannot prune anything — full general multipliers throughout
# This is the comparison target for cell reduction measurement

lines = []
lines.append("// SWAP Baseline — fc3 with runtime weight inputs")
lines.append("// No constant propagation possible")
lines.append("// Astropelion Labs — Nicholas Corvino — 2026")
lines.append("")
lines.append("module swap_fc3_baseline (")
lines.append("    input  wire signed [7:0] in [0:63],")
lines.append("    input  wire signed [7:0] w [0:9][0:63],")
lines.append("    output reg  signed [23:0] out [0:9]")
lines.append(");")
lines.append("")
lines.append("always @(*) begin")

for neuron in range(10):
    terms = [f"(in[{i}] * w[{neuron}][{i}])" for i in range(64)]
    expr = " + ".join(terms)
    lines.append(f"    out[{neuron}] = {expr};")

lines.append("end")
lines.append("endmodule")

with open("swap_fc3_baseline.v", "w") as f:
    f.write("\n".join(lines))

print("Generated swap_fc3_baseline.v")
print("10 neurons x 64 weights = 640 full general multipliers")
print("No pruning possible — this is the worst case baseline")
