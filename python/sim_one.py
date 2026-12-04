"""Python version of R/sim_one.R (same design, same setting numbering).

Full data: N = 10000, 5 covariates, x_i ~ N(0, I_5),
           P(y_i = 1 | x_i) = p_i = 1 / (1 + exp(-(b0 + x_i' b))),
           beta = (b0, b) = (0.5, ..., 0.5).
Methods:   full (all N, reference); uniform (r draws, uniform); lopt
           (L-optimal: r draws with probability proportional to
           |y_i - p_i| * ||(1, x_i)||, true p_i, MLE weighted by
           1 / probability). Subsamples are drawn with replacement.
Settings:  r = 200 k for setting k = 1, ..., 10.
Each run:  1000 replications, spread over the available cores
           (SLURM_CPUS_PER_TASK on the cluster, all cores on a laptop);
           MSE = average of ||beta_hat - beta||^2.
Seed:      replication b of setting k uses seed 10^6 k + b, so settings
           never share seeds (up to 10^6 replications).

Usage:     python python/sim_one.py <setting id, 1-10>
"""
import os
import sys
from multiprocessing import Pool

import numpy as np
import pandas as pd
import statsmodels.api as sm

setting = int(sys.argv[1])  # 1, 2, ..., 10
r = 200 * setting
N = 10000
beta = np.full(6, 0.5)  # intercept and 5 slopes
cores = int(os.environ.get("SLURM_CPUS_PER_TASK", os.cpu_count()))


def fit(X, y, w=None):
    """(Weighted) logistic MLE, like R's glm(); X includes the 1s."""
    w = None if w is None else w / w.mean()
    return sm.GLM(y, X, family=sm.families.Binomial(),
                  var_weights=w).fit().params


def one_rep(b):
    rng = np.random.default_rng(1_000_000 * setting + b)
    X = np.column_stack([np.ones(N), rng.standard_normal((N, 5))])
    p = 1 / (1 + np.exp(-X @ beta))
    y = rng.binomial(1, p)

    unif = rng.integers(0, N, r)
    L_opt_prob = np.abs(y - p) * np.linalg.norm(X, axis=1)
    L_opt_prob /= L_opt_prob.sum()
    lopt = rng.choice(N, r, replace=True, p=L_opt_prob)

    est = [fit(X, y),
           fit(X[unif], y[unif]),
           fit(X[lopt], y[lopt], 1 / L_opt_prob[lopt])]
    return [np.sum((e - beta) ** 2) for e in est]


if __name__ == "__main__":
    with Pool(cores) as pool:
        se = np.array(pool.map(one_rep, range(1, 1001)))  # 1000 x 3

    res = pd.DataFrame({
        "setting": setting, "r": r, "method": ["full", "uniform", "lopt"],
        "mse": se.mean(axis=0),
    })
    res.to_csv(f"results/py_setting_{setting:02d}.csv", index=False)
    print(f"Setting {setting} done, r = {r} on {cores} cores")
