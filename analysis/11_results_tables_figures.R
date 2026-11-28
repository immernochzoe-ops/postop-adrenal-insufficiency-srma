# 11_results_tables_figures.R — results tables and figures for the manuscript (DRAFT, 25 Nov 2026; CF 22:09 "开始整理结果部分的表和图").
# Revised 26 Nov 2026 after GD's checks of the digitised Kaplan–Meier curves and of GRADE: the footnotes of Table 6, Tables S10, S11,
# S18 and S21 and the notes behind the GRADE judgements; the status on the cover and in the page footer (REV, COVER).
# 26 Nov 2026, evening: the risk-of-bias ratings of GD and NL (01_load_and_check.R): the footnotes of Table 6 and Table S18 and the cover.
# 26 Nov 2026, 20:09 (CF: "加上补充表"): Tables S23–S25, the risk of bias of each cohort in a pooled analysis (Hoy, QUIPS, RoB 2; PRISMA 2020
# item 18), with every cohort in the workbook sheet TableS23_all_cohorts; the footnote of Table S18 points to them.
# 28 Nov 2026: GD's one-person check of the other ratings (01): the cover, the footnotes of Tables S18 and S23 and the workbook sheet say so.
# 28 Nov 2026, 08:39 (CF: "Ahn 按建议；1 乙；2 可以；3 可以"): the footnote of Table S11 gives the sensitivity analysis of Ahn 2021 at the median of
# its curve (08); Table S2's reason groups are confirmed by CF; the note of Figure 1 on the trial registers, searched again without a date
# limit (screening under way; searches/registers_2026-11-28/); the cover.
# 28 Nov 2026, 14:22 (CF: "按建议", the stage-2 decisions on the registrations): the registers counted in Figure 1 and Table S1 — stream D of
# 11a (ClinicalTrials.gov and ICTRP searched again without a date limit), the 12 registrations of the 7–8 Sep set assessed on the registration,
# the 10 registrations screened in both the 7–8 Sep set and the update counted once; ongoing studies and awaiting classification shown apart;
# the legend of Figure 1, the footnote of Table S1 and the cover.
# Reads only what the analysis scripts saved (output/), the lock data (output/data.RData) and the PRISMA screening counts written by
# 11a_prisma_counts.py (../results/prisma/). Re-fits nothing: every number in a table, footnote or figure comes from those files.
# Writes ../results/: tables/*.csv (one file per table, as shown), Results_tables_2026-11-25.xlsx (all tables, one sheet each),
# figures/*.png (300 dpi) and *.pdf, prisma/ (counts used in Figure 1) and manifest.json (titles, footnotes, legends and files, read by
# 11b_results_docx.js, which builds the Word drafts). Run from analysis/ after run_all.R and 11a_prisma_counts.py.
suppressPackageStartupMessages({library(dplyr); library(tidyr); library(stringr); library(ggplot2); library(writexl); library(jsonlite)
  library(survival); library(png); library(grid); library(readr)})
RES <- "../results"; TD <- file.path(RES, "tables"); FD <- file.path(RES, "figures"); PD <- file.path(RES, "prisma")
for (d in c(TD, FD, PD)) dir.create(d, recursive = TRUE, showWarnings = FALSE)
load("output/data.RData")
DATE <- "2026-11-25"   # the date in the file names (the draft of 25 Nov 2026)
REV <- "2026-11-28"    # revisions: 26 Nov 2026 (GD's checks of the Kaplan–Meier curves and of GRADE; risk of bias of GD and NL), 28 Nov 2026 (GD's check of the other risk-of-bias ratings; CF's decisions of 08:39)
FONT <- "Arial"   # Liberation Sans (metric-compatible) where Arial is not installed

rd <- function(f) read.csv(f, check.names = FALSE, stringsAsFactors = FALSE, fileEncoding = "UTF-8", na.strings = c("NA"))
f1 <- function(x, d = 1) ifelse(is.na(x), "", formatC(round(x, d), format = "f", digits = d))
nf <- function(x) ifelse(is.na(x), "", formatC(round(x), format = "d", big.mark = ","))
ci <- function(e, l, h, d = 1) ifelse(is.na(e), "", ifelse(is.na(l) | is.na(h), f1(e, d), sprintf("%s (%s–%s)", f1(e, d), f1(l, d), f1(h, d))))
cip <- function(e, l, h, d = 1) ci(100 * e, 100 * l, 100 * h, d)
pfmt <- function(p) ifelse(is.na(p), "", ifelse(p < 0.001, "<0.001", formatC(p, format = "f", digits = 3)))
blank_rep <- function(x) { y <- x; y[c(FALSE, x[-1] == x[-length(x)])] <- ""; y }
binci <- function(x, n) if (is.na(n) || n == 0) c(NA, NA) else binom.test(x, n)$conf.int[1:2]
# display label of a study: "Author year" (registry IDs assigned before the year was known end in _NA: the year comes from the study sheet)
slab <- function(id) { yr <- study$year[match(id, study$study_id)]
  ifelse(str_detect(id, "_NA[a-z]?$"), paste(str_extract(id, "^[^_]+"), yr), str_replace(id, "_", " ")) }
STRATA <- c("MACS", "CS", "PA", "PHEO", "NFA", "METS")
STR7 <- c(STRATA, "UNASSIGNABLE")
SNAME <- c(MACS = "MACS", CS = "Cushing syndrome (CS)", PA = "Primary aldosteronism (PA)", PHEO = "Phaeochromocytoma (PHEO)",
           NFA = "Non-functioning or other benign (NFA)", METS = "Metastasis (METS)", UNASSIGNABLE = "Mixed, not assignable")
LEV <- c(`Level 1: stimulation test` = "Level 1 (stimulation test)", `Level 2: morning cortisol below a threshold` = "Level 2 (morning cortisol below a threshold)",
         `Level 3: replacement beyond POD7` = "Level 3 (replacement beyond POD 7)")
DRAFT <- "DRAFT for the authors (25 Nov 2026, revised 26 and 28 Nov 2026): built by analysis/11_results_tables_figures.R from the saved analysis outputs."
# the status on the cover of the Word drafts (11b reads it from the manifest)
COVER <- paste("DRAFT of 25 Nov 2026 for the authors (CF, GD, NL), revised on 26 Nov 2026 after GD's checks of the digitised Kaplan–Meier curves and of",
               "the GRADE judgements, with the risk-of-bias ratings of GD and NL (disagreements resolved by CF), and on 28 Nov 2026 with GD's check",
               "of the other risk-of-bias ratings and CF's decisions on Ahn 2021 and on the flow diagram. Built by analysis/11_results_tables_figures.R",
               "and analysis/11b_results_docx.js from the saved analysis outputs; every number is read from the analysis files, none is typed.",
               "The trial registers, searched again without a date limit on 28 Nov 2026 and screened with the same workflow, are counted in the flow diagram.")

# ---------------------------------------------------------------- registry of tables and figures
MAN <- list(); SHEETS <- list()
add_tab <- function(id, title, df, foot = character(), part = c("main", "supplement"), landscape = FALSE, font = 8, widths = NULL,
                    section_rows = integer(), docx = TRUE, xlsx_extra = NULL) {
  part <- match.arg(part)
  foot <- setdiff(foot, DRAFT)   # the DRAFT status is in the page footer of the Word files and on their cover
  df <- as.data.frame(df, stringsAsFactors = FALSE)
  df[] <- lapply(df, function(v) { v <- as.character(v); v[is.na(v)] <- ""; v })
  csv <- file.path("tables", paste0(id, ".csv"))
  readr::write_excel_csv(df, file.path(RES, csv), na = "")
  SHEETS[[substr(id, 1, 31)]] <<- df
  if (!is.null(xlsx_extra)) for (nm in names(xlsx_extra)) SHEETS[[substr(nm, 1, 31)]] <<- xlsx_extra[[nm]]
  MAN[[length(MAN) + 1]] <<- list(type = "table", id = id, part = part, title = title, footnotes = as.list(foot), csv = csv,
                                  landscape = landscape, font = font, widths = if (is.null(widths)) NULL else as.list(widths),
                                  section_rows = as.list(as.integer(section_rows)), docx = docx, nrow = nrow(df), ncol = ncol(df))
  message(sprintf("table %-10s %3d rows x %2d cols  %s", id, nrow(df), ncol(df), title))
}
save_plot <- function(g, stem, w, h) {
  ggsave(file.path(FD, paste0(stem, ".png")), g, width = w, height = h, dpi = 300, type = "cairo", bg = "white")
  ggsave(file.path(FD, paste0(stem, ".pdf")), g, width = w, height = h, device = cairo_pdf, bg = "white")
}
add_fig <- function(id, title, legend, stem, w, h, part = c("main", "supplement"), pdf = TRUE) {
  part <- match.arg(part)
  MAN[[length(MAN) + 1]] <<- list(type = "figure", id = id, part = part, title = title, legend = as.list(legend),
                                  png = file.path("figures", paste0(stem, ".png")), pdf = if (pdf) file.path("figures", paste0(stem, ".pdf")) else NULL,
                                  width_in = w, height_in = h)
  message(sprintf("figure %-10s %.1f x %.1f in  %s", id, w, h, title))
}
TH <- theme_bw(base_size = 8, base_family = FONT) +
  theme(panel.grid.minor = element_blank(), strip.background = element_rect(fill = "grey95", colour = "grey70"),
        plot.margin = margin(6, 8, 6, 6), legend.key.size = unit(0.35, "cm"))
NAVY <- "#1f4e79"; GREY <- "grey45"

# ---------------------------------------------------------------- analysis sets (main analyses) used for counts
rec_env <- new.env(); load("output/recovery/recovery.RData", envir = rec_env)
km_env <- new.env(); load("output/recovery_km/recovery_km_rp.RData", envir = km_env)
pr_env <- new.env(); load("output/predictors/predictors.RData", envir = pr_env)
dr_env <- new.env(); load("output/dose_response/dose_response.RData", envir = dr_env)
main_sets <- list(
  incidence = unique(inc_main$cohort_id),
  recovery = unique(c(rec_env$long$cohort_id, rec_env$med_sets[["main: published medians with IQR"]]$cohort_id, km_env$IPD$cohort_id)),
  predictors = unique(c(pr_env$H$cohort_id[pr_env$H$selected & pr_env$H$poolable], dr_env$d$cohort_id)),
  harms = unique(harm_main$cohort_id),
  dta = unique(dta_main$cohort_id))
stopifnot(all(unlist(main_sets) %in% cohort$cohort_id))
studies_main <- unique(cohort$study_id[cohort$cohort_id %in% unlist(main_sets)])

# ================================================================= TABLE 1 — characteristics by stratum
coh <- cohort %>%
  mutate(across(c(n_cohort, pct_female, age_years, followup_months), ~ suppressWarnings(as.numeric(.x))),
         has_parent = !is.na(parent_cohort_id) & parent_cohort_id != "") %>%
  left_join(cohort %>% select(parent_cohort_id = cohort_id, parent_stratum = stratum), by = "parent_cohort_id") %>%
  mutate(top_s = !has_parent | is.na(parent_stratum) | parent_stratum != stratum)
stu <- study %>% mutate(year = suppressWarnings(as.numeric(year)),
                        lang = case_when(str_detect(language, "^(English|en)\\b") ~ "English", str_detect(language, "^(Chinese|zh)\\b") ~ "Chinese",
                                         TRUE ~ "Other"),
                        region = ifelse(is.na(region) | region == "Other", "Other or not reported", region))
stopifnot(nrow(stu) == 438, nrow(coh) == 783, all(coh$study_id %in% stu$study_id))
pct_cell <- function(n, d) ifelse(d == 0, "0", sprintf("%s (%s)", nf(n), f1(100 * n / d, 0)))
mi <- function(x) { x <- x[!is.na(x)]; if (!length(x)) return("—"); q <- quantile(x, c(.5, .25, .75), names = FALSE)
  sprintf("%s (%s–%s) [%d]", f1(q[1], 0), f1(q[2], 0), f1(q[3], 0), length(x)) }
t1_rows <- list(
  list("Studies, n", "s", function(cs, ss) nf(nrow(ss))),
  list("Cohorts, n", "c", function(cs, ss) nf(nrow(cs))),
  list("Patients in the cohorts, n", "c", NULL),
  list("Publication year, median (range)", "s", function(cs, ss) sprintf("%d (%d–%d)", as.integer(median(ss$year, na.rm = TRUE)),
                                                                        as.integer(min(ss$year, na.rm = TRUE)), as.integer(max(ss$year, na.rm = TRUE)))))
cat_block <- function(title, unit, var, lv, lab) {
  c(list(list(title, "section", NULL)),
    lapply(seq_along(lv), function(i) list(paste0("  ", lab[i]), unit, local({ v <- lv[i]; function(cs, ss) {
      x <- if (unit == "s") ss[[var]] else cs[[var]]; pct_cell(sum(x %in% v), length(x)) } }))))
}
t1_rows <- c(t1_rows,
  cat_block("Region (studies), n (%)", "s", "region", c("East Asia", "Europe", "North America", "Other or not reported"),
            c("East Asia", "Europe", "North America", "Other or not reported")),
  cat_block("Language of the report (studies), n (%)", "s", "lang", c("English", "Chinese", "Other"), c("English", "Chinese", "Other")),
  cat_block("Design (studies), n (%)", "s", "design", c("Retrospective cohort", "Prospective cohort", "RCT", "Other"),
            c("Retrospective cohort", "Prospective cohort", "Randomised trial", "Other")),
  cat_block("Extent of surgery (cohorts), n (%)", "c", "surgery_type", c("total", "cortical_sparing", "mixed", "unclear"),
            c("Total adrenalectomy", "Cortical-sparing", "Mixed", "Unclear")),
  cat_block("Approach (cohorts), n (%)", "c", "approach", c("laparoscopic_TP", "retroperitoneoscopic", "robotic", "open", "mixed", "unclear"),
            c("Laparoscopic transperitoneal", "Retroperitoneoscopic", "Robotic", "Open", "Mixed", "Unclear")),
  cat_block("Perioperative glucocorticoid policy (cohorts), n (%)", "c", "policy", c("N", "S", "UW", "UN", "U"),
            c("None", "Selective (test-guided)", "Universal, structured withdrawal testing", "Universal, no structured testing", "Unclear")),
  cat_block("AI definition level of the cohort, n (%)", "c", "definition_level", c(1, 2, 3, NA),
            c("Level 1 (stimulation test)", "Level 2 (morning cortisol)", "Level 3 (replacement beyond POD 7)", "None (no incidence definition)")),
  list(list("Cohort values, median (IQR) [cohorts reporting]", "section", NULL),
       list("  Women, %", "c", function(cs, ss) mi(cs$pct_female)),
       list("  Age, years (cohort mean or median)", "c", function(cs, ss) mi(cs$age_years)),
       list("  Follow-up, months", "c", function(cs, ss) mi(cs$followup_months))),
  list(list("Cohorts in the main analyses, n", "section", NULL)))
for (nm in c("incidence", "recovery", "predictors", "harms", "dta")) {
  lab <- c(incidence = "  Incidence", recovery = "  Recovery", predictors = "  Predictors (incl. dose–response)", harms = "  Harms",
           dta = "  Diagnostic accuracy (tabulated)")[[nm]]
  t1_rows[[length(t1_rows) + 1]] <- list(lab, "c", local({ k <- nm; function(cs, ss) nf(sum(cs$cohort_id %in% main_sets[[k]])) }))
}
t1_col <- function(s) {
  cs <- if (s == "All") coh else coh %>% filter(stratum == s)
  ss <- stu %>% filter(study_id %in% cs$study_id)
  sapply(t1_rows, function(r) {
    if (r[[2]] == "section") return("")
    if (r[[1]] == "Patients in the cohorts, n") return(nf(if (s == "All") sum(cs$n_cohort[!cs$has_parent], na.rm = TRUE) else sum(cs$n_cohort[cs$top_s], na.rm = TRUE)))
    r[[3]](cs, ss)
  })
}
T1 <- tibble(Characteristic = sapply(t1_rows, `[[`, 1))
for (s in c(STR7, "All")) T1[[c(SNAME, All = "All studies")[[s]]]] <- t1_col(s)
names(T1) <- c("Characteristic", "MACS", "CS", "PA", "PHEO", "NFA", "METS", "Mixed", "All")
t1_sec <- which(sapply(t1_rows, `[[`, 2) == "section") - 1L
n_studies_strata <- sapply(STR7, function(s) n_distinct(coh$study_id[coh$stratum == s]))
add_tab("Table1", "Table 1. Characteristics of the included studies and cohorts, by stratum", T1, part = "main", landscape = TRUE, font = 7.5,
        widths = c(3.2, rep(1.1, 8)), section_rows = t1_sec,
        foot = c(sprintf("438 studies with 783 cohorts. A study is counted under every stratum in which it has a cohort (%s), so the stratum columns add up to more than 438. MACS, mild autonomous cortisol secretion; CS, overt adrenal Cushing syndrome; PA, primary aldosteronism; PHEO, phaeochromocytoma; NFA, non-functioning or other benign lesion; METS, metastasis; Mixed, cohorts of mixed indication that cannot be assigned to one stratum.",
                     paste(sprintf("%s %d", names(n_studies_strata), n_studies_strata), collapse = ", ")),
                 "Cohorts include indication or surgery subsets of larger cohorts (parent cohorts and their subsets are never pooled together). Patients: sum over the cohorts of a stratum that are not subsets of another cohort of the same stratum (All: cohorts that are not subsets of any cohort); patients reported in more than one overlapping report may be counted twice here (the analyses use the overlap rules R67–R69).",
                 "Policy: None, no perioperative glucocorticoid unless indicated by symptoms or tests; Selective, given on the result of a postoperative test; Universal with structured withdrawal testing, incidence measurable at the withdrawal test only; Universal without structured testing, duration only; Unclear, not reported.",
                 "Main analyses: cohorts contributing rows to the main analysis of each outcome (overlap rule R69 applied).", DRAFT))

