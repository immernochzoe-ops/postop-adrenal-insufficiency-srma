# 08_bias_grade.R — protocol §7.8: risk-of-bias summary, funnel plots and Egger's test where >= 10 cohorts, and a DRAFT GRADE
# profile (prevalence/prognosis adaptation) for every pooled stratum-level incidence and recovery estimate, with adrenal crisis added.
# The GRADE judgements follow explicit rules (A11, accepted by CF 25 Nov 2026 21:33) and are a draft for CF, GD and NL; they are not
# final. Risk of bias (26 Nov 2026): the ratings of GD and NL for the cohorts in pooled analyses, disagreements resolved as CF decided
# (01_load_and_check.R); Claude's suggestions for the other cohorts.
#
# A11 rules. Evidence from cohorts starts at HIGH (GRADE for prevalence and overall prognosis). Decision thresholds ("zones"):
# incidence of AI and patients not recovered 10 % and 50 %; adrenal crisis 1 % and 5 %; median recovery 3 and 12 months.
#  - Risk of bias: -1 if >= 50 % of the patients come from cohorts rated high on the Hoy tool (no cohort is rated low).
#  - Inconsistency (observed, not the prediction interval, which is prior-dominated when cohorts are few or events rare): -1 if two
#    cohorts have point estimates in different zones and non-overlapping 95 % CIs; -2 if such a pair is two zones apart. A point
#    estimate exactly on a threshold belongs to the zone above it.
#  - Imprecision: -1 if the pooled 95 % CrI/CI crosses one threshold; -2 if it crosses both. An interval crosses a threshold only if
#    the threshold lies strictly inside it (a limit equal to the threshold does not cross).
#  - Indirectness: -1 for incidence by replacement beyond POD7 (level 3), the lowest AI definition of the protocol's hierarchy, which
#    measures AI through treatment decisions. None for recovery: §3.3 accepts normal stimulated cortisol and cessation of replacement
#    alike (no hierarchy; A2 only orders them where a cohort has both). None for adrenal crisis.
#  - Publication bias: assessed only with >= 10 cohorts and fewer than half of them at 0 % or 100 %; -1 if Egger's p < 0.10 and
#    Peters' p < 0.10 (Egger's test alone is biased for logit proportions); otherwise "not assessable" or "undetected", no downgrade.
#  - No upgrading. Certainty = high minus the downgrades, floor very low.
#  - A11.1 (proposed by GD in his check of 26 Nov 2026; NOT ADOPTED, CF 26 Nov 2026 10:09 "不加"; kept as the switch A11_1 below, set to
#    FALSE): Royston–Parmar estimates fitted to individual data reconstructed from published Kaplan–Meier curves are capped at moderate
#    when fewer than 10 cohorts contribute (reconstruction error, between-cohort heterogeneity and the selection of cohorts with a
#    published curve). The cap does not apply to the pooled published medians.
# Not graded: estimates from < 3 cohorts (tabulated, §7.1) and the DTA decision thresholds, which are not estimated (§7.6 v1.4); Deeks'
# test is not applicable (one DTA study).
# 28 Nov 2026: sensitivity analysis of the pooled CS published median with Ahn 2021 at the median of its curve (CF 08:39 "Ahn 按建议";
# output/bias_grade/sensitivity_A12_CS_Ahn_curve_median.csv, for the footnote of Table S11).
# Revised 26 Nov 2026 after GD's check (no A11 rule changed): the Royston–Parmar rows give the model's cohorts and patients and judge
# risk of bias on all of them (inconsistency on the cohorts with a Kaplan–Meier estimate at that time, as the note says); the
# boundary conventions above are written out; notes where the certainty depends on the estimator or the model specification, and
# the margins of the two rows GD found closest to the rules' limits.
suppressPackageStartupMessages({library(metafor); library(dplyr); library(tidyr); library(stringr); library(ggplot2)})
load("output/data.RData")
load("output/recovery/recovery.RData")   # from 03: rec1, long, med_sets (rows as pooled), B and B_sens (Bayesian proportions), P, M
od <- "output/bias_grade"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
hoy <- rob %>% select(cohort_id, hoy_overall)
CUTS <- list(incidence = c(0.10, 0.50), `not recovered` = c(0.10, 0.50), `adrenal crisis` = c(0.01, 0.05), `median months` = c(3, 12))
LEV <- c("very low", "low", "moderate", "high")
A11_1 <- FALSE   # A11.1 not adopted (CF, 26 Nov 2026 10:09); TRUE would cap those rows at moderate as GD proposed

# ---------------------------------------------------------------- cohort-level data behind each pooled estimate (as in 02b, 03, 10)
cp <- function(x, n) { m <- t(mapply(function(a, b) binom.test(a, b)$conf.int, x, n)); list(lo = m[, 1], hi = m[, 2]) }
inc_c <- inc_main %>% transmute(outcome = "incidence", stratum, cell = paste("level", definition_level), cohort_id, x = ai_events, n = n_ascertainable,
                                construct = NA_character_)
rec_c <- long %>% left_join(rec1 %>% select(cohort_id, construct), by = "cohort_id") %>%     # long: 03's rows for the proportions (D22 applied)
  transmute(outcome = "not recovered", stratum, cell = paste(month, "months"), cohort_id, x = n_ai - x, n = n_ai, construct)
one_row <- function(d) d %>% filter(!is.na(events), !is.na(n), n > 0) %>% arrange(cohort_id, outcome, desc(n), desc(timing_months)) %>%
  distinct(cohort_id, outcome, .keep_all = TRUE)
