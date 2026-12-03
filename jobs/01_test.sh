#!/bin/bash
#SBATCH --job-name=test
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general (preemptable nodes)
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=logs/%x_%j.out

# A small test: scenario 1 with only 50 replications.
# Submit from the repo folder:  sbatch jobs/01_test.sh

module purge
module load r/4.6.1
export R_LIBS_USER="$HOME/rlibs"

hostname
Rscript R/sim_one.R 1 50
