# Adrenal insufficiency after unilateral adrenalectomy across surgical indications — data and code

Systematic review and meta-analysis, registered in PROSPERO (CRD420261500083).
Guanxiong Ding and Ning Li (joint first authors), Chenchen Feng (corresponding author and guarantor).
Department of Urology, Huashan Hospital, Fudan University, Shanghai, China; Fourth Affiliated Hospital of China Medical University, Shenyang, China.

This repository holds the data, code, outputs and documents of the review as frozen for writing on 28 November 2026
(searches to 20 November 2026; trial registers to 28 November 2026). Every number in the paper can be traced to these files.

## Contents

| Folder | What it holds |
|---|---|
| `analysis/` | R scripts `00_setup.R` to `13_rob_check_set.R` and `run_all.R`; `11a_prisma_counts.py` (counts of the PRISMA flow diagram, Python 3 standard library); `11b_results_docx.js` (Word tables, Node.js); `km/` (digitisation of the published Kaplan–Meier curves and the digitised curves in `km/digitised/`) |
| `extraction/datalock_2026-11-25/` | The locked extraction workbook: 438 studies, 783 cohorts. Sheets for studies, cohorts, incidence, recovery, predictors, diagnostic accuracy, harms, risk of bias, the overlap sets, and a README sheet with the coding rules |
| `extraction/rob_human_2026-11-26/final/`, `extraction/rob_check_2026-11-26/final/` | Final risk-of-bias ratings: cohorts in pooled analyses (two reviewers, disagreements arbitrated by the guarantor) and cohorts in descriptive tables only (one reviewer's check of the drafts) |
| `extraction/` | `E_class_exclusions_2026-11-24.csv` (studies excluded at extraction, with reasons) and `Study_ID_registry_2026-10-21.csv` (study identifiers) |
| `results/` | Tables (CSV and one workbook), figures (PDF and PNG), counts of the PRISMA flow diagram (`results/prisma/`) |
| `docs/` | Protocol v1.4, deviations from the protocol, search strategies, the trial-register search, screening guide, extraction form and workflow |
| `prompts/` | Every instruction file given to the language model (Claude, Anthropic) for screening, full-text screening, extraction, verification and the checks of the data lock, in every version used |
| `archives/screening_and_search_records.zip` | Screening decisions at every stage, search records and the trial-register records, in the project's folder layout (unzip at the repository root; `analysis/11a_prisma_counts.py` reads them) |
| `archives/analysis_output_R433_2026-11-28.zip` | The analysis outputs as frozen (R 4.3.3), with session information |

## Reproducing the analysis

1. R 4.3.3 or later with the packages in `analysis/00_setup.R` (brms with rstan needs a C++ toolchain).
2. From `analysis/`: `Rscript run_all.R` (about 20 minutes). Each script runs in its own R session.
3. For the flow-diagram counts, unzip `archives/screening_and_search_records.zip` at the repository root, then from `analysis/`:
   `python3 -I 11a_prisma_counts.py .. ../results/prisma`.

The results were produced in R 4.3.3 (Ubuntu 24.04) and reproduced in R 4.5.2 (macOS, arm64) with the same brms (2.23.0) and
rstan (2.32.7): every frequentist estimate was identical; Bayesian posterior medians differed by at most 0.7 percentage points and
interval limits by at most 1.7 percentage points (Monte Carlo variation across processors), and no GRADE rating changed.
On macOS, the PDF figures of script 11 need XQuartz, and rstan may need BH 1.90.0-1 installed from source for the boost/date_time headers.

## What was changed for publication

- E-mail addresses were removed: from the protocol and the screening guide, and from the extraction workbook, whose author-contact
  sheet was removed at the XML level so that every other cell is unchanged (19 study notes have an address replaced by "[e-mail removed]").
- The abstract and keyword columns were removed from the two record files that carried them (`update_to_screen.csv`, `citation_to_screen.csv`).
- Full texts are not included (copyright). The reviewers' working files and the internal logs are not included.

Checked on these files: the data load (`01_load_and_check.R`) gives the same analysis data as the frozen run apart from the replaced
addresses, and `11a_prisma_counts.py` reproduces the flow-diagram counts byte for byte.

## Use of artificial intelligence

A large language model (Claude, Anthropic; used through the Claude app between September and November 2026; the calibration of the
first-pass screening used a Claude Sonnet model, and the configured model at the end of the work was Claude Opus 5.5, claude-opus-5-5;
the model of other sessions was not recorded) did the first pass of title and abstract screening, the first passes of full-text
screening, the pre-extraction and an independent check of the extracted data, draft risk-of-bias judgements, the digitisation of the
published Kaplan–Meier curves, the analysis code and drafting.
Every inclusion decision and every risk-of-bias rating was made or checked by the reviewers, and the guarantor arbitrated every
disagreement. Most records excluded at title and abstract were excluded by the model alone: the reviewers screened a random sample of
its exclusions, and where the sample held eligible reports the records it had excluded were re-examined (counts in `results/prisma/`).
Extracted data were verified as described in the protocol: in the full workflow, every outcome value, every value read from a figure and
a random 20% of predictor values; in the single-pass tier (studies with descriptive data or event counts only), a random 10% of studies
and every flagged row. The instructions given to the model are in `prompts/`.

## Changes since first publication

- 28 Nov 2026 (evening): the section on the use of artificial intelligence was made precise (exclusions by the model and the level of
  human verification of the extracted data); the citation status was corrected; `docs/Protocol_deviations_2026-11-28.md` now records
  that sections B and C were declared in PROSPERO version 1.5 (published 28 Nov 2026). No data, code or result was changed.

## Licence

Code: MIT licence (`LICENSE`). Data, documents, tables and figures: Creative Commons Attribution 4.0 International (CC BY 4.0).

## Citation

Ding G, Li N, Feng C. Adrenal insufficiency after unilateral adrenalectomy across surgical indications: a systematic review and
meta-analysis. PROSPERO CRD420261500083. Manuscript in preparation.

Questions: please open an issue in this repository.
