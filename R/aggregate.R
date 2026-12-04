# Combine the per-setting files from R/sim_one.R into results/summary.csv.
# Usage: Rscript R/aggregate.R   (needs data.table: see setup/)

library(data.table)

files <- list.files("results", pattern = "^setting_\\d+\\.csv$",
                    full.names = TRUE)
res <- rbindlist(lapply(files, fread))
fwrite(res, "results/summary.csv")
print(res)
