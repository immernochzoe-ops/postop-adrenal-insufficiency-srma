# 01_load_and_check.R — Postop AI MA, protocol §6–7 and the data-lock addendum of 06_Analysis_plan_R.md.
# Reads the lock workbook (rebuilt 25 Nov 2026), applies the overlap rules (R69: main / S-OV1 / S-OV2), runs the stop rule
# for pairs coded "UNK — nothing counted twice", checks the data and writes output/data.RData.
# Working directory: analysis/. The lock can be pointed to with the environment variable POSTOP_LOCK.
# 26 Nov 2026: the risk-of-bias ratings of the 183 cohorts in pooled analyses are replaced by the ratings of GD and NL (independent,
# AI-assisted with human review), disagreements resolved as CF decided (overall ratings: his arbitration; item level: the more severe
# rating), from ../extraction/rob_human_2026-11-26/final/ (or the file named in POSTOP_ROB_HUMAN; "none" keeps the lock's ratings).
# Only the tools the reviewers rated are replaced (each cohort was rated with the tools its pooled analyses use); where the lock has
# ratings for a tool they did not rate (QUADAS-2 included, 26 Nov 2026 20:09), those stay Claude's suggestions and the assessor field says so
# after " | ".
# The other cohorts keep Claude's suggestions from the lock.
# 28 Nov 2026: GD's one-person check of every rating that was still Claude's suggestion (protocol §6, v1.4: studies that appear only in
# descriptive tables have the LLM's drafts checked by one person), from ../extraction/rob_check_2026-11-26/final/ (or the file named in
# POSTOP_ROB_CHECK; "none" leaves the suggestions unchecked): every cohort in no pooled analysis, and the tools GD and NL did not rate.
# The assessor field of these cohorts ends with "; checked by GD (...)".
suppressPackageStartupMessages({library(readxl); library(dplyr); library(tidyr); library(stringr)})
WB <- Sys.getenv("POSTOP_LOCK", "../extraction/datalock_2026-11-25/Extraction_datalock_2026-11-25.xlsx")
stopifnot(file.exists(WB))
dir.create("output", showWarnings = FALSE)

# every data sheet: row 1 = labels, row 2 = variable names, data from row 3. Read as text, convert explicitly.
rd <- function(sheet) {
  x <- read_excel(WB, sheet = sheet, skip = 1, col_types = "text", .name_repair = "minimal")
  x <- x[rowSums(!is.na(x)) > 0, , drop = FALSE]
  as_tibble(x)
}
num <- function(x) suppressWarnings(as.numeric(x))
study      <- rd("1_Study")
cohort     <- rd("2_Cohort")   %>% mutate(across(c(n_cohort, pct_stratum, followup_months, year, pct_female, age_years), num),
                                          definition_level = num(definition_level))
incidence  <- rd("3_Incidence") %>% mutate(across(c(row_id, definition_level, threshold_value, threshold_nmol, threshold_band,
                                                    timing_days, ai_events, n_ascertainable, proportion), num))
recovery   <- rd("4_Recovery") %>% mutate(across(c(n_ai, median_months, iqr_lo, iqr_hi, mean_months, sd_months, pct_recovered_3m,
                                                   pct_recovered_6m, pct_recovered_12m, pct_recovered_24m, max_followup_months,
                                                   median_months_female, iqr_lo_female, iqr_hi_female, n_female_ai,
                                                   median_months_male, iqr_lo_male, iqr_hi_male, n_male_ai), num)) %>%
  mutate(rec_id = row_number())
predictors <- rd("5_Predictors") %>% mutate(across(c(row_id, estimate, ci_lo, ci_hi, category_lo, category_hi, dose_mid_nmol, cases, n,
                                                     person_time, logrr, se_logrr), num))
dta        <- rd("6_DTA") %>% mutate(across(c(row_id, index_timing_days, threshold_value, threshold_nmol, ref_timing_days, n_tested,
                                              TP, FP, FN, TN, sens, spec), num))
