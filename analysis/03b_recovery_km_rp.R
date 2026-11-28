# 03b_recovery_km_rp.R — protocol §7.3: individual patient data reconstructed from the published Kaplan–Meier curves
# (Guyot et al. 2012; R package IPDfromKM) and a one-stage flexible parametric (Royston–Parmar) survival model with a log-normal
# cohort random effect (rstpm2), fitted by stratum. The event is recovery (cessation of replacement or normal stimulated
# cortisol, §3.3); the survival function is the proportion not yet recovered (still on replacement).
# Cohort random effect: gamma frailty (rstpm2's default; mean 1, variance theta) in the main model, because the log-normal frailty
# did not converge for CS ("initial value in 'vmmin' is not finite"); log-normal frailty where it converges, and 2 or 4 spline
# degrees of freedom instead of 3, are sensitivity analyses. "Typical cohort" = conditional on frailty 1 (gamma) or 0 (log-normal).
# Inputs (analysis/km/, 25 Nov 2026):
#  - km_curves_metadata.csv: one row per published curve (cohort, stratum, n, number at risk, total events, source);
#  - digitised/<curve_id>.csv: the traced curve (months, survival), from km/digitise_km_1125.py run on the full texts;
#  - digitised/<curve_id>_IPD_exact.csv: curves with few steps, reconstructed exactly by hand (step heights, n, censoring marks);
#  - km_curves_status.csv: every curve listed at extraction, used or not, with the reason.
# Two cohorts are made of two published curves (Aggarwal_2026: DST <= 5 and > 5; Hurtado_2018: moderate and severe CS).
# Pooled only where a stratum has >= 3 cohorts (§7.1); otherwise the reconstructed Kaplan–Meier estimate is tabulated.
suppressPackageStartupMessages({library(IPDfromKM); library(rstpm2); library(survival); library(dplyr); library(tidyr); library(stringr); library(ggplot2)})
set.seed(20261125)
load("output/data.RData")
od <- "output/recovery_km"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
meta <- read.csv("km/km_curves_metadata.csv", stringsAsFactors = FALSE, check.names = FALSE)
num <- function(s) if (is.na(s) || s == "") NULL else as.numeric(strsplit(as.character(s), ";")[[1]])
km_at <- function(fit, tt) { s <- summary(fit, times = tt, extend = TRUE)$surv; s }
km_median <- function(fit) { m <- summary(fit)$table["median"]; unname(m) }

# ---------------------------------------------------------------- reconstruct the individual patient data
ipd <- list(); chk <- list()
for (i in seq_len(nrow(meta))) {
  m <- meta[i, ]
  ex <- file.path("km/digitised", paste0(m$curve_id, "_IPD_exact.csv"))
  if (file.exists(ex)) {
    d <- read.csv(ex); method <- "exact"; dig <- NULL
  } else {
    dig <- read.csv(file.path("km/digitised", paste0(m$curve_id, ".csv")))
    prep <- suppressWarnings(preprocess(dat = dig, trisk = num(m$trisk), nrisk = num(m$nrisk), totalpts = m$n, maxy = 1))
    te <- if (is.na(m$total_events) || m$total_events == "") NULL else as.numeric(m$total_events)
    res <- suppressWarnings(getIPD(prep = prep, armID = 1, tot.events = te))
    d <- data.frame(time = res$IPD$time, event = res$IPD$status); method <- "IPDfromKM"
  }
  d$time <- pmax(d$time, 0.01)                         # events at time 0 (recovered at discharge) enter just after 0
  d <- d %>% mutate(curve_id = m$curve_id, cohort_id = m$cohort_id, stratum = m$stratum)
  ipd[[i]] <- d
  f <- survfit(Surv(time, event) ~ 1, data = d)
  dev <- if (is.null(dig)) NA else {
    g <- dig$time[dig$time <= max(d$time)]
    max(abs(km_at(f, g) - approx(dig$time, dig$surv, xout = g, method = "constant", f = 0, rule = 2)$y))
  }
  chk[[i]] <- tibble(curve_id = m$curve_id, cohort_id = m$cohort_id, stratum = m$stratum, method, n = nrow(d), events = sum(d$event),
                     n_metadata = m$n, max_abs_diff_vs_digitised = dev, km_median = km_median(f),
                     published_km_median = suppressWarnings(as.numeric(m$published_km_median)),
                     S3 = km_at(f, 3), S6 = km_at(f, 6), S12 = km_at(f, 12), S24 = km_at(f, 24))
}
IPD <- bind_rows(ipd); CHK <- bind_rows(chk)
write.csv(IPD, file.path(od, "ipd_reconstructed.csv"), row.names = FALSE)
write.csv(CHK, file.path(od, "km_reconstruction_check.csv"), row.names = FALSE)
print(as.data.frame(CHK %>% mutate(across(where(is.double), ~ round(.x, 3)))), right = FALSE)

