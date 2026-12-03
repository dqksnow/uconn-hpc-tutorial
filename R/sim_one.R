# Simulation study: OLS vs Huber regression under heavy-tailed errors.
#
# Model:     y = 1 + 2 x + e,  x ~ N(0, 1)
# Errors:    normal N(0, 1); t with 3 df; contaminated
#            (90% N(0, 1), 10% N(0, 10^2))
# Scenarios: n in {50, 200, 1000} x 3 error types = 9 scenarios
# Each run:  B replications (default 2000) of ONE scenario; reports the
#            bias and RMSE of the slope estimate for each method.
# Seed:      20261203 + scenario id (different but reproducible per task)
#
# Usage:     Rscript R/sim_one.R <scenario id, 1-9> [B]

library(MASS)  # rlm(); ships with R, nothing to install

args <- commandArgs(trailingOnly = TRUE)
id <- as.integer(args[1])
B <- if (length(args) >= 2) as.integer(args[2]) else 2000

grid <- expand.grid(
  n = c(50, 200, 1000),
  error = c("normal", "t3", "contaminated"),
  stringsAsFactors = FALSE
)
stopifnot(!is.na(id), id >= 1, id <= nrow(grid))
n <- grid$n[id]
error <- grid$error[id]

set.seed(20261203 + id)

draw_errors <- function(n, type) {
  switch(type,
    normal = rnorm(n),
    t3 = rt(n, df = 3),
    contaminated = ifelse(runif(n) < 0.1, rnorm(n, sd = 10), rnorm(n))
  )
}

one_rep <- function() {
  x <- rnorm(n)
  y <- 1 + 2 * x + draw_errors(n, error)
  c(
    ols = coef(lm(y ~ x))[[2]],
    huber = coef(rlm(y ~ x, maxit = 50))[[2]]
  )
}

est <- t(replicate(B, one_rep()))  # B x 2 matrix: columns ols, huber

res <- data.frame(
  scenario = id, n = n, error = error, method = colnames(est),
  bias = colMeans(est) - 2,
  rmse = sqrt(colMeans((est - 2)^2)),
  B = B
)

dir.create("results", showWarnings = FALSE)
out <- sprintf("results/scenario_%02d.csv", id)
write.csv(res, out, row.names = FALSE)
cat("Scenario", id, "( n =", n, ", errors =", error, ") ->", out, "\n")
