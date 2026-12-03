# Combine the per-scenario files from R/sim_one.R into one table.
# Usage: Rscript R/aggregate.R   (needs data.table: see setup/)

library(data.table)

files <- list.files("results", pattern = "^scenario_\\d+\\.csv$",
                    full.names = TRUE)
cat("Found", length(files), "result files\n")

res <- rbindlist(lapply(files, fread))
setorder(res, error, n, method)
fwrite(res, "results/summary.csv")
print(res)
