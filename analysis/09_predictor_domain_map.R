# 09_predictor_domain_map.R — protocol v1.2 §3.3 / §7.4: for every included cohort, which of the ten predictor domains were analysed
# (2_Cohort dom_* flags) and which had an effect estimate reported (any 5_Predictors row with that exposure), by stratum (Figure S1).
# With 783 cohorts a cohort-by-cohort tile plot is unreadable, so the figure shows the share of cohorts per stratum and domain; the
# cohort-level map is written as a table.
suppressPackageStartupMessages({library(dplyr); library(tidyr); library(ggplot2)})
load("output/data.RData")
od <- "output/predictors"; dir.create(od, showWarnings = FALSE, recursive = TRUE)
doms <- c(dom_dst = "DST cortisol", dom_acth = "ACTH", dom_dheas = "DHEA-S", dom_size = "Tumour size", dom_age = "Age",
          dom_sex = "Sex", dom_bmi = "BMI", dom_duration = "Duration", dom_imaging = "Imaging morphometry", dom_surgery_type = "Surgery type")
expo_map <- c(DST = "dom_dst", ACTH = "dom_acth", DHEAS = "dom_dheas", SIZE = "dom_size", AGE = "dom_age", SEX = "dom_sex", BMI = "dom_bmi",
              DURATION = "dom_duration", CONTRA_VOLUME = "dom_imaging", CONTRA_WIDTH = "dom_imaging", VOLUME_RATIO = "dom_imaging", SURGERY_TYPE = "dom_surgery_type")
reported <- predictors %>% mutate(dom = unname(expo_map[exposure])) %>% filter(!is.na(dom)) %>% distinct(cohort_id, dom) %>% mutate(reported = TRUE)
long <- cohort %>% select(cohort_id, study_id, stratum, all_of(names(doms))) %>%
  pivot_longer(all_of(names(doms)), names_to = "dom", values_to = "assessed") %>%
  left_join(reported, by = c("cohort_id", "dom")) %>%
  mutate(status = case_when(assessed == "yes" & reported %in% TRUE ~ "analysed, effect reported",
                            reported %in% TRUE ~ "effect reported (domain flag not yes)",
                            assessed == "yes" ~ "analysed, no usable effect",
                            assessed == "unclear" ~ "unclear",
                            TRUE ~ "not analysed"),
         domain = factor(doms[dom], levels = doms),
         stratum = factor(stratum, levels = c("MACS", "CS", "PA", "PHEO", "NFA", "METS", "UNASSIGNABLE")))
write.csv(long %>% select(cohort_id, study_id, stratum, domain, assessed, status), file.path(od, "tableS_predictor_domain_map_by_cohort.csv"), row.names = FALSE)
tab <- long %>% count(stratum, domain, status) %>% group_by(stratum, domain) %>% mutate(share = n / sum(n)) %>% ungroup()
write.csv(tab %>% select(-share) %>% pivot_wider(names_from = status, values_from = n, values_fill = 0),
          file.path(od, "tableS_predictor_domains_by_stratum.csv"), row.names = FALSE)
cols <- c("analysed, effect reported" = "#1b7837", "effect reported (domain flag not yes)" = "#5aae61", "analysed, no usable effect" = "#a6dba0",
          "unclear" = "#d9d9d9", "not analysed" = "#f7f7f7")
p <- ggplot(tab %>% mutate(status = factor(status, levels = names(cols))), aes(domain, share, fill = status)) +
  geom_col(colour = "grey70", linewidth = 0.1) + facet_grid(stratum ~ .) + scale_fill_manual(values = cols) +
  scale_y_continuous(labels = scales::percent, breaks = c(0, 0.5, 1)) +
  labs(x = NULL, y = "Share of cohorts", fill = NULL, title = "Figure S1. Predictor domains analysed and reported, by stratum") +
  theme_bw(base_size = 8) + theme(axis.text.x = element_text(angle = 40, hjust = 1), legend.position = "bottom", strip.text.y = element_text(angle = 0))
ggsave(file.path(od, "figS1_predictor_domain_map.png"), p, width = 7.5, height = 8, dpi = 200)
print(as.data.frame(long %>% filter(status %in% c("analysed, effect reported", "analysed, no usable effect", "effect reported (domain flag not yes)")) %>%
                      count(domain, status) %>% pivot_wider(names_from = status, values_from = n, values_fill = 0)))
