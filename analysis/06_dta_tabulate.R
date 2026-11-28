# 06_dta_tabulate.R — protocol §7.6–7.7 (v1.4): a study contributes to diagnostic accuracy only if an early index test (POD1–3
# cortisol or an early cosyntropin test) is compared with a later, independent reference (stimulation from POD8, or replacement
# beyond POD7). Fewer than four such studies were found, so under §7.1 the objective is tabulated and described; 07_dta_multiple_thresholds.R
# (diagmeta) runs only if four studies become available. This script writes the table of every 6_DTA row, with its pool status.
suppressPackageStartupMessages({library(dplyr)})
load("output/data.RData")
od <- "output/dta"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
d <- dta %>% mutate(sens_calc = ifelse(!is.na(TP) & TP + FN > 0, TP / (TP + FN), NA), spec_calc = ifelse(!is.na(TN) & TN + FP > 0, TN / (TN + FP), NA)) %>%
  select(study_id, cohort_id, stratum, index_test, index_timing_days, threshold_value, threshold_unit, threshold_nmol, direction, reference_standard,
         ref_timing_days, incorporation, n_tested, TP, FP, FN, TN, sens = sens_calc, spec = spec_calc, pool, pool_reason, lock_overlap) %>%
  arrange(desc(pool == "yes"), study_id, threshold_nmol)
write.csv(d, file.path(od, "table3_dta_rows_tabulated.csv"), row.names = FALSE)
n_eligible <- n_distinct(d$study_id[d$pool %in% "yes"])
message(sprintf("DTA: %d rows from %d studies; %d row(s) from %d study(ies) meet the §7.6 criteria (pool = yes); models need 4 studies (§7.1) — tabulated.",
                nrow(d), n_distinct(d$study_id), sum(d$pool %in% "yes"), n_eligible))
print(as.data.frame(d %>% filter(pool == "yes") %>% select(study_id, index_test, threshold_nmol, reference_standard, TP, FP, FN, TN, sens, spec)))
