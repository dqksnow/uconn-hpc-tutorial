# Plot MSE vs subsample size r for full, uniform and L-optimal.
# Run on your laptop after downloading results/summary.csv.
# Usage: Rscript R/plot_results.R   ->  results/mse.pdf

res <- read.csv("results/summary.csv")
cols <- c(full = "black", uniform = "steelblue", lopt = "firebrick")

pdf("results/mse.pdf", width = 6, height = 4.5)
par(mar = c(4, 4, 1, 1))
plot(res$r, res$mse, type = "n", log = "y",
     xlab = "subsample size r", ylab = "MSE")
for (m in names(cols)) {
  d <- res[res$method == m, ]
  d <- d[order(d$r), ]
  lines(d$r, d$mse, type = "b", pch = 19, col = cols[[m]])
}
legend("topright", legend = c("full data", "uniform", "L-optimal"),
       col = cols, pch = 19, bty = "n")
invisible(dev.off())
cat("Wrote results/mse.pdf\n")
