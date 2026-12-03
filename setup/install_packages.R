# Install the R packages this project needs into your personal library.
# Run ONCE on a compute node (sbatch jobs/00_setup.sh, or inside srun),
# never inside every simulation job.

lib <- Sys.getenv("R_LIBS_USER", "~/rlibs")
dir.create(lib, recursive = TRUE, showWarnings = FALSE)

pkgs <- c("data.table")
install.packages(pkgs, lib = lib, repos = "https://cloud.r-project.org")

for (p in pkgs) {
  library(p, lib.loc = lib, character.only = TRUE)
  cat(p, as.character(packageVersion(p, lib.loc = lib)), "installed in",
      lib, "\n")
}
