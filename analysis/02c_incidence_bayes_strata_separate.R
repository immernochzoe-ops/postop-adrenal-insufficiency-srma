# 02c_incidence_bayes_strata_separate.R — sensitivity analysis to 02b (added 25 Nov 2026; A4, accepted by CF on 25 Nov 2026).
# The registered model (02b) pools strata partially, so strata with few cohorts are pulled toward the across-strata mean of the same
# definition level (e.g. PA level 2 towards MACS, MACS level 3 towards the near-zero non-cortisol strata). This model keeps the
# registered priors and the cohort random effect but estimates each stratum separately (stratum as a fixed effect, Normal(0, 1.5) on
# each stratum's logit incidence; half-Normal(0, 1) on the between-cohort SD). Main data set only.
suppressPackageStartupMessages({library(brms); library(posterior); library(dplyr); library(stringr)})
load("output/data.RData")
set.seed(20261125)   # for the prediction-interval draws (reproducible to the last digit)
od <- "output/incidence"
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
LEVELS <- c(`1` = "Level 1: stimulation test", `2` = "Level 2: morning cortisol below a threshold", `3` = "Level 3: replacement beyond POD7")
pri <- c(prior(normal(0, 1.5), class = b), prior(normal(0, 1), class = sd))
compiled <- NULL
res <- bind_rows(lapply(c("1", "2", "3"), function(lv) {
  d <- inc_main %>% filter(as.character(definition_level) == lv, stratum %in% STRATA) %>%
    transmute(ai_events, n_ascertainable, stratum = factor(stratum), cohort_id)
  f <- if (is.null(compiled)) brm(ai_events | trials(n_ascertainable) ~ 0 + stratum + (1 | cohort_id), data = d, family = binomial(), prior = pri,
                                  chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
       else update(compiled, newdata = d, chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
  if (is.null(compiled)) compiled <<- f
  dr <- as_draws_df(f); sdc <- dr$sd_cohort_id__Intercept
  dg <- summarise_draws(f, "rhat", "ess_bulk"); np <- nuts_params(f)
  bind_rows(lapply(levels(d$stratum), function(s) {
    eta <- dr[[paste0("b_stratum", s)]]; typ <- plogis(eta); newc <- plogis(eta + rnorm(length(eta), 0, sdc))
    ds <- d %>% filter(stratum == s)
    tibble(level = LEVELS[lv], stratum = s, k = nrow(ds), events = sum(ds$ai_events), n = sum(ds$n_ascertainable),
           median = median(typ), cri_lo = quantile(typ, .025), cri_hi = quantile(typ, .975), pi_lo = quantile(newc, .025), pi_hi = quantile(newc, .975),
           max_rhat = max(dg$rhat, na.rm = TRUE), divergences = sum(np$Value[np$Parameter == "divergent__"]))
  }))
}))
fmt <- function(x) sprintf("%.1f", 100 * x)
out <- res %>% mutate(pooled = k >= 3, `posterior median %` = ifelse(pooled, fmt(median), ""),
                      `95% CrI` = ifelse(pooled, paste0(fmt(cri_lo), "–", fmt(cri_hi)), ""), `95% PI` = ifelse(pooled, paste0(fmt(pi_lo), "–", fmt(pi_hi)), ""),
                      analysis = "strata estimated separately (no partial pooling across strata; A4)") %>%
  arrange(factor(stratum, levels = STRATA), level)
write.csv(out, file.path(od, "table2_incidence_bayes_strata_separate.csv"), row.names = FALSE)
print(as.data.frame(out %>% select(stratum, level, k, events, n, `posterior median %`, `95% CrI`, `95% PI`, max_rhat, divergences)))
