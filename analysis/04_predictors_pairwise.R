# 04_predictors_pairwise.R — protocol §7.4 (and §7.3 (i): the within-study sex and surgery-type estimates for recovery).
# Odds or hazard ratios pooled by random-effects model (REML) where >= 2 comparable estimates exist; adjusted and unadjusted
# separately. "Comparable" (A6–A9, proposed 25 Nov 2026 after CF's "按建议请继续" on A1–A5; to be confirmed):
#  A6 outcome family and direction: AI-type outcomes (OR > 1 = higher odds of AI) and recovery-type outcomes, harmonised so that
#     > 1 = slower recovery / persisting AI. Hazard ratios of recovery as the event (notes "HR < 1 = slower (delayed) recovery",
#     "> 1 = faster", or the fixed wording "RECOVERY HR: > 1 = faster recovery (invert at analysis)") are inverted.
#  A7 scales: continuous effects converted to one unit per exposure (DST per 1 µg/dL = 27.59 nmol/L; age per 10 years; tumour size
#     per 1 cm; BMI per 1 kg/m²; ACTH per 1 pg/mL (1 pmol/L = 4.541 pg/mL); duration per 1 year). Log-scale exposures (log ACTH,
#     log DHEA-S ratio), categorical comparisons, mean differences and the exposure code "other" are tabulated, not pooled; categorical
#     DST comparisons are pooled only at the same cut-off.
#  A8 one estimate per cohort, exposure, outcome family, effect type, scale and adjustment: where a study reports the same predictor for
#     several AI definitions, the definition highest in the protocol hierarchy (stimulation test > morning cortisol > clinical) is used;
#     among several models, the first the authors report (lowest row_id); cohorts of different patients (e.g. Lee_2026 MACS and CS)
#     enter separately.
#  A9 a pooled estimate needs >= 2 cohorts; the number of studies is shown, and a pool from a single study is flagged.
suppressPackageStartupMessages({library(metafor); library(dplyr); library(tidyr); library(stringr); library(ggplot2)})
load("output/data.RData")
od <- "output/predictors"; dir.create(od, showWarnings = FALSE, recursive = TRUE)