# ================================================================= TABLE 2 — incidence
mv <- rd("output/incidence/table2_incidence_main_bayes_vs_glmm.csv")
gm <- rd("output/incidence/table2_incidence_glmm_main.csv") %>% select(stratum, level, I2)
ba <- rd("output/incidence/table2_incidence_bayes_all_analyses.csv")
gl_main <- rd("output/incidence/table2_incidence_glmm_all_analyses.csv") %>% filter(analysis == "main") %>%
  select(stratum, level, g_est = est, g_lo = lo, g_hi = hi, I2, crude, crude_lo, crude_hi, gnote = note)
isT <- function(x) x %in% c(TRUE, "TRUE")
T2 <- ba %>% filter(analysis == "main", stratum %in% STRATA) %>% left_join(gl_main, by = c("stratum", "level")) %>%
  mutate(so = match(stratum, STRATA), lo_ = match(level, names(LEV))) %>% arrange(so, lo_) %>%
  transmute(Stratum = stratum, `AI definition` = LEV[level], Cohorts = k, `AI / patients` = paste0(nf(events), " / ", nf(n)),
            `Bayesian % (95% CrI)` = ifelse(isT(pooled), cip(median, cri_lo, cri_hi), "not pooled (k < 3)"),
            `95% PI` = ifelse(isT(pooled), sprintf("%s–%s", f1(100 * pi_lo), f1(100 * pi_hi)), ""),
            `GLMM % (95% CI)` = ifelse(!is.na(g_est), cip(g_est, g_lo, g_hi), ifelse(isT(pooled), "not estimable (no events)", "")),
            `I² (%)` = ifelse(is.na(I2), "", f1(I2, 0)), `Crude % (exact 95% CI)` = cip(crude, crude_lo, crude_hi))
stopifnot(nrow(T2) == nrow(mv), all(T2$Cohorts == mv$k[match(paste(T2$Stratum, names(LEV)[match(T2$`AI definition`, LEV)]), paste(mv$stratum, mv$level))]))
nc <- ba %>% filter(analysis == "main", str_detect(stratum, "^non-cortisol")) %>% rowwise() %>%
  mutate(cl = list(binci(events, n))) %>% ungroup() %>%
  transmute(Stratum = "PA, PHEO and NFA combined (exploratory)", `AI definition` = LEV[level], Cohorts = k, `AI / patients` = paste0(nf(events), " / ", nf(n)),
            `Bayesian % (95% CrI)` = cip(median, cri_lo, cri_hi), `95% PI` = "", `GLMM % (95% CI)` = "", `I² (%)` = "",
            `Crude % (exact 95% CI)` = sapply(seq_along(events), function(i) cip(events[i] / n[i], cl[[i]][1], cl[[i]][2])))
T2 <- bind_rows(T2, nc) %>% mutate(Stratum = blank_rep(Stratum))
pol <- rd("output/incidence/metaregression_incidence.csv") %>% filter(model == "+ prophylaxis policy", term %in% c("policyS", "policyUW"))
add_tab("Table2", "Table 2. Incidence of postoperative adrenal insufficiency, by stratum and definition level (main analysis)", T2, part = "main",
        landscape = TRUE, font = 8, widths = c(1.3, 2.4, 0.8, 1.2, 1.6, 1.1, 1.5, 0.7, 1.5),
        foot = c("Main analysis: one row per cohort and definition level (pool = yes, overlap rule R69, A8). Bayesian: hierarchical binomial model with cohorts within strata and partial pooling across strata (protocol §7.2); posterior median for a typical cohort with 95% credible interval (CrI) and 95% prediction interval (PI) for a new cohort. GLMM: frequentist binomial-normal random-effects model (sensitivity estimator), with I². Crude: pooled count with Clopper–Pearson interval.",
                 "Cells with fewer than 3 cohorts are tabulated, not pooled (§7.1); their strata still enter the Bayesian model. NFA level 3: no event in 3 cohorts, so the GLMM is not estimable and the Bayesian estimate rests on the prior and on partial pooling. The combined PA, PHEO and NFA estimate is exploratory (§7.2, v1.4).",
                 sprintf("Prophylaxis policy (meta-regression across strata, adjusted for stratum and level): selective vs none OR %s (95%% CI %s–%s), universal with withdrawal testing vs none OR %s (%s–%s); singular fit — see Table S5.",
                         f1(pol$OR[pol$term == "policyS"]), f1(pol$lo[pol$term == "policyS"]), f1(pol$hi[pol$term == "policyS"]),
                         f1(pol$OR[pol$term == "policyUW"], 0), f1(pol$lo[pol$term == "policyUW"]), nf(pol$hi[pol$term == "policyUW"])),
                 "Sensitivity analyses (overlap sets S-OV1 and S-OV2, other thresholds, total adrenalectomy, policy, design, year, language, risk of bias): Tables S3 and S4. Any-definition (composite) sensitivity: Table S6.", DRAFT))

# ================================================================= TABLE 3 — recovery
rp <- rd("output/recovery_km/rp_recovery_by_stratum.csv")
md <- rd("output/recovery/recovery_median_months.csv")
rp_main <- rp %>% filter(analysis == "main", (df == 3 & frailty == "Gamma") | stratum == "PA")
T3a <- rp_main %>% mutate(so = match(stratum, STRATA), eo = ifelse(str_detect(estimate, "^typical"), 1, ifelse(str_detect(estimate, "^marginal"), 2, 3))) %>%
  arrange(so, eo) %>%
  transmute(Stratum = stratum,
            Method = case_when(eo == 1 ~ "Royston–Parmar, typical cohort (main)", eo == 2 ~ "Royston–Parmar, averaged over cohorts",
                               TRUE ~ "Reconstructed Kaplan–Meier, one cohort (not pooled)"),
            Cohorts = cohorts, `Patients (recovered)` = sprintf("%s (%s)", nf(patients), nf(events)),
            `Median, months (95% CI)` = ci(median, median_lo, median_hi),
            `3 months` = cip(S3, S3_lo, S3_hi), `6 months` = cip(S6, S6_lo, S6_hi), `12 months` = cip(S12, S12_lo, S12_hi), `24 months` = cip(S24, S24_lo, S24_hi))
md_main <- md %>% filter(analysis == "main: published medians with IQR")
T3b <- md_main %>% mutate(so = match(stratum, STRATA)) %>% arrange(so) %>%
  transmute(Stratum = stratum, Method = ifelse(k >= 3, "Pooled published medians (A12)", "Published median, one cohort (not pooled)"),
            Cohorts = k, `Patients (recovered)` = nf(n_ai),
            `Median, months (95% CI)` = ifelse(k >= 3, ci(median_months, lo, hi), sub("–.*$", "", range_of_medians)),
            `3 months` = "", `6 months` = "", `12 months` = "", `24 months` = "")
T3 <- bind_rows(T3a, T3b) %>% mutate(so = match(Stratum, STRATA)) %>% arrange(so) %>% select(-so) %>% mutate(Stratum = blank_rep(Stratum))
names(T3)[6:9] <- paste("Not recovered at", names(T3)[6:9], "% (95% CI)")
mm <- md_main %>% filter(k >= 3)
add_tab("Table3", "Table 3. Recovery of the hypothalamic–pituitary–adrenal axis after unilateral adrenalectomy", T3, part = "main", landscape = TRUE, font = 8,
        widths = c(0.9, 2.6, 0.8, 1.2, 1.4, 1.35, 1.35, 1.35, 1.35),
        foot = c("Royston–Parmar (main analysis for the time course, §7.3 and A13): one-stage flexible parametric model (3 degrees of freedom) with a gamma-frailty random effect for cohort, fitted to individual times reconstructed from the published Kaplan–Meier curves (Guyot method); 'typical cohort' = frailty 1, 'averaged over cohorts' = marginal over the frailty distribution. Not recovered = still on glucocorticoid replacement (or not yet passing the recovery test). Patients at 24 months: the cohorts followed that long.",
                 sprintf("Pooled published medians (A12): random-effects pooling of the log median (variance from the IQR); %s.",
                         paste(sprintf("%s: 95%% PI %s–%s months, I² %s%%, range of cohort medians %s months", mm$stratum, f1(mm$pi_lo), f1(mm$pi_hi), f1(mm$I2, 0), mm$range_of_medians), collapse = "; ")),
                 "PA: one cohort with a curve (17 patients) and one cohort with a published median (4 patients); not pooled (§7.1).",
                 "Pooled percentages of recovered patients as reported by the cohorts (supplementary under A13): Table S7. Sensitivity of the model (degrees of freedom, frailty distribution, overlap set S-OV2, without the claims-data cohort Ahn 2021): Table S9.", DRAFT))

# ================================================================= TABLE 4 — predictors and dose–response
EXPO <- c(ACTH = "Preoperative ACTH", AGE = "Age", BMI = "Body mass index", DST = "1-mg DST cortisol", DURATION = "Disease duration",
          SEX = "Male sex", SIZE = "Tumour size", SURGERY_TYPE = "Cortical-sparing surgery")
scale_lab <- function(x) x %>% str_replace_all("ug/dL", "µg/dL") %>% str_replace("^male vs female$", "male vs female") %>%
  str_replace("^cortical-sparing vs total$", "vs total adrenalectomy")
dst_cut <- function(s) { v <- as.numeric(str_match(s, "DST > ([0-9.]+) vs below")[, 2])
  ifelse(is.na(v), s, sprintf("> %s nmol/L (%s µg/dL) vs lower", formatC(round(v), format = "d"), formatC(v / 27.59, format = "f", digits = 1))) }
pred_lab <- function(exposure, std_scale) case_when(exposure == "SEX" ~ "Male vs female sex", exposure == "SURGERY_TYPE" ~ "Cortical-sparing vs total adrenalectomy",
                                                    TRUE ~ paste0(EXPO[exposure], ", ", dst_cut(scale_lab(std_scale))))
pp_all <- rd("output/predictors/table_predictors_pooled.csv")
pp <- pp_all %>% filter(analysis == "main", k_cohorts >= 2) %>%
  mutate(fo = match(family, c("AI", "recovery")), eo = match(exposure, names(EXPO))) %>% arrange(fo, eo, effect_type, std_scale, adjusted)
T4 <- pp %>% transmute(Outcome = ifelse(family == "AI", "Postoperative AI", "Delayed recovery"), Predictor = EXPO[exposure],
                       `Comparison or unit` = dst_cut(scale_lab(std_scale)), Adjusted = adjusted, Measure = effect_type,
                       `Cohorts (studies)` = sprintf("%d (%d)", k_cohorts, k_studies), `Pooled estimate (95% CI)` = ci(est, lo, hi, 2),
                       `I² (%)` = f1(I2, 0), Note = ifelse(is.na(note) | note == "", "", note))
drs <- rd("output/dose_response/dose_response_summary.csv"); drt <- rd("output/dose_response/dose_response_DST_at_P25_50_75.csv")
T4 <- bind_rows(T4, tibble(Outcome = "Postoperative AI", Predictor = "1-mg DST cortisol, one-stage dose–response",
                           `Comparison or unit` = c("per 1 µg/dL (27.59 nmol/L), linear", "DST cortisol at which P(AI) = 50% (spline)",
                                                    "DST cortisol at which P(AI) = 75% (spline)"),
                           Adjusted = "no", Measure = c("OR", "nmol/L (µg/dL)", "nmol/L (µg/dL)"),
                           `Cohorts (studies)` = sprintf("%d categories (%d)", drs$categories, drs$studies),
                           `Pooled estimate (95% CI)` = c(ci(drs$OR_per_ugdl_linear, drs$OR_lo, drs$OR_hi, 2),
                                                          sprintf("%s (%s)", nf(drt$DST_nmol_spline[drt$P_AI == 0.5]), f1(drt$DST_ugdl_spline[drt$P_AI == 0.5])),
                                                          sprintf("%s (%s)", nf(drt$DST_nmol_spline[drt$P_AI == 0.75]), f1(drt$DST_ugdl_spline[drt$P_AI == 0.75]))),
                           `I² (%)` = "", Note = c(sprintf("non-linearity: Wald p = %s, LRT p = %s", f1(drs$wald_nonlinearity_p, 2), f1(drs$glmm_lrt_nonlinearity_p, 2)), "", ""))) %>%
  mutate(oo = cumsum(c(TRUE, Outcome[-1] != Outcome[-length(Outcome)])), oo = ifelse(Outcome == "Postoperative AI", 1, 2)) %>%
  arrange(oo) %>% select(-oo) %>% mutate(Outcome = blank_rep(Outcome))
n_single <- sum(pp_all$analysis == "main" & pp_all$k_cohorts == 1)
add_tab("Table4", "Table 4. Preoperative predictors of postoperative adrenal insufficiency and of delayed recovery (pooled where at least two cohorts)", T4,
        part = "main", landscape = TRUE, font = 8, widths = c(1.2, 1.9, 2.3, 0.7, 0.7, 1.2, 1.4, 0.6, 2.1),
        foot = c("Pairwise pooling (random effects, REML; DerSimonian–Laird if REML did not converge) of study estimates on a common scale (A6, A7): one estimate per cohort and exposure (A8), pooled when at least two cohorts report it (A9). Direction: postoperative AI, ratio > 1 = higher odds of AI; delayed recovery, ratio > 1 = slower recovery or persisting AI (hazard ratios for recovery inverted where needed). Sex: male vs female (female = reference).",
                 sprintf("%d further exposure–outcome groups have a single estimate and are tabulated in Table S13 with the overlap sensitivity analyses (S-OV1, S-OV2).", n_single),
                 sprintf("Dose–response: one-stage binomial model of category-level counts (%d studies, %d DST categories; natural spline with knots at %s nmol/L; random intercept for study); open bottom category midpoint = upper bound / 2 (A10). P(AI) is already above 25%% at the lowest category, so no DST value corresponds to 25%%. Category rows: Table S14; curve: Figure 3.",
                         drs$studies, drs$categories, drs$knots_nmol),
                 "Recovery moderators pre-specified in §7.3 (sex, extent of surgery), within-study and ecological analyses shown separately: Table S12.", DRAFT))

# ================================================================= TABLE 5 — harms
hm <- rd("output/harms/harms_by_stratum_all_analyses.csv")
OUTH <- c(`adrenal crisis` = "Adrenal crisis", `symptomatic AI` = "Symptomatic AI", `readmission for AI` = "Readmission for AI")
T5 <- hm %>% filter(analysis == "main") %>% mutate(oo = match(outcome, names(OUTH)), so = match(stratum, STRATA)) %>% arrange(oo, so) %>%
  transmute(Outcome = OUTH[outcome], Stratum = stratum, Cohorts = k, `Cohorts with no event` = zero_event_cohorts,
            `Events / patients` = paste0(nf(events), " / ", nf(n)),
            `Bayesian % (95% CrI)` = ifelse(isT(pooled), cip(median, cri_lo, cri_hi, 2), "not pooled (k < 3)"),
            `Crude % (exact 95% CI)` = cip(crude, crude_lo, crude_hi, 2)) %>% mutate(Outcome = blank_rep(Outcome))
add_tab("Table5", "Table 5. Adrenal crisis, symptomatic adrenal insufficiency and readmission for adrenal insufficiency after unilateral adrenalectomy", T5,
        part = "main", landscape = FALSE, font = 8, widths = c(1.4, 0.8, 0.7, 0.9, 1.1, 1.6, 1.6),
        foot = c("Main analysis (pool = yes; overlap rule R69). Bayesian: hierarchical binomial model by stratum (cohorts within strata, partial pooling), posterior median for a typical cohort with 95% CrI; zero-event cohorts are kept (no continuity correction). Crude: pooled count with Clopper–Pearson interval. Cells with fewer than 3 cohorts are tabulated (§7.1).",
                 "Symptomatic AI: the Bayesian estimate for a typical cohort is lower than the crude proportion where a few large cohorts with many events dominate the count (for example MACS); both are shown.",
                 "Sensitivity analyses (S-OV1, S-OV2, without rows recording clinically suspected AI that was not biochemically confirmed): Table S16; cohorts of other or mixed indication, tabulated: Table S17.", DRAFT))

