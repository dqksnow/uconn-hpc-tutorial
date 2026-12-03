"""Combine results/py_scenario_*.csv into results/py_summary.csv."""
from pathlib import Path

import pandas as pd

files = sorted(Path("results").glob("py_scenario_*.csv"))
print(f"Found {len(files)} result files")
res = pd.concat([pd.read_csv(f) for f in files])
res = res.sort_values(["error", "n", "method"])
res.to_csv("results/py_summary.csv", index=False)
print(res.to_string(index=False))
