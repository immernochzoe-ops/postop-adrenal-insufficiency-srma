# 05_dose_response_dst.R — protocol §7.5: preoperative 1-mg DST cortisol (nmol/L) and postoperative AI.
# Data: the dose-response block of 5_Predictors (main analysis rows; categories with cases and n). Choices (A8, A10; proposed 25 Nov 2026):
#  - AI outcome only (recovery-type outcomes, e.g. Bonaventura_2024 "AI persisting at 6 weeks", are tabulated); where a study gives the
#    categories for several AI definitions, the highest in the protocol hierarchy is used (stimulation > morning cortisol > clinical; A8);
#  - midpoints as extracted; an open top category = 1.2 x its lower bound (protocol); an open bottom category without a midpoint =
#    half its upper bound (lower bound 0; A10).
# Two models, both one-stage with a restricted cubic spline (3 knots at the 10th, 50th and 90th percentiles of the category doses) and a
# linear fit alongside (§7.5): (1) dosresmeta on log odds ratios against each study's reference category (Greenland–Longnecker
# covariance, type "cc"; 0.5 added to every cell of a study with a zero cell); (2) binomial GLMM on the category counts with a random
# study intercept, which gives P(AI) as a function of DST cortisol and the DST values at which P(AI) crosses 25/50/75 %.
# The protocol needs >= 6 studies (§7.1).
suppressPackageStartupMessages({library(dosresmeta); library(lme4); library(splines); library(dplyr); library(tidyr); library(stringr); library(ggplot2)})
load("output/data.RData")
# restricted cubic spline with 3 knots (Harrell's parameterisation, as rms::rcs): the linear term and one non-linear term
rcs3 <- function(x, k) cbind(x, (pmax(x - k[1], 0)^3 - pmax(x - k[2], 0)^3 * (k[3] - k[1]) / (k[3] - k[2]) +
                                  pmax(x - k[3], 0)^3 * (k[2] - k[1]) / (k[3] - k[2])) / (k[3] - k[1])^2)
od <- "output/dose_response"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
dr <- pred_main %>% filter(block != "pairwise", exposure == "DST", !is.na(cases), !is.na(n)) %>%
  mutate(out = tolower(coalesce(outcome, "")), nts = coalesce(notes, ""),
         def_text = ifelse(out == "ai", tolower(coalesce(str_extract(nts, "AI = [^(;]*"), "")), out),
         family = ifelse(str_detect(out, "persist|recover|duration"), "recovery", "AI"),
         ai_def_rank = case_when(str_detect(def_text, "cst|stimulat|cosyntropin|sst") ~ 1, str_detect(def_text, "morning|8 am|basal|cortisol <") ~ 2, TRUE ~ 3),
         dose = case_when(!is.na(dose_mid_nmol) ~ dose_mid_nmol,
                          is.na(category_lo) & !is.na(category_hi) ~ category_hi / 2,       # open bottom category (A10)
                          !is.na(category_lo) & is.na(category_hi) ~ 1.2 * category_lo,     # open top category (protocol)
                          TRUE ~ (category_lo + category_hi) / 2),
         ref = as.integer(ref))
tab_all <- dr %>% select(study_id, cohort_id, outcome, family, ai_def_rank, category_lo, category_hi, dose, cases, n, ref, row_id)
write.csv(tab_all, file.path(od, "dose_response_rows.csv"), row.names = FALSE)
# one AI definition per study (A8)
d <- dr %>% filter(family == "AI") %>% group_by(study_id) %>% filter(ai_def_rank == min(ai_def_rank)) %>%
  filter(outcome == first(outcome[order(row_id)]) & def_text == first(def_text[order(row_id)])) %>% ungroup() %>%
  arrange(study_id, desc(ref), dose)
ks <- n_distinct(d$study_id)
message(sprintf("DST dose-response: %d studies, %d categories (AI outcome)", ks, nrow(d)))
if (ks < 6) { message("fewer than 6 studies: tabulated only (§7.1)"); quit(save = "no") }

# (1) dosresmeta: log OR against the reference category of each study
d1 <- d %>% group_by(study_id) %>% mutate(cc = any(cases == 0 | cases == n), a = cases + 0.5 * cc, nn = n + 1 * cc,
                                          a0 = a[ref == 1], n0 = nn[ref == 1],
                                          logor = ifelse(ref == 1, 0, log((a / (nn - a)) / (a0 / (n0 - a0)))),
                                          v = ifelse(ref == 1, 0, 1 / a + 1 / (nn - a) + 1 / a0 + 1 / (n0 - a0)), type = "cc") %>% ungroup() %>%
  arrange(study_id, desc(ref))
kn <- quantile(d1$dose, c(.10, .50, .90))
lin <- dosresmeta(formula = logor ~ dose, id = study_id, type = type, v = v, cases = a, n = nn, data = d1, proc = "1stage", method = "reml")
spl <- dosresmeta(formula = logor ~ rcs3(dose, kn), id = study_id, type = type, v = v, cases = a, n = nn, data = d1, proc = "1stage", method = "reml")
wald <- waldtest(b = coef(spl), Sigma = vcov(spl), Terms = 2)
cat(sprintf("Linear: OR per 27.59 nmol/L (1 ug/dL) = %.2f (%.2f–%.2f)\n", exp(27.59 * coef(lin)[1]),
            exp(27.59 * (coef(lin)[1] - 1.96 * sqrt(vcov(lin)[1, 1]))), exp(27.59 * (coef(lin)[1] + 1.96 * sqrt(vcov(lin)[1, 1])))))
