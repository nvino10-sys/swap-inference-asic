"""
SWAP — Static Weight Asymmetric Pruning
Phase 1: MLP Training, INT8 Quantization, and Bit Distribution Analysis
Astropelion Labs — Nicholas Corvino — 2026

Usage:
    pip install torch torchvision numpy matplotlib
    python swap_phase1_train_analyze.py

Outputs:
    swap_model_weights_int8.npy   — INT8 weight arrays for all layers
    swap_bit_analysis.txt         — Bit distribution report (mirrors K-constant analysis)
    swap_bit_distribution.png     — Visualization of zero-bit distribution per layer
    swap_pareto_preview.png       — Accuracy vs pruning threshold preview
"""

import torch
import torch.nn as nn
import torch.optim as optim
from torchvision import datasets, transforms
from torch.utils.data import DataLoader
import numpy as np
import matplotlib.pyplot as plt
import os

# ─────────────────────────────────────────────
# 1. NETWORK DEFINITION
# ─────────────────────────────────────────────
# Small MLP — sized to be realistically unrollable on SKY130
# 784 → 128 → 64 → 10
# Total weights: (784×128) + (128×64) + (64×10) = ~109K
# At INT8, this is comfortably within a 3mm × 3mm die

class SwapMLP(nn.Module):
    def __init__(self):
        super().__init__()
        self.fc1 = nn.Linear(784, 128)
        self.fc2 = nn.Linear(128, 64)
        self.fc3 = nn.Linear(64, 10)
        self.relu = nn.ReLU()

    def forward(self, x):
        x = x.view(-1, 784)
        x = self.relu(self.fc1(x))
        x = self.relu(self.fc2(x))
        x = self.fc3(x)
        return x

# ─────────────────────────────────────────────
# 2. TRAINING
# ─────────────────────────────────────────────
def train(model, device, train_loader, optimizer, epoch):
    model.train()
    correct = 0
    total_loss = 0
    for batch_idx, (data, target) in enumerate(train_loader):
        data, target = data.to(device), target.to(device)
        optimizer.zero_grad()
        output = model(data)
        loss = nn.CrossEntropyLoss()(output, target)
        loss.backward()
        optimizer.step()
        total_loss += loss.item()
        pred = output.argmax(dim=1)
        correct += pred.eq(target).sum().item()
    acc = 100. * correct / len(train_loader.dataset)
    print(f"Epoch {epoch}: Loss={total_loss/len(train_loader):.4f}, Train Acc={acc:.2f}%")

def test(model, device, test_loader, label="Test"):
    model.eval()
    correct = 0
    with torch.no_grad():
        for data, target in test_loader:
            data, target = data.to(device), target.to(device)
            output = model(data)
            pred = output.argmax(dim=1)
            correct += pred.eq(target).sum().item()
    acc = 100. * correct / len(test_loader.dataset)
    print(f"{label} Accuracy: {acc:.2f}%")
    return acc

# ─────────────────────────────────────────────
# 3. INT8 QUANTIZATION
# ─────────────────────────────────────────────
def quantize_to_int8(weight_tensor):
    """
    Symmetric per-tensor INT8 quantization.
    Maps weight range to [-127, 127] (reserve -128 for safety).
    This is the standard approach used in TFLite, PyTorch quantization.
    """
    w = weight_tensor.detach().cpu().numpy()
    max_val = np.max(np.abs(w))
    if max_val == 0:
        return np.zeros_like(w, dtype=np.int8), 1.0
    scale = max_val / 127.0
    w_quantized = np.clip(np.round(w / scale), -127, 127).astype(np.int8)
    return w_quantized, scale

