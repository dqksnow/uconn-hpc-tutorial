# Statistical Computing on UConn HPC

Slides and code for the Statistics PhD tutorial on the UConn Storrs HPC
cluster. The example is a simulation study, subsampling for logistic
regression (uniform vs L-optimal), run as a Slurm job array.

**Slides:** <https://dqksnow.github.io/uconn-hpc-tutorial/slides/uconn_hpc.html>

## Before the session

1. Request an HPC account (your advisor must sponsor it):
   <https://hpc.uconn.edu/storrs/account-application/>
2. Off campus: install the UConn VPN (Cisco AnyConnect).
3. SSH client: Terminal on Mac/Linux, PowerShell or MobaXterm on
   Windows.

## Run the study in R

On the cluster, once: get the code and install the R packages.

```bash
git clone https://github.com/dqksnow/uconn-hpc-tutorial.git
cd uconn-hpc-tutorial
mkdir ~/rlibs
echo 'R_LIBS_USER=~/rlibs' >> ~/.Renviron
srun --partition=general --exclude=cn[473-479] --mem=4G \
     --time=01:00:00 --pty bash
module load r/4.6.1
Rscript setup/install_packages.R
exit
```

Then submit the jobs:

```bash
sbatch jobs/01_test.sh       # test: setting 1 on 4 cores
sbatch jobs/02_array.sh      # the study: 10 tasks x 32 cores
squeue --me                  # wait until nothing is left
sbatch jobs/03_aggregate.sh  # -> results/summary.csv
```

On your laptop, in your own clone of the repo:

```bash
scp NETID@hpc2.storrs.hpc.uconn.edu:~/uconn-hpc-tutorial/results/summary.csv \
    results/
Rscript R/plot_results.R     # -> results/mse.pdf
```

## Run the study in Python

The same steps, with `python/` and `jobs/py_*.sh`. On the cluster,
once: install Miniforge (conda) and the environment, inside `srun`.

```bash
srun --partition=general --exclude=cn[473-479] --mem=8G \
     --time=01:00:00 --pty bash
curl -L -O https://github.com/conda-forge/miniforge/releases/latest/download/Miniforge3-Linux-x86_64.sh
bash Miniforge3-Linux-x86_64.sh -b -p ~/miniforge3
source ~/miniforge3/etc/profile.d/conda.sh
conda env create -f python/environment.yml
exit
```

Then submit the jobs:

```bash
sbatch jobs/py_test.sh       # test: setting 1 on 4 cores
sbatch jobs/py_array.sh      # the study: 10 tasks x 32 cores
squeue --me                  # wait until nothing is left
sbatch jobs/py_aggregate.sh  # -> results/py_summary.csv
```

On your laptop (with the same conda environment):

```bash
scp NETID@hpc2.storrs.hpc.uconn.edu:~/uconn-hpc-tutorial/results/py_summary.csv \
    results/
python python/plot_results.py  # -> results/py_mse.pdf
```

## Files

| Path | What it does |
|---|---|
| `R/sim_one.R`, `python/sim_one.py` | run one setting (1–10) |
| `R/aggregate.R`, `python/aggregate.py` | combine the 10 result files |
| `R/plot_results.R`, `python/plot_results.py` | plot MSE vs subsample size |
| `setup/install_packages.R` | install R packages into `~/rlibs` |
| `python/environment.yml` | Python packages (conda) |
| `jobs/` | Slurm scripts: test, array, aggregate (R and Python) |
| `slides/` | the slides (`uconn_hpc.qmd` is the source) |
| `LEARN_MORE.md` | topics to explore after the session |