# ---------------------------------------------------------------- data sets
ov <- rec_main %>% filter(is.na(subgroup)) %>% group_by(cohort_id) %>% summarise(lock_overlap = paste(unique(na.omit(lock_overlap)), collapse = "; "), .groups = "drop")
coh <- IPD %>% distinct(cohort_id, stratum) %>% left_join(ov, by = "cohort_id") %>%
  mutate(left_out_SOV2 = str_detect(coalesce(lock_overlap, ""), "left out in S-OV2"))
sets <- list("main" = IPD,
             "S-OV2 (possible partial overlaps left out)" = IPD %>% filter(!cohort_id %in% coh$cohort_id[coh$left_out_SOV2]),
             "excluding Ahn_2021 (claims data; 71% of the CS patients)" = IPD %>% filter(cohort_id != "Ahn_2021_CS"))

# ---------------------------------------------------------------- one-stage Royston–Parmar model by stratum
TT <- c(3, 6, 12, 24); grid <- seq(0.1, 60, by = 0.05)
fit_rp <- function(d, df, rd) tryCatch(stpm2(Surv(time, event) ~ 1, data = d, df = df, cluster = cohort_id, RandDist = rd),
                                       error = function(e) e)
med_from <- function(est, lo, hi) {
  cr <- function(s) { i <- which(s <= 0.5)[1]; if (is.na(i)) NA else grid[i] }
  c(median = cr(est), lo = cr(lo), hi = cr(hi))        # the CI of the median from where the CI band crosses 0.5
}
res <- list(); curves <- list()
specs <- list(c(3, "Gamma"), c(2, "Gamma"), c(4, "Gamma"), c(3, "LogN"))
for (s in names(sets)) for (st in c("MACS", "CS", "PA")) for (sp in specs) {
  df <- as.numeric(sp[1]); rd <- sp[2]
  if (s != "main" && !(df == 3 && rd == "Gamma")) next
  d <- sets[[s]] %>% filter(stratum == st)
  k <- n_distinct(d$cohort_id)
  if (k < 3) {
    if (df == 3 && rd == "Gamma" && s == "main" && k > 0) {
      f <- survfit(Surv(time, event) ~ 1, data = d)
      res[[length(res) + 1]] <- tibble(analysis = s, stratum = st, df = NA, frailty = NA, cohorts = k, patients = nrow(d), events = sum(d$event),
                                       estimate = "reconstructed Kaplan–Meier (fewer than 3 cohorts: tabulated, §7.1)",
                                       median = km_median(f), median_lo = NA, median_hi = NA,
                                       S3 = km_at(f, 3), S6 = km_at(f, 6), S12 = km_at(f, 12), S24 = km_at(f, 24), theta = NA, note = "")
    }
    next
  }
  f <- fit_rp(d, df, rd)
  if (inherits(f, "error")) { res[[length(res) + 1]] <- tibble(analysis = s, stratum = st, df = df, frailty = rd, cohorts = k, patients = nrow(d), events = sum(d$event), note = paste("did not converge:", conditionMessage(f))); next }
  nd <- data.frame(time = grid)
  for (type in c("surv", "margsurv")) {
    p <- predict(f, newdata = nd, type = type, se.fit = TRUE)
    mm <- med_from(p$Estimate, p$lower, p$upper)
    pt <- predict(f, newdata = data.frame(time = TT), type = type, se.fit = TRUE)
    lab <- if (type == "surv") "typical cohort" else "marginal (averaged over cohorts)"
    res[[length(res) + 1]] <- tibble(analysis = s, stratum = st, df = df, frailty = rd, cohorts = k, patients = nrow(d), events = sum(d$event),
                                     estimate = lab, median = mm[["median"]], median_lo = mm[["lo"]], median_hi = mm[["hi"]],
                                     S3 = pt$Estimate[1], S6 = pt$Estimate[2], S12 = pt$Estimate[3], S24 = pt$Estimate[4],
                                     S3_lo = pt$lower[1], S3_hi = pt$upper[1], S6_lo = pt$lower[2], S6_hi = pt$upper[2],
                                     S12_lo = pt$lower[3], S12_hi = pt$upper[3], S24_lo = pt$lower[4], S24_hi = pt$upper[4],
                                     theta = exp(coef(f)[["logtheta"]]), note = "")
    if (s == "main" && df == 3 && rd == "Gamma") curves[[length(curves) + 1]] <- tibble(stratum = st, estimate = lab, time = grid, S = p$Estimate, lo = p$lower, hi = p$upper)
  }
}
R <- bind_rows(res)
fmt <- function(e, l, h, d = 1) ifelse(is.na(e), "", ifelse(is.na(l), sprintf(paste0("%.", d, "f"), e), sprintf(paste0("%.", d, "f (%.", d, "f–%.", d, "f)"), e, l, h)))
R_out <- R %>% mutate(`median months (95% CI)` = fmt(median, median_lo, median_hi),
                      `not recovered at 3 months, %` = fmt(100 * S3, 100 * S3_lo, 100 * S3_hi),
                      `at 6 months, %` = fmt(100 * S6, 100 * S6_lo, 100 * S6_hi),
                      `at 12 months, %` = fmt(100 * S12, 100 * S12_lo, 100 * S12_hi),
                      `at 24 months, %` = fmt(100 * S24, 100 * S24_lo, 100 * S24_hi))