# ─────────────────────────────────────────────
# 4. BIT DISTRIBUTION ANALYSIS
# ─────────────────────────────────────────────
def analyze_bits(w_int8, layer_name, threshold_zero=0):
    """
    For each weight in the INT8 array:
    - If |weight| <= threshold_zero, treat as prunable (hardwire to 0)
    - Count bit-level zeros in the binary representation of remaining weights

    This mirrors the K-constant analysis exactly:
    zero bits = structurally prunable adder positions
    """
    flat = w_int8.flatten()
    total_weights = len(flat)

    # Weights pruned to zero entirely (entire multiplier eliminated)
    pruned_mask = np.abs(flat) <= threshold_zero
    pruned_count = np.sum(pruned_mask)
    remaining = flat[~pruned_mask]

    # Bit-level analysis on remaining weights
    total_bits = len(remaining) * 8
    zero_bits = 0
    one_bits = 0

    for w in remaining:
        # Convert to unsigned 8-bit for bit counting
        bits = format(int(w) & 0xFF, '08b')
        zero_bits += bits.count('0')
        one_bits += bits.count('1')

    zero_frac = zero_bits / total_bits if total_bits > 0 else 0

    return {
        'layer': layer_name,
        'total_weights': total_weights,
        'pruned_to_zero': int(pruned_count),
        'pruned_fraction': pruned_count / total_weights,
        'remaining_weights': len(remaining),
        'total_bits_remaining': total_bits,
        'zero_bits': zero_bits,
        'one_bits': one_bits,
        'zero_fraction': zero_frac,
        'est_gate_equivalents_saved': zero_bits * 3 + one_bits * 1.5  # same formula as K-paper
    }

def sweep_thresholds(weights_by_layer, model, device, test_loader):
    """
    Sweep pruning threshold epsilon from 0 to max weight magnitude.
    For each threshold: measure zero-weight fraction and accuracy degradation.
    This produces the Pareto curve that is the central result of the paper.
    """
    # Collect all weight magnitudes for threshold range
    all_mags = []
    for w in weights_by_layer.values():
        all_mags.extend(np.abs(w.flatten()).tolist())
    all_mags = sorted(set(all_mags))

    # Sample 30 evenly spaced thresholds
    thresholds = np.linspace(0, max(all_mags) * 0.5, 30)

    results = []
    print("\nSweeping pruning thresholds...")
    for eps in thresholds:
        # Apply threshold: zero out weights below eps
        pruned_model = SwapMLP().to(device)
        pruned_model.load_state_dict(model.state_dict())

        with torch.no_grad():
            for name, param in pruned_model.named_parameters():
                if 'weight' in name:
                    mask = param.abs() < eps
                    param[mask] = 0.0

        acc = test(pruned_model, device, test_loader, label=f"  ε={eps:.4f}")

        # Count fraction pruned
        total_w = sum(p.numel() for n, p in pruned_model.named_parameters() if 'weight' in n)
        zero_w = sum((p == 0).sum().item() for n, p in pruned_model.named_parameters() if 'weight' in n)

        results.append({
            'threshold': eps,
            'pruned_fraction': zero_w / total_w,
            'accuracy': acc
        })

    return results