harms      <- rd("7_Harms") %>% mutate(across(c(row_id, events, n, timing_months), num))
rob        <- rd("8_RoB")
RH <- Sys.getenv("POSTOP_ROB_HUMAN", "../extraction/rob_human_2026-11-26/final/RoB_final_more_severe_2026-11-26.csv")
if (RH != "none") {
  hr <- read.csv(RH, colClasses = "character", check.names = FALSE, na.strings = "", fileEncoding = "UTF-8-BOM")
  rcols <- setdiff(names(hr), c("cohort_id", "study_id", "tools_assessed", "assessor"))
  stopifnot(nrow(hr) == 183, !anyDuplicated(hr$cohort_id), all(hr$cohort_id %in% rob$cohort_id), all(rcols %in% names(rob)))
  ix <- match(hr$cohort_id, rob$cohort_id)
  lcols <- grep("^(hoy|rev|quips|rob2|q2)_", names(rob), value = TRUE)   # every rating column of the lock (QUADAS-2 too, which the forms did not have)
  stopifnot(all(rcols %in% lcols))
  tool_of <- function(cc) ifelse(startsWith(cc, "quips_"), "QUIPS", ifelse(startsWith(cc, "rob2_"), "RoB 2",
                                 ifelse(startsWith(cc, "q2_"), "QUADAS-2", "Hoy and review items")))
  kept <- vapply(seq_along(ix), function(i) {   # tools with ratings in the lock that the reviewers did not rate for this cohort
    hv <- setNames(rep(NA_character_, length(lcols)), lcols); hv[rcols] <- unlist(hr[i, rcols])
    k <- lcols[is.na(hv) & !is.na(unlist(rob[ix[i], lcols]))]
    paste(unique(tool_of(k)), collapse = ", ")
  }, "")
  for (cc in rcols) { has <- !is.na(hr[[cc]]); rob[[cc]][ix[has]] <- hr[[cc]][has] }
  hoy_h <- grepl("Hoy", hr$tools_assessed)      # assessor fields that start with "GD and NL": Hoy ratings by the reviewers
  rob$assessor[ix] <- paste0(ifelse(hoy_h, "", paste0(hr$tools_assessed, ": ")), hr$assessor,
                             ifelse(kept == "", "", paste0(" | ", kept, ": ", rob$assessor[ix])))
  message(sprintf("risk of bias: human ratings for %d cohorts (%s); %d keep Claude's suggestion for a tool the reviewers did not rate",
                  nrow(hr), basename(RH), sum(kept != "")))
}
RC <- Sys.getenv("POSTOP_ROB_CHECK", "../extraction/rob_check_2026-11-26/final/RoB_checked_GD_2026-11-28.csv")
if (RC != "none") {
  stopifnot(RH != "none")
  hc <- read.csv(RC, colClasses = "character", check.names = FALSE, na.strings = "", fileEncoding = "UTF-8-BOM")
  ccols <- setdiff(names(hc), c("cohort_id", "study_id", "tools_checked"))
  stopifnot(nrow(hc) == 614, !anyDuplicated(hc$cohort_id), all(hc$cohort_id %in% rob$cohort_id), all(ccols %in% names(rob)))
  jx <- match(hc$cohort_id, rob$cohort_id)
  inset <- str_detect(coalesce(rob$assessor[jx], ""), "GD and NL")
  # in the cohorts rated by GD and NL, the checked tools are exactly those named after " | "; the other 600 cohorts are all checked
  kept_t <- ifelse(inset, str_extract(rob$assessor[jx], "(?<= \\| )[^:]+"), NA_character_)
  stopifnot(all(!inset | mapply(function(k, t) setequal(strsplit(k, ", ")[[1]], strsplit(t, "; ")[[1]]), kept_t, hc$tools_checked)),
            sum(!inset) == 600, sum(!str_detect(coalesce(rob$assessor, ""), "GD and NL")) == 600)
  for (cc in ccols) { has <- !is.na(hc[[cc]]); rob[[cc]][jx[has]] <- hc[[cc]][has] }
  rob$assessor[jx] <- paste0(rob$assessor[jx], "; checked by GD (one person; returned 28 Nov 2026; AI-assisted with human review)")
  message(sprintf("risk of bias: GD's check of Claude's suggestions for %d cohorts (%s)", nrow(hc), basename(RC)))
}
# the sheets below have their names in row 1
rd1 <- function(sheet) as_tibble(read_excel(WB, sheet = sheet, col_types = "text"))
study_index <- rd1("Study_index")
ov_sets     <- rd1("Overlap_sets")
ov_pairs    <- rd1("Overlap_pair_codes")

