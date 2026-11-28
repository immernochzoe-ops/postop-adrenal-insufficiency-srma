# Data-extraction pre-fill — Postop AI MA (PROSPERO CRD420261500083), pilot, 20 Oct 2026

You pre-fill the review's extraction form for the study files you are given. Two human extractors will check EVERY value you enter against the paper, so: extract only what the paper reports, never estimate, never fill a cell from general knowledge, and give a location + verbatim quote for every number and for every key coded judgement. Blank is better than a guess. Read the whole paper (text, tables, figure legends, supplementary text if present in the file).

## The review
Adults undergoing UNILATERAL adrenalectomy (total or cortical-sparing/partial; open or minimally invasive) for any indication. Outcomes: incidence of postoperative adrenal insufficiency (AI); recovery of the HPA axis / duration of glucocorticoid replacement; predictors of AI or of delayed recovery; diagnostic accuracy of early postoperative cortisol (or early ACTH test) for the need for replacement; adrenal crisis / symptomatic AI; harms of replacement.

## Reading the files
- PDF with text: `pdftotext -layout FILE -` for text. Tables often break in text form: render the page (`pdftoppm -r 120 -f N -l N -png FILE /tmp/x/p`) and LOOK at it with the Read tool before taking numbers from a table.
- PDF without a text layer (scan): render every page to PNG and read them visually (Chinese is fine).
- XML (PMC JATS): read the body text and every `<table-wrap>`; strip tags with a short script if helpful.
- Some PDFs contain other, unrelated articles on the same journal pages — use only the article whose title you were given.
- Work in your own scratch folder under /tmp; do not modify the input files.

## Coding rules (from the extraction workbook README)
- study_id = FirstAuthorSurname_Year in ASCII (Chinese: pinyin surname, e.g. Wu_2025). cohort_id = study_id + "_" + stratum (e.g. Lee_2026_MACS). One STUDY may have several COHORTS, one per stratum (or per separately reported group, e.g. total vs cortical-sparing). Every outcome row points to a cohort_id.
- stratum ∈ PA | PHEO | MACS | CS | NFA | METS | UNASSIGNABLE. ≥ 80 % rule: a cohort is a stratum if ≥ 80 % have that indication; otherwise extract each indication separately IF the paper reports it separately, else one UNASSIGNABLE cohort (state the mix in stratum_basis). PA with documented cortisol co-secretion → MACS. Subclinical Cushing / possible autonomous cortisol secretion → MACS. Overt adrenal (ACTH-independent) Cushing from a unilateral lesion → CS. Unilateral surgery for PBMAH/PPNAD: extract, but write "PBMAH/PPNAD — describe, not pooled" in 2_Cohort notes. Exclude from the cohort any pituitary/ectopic Cushing patients and bilateral adrenalectomies when the paper separates them; if it does not, say so in notes.
- surgery_type ∈ total | cortical_sparing | mixed | unclear (≥ 80 % rule). approach ∈ laparoscopic_TP | retroperitoneoscopic | robotic | open | mixed | unclear.
- policy (perioperative glucocorticoid prophylaxis) ∈ N none | S selective / test-guided | UW universal with structured withdrawal testing | UN universal without testing | U unclear. Quote the policy sentence in policy_description.
- definition_level ∈ 1 stimulated test (ACTH/cosyntropin, ITT, metyrapone) | 2 basal morning cortisol below a threshold | 3 clinical replacement beyond POD7 (not protocol-universal).
- 3_Incidence: one row per cohort × definition × timing. test ∈ cosyntropin_250 | cosyntropin_1 | basal_morning_cortisol | clinical_replacement | other. threshold_value + threshold_unit as published (unit ∈ nmol/L | ug/dL; convert µg/L or other units in notes, do not convert in the value). timing_group: E ≤ 7 days | I 8 days–6 weeks | L > 6 weeks–3 months; timing_days = days after surgery as reported. ai_events = patients with AI; n_ascertainable = patients in whom AI could be ascertained (tested / not on universal cover at the time). Zero-event statements ("no adrenal insufficiency / no adrenal crisis occurred") with a denominator: enter 0 / n and quote it; set definition_level 3 if only clinical.
- 4_Recovery: n_ai (patients with AI followed), recovery_definition (quote), median/IQR or mean/SD in MONTHS (convert days/weeks ÷ 30.44 / 4.345 and say so in notes, keep the published number in notes), % recovered at 3/6/12/24 months only if published, km_available yes/no, max_followup_months; sex-specific medians if published.
- 5_Predictors: one row per published effect (outcome = AI or delayed recovery; exposure ∈ DST | ACTH | DHEAS | SIZE | AGE | SEX | BMI | DURATION | SURGERY_TYPE | CONTRA_VOLUME | CONTRA_WIDTH | VOLUME_RATIO | other); block = pairwise (OR/HR/RR/MD with CI) or doseresponse (category rows: category_lo/hi in nmol/L, dose_mid_nmol, cases, n, ref 1/0, type cc|ci|ir). adjusted yes/no + covariates. If only p-values or group means are published, put them in notes with effect_type "other" — do not compute ORs yourself.
- 6_DTA: one row per index test × threshold × reference standard. index_test ∈ POD1_cortisol | POD2-3_cortisol | early_cosyntropin | other; reference_standard ∈ stimulation_POD8plus | replacement_beyond_POD7 | both | other; direction "increasing" if test positive = cortisol BELOW threshold. incorporation = yes if the index test was used to decide replacement/the reference. TP/FP/FN/TN only when published or exactly reconstructable from published counts (show the arithmetic in notes); otherwise leave blank and put sensitivity/specificity/AUC in notes.
- 7_Harms: outcome ∈ adrenal_crisis | symptomatic_AI | readmission_AI | replacement_harm | other; events / n / timing_months.
- 8_RoB (suggestions for the human assessors; one row per cohort): tool = "Hoy+review items" for incidence/recovery; add QUIPS if the cohort contributes predictors; QUADAS-2 if DTA; RoB 2 if RCT. Items low | high | unclear (Hoy items), and low | moderate | high | unclear for QUIPS / QUADAS-2 / overall; review items rev_policy_stated / rev_definition_assay_stated / rev_followup_to_recovery = yes | no. Give the reason for every non-low judgement in notes.
- 9_Author_contact: only when data the review needs are missing but probably exist (e.g. stratum-level numbers for a mixed cohort, AI counts by indication). corresponding_author, email as printed, what_requested (one sentence).
- 2_Cohort also: pct_female, age_years + age_type (mean|median|unclear), followup_months, assay ∈ IA | LCMS | mixed | unclear, and the ten predictor-domain flags dom_dst, dom_acth, dom_dheas, dom_size, dom_age, dom_sex, dom_bmi, dom_duration, dom_imaging, dom_surgery_type = yes (analysed as a predictor of AI or recovery, whatever the result) | no | unclear.
- 1_Study: study_id, first_author, year, journal, doi_pmid, country, region ∈ East Asia | Europe | North America | Other, design ∈ RCT | Prospective cohort | Retrospective cohort | Case-control | Other, centre ∈ single | multi, recruitment_years, n_total, language, funding, extractor = "Claude", verified_by = "".

