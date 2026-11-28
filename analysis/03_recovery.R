# 03_recovery.R — protocol §7.3: recovery of the HPA axis after unilateral adrenalectomy, by stratum.
# (a) proportion recovered at 3, 6, 12 and 24 months (and its complement, still on replacement): binomial GLMM by stratum
#     (>= 3 cohorts) with the exact pooled count alongside;
# (b) time to recovery: medians pooled on the log scale (inverse-variance random effects; SE of the log median from the IQR;
#     means with SD converted under a log-normal assumption enter a sensitivity analysis);
# (c) moderators (v1.2): ecological meta-regression of the log median on % female and on surgery type (hypothesis-generating);
#     the within-study sex and surgery-type estimates are pooled in 04_predictors_pairwise.R;
# (d) the Kaplan–Meier curves to digitise for the one-stage Royston–Parmar model (IPDfromKM; analysis/km/).
# Recovery = normal stimulated cortisol or documented cessation of replacement (§3.3). One row per cohort: the whole-cohort row
# (subgroup rows are described, not pooled); where a cohort has both constructs the biochemical one is used and the other enters the
# sensitivity analysis (A2, accepted by CF on 25 Nov 2026). Mixed-indication cohorts (UNASSIGNABLE) are tabulated only.
# A parent cohort and its subsets are never pooled together (D22): within each measure (a time point, a median), a subset row is
# dropped when its parent contributes to the same measure (fix of 25 Nov 2026, 21:00; the first run pooled 5 parents with their subsets).
suppressPackageStartupMessages({library(metafor); library(dplyr); library(tidyr); library(stringr); library(ggplot2)})
load("output/data.RData")
od <- "output/recovery"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
construct <- function(x) {
  x <- tolower(coalesce(x, ""))
  case_when(str_detect(x, "cosyntropin|synacthen|acth[- ]?(stimulation|test)|stimulat|ldct|sst|insulin tolerance|\\bitt\\b|metyrapone|crh test|normal (cortisol|hpa)|peak cortisol") ~ "biochemical",
            str_detect(x, "stop|withdr|discontinu|cessation|off (replacement|steroid|glucocorticoid|hydrocortisone)|taper|duration|ended|end of") ~ "replacement stopped",
            TRUE ~ "other or unclear")
}
one_per_cohort <- function(d) {
  d %>% filter(is.na(subgroup)) %>% mutate(construct = construct(recovery_definition),
                                           info = rowSums(!is.na(across(c(median_months, mean_months, pct_recovered_3m, pct_recovered_6m, pct_recovered_12m, pct_recovered_24m))))) %>%
    arrange(cohort_id, factor(construct, levels = c("biochemical", "replacement stopped", "other or unclear")), desc(info), rec_id) %>%
    group_by(cohort_id) %>% mutate(rank_in_cohort = row_number()) %>% ungroup()
}
d22 <- function(d, by = character()) {
  par <- d %>% distinct(across(all_of(c("cohort_id", by)))) %>% rename(parent_cohort_id = cohort_id)
  d %>% anti_join(par, by = c("parent_cohort_id", by))
}
rec_all <- one_per_cohort(rec_main)
rec1 <- rec_all %>% filter(rank_in_cohort == 1)
rec_other <- rec_all %>% filter(rank_in_cohort == 2)   # the other construct of the same cohort (sensitivity)

