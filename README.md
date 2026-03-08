# SWAP: Static Weight Asymmetric Pruning for Fixed-Function Inference ASICs

**Author:** Nicholas Corvino — Astropelion Labs, Woodbury NJ  
**Email:** astropelionlabs@gmail.com  
**ORCID:** 0009-0005-2239-1115  
**Provisional Patent:** USPTO #63/999,341  
**Preprint:** Zenodo — DOI: 10.5281/zenodo.18905781 — March 2026  

---

## Overview

SWAP is a synthesis-time technique for reducing gate count in fixed-function neural network inference ASICs. By injecting frozen trained weights as synthesis-time literals rather than runtime-loaded registers, the synthesis tool structurally eliminates zero-weight multipliers and replaces non-zero constant multiplications with optimized shift-and-add networks.

The result is a chip where eliminated computation does not exist as hardware in the first place — no runtime detection logic, no compressed storage formats, no scheduling overhead.

**Key result:** 70.3% cell reduction on the fc3 output layer (108,053 vs 363,390 cells) with only 0.10% accuracy loss vs float32 baseline. Physical implementation on SKY130 130nm is DRC and LVS clean with full timing closure across all process corners.

---

## Results Summary

| Metric | SWAP | Baseline |
|--------|------|----------|
| Cells (Yosys generic) | 108,053 | 363,390 |
| Cell reduction | **70.3%** | — |
| Accuracy (INT8, epsilon=0.0240) | 97.61% | 97.67% |
| Accuracy loss vs float32 | -0.10% | -0.04% |
| Die area (SKY130 130nm) | ~1,200 x 1,200 µm | — |
| Setup WNS worst corner | +66.53 ns | — |
| Hold WNS all corners | +9.19 ns | — |
| LVS | Clean ✓ | — |
| DRC | Clean ✓ | — |
| Power (nom_tt_025C_1v80) | 0.862 W | — |
| Throughput | 10M inferences/sec @ 10MHz | — |
| Energy per inference | 86.2 nJ | — |

---

## How SWAP Works

**Step 1 — Train:** Train the model to convergence using standard methods.  
**Step 2 — Quantize:** Apply symmetric INT8 quantization with scale = max(|w|)/127.  
**Step 3 — Prune:** Zero weights with |w_int8| < threshold epsilon.  
**Step 4 — Inject:** Generate RTL with weights as synthesis-time literals.

Zero weights are omitted entirely. Non-zero weights use signed hex constants:
```verilog
// Synthesis tool sees constant multiplications and generates shift-and-add networks
assign out0 = (in0 * 8'sh25) + (in2 * 8'she1) + (in5 * 8'sh1d) + ...;
// in1, in3, in4 pruned — absent from hardware entirely
```

---

## Repository Structure

| File | Description |
|------|-------------|
| `scripts/swap_phase1_train_analyze.py` | Training, INT8 quantization, bit analysis, Pareto sweep |
| `scripts/swap_quant_pruning_separation.py` | Quantization/pruning separation experiment |
| `scripts/extract_weights.py` | Extract fc3 weights at design point epsilon=0.0240 |
| `scripts/gen_fc3_verilog.py` | Generate pruned SWAP RTL with hardcoded weights |
| `scripts/gen_fc3_baseline.py` | Generate baseline RTL with runtime weights |
| `scripts/synth.ys` | Yosys synthesis script |
| `rtl/swap_fc3.v` | Pruned fc3 layer — SWAP implementation |
| `rtl/swap_fc3_baseline.v` | Baseline fc3 layer — runtime weights |
| `rtl/swap_fc3_top.v` | Registered wrapper for OpenLane physical implementation |
| `rtl/swap_fc3_tb.v` | Testbench — 5/5 vectors pass |
| `rtl/swap_dot4.v` | Pruned 4-element dot product unit (75.0% reduction) |
| `rtl/swap_dot4_baseline.v` | Baseline dot product unit |
| `rtl/swap_dot4_tb.v` | Dot product testbench |
| `openlane/swap_fc3/config.json` | OpenLane 2 configuration (SKY130, proven clean) |
| `openlane/swap_fc3/constraints.sdc` | SDC timing constraints |
| `docs/swap_paper_final.pdf` | Full technical paper |

---

## Requirements

**Model training:**
- Python 3.10+
- PyTorch, torchvision, numpy, matplotlib

**Synthesis:**
- Yosys 0.46+

**Physical implementation:**
- OpenLane 2
- SKY130A PDK (via volare)

---

## Reproducing Results
```bash
# Train model and run bit analysis
python3 scripts/swap_phase1_train_analyze.py

# Run quantization/pruning separation experiment
python3 scripts/swap_quant_pruning_separation.py

# Extract weights at design point
python3 scripts/extract_weights.py

# Generate SWAP RTL
python3 scripts/gen_fc3_verilog.py

# Synthesize (inside Yosys/nix-shell)
yosys scripts/synth.ys

# Verify RTL simulation
cd rtl
iverilog -o swap_fc3_sim swap_fc3_tb.v swap_fc3_top.v swap_fc3.v && vvp swap_fc3_sim
# Expected output: 5/5 PASSED — ALL VECTORS PASS

# Physical implementation
python3 -m openlane openlane/swap_fc3/config.json
```

---

## Citation

If you use this work please cite:
```
N. Corvino, "SWAP: Static Weight Asymmetric Pruning for Fixed-Function Inference ASICs,"
Astropelion Labs, Woodbury NJ, March 2026.
Zenodo DOI: 10.5281/zenodo.18905781
USPTO Provisional Patent #63/999,341.
```

---

## License

This repository is released under **CC BY-NC-ND 4.0** for academic and research use.  
Commercial use requires a separate patent license. See [COMMERCIAL_LICENSE.md](COMMERCIAL_LICENSE.md).

© 2026 Nicholas Corvino, Astropelion Labs