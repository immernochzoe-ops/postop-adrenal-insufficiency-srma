# run_all.R — reproduce every table and figure. Working directory: analysis/. The lock workbook is read from
# ../extraction/datalock_2026-11-25/Extraction_datalock_2026-11-25.xlsx (or the file named in the environment variable POSTOP_LOCK).
# Set POSTOP_SENS=0 to skip the Bayesian sensitivity data sets of 02b (faster), POSTOP_ITER to change the MCMC iterations (default 4000).
# Run in a UTF-8 locale (e.g. LANG=C.UTF-8); the whole run takes about 20 minutes (brms compiles each model once per script).
scripts <- c("01_load_and_check.R",                 # analysis data, overlap rules (main / S-OV1 / S-OV2), stop rule, checks
             "02_incidence_glmm.R",                 # §7.2 frequentist GLMM, exact counts, forest plots, meta-regression, sensitivity sets
             "02b_incidence_bayes.R",               # §7.2 primary Bayesian hierarchical model, non-cortisol estimate, sensitivity sets
             "02c_incidence_bayes_strata_separate.R", # sensitivity: strata estimated separately (A4)
             "02d_incidence_sens_composite.R",      # §7.8 (v1.3) sensitivity: adding composite / non-morning basal rows ("any definition")
             "03_recovery.R",                       # §7.3 proportions recovered (Bayesian, GLMM, exact), log-median pooling, ecological moderators, KM list
             "03b_recovery_km_rp.R",                # §7.3 IPD reconstructed from the digitised KM curves (km/), one-stage Royston–Parmar model by stratum
             "04_predictors_pairwise.R",            # §7.4 within-study predictor estimates: harmonised scales and directions, pooled (A6–A9)
             "05_dose_response_dst.R",              # §7.5 DST cortisol dose-response (dosresmeta spline and linear; binomial GLMM for P(AI)) (A8, A10)
             "06_dta_tabulate.R",                   # §7.6 (v1.4) DTA tabulated (fewer than 4 studies)
             "09_predictor_domain_map.R",           # §7.4 Figure S1
             "10_harms.R",                          # §3.3 harms by stratum
             "08_bias_grade.R")                     # §7.8 RoB summary, funnel plots and small-study tests, sensitivity table, draft GRADE (A11)
# not run: 07_dta_multiple_thresholds.R (§7.6 models need >= 4 studies; one qualifies).
# The KM curves are digitised by km/digitise_km_1125.py (Python 3 with PyMuPDF, numpy, Pillow, scikit-image, scipy), run separately on
# the full texts: python3 -I km/digitise_km_1125.py ../fulltext km  (its outputs, km/digitised/*.csv, are what 03b reads).
# Each script runs in its own R session (Rscript; 26 Nov 2026), so that every saved output reproduces exactly: run in one session, the
# prediction-interval draws of 02c and 03 come out slightly different, because they depend on what ran before in that session although
# each script sets its seed. The environment variables above are passed on to each session.
run1 <- function(f) { message("== ", f); st <- system2(file.path(R.home("bin"), "Rscript"), f); if (st != 0) stop(f, " stopped with exit status ", st) }
for (f in scripts) run1(f)
# Results tables and figures (25 Nov 2026): 11a_prisma_counts.py (Python 3, standard library) computes the PRISMA counts from the screening
# decision files; 11_results_tables_figures.R builds ../results/ (tables, workbook, figures, manifest); 11b_results_docx.js (Node.js with the npm
# package docx 9.x) builds the two Word drafts from the manifest. By hand: python3 -I 11a_prisma_counts.py .. ../results/prisma ;
# Rscript 11_results_tables_figures.R ; node 11b_results_docx.js ../results
if (nzchar(Sys.which("python3"))) system2("python3", c("-I", "11a_prisma_counts.py", "..", "../results/prisma")) else message("python3 not found: 11a skipped")
run1("11_results_tables_figures.R")
if (nzchar(Sys.which("node"))) system2("node", c("11b_results_docx.js", "../results")) else message("node not found: 11b skipped")
