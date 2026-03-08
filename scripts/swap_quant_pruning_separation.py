import torch
import torch.nn as nn
import numpy as np
from torchvision import datasets, transforms

# ── Model definition ──────────────────────────────────────────────────────────
class MLP(nn.Module):
    def __init__(self):
        super().__init__()
        self.fc1 = nn.Linear(784, 128)
        self.fc2 = nn.Linear(128, 64)
        self.fc3 = nn.Linear(64, 10)
    def forward(self, x):
        x = torch.relu(self.fc1(x.view(-1, 784)))
        x = torch.relu(self.fc2(x))
        return self.fc3(x)

# ── Load test data ─────────────────────────────────────────────────────────────
transform = transforms.Compose([transforms.ToTensor(),
                                 transforms.Normalize((0.1307,), (0.3081,))])
test_data = datasets.MNIST('./data', train=False, download=True, transform=transform)
test_loader = torch.utils.data.DataLoader(test_data, batch_size=1000)

def evaluate(model):
    model.eval()
    correct = 0
    with torch.no_grad():
        for data, target in test_loader:
            pred = model(data).argmax(dim=1)
            correct += pred.eq(target).sum().item()
    return 100.0 * correct / len(test_data)

# ── Train float32 model ────────────────────────────────────────────────────────
print("Training float32 model...")
train_data = datasets.MNIST('./data', train=True, download=True, transform=transform)
train_loader = torch.utils.data.DataLoader(train_data, batch_size=256, shuffle=True)

model = MLP()
optimizer = torch.optim.Adam(model.parameters())
criterion = nn.CrossEntropyLoss()

for epoch in range(10):
    model.train()
    for data, target in train_loader:
        optimizer.zero_grad()
        criterion(model(data), target).backward()
        optimizer.step()

float32_acc = evaluate(model)
print(f"Float32 baseline accuracy: {float32_acc:.2f}%")

# ── INT8 quantization only (no pruning) ───────────────────────────────────────
def quantize_weights(model):
    q_model = MLP()
    q_model.load_state_dict(model.state_dict())
    for layer in [q_model.fc1, q_model.fc2, q_model.fc3]:
        w = layer.weight.data
        scale = w.abs().max() / 127.0
        layer.weight.data = (w / scale).round().clamp(-127, 127) * scale
    return q_model

q_model = quantize_weights(model)
int8_acc = evaluate(q_model)
print(f"INT8 quantized (no pruning): {int8_acc:.2f}%")
print(f"Quantization error alone: {float32_acc - int8_acc:.4f}%")

# ── Pareto sweep: INT8 + pruning ───────────────────────────────────────────────
print("\nRunning separation sweep...")
print(f"{'Epsilon':>8} {'Pruned%':>8} {'Float32':>8} {'INT8':>8} {'Pruned':>8} {'vs Float32':>10} {'vs INT8':>10}")
print("-" * 75)

epsilons = [0.0000, 0.0080, 0.0160, 0.0240, 0.0320, 0.0400, 0.0480]

for eps in epsilons:
    p_model = quantize_weights(model)
    total = 0
    pruned = 0
    for layer in [p_model.fc1, p_model.fc2, p_model.fc3]:
        w = layer.weight.data
        scale = w.abs().max() / 127.0
        mask = w.abs() < eps
        layer.weight.data[mask] = 0.0
        pruned += mask.sum().item()
        total += w.numel()
    
    pruned_pct = 100.0 * pruned / total
    pruned_acc = evaluate(p_model)
    delta_float = pruned_acc - float32_acc
    delta_int8  = pruned_acc - int8_acc
    
    print(f"{eps:>8.4f} {pruned_pct:>8.1f}% {float32_acc:>8.2f}% {int8_acc:>8.2f}% {pruned_acc:>8.2f}% {delta_float:>+10.4f}% {delta_int8:>+10.4f}%")

print("\nDone. Quantization and pruning error sources separated.")
