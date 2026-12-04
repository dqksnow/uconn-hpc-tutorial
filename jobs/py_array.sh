#!/bin/bash
#SBATCH --job-name=sim-py
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general
#SBATCH --array=1-10               # tasks 1, 2, ..., 10
#SBATCH --cpus-per-task=32         # cores for each task
#SBATCH --mem=16G                  # memory for each task
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%A_%a.out # %A = array job id, %a = task id

# Python version of 02_array.sh: task k runs setting k on 32 cores.

source ~/miniforge3/etc/profile.d/conda.sh
conda activate stat-hpc
export OMP_NUM_THREADS=1           # one thread per Python process
python python/sim_one.py "$SLURM_ARRAY_TASK_ID"
