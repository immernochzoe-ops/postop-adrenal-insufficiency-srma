# 02_incidence_glmm.R — protocol §7.1–7.2 and §7.8: frequentist GLMM of postoperative AI incidence by stratum and definition level
# (the sensitivity estimator; the primary Bayesian hierarchical model is 02b_incidence_bayes.R), exact pooled counts, forest
# plots, meta-regression across strata, and the sensitivity data sets. Reads output/data.RData (01_load_and_check.R).
suppressPackageStartupMessages({library(metafor); library(lme4); library(dplyr); library(tidyr); library(stringr); library(ggplot2)})
load("output/data.RData")
od <- "output/incidence"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
LEVELS <- c(`1` = "Level 1: stimulation test", `2` = "Level 2: morning cortisol below a threshold", `3` = "Level 3: replacement beyond POD7")
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")

# moderators and sensitivity flags on every model row
add_flags <- function(d) d %>%
  left_join(rob %>% select(cohort_id, hoy_overall), by = "cohort_id") %>%
  left_join(study %>% select(study_id, language), by = "study_id") %>%
  mutate(english = str_detect(coalesce(language, ""), "^(English|en\\b)|parallel full text"),
         prospective = design %in% c("Prospective cohort", "RCT"),
         stratum = factor(stratum, levels = STRATA), level = factor(definition_level, levels = c(1, 2, 3)))

# one stratum x level cell: exact pooled count (Clopper–Pearson) always; GLMM when k >= 3 and any event (§7.1, §7.2 v1.4)
fit_cell <- function(d) {
  k <- nrow(d); ev <- sum(d$ai_events); n <- sum(d$n_ascertainable)
  ci <- binom.test(ev, n)$conf.int
  out <- tibble(k = k, studies = n_distinct(d$study_id), events = ev, n = n, crude = ev / n, crude_lo = ci[1], crude_hi = ci[2],
                est = NA_real_, lo = NA_real_, hi = NA_real_, pi_lo = NA_real_, pi_hi = NA_real_, tau2 = NA_real_, I2 = NA_real_, note = "")
  if (k < 3) { out$note <- "fewer than 3 cohorts: tabulated (§7.1)"; return(out) }
  if (ev == 0) { out$note <- "no event in any cohort: GLMM not estimable; exact pooled count only (§7.2)"; return(out) }
  fit <- tryCatch(suppressWarnings(rma.glmm(measure = "PLO", xi = ai_events, ni = n_ascertainable, data = d, method = "ML")),
                  error = function(e) e)
  if (inherits(fit, "error")) { out$note <- paste("GLMM did not converge:", conditionMessage(fit)); return(out) }
  pr <- predict(fit, transf = transf.ilogit)
  out %>% mutate(est = pr$pred, lo = pr$ci.lb, hi = pr$ci.ub, pi_lo = pr$pi.lb, pi_hi = pr$pi.ub, tau2 = fit$tau2, I2 = fit$I2,
                 note = ifelse(fit$tau2 < 1e-8, "between-cohort variance estimated at 0", ""))
}
by_cell <- function(d, label) {
  d %>% filter(!is.na(stratum)) %>% group_by(stratum, level) %>% group_modify(~ fit_cell(.x)) %>% ungroup() %>%
    mutate(analysis = label, .before = 1)
}

main <- add_flags(inc_main)
sets <- list(
  "main" = main,
  "S-OV1 (overlap sets: alternative report)" = add_flags(inc_sov1),
  "S-OV2 (possible partial overlaps left out)" = add_flags(inc_sov2),
  "other threshold of the two cohorts with two level-2 rows (A1)" = bind_rows(main %>% anti_join(inc_thr_alt %>% select(cohort_id, definition_level), by = c("cohort_id", "definition_level")),
                                                                               add_flags(inc_thr_alt)),
  "total adrenalectomy only (§7.8, v1.2)" = main %>% filter(surgery_type == "total"),
  "excluding universal cover with withdrawal testing (UW)" = main %>% filter(policy != "UW"),
  "prospective cohorts and RCTs only" = main %>% filter(prospective),
  "published 2016 onward" = main %>% filter(year >= 2016),
  "English-language reports only" = main %>% filter(english),
  "excluding high risk of bias (Hoy overall)" = main %>% filter(coalesce(hoy_overall, "high") != "high"))
tab <- bind_rows(lapply(names(sets), function(s) by_cell(sets[[s]], s)))
fmt <- function(x) ifelse(is.na(x), "", sprintf("%.1f", 100 * x))
tab_out <- tab %>% mutate(level = LEVELS[as.character(level)],
                          `pooled % (GLMM)` = fmt(est), `95% CI` = ifelse(is.na(lo), "", paste0(fmt(lo), "–", fmt(hi))),
                          `95% PI` = ifelse(is.na(pi_lo), "", paste0(fmt(pi_lo), "–", fmt(pi_hi))),
                          `crude % (exact 95% CI)` = paste0(fmt(crude), " (", fmt(crude_lo), "–", fmt(crude_hi), ")"))
write.csv(tab_out, file.path(od, "table2_incidence_glmm_all_analyses.csv"), row.names = FALSE)
write.csv(tab_out %>% filter(analysis == "main") %>% select(stratum, level, k, studies, events, n, `pooled % (GLMM)`, `95% CI`, `95% PI`, tau2, I2,
                                                         `crude % (exact 95% CI)`, note),
          file.path(od, "table2_incidence_glmm_main.csv"), row.names = FALSE)
print(as.data.frame(tab_out %>% filter(analysis == "main") %>% select(stratum, level, k, events, n, `pooled % (GLMM)`, `95% CI`, `95% PI`, `crude % (exact 95% CI)`)))

