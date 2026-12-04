# Install the R packages this project needs. Run once, on a compute node.
# R installs them into ~/rlibs, set up once in ~/.Renviron (see README).
install.packages("data.table", repos = "https://cloud.r-project.org")
