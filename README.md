# Statistical Computing on UConn HPC

Slides and code for the Statistics PhD tutorial on the UConn Storrs HPC
cluster. The code is a small simulation study (OLS vs Huber regression
under heavy-tailed errors) that you can run end to end on the cluster.

**Slides:** download [`slides/uconn_hpc.html`](slides/uconn_hpc.html)
and open it in a browser.

## Before the session

1. Request an HPC account (your advisor must sponsor it):
   <https://hpc.uconn.edu/storrs/account-application/>
2. Off campus: install the UConn VPN (Cisco AnyConnect).
3. SSH client: Terminal (Mac/Linux) or MobaXterm (Windows).
4. Try logging in: `ssh NETID@hpc2.storrs.hpc.uconn.edu`

## Run the study yourself

On the cluster (from the login node):

```bash
git clone https://github.com/dqksnow/uconn-hpc-tutorial.git
cd uconn-hpc-tutorial
sbatch jobs/00_setup.sh     # once: installs data.table into ~/rlibs
sbatch jobs/01_test.sh      # small test; read logs/test_<jobid>.out
bash jobs/submit_all.sh     # 9-task array, then aggregation
squeue --me                 # watch until nothing is left
cat results/summary.csv
```

On your laptop (inside your own clone of this repo, with R installed):

```bash
scp NETID@hpc2.storrs.hpc.uconn.edu:~/uconn-hpc-tutorial/results/summary.csv results/
Rscript R/plot_results.R    # -> results/rmse.pdf
```

## Files

| Path | What it does |
|---|---|
| `R/sim_one.R` | runs one scenario (1–9); writes `results/scenario_XX.csv` |
| `R/aggregate.R` | combines them into `results/summary.csv` |
| `R/plot_results.R` | plots RMSE vs n (run locally) |
| `setup/install_packages.R` | installs R packages into `~/rlibs` |
| `jobs/00_setup.sh` … `03_aggregate.sh` | Slurm scripts, in workflow order |
| `jobs/submit_all.sh` | array + aggregation with a dependency |
| `python/`, `jobs/py_array.sh` | Python version (see below) |
| `LEARN_MORE.md` | topics to explore after the session |

## Python version

Same study with numpy and statsmodels. On the cluster, start an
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
are done, combine the results inside `srun` with
`python python/aggregate.py`.