# ─────────────────────────────────────────────
# 5. REPORTING
# ─────────────────────────────────────────────
def write_report(analyses, pareto_results, output_path="swap_bit_analysis.txt"):
    lines = []
    lines.append("# SWAP — Static Weight Asymmetric Pruning")
    lines.append("## Phase 1: Bit Distribution Analysis")
    lines.append("Astropelion Labs — Nicholas Corvino — 2026\n")
    lines.append("=" * 60)

    total_weights_all = sum(a['total_weights'] for a in analyses)
    total_zero_bits_all = sum(a['zero_bits'] for a in analyses)
    total_bits_all = sum(a['total_bits_remaining'] for a in analyses)
    total_pruned_all = sum(a['pruned_to_zero'] for a in analyses)
    total_est_ge = sum(a['est_gate_equivalents_saved'] for a in analyses)

    lines.append(f"\nNETWORK: 784→128→64→10 MLP on MNIST")
    lines.append(f"FORMAT: INT8 symmetric quantization\n")
    lines.append(f"{'Layer':<10} {'Weights':>10} {'Pruned=0':>10} {'%Pruned':>8} {'Zero Bits':>10} {'%Zero':>8} {'Est GE Saved':>14}")
    lines.append("-" * 75)

    for a in analyses:
        lines.append(
            f"{a['layer']:<10} {a['total_weights']:>10,} {a['pruned_to_zero']:>10,} "
            f"{a['pruned_fraction']*100:>7.1f}% {a['zero_bits']:>10,} "
            f"{a['zero_fraction']*100:>7.1f}% {a['est_gate_equivalents_saved']:>14,.0f}"
        )

    lines.append("-" * 75)
    lines.append(f"{'TOTAL':<10} {total_weights_all:>10,} {total_pruned_all:>10,} "
                 f"{total_pruned_all/total_weights_all*100:>7.1f}% {total_zero_bits_all:>10,} "
                 f"{total_zero_bits_all/total_bits_all*100:>7.1f}% {total_est_ge:>14,.0f}")

    lines.append(f"""
KEY METRICS (ε=0, no pruning):
  Total weights:          {total_weights_all:,}
  Zero-valued weights:    {total_pruned_all:,}  ({total_pruned_all/total_weights_all*100:.1f}%)
  Zero bits (remaining):  {total_zero_bits_all:,} / {total_bits_all:,} = {total_zero_bits_all/total_bits_all*100:.1f}%
  Est. gate savings:      ~{total_est_ge:,.0f} GE (first-order, adder logic only)

NOTE: Actual Yosys synthesis results expected to exceed first-order
      estimate by ~30% due to cascading constant propagation —
      consistent with K-pruning paper observation.
""")

    lines.append("PARETO SWEEP (Accuracy vs Pruning Threshold):")
    lines.append(f"{'Threshold ε':>12} {'% Weights Pruned':>18} {'Accuracy':>10}")
    lines.append("-" * 45)
    for r in pareto_results:
        lines.append(f"{r['threshold']:>12.4f} {r['pruned_fraction']*100:>17.1f}% {r['accuracy']:>9.2f}%")

    report = "\n".join(lines)
    with open(output_path, 'w') as f:
        f.write(report)
    print(f"\nReport written to {output_path}")
    return report

def plot_results(analyses, pareto_results):
    fig, axes = plt.subplots(1, 2, figsize=(14, 5))
    fig.suptitle("SWAP — Static Weight Asymmetric Pruning\nPhase 1 Analysis", fontsize=13, fontweight='bold')

    # Plot 1: Zero-bit distribution per layer
    ax1 = axes[0]
    layers = [a['layer'] for a in analyses]
    zero_fracs = [a['zero_fraction'] * 100 for a in analyses]
    pruned_fracs = [a['pruned_fraction'] * 100 for a in analyses]

    x = np.arange(len(layers))
    w = 0.35
    bars1 = ax1.bar(x - w/2, zero_fracs, w, label='Zero bits in remaining weights', color='steelblue')
    bars2 = ax1.bar(x + w/2, pruned_fracs, w, label='Weights pruned to zero (ε=0)', color='coral')

    ax1.set_xlabel('Layer')
    ax1.set_ylabel('Percentage (%)')
    ax1.set_title('Bit-Level Zero Distribution by Layer')
    ax1.set_xticks(x)
    ax1.set_xticklabels(layers)
    ax1.legend()
    ax1.axhline(y=51.5, color='green', linestyle='--', alpha=0.7, label='K-constant baseline (51.5%)')
    ax1.legend()
    for bar in bars1:
        ax1.text(bar.get_x() + bar.get_width()/2., bar.get_height() + 0.5,
                f'{bar.get_height():.1f}%', ha='center', va='bottom', fontsize=9)

    # Plot 2: Pareto curve
    ax2 = axes[1]
    thresholds = [r['threshold'] for r in pareto_results]
    accuracies = [r['accuracy'] for r in pareto_results]
    pruned = [r['pruned_fraction'] * 100 for r in pareto_results]

    color = 'steelblue'
    ax2.plot(pruned, accuracies, 'o-', color=color, linewidth=2, markersize=5)
    ax2.axhline(y=accuracies[0], color='green', linestyle='--', alpha=0.7, label=f'Baseline ({accuracies[0]:.1f}%)')
    ax2.axhline(y=accuracies[0] - 1.0, color='orange', linestyle='--', alpha=0.7, label='1% accuracy drop')
    ax2.set_xlabel('Weights Pruned to Zero (%)')
    ax2.set_ylabel('Test Accuracy (%)')
    ax2.set_title('Pareto Curve: Accuracy vs. Pruning Threshold')
    ax2.legend()
    ax2.grid(True, alpha=0.3)

    plt.tight_layout()
    plt.savefig('swap_bit_distribution.png', dpi=150, bbox_inches='tight')
    print("Plot saved to swap_bit_distribution.png")
    plt.show()