harmonise <- function(d) {
  d %>% filter(block == "pairwise") %>%
    mutate(cmp = tolower(coalesce(comparison, "")), nts = coalesce(notes, ""), out = tolower(coalesce(outcome, "")),
           family = ifelse(str_detect(out, "recover|hpa|persistent|time to|delayed|duration|withdraw|discontinu"), "recovery", "AI"),
           invert = family == "recovery" & effect_type == "HR" &
             str_detect(paste(nts, comparison), "RECOVERY HR|HR < 1 = slower|> 1 = faster") &
             !str_detect(paste(nts, comparison), "HR > 1 = longer replacement"),
           # the AI definition of the row: the outcome text, or for a generic outcome ("AI") the outcome stated in the notes ("结局=…")
           def_text = ifelse(out == "ai", tolower(coalesce(str_extract(nts, "(结局|[Oo]utcome)\\s*[=:][^;；。]*"), "")), out),
           ai_def_rank = case_when(str_detect(def_text, "stimulat|cosyntropin|\\bcst\\b|synacthen|acth (stimulation|test)|cosyn") ~ 1,
                                   str_detect(def_text, "basal|morning cortisol|pod1 (morning |serum )?cortisol|hypocortisol") ~ 2, TRUE ~ 3),
           categorical = str_detect(cmp, "\\bvs\\.?\\b|versus") & !exposure %in% c("SEX", "SURGERY_TYPE"),
           scale = case_when(
             effect_type == "MD" ~ "mean difference (tabulated)",
             exposure == "other" ~ "other exposure (tabulated)",
             exposure == "SEX" ~ "male vs female",
             exposure == "SURGERY_TYPE" ~ "cortical-sparing vs total",
             categorical ~ "categorical",
             exposure == "DST" & str_detect(cmp, "per 1 (µ|μ|u|mc)g/dl|per 1 ?(µ|μ|u)g/dl") ~ "per 1 ug/dL",
             exposure == "DST" & str_detect(cmp, "nmol/l") ~ "per 1 nmol/L",
             exposure == "AGE" & str_detect(cmp, "per 10") ~ "per 10 years",
             exposure == "AGE" & str_detect(cmp, "per 1[- ]year|per 1 year|per 1-unit increase in age|per 1 year of age|per year") ~ "per 1 year",
             exposure == "SIZE" & str_detect(cmp, "per 1 mm|unit presumed: mm") ~ "per 1 mm",
             exposure == "SIZE" & str_detect(cmp, "per 1[- ]cm|unit presumed: cm") ~ "per 1 cm",
             exposure == "BMI" & str_detect(cmp, "per 3 kg/m2 lower") ~ "per 3 kg/m2 lower",
             exposure == "BMI" & str_detect(cmp, "per 1 kg/m2|per unit increase in bmi|per 1-unit increase in bmi") ~ "per 1 kg/m2",
             exposure == "ACTH" & str_detect(cmp, "natural-log|log unit|ln") ~ "per 1 ln(ACTH) (tabulated)",
             exposure == "ACTH" & str_detect(cmp, "pmol/l") ~ "per 1 pmol/L",
             exposure == "ACTH" & str_detect(cmp, "pg/ml|per 1-unit increase in (preoperative|baseline morning) acth") ~ "per 1 pg/mL",
             exposure == "DHEAS" & str_detect(cmp, "natural-log|log unit") ~ "per 1 ln(DHEA-S ratio) (tabulated)",
             exposure == "DURATION" & str_detect(cmp, "per 1-month|per 1 month") ~ "per 1 month",
             exposure == "DURATION" & str_detect(cmp, "per 1-year|per 1 year") ~ "per 1 year",
             TRUE ~ "unparsed (tabulated)"),
           # factor to the standard unit (log effect x factor); direction factor for recovery HRs of recovery as the event
           to_std = case_when(scale == "per 1 nmol/L" ~ 27.59, scale == "per 1 year" & exposure == "AGE" ~ 10, scale == "per 1 mm" ~ 10,
                              scale == "per 3 kg/m2 lower" ~ -1 / 3, scale == "per 1 pmol/L" ~ 1 / 4.541, scale == "per 1 month" ~ 12, TRUE ~ 1),
           std_scale = case_when(scale %in% c("per 1 ug/dL", "per 1 nmol/L") ~ "per 1 ug/dL (27.59 nmol/L)",
                                 exposure == "AGE" & scale %in% c("per 10 years", "per 1 year") ~ "per 10 years",
                                 scale %in% c("per 1 cm", "per 1 mm") ~ "per 1 cm",
                                 scale %in% c("per 1 kg/m2", "per 3 kg/m2 lower") ~ "per 1 kg/m2",
                                 scale %in% c("per 1 pg/mL", "per 1 pmol/L") ~ "per 1 pg/mL",
                                 exposure == "DURATION" & scale %in% c("per 1 month", "per 1 year") ~ "per 1 year",
                                 TRUE ~ scale),
           sgn = ifelse(invert, -1, 1),
           ok = !is.na(estimate) & estimate > 0 & !is.na(ci_lo) & ci_lo > 0 & !is.na(ci_hi) & ci_hi > ci_lo & effect_type %in% c("OR", "HR"),
           yi = ifelse(ok, sgn * to_std * log(estimate), NA),
           sei = ifelse(ok, abs(to_std) * (log(ci_hi) - log(ci_lo)) / (2 * qnorm(0.975)), NA),
           poolable = ok & !str_detect(std_scale, "tabulated|categorical"))
}
# DST categorical cut-off in nmol/L (pooled only at the same cut-off)
dst_cut <- function(cmp) {
  # first number after ">" and the first unit within 25 characters after it (e.g. "> 5 vs ≤ 5 µg/dL", ">1.8 μg/dL (>50 nmol/L)")
  m <- str_match(cmp, ">\\s*([0-9.]+)\\s*(?:vs\\.?\\s*[≤<=]*\\s*[0-9.]+\\s*)?(µg/dl|μg/dl|ug/dl|nmol/l)")
  v <- as.numeric(m[, 2])
  ifelse(is.na(v), NA, round(ifelse(m[, 3] == "nmol/l", v, v * 27.59), 1))
}
select_one <- function(h) {
  h %>% mutate(cut_nmol = ifelse(exposure == "DST" & categorical & effect_type %in% c("OR", "HR"), dst_cut(cmp), NA),
               std_scale = ifelse(!is.na(cut_nmol), sprintf("DST > %.1f vs below (nmol/L)", cut_nmol), std_scale),
               poolable = poolable | (!is.na(cut_nmol) & ok)) %>%
    arrange(cohort_id, exposure, family, effect_type, std_scale, adjusted, ai_def_rank, row_id) %>%
    group_by(cohort_id, exposure, family, effect_type, std_scale, adjusted) %>% mutate(selected = row_number() == 1) %>% ungroup()
}
pool_groups <- function(h, label) {
  s <- h %>% filter(selected, poolable)
  s %>% group_by(exposure, family, effect_type, std_scale, adjusted) %>%
    group_modify(function(d, key) {
      k <- nrow(d); ks <- n_distinct(d$study_id)
      base <- tibble(k_cohorts = k, k_studies = ks, studies = paste(unique(d$study_id), collapse = "; "))
      if (k < 2) return(base %>% mutate(est = exp(d$yi), lo = exp(d$yi - 1.96 * d$sei), hi = exp(d$yi + 1.96 * d$sei), I2 = NA_real_, tau2 = NA_real_,
                                       note = "single estimate: tabulated (A9)"))
      f <- tryCatch(rma(yi = yi, sei = sei, data = d, method = "REML"), error = function(e) e)
      if (inherits(f, "error")) return(base %>% mutate(note = conditionMessage(f)))
      base %>% mutate(est = exp(f$b[1]), lo = exp(f$ci.lb), hi = exp(f$ci.ub), I2 = f$I2, tau2 = f$tau2,
                      note = ifelse(ks == 1, "pooled across cohorts of one study", ""))
    }) %>% ungroup() %>% mutate(analysis = label, .before = 1)
}
H <- select_one(harmonise(pred_main))
P <- bind_rows(pool_groups(H, "main"),
               pool_groups(select_one(harmonise(pred_sov1)), "S-OV1 (overlap sets: alternative report)"),
               pool_groups(select_one(harmonise(pred_sov2)), "S-OV2 (possible partial overlaps left out)")) %>%
  mutate(direction = ifelse(family == "recovery", "> 1 = slower recovery / persisting AI", "> 1 = higher odds of AI"),
         effect = sprintf("%.2f (%.2f–%.2f)", est, lo, hi)) %>%
  arrange(analysis != "main", analysis, exposure, family, effect_type, adjusted)
