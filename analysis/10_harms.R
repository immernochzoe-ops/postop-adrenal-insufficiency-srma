# 10_harms.R — protocol §3.3 harms: adrenal crisis, symptomatic AI, readmission for AI (and harms attributed to replacement,
# tabulated). By stratum: exact pooled count (Clopper–Pearson) always; Bayesian random-intercept logistic model with the registered
# incidence priors (cohorts within strata, partial pooling across strata), pooled where a stratum has >= 3 cohorts (§7.1).
# Most cohorts report zero events, so the frequentist GLMM is not used here. Sensitivity: rows whose definition starts with the fixed
# wording "clinically suspected, not biochemically confirmed:" left out; S-OV1; S-OV2. Mixed-indication cohorts are tabulated only.
suppressPackageStartupMessages({library(brms); library(posterior); library(dplyr); library(tidyr); library(stringr)})
load("output/data.RData")
od <- "output/harms"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
OUTC <- c(adrenal_crisis = "adrenal crisis", symptomatic_AI = "symptomatic AI", readmission_AI = "readmission for AI")
pri <- c(prior(normal(0, 1.5), class = Intercept), prior(normal(0, 1), class = sd))
# one row per cohort and outcome: the row with the largest denominator, then the longest follow-up
one_row <- function(d) d %>% filter(!is.na(events), !is.na(n), n > 0) %>% arrange(cohort_id, outcome, desc(n), desc(timing_months)) %>%
  distinct(cohort_id, outcome, .keep_all = TRUE)
compiled <- NULL
fit_outcome <- function(d) {
  f <- if (is.null(compiled)) brm(events | trials(n) ~ 1 + (1 | stratum) + (1 | stratum:cohort_id), data = d, family = binomial(), prior = pri,
                                  chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.995, max_treedepth = 12), silent = 2)
       else update(compiled, newdata = d, chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.995, max_treedepth = 12), silent = 2)
  if (is.null(compiled)) compiled <<- f
  f
}
run <- function(dat, label) {
  bind_rows(lapply(names(OUTC), function(o) {
    d <- one_row(dat) %>% filter(outcome == o, stratum %in% STRATA) %>% select(cohort_id, study_id, stratum, events, n)
    if (nrow(d) < 3) return(NULL)
    f <- fit_outcome(d); dr <- as_draws_df(f); b0 <- dr$b_Intercept
    dg <- summarise_draws(f, "rhat", "ess_bulk"); np <- nuts_params(f)
    bind_rows(lapply(sort(unique(d$stratum)), function(s) {
      ds <- d %>% filter(stratum == s); ci <- binom.test(sum(ds$events), sum(ds$n))$conf.int
      typ <- plogis(b0 + dr[[sprintf("r_stratum[%s,Intercept]", s)]])
      tibble(analysis = label, outcome = OUTC[[o]], stratum = s, k = nrow(ds), events = sum(ds$events), n = sum(ds$n),
             zero_event_cohorts = sum(ds$events == 0), crude = sum(ds$events) / sum(ds$n), crude_lo = ci[1], crude_hi = ci[2],
             median = median(typ), cri_lo = quantile(typ, 0.025), cri_hi = quantile(typ, 0.975),
             max_rhat = max(dg$rhat, na.rm = TRUE), divergences = sum(np$Value[np$Parameter == "divergent__"]))
    }))
  }))
}
susp <- function(d) d %>% filter(!str_starts(coalesce(definition, ""), fixed("clinically suspected, not biochemically confirmed:")))
H <- bind_rows(run(harm_main, "main"),
               run(susp(harm_main), "without 'clinically suspected, not biochemically confirmed' rows"),
               run(harm_sov1, "S-OV1 (overlap sets: alternative report)"),
               run(harm_sov2, "S-OV2 (possible partial overlaps left out)"))
pct <- function(x, d = 2) ifelse(is.na(x), "", formatC(100 * x, format = "f", digits = d))
H_out <- H %>% mutate(stratum = factor(stratum, levels = STRATA), pooled = k >= 3,
                      `posterior median %` = ifelse(pooled, pct(median), ""), `95% CrI` = ifelse(pooled, paste0(pct(cri_lo), "–", pct(cri_hi)), ""),
                      `crude % (exact 95% CI)` = paste0(pct(crude), " (", pct(crude_lo), "–", pct(crude_hi), ")"),
                      note = ifelse(pooled, "", "fewer than 3 cohorts: tabulated (§7.1)")) %>% arrange(analysis != "main", analysis, outcome, stratum)
write.csv(H_out, file.path(od, "harms_by_stratum_all_analyses.csv"), row.names = FALSE)
print(as.data.frame(H_out %>% filter(analysis == "main") %>% select(outcome, stratum, k, events, n, zero_event_cohorts, `posterior median %`, `95% CrI`, `crude % (exact 95% CI)`, max_rhat, divergences)))
# tabulated: harms attributed to replacement, other harms, and the mixed-indication cohorts
tabd <- one_row(harm_main) %>% filter(!(outcome %in% names(OUTC)) | stratum == "UNASSIGNABLE") %>%
  select(cohort_id, study_id, stratum, outcome, definition, events, n, timing_months)
write.csv(tabd, file.path(od, "harms_tabulated_other_and_unassignable.csv"), row.names = FALSE)
save(H, file = file.path(od, "harms.RData"))