# ================================================================= TABLE 6 — GRADE summary of findings (draft)
gr <- rd("output/bias_grade/grade_draft.csv") %>% mutate(across(c(cell, cap_note, note), ~ coalesce(as.character(.x), "")))
A11_1 <- all(str_detect(gr$status, fixed("A11.1 applied")))
dg <- function(x) case_when(x == 0 ~ "not serious", x == -1 ~ "serious (−1)", x == -2 ~ "very serious (−2)", TRUE ~ as.character(x))
OUTG <- function(o) case_when(str_detect(o, "^Incidence") ~ "Incidence of postoperative AI",
                              str_detect(o, "^Not recovered \\(still on replacement\\), Royston") ~ "Not recovered (still on replacement); Royston–Parmar model",
                              str_detect(o, "^Median time to recovery, Royston") ~ "Median time to recovery, months; Royston–Parmar model",
                              str_detect(o, "^Median time to recovery, pooled published") ~ "Median time to recovery, months; pooled published medians",
                              str_detect(o, "^Not recovered, pooled reported") ~ "Not recovered; pooled reported percentages (supplementary)",
                              str_detect(o, "^Adrenal crisis") ~ "Adrenal crisis", TRUE ~ o)
GSHORT <- function(o) case_when(str_detect(o, "^Incidence") ~ "incidence",
                               str_detect(o, "^Not recovered \\(still on replacement\\), Royston") ~ "not recovered (Royston–Parmar)",
                               str_detect(o, "^Median time to recovery, Royston") ~ "median recovery time (Royston–Parmar)",
                               str_detect(o, "^Median time to recovery, pooled published") ~ "median recovery time (pooled published medians)",
                               str_detect(o, "^Not recovered, pooled reported") ~ "not recovered (pooled reported percentages)",
                               str_detect(o, "^Adrenal crisis") ~ "adrenal crisis", TRUE ~ o)
rowlab <- function(g) sprintf("%s %s%s", g$stratum, GSHORT(g$outcome), ifelse(g$cell == "", "", paste0(", ", g$cell)))
certlab <- function(certainty, cap_note) ifelse(nzchar(cap_note), paste0(str_to_sentence(certainty), " (capped, A11.1)"), str_to_sentence(certainty))
gfmt <- function(g) g %>% transmute(Outcome = OUTG(outcome), Stratum = stratum, `Level or time` = cell,
                                    `Cohorts (patients)` = sprintf("%d (%s)", cohorts, nf(patients)), Estimate = estimate,
                                    `Risk of bias` = dg(risk_of_bias), Inconsistency = dg(inconsistency), Imprecision = dg(imprecision),
                                    Indirectness = dg(indirectness),
                                    `Publication bias` = ifelse(str_detect(publication_bias_note, "not assessable"), "not assessable", dg(publication_bias)),
                                    Certainty = certlab(certainty, cap_note))
gm6 <- gr %>% filter(!str_detect(outcome, "supplementary"))
T6 <- gfmt(gm6) %>% mutate(Outcome = blank_rep(Outcome))
hi_rows <- gm6 %>% filter(certainty_by_rules == "high")
rp_rows <- gm6 %>% filter(str_detect(outcome, "Royston"))
# the rows that are high by the rules: the Royston–Parmar estimate next to the estimate from the other cohorts (GD's check, 26 Nov 2026)
st_of <- function(ids) unique(cohort$study_id[match(ids, cohort$cohort_id)])
indep <- function(r) {
  ids_rp <- unique(km_env$IPD$cohort_id[km_env$IPD$stratum == r$stratum])
  if (r$cell == "") {
    s <- gr %>% filter(str_detect(outcome, "pooled published medians"), stratum == r$stratum); what <- "pooled published medians"
    ids <- rec_env$med_sets[["main: published medians with IQR"]] %>% filter(stratum == r$stratum) %>% pull(cohort_id)
  } else {
    s <- gr %>% filter(str_detect(outcome, "pooled reported percentages"), stratum == r$stratum, cell == r$cell); what <- "pooled reported percentages"
    ids <- rec_env$long %>% filter(stratum == r$stratum, month == as.integer(str_extract(r$cell, "\\d+"))) %>% pull(cohort_id)
  }
  if (nrow(s) != 1) return(NULL)
  stopifnot(length(unique(ids)) == s$cohorts)
  sprintf("%s %s: %s by the model (%d cohorts with a published curve) and %s from the %s of %d cohorts (%d of their studies also in the model)",
          r$stratum, ifelse(r$cell == "", "median recovery time, months", paste("not recovered at", r$cell)), r$estimate, r$cohorts, s$estimate, what, s$cohorts,
          length(intersect(st_of(ids_rp), st_of(ids))))
}
rp_note <- sprintf("Royston–Parmar rows: the model describes the cohorts with a published Kaplan–Meier curve (%s), not every cohort of the stratum; cohorts and patients are those of the model, and inconsistency is judged on the cohorts with a Kaplan–Meier estimate at each time (Table S21).",
                   paste(rp_rows %>% distinct(stratum, cohorts, patients) %>% transmute(s = sprintf("%s %d cohorts, %s patients", stratum, cohorts, nf(patients))) %>% pull(s), collapse = "; "))
hi_note <- if (nrow(hi_rows)) sprintf("%s: %s. For comparison: %s.",
                                      if (A11_1) "Capped at moderate by A11.1 (high by the rules alone)" else "The 'high' ratings follow mechanically from the rules (few cohorts, a model built on reconstructed data) and are not to be read as strong evidence",
                                      paste(rowlab(hi_rows), collapse = "; "),
                                      paste(unlist(lapply(seq_len(nrow(hi_rows)), function(i) indep(hi_rows[i, ]))), collapse = "; ")) else character()
est_rows <- gm6 %>% filter(str_detect(note, "certainty depends on the estimator"))
mg_rows <- gm6 %>% filter(str_detect(note, "close to the rules' limits"))
add_tab("Table6", "Table 6. Certainty of the evidence (GRADE; draft summary of findings)", T6, part = "main", landscape = TRUE, font = 7.5,
        widths = c(2.3, 0.7, 0.8, 1.0, 1.7, 0.9, 1.0, 0.9, 0.9, 1.0, 0.8),
        foot = c(paste0("DRAFT judgements by the pre-specified rules A11 (accepted by CF on 25 Nov 2026): start at high certainty; thresholds — incidence and not recovered 10% and 50%, adrenal crisis 1% and 5%, median recovery 3 and 12 months; risk of bias −1 if at least half the patients come from high-risk cohorts (Hoy overall); inconsistency −1 if two cohorts have point estimates in different zones and non-overlapping 95% CIs, −2 if such a pair is two zones apart (an estimate exactly on a threshold belongs to the zone above it); imprecision −1 for each threshold that lies strictly inside the pooled interval (a limit equal to a threshold does not count); indirectness −1 for level-3 definitions (replacement beyond POD 7) only; publication bias judged only where at least 10 cohorts and the tests are interpretable (Egger and Peters p < 0.10).",
                        if (A11_1) " A11.1 (26 Nov 2026): Royston–Parmar estimates fitted to individual data reconstructed from published Kaplan–Meier curves are capped at moderate when fewer than 10 cohorts contribute (reconstruction error, between-cohort heterogeneity and the selection of cohorts with a published curve)." else "",
                        " Checked by GD on 26 Nov 2026. Risk of bias: the Hoy overall ratings of GD and NL (independent, AI-assisted with human review), disagreements arbitrated by CF (Table S18)."),
                 rp_note, hi_note,
                 if (nrow(est_rows)) sprintf("The certainty depends on the estimator for %s; Table S21 gives the rating with each estimator.", paste(rowlab(est_rows), collapse = "; ")) else character(),
                 if (nrow(mg_rows)) sprintf("Close to the rules' limits (GD's check): %s; the margins are in Table S21.", paste(rowlab(mg_rows), collapse = "; ")) else character(),
                 "Supplementary outcome (pooled reported percentages) and the notes behind every judgement: Table S21.", DRAFT))

# ================================================================= FIGURE 1 — PRISMA 2020 flow
pc <- rd(file.path(PD, "PRISMA_counts_screening_2026-11-25.csv"))
pv <- function(stream_prefix, step, box) {
  x <- pc %>% filter(str_starts(stream, fixed(stream_prefix)), step == !!step, box == !!box)
  if (nrow(x) != 1) stop(sprintf("PRISMA count not found once: %s | %s | %s", stream_prefix, step, box)); x$n }
pre <- pc %>% filter(str_detect(box, "^records from")) %>% mutate(src = str_remove(box, "^records from "))
rsn <- rd(file.path(PD, "PRISMA_fulltext_exclusion_reasons_2026-11-25.csv")) %>% filter(step == "all steps of this stream")
# extraction stage (Study_index): reason groups for the 46 studies excluded after full-text inclusion (assigned by Claude from the notes; for CF to check)
EXGRP <- list(
  "fewer than 10 patients in every stratum (§3.2, R14)" = c("Albiger_2015", "Bernini_2003", "Brauckhoff_2003", "Chausova_2014", "Chen_2009", "Gong_2018",
    "Gunlusoy_2004", "Hu_2016", "Inoue_2012", "Kamenicky_2007", "Knezevic_2023", "Kobayashi_1990", "Kobayashi_1993", "Lerch_1993", "Li_2011c",
    "Lisitsyn_2023", "Liu_2013", "Liu_2023", "Lui_2025", "Lv_2022", "Muth_2011", "Piramide_2023", "Reincke_1992", "Shen_2015", "Song_2011",
    "Wang_2021c", "Ye_2020", "Zhao_2011"),
  "indication or operation outside the review (R1)" = c("Bi_2003", "Bischoff_1997", "Fiore_2022", "Gao_2012"),
  "eligible patients < 80% and not separable, or no usable AI outcome for the eligible group" = c("He_2010", "Neumann_1999", "Shan_2019", "Shen_2012b"),
  "no review outcome and no steroid policy (R1(b))" = c("Araujo-Castro_2021", "Hellstrom_1997", "Li_2011a"),
  "patients selected for established AI (treatment comparison; R51(f))" = c("Sandooja_2025", "Xu_2016"),
  "preprint with the outcome listed without a count" = c("Gong_2023"),
  "data-integrity concern (report 12 §11; R69(h))" = c("Zhao_2014", "Zhao_2015a", "Chu_2018", "Song_2015"))
exs <- study_index %>% filter(str_detect(status, "excluded|class E")) %>%
  left_join(tibble(study_id = unlist(EXGRP), reason_group = rep(names(EXGRP), lengths(EXGRP))), by = "study_id")
stopifnot(nrow(exs) == 46, !any(is.na(exs$reason_group)), !anyDuplicated(unlist(EXGRP)), nrow(study_index) == 484)
inc_rows <- pv("ALL", "full text: all streams", "reports included at full text (= Study_index rows)")
stopifnot(inc_rows == nrow(study_index), inc_rows - nrow(exs) == nrow(study), nrow(study) == 438)
ex_tab <- exs %>% count(reason_group) %>% arrange(desc(n))
stage_lab <- function(s) case_when(str_detect(s, "data lock") ~ "data lock (20 Nov 2026)", str_detect(s, "class E") ~ "data-yield probe (class E)",
                                   TRUE ~ "extraction")
write_excel_csv(exs %>% transmute(study_id, rayyan_id, status, stage = stage_lab(status), reason_group, note), file.path(PD, "PRISMA_extraction_exclusions_2026-11-25.csv"))
n_main_st <- length(studies_main)
by_an <- sapply(main_sets, function(x) n_distinct(cohort$study_id[cohort$cohort_id %in% x]))
# box texts
A <- function(b) pv("A.", "full text: all steps of this stream", b); B <- function(b) pv("B.", "full text: all steps of this stream", b)
C <- function(b) pv("C.", "full text: all steps of this stream", b)
# a stream with no ongoing or awaiting studies has no row for them (11a writes those rows only when the count is not 0)
pv_ong <- function(stream_prefix, b) { if (str_starts(b, "ongoing studies") &&
  nrow(pc %>% filter(str_starts(stream, fixed(stream_prefix)), step == "full text: all steps of this stream", box == !!b)) == 0) 0 else
  pv(stream_prefix, "full text: all steps of this stream", b) }
Dg <- function(b) pv_ong("D.", b)
AW <- "ongoing studies / awaiting classification: of which awaiting classification"
src_line <- function(stream_prefix, order) { x <- pre %>% filter(str_starts(stream, fixed(stream_prefix))); x <- x[match(order, x$src), ]
  paste(sprintf("%s %s", x$src, nf(x$n)), collapse = "; ") }
id7 <- pv("A.", "identification", "records identified (exported)"); id11 <- pv("B.", "identification", "records identified")
id_rg <- pv("D.", "identification", "records identified")
rem7 <- pv("A.", "identification", "duplicates removed (DOI, PMID, normalised title)") + pv("A.", "identification", "duplicates deleted in Rayyan")
in7_11 <- pv("B.", "identification", "already in the 7-8 Sep search set (screened there)") +
  pv("B.", "identification", "registrations already in the 7-8 Sep search set, found on 28 Nov 2026 (counted there)")
rem11 <- in7_11 + pv("B.", "identification", "duplicates across sources")
dup_rg <- pv("D.", "identification", "duplicates (one row per trial)")
seen_rg <- pv("D.", "identification", "already screened in the update search of 20 Nov 2026 (a copy of the registration)") +
  pv("D.", "identification", "already screened in the 7-8 Sep search set (a copy of the registration)")
rem_rg <- dup_rg + seen_rg
scr7 <- pv("A.", "screening", "records screened (title/abstract)"); scr11 <- pv("B.", "screening", "records screened (title/abstract)")
scr_rg <- pv("D.", "screening", "records screened (title/abstract)")
ex7 <- pv("A.", "screening", "records excluded at title/abstract (total)"); ex11 <- pv("B.", "screening", "update search: records excluded at title/abstract (total)")
ex_rg <- pv("D.", "screening", "registers: records excluded at title/abstract (total)")
ai7 <- pv("A.", "screening", "excluded by the AI first pass alone (no human read; protocol §5.3)")
rule7 <- pv("A.", "screening", "audit extension: excluded by title rules") + pv("A.", "screening", "audit extension: excluded by blind AI triage of title and visible abstract")
ai11 <- pv("B.", "screening", "update search: audit extension, excluded at the blind AI re-read")
ai_rg <- pv("D.", "screening", "registers: excluded by the AI first pass alone (no human read)")
hum_db <- (ex7 - ai7 - rule7) + (ex11 - ai11) + (ex_rg - ai_rg)
L <- function(b) pv_ong("A.", b) + pv_ong("B.", b) + pv_ong("D.", b)       # left column: databases and registers
await_L <- L(AW); ongo_L <- L("ongoing studies / awaiting classification") - await_L
cit_id <- pv("C.", "identification", "citation searching: distinct works"); gs_id <- pv("C.", "identification", "Google Scholar: first 200 records by relevance")
cited <- pv("C.", "identification", "studies cited by update-search records and found by no search (P3; by hand)")
cit_rm <- sum(pc$n[str_starts(pc$stream, "C.") & str_detect(pc$box, "^citation searching, removed before screening")])
gs_rm <- pv("C.", "identification", "Google Scholar, removed before screening: already an Include or in another set")
off <- pv("C.", "identification", "citation searching, removed before screening: off topic (not about adrenal surgery)")
cit_scr <- pv("C.", "screening", "citation searching: records screened"); gs_scr <- pv("C.", "screening", "Google Scholar: records screened")
cit_ex <- pv("C.", "screening", "citation searching: records excluded at title/abstract (total)"); gs_ex <- pv("C.", "screening", "Google Scholar: records excluded at title/abstract (total)")
ai_cit <- pv("C.", "screening", "citation searching: audit extension, excluded at the blind AI re-read")
SHORT <- c(E1 = "not adrenalectomy", E2 = "bilateral or not separable", E3 = "other excluded cause only", E4 = "no AI-related outcome",
           E5 = "no defined denominator", E6 = "children or pregnancy only", E7 = "animal or in vitro", E8 = "other report of an Include",
           E9 = "abstract without numbers")
reason_lines <- function(streams) { r <- rsn %>% filter(substr(stream, 1, 2) %in% streams) %>% group_by(reason) %>% summarise(n = sum(n), .groups = "drop") %>%
  arrange(reason); sprintf("  %s %s (%s)", r$reason, SHORT[r$reason], nf(r$n)) }