print(wald)
grid <- data.frame(dose = seq(25, 300, 5))
ref_dose <- 50
pr <- predict(spl, newdata = grid, xref = ref_dose, expo = TRUE)
prl <- predict(lin, newdata = grid, xref = ref_dose, expo = TRUE)
rel <- bind_cols(grid, pr %>% select(pred, ci.lb, ci.ub) %>% rename(or_spline = pred, or_spline_lo = ci.lb, or_spline_hi = ci.ub),
                 prl %>% select(pred, ci.lb, ci.ub) %>% rename(or_linear = pred, or_linear_lo = ci.lb, or_linear_hi = ci.ub))
write.csv(rel, file.path(od, "dose_response_relative_OR_ref50.csv"), row.names = FALSE)

# (2) binomial GLMM on the category counts: absolute P(AI) against DST cortisol
B <- ns(d$dose, knots = kn[2], Boundary.knots = kn[c(1, 3)])
g_lin <- glmer(cbind(cases, n - cases) ~ dose + (1 | study_id), data = d, family = binomial, control = glmerControl(optimizer = "bobyqa"))
g_spl <- glmer(cbind(cases, n - cases) ~ ns(dose, knots = kn[2], Boundary.knots = kn[c(1, 3)]) + (1 | study_id), data = d, family = binomial,
               control = glmerControl(optimizer = "bobyqa"))
lrt <- anova(g_lin, g_spl)
nd <- grid
X <- model.matrix(~ ns(dose, knots = kn[2], Boundary.knots = kn[c(1, 3)]), data = nd)
eta <- X %*% fixef(g_spl); se <- sqrt(rowSums((X %*% vcov(g_spl)) * X))
Xl <- model.matrix(~ dose, data = nd); etal <- Xl %*% fixef(g_lin); sel <- sqrt(rowSums((Xl %*% vcov(g_lin)) * Xl))
abs_tab <- nd %>% mutate(p_spline = plogis(eta), p_spline_lo = plogis(eta - 1.96 * se), p_spline_hi = plogis(eta + 1.96 * se),
                         p_linear = plogis(etal), p_linear_lo = plogis(etal - 1.96 * sel), p_linear_hi = plogis(etal + 1.96 * sel))
write.csv(abs_tab, file.path(od, "dose_response_absolute_P_AI.csv"), row.names = FALSE)
# first grid value (25–300 nmol/L, step 5) at which P(AI) reaches the target; NA = not reached within the grid (e.g. already above the
# target at 25 nmol/L, the lowest category dose)
cross <- function(p, target) { i <- which(diff(sign(p - target)) != 0); if (!length(i)) NA else nd$dose[i[1] + 1] }
targets <- tibble(P_AI = c(0.25, 0.50, 0.75),
                  DST_nmol_spline = sapply(P_AI, function(t) cross(abs_tab$p_spline, t)),
                  DST_nmol_linear = sapply(P_AI, function(t) cross(abs_tab$p_linear, t))) %>%
  mutate(DST_ugdl_spline = DST_nmol_spline / 27.59, DST_ugdl_linear = DST_nmol_linear / 27.59)
write.csv(targets, file.path(od, "dose_response_DST_at_P25_50_75.csv"), row.names = FALSE)
summ <- tibble(studies = ks, categories = nrow(d), knots_nmol = paste(round(kn, 1), collapse = ", "),
               OR_per_ugdl_linear = exp(27.59 * coef(lin)[1]), OR_lo = exp(27.59 * (coef(lin)[1] - 1.96 * sqrt(vcov(lin)[1, 1]))),
               OR_hi = exp(27.59 * (coef(lin)[1] + 1.96 * sqrt(vcov(lin)[1, 1]))), wald_nonlinearity_p = unname(wald$chitest["P"]),
               glmm_lrt_nonlinearity_p = lrt$`Pr(>Chisq)`[2])
write.csv(summ, file.path(od, "dose_response_summary.csv"), row.names = FALSE)
print(as.data.frame(summ)); print(as.data.frame(targets))
g <- ggplot(abs_tab, aes(dose)) + geom_ribbon(aes(ymin = p_spline_lo, ymax = p_spline_hi), fill = "#1f4e79", alpha = .15) +
  geom_line(aes(y = p_spline), colour = "#1f4e79") + geom_line(aes(y = p_linear), colour = "grey40", linetype = 2) +
  geom_point(data = d %>% mutate(p = cases / n), aes(x = dose, y = p, size = n), shape = 21, colour = "grey30") +
  scale_y_continuous(labels = scales::percent, limits = c(0, 1)) + scale_size_area(max_size = 5) +
  labs(x = "Preoperative 1-mg DST cortisol (nmol/L)", y = "Probability of postoperative AI", size = "n",
       title = sprintf("Figure 3. DST cortisol and postoperative AI (%d studies; spline with 95%% CI, dashed = linear)", ks)) +
  theme_bw(base_size = 9)
ggsave(file.path(od, "figure3_dose_response_DST.png"), g, width = 7, height = 4.5, dpi = 200)
save(d, d1, lin, spl, g_lin, g_spl, abs_tab, targets, summ, file = file.path(od, "dose_response.RData"))
