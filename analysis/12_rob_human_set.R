# 12_rob_human_set.R — the cohorts whose risk of bias needs two independent human assessors (protocol §6, v1.4: every study that enters a
# quantitative synthesis). CF 26 Nov 2026, 08:54: "按您的建议给 GD、NL 各做一份这 134 项研究的独立评估表".
# A cohort is in the set when it contributes to at least one pooled estimate of the main analyses:
#   incidence cells with >= 3 cohorts (Bayesian model); recovery: Royston-Parmar cohorts (MACS, CS), pooled published medians (strata with
#   >= 3 cohorts), pooled reported percentages (cells with >= 3 cohorts); predictor groups with >= 2 cohorts and the DST dose-response
#   model; harms cells with >= 3 cohorts. Cohorts that are only tabulated are not in the set.
# Output: ../extraction/rob_human_2026-11-26/RoB_set_cohorts_2026-11-26.csv (one row per cohort, with what it contributes and Claude's
# suggestions from the lock RoB sheet). Run from analysis/ after run_all.R.
# Since the evening of 26 Nov 2026, 01 writes the ratings of GD and NL into output/data.RData; to rerun this script, run 01 first with
# POSTOP_ROB_HUMAN=none (the lock's ratings), then 01 again without it.
suppressPackageStartupMessages({library(dplyr); library(tidyr); library(stringr); library(readr)})
load("output/data.RData")
if (any(grepl("GD and NL", rob$assessor))) stop("output/data.RData carries the ratings of GD and NL; this script lists Claude's suggestions: ",
                                                "run 01_load_and_check.R with POSTOP_ROB_HUMAN=none first")
OUT <- "../extraction/rob_human_2026-11-26"; dir.create(OUT, recursive = TRUE, showWarnings = FALSE)
rd <- function(f) read.csv(f, check.names = FALSE, stringsAsFactors = FALSE)
isT <- function(x) x %in% c(TRUE, "TRUE")

ba <- rd("output/incidence/table2_incidence_bayes_all_analyses.csv") %>% filter(analysis == "main", isT(pooled)) %>% mutate(lv = str_extract(level, "\\d"))
inc <- inc_main %>% mutate(lv = as.character(definition_level)) %>% semi_join(ba, by = c("stratum", "lv")) %>%
  transmute(cohort_id, what = paste0("incidence, level ", lv))
rec <- new.env(); load("output/recovery/recovery.RData", envir = rec)
Bk <- rec$B %>% filter(k >= 3)
pct <- rec$long %>% semi_join(Bk, by = c("stratum", "month")) %>% transmute(cohort_id, what = paste0("recovery, % recovered at ", month, " months"))
med <- rec$med_sets[["main: published medians with IQR"]] %>% group_by(stratum) %>% filter(n() >= 3) %>% ungroup() %>%
  transmute(cohort_id, what = "recovery, published median")
km <- new.env(); load("output/recovery_km/recovery_km_rp.RData", envir = km)
rp <- km$IPD %>% filter(stratum %in% c("MACS", "CS")) %>% distinct(cohort_id) %>% transmute(cohort_id, what = "recovery, Kaplan-Meier curve (Royston-Parmar model)")
pr <- new.env(); load("output/predictors/predictors.RData", envir = pr)
pp <- rd("output/predictors/table_predictors_pooled.csv") %>% filter(analysis == "main", k_cohorts >= 2)
prd <- pr$H %>% filter(selected, poolable) %>% semi_join(pp, by = c("exposure", "family", "effect_type", "std_scale", "adjusted")) %>%
  transmute(cohort_id, what = paste0("predictor: ", exposure, " (", ifelse(family == "AI", "postoperative AI", "recovery"), ")"))
dr <- new.env(); load("output/dose_response/dose_response.RData", envir = dr)
dst <- dr$d %>% distinct(cohort_id) %>% transmute(cohort_id, what = "predictor: DST dose-response (category counts)")
hz <- rd("output/harms/harms_by_stratum_all_analyses.csv") %>% filter(analysis == "main", isT(pooled)) %>% mutate(outcome = str_replace_all(outcome, " ", "_"))
hm <- harm_main %>% semi_join(hz, by = c("stratum", "outcome")) %>% transmute(cohort_id, what = paste0("harms: ", str_replace_all(outcome, "_", " ")))
W <- bind_rows(inc, pct, med, rp, prd, dst, hm) %>% distinct()
stopifnot(all(W$cohort_id %in% cohort$cohort_id))
contrib <- W %>% group_by(cohort_id) %>% summarise(contributes_to = paste(sort(unique(what)), collapse = "; "),
                                                   needs_quips = any(str_starts(what, "predictor")), .groups = "drop")
S <- contrib %>% left_join(cohort %>% select(cohort_id, study_id, stratum, n_cohort, policy, definition_level, design, surgery_type, parent_cohort_id, subgroup), by = "cohort_id") %>%
  left_join(study %>% select(study_id, first_author, year, journal, language, lock_tier), by = "study_id") %>%
  left_join(study_index %>% select(study_id, rayyan_id), by = "study_id") %>%
  left_join(rob %>% select(cohort_id, tool, starts_with("hoy_"), starts_with("rev_"), starts_with("quips_"), starts_with("rob2_"), assessor, notes), by = "cohort_id") %>%
  mutate(needs_rob2 = design %in% "RCT") %>%
  arrange(study_id, cohort_id)
stopifnot(!any(is.na(S$rayyan_id)), !any(is.na(S$assessor)))
message(sprintf("RoB set: %d studies, %d cohorts (%d need QUIPS, %d RoB 2); light-pass studies %d", n_distinct(S$study_id), nrow(S), sum(S$needs_quips),
                sum(S$needs_rob2), n_distinct(S$study_id[S$lock_tier != "full"])))
write_excel_csv(S, file.path(OUT, "RoB_set_cohorts_2026-11-26.csv"), na = "")