harm_c <- one_row(harm_main) %>% filter(stratum %in% STRATA, outcome %in% c("adrenal_crisis", "symptomatic_AI")) %>%
  transmute(outcome = recode(outcome, adrenal_crisis = "adrenal crisis", symptomatic_AI = "symptomatic AI"), stratum, cell = "", cohort_id,
            x = events, n, construct = NA_character_)
props <- bind_rows(inc_c, rec_c, harm_c) %>% mutate(p = x / n, lo = cp(x, n)$lo, hi = cp(x, n)$hi)
meds <- bind_rows(lapply(names(med_sets), function(s) med_sets[[s]] %>%                    # med_sets: 03's rows for the medians (D22 applied)
  transmute(set = s, stratum, cohort_id, yi, sei, n = n_ai, construct))) %>% mutate(p = exp(yi), lo = exp(yi - 1.96 * sei), hi = exp(yi + 1.96 * sei))
# the cohort-level data must match the pooled tables
chk_rec <- props %>% filter(outcome == "not recovered") %>% group_by(stratum, month = as.integer(str_extract(cell, "\\d+"))) %>%
  summarise(k = n(), recovered = sum(n - x), .groups = "drop") %>% inner_join(B %>% select(stratum, month, k_B = k, rec_B = recovered), by = c("stratum", "month"))
stopifnot(nrow(chk_rec) == nrow(B), all(chk_rec$k == chk_rec$k_B), all(chk_rec$recovered == chk_rec$rec_B))
chk_med <- meds %>% count(set, stratum) %>% inner_join(M %>% select(set = analysis, stratum, k), by = c("set", "stratum"))
stopifnot(nrow(chk_med) == sum(M$analysis %in% names(med_sets)), all(chk_med$n == chk_med$k))

# ---------------------------------------------------------------- risk-of-bias summary (Hoy items) for the cohorts in the main analyses
items <- c(hoy_1_target_pop = "1 Target population represented", hoy_2_sampling = "2 Sampling frame", hoy_3_random = "3 Random or census selection",
           hoy_4_nonresponse = "4 Non-response bias", hoy_5_direct = "5 Data collected directly", hoy_6_case_def = "6 Acceptable case definition",
           hoy_7_instrument = "7 Valid and reliable instrument", hoy_8_same_mode = "8 Same mode of data collection",
           hoy_9_numerator_denominator = "9 Appropriate numerator and denominator", hoy_overall = "Overall")
sets <- list(incidence = unique(inc_c$cohort_id), recovery = unique(c(long$cohort_id, unlist(lapply(med_sets, `[[`, "cohort_id")))),
             harms = unique(harm_c$cohort_id))
rs <- bind_rows(lapply(names(sets), function(s) rob %>% filter(cohort_id %in% sets[[s]]) %>% select(cohort_id, all_of(names(items))) %>%
                         pivot_longer(-cohort_id, names_to = "item", values_to = "rating") %>% mutate(analysis = s))) %>%
  mutate(rating = factor(coalesce(rating, "unclear"), levels = c("low", "moderate", "unclear", "high")), item = factor(items[item], levels = rev(items)))
rob_tab <- rs %>% count(analysis, item, rating) %>% group_by(analysis, item) %>% mutate(pct = 100 * n / sum(n)) %>% ungroup()
write.csv(rob_tab, file.path(od, "rob_hoy_summary_by_item.csv"), row.names = FALSE)
# who rated the cohorts of each set (26 Nov 2026): GD and NL (human set) or Claude (suggestion); an assessor field that starts with
# "GD and NL" means the Hoy ratings are theirs (01 adds " | " and the tools left as Claude's suggestions, which are not Hoy here)
stopifnot(!any(str_starts(coalesce(rob$assessor, ""), "GD and NL") & str_detect(coalesce(rob$assessor, ""), fixed("| Hoy"))))
rob_who <-bind_rows(lapply(names(sets), function(s) rob %>% filter(cohort_id %in% sets[[s]]) %>%
  summarise(analysis = s, cohorts = n(), human = sum(str_starts(coalesce(assessor, ""), "GD and NL")),
            checked_GD = sum(!str_starts(coalesce(assessor, ""), "GD and NL") & str_detect(coalesce(assessor, ""), "checked by GD")),
            assessor_human = paste(unique(sub(" \\| .*$", "", assessor[str_starts(coalesce(assessor, ""), "GD and NL")])), collapse = " | "))))
stopifnot(all(rob_who$human + rob_who$checked_GD == rob_who$cohorts))   # 28 Nov 2026: every Hoy rating here is by GD and NL or checked by GD
write.csv(rob_who, file.path(od, "rob_assessor_by_set.csv"), row.names = FALSE)
g <- ggplot(rs, aes(y = item, fill = rating)) + geom_bar(position = "fill") + facet_wrap(~ analysis, labeller = labeller(analysis = function(a)
  sprintf("%s (%d cohorts)", a, sapply(a, function(x) length(sets[[x]]))))) +
  scale_x_continuous(labels = scales::percent, breaks = c(0, 0.5, 1), expand = expansion(mult = c(0, 0.04))) + scale_fill_manual(values = c(low = "#4d9221", moderate = "#e6c229", unclear = "#bdbdbd", high = "#c51b7d"), drop = FALSE) +
  labs(x = "Share of cohorts", y = NULL, fill = "Rating", title = "Risk of bias (Hoy tool) of the cohorts in the main analyses") + theme_bw(base_size = 8) +
  theme(panel.spacing = unit(1.6, "lines"))
ggsave(file.path(od, "figureS_rob_hoy_summary.png"), g, width = 9, height = 3.6, dpi = 200)