# ------------------------------------------------------------------ cohort attributes on every row
coh_keys <- cohort %>% select(cohort_id, study_id, stratum, policy, design, year, region, assay, surgery_type, approach,
                              pct_female, age_years, parent_cohort_id, cohort_subgroup = subgroup, eligibility_pending, n_cohort,
                              definition_level_cohort = definition_level)
add_coh <- function(d) d %>% left_join(coh_keys %>% select(-any_of(setdiff(intersect(names(d), names(coh_keys)), "cohort_id"))), by = "cohort_id")
incidence <- add_coh(incidence)
recovery  <- add_coh(recovery)
harms     <- add_coh(harms)
predictors <- predictors %>% left_join(coh_keys %>% select(cohort_id, stratum, policy, design, year, surgery_type, pct_female), by = "cohort_id")
dta       <- dta %>% left_join(coh_keys %>% select(cohort_id, stratum, policy, design, assay), by = "cohort_id")

# ------------------------------------------------------------------ overlap roles (lock_overlap)
ov_parse <- function(d) {
  x <- coalesce(d$lock_overlap, "")
  d %>% mutate(ov_main = str_detect(x, "\\bOV\\d+ main\\b"),
               ov_alt = str_detect(x, "alt \\(S-OV1\\)"),
               ov_out = str_detect(x, "\\bOV\\d+ out\\b"),
               ov_left_s2 = str_detect(x, "left out in S-OV2"),
               ov_alt_sets = str_extract_all(x, "OV\\d+(?= alt \\(S-OV1\\))"),
               ov_main_sets = str_extract_all(x, "OV\\d+(?= main)"))
}
is_pooled <- function(d) if ("pool" %in% names(d)) coalesce(d$pool == "yes", FALSE) else rep(TRUE, nrow(d))
legacy_alt <- function(d) if ("pool_reason" %in% names(d)) coalesce(str_detect(d$pool_reason, "duplicate or overlapping row"), FALSE) else rep(FALSE, nrow(d))
# main analysis: pooled rows (every recovery row) that are neither alt nor out
sel_main <- function(d) { d <- ov_parse(d); d[is_pooled(d) & !d$ov_alt & !d$ov_out, ] }
# S-OV1: in every set with alt rows in this sheet, the alt rows replace the main rows of the set
sel_sov1 <- function(d) {
  d <- ov_parse(d)
  alt_sets <- unique(unlist(d$ov_alt_sets))
  drop_main <- vapply(d$ov_main_sets, function(s) any(s %in% alt_sets), logical(1))
  keep <- (is_pooled(d) & !d$ov_alt & !d$ov_out & !drop_main) | (d$ov_alt & (is_pooled(d) | legacy_alt(d)))
  d[keep, ]
}
# S-OV2: the main analysis without the rows left out for possible partial overlap (R67)
sel_sov2 <- function(d) { m <- sel_main(d); m[!m$ov_left_s2, ] }

# ------------------------------------------------------------------ stop rule (UNK — nothing counted twice)
unk_nothing <- ov_pairs %>% filter(code == "UNK", str_detect(coalesce(`decision (as in the overlap matrix)`, ""), "nothing counted twice"))
# outcome types and compatibility as in the lock build (extraction/scripts/overlap_plan_1125.py): incidence (same stratum, not
# UNASSIGNABLE); recovery, each harms outcome and DTA (same stratum, or either row UNASSIGNABLE); predictors by family
# (recovery-type vs AI-type outcome) and the same exposure, whatever the stratum
pred_family <- function(o) ifelse(str_detect(tolower(coalesce(o, "")), "recover|hpa|persistent|time to|delayed"), "recovery", "AI")
okeys <- bind_rows(
  sel_main(incidence)  %>% transmute(study_id, key = "incidence", stratum, exposure = NA_character_),
  sel_main(recovery)   %>% transmute(study_id, key = "recovery", stratum, exposure = NA_character_),
  sel_main(harms)      %>% transmute(study_id, key = paste0("harms:", outcome), stratum, exposure = NA_character_),
  sel_main(predictors) %>% transmute(study_id, key = paste0("predictors:", pred_family(outcome)), stratum, exposure),
  sel_main(dta)        %>% transmute(study_id, key = "DTA", stratum, exposure = NA_character_)) %>% distinct()
