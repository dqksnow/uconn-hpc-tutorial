#!/bin/bash
#SBATCH --job-name=sim-py
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general
#SBATCH --array=1-10
#SBATCH --cpus-per-task=32
#SBATCH --mem=16G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%A_%a.out

# Python version of 02_array.sh (setup: see README, "Python version").

source ~/miniconda3/etc/profile.d/conda.sh
conda activate stat-hpc
export OMP_NUM_THREADS=1           # one thread per Python process
python python/sim_one.py "$SLURM_ARRAY_TASK_ID"