XSHORT <- c("fewer than 10 patients in every stratum (§3.2, R14)" = "fewer than 10 patients in every stratum",
            "indication or operation outside the review (R1)" = "indication or operation outside the review",
            "eligible patients < 80% and not separable, or no usable AI outcome for the eligible group" = "eligible patients < 80%, not separable",
            "no review outcome and no steroid policy (R1(b))" = "no review outcome or steroid policy",
            "patients selected for established AI (treatment comparison; R51(f))" = "patients selected for established AI",
            "preprint with the outcome listed without a count" = "preprint without a count",
            "data-integrity concern (report 12 §11; R69(h))" = "data-integrity concern")
stopifnot(all(ex_tab$reason_group %in% names(XSHORT)))
W <- function(s, width, exdent = 2) unlist(lapply(s, function(x) { lead <- str_extract(x, "^ *"); paste0(lead, strwrap(str_trim(x), width - nchar(lead), exdent = exdent)) }))
COLS <- list(LM = c(0.40, 2.40, 45), LS = c(2.52, 4.20, 40), RM = c(4.35, 5.88, 36), RS = c(6.00, 7.45, 34), IW = c(0.40, 5.88, 140), XB = c(3.00, 7.45, 112),
             I2 = c(0.40, 4.00, 80), HL = c(0.40, 4.20, 80), HR = c(4.35, 7.45, 60))
bx <- function(id, col, lines, fill = "white", bold = FALSE) { cc <- COLS[[col]]
  tibble(id = id, x0 = cc[1], x1 = cc[2], fill = fill, bold = bold, txt = paste(W(lines, cc[3]), collapse = "\n")) }
boxes <- bind_rows(
  bx("hL", "HL", "Identification of studies via databases and registers", "#d9e2f3", TRUE),
  bx("hR", "HR", "Identification of studies via other methods", "#e2e2e2", TRUE),
  bx("L1", "LM", c(sprintf("Records identified (n = %s)", nf(id7 + id11 + id_rg)),
                   sprintf("7–8 Sep 2026 (n = %s): %s", nf(id7), src_line("A.", c("PubMed (MEDLINE)", "Embase (Ovid)", "Scopus", "Web of Science SCIE", "CNKI (unique)", "Wanfang")) %>%
                             str_replace(" \\(MEDLINE\\)", "") %>% str_replace(" \\(Ovid\\)", "") %>% str_replace(" SCIE", "") %>% str_replace(" \\(unique\\)", "")),
                   sprintf("Update, 20 Nov 2026 (n = %s): %s", nf(id11), src_line("B.", c("PubMed", "Embase", "Scopus", "WoS", "CNKI", "Wanfang", "CENTRAL", "EuropePMC preprints", "ClinicalTrials.gov", "ICTRP")) %>%
                             str_replace("WoS", "Web of Science") %>% str_replace("EuropePMC preprints", "Europe PMC preprints")),
                   sprintf("Trial registers, no date limit, 28 Nov 2026 (n = %s): %s", nf(id_rg), src_line("D.", c("ClinicalTrials.gov", "ICTRP"))))),
  bx("L1s", "LS", c(sprintf("Records removed before screening (n = %s):", nf(rem7 + rem11 + rem_rg)), sprintf("  duplicates, 7–8 Sep (n = %s)", nf(rem7)),
                    sprintf("  update: duplicates (n = %s)", nf(pv("B.", "identification", "duplicates across sources"))),
                    sprintf("  update: already in the 7–8 Sep set (n = %s)", nf(in7_11)),
                    sprintf("  registers: duplicates (n = %s)", nf(dup_rg)),
                    sprintf("  registers: already screened in the 7–8 Sep or update set (n = %s)", nf(seen_rg)))),
  bx("R1", "RM", c("Records identified from:", sprintf("  citation searching (n = %s distinct works)", nf(cit_id)), sprintf("  Google Scholar, first 200 (n = %s)", nf(gs_id)),
                   sprintf("  studies cited by update-search records (n = %s)", nf(cited)))),
  bx("R1s", "RS", c(sprintf("Removed before screening (n = %s):", nf(cit_rm + gs_rm)),
                    sprintf("  already Includes or screened in the database searches (n = %s)", nf(cit_rm - off + gs_rm)),
                    sprintf("  not about adrenal surgery, keyword rule (n = %s)", nf(off)))),
  bx("L2", "LM", c(sprintf("Records screened (n = %s)", nf(scr7 + scr11 + scr_rg)), sprintf("  7–8 Sep (n = %s); update (n = %s); registers (n = %s)", nf(scr7), nf(scr11), nf(scr_rg)),
                   "AI first pass (Claude) on every record; humans screened the AI keeps, audit samples of AI excludes and the audit extensions")),
  bx("L2s", "LS", c(sprintf("Records excluded (n = %s):", nf(ex7 + ex11 + ex_rg)), sprintf("  by human reviewers (n = %s)", nf(hum_db)),
                    sprintf("  by the AI first pass or a blind AI re-read, no human read (n = %s)", nf(ai7 + ai11 + ai_rg)),
                    sprintf("  by title rules or AI triage, audit extension (n = %s)", nf(rule7)))),
  bx("R2", "RM", c(sprintf("Records screened (n = %s)", nf(cit_scr + gs_scr)), sprintf("  citation searching (n = %s)", nf(cit_scr)), sprintf("  Google Scholar (n = %s)", nf(gs_scr)))),
  bx("R2s", "RS", c(sprintf("Records excluded (n = %s):", nf(cit_ex + gs_ex)), sprintf("  by human reviewers (n = %s)", nf(cit_ex + gs_ex - ai_cit)),
                    sprintf("  by blind AI re-read, no human read (n = %s)", nf(ai_cit)))),
  bx("L3", "LM", sprintf("Reports sought for retrieval (n = %s)", nf(L("reports sought for retrieval")))),
  bx("L3s", "LS", sprintf("Reports not retrieved (n = %s)", nf(L("reports not retrieved")))),
  bx("R3", "RM", sprintf("Reports sought for retrieval (n = %s)", nf(C("reports sought for retrieval")))),
  bx("R3s", "RS", sprintf("Reports not retrieved (n = %s)", nf(C("reports not retrieved")))),
  bx("L4", "LM", sprintf("Reports assessed for eligibility (n = %s)", nf(L("reports assessed for eligibility")))),
  bx("L4s", "LS", c(sprintf("Reports excluded (n = %s):", nf(L("reports excluded"))), reason_lines(c("A.", "B.", "D.")),
                    sprintf("Ongoing studies, registered without results (n = %s)", nf(ongo_L)),
                    sprintf("Awaiting classification, completed without results (n = %s)", nf(await_L)))),
  bx("R4", "RM", sprintf("Reports assessed for eligibility (n = %s)", nf(C("reports assessed for eligibility")))),
  bx("R4s", "RS", c(sprintf("Reports excluded (n = %s):", nf(C("reports excluded"))), reason_lines("C."),
                    sprintf("Awaiting classification, partial text (n = %s)", nf(C("ongoing studies / awaiting classification"))))),
  bx("I1", "IW", sprintf("Reports included at full text (n = %s): databases and registers %s (7–8 Sep %s, update %s, registers %s); other methods %s", nf(inc_rows),
                         nf(L("reports included")), nf(A("reports included")), nf(B("reports included")), nf(Dg("reports included")), nf(C("reports included"))), "#fff2cc"),
  bx("X", "XB", c(sprintf("Excluded at data extraction or data lock (n = %d):", nrow(exs)),
                  paste0("  ", paste(sprintf("%s (%d)", XSHORT[ex_tab$reason_group], ex_tab$n), collapse = "; ")))),
  bx("I2", "I2", sprintf("Studies included in the review (n = %s; %s cohorts)", nf(nrow(study)), nf(nrow(cohort))), "#fff2cc", TRUE),
  bx("I3", "IW", c(sprintf("Studies with data in at least one main analysis (n = %s):", nf(n_main_st)),
                   sprintf("  incidence %d; recovery %d; predictors and dose–response %d; harms %d; diagnostic accuracy, tabulated, %d",
                           by_an[["incidence"]], by_an[["recovery"]], by_an[["predictors"]], by_an[["harms"]], by_an[["dta"]])), "#e2f0d9"))
LH <- 0.1    # inches per text line (6.3 pt, line height 0.92)
boxes <- boxes %>% mutate(h = (str_count(txt, "\n") + 1) * LH + 0.1, y0 = NA_real_, y1 = NA_real_)
ROWS <- list(c("hL", "hR"), c("L1", "L1s", "R1", "R1s"), c("L2", "L2s", "R2", "R2s"), c("L3", "L3s", "R3", "R3s"), c("L4", "L4s", "R4", "R4s"),
             "I1", "X", "I2", "I3")
ycur <- 0.08
for (r_ in ROWS) { i <- boxes$id %in% r_; hh <- max(boxes$h[i]); boxes$y0[i] <- ycur; boxes$y1[i] <- ycur + hh; ycur <- ycur + hh + ifelse(identical(r_, "I1") || identical(r_, "X"), 0.16, 0.24) }
H1 <- ycur
B_ <- function(id) boxes[boxes$id == id, ]
cx <- function(id) (B_(id)$x0 + B_(id)$x1) / 2; cy <- function(id) (B_(id)$y0 + B_(id)$y1) / 2
XC <- 1.4   # x of the vertical connector in the lower part
arr <- bind_rows(
  bind_rows(lapply(list(c("L1", "L2"), c("L2", "L3"), c("L3", "L4"), c("R1", "R2"), c("R2", "R3"), c("R3", "R4")), function(a)
    tibble(x = cx(a[1]), y = B_(a[1])$y1, xend = cx(a[1]), yend = B_(a[2])$y0))),
  bind_rows(lapply(list(c("L1", "L1s"), c("L2", "L2s"), c("L3", "L3s"), c("L4", "L4s"), c("R1", "R1s"), c("R2", "R2s"), c("R3", "R3s"), c("R4", "R4s")), function(a)
    tibble(x = B_(a[1])$x1, y = cy(a[1]), xend = B_(a[2])$x0, yend = cy(a[1])))),
  tibble(x = c(cx("L4"), cx("R4"), XC, XC), y = c(B_("L4")$y1, B_("R4")$y1, B_("I1")$y1, B_("I2")$y1),
         xend = c(cx("L4"), cx("R4"), XC, XC), yend = c(B_("I1")$y0, B_("I1")$y0, B_("I2")$y0, B_("I3")$y0)),
  tibble(x = XC, y = cy("X"), xend = B_("X")$x0, yend = cy("X")))
phase <- tibble(lab = c("Identification", "Screening", "Included"), y0 = c(B_("L1")$y0, B_("L2")$y0, B_("I1")$y0), y1 = c(B_("L1")$y1, B_("L4")$y1, B_("I3")$y1))
g1 <- ggplot() +
  geom_rect(data = boxes, aes(xmin = x0, xmax = x1, ymin = y0, ymax = y1, fill = I(fill)), colour = "grey30", linewidth = 0.3) +
  geom_text(data = boxes %>% filter(!bold), aes(x = x0 + 0.05, y = y0 + 0.05, label = txt), hjust = 0, vjust = 1, size = 6.3 / .pt, family = FONT, lineheight = 0.92) +
  geom_text(data = boxes %>% filter(bold), aes(x = (x0 + x1) / 2, y = (y0 + y1) / 2, label = txt), hjust = 0.5, vjust = 0.5, size = 7 / .pt,
            family = FONT, fontface = "bold", lineheight = 0.92) +
  geom_segment(data = arr, aes(x = x, y = y, xend = xend, yend = yend), arrow = arrow(length = unit(0.055, "in"), type = "closed"), linewidth = 0.3, colour = "grey20") +
  geom_rect(data = phase, aes(xmin = 0.05, xmax = 0.28, ymin = y0, ymax = y1), fill = "#9dc3e6", colour = NA) +
  geom_text(data = phase, aes(x = 0.165, y = (y0 + y1) / 2, label = lab), angle = 90, size = 7 / .pt, family = FONT, fontface = "bold") +
  scale_y_reverse(limits = c(H1, 0), expand = c(0, 0)) + scale_x_continuous(limits = c(0, 7.5), expand = c(0, 0)) + theme_void() +
  theme(plot.background = element_rect(fill = "white", colour = NA))
save_plot(g1, "Figure1_PRISMA_flow", 7.5, H1)
pr_fig_tab <- tibble(Box = c("Records identified, databases and registers", "  7–8 Sep 2026 search", "  update search, 20 Nov 2026",
                             "  trial registers searched again without a date limit, 28 Nov 2026",
                             "Records removed before screening (databases and registers)", "Records screened (databases and registers)",
                             "Records excluded (databases and registers)",
                             "  by human reviewers", "  by the AI first pass or a blind AI re-read alone", "  by title rules or AI triage (audit extension)",
                             "Reports sought (databases and registers)", "Reports not retrieved (databases and registers)",
                             "Reports assessed (databases and registers)", "Reports excluded (databases and registers)",
                             "Ongoing studies, registered without results (databases and registers)",
                             "Awaiting classification, completed without results (databases and registers)",
                             "Records identified, other methods: citation searching (distinct works)", "  Google Scholar",
                             "  studies cited by update-search records", "Removed before screening (other methods)", "Records screened (other methods)",
                             "Records excluded (other methods)", "Reports sought (other methods)", "Reports not retrieved (other methods)",
                             "Reports assessed (other methods)", "Reports excluded (other methods)", "Awaiting classification (other methods)",
                             "Reports included at full text", "Excluded at data extraction", "Studies included in the review", "Cohorts",
                             "Studies with data in at least one main analysis"),
                     n = c(id7 + id11 + id_rg, id7, id11, id_rg, rem7 + rem11 + rem_rg, scr7 + scr11 + scr_rg, ex7 + ex11 + ex_rg, hum_db,
                           ai7 + ai11 + ai_rg, rule7, L("reports sought for retrieval"), L("reports not retrieved"),
                           L("reports assessed for eligibility"), L("reports excluded"), ongo_L, await_L,
                           cit_id, gs_id, cited, cit_rm + gs_rm, cit_scr + gs_scr, cit_ex + gs_ex,
                           C("reports sought for retrieval"), C("reports not retrieved"), C("reports assessed for eligibility"), C("reports excluded"),
                           C("ongoing studies / awaiting classification"), inc_rows, nrow(exs), nrow(study), nrow(cohort), n_main_st))
stopifnot(id7 + id11 + id_rg - rem7 - rem11 - rem_rg == scr7 + scr11 + scr_rg, cit_id + gs_id - cit_rm - gs_rm == cit_scr + gs_scr,
          scr7 + scr11 + scr_rg - ex7 - ex11 - ex_rg == L("reports sought for retrieval"),
          L("reports sought for retrieval") == L("reports not retrieved") + L("reports excluded") + L("ongoing studies / awaiting classification") + L("reports included"),
          cit_scr + gs_scr - cit_ex - gs_ex + cited == C("reports sought for retrieval"))
write_excel_csv(pr_fig_tab, file.path(PD, "PRISMA_counts_in_Figure1_2026-11-25.csv"))
add_fig("Figure1", "Figure 1. Study selection (PRISMA 2020 flow diagram; DRAFT counts for the authors to verify)",
        c("Counts computed from the final decision files of every screening step (analysis/11a_prisma_counts.py) and from Study_index of the data lock; every count and its source: Table S1; studies excluded after full-text inclusion: Table S2. AI first pass: a large language model (Claude, Anthropic) screened every record against the written criteria (protocol §5.3); no record was included by the AI alone.",
          "Exclusion reasons at full text: E1 not adrenalectomy; E2 bilateral only or unilateral results not separable; E3 carcinoma, ACTH-dependent or other excluded cause only; E4 no adrenal-insufficiency, HPA, replacement, test or crisis outcome; E5 no defined denominator; E6 children or pregnancy only; E8 other report of an included study (linked and counted once); E9 conference abstract without numbers.",
          sprintf("Trial registers: the browser searches of ClinicalTrials.gov and ICTRP on 7 Sep 2026 were not imported and their screening is not documented, and the update search covered registrations from 7 Sep 2026 only, so both registers were searched again without a date limit on 28 Nov 2026 and the %s trials not screened before were screened with the same workflow (searches/registers_2026-11-28/). Registrations that came with the database searches (ClinicalTrials.gov records in Embase, registry records in CENTRAL) are counted with them: the %s ClinicalTrials.gov registrations of the 7–8 Sep set that reached full text were assessed on the registration (28 Nov 2026), and %s registrations screened both in the 7–8 Sep set and in the update are counted once, in the 7–8 Sep search. A registration of an eligible study without results is listed as ongoing, or as awaiting classification when the study was completed without results or a report.",
                  nf(scr_rg), nf(A("registrations assessed on the registration (CF 28 Nov 2026 09:09)")), nf(pv("B.", "identification", "registrations already in the 7-8 Sep search set, found on 28 Nov 2026 (counted there)")))),
        "Figure1_PRISMA_flow", 7.5, H1, part = "main")

