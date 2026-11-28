# 02b_incidence_bayes.R — protocol §7.2 primary estimation: Bayesian hierarchical random-intercept logistic model of postoperative
# AI incidence, one model per definition level (v1.4), cohorts within strata, strata within the review, partial pooling across
# strata. Priors as registered: Normal(0, 1.5) on the logit intercept, half-Normal(0, 1) on the between-cohort SD and on the
# between-stratum SD. Output per stratum: posterior median incidence, 95% CrI, 95% prediction interval for a new cohort.
# Pooled estimates are reported where the stratum has >= 3 cohorts at that level (§7.1); strata with fewer are tabulated.
# Also: the exploratory combined estimate for the non-cortisol strata (PA, PHEO, NFA; §7.2 v1.4), the comparison with the
# frequentist GLMM (02_incidence_glmm.R) and the sensitivity data sets. Reads output/data.RData.
suppressPackageStartupMessages({library(brms); library(dplyr); library(tidyr); library(stringr); library(posterior)})
load("output/data.RData")
od <- "output/incidence"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
set.seed(20261125)
options(mc.cores = max(1, min(4, parallel::detectCores())))
ITER <- as.integer(Sys.getenv("POSTOP_ITER", "4000")); CHAINS <- 4
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
LEVELS <- c(`1` = "Level 1: stimulation test", `2` = "Level 2: morning cortisol below a threshold", `3` = "Level 3: replacement beyond POD7")
pri <- c(prior(normal(0, 1.5), class = Intercept), prior(normal(0, 1), class = sd))   # sd has a lower bound of 0: half-Normal(0, 1)

