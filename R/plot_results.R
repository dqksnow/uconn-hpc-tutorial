# Plot RMSE of the slope vs n, one panel per error type.
# Run on your laptop after downloading results/summary.csv.
# Usage: Rscript R/plot_results.R   ->  results/rmse.pdf

res <- read.csv("results/summary.csv")
errors <- c("normal", "t3", "contaminated")
cols <- c(ols = "black", huber = "firebrick")

pdf("results/rmse.pdf", width = 9, height = 3.5)
par(mfrow = c(1, 3), mar = c(4, 4, 2, 1))
for (e in errors) {
  d <- res[res$error == e, ]
  plot(d$n, d$rmse, type = "n", log = "xy", main = e,
       xlab = "n", ylab = "RMSE of slope")
  for (m in names(cols)) {
    dm <- d[d$method == m, ]
    dm <- dm[order(dm$n), ]
    lines(dm$n, dm$rmse, type = "b", pch = 19, col = cols[[m]])
  }
  legend("topright", legend = names(cols), col = cols, pch = 19, bty = "n")
}
invisible(dev.off())
cat("Wrote results/rmse.pdf\n")
