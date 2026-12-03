#!/bin/bash
#SBATCH --job-name=sim
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general (preemptable nodes)
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=2G
#SBATCH --time=00:20:00
#SBATCH --array=1-9%3              # 9 tasks, at most 3 running at once
#SBATCH --output=logs/%x_%A_%a.out # %A = array job id, %a = task id

# The full study: one array task per scenario.
# Submit from the repo folder:  sbatch jobs/02_array.sh

module purge
module load r/4.6.1
export R_LIBS_USER="$HOME/rlibs"

Rscript R/sim_one.R "$SLURM_ARRAY_TASK_ID"
