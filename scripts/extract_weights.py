import numpy as np

# Load weights
weights = np.load('swap_model_weights_int8.npy', allow_pickle=True).item()
fc3 = weights['fc3.weight']  # shape (10, 64)

# Apply threshold at ε=0.0240
# fc3 scale was ~0.003654, so ε=0.0240 → INT8 threshold = round(0.0240/0.003654) ≈ 7
threshold = 7
fc3_pruned = fc3.copy()
fc3_pruned[np.abs(fc3_pruned) <= threshold] = 0

# Stats
total = fc3_pruned.size
zeros = np.sum(fc3_pruned == 0)
print(f'fc3 weights: {total}')
print(f'Pruned to zero: {zeros} ({zeros/total*100:.1f}%)')
print(f'Remaining nonzero: {total-zeros}')
print(f'Weight range: {fc3_pruned.min()} to {fc3_pruned.max()}')
print()
print('fc3 pruned weights (10 rows x 64 cols):')
print(fc3_pruned)