# ---------------------------------------------------------------- funnel plots and small-study tests (>= 10 cohorts)
# REML; if it does not converge (zero-heavy sets), a smaller step size, then the DerSimonian-Laird estimator
fit_re <- function(yi, vi, ni) {
  f <- tryCatch(rma(yi = yi, vi = vi, ni = ni, method = "REML"), error = function(e) NULL)
  if (is.null(f)) f <- tryCatch(rma(yi = yi, vi = vi, ni = ni, method = "REML", control = list(stepadj = 0.5, maxiter = 1000)), error = function(e) NULL)
  if (is.null(f)) f <- rma(yi = yi, vi = vi, ni = ni, method = "DL")
  f
}
pb_one <- function(f, label, boundary, xlab) {
  rt <- function(pred) {   # REML as the main fit; DerSimonian-Laird if the meta-regression does not converge
    r <- tryCatch(regtest(f, model = "rma", predictor = pred), error = function(e) NULL)
    if (is.null(r)) r <- tryCatch(regtest(rma(yi = f$yi, vi = f$vi, ni = f$ni, method = "DL"), model = "rma", predictor = pred), error = function(e) NULL)
    r
  }
  eg <- rt("sei"); pt <- rt("ninv")
  fn <- paste0("funnel_", gsub("[^A-Za-z0-9]+", "_", label), ".png")
  png(file.path(od, fn), 1400, 1200, res = 200); funnel(f, main = label, xlab = xlab); dev.off()
  tibble(set = label, k = f$k, tau2_method = f$method, boundary_cohorts = boundary, egger_z = if (is.null(eg)) NA else eg$zval, egger_p = if (is.null(eg)) NA else eg$pval,
         peters_p = if (is.null(pt)) NA else pt$pval, funnel_plot = fn,
         assessable = boundary / f$k < 0.5,
         note = ifelse(boundary / f$k < 0.5, "", "half or more of the cohorts at 0 % or 100 %: tests not interpretable"))
}
grp <- props %>% filter(!(outcome == "incidence" & is.na(stratum))) %>% group_by(outcome, stratum, cell) %>% filter(n() >= 10) %>% group_split()
E <- bind_rows(
  lapply(grp, function(d) {
    es <- escalc(measure = "PLO", xi = x, ni = n, data = d, add = 0.5, to = "only0")
    f <- fit_re(as.numeric(es$yi), es$vi, d$n)
    pb_one(f, str_squish(paste(d$outcome[1], d$stratum[1], d$cell[1])), sum(d$x == 0 | d$x == d$n), "logit proportion (0.5 added to cohorts at 0 %)")
  }),
  lapply(meds %>% group_by(set, stratum) %>% filter(n() >= 10) %>% group_split(), function(d) {
    f <- fit_re(d$yi, d$sei^2, d$n)
    pb_one(f, paste("median months", d$stratum[1], "-", d$set[1]), 0L, "log median months to recovery")
  }))
write.csv(E, file.path(od, "small_study_tests.csv"), row.names = FALSE)
print(as.data.frame(E %>% mutate(across(c(egger_z, egger_p, peters_p), ~ round(.x, 3))) %>% select(-funnel_plot)), right = FALSE)