write.csv(R_out, file.path(od, "rp_recovery_by_stratum.csv"), row.names = FALSE)
print(as.data.frame(R_out %>% select(analysis, stratum, df, frailty, cohorts, patients, events, estimate, `median months (95% CI)`, `not recovered at 3 months, %`,
                                     `at 6 months, %`, `at 12 months, %`, `at 24 months, %`, theta) %>% mutate(theta = round(theta, 2))), right = FALSE)

# ---------------------------------------------------------------- Figure 5b: reconstructed Kaplan–Meier curves and the pooled curve
kmc <- bind_rows(lapply(split(IPD, IPD$cohort_id), function(d) {
  f <- survfit(Surv(time, event) ~ 1, data = d)
  tibble(cohort_id = d$cohort_id[1], stratum = d$stratum[1], time = c(0, f$time), S = c(1, f$surv))
}))
cv <- bind_rows(curves) %>% filter(estimate == "typical cohort")
g <- ggplot() + geom_step(data = kmc %>% filter(stratum %in% c("MACS", "CS", "PA")), aes(time, S, group = cohort_id), colour = "grey55", linewidth = 0.3) +
  geom_ribbon(data = cv, aes(time, ymin = lo, ymax = hi), fill = "#1f4e79", alpha = 0.18) +
  geom_line(data = cv, aes(time, S), colour = "#1f4e79", linewidth = 0.9) +
  facet_wrap(~ factor(stratum, levels = c("MACS", "CS", "PA"))) + coord_cartesian(xlim = c(0, 48)) +
  scale_y_continuous(labels = scales::percent, limits = c(0, 1)) + scale_x_continuous(breaks = seq(0, 48, 12)) +
  labs(x = "Months after adrenalectomy", y = "Not yet recovered (still on replacement)",
       title = "Figure 5b. Recovery of the HPA axis by stratum",
       subtitle = "Grey: reconstructed Kaplan–Meier curve of each cohort. Blue: one-stage Royston–Parmar model, typical cohort, 95% CI (PA: one cohort, not pooled)") +
  theme_bw(base_size = 8)
ggsave(file.path(od, "figure5b_recovery_rp.png"), g, width = 9, height = 3.6, dpi = 200)
save(IPD, CHK, R, curves, file = file.path(od, "recovery_km_rp.RData"))
writeLines(capture.output(sessionInfo()), file.path(od, "sessionInfo_03b.txt"))
