# Learn more

Topics left out of the session. Links go to the UConn HPC Knowledge Base
(KB).

**Connecting and editing**

- SSH keys (log in without password and Duo):
  [KB: SSH Keys](https://kb.uconn.edu/space/SH/27104772140)
- Jupyter in the browser:
  [KB: Jupyter](https://kb.uconn.edu/space/SH/27304067102)
- VS Code on a compute node:
  [KB: VS Code](https://kb.uconn.edu/space/SH/26626326576)
- R on the cluster:
  [KB: R Guide](https://kb.uconn.edu/space/SH/26033587623)
- Large file transfers (Globus, FileZilla):
  [KB: File Transfer](https://kb.uconn.edu/space/SH/26033783688)

**Slurm**

- Partitions other than `general` (quick tests, long jobs, GPUs):
  [KB: Partitions](https://kb.uconn.edu/space/SH/28752281629)
- Job history, e-mail when a job ends, job dependencies:
  [KB: SLURM Guide](https://kb.uconn.edu/space/SH/26032963685)
- Job array limits:
  [KB: Job Arrays](https://kb.uconn.edu/space/SH/26275774465)
- GNU Parallel:
  [KB: Parallel Guide](https://kb.uconn.edu/space/SH/26033587616)
- Priority access for groups that buy nodes:
  [KB: Priority Access](https://kb.uconn.edu/space/SH/26698678562)

**Reproducible R**

- Parallel random number streams, the recommended way to seed parallel
  simulations: `RNGkind("L'Ecuyer-CMRG")` with `parallel::nextRNGStream`
  (one stream per setting) and `nextRNGSubStream` (one substream per
  replication); results do not depend on the number of cores.
  [R: vignette("parallel"), section "Random-number
  generation"](https://stat.ethz.ch/R-manual/R-devel/library/parallel/doc/parallel.pdf).
  Python: `np.random.default_rng([setting, b])`
  ([NumPy: SeedSequence](https://numpy.org/doc/stable/reference/random/parallel.html)).
- Pinning package versions per project (`renv`)

**Rules and help**

- Usage policy (no sensitive or export-controlled data):
  [KB: Usage Policy](https://kb.uconn.edu/space/SH/26032800737)
- [KB: Troubleshooting](https://kb.uconn.edu/space/SH/26474020886);
  help: <hpc@uconn.edu>