# ---------------------------------------------------------------- draft GRADE
n_cross <- function(lo, hi, ct) sum(lo < ct & hi > ct)
max_gap <- function(est, lo, hi, ct) {
  z <- findInterval(est, ct); g <- 0L
  for (i in seq_along(est)) for (j in seq_along(est)) if (hi[i] < lo[j]) g <- max(g, abs(z[j] - z[i]))
  g
}
fmt_p <- function(x, d = 1) sprintf(paste0("%.", d, "f%%"), 100 * x)
fmt_k <- function(kind, d = NULL) {   # values by outcome kind; d = decimals (the margin notes use 2)
  if (kind == "median months") function(x) sprintf(paste0("%.", if (is.null(d)) 1 else d, "f"), x) else
    function(x) fmt_p(x, if (!is.null(d)) d else ifelse(kind == "adrenal crisis", 2, 1))
}
# cd: the cohort-level estimates for the inconsistency rule; cd_all: every cohort behind the pooled estimate (risk of bias, patients;
# the same as cd except for the Royston–Parmar rows); cap: the highest certainty allowed (A11.1)
grade_row <- function(outcome, stratum, cell, k, est, lo, hi, pi_lo, pi_hi, cd, kind, pb_label, indirect_rule, ci_word = NULL,
                      cd_all = cd, note = "", cap = NULL) {
  ct <- CUTS[[kind]]
  pct <- kind != "median months"; f <- fmt_k(kind)
  rb <- cd_all %>% left_join(hoy, by = "cohort_id") %>% summarise(h = sum(n[hoy_overall %in% "high"]), N = sum(n))
  share <- rb$h / rb$N
  gap <- max_gap(cd$p, cd$lo, cd$hi, ct)
  ncr <- n_cross(lo, hi, ct)
  ind <- indirect_rule(cd)
  pbr <- E %>% filter(set == pb_label)
  pb <- if (!nrow(pbr)) 0L else if (!pbr$assessable) 0L else if (isTRUE(pbr$egger_p < 0.10 & pbr$peters_p < 0.10)) -1L else 0L
  pb_note <- if (!nrow(pbr)) "not assessable (< 10 cohorts)" else if (!pbr$assessable) "not assessable (most cohorts at 0 % or 100 %)" else
    sprintf("Egger p = %.2f, Peters p = %.2f", pbr$egger_p, pbr$peters_p)
  rob_d <- ifelse(share >= 0.5, -1L, 0L)
  tot <- rob_d - gap - min(ncr, 2L) + ind + pb
  cert <- LEV[max(1L, 4L + tot)]
  capped <- !is.null(cap) && match(cert, LEV) > match(cap, LEV)
  tibble(outcome, stratum, cell, cohorts = k, patients = rb$N,
         estimate = sprintf("%s (95%% %s %s–%s)", f(est), if (!is.null(ci_word)) ci_word else ifelse(kind == "median months", "CI", "CrI"), f(lo), f(hi)),
         prediction_interval = ifelse(is.na(pi_lo), "", sprintf("%s–%s", f(pi_lo), f(pi_hi))),
         thresholds = paste(if (pct) fmt_p(ct, 0) else paste(ct, "months"), collapse = " / "),
         risk_of_bias = rob_d, rob_note = sprintf("%.0f%% of patients (%s of %s) from high-RoB cohorts", 100 * share, sprintf("%.0f", rb$h), sprintf("%.0f", rb$N)),
         inconsistency = -gap, inconsistency_note = sprintf("cohort estimates %s–%s; %s", f(min(cd$p)), f(max(cd$p)),
                                                           c("no decision-relevant non-overlap", "non-overlapping cohorts in adjacent zones", "non-overlapping cohorts two zones apart")[gap + 1]),
         imprecision = -min(ncr, 2L), imprecision_note = sprintf("interval crosses %d of the 2 thresholds", ncr),
         indirectness = ind, publication_bias = pb, publication_bias_note = pb_note,
         downgrades = tot, certainty_by_rules = cert, certainty = if (capped) cap else cert,
         cap_note = if (capped) sprintf("A11.1: capped at %s (Royston–Parmar model of reconstructed Kaplan–Meier data, %d cohorts)", cap, k) else "",
         note = note)
}
add_note <- function(g, txt) { if (nzchar(txt)) g$note <- if (nzchar(g$note)) paste(g$note, txt, sep = "; ") else txt; g }
# certainty with another estimator's (or model specification's) pooled interval: only imprecision changes; a note where it differs
alt_note <- function(g, kind, alts, cap = NULL) {
  ct <- CUTS[[kind]]; f <- fmt_k(kind); base <- g$downgrades - g$imprecision
  alts <- alts[!is.na(alts$lo) & !is.na(alts$hi), ]
  cert <- vapply(seq_len(nrow(alts)), function(i) {
    x <- LEV[max(1L, 4L + base - min(n_cross(alts$lo[i], alts$hi[i], ct), 2L))]
    if (!is.null(cap) && match(x, LEV) > match(cap, LEV)) cap else x }, "")
  stopifnot(cert[1] == g$certainty)                    # the first row is the main estimator
  if (length(unique(cert)) == 1) return("")
  paste0("certainty depends on the estimator: ", paste(sprintf("%s with %s, %s (%s–%s)", cert, alts$label, f(alts$est), f(alts$lo), f(alts$hi)), collapse = "; "))
}
# the margins of the rows GD named as closest to the rules' limits (check of 26 Nov 2026): risk-of-bias share, the pooled interval's
# limit nearest a threshold, and the widest-separated non-overlapping pair of cohorts in different zones
margin_note <- function(g, cd, cd_all, lo, hi, kind) {
  ct <- CUTS[[kind]]; f2 <- fmt_k(kind, 2)
  rb <- cd_all %>% left_join(hoy, by = "cohort_id") %>% summarise(h = sum(n[hoy_overall %in% "high"]), N = sum(n))
  lim <- c(lo, hi); dd <- abs(outer(lim, ct, "-")); w <- which(dd == min(dd), arr.ind = TRUE)[1, ]
  z <- findInterval(cd$p, ct); pr <- NULL
  for (i in seq_len(nrow(cd))) for (j in seq_len(nrow(cd))) if (cd$hi[i] < cd$lo[j] && z[j] != z[i]) pr <- rbind(pr, data.frame(i = i, j = j, s = cd$lo[j] - cd$hi[i]))
  med <- kind == "median months"
  sep <- function(s) if (med) sprintf("%.2f months", s) else sprintf("%.2f percentage points", 100 * s)
  thr <- if (med) sprintf("%g-month", ct[w[2]]) else fmt_p(ct[w[2]], 0)
  s_inc <- if (is.null(pr)) "" else {
    b <- pr[which.max(pr$s), ]
    common <- Reduce(intersect, lapply(seq_len(nrow(pr)), function(m) cd$cohort_id[c(pr$i[m], pr$j[m])]))
    sprintf("; %d non-overlapping pair%s of cohorts in different zones%s, the widest-separated %s %s (%s–%s) and %s %s (%s–%s), %s apart",
            nrow(pr), ifelse(nrow(pr) == 1, "", "s"), ifelse(nrow(pr) > 1 & length(common) == 1, paste(ifelse(nrow(pr) == 2, ", both with", ", all with"), common), ""),
            cd$cohort_id[b$i], f2(cd$p[b$i]), f2(cd$lo[b$i]), f2(cd$hi[b$i]), cd$cohort_id[b$j], f2(cd$p[b$j]), f2(cd$lo[b$j]), f2(cd$hi[b$j]), sep(b$s)) }
  sprintf("close to the rules' limits (GD's check, 26 Nov 2026): %.1f%% of patients (%s of %s) from high-RoB cohorts, against the 50%% rule; pooled interval limit %s%s against the %s threshold%s",
          100 * rb$h / rb$N, sprintf("%.0f", rb$h), sprintf("%.0f", rb$N), f2(lim[w[1]]), if (med) " months" else "", thr, s_inc)
}
GD_MARGIN <- tribble(~outcome, ~stratum, ~cell,
                     "Median time to recovery, pooled published medians (months; A12)", "MACS", "",
                     "Not recovered, pooled reported percentages (supplementary; Bayesian)", "MACS", "24 months")