## Output — one JSON file per study: /mnt/user-data/outputs/extract/<rayyan_id>.json
{
 "rayyan_id": "...", "file": "...",
 "study": {variables of 1_Study},
 "cohorts": [ {variables of 2_Cohort except incidence_ascertainable} ],
 "incidence": [ {cohort_id, definition_level, test, threshold_value, threshold_unit, timing_group, timing_days, ai_events, n_ascertainable, notes} ],
 "recovery": [ {cohort_id, n_ai, recovery_definition, median_months, iqr_lo, iqr_hi, mean_months, sd_months, pct_recovered_3m, pct_recovered_6m, pct_recovered_12m, pct_recovered_24m, km_available, km_file, max_followup_months, notes, median_months_female, iqr_lo_female, iqr_hi_female, n_female_ai, median_months_male, iqr_lo_male, iqr_hi_male, n_male_ai} ],
 "predictors": [ {study_id, cohort_id, outcome, exposure, block, comparison, effect_type, estimate, ci_lo, ci_hi, adjusted, covariates, category_lo, category_hi, dose_mid_nmol, cases, n, person_time, logrr, se_logrr, ref, type, notes, imaging_modality, segmentation, measurement_target, measurement_unit} ],
 "dta": [ {study_id, cohort_id, index_test, index_timing_days, threshold_value, threshold_unit, direction, reference_standard, ref_timing_days, incorporation, n_tested, TP, FP, FN, TN, notes} ],
 "harms": [ {cohort_id, outcome, definition, events, n, timing_months, notes} ],
 "rob": [ {variables of 8_RoB; assessor = "Claude (suggestion)"} ],
 "contact": [ {study_id, corresponding_author, email, what_requested} ],
 "evidence": [ {"sheet": "1_Study|2_Cohort|3_Incidence|...", "key": "cohort_id or short row label", "variable": "...", "value": "...", "location": "p.4, Table 2 / Results para 2 / Fig 1 legend", "quote": "verbatim, ≤ 120 characters"} ],
 "issues": [ "anything the human checker must know: ambiguous stratum, numbers only in a figure, inconsistent counts between abstract and tables, possible overlap with another cohort, file problems" ]
}
Use "" for not reported. Numbers as numbers or strings exactly as published (keep decimals). Every numeric value in incidence, recovery, predictors, dta, harms and the n/%/age values in cohorts must have an evidence entry. Validate your JSON with python before finishing.
