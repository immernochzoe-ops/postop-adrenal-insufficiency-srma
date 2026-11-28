# 02d_incidence_sens_composite.R — protocol §7.8 (v1.3): sensitivity analysis adding incidence rows with composite or non-morning
# basal definitions. Such rows meet no single level, so the comparison is made on "AI by any reported definition", by stratum:
#  (i)  main rows only: one row per cohort, the highest definition level the cohort has (1 > 2 > 3);
#  (ii) adding, for cohorts without a pooled row, their composite or non-morning basal row (rows not pooled only for that reason;
#       subsets, strata < 10, denominators selected on the outcome, PBMAH/PPNAD, duplicates and UN/U policies stay out). A cohort
#       whose parent or subset already has a row is not added (D22: a parent and its subsets are never pooled together).
# Bayesian model as in 02b (registered priors, cohorts within strata, partial pooling), GLMM and exact counts alongside.
suppressPackageStartupMessages({library(brms); library(posterior); library(metafor); library(dplyr); library(stringr)})
load("output/data.RData")
od <- "output/incidence"
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
pri <- c(prior(normal(0, 1.5), class = Intercept), prior(normal(0, 1), class = sd))
main_any <- inc_main %>% arrange(cohort_id, definition_level) %>% distinct(cohort_id, .keep_all = TRUE) %>% mutate(source = paste("level", definition_level))
family <- function(ids) unique(c(ids, na.omit(cohort$parent_cohort_id[cohort$cohort_id %in% ids]), cohort$cohort_id[cohort$parent_cohort_id %in% ids]))
extra <- incidence %>% mutate(.r = tolower(coalesce(pool_reason, ""))) %>%
  filter(pool == "no", stratum %in% STRATA, policy %in% c("N", "S", "UW"), is.na(eligibility_pending) | eligibility_pending != "yes",
         composite %in% "yes" | str_detect(.r, "^composite|sampling (day and )?time.{0,20}not stated|not a morning"),
         !str_detect(.r, "subset of parent|parent of subsets|stratum < 10|stratum under 10|selected on outcome|selected tested subset|pbmah|ppnad|duplicate or overlapping|policy un or u"),
         !str_detect(coalesce(lock_overlap, ""), "alt \\(S-OV1\\)|\\bOV\\d+ out\\b"),
         !cohort_id %in% family(main_any$cohort_id), !is.na(ai_events), !is.na(n_ascertainable)) %>%
  arrange(cohort_id, row_id) %>% distinct(cohort_id, .keep_all = TRUE) %>% mutate(source = "composite or non-morning basal")
stopifnot(!any(cohort$parent_cohort_id[match(extra$cohort_id, cohort$cohort_id)] %in% extra$cohort_id))   # no parent-subset pair among the added rows
write.csv(extra %>% select(cohort_id, study_id, stratum, test, threshold_value, threshold_unit, timing_group, ai_events, n_ascertainable, composite, pool_reason),
          file.path(od, "sens_composite_rows_added.csv"), row.names = FALSE)
sets <- list("any definition, main rows only" = main_any, "any definition, adding composite / non-morning basal rows (§7.8 v1.3)" = bind_rows(main_any, extra))
compiled <- NULL
res <- bind_rows(lapply(names(sets), function(s) {
  d <- sets[[s]] %>% transmute(ai_events, n_ascertainable, stratum, cohort_id, study_id)
  f <- if (is.null(compiled)) brm(ai_events | trials(n_ascertainable) ~ 1 + (1 | stratum) + (1 | stratum:cohort_id), data = d, family = binomial(), prior = pri,
                                  chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
       else update(compiled, newdata = d, chains = 4, iter = 4000, seed = 20261125, refresh = 0, control = list(adapt_delta = 0.99, max_treedepth = 12), silent = 2)
  if (is.null(compiled)) compiled <<- f
  dr <- as_draws_df(f); b0 <- dr$b_Intercept; dg <- summarise_draws(f, "rhat"); np <- nuts_params(f)
  bind_rows(lapply(sort(unique(d$stratum)), function(st) {
    ds <- d %>% filter(stratum == st); typ <- plogis(b0 + dr[[sprintf("r_stratum[%s,Intercept]", st)]])
    ci <- binom.test(sum(ds$ai_events), sum(ds$n_ascertainable))$conf.int
    g <- if (nrow(ds) >= 3 && sum(ds$ai_events) > 0) tryCatch(predict(suppressWarnings(rma.glmm(measure = "PLO", xi = ai_events, ni = n_ascertainable, data = ds, method = "ML")), transf = transf.ilogit), error = function(e) NULL) else NULL
    tibble(analysis = s, stratum = st, k = nrow(ds), events = sum(ds$ai_events), n = sum(ds$n_ascertainable),
           bayes = median(typ), bayes_lo = quantile(typ, .025), bayes_hi = quantile(typ, .975),
           glmm = if (is.null(g)) NA else g$pred, glmm_lo = if (is.null(g)) NA else g$ci.lb, glmm_hi = if (is.null(g)) NA else g$ci.ub,
           crude = sum(ds$ai_events) / sum(ds$n_ascertainable), crude_lo = ci[1], crude_hi = ci[2],
           max_rhat = max(dg$rhat, na.rm = TRUE), divergences = sum(np$Value[np$Parameter == "divergent__"]))
  }))
}))
fmt <- function(x) ifelse(is.na(x), "", sprintf("%.1f", 100 * x))
out <- res %>% mutate(stratum = factor(stratum, levels = STRATA), pooled = k >= 3,
                      `Bayes %` = ifelse(pooled, paste0(fmt(bayes), " (", fmt(bayes_lo), "–", fmt(bayes_hi), ")"), ""),
                      `GLMM %` = ifelse(pooled & !is.na(glmm), paste0(fmt(glmm), " (", fmt(glmm_lo), "–", fmt(glmm_hi), ")"), ""),
                      `crude %` = paste0(fmt(crude), " (", fmt(crude_lo), "–", fmt(crude_hi), ")")) %>% arrange(stratum, analysis)
write.csv(out, file.path(od, "table_sens_composite_any_definition.csv"), row.names = FALSE)
message(sprintf("composite / non-morning rows added: %d cohorts", nrow(extra)))
print(as.data.frame(out %>% select(stratum, analysis, k, events, n, `Bayes %`, `GLMM %`, `crude %`, max_rhat, divergences)), right = FALSE)
