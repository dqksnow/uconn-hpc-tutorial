#!/bin/bash
#SBATCH --job-name=test-py
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general
#SBATCH --cpus-per-task=4
#SBATCH --mem=4G
#SBATCH --time=00:10:00
#SBATCH --output=logs/%x_%j.out

# Python version of 01_test.sh: setting 1 only.

source ~/miniforge3/etc/profile.d/conda.sh
conda activate stat-hpc
export OMP_NUM_THREADS=1           # one thread per Python process
python python/sim_one.py 1
