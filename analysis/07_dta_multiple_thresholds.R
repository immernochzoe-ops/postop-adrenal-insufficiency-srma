# 07_dta_multiple_thresholds.R — protocol §7.6b and §7.7. POD1 cortisol, all thresholds, diagmeta.
# Fixed 21 Oct 2026: diagmeta() has no 'direction' argument and assumes that HIGHER biomarker values indicate the
# target condition. For cortisol a LOW value indicates AI (direction = "positive_below"), so cutoffs enter as
# -log(threshold) with log.cutoff = FALSE; results are back-transformed to nmol/L.
suppressPackageStartupMessages({library(diagmeta); library(dplyr)})
load("output/data.RData")
d <- dta %>% filter(index_test == "POD1_cortisol", pool == "yes") %>% arrange(study_id, threshold_nmol)
if (length(unique(d$study_id)) < 4) { message("<4 studies — no DTA pooling"); quit(save = "no") }
stopifnot(all(d$direction == "positive_below"))
d <- d %>% mutate(cut = -log(threshold_nmol))      # higher 'cut' = lower cortisol = more likely AI
fit <- diagmeta(TP = d$TP, FP = d$FP, TN = d$TN, FN = d$FN, cutoff = d$cut, studlab = d$study_id,
                data = d, model = "DIDS", distr = "logistic", log.cutoff = FALSE)
print(summary(fit))
png("output/fig4_sroc_multiple_thresholds.png", 1800, 1600, res = 250); plot(fit, which = c("survival","sroc"), lines = TRUE); dev.off()
# sensitivity/specificity at fixed cortisol values (test positive = cortisol below the value) and the two
# pre-specified decision targets (§7.7)
at <- c(138, 200, 275, 414)
ss <- diagstats(fit, cutoff = -log(at)); ss$cortisol_nmol <- at; print(ss)
write.csv(ss, "output/table3_sens_spec_at_thresholds.csv", row.names = FALSE)
grid <- seq(50, 800, 1); gs <- diagstats(fit, cutoff = -log(grid))
# sensitivity rises with the threshold (more AI patients fall below it); specificity falls.
rule_out <- min(grid[gs$Sens >= 0.95], na.rm = TRUE)   # lowest cortisol with sensitivity >= 95%: at or above it, AI is unlikely (withhold)
rule_in  <- max(grid[gs$Spec >= 0.90], na.rm = TRUE)   # highest cortisol with specificity >= 90%: below it, AI is likely (replace)
cat(sprintf("Rule-out threshold (sens>=95%%): %s nmol/L\nRule-in threshold (spec>=90%%): %s nmol/L\n", rule_out, rule_in))
writeLines(c(sprintf("rule_out_nmol,%s", rule_out), sprintf("rule_in_nmol,%s", rule_in)), "output/decision_targets.csv")
# CIs for the targets: bootstrap over studies (TODO: 500 resamples of study_id, refit, recompute) — implement before final analysis