stop_hits <- unk_nothing %>% select(study_a, study_b) %>%
  inner_join(okeys, by = c("study_a" = "study_id"), relationship = "many-to-many") %>%
  inner_join(okeys, by = c("study_b" = "study_id", "key"), suffix = c("_a", "_b"), relationship = "many-to-many") %>%
  filter(case_when(key == "incidence" ~ stratum_a == stratum_b & stratum_a != "UNASSIGNABLE",
                   str_starts(key, "predictors") ~ coalesce(exposure_a == exposure_b, FALSE),
                   TRUE ~ stratum_a == stratum_b | stratum_a == "UNASSIGNABLE" | stratum_b == "UNASSIGNABLE"))
if (nrow(stop_hits)) { print(distinct(stop_hits, study_a, study_b, key)); stop("STOP RULE: a pair coded 'UNK — nothing counted twice' has an outcome type pooled in both reports") }

# ------------------------------------------------------------------ checks
chk <- function(ok, msg) if (!all(ok, na.rm = TRUE)) stop("CHECK FAILED: ", msg)
chk(incidence$ai_events <= incidence$n_ascertainable, "incidence events > denominator")
chk(with(dta, is.na(n_tested) | is.na(TP) | TP + FP + FN + TN == n_tested), "DTA 2x2 does not add up to n_tested")
chk(cohort$stratum %in% c("PA", "PHEO", "MACS", "CS", "NFA", "METS", "UNASSIGNABLE"), "unknown stratum")
chk(is.na(cohort$surgery_type) | cohort$surgery_type %in% c("total", "cortical_sparing", "mixed", "unclear"), "unknown surgery_type")
chk(is.na(cohort$pct_female) | (cohort$pct_female >= 0 & cohort$pct_female <= 100), "pct_female out of range")
chk(is.na(incidence$pool) | incidence$pool %in% c("yes", "no"), "incidence pool not yes/no")
chk(incidence$cohort_id %in% cohort$cohort_id, "incidence row without cohort")
chk(recovery$cohort_id %in% cohort$cohort_id, "recovery row without cohort")
chk(harms$cohort_id %in% cohort$cohort_id, "harms row without cohort")
chk(with(recovery, is.na(n_ai) | n_ai >= 0), "negative n_ai")
pct_cols <- c("pct_recovered_3m", "pct_recovered_6m", "pct_recovered_12m", "pct_recovered_24m")
chk(as.matrix(recovery[pct_cols]) >= 0 & as.matrix(recovery[pct_cols]) <= 100, "recovery % out of range")
pooled_inc <- incidence %>% filter(pool == "yes")
chk(!is.na(pooled_inc$definition_level), "pooled incidence row without definition level")
chk(pooled_inc$policy %in% c("N", "S", "UW"), "pooled incidence row with a policy that does not allow ascertainment")
chk(is.na(pooled_inc$eligibility_pending) | pooled_inc$eligibility_pending != "yes", "pooled incidence row with eligibility pending")
# study IDs: every study of the data sheets is 'extracted' in Study_index; every extracted study has a 1_Study row
extracted <- study_index %>% filter(str_starts(status, "extracted")) %>% pull(study_id)
chk(study$study_id %in% extracted, "1_Study row not marked extracted in Study_index")
chk(extracted %in% study$study_id, "extracted study without a 1_Study row")
chk(cohort$study_id %in% study$study_id, "cohort of a study not in 1_Study")

# ------------------------------------------------------------------ incidence model rows (protocol §7.2, v1.3–v1.4)
# Each definition level is its own outcome; in a model each cohort contributes one row (the authors' main definition).
# Two cohorts have two pooled level-2 rows in different threshold bands (R21(ii), "not additive"). The main row is the threshold
# the authors used for the treatment decision (A1, proposed 25 Nov 2026 for CF's confirmation); the other row enters the
# sensitivity analysis of thresholds.
A1_main_rows <- tribble(~cohort_id, ~definition_level, ~threshold_nmol, ~why,
  "Ibrahimli_2026_MACS", 2, 137.95, "POD1 cortisol < 5 ug/dL: the algorithm's threshold to start replacement",
  "Akkus_2026_MACS",     2, 137.95, "POD1 cortisol < 5 ug/dL: the study's category below which steroids were recommended")