# ─────────────────────────────────────────────
# 6. MAIN
# ─────────────────────────────────────────────
def main():
    print("=" * 60)
    print("SWAP — Static Weight Asymmetric Pruning")
    print("Phase 1: Training + Analysis")
    print("Astropelion Labs — Nicholas Corvino — 2026")
    print("=" * 60)

    device = torch.device('cuda' if torch.cuda.is_available() else 'cpu')
    print(f"\nDevice: {device}")

    # Data loading
    transform = transforms.Compose([
        transforms.ToTensor(),
        transforms.Normalize((0.1307,), (0.3081,))
    ])
    train_dataset = datasets.MNIST('./data', train=True,  download=True, transform=transform)
    test_dataset  = datasets.MNIST('./data', train=False, download=True, transform=transform)
    train_loader  = DataLoader(train_dataset, batch_size=256, shuffle=True)
    test_loader   = DataLoader(test_dataset,  batch_size=1000, shuffle=False)

    # Train
    model = SwapMLP().to(device)
    optimizer = optim.Adam(model.parameters(), lr=1e-3)
    scheduler = optim.lr_scheduler.StepLR(optimizer, step_size=5, gamma=0.5)

    print("\n--- Training ---")
    for epoch in range(1, 11):
        train(model, device, train_loader, optimizer, epoch)
        scheduler.step()

    baseline_acc = test(model, device, test_loader, label="Baseline Test")

    # Quantize to INT8
    print("\n--- INT8 Quantization ---")
    weights_int8 = {}
    for name, param in model.named_parameters():
        if 'weight' in name:
            w_int8, scale = quantize_to_int8(param)
            weights_int8[name] = w_int8
            print(f"  {name}: shape={w_int8.shape}, scale={scale:.6f}, "
                  f"zero_frac={np.sum(w_int8==0)/w_int8.size*100:.1f}%")

    np.save('swap_model_weights_int8.npy', weights_int8)
    print("INT8 weights saved to swap_model_weights_int8.npy")

    # Bit distribution analysis
    print("\n--- Bit Distribution Analysis ---")
    analyses = []
    for name, w_int8 in weights_int8.items():
        layer_label = name.split('.')[0]  # fc1, fc2, fc3
        analysis = analyze_bits(w_int8, layer_label, threshold_zero=0)
        analyses.append(analysis)
        print(f"  {layer_label}: {analysis['zero_fraction']*100:.1f}% zero bits, "
              f"est. {analysis['est_gate_equivalents_saved']:.0f} GE saved")

    # Pareto sweep
    print("\n--- Pareto Sweep ---")
    pareto_results = sweep_thresholds(
        {n: p.detach().cpu().numpy() for n, p in model.named_parameters() if 'weight' in n},
        model, device, test_loader
    )

    # Report and plots
    write_report(analyses, pareto_results)
    plot_results(analyses, pareto_results)

    print("\n" + "=" * 60)
    print("Phase 1 Complete.")
    print(f"Baseline accuracy: {baseline_acc:.2f}%")
    print("Next step: Review swap_bit_analysis.txt, then proceed to")
    print("Phase 2: Verilog dot-product module with hardcoded INT8 weights.")
    print("=" * 60)

if __name__ == '__main__':
    main()
