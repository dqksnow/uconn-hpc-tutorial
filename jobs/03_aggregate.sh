#!/bin/bash
#SBATCH --job-name=aggregate
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=logs/%x_%j.out

# Combine results/setting_*.csv into results/summary.csv.

module purge
module load r/4.6.1
Rscript R/aggregate.R
