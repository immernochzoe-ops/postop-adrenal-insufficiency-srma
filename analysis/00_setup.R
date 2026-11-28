# 00_setup.R — Postop AI MA. Install/check packages (R >= 4.3; the analysis of 25 Nov 2026 ran on R 4.3.3 in Claude's workspace,
# the plan's own environment is R 4.5.2 on the Mac). brms needs rstan (or cmdstanr) and a C++ toolchain (Xcode command-line tools on the Mac).
options(repos = c(CRAN = "https://cloud.r-project.org"))
core <- c("readxl", "dplyr", "tidyr", "stringr", "ggplot2", "scales", "metafor", "lme4", "meta", "mixmeta", "dosresmeta", "diagmeta",
          "mada", "IPDfromKM", "survival", "rstpm2", "jsonlite", "rstan", "brms", "posterior")
optional <- c("cmdstanr", "gt")
inst <- rownames(installed.packages())
need <- setdiff(core, inst)
if (length(need)) install.packages(need)
for (p in optional) if (!p %in% inst) {
  if (p == "cmdstanr") try(install.packages("cmdstanr", repos = c("https://stan-dev.r-universe.dev", getOption("repos"))))
  else try(install.packages(p))
}
# meta4diag needs INLA: try(install.packages("INLA", repos = c(getOption("repos"), INLA = "https://inla.r-inla-download.org/R/stable")))
cat("Packages present:\n"); print(intersect(c(core, optional), rownames(installed.packages())))
cat("Missing:\n"); print(setdiff(c(core, optional), rownames(installed.packages())))