no_ind <- function(cd) 0L
bay <- read.csv("output/incidence/table2_incidence_bayes_all_analyses.csv", check.names = FALSE) %>%
  filter(analysis == "main", pooled, stratum %in% STRATA) %>% mutate(cell = paste("level", str_extract(level, "(?<=Level )\\d")))
sep_b <- read.csv("output/incidence/table2_incidence_bayes_strata_separate.csv", check.names = FALSE) %>% filter(pooled)
glmm <- read.csv("output/incidence/table2_incidence_glmm_all_analyses.csv", check.names = FALSE) %>% filter(analysis == "main")
G_inc <- bind_rows(lapply(seq_len(nrow(bay)), function(i) with(bay[i, ], {
  g <- grade_row("Incidence of postoperative AI", stratum, cell, k, median, cri_lo, cri_hi, pi_lo, pi_hi,
                 props %>% filter(outcome == "incidence", stratum == !!stratum, cell == !!cell), "incidence",
                 paste("incidence", stratum, cell), if (cell == "level 3") function(cd) -1L else no_ind)
  # the other estimators of the incidence analysis: strata estimated separately (A4); the GLMM, or the exact pooled count where no
  # cohort has an event (§7.2)
  alts <- bind_rows(tibble(label = "the main Bayesian model", est = median, lo = cri_lo, hi = cri_hi),
                    sep_b %>% filter(stratum == !!stratum, level == !!level) %>% transmute(label = "separate-strata Bayesian models (A4)", est = median, lo = cri_lo, hi = cri_hi),
                    glmm %>% filter(stratum == !!stratum, level == !!level) %>% mutate(noev = str_detect(note, "^no event in any cohort")) %>%
                      transmute(label = ifelse(noev, sprintf("the exact pooled count (%d/%d; no event in any cohort, §7.2)", events, n), "the GLMM (§7.2)"),
                                est = ifelse(noev, crude, est), lo = ifelse(noev, crude_lo, lo), hi = ifelse(noev, crude_hi, hi)))
  add_note(g, alt_note(g, "incidence", alts)) })))
Bp <- B %>% filter(k >= 3)
G_rec <- bind_rows(lapply(seq_len(nrow(Bp)), function(i) with(Bp[i, ], {
  cd <- props %>% filter(outcome == "not recovered", stratum == !!stratum, cell == paste(month, "months"))
  g <- grade_row("Not recovered, pooled reported percentages (supplementary; Bayesian)", stratum, paste(month, "months"), k, 1 - median, 1 - cri_hi, 1 - cri_lo, 1 - pi_hi, 1 - pi_lo,
                 cd, "not recovered", paste("not recovered", stratum, month, "months"), no_ind)
  if (nrow(semi_join(g, GD_MARGIN, by = c("outcome", "stratum", "cell")))) g <- add_note(g, margin_note(g, cd, cd, 1 - cri_hi, 1 - cri_lo, "not recovered"))
  g })))
Mm <- M %>% filter(analysis == "main: published medians with IQR", !is.na(median_months))
G_med <- bind_rows(lapply(seq_len(nrow(Mm)), function(i) with(Mm[i, ], {
  cd <- meds %>% filter(set == "main: published medians with IQR", stratum == !!stratum)
  g <- grade_row("Median time to recovery, pooled published medians (months; A12)", stratum, "", k, median_months, lo, hi, pi_lo, pi_hi,
                 cd, "median months", paste("median months", stratum, "- main: published medians with IQR"), no_ind)
  if (nrow(semi_join(g, GD_MARGIN, by = c("outcome", "stratum", "cell")))) g <- add_note(g, margin_note(g, cd, cd, lo, hi, "median months"))
  g })))
# Ahn 2021 (CS): the median printed on the published figure (used in A12) and the point where the published curve crosses 50% (03b's
# reconstruction; GD's check of 26 Nov 2026) differ. CF 28 Nov 2026, 08:39 ("Ahn 按建议"): the printed median stays in A12; the pooled CS
# median with the curve's value is a sensitivity analysis, judged by the same A11 rules and reported in the footnote of Table S11 (not a row of
# Table 6 or S21).
kmc <- read.csv("output/recovery_km/km_reconstruction_check.csv") %>% filter(cohort_id == "Ahn_2021_CS")
cdA <- meds %>% filter(set == "main: published medians with IQR", stratum == "CS")
m0 <- Mm %>% filter(stratum == "CS"); g0 <- G_med %>% filter(stratum == "CS")
f0 <- rma(yi = yi, sei = sei, data = cdA, method = "REML"); p0 <- predict(f0, transf = exp)
stopifnot(nrow(kmc) == 1, sum(cdA$cohort_id == "Ahn_2021_CS") == 1, nrow(m0) == 1, nrow(g0) == 1,
          abs(exp(cdA$yi[cdA$cohort_id == "Ahn_2021_CS"]) - kmc$published_km_median) < 1e-6,   # A12 holds the printed median
          abs(p0$pred - m0$median_months) < 1e-8, abs(p0$ci.lb - m0$lo) < 1e-8, abs(p0$ci.ub - m0$hi) < 1e-8)   # the refit reproduces Table 3
cdA2 <- cdA %>% mutate(yi = ifelse(cohort_id == "Ahn_2021_CS", log(kmc$km_median), yi), p = exp(yi), lo = exp(yi - 1.96 * sei), hi = exp(yi + 1.96 * sei))
fA <- rma(yi = yi, sei = sei, data = cdA2, method = "REML"); pA <- predict(fA, transf = exp)
gA <- grade_row("Median time to recovery, pooled published medians (months; A12)", "CS", "", nrow(cdA2), pA$pred, pA$ci.lb, pA$ci.ub, pA$pi.lb, pA$pi.ub,
                cdA2, "median months", "median months CS - main: published medians with IQR", no_ind)
