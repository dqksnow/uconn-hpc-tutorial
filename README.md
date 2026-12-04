# Statistical Computing on UConn HPC

Slides and code for the Statistics PhD tutorial on the UConn Storrs HPC
cluster. The code is a small simulation study (subsampling for logistic
regression: uniform vs L-optimal sampling) that you can run end to end
on the cluster.

**Slides:** download [`slides/uconn_hpc.html`](slides/uconn_hpc.html)
and open it in a browser.

## Before the session

1. Request an HPC account (your advisor must sponsor it):
   <https://hpc.uconn.edu/storrs/account-application/>
2. Off campus: install the UConn VPN (Cisco AnyConnect).
3. A program to log in to the cluster (an SSH client): Terminal on
   Mac/Linux, PowerShell or MobaXterm on Windows.
4. Try logging in: `ssh NETID@hpc2.storrs.hpc.uconn.edu`

## Run the study yourself

On the cluster, once: get the code, set up your R library and install
the packages (installing needs a compute node):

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

Then, from the login node:

```bash
sbatch jobs/01_test.sh      # small test; read logs/test_<jobid>.out
sbatch jobs/02_array.sh     # the full study: 10 tasks x 32 cores
squeue --me                 # wait until nothing is left
sbatch jobs/03_aggregate.sh # combine into results/summary.csv
cat results/summary.csv
```

On your laptop (inside your own clone of this repo, with R installed):

```bash
scp NETID@hpc2.storrs.hpc.uconn.edu:~/uconn-hpc-tutorial/results/summary.csv \
    results/
Rscript R/plot_results.R    # -> results/mse.pdf
```

## Files

| Path | What it does |
|---|---|
| `R/sim_one.R` | runs one setting (1–10); writes `results/setting_XX.csv` |
| `R/aggregate.R` | combines them into `results/summary.csv` |
| `R/plot_results.R` | plots MSE vs subsample size (run locally) |
| `setup/install_packages.R` | installs R packages into `~/rlibs` |
| `jobs/01_test.sh` … `03_aggregate.sh` | Slurm scripts, in workflow order |
| `python/`, `jobs/py_array.sh` | Python version (see below) |
| `LEARN_MORE.md` | topics to explore after the session |

## Python version

Same study with numpy, pandas and statsmodels. On the cluster, start an
interactive session first (programs can't run on the login node):

```bash
srun --partition=general --exclude=cn[473-479] --mem=8G \
     --time=01:00:00 --pty bash
curl -L -O https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
bash Miniconda3-latest-Linux-x86_64.sh -b -p ~/miniconda3
source ~/miniconda3/etc/profile.d/conda.sh
conda env create -f python/environment.yml
exit
```

Then, back on the login node: `sbatch jobs/py_array.sh`. When all tasks
are done, combine the results inside `srun`:

```bash
source ~/miniconda3/etc/profile.d/conda.sh
conda activate stat-hpc
python python/aggregate.py
```
