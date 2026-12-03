"""Python version of R/sim_one.R (same design, same scenario numbering).

Model:     y = 1 + 2 x + e,  x ~ N(0, 1)
Errors:    normal; t with 3 df; contaminated (90% N(0,1), 10% N(0,10^2))
Scenarios: n in {50, 200, 1000} x 3 error types = 9 scenarios
Seed:      20261203 + scenario id

Usage:     python python/sim_one.py <scenario id, 1-9> [B]
"""
import sys
from pathlib import Path

import numpy as np
import pandas as pd
import statsmodels.api as sm

scenario = int(sys.argv[1])
B = int(sys.argv[2]) if len(sys.argv) > 2 else 2000

grid = [(n, e) for e in ["normal", "t3", "contaminated"]
        for n in [50, 200, 1000]]
n, error = grid[scenario - 1]
rng = np.random.default_rng(20261203 + scenario)


def draw_errors(size):
    if error == "normal":
        return rng.standard_normal(size)
    if error == "t3":
        return rng.standard_t(3, size)
    outlier = rng.random(size) < 0.1
    return np.where(outlier, rng.normal(0, 10, size),
                    rng.standard_normal(size))


est = np.empty((B, 2))
for b in range(B):
    x = rng.standard_normal(n)
    y = 1 + 2 * x + draw_errors(n)
    X = sm.add_constant(x)
    est[b, 0] = sm.OLS(y, X).fit().params[1]
    est[b, 1] = sm.RLM(y, X, M=sm.robust.norms.HuberT()).fit().params[1]

res = pd.DataFrame({
    "scenario": scenario, "n": n, "error": error,
    "method": ["ols", "huber"],
    "bias": est.mean(axis=0) - 2,
    "rmse": np.sqrt(((est - 2) ** 2).mean(axis=0)),
    "B": B,
})

Path("results").mkdir(exist_ok=True)
out = f"results/py_scenario_{scenario:02d}.csv"
res.to_csv(out, index=False)
print(f"Scenario {scenario} (n = {n}, errors = {error}) -> {out}")