SA <- tibble(analysis = c("main: Ahn 2021 at the printed median", "sensitivity: Ahn 2021 at the curve's median"),
             ahn_median_months = c(kmc$published_km_median, kmc$km_median), k = c(m0$k, nrow(cdA2)),
             median_months = c(m0$median_months, pA$pred), lo = c(m0$lo, pA$ci.lb), hi = c(m0$hi, pA$ci.ub),
             pi_lo = c(m0$pi_lo, pA$pi.lb), pi_hi = c(m0$pi_hi, pA$pi.ub), I2 = c(m0$I2, fA$I2),
             risk_of_bias = c(g0$risk_of_bias, gA$risk_of_bias), inconsistency = c(g0$inconsistency, gA$inconsistency),
             imprecision = c(g0$imprecision, gA$imprecision), downgrades = c(g0$downgrades, gA$downgrades), certainty = c(g0$certainty, gA$certainty))
write.csv(SA, file.path(od, "sensitivity_A12_CS_Ahn_curve_median.csv"), row.names = FALSE)
print(as.data.frame(SA %>% mutate(across(where(is.double), ~ round(.x, 2)))), right = FALSE)
hz <- read.csv("output/harms/harms_by_stratum_all_analyses.csv", check.names = FALSE) %>% filter(analysis == "main", pooled, outcome == "adrenal crisis")
G_harm <- bind_rows(lapply(seq_len(nrow(hz)), function(i) with(hz[i, ], grade_row(
  "Adrenal crisis (additional; not required by §7.8)", stratum, "", k, median, cri_lo, cri_hi, NA, NA,
  props %>% filter(outcome == "adrenal crisis", stratum == !!stratum), "adrenal crisis", paste("adrenal crisis", stratum), no_ind))))
# Royston–Parmar model of the reconstructed Kaplan–Meier data (03b): protocol §7.3's estimate of the proportion still on replacement
# at 3, 6, 12 and 24 months and of the median; cohort-level Kaplan–Meier estimates (log-log 95% CI) for the inconsistency rule
G_rp <- NULL
if (file.exists("output/recovery_km/recovery_km_rp.RData")) {
  suppressPackageStartupMessages(library(survival))
  e_rp <- new.env(); load("output/recovery_km/recovery_km_rp.RData", envir = e_rp)
  rp <- e_rp$R %>% filter(analysis == "main", df == 3, frailty == "Gamma", estimate == "typical cohort")
  kmt <- e_rp$IPD %>% group_by(cohort_id, stratum) %>% group_modify(function(d, key) {
    f <- survfit(Surv(time, event) ~ 1, data = d, conf.type = "log-log"); tt <- c(3, 6, 12, 24)
    s <- summary(f, times = tt, extend = TRUE); tb <- summary(f)$table
    tibble(t = tt, p = s$surv, lo = s$lower, hi = s$upper, n = nrow(d), fu = max(d$time),
           med = unname(tb["median"]), med_lo = unname(tb["0.95LCL"]), med_hi = unname(tb["0.95UCL"]))
  }) %>% ungroup()
  # the other specifications fitted in 03b (2 or 4 spline degrees of freedom; log-normal frailty where it converged)
  rp_alt <- e_rp$R %>% filter(analysis == "main", estimate == "typical cohort", !(df == 3 & frailty == "Gamma"), !is.na(median)) %>%
    mutate(label = ifelse(frailty == "LogN", "the log-normal frailty", sprintf("%d spline degrees of freedom", as.integer(df))))
  rows <- list()
  for (i in seq_len(nrow(rp))) {
    r <- rp[i, ]
    cap <- if (A11_1 && r$cohorts < 10) "moderate" else NULL
    al <- rp_alt %>% filter(stratum == r$stratum)
    # every cohort of the model (risk of bias, patients); the inconsistency rule uses the cohorts with a Kaplan–Meier estimate and CI at t
    cd_all <- kmt %>% filter(stratum == r$stratum, t == 3) %>% select(cohort_id, n)
    stopifnot(nrow(cd_all) == r$cohorts, sum(cd_all$n) == r$patients)
    k_note <- function(cd, at, why) {
      miss <- kmt %>% filter(stratum == r$stratum, t == 3, !cohort_id %in% cd$cohort_id)
      if (!nrow(miss)) return("")
      sprintf("inconsistency judged on the %d of %d cohorts with a Kaplan–Meier estimate %s (not %s)", nrow(cd), nrow(cd_all), at,
              paste(sprintf("%s: %s", miss$cohort_id, why(miss$cohort_id)), collapse = "; "))
    }
    for (v in c("S3", "S6", "S12", "S24")) {
      tt <- as.numeric(sub("S", "", v))
      kt <- kmt %>% filter(stratum == r$stratum, t == tt)
      cd <- kt %>% filter(fu >= tt, !is.na(lo)) %>% select(cohort_id, n, p, lo, hi)
      why <- function(ids) with(kt[match(ids, kt$cohort_id), ], ifelse(fu < tt, sprintf("follow-up ends at %.1f months", fu),
                                                                       sprintf("Kaplan–Meier estimate %s, no confidence interval", fmt_p(p, 0))))
      g <- grade_row("Not recovered (still on replacement), Royston–Parmar (§7.3 main)", r$stratum, paste(tt, "months"),
                     r$cohorts, r[[v]], r[[paste0(v, "_lo")]], r[[paste0(v, "_hi")]], NA, NA, cd, "not recovered", "none", no_ind, ci_word = "CI",
                     cd_all = cd_all, note = k_note(cd, sprintf("at %d months", tt), why), cap = cap)
      alts <- bind_rows(tibble(label = "the main model (3 spline degrees of freedom, gamma frailty)", est = r[[v]], lo = r[[paste0(v, "_lo")]], hi = r[[paste0(v, "_hi")]]),
                        al %>% transmute(label, est = .data[[v]], lo = .data[[paste0(v, "_lo")]], hi = .data[[paste0(v, "_hi")]]))
      rows[[length(rows) + 1]] <- add_note(g, alt_note(g, "not recovered", alts, cap))
    }
    cdm <- kmt %>% filter(stratum == r$stratum, t == 3, !is.na(med)) %>% transmute(cohort_id, n, p = med, lo = coalesce(med_lo, 0), hi = coalesce(med_hi, Inf))
    g <- grade_row("Median time to recovery, Royston–Parmar (months)", r$stratum, "", r$cohorts, r$median, r$median_lo, r$median_hi,
                   NA, NA, cdm, "median months", "none", no_ind, ci_word = "CI", cd_all = cd_all,
                   note = k_note(cdm, "of the median", function(ids) rep("the curve does not reach 50%", length(ids))), cap = cap)
    alts <- bind_rows(tibble(label = "the main model (3 spline degrees of freedom, gamma frailty)", est = r$median, lo = r$median_lo, hi = r$median_hi),
                      al %>% transmute(label, est = median, lo = median_lo, hi = median_hi))
    rows[[length(rows) + 1]] <- add_note(g, alt_note(g, "median months", alts, cap))
  }
  G_rp <- bind_rows(rows)
}
G <- bind_rows(G_inc, G_rp, G_med, G_rec, G_harm) %>%
  mutate(status = sprintf("DRAFT (rules A11, accepted by CF 25 Nov 2026 21:33; A11.1 %s); checked by GD 26 Nov 2026; risk of bias: GD and NL, disagreements resolved by CF (26 Nov 2026)",
                          if (A11_1) "applied" else "not applied"))