# ---------------------------------------------------------------- (a) proportions recovered at fixed times
prop_cell <- function(d) {
  k <- nrow(d); ev <- sum(d$x); n <- sum(d$n_ai)
  ci <- binom.test(ev, n)$conf.int
  out <- tibble(k = k, recovered = ev, n_ai = n, crude = ev / n, crude_lo = ci[1], crude_hi = ci[2], est = NA_real_, lo = NA_real_, hi = NA_real_,
                pi_lo = NA_real_, pi_hi = NA_real_, I2 = NA_real_, note = "")
  if (k < 3) { out$note <- "fewer than 3 cohorts: tabulated (§7.1)"; return(out) }
  if (ev == n) { out$note <- "every patient recovered in every cohort: exact pooled count only"; return(out) }
  if (ev == 0) { out$note <- "no patient recovered in any cohort: exact pooled count only"; return(out) }
  f <- tryCatch(suppressWarnings(rma.glmm(measure = "PLO", xi = x, ni = n_ai, data = d, method = "ML")), error = function(e) e)
  if (inherits(f, "error")) { out$note <- paste("GLMM did not converge:", conditionMessage(f)); return(out) }
  p <- predict(f, transf = transf.ilogit)
  out %>% mutate(est = p$pred, lo = p$ci.lb, hi = p$ci.ub, pi_lo = p$pi.lb, pi_hi = p$pi.ub, I2 = f$I2)
}
props <- function(d, label) {
  d %>% select(cohort_id, study_id, stratum, n_ai, parent_cohort_id, starts_with("pct_recovered_")) %>%
    pivot_longer(starts_with("pct_recovered_"), names_to = "month", values_to = "pct", names_pattern = "pct_recovered_(\\d+)m") %>%
    filter(!is.na(pct), !is.na(n_ai), n_ai > 0) %>% mutate(month = as.integer(month), x = round(pct / 100 * n_ai)) %>%
    filter(stratum %in% STRATA) %>% d22(by = "month") %>%
    group_by(stratum, month) %>% group_modify(~ prop_cell(.x)) %>% ungroup() %>% mutate(analysis = label, .before = 1)
}
fmt <- function(x) ifelse(is.na(x), "", sprintf("%.1f", 100 * x))
P <- bind_rows(props(rec1, "main"),
               props(bind_rows(rec1 %>% filter(!cohort_id %in% rec_other$cohort_id), rec_other), "other recovery construct where a cohort has two (A2)"),
               props(one_per_cohort(rec_sov1) %>% filter(rank_in_cohort == 1), "S-OV1 (overlap sets: alternative report)"),
               props(one_per_cohort(rec_sov2) %>% filter(rank_in_cohort == 1), "S-OV2 (possible partial overlaps left out)"),
               props(rec1 %>% filter(construct == "biochemical"), "biochemical recovery only"),
               props(rec1 %>% filter(construct == "replacement stopped"), "cessation of replacement only"),
               props(rec1 %>% filter(surgery_type == "total"), "total adrenalectomy only (§7.8, v1.2)"))
P_out <- P %>% mutate(stratum = factor(stratum, levels = STRATA), `pooled % recovered (GLMM)` = fmt(est),
                      `95% CI` = ifelse(is.na(lo), "", paste0(fmt(lo), "–", fmt(hi))), `95% PI` = ifelse(is.na(pi_lo), "", paste0(fmt(pi_lo), "–", fmt(pi_hi))),
                      `still on replacement / not recovered (GLMM %)` = ifelse(is.na(est), "", sprintf("%.1f", 100 * (1 - est))),
                      `crude % recovered (exact 95% CI)` = paste0(fmt(crude), " (", fmt(crude_lo), "–", fmt(crude_hi), ")")) %>%
  arrange(analysis != "main", analysis, stratum, month)
write.csv(P_out, file.path(od, "recovery_proportions_all_analyses.csv"), row.names = FALSE)
print(as.data.frame(P_out %>% filter(analysis == "main") %>% select(stratum, month, k, recovered, n_ai, `pooled % recovered (GLMM)`, `95% CI`, `crude % recovered (exact 95% CI)`, note)))