# ================================================================= FIGURE 2 — forest plots of incidence (main analysis)
bm <- ba %>% filter(analysis == "main", stratum %in% STRATA)
fd <- inc_main %>% mutate(stratum = factor(stratum, levels = STRATA), level = as.character(definition_level)) %>% rowwise() %>%
  mutate(p = ai_events / n_ascertainable, p_lo = binci(ai_events, n_ascertainable)[1], p_hi = binci(ai_events, n_ascertainable)[2]) %>% ungroup() %>%
  group_by(level, stratum) %>% arrange(desc(p), .by_group = TRUE) %>%
  mutate(dupl = duplicated(study_id) | duplicated(study_id, fromLast = TRUE),
         lab = paste0(slab(study_id), ifelse(dupl, paste0(" (", str_extract(cohort_id, "[^_]+$"), ")"), ""))) %>% ungroup()
chk2 <- fd %>% group_by(level, stratum) %>% summarise(k = n(), ev = sum(ai_events), n = sum(n_ascertainable), .groups = "drop") %>%
  left_join(bm %>% mutate(level = str_extract(level, "\\d"), stratum = factor(stratum, levels = STRATA)) %>% select(level, stratum, k_b = k, ev_b = events, n_b = n),
            by = c("level", "stratum"))
stopifnot(all(chk2$k == chk2$k_b), all(chk2$ev == chk2$ev_b), all(chk2$n == chk2$n_b))
pool2 <- bm %>% filter(pooled %in% c(TRUE, "TRUE")) %>% transmute(level = str_extract(level, "\\d"), stratum = factor(stratum, levels = STRATA),
                                                                   lab = sprintf("Pooled, k = %d", k), p = median, p_lo = cri_lo, p_hi = cri_hi, pi_lo, pi_hi)
fdd <- bind_rows(fd %>% transmute(level, stratum, lab = sprintf("%s  %d/%d", lab, ai_events, n_ascertainable), p, p_lo, p_hi, kind = "cohort", n = n_ascertainable),
                 pool2 %>% mutate(kind = "pooled")) %>%
  mutate(lvl = paste("Level", level), txt = ifelse(kind == "pooled", sprintf("%s (%s–%s)", f1(100 * p), f1(100 * p_lo), f1(100 * p_hi)),
                                                  sprintf("%s (%s–%s)", f1(100 * p), f1(100 * p_lo), f1(100 * p_hi)))) %>%
  group_by(lvl, stratum) %>% mutate(ord = ifelse(kind == "pooled", 999, row_number())) %>% ungroup() %>%
  mutate(y = factor(paste(lvl, stratum, sprintf("%03d", ord), lab, sep = "|")))
fdd$y <- factor(fdd$y, levels = rev(sort(levels(fdd$y))))
g2 <- ggplot(fdd, aes(x = p, y = y)) +
  geom_segment(data = fdd %>% filter(kind == "pooled"), aes(x = pi_lo, xend = pi_hi, yend = y), colour = NAVY, linewidth = 0.35, linetype = "22") +
  geom_errorbar(aes(xmin = p_lo, xmax = p_hi), width = 0, orientation = "y", colour = ifelse(fdd$kind == "pooled", NAVY, GREY), linewidth = ifelse(fdd$kind == "pooled", 0.9, 0.4)) +
  geom_point(data = fdd %>% filter(kind == "cohort"), aes(size = n), shape = 15, colour = "grey15") +
  geom_point(data = fdd %>% filter(kind == "pooled"), shape = 23, size = 2.4, fill = NAVY, colour = NAVY) +
  geom_text(aes(x = 1.04, label = txt), hjust = 0, size = 5.6 / .pt, family = FONT, colour = ifelse(fdd$kind == "pooled", NAVY, "grey15")) +
  scale_size_area(max_size = 2.6, guide = "none") +
  scale_y_discrete(labels = function(x) str_replace(x, "^([^|]*\\|){3}", "")) +
  scale_x_continuous(labels = function(x) paste0(100 * x), breaks = seq(0, 1, 0.25), limits = c(0, 1.3), expand = c(0, 0.01)) +
  facet_grid(rows = vars(lvl, stratum), scales = "free_y", space = "free_y", switch = "y") +
  coord_cartesian(xlim = c(0, 1), clip = "off") +
  labs(x = "Incidence of postoperative adrenal insufficiency, % (cohorts: exact 95% CI; pooled: Bayesian posterior median, 95% CrI, dashed 95% PI)", y = NULL) +
  TH + theme(strip.placement = "outside", strip.text.y.left = element_text(angle = 0, size = 6.5), axis.text.y = element_text(size = 5.8),
             panel.spacing.y = unit(0.08, "lines"), plot.margin = margin(4, 62, 4, 4), axis.title.x = element_text(size = 7))
H2 <- 0.75 + 0.118 * nrow(fdd) + 0.05 * n_distinct(paste(fdd$lvl, fdd$stratum))
save_plot(g2, "Figure2_forest_incidence", 7.0, H2)
add_fig("Figure2", "Figure 2. Incidence of postoperative adrenal insufficiency by definition level and stratum: cohorts and pooled estimates (main analysis)",
        c(sprintf("Each square is one cohort (size proportional to the number of patients; label = study, AI events / patients) with its exact 95%% CI; the numbers on the right are the percentage and 95%% CI. Pooled (diamond): Bayesian hierarchical model, posterior median for a typical cohort with 95%% CrI (solid) and 95%% prediction interval for a new cohort (dashed), shown for cells with at least 3 cohorts (§7.1). %d cohort-level rows from %d studies.",
                  nrow(fd), n_distinct(fd$study_id)),
          "Level 1: stimulation test; level 2: morning cortisol below a threshold; level 3: replacement continued beyond postoperative day 7. Abbreviations as in Table 1."),
        "Figure2_forest_incidence", 7.0, H2, part = "main")

# ================================================================= FIGURE 3 — DST dose–response
abs_tab <- dr_env$abs_tab; dd3 <- dr_env$d %>% mutate(p = cases / n)
g3 <- ggplot(abs_tab, aes(dose)) +
  annotate("rect", xmin = 50, xmax = 138, ymin = -Inf, ymax = Inf, fill = "grey93") +
  geom_vline(xintercept = c(50, 138), colour = "grey60", linewidth = 0.3, linetype = "dotted") +
  geom_ribbon(aes(ymin = p_spline_lo, ymax = p_spline_hi), fill = NAVY, alpha = 0.15) +
  geom_line(aes(y = p_spline), colour = NAVY, linewidth = 0.8) + geom_line(aes(y = p_linear), colour = "grey35", linetype = "dashed", linewidth = 0.5) +
  geom_point(data = dd3, aes(x = dose, y = p, size = n), shape = 21, fill = "white", colour = "grey20", stroke = 0.4) +
  scale_size_area(max_size = 5, name = "Patients in\nthe category") +
  scale_y_continuous(labels = function(x) paste0(100 * x, "%"), limits = c(0, 1), expand = c(0.01, 0)) +
  scale_x_continuous(limits = c(0, 300), breaks = seq(0, 300, 50), sec.axis = sec_axis(~ . / 27.59, name = "1-mg DST cortisol (µg/dL)", breaks = 0:10)) +
  labs(x = "Preoperative 1-mg dexamethasone suppression test (DST) cortisol (nmol/L)", y = "Probability of postoperative adrenal insufficiency") +
  annotate("text", x = 94, y = 0.98, label = "1.8–5 µg/dL", size = 6.3 / .pt, family = FONT, colour = "grey30") + TH
save_plot(g3, "Figure3_dose_response_DST", 6.0, 4.0)
add_fig("Figure3", "Figure 3. Preoperative DST cortisol and the probability of postoperative adrenal insufficiency (one-stage dose–response)",
        c(sprintf("Curve: one-stage binomial mixed model of the category-level counts (%d studies, %d categories; random intercept for study) with a natural cubic spline (knots at %s nmol/L) and its 95%% CI (shaded); dashed: linear model (OR %s per 1 µg/dL, 95%% CI %s–%s). Circles: observed proportion in each DST category, plotted at the category midpoint (open bottom category: upper bound / 2, A10), area proportional to the number of patients. Non-linearity: Wald p = %s; likelihood-ratio p = %s.",
                  drs$studies, drs$categories, drs$knots_nmol, f1(drs$OR_per_ugdl_linear, 2), f1(drs$OR_lo, 2), f1(drs$OR_hi, 2),
                  f1(drs$wald_nonlinearity_p, 2), f1(drs$glmm_lrt_nonlinearity_p, 2)),
          "Shaded band: DST cortisol 50–138 nmol/L (1.8–5 µg/dL), the range that defines MACS. The pre-specified second panel (DST cortisol and median recovery time) is not estimable: no study reported recovery by DST category with times."),
        "Figure3_dose_response_DST", 6.0, 4.0, part = "main")

# ================================================================= FIGURE 4 — recovery curves (Royston–Parmar)
IPD <- km_env$IPD
kmc <- bind_rows(lapply(split(IPD, IPD$cohort_id), function(d) {
  f <- survfit(Surv(time, event) ~ 1, data = d); tibble(cohort_id = d$cohort_id[1], stratum = d$stratum[1], time = c(0, f$time), S = c(1, f$surv)) }))
cv <- bind_rows(km_env$curves) %>% mutate(estimate = ifelse(str_detect(estimate, "^typical"), "typical", "marginal"))
rp_t <- rp_main %>% filter(str_detect(estimate, "^typical")) ; pa_r <- rp_main %>% filter(stratum == "PA")
lab4 <- bind_rows(rp_t %>% transmute(stratum, txt = sprintf("%d cohorts, %s patients\nmedian %s months (%s–%s)", cohorts, nf(patients), f1(median), f1(median_lo), f1(median_hi))),
                  pa_r %>% transmute(stratum, txt = sprintf("1 cohort, %d patients (not pooled)\nKaplan–Meier median %s months", patients, f1(median))))
SF <- c("MACS", "CS", "PA")
g4 <- ggplot() +
  geom_step(data = kmc %>% filter(stratum %in% SF), aes(time, S, group = cohort_id), colour = "grey60", linewidth = 0.3) +
  geom_ribbon(data = cv %>% filter(estimate == "typical"), aes(time, ymin = lo, ymax = hi), fill = NAVY, alpha = 0.18) +
  geom_line(data = cv %>% filter(estimate == "marginal"), aes(time, S), colour = NAVY, linewidth = 0.45, linetype = "dashed") +
  geom_line(data = cv %>% filter(estimate == "typical"), aes(time, S), colour = NAVY, linewidth = 0.9) +
  geom_text(data = lab4, aes(x = 47, y = 0.97, label = txt), hjust = 1, vjust = 1, size = 6.2 / .pt, family = FONT, lineheight = 0.95) +
  facet_wrap(~ factor(stratum, levels = SF, labels = c("MACS", "Cushing syndrome", "Primary aldosteronism"))) +
  coord_cartesian(xlim = c(0, 48)) + scale_x_continuous(breaks = seq(0, 48, 12)) +
  scale_y_continuous(labels = function(x) paste0(100 * x, "%"), limits = c(0, 1)) +
  labs(x = "Months after adrenalectomy", y = "Not yet recovered (still on replacement)") + TH
save_plot(g4, "Figure4_recovery_RP", 7.2, 3.0)
add_fig("Figure4", "Figure 4. Recovery of the hypothalamic–pituitary–adrenal axis after unilateral adrenalectomy, by stratum",
        c(sprintf("Grey steps: Kaplan–Meier curve of each cohort, reconstructed from the published curve (%d curves from %d cohorts; Table S10 and S11). Blue: one-stage Royston–Parmar model with gamma frailty for cohort (3 degrees of freedom) — solid line and band, typical cohort with 95%% CI; dashed, averaged over cohorts. Primary aldosteronism: one cohort, not pooled (§7.1).",
                  n_distinct(IPD$curve_id), n_distinct(IPD$cohort_id)),
          "Recovery = end of glucocorticoid replacement or a passed recovery test, as defined by each study (claims data in Ahn 2021: end of prescriptions). Pooled values at 3, 6, 12 and 24 months: Table 3."),
        "Figure4_recovery_RP", 7.2, 3.0, part = "main")

# ================================================================= FIGURE 5 — pooled predictor estimates
XMAX5 <- 25
f5 <- pp %>% mutate(Outcome = ifelse(family == "AI", "A  Postoperative AI (ratio > 1 = higher odds)", "B  Delayed recovery (ratio > 1 = slower)"),
                    lab = sprintf("%s (%s%s)", pred_lab(exposure, std_scale), effect_type, ifelse(adjusted == "yes", ", adjusted", "")),
                    hi_p = pmin(hi, XMAX5 * 0.98), trunc = hi > XMAX5 * 0.98,
                    txt = sprintf("%s (%s–%s)   k = %d%s", f1(est, 2), f1(lo, 2), f1(hi, 2), k_cohorts, ifelse(is.na(I2), "", sprintf(", I² %s%%", f1(I2, 0))))) %>%
  group_by(Outcome) %>% mutate(y = factor(lab, levels = rev(unique(lab)))) %>% ungroup()
g5 <- ggplot(f5, aes(x = est, y = y)) + geom_vline(xintercept = 1, colour = "grey55", linewidth = 0.3) +
  geom_segment(aes(x = lo, xend = hi_p, yend = y), linewidth = 0.5, colour = NAVY) +
  geom_segment(data = f5 %>% filter(trunc), aes(x = hi_p * 0.8, xend = hi_p, yend = y), linewidth = 0.5, colour = NAVY,
               arrow = arrow(length = unit(0.06, "in"), type = "closed")) +
  geom_point(shape = 23, size = 2, fill = NAVY, colour = NAVY) +
  geom_text(aes(x = XMAX5 * 1.6, label = txt), hjust = 0, size = 6 / .pt, family = FONT) +
  scale_x_log10(breaks = c(0.25, 0.5, 1, 2, 4, 10, 20), labels = c("0.25", "0.5", "1", "2", "4", "10", "20")) +
  coord_cartesian(xlim = c(0.2, XMAX5), clip = "off") +
  facet_wrap(~ Outcome, ncol = 1, scales = "free_y") +
  labs(x = "Pooled ratio (log scale; 95% CI)", y = NULL) + TH +
  theme(plot.margin = margin(4, 140, 4, 4), axis.text.y = element_text(size = 6.3), strip.text = element_text(hjust = 0, size = 6.8))
H5 <- 0.9 + 0.2 * nrow(f5)
save_plot(g5, "Figure5_predictors_pooled", 7.0, H5)
add_fig("Figure5", "Figure 5. Preoperative predictors of postoperative adrenal insufficiency and of delayed recovery: pooled estimates (main analysis)",
        c("Random-effects pooled ratio with 95% CI for every exposure–outcome group with at least two cohorts (k), with I²; values in Table 4. Study estimates behind each pooled value: Figure S4; single-study estimates and overlap sensitivity analyses: Table S13.",
          "DST, 1-mg dexamethasone suppression test cortisol; OR, odds ratio; HR, hazard ratio."),
        "Figure5_predictors_pooled", 7.0, H5, part = "main")

# ================================================================= SUPPLEMENTARY TABLES
# S1 PRISMA counts (as in Figure 1) and the full audit trail (xlsx)
TS1 <- pr_fig_tab %>% mutate(n = nf(n)) %>% rename(`Box in Figure 1` = Box, n = n)
add_tab("TableS1", "Table S1. Counts in the PRISMA flow diagram (Figure 1)", TS1, part = "supplement", font = 8, widths = c(5.2, 1.2),
        foot = c(paste0("Every count is computed by analysis/11a_prisma_counts.py from the final decision file of each screening step, with the documented totals asserted; the export files of the 7–8 Sep 2026 search were lost on 11 Sep 2026, so its source counts come from 03_Search_log_v1.md. The full audit trail (", nrow(pc), " rows: every step, box, derivation and source file) is in results/prisma/PRISMA_counts_screening_2026-11-25.csv and in the workbook (sheet TableS1_full)."),
                 "Streams: databases and registers = 7–8 Sep 2026 search (6 databases), update search of 20 Nov 2026 (7 databases, CENTRAL and 2 trial registers) and the 2 trial registers searched again without a date limit on 28 Nov 2026 (ClinicalTrials.gov, ICTRP); other methods = citation searching (Scopus and OpenCitations, forward and backward, of the Includes; 4 snowball candidates), Google Scholar (first 200 records) and 2 studies cited by update-search records.", DRAFT),
        xlsx_extra = list(TableS1_full = pc, TableS1_reasons = rd(file.path(PD, "PRISMA_fulltext_exclusion_reasons_2026-11-25.csv"))))
