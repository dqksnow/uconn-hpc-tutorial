# Learn more

Topics left out of the 45-minute session. Links go to the UConn HPC
Knowledge Base (KB) unless noted.

**Connecting and editing**

- SSH keys: log in without password and Duo prompts.
  [KB: SSH Keys](https://kb.uconn.edu/space/SH/27104772140)
- Jupyter in the browser: <https://jupyter.storrs.hpc.uconn.edu>
  (choose partition, cores, time).
  [KB: Jupyter](https://kb.uconn.edu/space/SH/27304067102)
- VS Code: run it on a compute node through a tunnel; direct Remote-SSH
  to the login node is not supported.
  [KB: VS Code](https://kb.uconn.edu/space/SH/26626326576)
- RStudio is not available on the cluster: develop locally, run with
  `Rscript`. [KB: R Guide](https://kb.uconn.edu/space/SH/26033587623)
- Large transfers: Globus; drag and drop: FileZilla.
  [KB: File Transfer](https://kb.uconn.edu/space/SH/26033783688)

**Slurm**

- Partitions: `debug` (30 min, quick tests), `lo-core` (up to 7 days),
  `general-gpu` (`--gres=gpu:1`), check nodes with `nodeinfo`.
  [KB: Partitions](https://kb.uconn.edu/space/SH/28752281629)
- Job history (`shist`), e-mail when a job ends (`--mail-type=END`),
  reconnecting to an interactive job (`sattach`).
  [KB: SLURM Guide](https://kb.uconn.edu/space/SH/26032963685)
- Array limits (max 10,000 tasks) and etiquette.
  [KB: Job Arrays](https://kb.uconn.edu/space/SH/26275774465)
- GNU Parallel for many short serial runs.
  [KB: Parallel Guide](https://kb.uconn.edu/space/SH/26033587616)
- Priority (condo) access for groups that buy nodes.
  [KB: Priority Access](https://kb.uconn.edu/space/SH/26698678562)

**Parallel and reproducible R**

- Parallel inside one job: request `--cpus-per-task=k`, then use
  `parallel::mclapply(..., mc.cores = k)`, with
  `k <- as.integer(Sys.getenv("SLURM_CPUS_PER_TASK"))`.
- Independent random streams for parallel workers:
  `RNGkind("L'Ecuyer-CMRG")`; see `?parallel::mclapply`.
- Numerical libraries may start extra threads: set
  `export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK` in the job script.
- Pin package versions per project: [`renv`](https://rstudio.github.io/renv/)
  (R), `conda env export` (Python).

**Rules and help**

- No sensitive university data or export-controlled data on the cluster.
  [KB: Usage Policy](https://kb.uconn.edu/space/SH/26032800737)
- [KB: Troubleshooting steps](https://kb.uconn.edu/space/SH/26474020886);
  help: <hpc@uconn.edu> (include job id, script, error, node).