# ---------------------------------------------------------------- (a2) the same proportions, Bayesian random-intercept model
# Many cohorts report 0 % or 100 % recovered at a fixed time (replacement stopped by protocol), so the GLMM's between-cohort variance
# runs to the boundary and its typical-cohort estimate to 0 or 100 %. The Bayesian model with the registered incidence priors
# (Normal(0, 1.5) intercept, half-Normal(0, 1) SDs; cohorts within strata, partial pooling across strata) gives stable estimates;
# it is reported as the main pooled proportion, with the GLMM and the crude pooled count alongside (A3, accepted by CF on 25 Nov 2026).
suppressPackageStartupMessages({library(brms); library(posterior)})
set.seed(20261125)   # for the prediction-interval draws below (reproducible to the last digit)
pri <- c(prior(normal(0, 1.5), class = Intercept), prior(normal(0, 1), class = sd))
long_of <- function(r) r %>% select(cohort_id, study_id, stratum, n_ai, parent_cohort_id, starts_with("pct_recovered_")) %>%
  pivot_longer(starts_with("pct_recovered_"), names_to = "month", values_to = "pct", names_pattern = "pct_recovered_(\\d+)m") %>%
  filter(!is.na(pct), !is.na(n_ai), n_ai > 0, stratum %in% STRATA) %>% mutate(month = as.integer(month), x = round(pct / 100 * n_ai)) %>%
  d22(by = "month")
