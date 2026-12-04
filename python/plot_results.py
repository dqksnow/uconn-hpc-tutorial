"""Plot MSE vs subsample size r for full, uniform and L-optimal.

Run on your laptop after downloading results/py_summary.csv.
Usage: python python/plot_results.py   ->  results/py_mse.pdf
"""
import matplotlib.pyplot as plt
import pandas as pd

res = pd.read_csv("results/py_summary.csv").sort_values("r")
labels = {"full": "full data", "uniform": "uniform", "lopt": "L-optimal"}
colors = {"full": "black", "uniform": "steelblue", "lopt": "firebrick"}

fig, ax = plt.subplots(figsize=(6, 4.5))
for m, label in labels.items():
    d = res[res.method == m]
    ax.plot(d.r, d.mse, "o-", color=colors[m], label=label)
ax.set_yscale("log")
ax.set_xlabel("subsample size r")
ax.set_ylabel("MSE")
ax.legend(frameon=False)
fig.savefig("results/py_mse.pdf", bbox_inches="tight")
print("Wrote results/py_mse.pdf")