TS2 <- exs %>% mutate(stage = stage_lab(status)) %>% arrange(reason_group, study_id) %>%
  transmute(`Reason` = reason_group, Study = study_id, `Excluded at` = stage, `Record` = rayyan_id) %>% mutate(Reason = blank_rep(Reason))
add_tab("TableS2", "Table S2. Studies included at full text and excluded at data extraction or data lock", TS2, part = "supplement", font = 8,
        widths = c(3.2, 1.4, 1.6, 1.0),
        foot = c("Reason groups assigned by Claude from the decision notes in Study_index (CF's decisions of 21 Oct – 24 Nov 2026) and checked by CF (28 Nov 2026). Class E: the data-yield probe found nothing extractable for the review (excluded by CF on 5, 22 and 24 Nov 2026). Notes: results/prisma/PRISMA_extraction_exclusions_2026-11-25.csv.", DRAFT))

# S3/S4 incidence sensitivity matrices (pooled cells of the main analysis)
cells <- bm %>% filter(pooled %in% c(TRUE, "TRUE")) %>% transmute(stratum, level, cell = sprintf("%s L%s", stratum, str_extract(level, "\\d")))
ANORD <- c("main", "S-OV1 (overlap sets: alternative report)", "S-OV2 (possible partial overlaps left out)", "other threshold of the two cohorts with two level-2 rows (A1)",
           "total adrenalectomy only (§7.8, v1.2)", "excluding universal cover with withdrawal testing (UW)", "prospective cohorts and RCTs only",
           "published 2016 onward", "English-language reports only", "excluding high risk of bias (Hoy overall)")
sens_mat <- function(d, est, lo, hi, pooled_col) {
  d %>% inner_join(cells, by = c("stratum", "level")) %>%
    mutate(v = ifelse(.data[[pooled_col]] %in% c(TRUE, "TRUE") & !is.na(.data[[est]]),
                      sprintf("%s (%s–%s); k %d", f1(100 * .data[[est]]), f1(100 * .data[[lo]]), f1(100 * .data[[hi]]), k), ifelse(k > 0, sprintf("k %d", k), "")),
           analysis = factor(analysis, levels = ANORD)) %>%
    select(analysis, cell, v) %>% pivot_wider(names_from = cell, values_from = v, values_fill = "—") %>% arrange(analysis) %>%
    mutate(analysis = as.character(analysis)) %>% select(Analysis = analysis, all_of(cells$cell)) }
TS3 <- sens_mat(ba %>% filter(stratum %in% STRATA), "median", "cri_lo", "cri_hi", "pooled")
add_tab("TableS3", "Table S3. Incidence of postoperative AI: sensitivity analyses, Bayesian model (cells pooled in the main analysis)", TS3, part = "supplement",
        landscape = TRUE, font = 7.5, widths = c(3.0, rep(1.35, ncol(TS3) - 1)),
        foot = c("Posterior median % for a typical cohort (95% CrI); k, cohorts. 'k n' alone: fewer than 3 cohorts left, not pooled; —: no cohort left. Column = stratum and definition level (L1 stimulation test, L2 morning cortisol, L3 replacement beyond POD 7).",
                 "S-OV1: in every overlap set the alternative report replaces the main one; S-OV2: possible partial overlaps left out (rule R67); A1: the other threshold of the two cohorts with two level-2 rows.", DRAFT),
        xlsx_extra = list(TableS3_long = ba))
gl <- rd("output/incidence/table2_incidence_glmm_all_analyses.csv") %>% mutate(level = as.character(level))
TS4 <- sens_mat(gl %>% mutate(pooled = !is.na(est)) %>% filter(stratum %in% STRATA), "est", "lo", "hi", "pooled")
add_tab("TableS4", "Table S4. Incidence of postoperative AI: sensitivity analyses, frequentist GLMM (cells pooled in the main analysis)", TS4, part = "supplement",
        landscape = TRUE, font = 7.5, widths = c(3.0, rep(1.35, ncol(TS4) - 1)),
        foot = c("Binomial-normal random-effects model (ML); pooled % (95% CI); k, cohorts. 'k n' alone: fewer than 3 cohorts or not estimable (no event).", DRAFT),
        xlsx_extra = list(TableS4_long = gl))
mr <- rd("output/incidence/metaregression_incidence.csv")
TERM <- function(t) t %>% str_replace("^stratum", "stratum ") %>% str_replace("^level", "definition level ") %>% str_replace("^policy", "policy ") %>%
  str_replace("^surgery", "surgery ") %>% str_replace("^region", "region ") %>% str_replace("^prospTRUE$", "prospective design") %>%
  str_replace("^decade$", "per decade") %>% str_replace("^factor\\(threshold_band\\)", "threshold band ") %>% str_replace("^I\\(pct_female/10\\)$", "per 10 points more women")
TS5 <- mr %>% filter(!str_detect(term, "Intercept")) %>%
  transmute(Model = model, Term = TERM(term), `OR (95% CI)` = ifelse(is.infinite(hi) | hi > 1e4, "not estimable", ci(OR, lo, hi, 2)), p = pfmt(p),
            `Rows (cohorts)` = sprintf("%d (%d)", n_rows, n_cohorts), Note = note) %>% mutate(Model = blank_rep(Model))
add_tab("TableS5", "Table S5. Incidence of postoperative AI: meta-regression across strata", TS5, part = "supplement", font = 7.5, widths = c(2.4, 1.9, 1.4, 0.6, 0.9, 0.9),
        foot = c("Binomial mixed model of the main-analysis rows with random intercepts for study and cohort; each model adds one moderator to stratum and definition level (reference: MACS, level 1; policy: none; surgery: unclear). Pre-specified moderators (§7.2) with at least 10 cohorts. Singular fits (between-study variance at the boundary) are marked; METS (no events) and cortical-sparing surgery are not estimable. % female is ecological and hypothesis-generating.", DRAFT))
cs6 <- rd("output/incidence/table_sens_composite_any_definition.csv")
TS6 <- cs6 %>% mutate(so = match(stratum, STRATA)) %>% arrange(analysis, so) %>%
  transmute(Analysis = analysis, Stratum = stratum, Cohorts = k, `AI / patients` = paste0(nf(events), " / ", nf(n)),
            `Bayesian % (95% CrI)` = ci(bayes * 100, bayes_lo * 100, bayes_hi * 100), `GLMM % (95% CI)` = ci(glmm * 100, glmm_lo * 100, glmm_hi * 100),
            `Crude % (95% CI)` = ci(crude * 100, crude_lo * 100, crude_hi * 100)) %>% mutate(Analysis = blank_rep(Analysis))
add_tab("TableS6", "Table S6. Incidence of postoperative AI under any definition (composite sensitivity analysis)", TS6, part = "supplement", font = 8,
        widths = c(2.2, 0.7, 0.7, 1.0, 1.4, 1.4, 1.4),
        foot = c("All cohorts with an incidence row under any definition (levels 1–3 and the authors' composite definitions), one row per cohort by the definition hierarchy, pooled by stratum without separating levels (sensitivity analysis; D22 applied). Rows added by this analysis: results/tables (workbook sheet TableS6_rows).", DRAFT),
        xlsx_extra = list(TableS6_rows = rd("output/incidence/sens_composite_rows_added.csv")))

# S7 recovery: pooled reported percentages (supplementary under A13)
rb <- rd("output/recovery/recovery_proportions_bayes_main.csv"); rbs <- rd("output/recovery/recovery_proportions_bayes_sensitivity_SOV.csv")
rg <- rd("output/recovery/recovery_proportions_all_analyses.csv") %>% filter(analysis == "main")
TS7 <- bind_rows(rb %>% mutate(analysis = "main"), rbs) %>% left_join(rg %>% select(stratum, month, est, lo, hi, I2, crude, crude_lo, crude_hi), by = c("stratum", "month")) %>%
  mutate(ao = match(analysis, c("main", unique(rbs$analysis))), so = match(stratum, STRATA)) %>% arrange(ao, so, month) %>%
  transmute(Analysis = analysis, Stratum = stratum, Month = month, Cohorts = k, `Recovered / patients` = paste0(nf(recovered), " / ", nf(n_ai)),
            `Bayesian % recovered (95% CrI)` = ifelse(pooled %in% c(TRUE, "TRUE"), cip(median, cri_lo, cri_hi), "not pooled (k < 3)"),
            `95% PI` = ifelse(pooled %in% c(TRUE, "TRUE"), sprintf("%s–%s", f1(100 * pi_lo), f1(100 * pi_hi)), ""),
            `GLMM % recovered (95% CI)` = ifelse(analysis == "main", cip(est, lo, hi), ""), `I² (%)` = ifelse(analysis == "main", f1(I2, 0), ""),
            `Crude % recovered (95% CI)` = ifelse(analysis == "main", cip(crude, crude_lo, crude_hi), "")) %>%
  mutate(Analysis = blank_rep(Analysis))
add_tab("TableS7", "Table S7. Recovery: pooled percentages of recovered patients as reported by the cohorts (supplementary analysis, A13)", TS7, part = "supplement",
        landscape = TRUE, font = 7.5, widths = c(2.4, 0.7, 0.6, 0.7, 1.1, 1.5, 1.0, 1.5, 0.6, 1.4),
        foot = c("Cohorts that report the percentage recovered at 3, 6, 12 or 24 months (D22: a parent and its subsets never together). Bayesian binomial-normal model per stratum and time (typical cohort); GLMM and crude pooled counts as sensitivity. These percentages come from different, smaller sets of cohorts at each time and are not a recovery curve; the time course is estimated by the Royston–Parmar model (Table 3), so these are supplementary (A13).", DRAFT))
TS8 <- md %>% mutate(so = match(stratum, STRATA)) %>% arrange(match(analysis, unique(md$analysis)), so) %>%
  transmute(Analysis = analysis, Stratum = stratum, Cohorts = k, `Patients with AI` = nf(n_ai), `Median, months (95% CI)` = ci(median_months, lo, hi),
            `95% PI` = ifelse(is.na(pi_lo), "", sprintf("%s–%s", f1(pi_lo), f1(pi_hi))), `I² (%)` = f1(I2, 0), `Range of cohort medians` = range_of_medians,
            Note = ifelse(is.na(note), "", note)) %>% mutate(Analysis = blank_rep(Analysis))
add_tab("TableS8", "Table S8. Recovery: pooled median time to recovery, main and sensitivity analyses", TS8, part = "supplement", landscape = TRUE, font = 7.5,
        widths = c(2.6, 0.7, 0.7, 0.9, 1.4, 1.0, 0.6, 1.2, 2.0),
        foot = c("Random-effects pooling of the log median time (variance from the IQR; means with SD converted under a log-normal assumption in the 'adding means' analysis). Main analysis: published medians with IQR (A12).", DRAFT))
TS9 <- rp %>% mutate(so = match(stratum, STRATA)) %>%
  transmute(Analysis = analysis, Stratum = stratum, Model = ifelse(is.na(df), "Kaplan–Meier (one cohort)", sprintf("df %d, %s frailty", df, frailty)), Estimate = estimate,
            `Cohorts (patients)` = sprintf("%d (%s)", cohorts, nf(patients)), `Median, months (95% CI)` = ci(median, median_lo, median_hi),
            `3 mo` = cip(S3, S3_lo, S3_hi), `6 mo` = cip(S6, S6_lo, S6_hi), `12 mo` = cip(S12, S12_lo, S12_hi), `24 mo` = cip(S24, S24_lo, S24_hi),
            Note = ifelse(is.na(note), "", note)) %>% mutate(Analysis = blank_rep(Analysis))
add_tab("TableS9", "Table S9. Recovery: Royston–Parmar model, main specification and sensitivity analyses (% not recovered)", TS9, part = "supplement",
        landscape = TRUE, font = 7, widths = c(1.8, 0.6, 1.1, 1.6, 0.9, 1.2, 1.1, 1.1, 1.1, 1.1, 1.2),
        foot = c("Main specification: 3 degrees of freedom, gamma frailty, typical cohort. The log-normal frailty did not converge for CS. Excluding Ahn 2021: a claims-data cohort (end of prescriptions, no biochemical test) with 71% of the CS patients.", DRAFT))
kst <- rd("km/km_curves_status.csv")
TS10 <- kst %>% mutate(so = match(stratum, STR7)) %>% arrange(desc(status == "used"), so, cohort_id) %>%
  transmute(Cohort = cohort_id, Stratum = stratum, `Patients with AI` = nf(n_ai), Status = status, `Source or reason` = reason_or_source)
add_tab("TableS10", "Table S10. Published Kaplan–Meier curves of recovery: used and not used", TS10, part = "supplement", landscape = TRUE, font = 7.5,
        widths = c(2.4, 1.0, 0.8, 0.7, 5.6),
        foot = c("Curves digitised by column tracking of the curve colour with axis calibration on the tick labels (analysis/km/digitise_km_1125.py); individual times reconstructed with the Guyot method (IPDfromKM) or, for curves with few steps, exactly from the step heights, the number of patients and the censoring marks. Checked by GD on 26 Nov 2026 (protocol §6; overlay images in analysis/km/checks/): the traced curves and the exact reconstructions agree with the published figures; two censoring times of Heinrich 2019 were corrected to the values in the paper's text.", DRAFT))
chk <- km_env$CHK
sa <- rd("output/bias_grade/sensitivity_A12_CS_Ahn_curve_median.csv")
stopifnot(nrow(sa) == 2, sa$analysis[1] == "main: Ahn 2021 at the printed median")
ahn_sens <- sprintf("With the curve's median for Ahn 2021 (%s months) instead, the pooled CS median of the published medians would be %s months (95%% CI %s–%s) rather than %s (%s–%s); certainty by the A11 rules: %s (sensitivity analysis, CF 28 Nov 2026).",
                    f1(sa$ahn_median_months[2]), f1(sa$median_months[2]), f1(sa$lo[2]), f1(sa$hi[2]), f1(sa$median_months[1]), f1(sa$lo[1]), f1(sa$hi[1]),
                    if (sa$certainty[1] == sa$certainty[2]) paste(sa$certainty[1], "either way") else sprintf("%s rather than %s", sa$certainty[2], sa$certainty[1]))
TS11 <- chk %>% transmute(Curve = curve_id, Stratum = stratum, Method = method, `Patients (events)` = sprintf("%d (%d)", n, events),
                          `Max. difference vs digitised curve` = f1(max_abs_diff_vs_digitised, 3),
                          `KM median, months: reconstructed / published` = sprintf("%s / %s", f1(km_median), ifelse(is.na(published_km_median), "—", f1(published_km_median))),
                          `Not recovered at 3 / 6 / 12 / 24 months, %` = sprintf("%s / %s / %s / %s", f1(100 * S3, 0), f1(100 * S6, 0), f1(100 * S12, 0), f1(100 * S24, 0)))
add_tab("TableS11", "Table S11. Reconstruction check of the digitised Kaplan–Meier curves", TS11, part = "supplement", landscape = TRUE, font = 7.5,
        widths = c(2.6, 0.7, 1.1, 1.1, 1.3, 1.8, 2.0),
        foot = c("Maximum absolute difference between the Kaplan–Meier curve of the reconstructed individual times and the digitised curve (proportion scale). Published median where the paper reports one.",
                 paste0("Ahn 2021 (CS): the median printed on the published figure does not match the point where the published curve itself crosses 50% (GD's check, 26 Nov 2026); the reconstruction follows the curve, and the pooled published medians (Table 3, A12) use the printed median. ", ahn_sens, " Lee 2026 (MACS) shows a smaller inconsistency of the same kind; it reports no interquartile range and is not among the pooled published medians."), DRAFT))
# S12 recovery moderators (§7.3): within-study (pooled study estimates) and ecological (meta-regression across cohorts)
mrr <- rd("output/recovery/recovery_metaregression_ecological.csv")
TS12 <- bind_rows(
  pp_all %>% filter(analysis == "main", exposure %in% c("SEX", "SURGERY_TYPE")) %>% arrange(family, exposure) %>%
    transmute(Analysis = "Within-study estimates (pooled where k ≥ 2)", Moderator = EXPO[exposure], Outcome = ifelse(family == "AI", "Postoperative AI", "Delayed recovery"),
              Comparison = sprintf("%s; %s%s", scale_lab(std_scale), effect_type, ifelse(adjusted == "yes", ", adjusted", "")),
              `k (studies)` = sprintf("%d (%d)", k_cohorts, k_studies), `Estimate (95% CI)` = ci(est, lo, hi, 2), p = ""),
  mrr %>% filter(!str_detect(term, "(?i)intercept|intrcpt|^stratum")) %>%
    transmute(Analysis = "Ecological meta-regression across cohorts (hypothesis-generating)", Moderator = model, Outcome = "Median time to recovery",
              Comparison = paste0(term %>% str_replace('^relevel\\(factor\\(surgery_type\\), ref = "unclear"\\)', "surgery: ") %>%
                                    str_replace("^I\\(pct_female/10\\)$", "per 10 points more women") %>% str_replace("^stratum", "stratum ") %>%
                                    str_replace("^surgery: cortical_sparing", "surgery: cortical-sparing"),
                                  ifelse(str_detect(term, "^relevel"), " (vs unclear)", ifelse(str_detect(term, "^stratum"), " (vs MACS)", "")), "; ratio of median times"), `k (studies)` = as.character(k), `Estimate (95% CI)` = ci(ratio, lo, hi, 2), p = pfmt(p))) %>%
  mutate(Analysis = blank_rep(Analysis))
