"""Combine results/py_setting_*.csv into results/py_summary.csv."""
from pathlib import Path

import pandas as pd

files = sorted(Path("results").glob("py_setting_*.csv"))
res = pd.concat([pd.read_csv(f) for f in files])
res.to_csv("results/py_summary.csv", index=False)
print(res.to_string(index=False))
