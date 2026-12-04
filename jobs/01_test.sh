#!/bin/bash
#SBATCH --job-name=test
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:10:00
#SBATCH --output=logs/%x_%j.out

# A small test: setting 1 only.

module purge
module load r/4.6.1
Rscript R/sim_one.R 1