write.csv(P, file.path(od, "table_predictors_pooled.csv"), row.names = FALSE)
write.csv(H %>% select(row_id, study_id, cohort_id, stratum, exposure, outcome, family, effect_type, adjusted, comparison, estimate, ci_lo, ci_hi,
                       scale, std_scale, to_std, invert, ai_def_rank, selected, poolable, yi, sei, lock_overlap),
          file.path(od, "predictor_rows_harmonised.csv"), row.names = FALSE)
print(as.data.frame(P %>% filter(analysis == "main", k_cohorts >= 2) %>%
                      select(exposure, family, effect_type, std_scale, adjusted, k_cohorts, k_studies, effect, I2, note)), right = FALSE)
message(sprintf("Predictor rows (pairwise, main): %d | harmonised and poolable: %d | selected: %d | groups pooled (k >= 2): %d",
                nrow(H), sum(H$poolable), sum(H$selected & H$poolable), sum(P$analysis == "main" & P$k_cohorts >= 2)))

# forest plot of the pooled groups (main), one row per study estimate and the pooled estimate
fg <- H %>% filter(selected, poolable) %>% semi_join(P %>% filter(analysis == "main", k_cohorts >= 2), by = c("exposure", "family", "effect_type", "std_scale", "adjusted")) %>%
  transmute(group = paste0(exposure, " | ", family, " | ", effect_type, " | ", std_scale, " | adjusted: ", adjusted),
            lab = paste0(study_id, ifelse(str_detect(cohort_id, "_(MACS|CS)$"), paste0(" (", str_extract(cohort_id, "(MACS|CS)$"), ")"), "")),
            est = exp(yi), lo = exp(yi - 1.96 * sei), hi = exp(yi + 1.96 * sei), kind = "study") %>%
  bind_rows(P %>% filter(analysis == "main", k_cohorts >= 2) %>%
              transmute(group = paste0(exposure, " | ", family, " | ", effect_type, " | ", std_scale, " | adjusted: ", adjusted), lab = "Pooled (REML)", est, lo, hi, kind = "pooled"))
if (nrow(fg)) {
  g <- ggplot(fg, aes(est, lab)) + geom_vline(xintercept = 1, colour = "grey60") +
    geom_errorbar(aes(xmin = lo, xmax = hi), width = 0.2, orientation = "y") + geom_point(aes(shape = kind), size = 2) +
    scale_shape_manual(values = c(study = 15, pooled = 18), guide = "none") + scale_x_log10() +
    facet_wrap(~ group, scales = "free_y", ncol = 1) + labs(x = "Ratio (log scale; direction as in table_predictors_pooled.csv)", y = NULL) +
    theme_bw(base_size = 8) + theme(strip.text = element_text(hjust = 0))
  ggsave(file.path(od, "figure_predictors_pooled.png"), g, width = 7.5, height = 1 + 0.32 * nrow(fg) + 0.35 * n_distinct(fg$group), dpi = 200, limitsize = FALSE)
}
save(H, P, file = file.path(od, "predictors.RData"))
