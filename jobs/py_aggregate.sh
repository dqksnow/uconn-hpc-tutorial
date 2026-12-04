#!/bin/bash
#SBATCH --job-name=aggregate-py
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:10:00
#SBATCH --output=logs/%x_%j.out

# Python version of 03_aggregate.sh: results/py_summary.csv.

source ~/miniforge3/etc/profile.d/conda.sh
conda activate stat-hpc
python python/aggregate.py