stopifnot(all(G$certainty == G$certainty_by_rules | nzchar(G$cap_note)), nrow(semi_join(G, GD_MARGIN, by = c("outcome", "stratum", "cell"))) == nrow(GD_MARGIN))
write.csv(G, file.path(od, "grade_draft.csv"), row.names = FALSE)
md <- c("| Outcome | Stratum | Cell | Cohorts / patients | Estimate | RoB | Inconsistency | Imprecision | Indirectness | Publication bias | Certainty |",
        "|---|---|---|---|---|---|---|---|---|---|---|",
        with(G, sprintf("| %s | %s | %s | %d / %.0f | %s | %d | %d | %d | %d | %d | **%s**%s |", outcome, stratum, cell, cohorts, patients, estimate,
                        risk_of_bias, inconsistency, imprecision, indirectness, publication_bias, certainty,
                        ifelse(nzchar(cap_note), sprintf(" (A11.1 cap; by the rules: %s)", certainty_by_rules), ""))))
writeLines(md, file.path(od, "grade_draft.md"))
print(as.data.frame(G %>% select(outcome, stratum, cell, cohorts, estimate, risk_of_bias, inconsistency, imprecision, indirectness, publication_bias, certainty)), right = FALSE)

# ---------------------------------------------------------------- sensitivity table: every pooled outcome, each analysis next to the main one
# (data-lock addendum of 06_Analysis_plan_R.md: S-OV1 and S-OV2 for every pooled outcome, reported next to the main estimate; the other
# sensitivity analyses of §7.8 are listed too). Estimates as produced by 02, 02b, 02c, 02d, 03, 03b, 04 and 10; % for proportions.
pc <- function(x) 100 * x
lvl <- function(x) str_extract(x, "^Level \\d")
rd <- function(f) read.csv(f, check.names = FALSE)
sens <- bind_rows(
  rd("output/incidence/table2_incidence_bayes_all_analyses.csv") %>% filter(pooled) %>%
    transmute(domain = "incidence", outcome = "AI, Bayesian (primary estimator)", group = stratum, cell = lvl(level), analysis, k, est = pc(median), lo = pc(cri_lo), hi = pc(cri_hi), unit = "%"),
  rd("output/incidence/table2_incidence_bayes_strata_separate.csv") %>% filter(pooled) %>%
    transmute(domain = "incidence", outcome = "AI, Bayesian (primary estimator)", group = stratum, cell = lvl(level), analysis, k, est = pc(median), lo = pc(cri_lo), hi = pc(cri_hi), unit = "%"),
  rd("output/incidence/table2_incidence_glmm_all_analyses.csv") %>% filter(!is.na(est)) %>%
    transmute(domain = "incidence", outcome = "AI, GLMM (frequentist estimator)", group = stratum, cell = lvl(level), analysis, k, est = pc(est), lo = pc(lo), hi = pc(hi), unit = "%"),
  rd("output/incidence/table_sens_composite_any_definition.csv") %>% filter(pooled) %>%
    transmute(domain = "incidence", outcome = "AI by any reported definition, Bayesian", group = stratum, cell = "any definition",
              analysis = ifelse(str_detect(analysis, "main rows only"), "main", analysis), k, est = pc(bayes), lo = pc(bayes_lo), hi = pc(bayes_hi), unit = "%"),
  B %>% filter(k >= 3) %>% transmute(domain = "recovery", outcome = "recovered, Bayesian (main estimator, A3)", group = stratum, cell = paste(month, "months"),
                                     analysis = "main", k, est = pc(median), lo = pc(cri_lo), hi = pc(cri_hi), unit = "%"),
  B_sens %>% filter(k >= 3) %>% transmute(domain = "recovery", outcome = "recovered, Bayesian (main estimator, A3)", group = stratum, cell = paste(month, "months"),
                                          analysis, k, est = pc(median), lo = pc(cri_lo), hi = pc(cri_hi), unit = "%"),
  P %>% transmute(domain = "recovery", outcome = "recovered, crude pooled count", group = stratum, cell = paste(month, "months"), analysis, k,
                  est = pc(crude), lo = pc(crude_lo), hi = pc(crude_hi), unit = "%"),
  M %>% filter(!is.na(median_months)) %>% transmute(domain = "recovery", outcome = "median months to recovery", group = stratum, cell = "",
                                                    analysis = ifelse(str_starts(analysis, "main"), "main", analysis), k, est = median_months, lo, hi, unit = "months"),
  rd("output/predictors/table_predictors_pooled.csv") %>% filter(!is.na(est)) %>%
    transmute(domain = "predictors", outcome = paste(family, effect_type, ifelse(adjusted == "yes", "adjusted", "unadjusted")), group = exposure, cell = std_scale,
              analysis, k = k_cohorts, est, lo, hi, unit = "ratio"),
  if (file.exists("output/recovery_km/rp_recovery_by_stratum.csv")) rd("output/recovery_km/rp_recovery_by_stratum.csv") %>%
    filter(!is.na(median), estimate == "typical cohort") %>%
    mutate(analysis = case_when(analysis == "main" & df == 3 & frailty == "Gamma" ~ "main", analysis == "main" & frailty == "LogN" ~ "log-normal frailty",
                                analysis == "main" ~ paste("spline df", df), TRUE ~ analysis)) %>%
    pivot_longer(c(S3, S6, S12, S24), names_to = "v", values_to = "est") %>%
    mutate(lo = case_when(v == "S3" ~ S3_lo, v == "S6" ~ S6_lo, v == "S12" ~ S12_lo, TRUE ~ S24_lo),
           hi = case_when(v == "S3" ~ S3_hi, v == "S6" ~ S6_hi, v == "S12" ~ S12_hi, TRUE ~ S24_hi)) %>%
    transmute(domain = "recovery", outcome = "not recovered, Royston–Parmar (typical cohort)", group = stratum, cell = paste(sub("S", "", v), "months"),
              analysis, k = cohorts, est = pc(est), lo = pc(lo), hi = pc(hi), unit = "%"),
  if (file.exists("output/recovery_km/rp_recovery_by_stratum.csv")) rd("output/recovery_km/rp_recovery_by_stratum.csv") %>%
    filter(!is.na(median), estimate == "typical cohort") %>%
    mutate(analysis = case_when(analysis == "main" & df == 3 & frailty == "Gamma" ~ "main", analysis == "main" & frailty == "LogN" ~ "log-normal frailty",
                                analysis == "main" ~ paste("spline df", df), TRUE ~ analysis)) %>%
    transmute(domain = "recovery", outcome = "median months, Royston–Parmar (typical cohort)", group = stratum, cell = "", analysis, k = cohorts,
              est = median, lo = median_lo, hi = median_hi, unit = "months"),
  rd("output/harms/harms_by_stratum_all_analyses.csv") %>% filter(pooled) %>%
    transmute(domain = "harms", outcome = paste0(outcome, ", Bayesian"), group = stratum, cell = "", analysis, k, est = pc(median), lo = pc(cri_lo), hi = pc(cri_hi), unit = "%")) %>%
  mutate(group = as.character(group))
