import pandas as pd
import matplotlib.pyplot as plt
import numpy as np

# Load data
biased = pd.read_csv('/opt/cassandra/results_biased.csv')
clean1 = pd.read_csv('/opt/cassandra/results_clean_run1.csv')
clean2 = pd.read_csv('/opt/cassandra/results_clean.csv')

# Filter RF1 only
biased_rf1 = biased[biased['rf'] == 'RF1']
clean1_rf1 = clean1[clean1['rf'] == 'RF1']
clean2_rf1 = clean2[clean2['rf'] == 'RF1']

# Consistency levels
cls = ['ONE', 'QUORUM', 'ALL']

# Theory line (relative, normalised to ONE=3000)
theory = [3000, 2550, 2100]

# Plot
fig, ax = plt.subplots(figsize=(10, 6))

ax.plot(cls, theory, 'k--', marker='s', label='Theory (expected)', linewidth=2)
ax.plot(cls, biased_rf1['op_rate'].values, 'r-', marker='o', label='Biased (no warm-up)', linewidth=2)
ax.plot(cls, clean1_rf1['op_rate'].values, 'g-', marker='^', label='Clean Run 1', linewidth=2)
ax.plot(cls, clean2_rf1['op_rate'].values, 'b-', marker='D', label='Clean Run 2', linewidth=2)

ax.set_title('JVM Warm-Up Bias: Biased vs Clean Results (RF1)', fontsize=14, fontweight='bold')
ax.set_xlabel('Consistency Level', fontsize=12)
ax.set_ylabel('Op Rate (ops/sec)', fontsize=12)
ax.legend(fontsize=11)
ax.grid(True, alpha=0.3)

plt.tight_layout()
plt.savefig('/opt/cassandra/jvm_bias_comparison.png', dpi=150)
print("Graph saved!")