compiled <- NULL
fit_level <- function(d) {
  d <- d %>% transmute(ai_events, n_ascertainable, stratum = as.character(stratum), cohort_id, study_id)
  f <- if (is.null(compiled)) {
    brm(ai_events | trials(n_ascertainable) ~ 1 + (1 | stratum) + (1 | stratum:cohort_id), data = d, family = binomial(),
        prior = pri, chains = CHAINS, iter = ITER, warmup = ITER / 2, seed = 20261125, refresh = 0,
        control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
  } else update(compiled, newdata = d, chains = CHAINS, iter = ITER, warmup = ITER / 2, seed = 20261125, refresh = 0,
                control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
  if (is.null(compiled)) compiled <<- f
  f
}
summ_level <- function(f, d) {
  dr <- as_draws_df(f)
  b0 <- dr$b_Intercept; sd_s <- dr$`sd_stratum__Intercept`; sd_c <- dr$`sd_stratum:cohort_id__Intercept`
  inv <- plogis
  out <- lapply(sort(unique(as.character(d$stratum))), function(s) {
    u <- dr[[sprintf("r_stratum[%s,Intercept]", s)]]
    typ <- inv(b0 + u)                                  # typical cohort of the stratum
    newc <- inv(b0 + u + rnorm(length(b0), 0, sd_c))    # a new cohort of the stratum
    ds <- d %>% filter(stratum == s)
    tibble(stratum = s, k = nrow(ds), events = sum(ds$ai_events), n = sum(ds$n_ascertainable),
           median = median(typ), cri_lo = quantile(typ, 0.025), cri_hi = quantile(typ, 0.975),
           pi_lo = quantile(newc, 0.025), pi_hi = quantile(newc, 0.975))
  })
  dg <- summarise_draws(f, "rhat", "ess_bulk", "ess_tail")
  np <- nuts_params(f)
  bind_rows(out) %>% mutate(sd_between_cohort = median(sd_c), sd_between_stratum = median(sd_s),
                            max_rhat = max(dg$rhat, na.rm = TRUE), min_ess_bulk = min(dg$ess_bulk, na.rm = TRUE),
                            min_ess_tail = min(dg$ess_tail, na.rm = TRUE), divergences = sum(np$Value[np$Parameter == "divergent__"]))
}
run_set <- function(dat, label) {
  bind_rows(lapply(c("1", "2", "3"), function(lv) {
    d <- dat %>% filter(as.character(definition_level) == lv, stratum %in% STRATA)
    if (n_distinct(d$stratum) < 1 || nrow(d) < 2) return(NULL)
    f <- fit_level(d)
    summ_level(f, d) %>% mutate(level = lv, analysis = label, .before = 1)
  }))
}

main <- inc_main
res <- run_set(main, "main")
# exploratory combined non-cortisol estimate (PA, PHEO, NFA): the population-level incidence of a model restricted to them
nc <- bind_rows(lapply(c("1", "2", "3"), function(lv) {
  d <- main %>% filter(as.character(definition_level) == lv, stratum %in% c("PA", "PHEO", "NFA"))
  if (nrow(d) < 3) return(NULL)
  f <- fit_level(d); dr <- as_draws_df(f)
  pop <- plogis(dr$b_Intercept)
  tibble(level = lv, analysis = "main", stratum = "non-cortisol (PA, PHEO, NFA; exploratory)", k = nrow(d), events = sum(d$ai_events),
         n = sum(d$n_ascertainable), median = median(pop), cri_lo = quantile(pop, 0.025), cri_hi = quantile(pop, 0.975),
         pi_lo = NA, pi_hi = NA)
}))
# sensitivity data sets (as in 02_incidence_glmm.R)
add_flags <- function(d) d %>% left_join(rob %>% select(cohort_id, hoy_overall), by = "cohort_id") %>%
  left_join(study %>% select(study_id, language), by = "study_id") %>%
  mutate(english = str_detect(coalesce(language, ""), "^(English|en\\b)|parallel full text"), prospective = design %in% c("Prospective cohort", "RCT"))
mf <- add_flags(main)
sens <- list(
  "S-OV1 (overlap sets: alternative report)" = inc_sov1,
  "S-OV2 (possible partial overlaps left out)" = inc_sov2,
  "other threshold of the two cohorts with two level-2 rows (A1)" = bind_rows(main %>% anti_join(inc_thr_alt %>% select(cohort_id, definition_level), by = c("cohort_id", "definition_level")), inc_thr_alt),
  "total adrenalectomy only (§7.8, v1.2)" = mf %>% filter(surgery_type == "total"),
  "excluding universal cover with withdrawal testing (UW)" = mf %>% filter(policy != "UW"),
  "prospective cohorts and RCTs only" = mf %>% filter(prospective),
  "published 2016 onward" = mf %>% filter(year >= 2016),
  "English-language reports only" = mf %>% filter(english),
  "excluding high risk of bias (Hoy overall)" = mf %>% filter(coalesce(hoy_overall, "high") != "high"))
if (Sys.getenv("POSTOP_SENS", "1") == "1") res <- bind_rows(res, bind_rows(lapply(names(sens), function(s) run_set(sens[[s]], s))))

fmt <- function(x) ifelse(is.na(x), "", sprintf("%.1f", 100 * x))
out <- bind_rows(res, nc) %>%
  mutate(pooled = k >= 3 | str_starts(stratum, "non-cortisol"),
         `posterior median %` = ifelse(pooled, fmt(median), ""),
         `95% CrI` = ifelse(pooled, paste0(fmt(cri_lo), "–", fmt(cri_hi)), ""),
         `95% PI` = ifelse(pooled & !is.na(pi_lo), paste0(fmt(pi_lo), "–", fmt(pi_hi)), ""),
         note = ifelse(pooled, "", "fewer than 3 cohorts at this level: tabulated (§7.1); the stratum is in the model for partial pooling"),
         level = LEVELS[level])
write.csv(out, file.path(od, "table2_incidence_bayes_all_analyses.csv"), row.names = FALSE)
load(file.path(od, "incidence_glmm.RData"))   # tab (GLMM)
cmp <- out %>% filter(analysis == "main", !str_starts(stratum, "non-cortisol")) %>%
  select(stratum, level, k, events, n, `posterior median %`, `95% CrI`, `95% PI`, max_rhat, min_ess_bulk, divergences, note) %>%
  left_join(tab %>% filter(analysis == "main") %>% transmute(stratum = as.character(stratum), level = LEVELS[as.character(level)],
                                                             `GLMM %` = fmt(est), `GLMM 95% CI` = ifelse(is.na(lo), "", paste0(fmt(lo), "–", fmt(hi))),
                                                             `crude % (exact 95% CI)` = paste0(fmt(crude), " (", fmt(crude_lo), "–", fmt(crude_hi), ")")),
            by = c("stratum", "level")) %>%
  arrange(factor(stratum, levels = STRATA), level)
write.csv(cmp, file.path(od, "table2_incidence_main_bayes_vs_glmm.csv"), row.names = FALSE)
print(as.data.frame(cmp %>% select(stratum, level, k, events, n, `posterior median %`, `95% CrI`, `95% PI`, `GLMM %`, `GLMM 95% CI`, max_rhat, divergences)))
print(as.data.frame(nc %>% mutate(across(c(median, cri_lo, cri_hi), ~ round(100 * .x, 1)))))
writeLines(capture.output(sessionInfo()), file.path(od, "sessionInfo_02b.txt"))
