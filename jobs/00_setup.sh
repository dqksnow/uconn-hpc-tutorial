#!/bin/bash
#SBATCH --job-name=setup
#SBATCH --partition=general
#SBATCH --exclude=cn[473-479]      # required on general (preemptable nodes)
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=4G
#SBATCH --time=00:30:00
#SBATCH --output=logs/%x_%j.out    # logs/ must exist before you submit

# Install R packages once, into ~/rlibs.
# Submit from the repo folder:  sbatch jobs/00_setup.sh

module purge
module load r/4.6.1
export R_LIBS_USER="$HOME/rlibs"

Rscript setup/install_packages.R
