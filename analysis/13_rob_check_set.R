# 13_rob_check_set.R — the risk-of-bias ratings that are still Claude's suggestions, for the one-person check of protocol §6 (v1.4):
# studies that appear only in descriptive tables have the LLM's drafts checked by one person. CF 26 Nov 2026, 21:26: "现在做 放入GD文件夹".
# The set: every cohort not in a pooled analysis (all its tools), and, in the 183 cohorts that GD and NL rated, the tools they did not rate
# (named in the assessor field after " | ", written by 01). Run from analysis/ after 01 (the analysis data with the ratings of GD and NL).
# Output: ../extraction/rob_check_2026-11-26/RoB_check_set_cohorts_2026-11-26.csv (one row per cohort, with the tools to check and Claude's
# ratings and notes from the lock RoB sheet).
suppressPackageStartupMessages({library(dplyr); library(stringr); library(readr)})
# Since 28 Nov 2026, 01 also writes GD's check of these ratings into output/data.RData; to rerun this script, run 01 first with
# POSTOP_ROB_CHECK=none (Claude's suggestions unchecked), then 01 again without it.
load("output/data.RData")
if (any(grepl("checked by GD", rob$assessor))) stop("output/data.RData carries GD's check; this script lists Claude's suggestions: ",
                                                    "run 01_load_and_check.R with POSTOP_ROB_CHECK=none first")
OUT <- "../extraction/rob_check_2026-11-26"; dir.create(OUT, recursive = TRUE, showWarnings = FALSE)
a <- coalesce(rob$assessor, "")
stopifnot(sum(str_detect(a, "GD and NL")) == 183)          # the ratings of GD and NL are in the analysis data
TOOLS <- c(`Hoy and review items` = "^(hoy|rev)_", QUIPS = "^quips_", `RoB 2` = "^rob2_", `QUADAS-2` = "^q2_")
has <- sapply(TOOLS, function(p) rowSums(!is.na(rob[grep(p, names(rob), value = TRUE)])) > 0)
kept <- ifelse(str_detect(a, " \\| "), str_extract(a, "(?<= \\| )[^:]+"), "")
check <- sapply(names(TOOLS), function(tl) ifelse(str_detect(a, "GD and NL"), str_detect(kept, fixed(tl)), has[, tl]) & has[, tl])
S <- rob %>% mutate(in_pooled_analysis = ifelse(str_detect(a, "GD and NL"), "yes", "no"),
                    tools_to_check = apply(check, 1, function(x) paste(names(TOOLS)[x], collapse = "; "))) %>%
  filter(tools_to_check != "") %>%
  left_join(cohort %>% select(cohort_id, study_id, stratum, n_cohort, policy, definition_level, design), by = "cohort_id") %>%
  left_join(study %>% select(study_id, first_author, year, language), by = "study_id") %>%   # lock_tier: from the RoB sheet
  left_join(study_index %>% select(study_id, rayyan_id), by = "study_id") %>%
  select(study_id, rayyan_id, first_author, year, language, lock_tier, cohort_id, stratum, n_cohort, policy, definition_level, design,
         in_pooled_analysis, tools_to_check, tool, matches("^(hoy|rev|quips|rob2|q2)_"), notes, assessor) %>%
  arrange(study_id, cohort_id)
stopifnot(!any(is.na(S$rayyan_id)), sum(S$in_pooled_analysis == "no") == 600, !anyDuplicated(S$cohort_id))
message(sprintf("check set: %d cohorts (%d not in a pooled analysis; %d with tools GD and NL did not rate), %d studies; tools: %s",
                nrow(S), sum(S$in_pooled_analysis == "no"), sum(S$in_pooled_analysis == "yes"), n_distinct(S$study_id),
                paste(sprintf("%s %d", names(TOOLS), colSums(check)), collapse = ", ")))
write_excel_csv(S, file.path(OUT, "RoB_check_set_cohorts_2026-11-26.csv"), na = "")