add_tab("TableS12", "Table S12. Pre-specified moderators of recovery (§7.3): sex and extent of surgery, within-study and ecological analyses", TS12, part = "supplement",
        landscape = TRUE, font = 7.5, widths = c(2.6, 1.6, 1.3, 2.6, 0.8, 1.3, 0.6),
        foot = c("§7.3 (v1.2) pre-specified sex as a moderator of recovery time, with faster recovery expected in women (faster renewal of the adrenal cortex in female mice); the two analyses are shown separately. Within-study: estimates reported inside studies, male vs female (female = reference; ratio > 1 = slower recovery or more AI in men) and cortical-sparing vs total. Ecological: meta-regression of cohort median recovery times (log scale) on the cohort's share of women or on surgery type, adjusted for stratum; ratio > 1 = longer median recovery — subject to ecological bias and hypothesis-generating. Both analyses point away from the pre-specified direction (women not faster), without strong evidence.", DRAFT))
TS13 <- pp_all %>% filter(analysis == "main") %>% mutate(fo = match(family, c("AI", "recovery")), eo = match(exposure, names(EXPO))) %>% arrange(fo, eo, effect_type, std_scale, adjusted) %>%
  left_join(pp_all %>% filter(analysis == "S-OV1 (overlap sets: alternative report)") %>% select(exposure, family, effect_type, std_scale, adjusted, s1 = effect, k1 = k_cohorts),
            by = c("exposure", "family", "effect_type", "std_scale", "adjusted")) %>%
  left_join(pp_all %>% filter(analysis == "S-OV2 (possible partial overlaps left out)") %>% select(exposure, family, effect_type, std_scale, adjusted, s2 = effect, k2 = k_cohorts),
            by = c("exposure", "family", "effect_type", "std_scale", "adjusted")) %>%
  transmute(Outcome = ifelse(family == "AI", "Postoperative AI", "Delayed recovery"), Predictor = EXPO[exposure], `Comparison or unit` = dst_cut(scale_lab(std_scale)),
            Adjusted = adjusted, Measure = effect_type, `k (studies)` = sprintf("%d (%d)", k_cohorts, k_studies), `Main (95% CI)` = effect,
            `S-OV1` = ifelse(is.na(s1), "—", sprintf("%s; k %d", s1, k1)), `S-OV2` = ifelse(is.na(s2), "—", sprintf("%s; k %d", s2, k2))) %>%
  mutate(Outcome = blank_rep(Outcome))
add_tab("TableS13", "Table S13. Predictors: all exposure–outcome groups (pooled and single estimates) with the overlap sensitivity analyses", TS13, part = "supplement",
        landscape = TRUE, font = 6.5, widths = c(1.1, 1.5, 2.2, 0.6, 0.6, 0.7, 1.5, 1.6, 1.6),
        foot = c("Single estimates (k = 1) are tabulated, not pooled (A9). —: the group has no estimate in that analysis. Harmonised study rows: workbook sheet TableS13_rows.", DRAFT),
        xlsx_extra = list(TableS13_rows = rd("output/predictors/predictor_rows_harmonised.csv")))
dr_rows <- rd("output/dose_response/dose_response_rows.csv")
TS14 <- dr_rows %>% arrange(study_id, dose) %>%
  transmute(Study = study_id, Cohort = cohort_id, `Category (nmol/L)` = sprintf("%s–%s", ifelse(is.na(category_lo), "", f1(category_lo, 1)), ifelse(is.na(category_hi), "", f1(category_hi, 1))),
            `Dose used (nmol/L)` = f1(dose, 1), `AI / patients` = sprintf("%d / %d", cases, n), Reference = ifelse(ref == 1, "yes", "")) %>% mutate(Study = blank_rep(Study))
add_tab("TableS14", "Table S14. DST cortisol categories in the dose–response analysis", TS14, part = "supplement", font = 8, widths = c(1.4, 2.4, 1.3, 1.0, 0.9, 0.7),
        foot = c(sprintf("%d category rows from %d studies (the model uses %d categories; rows of the same patients are not entered twice). Dose: group median where reported, otherwise the midpoint; open bottom category = upper bound / 2 (A10); open top category: see the extraction notes.",
                         nrow(dr_rows), n_distinct(dr_rows$study_id), drs$categories), DRAFT))
dta_t <- rd("output/dta/table3_dta_rows_tabulated.csv")
TS15 <- dta_t %>% transmute(Study = study_id, Stratum = stratum, `Index test` = index_test, `Day` = index_timing_days,
                            `Threshold (nmol/L)` = f1(threshold_nmol, 0), `Reference standard` = reference_standard, `Ref. day` = ref_timing_days,
                            Incorporation = incorporation, n = n_tested, `TP/FP/FN/TN` = sprintf("%s/%s/%s/%s", TP, FP, FN, TN),
                            `Sensitivity, %` = f1(100 * sens, 0), `Specificity, %` = f1(100 * spec, 0), Pooled = pool, Reason = ifelse(is.na(pool_reason), "", pool_reason))
add_tab("TableS15", "Table S15. Diagnostic accuracy of early postoperative cortisol tests: study rows (tabulated)", TS15, part = "supplement", landscape = TRUE, font = 6,
        widths = c(1.2, 0.6, 1.3, 0.4, 0.7, 2.0, 0.5, 0.7, 0.4, 0.9, 0.6, 0.6, 0.5, 2.0),
        foot = c("Pre-specified bivariate and multiple-thresholds models (§7.5–7.7) need at least 4 studies with a reference standard independent of the index test; fewer qualified, so diagnostic accuracy is descriptive (§7.6, v1.4) and the pre-specified SROC figure and threshold table are not estimable.", DRAFT))
TS16 <- hm %>% mutate(oo = match(outcome, names(OUTH)), so = match(stratum, STRATA), ao = match(analysis, unique(hm$analysis))) %>% arrange(ao, oo, so) %>%
  transmute(Analysis = analysis, Outcome = OUTH[outcome], Stratum = stratum, Cohorts = k, `Zero-event cohorts` = zero_event_cohorts,
            `Events / patients` = paste0(nf(events), " / ", nf(n)),
            `Bayesian % (95% CrI)` = ifelse(isT(pooled), cip(median, cri_lo, cri_hi, 2), "not pooled (k < 3)"),
            `Crude % (95% CI)` = cip(crude, crude_lo, crude_hi, 2)) %>% mutate(Analysis = blank_rep(Analysis))
add_tab("TableS16", "Table S16. Harms: main and sensitivity analyses", TS16, part = "supplement", landscape = TRUE, font = 7.5,
        widths = c(2.8, 1.3, 0.7, 0.7, 0.8, 1.1, 1.5, 1.4), foot = c(DRAFT))
hot <- rd("output/harms/harms_tabulated_other_and_unassignable.csv")
TS17 <- hot %>% arrange(outcome, stratum, study_id) %>% transmute(Outcome = outcome, Study = study_id, Cohort = cohort_id, Stratum = stratum,
                                                                    `Events / patients` = sprintf("%s / %s", events, n), `Time, months` = ifelse(is.na(timing_months), "", f1(timing_months, 1)),
                                                                    Definition = definition) %>% mutate(Outcome = blank_rep(Outcome))
add_tab("TableS17", "Table S17. Harms in cohorts of mixed or other indication (tabulated, not pooled)", TS17, part = "supplement", landscape = TRUE, font = 6.5,
        widths = c(1.0, 1.2, 2.2, 0.8, 0.8, 0.6, 4.4), foot = c(DRAFT))
rob_t <- rd("output/bias_grade/rob_hoy_summary_by_item.csv")
rw <- rd("output/bias_grade/rob_assessor_by_set.csv")
stopifnot(n_distinct(rw$assessor_human) == 1)
il_txt <- c("the more severe of the two" = "the more severe of the two ratings was taken",
            "as entered by CF" = "CF's decisions were used")[sub(".*item-level ", "", rw$assessor_human[1])]
stopifnot(!is.na(il_txt))
TS18 <- rob_t %>% mutate(v = sprintf("%d (%s)", n, f1(pct, 0))) %>% select(analysis, item, rating, v) %>%
  pivot_wider(names_from = rating, values_from = v, values_fill = "0") %>%
  mutate(io = as.integer(str_extract(item, "^\\d")), io = ifelse(is.na(io), 99, io)) %>% arrange(analysis, io) %>% select(-io) %>%
  select(Analysis = analysis, Item = item, any_of(c("low", "moderate", "unclear", "high"))) %>% mutate(Analysis = blank_rep(Analysis))
names(TS18) <- str_to_sentence(names(TS18))
add_tab("TableS18", "Table S18. Risk of bias (Hoy tool with review-specific items) of the cohorts in the main analyses", TS18, part = "supplement", font = 8,
        widths = c(1.1, 3.0, 0.9, 0.9, 0.9, 0.9),
        foot = c(sprintf("n (%%) of cohorts by rating. Rated by GD and NL independently, with AI assistance and human review (protocol §6 asks for independent human assessment: a deviation); overall ratings on which they differed were arbitrated by CF; for item-level disagreements, %s. Cohorts so rated: %s. The other cohorts (%s), which appear only in descriptive tables, carry Claude's drafts checked by GD (one person, as protocol §6 (v1.4) requires; AI-assisted with human review). Ratings of each cohort: Tables S23–S25.",
                         il_txt,
                         paste(sprintf("%s %d of %d", rw$analysis, rw$human, rw$cohorts), collapse = "; "),
                         paste(sprintf("%s %d", rw$analysis, rw$checked_GD), collapse = ", ")), DRAFT))
sst <- rd("output/bias_grade/small_study_tests.csv")
TS19 <- sst %>% transmute(Set = set, Cohorts = k, `Cohorts at 0% or 100%` = boundary_cohorts, `Egger z` = f1(egger_z, 2), `Egger p` = pfmt(egger_p), `Peters p` = pfmt(peters_p),
                          Assessable = ifelse(assessable %in% c(TRUE, "TRUE"), "yes", "no"), Note = note)
add_tab("TableS19", "Table S19. Small-study effects (outcomes with at least 10 cohorts)", TS19, part = "supplement", landscape = TRUE, font = 7.5,
        widths = c(3.2, 0.7, 0.9, 0.7, 0.7, 0.7, 0.8, 3.0), foot = c("Funnel plots: Figure S3.", DRAFT))
slc <- rd("output/bias_grade/table_sensitivity_large_changes.csv")
TS20 <- slc %>% transmute(Domain = domain, Outcome = outcome, Group = group, Cell = cell, Analysis = analysis, `k (main k)` = sprintf("%s (%s)", k, main_k),
                          Estimate = ci(est, lo, hi, 2), Main = f1(main_est, 2), Change = sprintf("%s %s", f1(change_vs_main, 2), change_unit), Unit = unit)
add_tab("TableS20", "Table S20. Sensitivity analyses that changed an estimate beyond the pre-set margin", TS20, part = "supplement", landscape = TRUE, font = 6.5,
        widths = c(0.8, 1.6, 0.8, 0.8, 2.4, 0.7, 1.2, 0.6, 1.0, 0.9),
        foot = c("All sensitivity analyses of every outcome (420 rows) and the main vs S-OV1 vs S-OV2 comparison: workbook sheets TableS20_all and TableS20_overlap.", DRAFT),
        xlsx_extra = list(TableS20_all = rd("output/bias_grade/table_sensitivity_all_outcomes.csv"), TableS20_overlap = rd("output/bias_grade/table_sensitivity_overlap_main_SOV1_SOV2.csv")))
TS21 <- gr %>% transmute(Outcome = OUTG(outcome), Stratum = stratum, `Level or time` = cell, Estimate = estimate,
                         `Risk of bias` = paste0(dg(risk_of_bias), ": ", rob_note), Inconsistency = paste0(dg(inconsistency), ": ", inconsistency_note),
                         Imprecision = paste0(dg(imprecision), ": ", imprecision_note), Indirectness = dg(indirectness),
                         `Publication bias` = publication_bias_note,
                         Certainty = ifelse(nzchar(cap_note), sprintf("%s (capped, A11.1; by the rules: %s)", str_to_sentence(certainty), certainty_by_rules), str_to_sentence(certainty))) %>%
  mutate(Outcome = blank_rep(Outcome))
nr21 <- gr %>% filter(nzchar(note))
add_tab("TableS21", "Table S21. GRADE: every judgement with its basis (draft)", TS21, part = "supplement", landscape = TRUE, font = 6.5,
        widths = c(1.7, 0.6, 0.6, 1.4, 1.5, 1.7, 1.4, 0.7, 1.2, 0.7),
        foot = c("Rules A11 as in Table 6; checked by GD on 26 Nov 2026. Notes on single rows:", sprintf("%s — %s.", rowlab(nr21), nr21$note), DRAFT))
dm <- rd("output/predictors/tableS_predictor_domains_by_stratum.csv")
TS22 <- dm %>% mutate(tot = rowSums(across(-c(stratum, domain))), v = sprintf("%d/%d", `analysed, effect reported`, tot)) %>%
  select(stratum, domain, v) %>% pivot_wider(names_from = stratum, values_from = v) %>% rename(Domain = domain)
add_tab("TableS22", "Table S22. Predictor domains analysed with a reported effect, by stratum (cohorts)", TS22, part = "supplement", font = 8,
        widths = c(2.0, rep(0.75, ncol(TS22) - 1)),
        foot = c("Cohorts in which the domain was analysed and an effect was reported / all cohorts of the stratum; the other categories (analysed without a usable effect, not analysed, unclear) are in the workbook sheet TableS22_long and in Figure S1.", DRAFT),
        xlsx_extra = list(TableS22_long = dm))

# ---------------------------------------------------------------- risk of bias of each cohort (CF 26 Nov 2026, 20:09: "加上补充表"; PRISMA 2020 item 18)
# Tools rated by GD and NL, read from the assessor field written by 01: "GD and NL…" = every tool with ratings, except the tools named after
# " | " (left as Claude's suggestions); "<tools>: GD and NL…" = only the tools named before the colon. Other cohorts: Claude's suggestions.
TOOLS <- c(hoy = "^(hoy|rev)_", quips = "^quips_", rob2 = "^rob2_", q2 = "^q2_")
TLAB <- c(hoy = "Hoy and review items", quips = "QUIPS", rob2 = "RoB 2", q2 = "QUADAS-2")
has_tool <- function(tl) rowSums(!is.na(rob[grep(TOOLS[[tl]], names(rob), value = TRUE)])) > 0
human_tool <- function(tl) {
  a <- coalesce(rob$assessor, ""); lab0 <- sub(" and review items", "", TLAB[[tl]])
  pre <- ifelse(str_detect(a, "^[^|]*: GD and NL"), str_extract(a, "^[^|]*?(?=: GD and NL)"), NA_character_)
  kept <- ifelse(str_detect(a, " \\| "), str_extract(a, "(?<= \\| )[^:]+"), "")
  str_detect(a, "GD and NL") & has_tool(tl) & ifelse(is.na(pre), !str_detect(kept, fixed(lab0)), str_detect(pre, fixed(lab0)))
}
HT <- sapply(names(TOOLS), human_tool)
inset <- str_detect(coalesce(rob$assessor, ""), "GD and NL")
stopifnot(sum(HT[, "hoy"]) == 172, sum(HT[, "quips"]) == 18, sum(HT[, "rob2"]) == 12, sum(HT[, "q2"]) == 0, sum(inset) == 183,
          all(rowSums(HT[inset, , drop = FALSE]) > 0))
code1 <- function(v) recode(coalesce(v, ""), low = "L", moderate = "M", high = "H", unclear = "U", some_concerns = "S", yes = "Y", no = "N")
rc <- rob %>% left_join(cohort %>% select(cohort_id, study_id, stratum), by = "cohort_id") %>%
  mutate(Study = slab(study_id), so = match(stratum, STR7)) %>% arrange(Study, so, cohort_id)
hix <- function(tl) HT[match(rc$cohort_id, rob$cohort_id), tl]
HOYI <- c(H1 = "hoy_1_target_pop", H2 = "hoy_2_sampling", H3 = "hoy_3_random", H4 = "hoy_4_nonresponse", H5 = "hoy_5_direct", H6 = "hoy_6_case_def",
          H7 = "hoy_7_instrument", H8 = "hoy_8_same_mode", H9 = "hoy_9_numerator_denominator", `Hoy overall` = "hoy_overall",
          R1 = "rev_policy_stated", R2 = "rev_definition_assay_stated", R3 = "rev_followup_to_recovery")