# forest plots (Figure 2): one panel per definition level, cohorts grouped by stratum, exact 95% CI per cohort, pooled GLMM estimate
cohort_ci <- main %>% rowwise() %>% mutate(p = ai_events / n_ascertainable, p_lo = binom.test(ai_events, n_ascertainable)$conf.int[1],
                                            p_hi = binom.test(ai_events, n_ascertainable)$conf.int[2]) %>% ungroup()
for (lv in c("1", "2", "3")) {
  d <- cohort_ci %>% filter(level == lv) %>% arrange(stratum, desc(p)) %>%
    mutate(lab = sprintf("%s  %d/%d", str_remove(cohort_id, "_(MACS|CS|PA|PHEO|NFA|METS).*$"), ai_events, n_ascertainable))
  if (!nrow(d)) next
  pooled <- tab %>% filter(analysis == "main", level == lv, !is.na(est)) %>%
    transmute(stratum, lab = sprintf("Pooled (k = %d)", k), p = est, p_lo = lo, p_hi = hi, pi_lo, pi_hi)
  dd <- bind_rows(d %>% transmute(stratum, lab, p, p_lo, p_hi, kind = "cohort"),
                  pooled %>% mutate(kind = "pooled")) %>%
    group_by(stratum) %>% mutate(ord = row_number()) %>% ungroup() %>%
    mutate(y = interaction(stratum, ord, lex.order = TRUE), y = factor(paste(stratum, sprintf("%03d", ord), lab, sep = "|")))
  dd$y <- factor(dd$y, levels = rev(levels(dd$y)))
  g <- ggplot(dd, aes(x = p, y = y)) +
    geom_errorbarh(aes(xmin = p_lo, xmax = p_hi), height = 0.25, colour = ifelse(dd$kind == "pooled", "#1f4e79", "grey35")) +
    geom_point(aes(shape = kind), size = 2.2, colour = ifelse(dd$kind == "pooled", "#1f4e79", "black")) +
    scale_shape_manual(values = c(cohort = 15, pooled = 18), guide = "none") +
    scale_y_discrete(labels = function(x) str_replace(x, "^[^|]*\\|[^|]*\\|", "")) +
    scale_x_continuous(labels = scales::percent, limits = c(0, 1)) +
    facet_grid(stratum ~ ., scales = "free_y", space = "free_y", switch = "y") +
    labs(x = "Incidence of postoperative adrenal insufficiency (exact 95% CI; pooled: GLMM 95% CI)", y = NULL, title = LEVELS[lv]) +
    theme_bw(base_size = 9) + theme(strip.placement = "outside", strip.text.y.left = element_text(angle = 0), panel.grid.minor = element_blank())
  ggsave(file.path(od, sprintf("figure2_forest_level%s.png", lv)), g, width = 7.5, height = 1.2 + 0.22 * nrow(dd), dpi = 200)
}

# meta-regression across strata (§7.2 v1.4: stratum and definition level as moderators; §7.2: further moderators, >= 10 cohorts).
# Rows of the same cohort at different levels are not independent: binomial GLMM with random intercepts for study and cohort.
mr_fit <- function(form, d, label) {
  f <- tryCatch(suppressWarnings(glmer(form, data = d, family = binomial, control = glmerControl(optimizer = "bobyqa"))), error = function(e) e)
  if (inherits(f, "error")) return(tibble(model = label, term = NA, OR = NA, lo = NA, hi = NA, p = NA, n_rows = nrow(d), note = conditionMessage(f)))
  cf <- summary(f)$coefficients
  se <- cf[, 2]
  tibble(model = label, term = rownames(cf), OR = exp(cf[, 1]), lo = exp(cf[, 1] - 1.96 * se), hi = exp(cf[, 1] + 1.96 * se), p = cf[, 4],
         n_rows = nrow(d), n_cohorts = n_distinct(d$cohort_id), note = ifelse(isSingular(f), "singular fit", ""))
}
mr_d <- main %>% mutate(nonev = n_ascertainable - ai_events, surgery = factor(surgery_type, levels = c("unclear", "total", "cortical_sparing", "mixed")),
                        policy = factor(policy, levels = c("N", "S", "UW")), decade = (year - 2000) / 10, prosp = prospective)
base <- cbind(ai_events, nonev) ~ stratum + level + (1 | study_id) + (1 | cohort_id)
mr <- bind_rows(
  mr_fit(base, mr_d, "stratum + definition level"),
  mr_fit(update(base, . ~ . + policy), mr_d, "+ prophylaxis policy"),
  mr_fit(update(base, . ~ . + surgery), mr_d, "+ surgery type (v1.2)"),
  mr_fit(update(base, . ~ . + decade), mr_d, "+ year (per decade)"),
  mr_fit(update(base, . ~ . + prosp), mr_d, "+ prospective design"),
  mr_fit(update(base, . ~ . + region), mr_d, "+ region"),
  mr_fit(cbind(ai_events, nonev) ~ stratum + factor(threshold_band) + (1 | study_id), mr_d %>% filter(level == "2"), "level 2 only: + threshold band"),
  mr_fit(update(base, . ~ . + I(pct_female / 10)), mr_d %>% filter(!is.na(pct_female)), "+ % female (per 10 points; ecological, hypothesis-generating)"))
write.csv(mr, file.path(od, "metaregression_incidence.csv"), row.names = FALSE)
print(as.data.frame(mr %>% filter(!str_detect(coalesce(term, ""), "Intercept")) %>% mutate(across(c(OR, lo, hi, p), ~ signif(.x, 3)))))
save(tab, mr, file = file.path(od, "incidence_glmm.RData"))
