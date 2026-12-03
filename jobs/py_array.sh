#!/bin/bash
#SBATCH --job-name=sim-py
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general (preemptable nodes)
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:20:00
#SBATCH --array=1-9%3
#SBATCH --output=logs/%x_%A_%a.out

# Python version of 02_array.sh. Needs Miniconda in ~/miniconda3 and the
# stat-hpc environment (see README, "Python").

source ~/miniconda3/etc/profile.d/conda.sh
conda activate stat-hpc
export OMP_NUM_THREADS=1   # numpy: match the 1 CPU requested

python python/sim_one.py "$SLURM_ARRAY_TASK_ID"