per_cohort <- function(tl, items) {
  d <- rc[hix(tl), ] %>% transmute(Study, Cohort = cohort_id, Stratum = recode(stratum, UNASSIGNABLE = "Mixed"), across(all_of(unname(items)), code1))
  names(d)[-(1:3)] <- names(items)
  stopifnot(!any(as.matrix(d[, -(1:3)]) == ""))   # every rated cohort has every item
  d %>% mutate(Study = blank_rep(Study))
}
TS23 <- per_cohort("hoy", HOYI)
QI <- c(Participation = "quips_participation", Attrition = "quips_attrition", `Prognostic factor measurement` = "quips_measurement_pf",
        `Outcome measurement` = "quips_outcome", Confounding = "quips_confounding", `Analysis and reporting` = "quips_analysis", Overall = "quips_overall")
TS24 <- per_cohort("quips", QI)
RI <- c(`D1 Randomisation` = "rob2_d1_randomisation", `D2 Deviations from intended interventions` = "rob2_d2_deviations",
        `D3 Missing outcome data` = "rob2_d3_missing", `D4 Outcome measurement` = "rob2_d4_measurement", `D5 Selection of the reported result` = "rob2_d5_selection",
        Overall = "rob2_overall")
TS25 <- per_cohort("rob2", RI)
stopifnot(nrow(TS23) == 172, nrow(TS24) == 18, nrow(TS25) == 12)
# every cohort, with the tools GD and NL rated (workbook only)
hm <- HT[match(rc$cohort_id, rob$cohort_id), , drop = FALSE]
rw_all <- rc %>% transmute(study_id, cohort_id, stratum, tools = tool, in_pooled_analysis = ifelse(str_detect(coalesce(assessor, ""), "GD and NL"), "yes", "no"),
                           rated_by_GD_and_NL = apply(hm, 1, function(x) paste(TLAB[names(TOOLS)][x], collapse = "; ")),
                           checked_by_GD = ifelse(str_detect(coalesce(assessor, ""), "checked by GD"),
                                                  apply(sapply(names(TOOLS), function(tl) has_tool(tl)[match(cohort_id, rob$cohort_id)]) & !hm, 1,
                                                        function(x) paste(TLAB[names(TOOLS)][x], collapse = "; ")), ""),
                           across(matches("^(hoy|rev|quips|rob2|q2)_")), assessor)
stopifnot(nrow(rw_all) == nrow(cohort), sum(rw_all$in_pooled_analysis == "yes") == 183,
          all(rw_all$rated_by_GD_and_NL != "" | rw_all$checked_by_GD != ""), sum(rw_all$checked_by_GD != "") == 614)
RATED <- paste("Rated by GD and NL independently, with AI assistance and human review (protocol §6 asks for independent human assessment: a deviation);",
               "overall ratings on which they differed were arbitrated by CF; for item-level disagreements, the more severe of the two ratings was taken (summary: Table S18).")
ALLC <- sprintf(paste("Every included cohort (%s) is in the workbook sheet TableS23_all_cohorts: the tools GD and NL rated, and for the rest",
                      "Claude's drafts checked by GD (one person, as protocol §6 requires for studies that appear only in descriptive tables)."), nf(nrow(rw_all)))
add_tab("TableS23", "Table S23. Risk of bias of each cohort in a pooled analysis: Hoy tool with the review-specific items", TS23, part = "supplement",
        landscape = TRUE, font = 6.5, widths = c(1.35, 2.5, 0.65, rep(0.36, 9), 0.6, rep(0.36, 3)),
        foot = c(sprintf(paste("The %d cohorts (%d studies) in at least one pooled analysis of incidence, recovery or harms. Hoy items: H1 target population",
                               "represented; H2 sampling frame; H3 random or census selection; H4 non-response bias; H5 data collected directly; H6 acceptable case",
                               "definition; H7 valid and reliable instrument; H8 same mode of data collection; H9 appropriate numerator and denominator.",
                               "Review-specific items: R1 glucocorticoid policy stated; R2 definition of AI and cortisol assay stated; R3 follow-up to recovery.",
                               "L low, U unclear, H high; Hoy overall: L low, M moderate, H high; Y yes, N no."),
                         nrow(TS23), n_distinct(rc$study_id[hix("hoy")])), RATED, ALLC, DRAFT),
        xlsx_extra = list(TableS23_all_cohorts = rw_all))
add_tab("TableS24", "Table S24. Risk of bias of each cohort in a pooled predictor or dose–response analysis: QUIPS", TS24, part = "supplement",
        landscape = TRUE, font = 7, widths = c(1.3, 2.6, 0.7, rep(0.85, 6), 0.7),
        foot = c(sprintf("The %d cohorts (%d studies) in a pooled predictor or dose–response analysis; QUIPS domains (Hayden et al., Ann Intern Med 2013). L low, M moderate, H high, U unclear. Mixed: cohorts of mixed indication, not assignable to one stratum.",
                         nrow(TS24), n_distinct(rc$study_id[hix("quips")])), RATED, DRAFT))
add_tab("TableS25", "Table S25. Risk of bias of the cohorts from randomised trials: RoB 2", TS25, part = "supplement",
        landscape = TRUE, font = 7, widths = c(1.3, 2.6, 0.7, rep(0.95, 5), 0.7),
        foot = c(sprintf(paste("The %d cohorts (%d trials) from randomised trials in a pooled analysis. The review uses the arms of these trials as cohorts, so GRADE",
                               "uses their Hoy overall rating (Table S23); RoB 2 (Sterne et al., BMJ 2019) is recorded because the protocol asks for it for trials.",
                               "L low, S some concerns, H high."), nrow(TS25), n_distinct(rc$study_id[hix("rob2")])), RATED, DRAFT))

# ================================================================= SUPPLEMENTARY FIGURES
dml <- dm %>% pivot_longer(-c(stratum, domain), names_to = "status", values_to = "n") %>% group_by(stratum, domain) %>% mutate(share = n / sum(n)) %>% ungroup() %>%
  mutate(stratum = factor(stratum, levels = STR7, labels = c(STRATA, "Mixed")), domain = factor(domain, levels = unique(dm$domain)),
         status = factor(status, levels = c("analysed, effect reported", "analysed, no usable effect", "unclear", "not analysed")))
gS1 <- ggplot(dml, aes(domain, share, fill = status)) + geom_col(colour = "grey70", linewidth = 0.1, width = 0.85) + facet_grid(stratum ~ .) +
  scale_fill_manual(values = c("analysed, effect reported" = "#1b7837", "analysed, no usable effect" = "#a6dba0", "unclear" = "#d9d9d9", "not analysed" = "#f7f7f7")) +
  scale_y_continuous(labels = function(x) paste0(100 * x, "%"), breaks = c(0, 0.5, 1)) + labs(x = NULL, y = "Share of cohorts", fill = NULL) + TH +
  theme(axis.text.x = element_text(angle = 35, hjust = 1), legend.position = "bottom", strip.text.y = element_text(angle = 0))
save_plot(gS1, "FigureS1_predictor_domain_map", 7.0, 7.0)
add_fig("FigureS1", "Figure S1. Predictor domains analysed and reported, by stratum (pre-specified predictor-domain map)",
        c("Share of cohorts in each stratum in which the predictor domain was analysed with a reported effect, analysed without a usable effect, unclear, or not analysed (extraction fields dom_*; analysis/09_predictor_domain_map.R)."),
        "FigureS1_predictor_domain_map", 7.0, 7.0, part = "supplement")
robl <- rob_t %>% mutate(rating = factor(rating, levels = c("low", "moderate", "unclear", "high")),
                         item = factor(item, levels = rev(unique(rob_t$item[order(suppressWarnings(as.integer(str_extract(rob_t$item, "^\\d"))), na.last = TRUE)]))))
ncoh <- rob_t %>% filter(item == "Overall") %>% group_by(analysis) %>% summarise(n = sum(n), .groups = "drop")
gS2 <- ggplot(robl, aes(y = item, x = pct / 100, fill = rating)) + geom_col(width = 0.8) +
  facet_wrap(~ analysis, labeller = labeller(analysis = setNames(sprintf("%s (%d cohorts)", ncoh$analysis, ncoh$n), ncoh$analysis))) +
  scale_x_continuous(labels = function(x) paste0(100 * x, "%"), breaks = c(0, 0.5, 1), expand = expansion(mult = c(0, 0.02))) +
  scale_fill_manual(values = c(low = "#4d9221", moderate = "#e6c229", unclear = "#bdbdbd", high = "#c51b7d"), drop = FALSE) +
  labs(x = "Share of cohorts", y = NULL, fill = "Rating") + TH + theme(panel.spacing = unit(1.2, "lines"))
save_plot(gS2, "FigureS2_risk_of_bias_Hoy", 7.5, 3.2)
add_fig("FigureS2", "Figure S2. Risk of bias of the cohorts in the main analyses (Hoy tool)", c("Values: Table S18."), "FigureS2_risk_of_bias_Hoy", 7.5, 3.2, part = "supplement")
# S3: funnel plots as drawn by 08_bias_grade.R (metafor), assembled on one page
fpn <- sst$funnel_plot[!is.na(sst$funnel_plot) & sst$funnel_plot != ""]
fpn <- fpn[file.exists(file.path("output/bias_grade", fpn))]
nc3 <- 4; nr3 <- ceiling(length(fpn) / nc3)
png(file.path(FD, "FigureS3_funnel_plots.png"), width = 7.5, height = 7.5 * nr3 / nc3 * 6 / 7, units = "in", res = 300, type = "cairo", bg = "white")
grid.newpage(); pushViewport(viewport(layout = grid.layout(nr3, nc3)))
for (i in seq_along(fpn)) { im <- readPNG(file.path("output/bias_grade", fpn[i])); pushViewport(viewport(layout.pos.row = (i - 1) %/% nc3 + 1, layout.pos.col = (i - 1) %% nc3 + 1))
  grid.raster(im); popViewport() }
invisible(dev.off())
add_fig("FigureS3", "Figure S3. Funnel plots of the outcomes with at least 10 cohorts",
        c(sprintf("%d funnel plots drawn by analysis/08_bias_grade.R (metafor; logit proportions or log medians against standard error). Tests and their interpretability: Table S19 — in most sets half or more of the cohorts are at 0%% or 100%%, so the tests are not interpretable and publication bias was not judged.", length(fpn))),
        "FigureS3_funnel_plots", 7.5, 7.5 * nr3 / nc3 * 6 / 7, part = "supplement", pdf = FALSE)
H <- pr_env$H
fg <- H %>% filter(selected, poolable) %>% semi_join(pp, by = c("exposure", "family", "effect_type", "std_scale", "adjusted")) %>%
  transmute(exposure, family, effect_type, std_scale, adjusted, lab = paste0(slab(study_id), ifelse(str_detect(cohort_id, "_(MACS|CS)$"), paste0(" (", str_extract(cohort_id, "(MACS|CS)$"), ")"), "")),
            est = exp(yi), lo = exp(yi - 1.96 * sei), hi = exp(yi + 1.96 * sei), kind = "study") %>%
  bind_rows(pp %>% transmute(exposure, family, effect_type, std_scale, adjusted, lab = "Pooled", est, lo, hi, kind = "pooled")) %>%
  mutate(group = sprintf("%s: %s (%s%s)", ifelse(family == "AI", "AI", "Recovery"), pred_lab(exposure, std_scale), effect_type, ifelse(adjusted == "yes", ", adjusted", "")),
         fo = match(family, c("AI", "recovery")), eo = match(exposure, names(EXPO))) %>% arrange(fo, eo, group, kind == "pooled") %>%
  group_by(group) %>% mutate(y = factor(paste(group, sprintf("%02d", row_number()), lab, sep = "|"))) %>% ungroup()
fg$group <- factor(fg$group, levels = unique(fg$group)); fg$y <- factor(fg$y, levels = rev(levels(fg$y)))
gS4 <- ggplot(fg, aes(est, y)) + geom_vline(xintercept = 1, colour = "grey60", linewidth = 0.3) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = 0, orientation = "y", colour = ifelse(fg$kind == "pooled", NAVY, "grey30"), linewidth = 0.4) +
  geom_point(aes(shape = kind, fill = kind), size = 1.6, colour = ifelse(fg$kind == "pooled", NAVY, "grey15")) +
  scale_shape_manual(values = c(study = 22, pooled = 23), guide = "none") + scale_fill_manual(values = c(study = "grey15", pooled = NAVY), guide = "none") +
  scale_x_log10() + scale_y_discrete(labels = function(x) str_replace(x, "^([^|]*\\|){2}", "")) +
  facet_wrap(~ group, scales = "free", ncol = 2) + labs(x = "Ratio (log scale; 95% CI)", y = NULL) + TH +
  theme(strip.text = element_text(hjust = 0, size = 5.8), axis.text.y = element_text(size = 5.6))
HS4 <- 1 + 0.45 * ceiling(nlevels(fg$group) / 2) + 0.085 * nrow(fg) / 2 * 1.3
save_plot(gS4, "FigureS4_predictors_study_level", 7.5, HS4)
add_fig("FigureS4", "Figure S4. Predictors: study estimates behind each pooled value", c("One panel per exposure–outcome group pooled in the main analysis (Table 4, Figure 5); squares: study estimates, diamond: pooled random-effects estimate."),
        "FigureS4_predictors_study_level", 7.5, HS4, part = "supplement")
B <- rec_env$B; Pm <- rec_env$P %>% filter(analysis == "main")
fr <- Pm %>% select(stratum, month, k, crude, crude_lo, crude_hi) %>% left_join(B %>% select(stratum, month, median, cri_lo, cri_hi), by = c("stratum", "month")) %>%
  mutate(stratum = factor(stratum, levels = STRATA), use_b = k >= 3 & !is.na(median), y = ifelse(use_b, median, crude), ylo = ifelse(use_b, cri_lo, crude_lo),
         yhi = ifelse(use_b, cri_hi, crude_hi), kind = ifelse(use_b, "Bayesian, typical cohort (k ≥ 3)", "crude pooled count (k < 3)")) %>% filter(!is.na(y))
gS5 <- ggplot(fr, aes(month, y, colour = stratum)) + geom_line(position = position_dodge(1.2), linewidth = 0.4) +
  geom_pointrange(aes(ymin = ylo, ymax = yhi, shape = kind), position = position_dodge(1.2), size = 0.25) +
  scale_x_continuous(breaks = c(3, 6, 12, 24)) + scale_y_continuous(labels = function(x) paste0(100 * x, "%"), limits = c(0, 1)) +
  scale_colour_manual(values = c(MACS = "#0072B2", CS = "#D55E00", PA = "#009E73", PHEO = "#CC79A7", NFA = "#E69F00", METS = "#56B4E9")) +
  labs(x = "Months after adrenalectomy", y = "Recovered, as reported by the cohorts (95% CrI or CI)", colour = NULL, shape = NULL) + TH +
  guides(shape = guide_legend(order = 1), colour = guide_legend(order = 2))   # fixed order (26 Nov 2026): unset, ggplot2 may change it between runs
save_plot(gS5, "FigureS5_recovery_reported_percentages", 6.5, 3.8)
add_fig("FigureS5", "Figure S5. Recovery: pooled percentages of recovered patients as reported by the cohorts (supplementary analysis, A13)",
        c("Values: Table S7. Different cohorts contribute at each time, so the points do not form a curve; the time course is estimated by the Royston–Parmar model (Figure 4)."),
        "FigureS5_recovery_reported_percentages", 6.5, 3.8, part = "supplement")

# ---------------------------------------------------------------- workbook, manifest
idx <- tibble(Sheet = names(SHEETS), Title = sapply(names(SHEETS), function(s) { m <- Filter(function(x) x$type == "table" && x$id == s, MAN); if (length(m)) m[[1]]$title else "supporting rows (long format)" }))
write_xlsx(c(list(Index = idx), SHEETS), file.path(RES, sprintf("Results_tables_%s.xlsx", DATE)))
writeLines(toJSON(list(date = DATE, revised = REV, cover_note = COVER, built_by = "analysis/11_results_tables_figures.R", items = MAN), auto_unbox = TRUE, pretty = TRUE, null = "null"),
           file.path(RES, "manifest.json"), useBytes = TRUE)
writeLines(capture.output(sessionInfo()), file.path(RES, "sessionInfo_11.txt"))
message(sprintf("Done: %d tables, %d figures; studies included %d, cohorts %d; studies in at least one main analysis %d",
                sum(sapply(MAN, `[[`, "type") == "table"), sum(sapply(MAN, `[[`, "type") == "figure"), nrow(study), nrow(cohort), n_main_st))