long <- long_of(rec1)
compiled <- NULL
bayes_props <- function(dl) bind_rows(lapply(c(3L, 6L, 12L, 24L), function(m) {
  d <- dl %>% filter(month == m)
  if (nrow(d) < 3) return(NULL)
  f <- if (is.null(compiled)) brm(x | trials(n_ai) ~ 1 + (1 | stratum) + (1 | stratum:cohort_id), data = d, family = binomial(), prior = pri,
                                  chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
       else update(compiled, newdata = d, chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
  if (is.null(compiled)) compiled <<- f
  dr <- as_draws_df(f); b0 <- dr$b_Intercept; sdc <- dr$`sd_stratum:cohort_id__Intercept`
  dg <- summarise_draws(f, "rhat", "ess_bulk"); np <- nuts_params(f)
  bind_rows(lapply(sort(unique(d$stratum)), function(s) {
    u <- dr[[sprintf("r_stratum[%s,Intercept]", s)]]; typ <- plogis(b0 + u); newc <- plogis(b0 + u + rnorm(length(b0), 0, sdc))
    ds <- d %>% filter(stratum == s)
    tibble(stratum = s, month = m, k = nrow(ds), recovered = sum(ds$x), n_ai = sum(ds$n_ai), median = median(typ),
           cri_lo = quantile(typ, 0.025), cri_hi = quantile(typ, 0.975), pi_lo = quantile(newc, 0.025), pi_hi = quantile(newc, 0.975),
           max_rhat = max(dg$rhat, na.rm = TRUE), min_ess_bulk = min(dg$ess_bulk, na.rm = TRUE), divergences = sum(np$Value[np$Parameter == "divergent__"]))
  }))
}))
B <- bayes_props(long)
# the same model on the overlap sensitivity sets (data-lock addendum: S-OV1 and S-OV2 for every pooled outcome)
B_sens <- bind_rows(lapply(c("S-OV1 (overlap sets: alternative report)", "S-OV2 (possible partial overlaps left out)"), function(nm) {
  r <- if (startsWith(nm, "S-OV1")) rec_sov1 else rec_sov2
  bayes_props(long_of(one_per_cohort(r) %>% filter(rank_in_cohort == 1))) %>% mutate(analysis = nm, .before = 1)
}))
write.csv(B_sens %>% mutate(pooled = k >= 3), file.path(od, "recovery_proportions_bayes_sensitivity_SOV.csv"), row.names = FALSE)
B_out <- B %>% mutate(stratum = factor(stratum, levels = STRATA), pooled = k >= 3,
                      `posterior median % recovered` = ifelse(pooled, fmt(median), ""), `95% CrI` = ifelse(pooled, paste0(fmt(cri_lo), "–", fmt(cri_hi)), ""),
                      `95% PI` = ifelse(pooled, paste0(fmt(pi_lo), "–", fmt(pi_hi)), ""),
                      `still on replacement / not recovered (posterior median %)` = ifelse(pooled, sprintf("%.1f", 100 * (1 - median)), ""),
                      note = ifelse(pooled, "", "fewer than 3 cohorts: tabulated (§7.1); in the model for partial pooling")) %>% arrange(stratum, month)
write.csv(B_out, file.path(od, "recovery_proportions_bayes_main.csv"), row.names = FALSE)
print(as.data.frame(B_out %>% select(stratum, month, k, recovered, n_ai, `posterior median % recovered`, `95% CrI`, `95% PI`, max_rhat, divergences)))

# ---------------------------------------------------------------- (b) median time to recovery, log scale
logmed <- function(d) {
  d %>% mutate(
    yi_med = ifelse(!is.na(median_months) & median_months > 0, log(median_months), NA),
    se_med = ifelse(!is.na(yi_med) & !is.na(iqr_lo) & !is.na(iqr_hi) & iqr_lo > 0 & iqr_hi > iqr_lo & !is.na(n_ai) & n_ai > 1,
                    1.2533 * (log(iqr_hi) - log(iqr_lo)) / 1.349 / sqrt(n_ai), NA),
    s2 = ifelse(!is.na(mean_months) & mean_months > 0 & !is.na(sd_months) & sd_months > 0, log(1 + (sd_months / mean_months)^2), NA),
    yi_mean = ifelse(!is.na(s2), log(mean_months) - s2 / 2, NA),
    se_mean = ifelse(!is.na(s2) & !is.na(n_ai) & n_ai > 1, sqrt(s2 / n_ai), NA))
}
pool_med <- function(d, use_means) {
  d <- logmed(d) %>% mutate(yi = yi_med, sei = se_med, src = "median + IQR")
  if (use_means) d <- d %>% mutate(src = ifelse(is.na(yi) & !is.na(yi_mean), "mean + SD (log-normal)", src),
                                   sei = ifelse(is.na(yi) & !is.na(yi_mean), se_mean, sei), yi = ifelse(is.na(yi) & !is.na(yi_mean), yi_mean, yi))
  d %>% filter(!is.na(yi), !is.na(sei), sei > 0, stratum %in% STRATA) %>% d22()
}
med_cell <- function(d) {
  k <- nrow(d)
  out <- tibble(k = k, n_ai = sum(d$n_ai), median_months = NA_real_, lo = NA_real_, hi = NA_real_, pi_lo = NA_real_, pi_hi = NA_real_, I2 = NA_real_,
                range_of_medians = sprintf("%.1f–%.1f", exp(min(d$yi)), exp(max(d$yi))), note = "")
  if (k < 3) { out$note <- "fewer than 3 cohorts: tabulated (§7.1)"; return(out) }
  f <- rma(yi = yi, sei = sei, data = d, method = "REML")
  p <- predict(f, transf = exp)
  out %>% mutate(median_months = p$pred, lo = p$ci.lb, hi = p$ci.ub, pi_lo = p$pi.lb, pi_hi = p$pi.ub, I2 = f$I2)
}
M <- bind_rows(
  pool_med(rec1, FALSE) %>% group_by(stratum) %>% group_modify(~ med_cell(.x)) %>% ungroup() %>% mutate(analysis = "main: published medians with IQR", .before = 1),
  pool_med(rec1, TRUE) %>% group_by(stratum) %>% group_modify(~ med_cell(.x)) %>% ungroup() %>% mutate(analysis = "adding means with SD (log-normal conversion)", .before = 1),
  pool_med(rec1 %>% filter(surgery_type == "total"), TRUE) %>% group_by(stratum) %>% group_modify(~ med_cell(.x)) %>% ungroup() %>% mutate(analysis = "total adrenalectomy only, medians and means", .before = 1),
  pool_med(one_per_cohort(rec_sov1) %>% filter(rank_in_cohort == 1), FALSE) %>% group_by(stratum) %>% group_modify(~ med_cell(.x)) %>% ungroup() %>% mutate(analysis = "S-OV1 (overlap sets: alternative report)", .before = 1),
  pool_med(one_per_cohort(rec_sov2) %>% filter(rank_in_cohort == 1), FALSE) %>% group_by(stratum) %>% group_modify(~ med_cell(.x)) %>% ungroup() %>% mutate(analysis = "S-OV2 (possible partial overlaps left out)", .before = 1)) %>%
  mutate(stratum = factor(stratum, levels = STRATA)) %>% arrange(analysis, stratum)
write.csv(M, file.path(od, "recovery_median_months.csv"), row.names = FALSE)
print(as.data.frame(M %>% mutate(across(c(median_months, lo, hi, pi_lo, pi_hi, I2), ~ round(.x, 1)))))

# ---------------------------------------------------------------- (c) ecological moderators of the log median (all strata together)
md <- pool_med(rec1, TRUE) %>% mutate(stratum = factor(stratum, levels = STRATA))
mods <- list("% female (per 10 points)" = ~ stratum + I(pct_female / 10), "surgery type" = ~ stratum + relevel(factor(surgery_type), ref = "unclear"))
MR <- bind_rows(lapply(names(mods), function(nm) {
  dd <- md %>% filter(if (nm == "% female (per 10 points)") !is.na(pct_female) else TRUE)
  if (nrow(dd) < 10) return(tibble(model = nm, term = NA, ratio = NA, lo = NA, hi = NA, p = NA, k = nrow(dd), note = "fewer than 10 cohorts"))
  f <- tryCatch(rma(yi = yi, sei = sei, mods = mods[[nm]], data = dd, method = "REML"), error = function(e) e)
  if (inherits(f, "error")) return(tibble(model = nm, term = NA, k = nrow(dd), note = conditionMessage(f)))
  tibble(model = nm, term = rownames(f$beta), ratio = exp(f$beta[, 1]), lo = exp(f$ci.lb), hi = exp(f$ci.ub), p = f$pval, k = f$k,
         note = "ratio of median recovery times; ecological, hypothesis-generating")
}))
write.csv(MR, file.path(od, "recovery_metaregression_ecological.csv"), row.names = FALSE)

# ---------------------------------------------------------------- (d) Kaplan–Meier curves to digitise
km <- rec_main %>% filter(km_available == "yes") %>%
  select(cohort_id, study_id, stratum, n_ai, km_file, recovery_definition, lock_overlap) %>%
  mutate(digitised = !is.na(km_file) & file.exists(file.path("km", coalesce(km_file, "-"))))
write.csv(km, file.path(od, "km_curves_to_digitise.csv"), row.names = FALSE)
message(sprintf("KM curves: %d cohorts with a published curve, %d digitised in analysis/km/", nrow(km), sum(km$digitised)))

# figure: pooled % recovered by stratum and month (main analysis, GLMM where k >= 3, otherwise crude)
fg <- P %>% filter(analysis == "main") %>% select(stratum, month, k, crude, crude_lo, crude_hi) %>%
  left_join(B %>% select(stratum, month, median, cri_lo, cri_hi), by = c("stratum", "month")) %>%
  mutate(stratum = factor(stratum, levels = STRATA), use_b = k >= 3 & !is.na(median), y = ifelse(use_b, median, crude),
         ylo = ifelse(use_b, cri_lo, crude_lo), yhi = ifelse(use_b, cri_hi, crude_hi),
         kind = ifelse(use_b, "Bayesian (k >= 3)", "crude pooled count (k < 3)"))
g <- ggplot(fg, aes(month, y, colour = stratum)) + geom_line(position = position_dodge(1.2)) +
  geom_pointrange(aes(ymin = ylo, ymax = yhi, shape = kind), position = position_dodge(1.2), size = 0.3) +
  scale_x_continuous(breaks = c(3, 6, 12, 24)) + scale_y_continuous(labels = scales::percent, limits = c(0, 1)) +
  labs(x = "Months after adrenalectomy", y = "Recovered (pooled, 95% CI)", colour = NULL, shape = NULL,
       title = "Recovery of the HPA axis by stratum (main analysis)") + theme_bw(base_size = 9)
ggsave(file.path(od, "figure5_recovery_by_stratum.png"), g, width = 7, height = 4.2, dpi = 200)
# analysis-ready rows (D22 applied), used by 08_bias_grade.R
med_sets <- list("main: published medians with IQR" = pool_med(rec1, FALSE), "adding means with SD (log-normal conversion)" = pool_med(rec1, TRUE))
save(P, B, B_sens, M, MR, km, rec1, rec_other, long, med_sets, file = file.path(od, "recovery.RData"))