inc_rows <- function(d) {
  d <- d %>% filter(stratum != "UNASSIGNABLE")            # mixed-indication cohorts contribute only stratum-level data (§7.2)
  # never pool a parent cohort and its subsets together (D22): drop subset rows whose parent has a pooled row of the same level
  par <- d %>% distinct(parent = cohort_id, definition_level)
  d <- d %>% anti_join(par, by = c("parent_cohort_id" = "parent", "definition_level"))
  # one row per cohort and definition level
  multi <- d %>% count(cohort_id, definition_level) %>% filter(n > 1)
  if (nrow(multi)) {
    un <- multi %>% anti_join(A1_main_rows, by = c("cohort_id", "definition_level"))
    if (nrow(un)) { print(un); stop("cohort with several pooled rows at one level and no main-row rule") }
    d <- d %>% left_join(A1_main_rows %>% select(cohort_id, definition_level, main_thr = threshold_nmol), by = c("cohort_id", "definition_level")) %>%
      filter(is.na(main_thr) | abs(threshold_nmol - main_thr) < 0.01) %>% select(-main_thr)
  }
  stopifnot(!any(duplicated(d[c("cohort_id", "definition_level")])))
  d
}
inc_main <- inc_rows(sel_main(incidence))
inc_sov1 <- inc_rows(sel_sov1(incidence))
inc_sov2 <- inc_rows(sel_sov2(incidence))
# sensitivity: the other threshold of the A1 cohorts in place of the main one
inc_thr_alt <- sel_main(incidence) %>% filter(stratum != "UNASSIGNABLE") %>%
  semi_join(A1_main_rows, by = c("cohort_id", "definition_level")) %>%
  anti_join(A1_main_rows, by = c("cohort_id", "definition_level", "threshold_nmol"))

rec_main <- sel_main(recovery); rec_sov1 <- sel_sov1(recovery); rec_sov2 <- sel_sov2(recovery)
pred_main <- sel_main(predictors); pred_sov1 <- sel_sov1(predictors); pred_sov2 <- sel_sov2(predictors)
dta_main <- sel_main(dta)
harm_main <- sel_main(harms); harm_sov1 <- sel_sov1(harms); harm_sov2 <- sel_sov2(harms)

summ <- tibble(
  data = c("incidence rows (pool = yes)", "incidence model rows (stratum models, one per cohort and level)", "recovery rows",
           "predictor rows (pool = yes)", "DTA rows (pool = yes)", "harms rows (pool = yes)"),
  all = c(sum(incidence$pool == "yes", na.rm = TRUE), NA, nrow(recovery), sum(predictors$pool == "yes", na.rm = TRUE),
          sum(dta$pool == "yes", na.rm = TRUE), sum(harms$pool == "yes", na.rm = TRUE)),
  main = c(nrow(sel_main(incidence)), nrow(inc_main), nrow(rec_main), nrow(pred_main), nrow(dta_main), nrow(harm_main)),
  S_OV1 = c(nrow(sel_sov1(incidence)), nrow(inc_sov1), nrow(rec_sov1), nrow(pred_sov1), nrow(sel_sov1(dta)), nrow(harm_sov1)),
  S_OV2 = c(nrow(sel_sov2(incidence)), nrow(inc_sov2), nrow(rec_sov2), nrow(pred_sov2), nrow(sel_sov2(dta)), nrow(harm_sov2)))
print(summ, width = 200)
write.csv(summ, "output/data_summary.csv", row.names = FALSE)
message(sprintf("Lock: %s | studies %d | cohorts %d | stop rule: %d UNK-nothing pairs checked, 0 hits",
                basename(WB), nrow(study), nrow(cohort), nrow(unk_nothing)))
save(study, cohort, incidence, recovery, predictors, dta, harms, rob, study_index, ov_sets, ov_pairs, A1_main_rows,
     inc_main, inc_sov1, inc_sov2, inc_thr_alt, rec_main, rec_sov1, rec_sov2, pred_main, pred_sov1, pred_sov2, dta_main,
     harm_main, harm_sov1, harm_sov2, sel_main, sel_sov1, sel_sov2, file = "output/data.RData")