key <- c("domain", "outcome", "group", "cell")
sens <- sens %>% left_join(sens %>% filter(analysis == "main") %>% select(all_of(key), main_k = k, main_est = est), by = key) %>%
  mutate(change_vs_main = ifelse(unit == "ratio", est / main_est, est - main_est), change_unit = ifelse(unit == "ratio", "ratio of estimates", paste(unit, "points"))) %>%
  arrange(domain, outcome, group, cell, analysis != "main", analysis)
write.csv(sens, file.path(od, "table_sensitivity_all_outcomes.csv"), row.names = FALSE)
f3 <- function(e, l, h, u) ifelse(is.na(e), "", ifelse(u == "ratio", sprintf("%.2f (%.2f–%.2f)", e, l, h), sprintf("%.1f (%.1f–%.1f)", e, l, h)))
ov <- sens %>% filter(analysis %in% c("main", "S-OV1 (overlap sets: alternative report)", "S-OV2 (possible partial overlaps left out)")) %>%
  mutate(analysis = recode(analysis, "S-OV1 (overlap sets: alternative report)" = "S-OV1", "S-OV2 (possible partial overlaps left out)" = "S-OV2"),
         txt = paste0(f3(est, lo, hi, unit), " k=", k)) %>%
  select(all_of(key), unit, analysis, txt) %>% pivot_wider(names_from = analysis, values_from = txt) %>% filter(!is.na(main))
write.csv(ov, file.path(od, "table_sensitivity_overlap_main_SOV1_SOV2.csv"), row.names = FALSE)
message(sprintf("sensitivity table: %d rows; overlap view: %d outcome cells, %d without S-OV1 and %d without S-OV2 rows",
                nrow(sens), nrow(ov), sum(is.na(ov$`S-OV1`)), sum(is.na(ov$`S-OV2`))))
big <- sens %>% filter(analysis != "main", !is.na(change_vs_main), (unit != "ratio" & abs(change_vs_main) >= 10) | (unit == "ratio" & (change_vs_main >= 1.25 | change_vs_main <= 0.8)))
write.csv(big, file.path(od, "table_sensitivity_large_changes.csv"), row.names = FALSE)
print(as.data.frame(big %>% transmute(domain, outcome = str_trunc(outcome, 32), group, cell, analysis = str_trunc(analysis, 45), k, main_k,
                                      est = round(est, 2), main_est = round(main_est, 2))), right = FALSE)
writeLines(capture.output(sessionInfo()), file.path(od, "sessionInfo_08.txt"))
