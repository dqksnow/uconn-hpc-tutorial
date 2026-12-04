# Simulation study: subsampling for logistic regression.
#
# Full data: N = 10000 observations, 5 covariates, x_i ~ N(0, I_5),
#            P(y_i = 1 | x_i) = p_i = 1 / (1 + exp(-(b0 + x_i' b))),
#            beta = (b0, b) = (0.5, 0.5, 0.5, 0.5, 0.5, 0.5).
# Methods:   full     MLE on all N observations (reference);
#            uniform  MLE on r observations drawn uniformly;
#            lopt     L-optimal: r observations drawn with probability
#                     proportional to |y_i - p_i| * ||(1, x_i)||, using
#                     the true p_i; MLE weighted by 1 / probability (IPW).
#            Subsamples are drawn with replacement.
# Settings:  subsample size r = 200, 400, ..., 2000 (10 settings);
#            setting id k gives r = 200 k.
# Each run:  1000 replications of ONE setting, spread over the available
#            cores (SLURM_CPUS_PER_TASK on the cluster, all cores on a
#            laptop). Each replication draws new full data. Reports the
#            MSE, the average of ||beta_hat - beta||^2, for each method.
# Seed:      replication b of setting id uses set.seed(1e6 * id + b), so
#            results do not depend on the number of cores, and settings
#            never share seeds (up to 10^6 replications).
#
# Usage:     Rscript R/sim_one.R <setting id, 1-10>

library(parallel)  # mclapply(), detectCores(); comes with R, load it

id <- as.integer(commandArgs(trailingOnly = TRUE)[1])  # 1, 2, ..., 10
r <- 200 * id
N <- 10000
beta <- rep(0.5, 6)  # intercept and 5 slopes
cores <- as.integer(Sys.getenv("SLURM_CPUS_PER_TASK", detectCores()))

one_rep <- function(b) {
  set.seed(1e6 * id + b)
  X <- matrix(rnorm(N * 5), N, 5)                    # full data
  p <- plogis(beta[1] + drop(X %*% beta[-1]))
  y <- rbinom(N, 1, p)
  unif <- sample(N, r, replace = TRUE)               # uniform subsample
  L_opt_prob <- abs(y - p) * sqrt(1 + rowSums(X^2))  # L-optimal
  L_opt_prob <- L_opt_prob / sum(L_opt_prob)
  lopt <- sample(N, r, replace = TRUE, prob = L_opt_prob)
  w <- 1 / L_opt_prob[lopt]                          # IPW weights
  est <- rbind(
    full    = coef(glm(y ~ X, family = binomial)),
    uniform = coef(glm(y[unif] ~ X[unif, ], family = binomial)),
    lopt    = coef(glm(y[lopt] ~ X[lopt, ], family = quasibinomial,
                       weights = w / mean(w))))
  rowSums(sweep(est, 2, beta)^2)                     # ||beta_hat - beta||^2
}

se <- do.call(cbind, mclapply(1:1000, one_rep, mc.cores = cores))
res <- data.frame(setting = id, r = r, method = rownames(se),
                  mse = rowMeans(se))
write.csv(res, sprintf("results/setting_%02d.csv", id), row.names = FALSE)
cat("Setting", id, "done, r =", r, "on", cores, "cores\n")
