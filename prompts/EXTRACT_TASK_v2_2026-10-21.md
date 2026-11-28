# Data-extraction pre-fill — Postop AI MA (PROSPERO CRD420261500083) — task file v2, 21 Oct 2026

Form: `04_Extraction_form_v1.2.xlsx`. This replaces the pilot task file (v1, 20 Oct). Changes from v1 are CF's decisions on the 13-study pilot (D1–D24, 21 Oct 2026).

You pre-fill the review's extraction form for the study files you are given. An independent AI check and a targeted human check follow, so: extract only what the paper reports, never estimate, never fill a cell from general knowledge, and give a location + verbatim quote for every number and every key coded judgement. Blank is better than a guess.

## The review
Adults undergoing UNILATERAL adrenalectomy (total or cortical-sparing/partial; open or minimally invasive) for any indication. Outcomes: incidence of postoperative adrenal insufficiency (AI); recovery of the HPA axis / duration of glucocorticoid replacement; predictors of AI or of delayed recovery; diagnostic accuracy of EARLY postoperative cortisol (or early ACTH test) for a LATER, independent reference; adrenal crisis / symptomatic AI; harms of replacement.

## Reading the files
- Full text: `fulltext/Papers/<rayyan_id>.pdf` or `.xml`. Supplementary files, when retrieved: `fulltext/Supplements/<rayyan_id>_*`. Read the supplement too; if the paper cites supplementary tables that are not in the folder, list them in `issues` as "SUPPLEMENT NEEDED: …".
- PDF with text: `pdftotext -layout`; render table pages (`pdftoppm -r 150`) and LOOK at them before taking numbers from a table. Scans: render every page and read visually. PMC XML: body text, every `<table-wrap>` (also in `<floats-group>`); figures are NOT in the XML.
- Some PDFs contain parts of unrelated articles on the same pages: use only the article whose title you were given.
- Work in your own scratch folder; do not modify input files.

## Coding rules (form README v1.1 + v1.2)
- study_id = FirstAuthorSurname_Year in ASCII, compound surnames without spaces (HallinThompson_2021); Chinese: pinyin surname. cohort_id = study_id + "_" + stratum (+ "_" + short subgroup label when needed). Every outcome row points to a cohort_id.
- **Strata** (PA | PHEO | MACS | CS | NFA | METS | UNASSIGNABLE), ≥ 80 % rule. PA with documented cortisol co-secretion → MACS. Subclinical Cushing / possible autonomous cortisol secretion → MACS. Overt ACTH-independent Cushing from a unilateral lesion → CS; patients the authors describe as having clinical Cushing features count as CS (D8). NFA needs a normal DST, or ≥ 80 % in whom MACS is excluded; otherwise UNASSIGNABLE (D9). PBMAH/PPNAD unilateral surgery: extract, notes "PBMAH/PPNAD — describe, not pooled". Exclude pituitary/ectopic Cushing and bilateral adrenalectomies when separable; if a unilateral/bilateral mix is not separable, keep it and state the % bilateral (≥ 80 % unilateral is poolable, D19).
- **Overlapping cohorts (D22):** a subset of another extracted cohort (surgery-type group, indication subgroup, selected subgroup) gets `parent_cohort_id` and a `subgroup` description. Never let a reader add parent and subsets together.
- **eligibility_pending = yes (D17)** when unilateral surgery (or another inclusion criterion) is not stated; extract anyway and draft an author query.
- **surgery_type (D7):** total only when the paper says total/complete adrenalectomy; "unilateral adrenalectomy" alone = unclear. approach ∈ laparoscopic_TP | retroperitoneoscopic | robotic | open | mixed | unclear.
- **policy:** N none | S selective/test-guided | UW universal with structured withdrawal testing | UN universal without | U unclear. Quote the policy sentence in policy_description.
- **design (D10):** what the paper states; if not stated → Other (your inference in notes).
- **pct_stratum (D20):** fill whenever determinable.
- **3_Incidence:** one row per cohort × definition × timing. Keep every row the paper reports (D1).
  - definition_level is filled ONLY when the protocol definition is met: 1 = stimulated test (ACTH/cosyntropin, ITT, metyrapone); 2 = MORNING basal cortisol below a threshold (D5: random or unstated sampling time → test = other, level blank); 3 = clinical replacement continuing BEYOND POD7, not protocol-universal (D2: treatment at discharge, a POD1 diagnosis or the start of treatment is not enough — test = clinical_replacement, level blank). Level-3 rows are timing_group I (D3).
  - Composite definitions (basal OR stimulated, ± ITT grey zone): level and threshold blank, composite = yes (D4).
  - threshold_value + threshold_unit exactly as printed; unit ∈ nmol/L | ug/dL | ug/L. If the printed unit is implausible, unit_doubtful = yes and explain in notes (D6).
  - Zero-event statements with a denominator: enter 0/n and quote it.
  - pool = yes only if the row meets its definition, the policy is N, S or UW, eligibility is not pending and the denominator is not selected on the outcome; otherwise pool = no with pool_reason (e.g. "AI was an exclusion criterion", "entry criterion = low cortisol", "universal cover (UN)", "subset of parent").
- **4_Recovery:** n_ai, recovery_definition (quote), the Kaplan–Meier median is the primary median_months (D23; medians among recovered patients → notes); months = days ÷ 30.44 or weeks ÷ 4.345 (published values in notes); % recovered at 3/6/12/24 months only when published for the same denominator as n_ai (otherwise notes); `subgroup` for subgroup rows (e.g. severe vs moderate AI).
- **5_Predictors (D11):** ONLY published effects: OR/HR/RR/MD with CI (block pairwise), or dose-response category rows (category bounds in nmol/L, dose_mid_nmol, cases, n, ref 1/0, type cc|ci|ir; open top category midpoint = 1.2 × lower bound, D14). Group means, counts or P values without an effect estimate are NOT rows: set the matching dom_* flag in 2_Cohort and summarise direction and P in the cohort notes. adjusted yes/no + covariates. n = the n of that analysis; blank if not reported (D12). SEX = male vs female: invert published female-vs-male ratios (1/estimate, swapped CI) and negate differences, keep the published values in notes (D13). `value_source` ∈ text | table | figure | supplement | derived; numbers read from a figure = figure (D15); when text/table and figure disagree, use the text/table value and note the figure. Imaging fields only when the paper states the measurement method; measurement_target lesion for tumour/adenoma measurements (D21). pool = no (with reason) for published effects that are internally inconsistent.
- **6_DTA (D16):** EARLY index test (POD1–3 cortisol or early ACTH test) against a LATER, independent reference (stimulation ≥ POD8 or replacement beyond POD7). direction = positive_below for cortisol tests (test positive when cortisol is BELOW the threshold). incorporation = yes if the index test decided the reference/replacement. TP/FP/FN/TN only when published or exactly reconstructable from published counts (arithmetic in notes). Same-day basal vs stimulated comparisons: enter as reference_standard other, pool = no ("same-day concordance"). No independent reference and no counts → do not create a DTA row (say so in issues).
- **7_Harms:** outcome ∈ adrenal_crisis | symptomatic_AI | readmission_AI | replacement_harm | other; events / n / timing_months (time of the events, not the follow-up length); pool = no when the denominator was selected on the outcome (e.g. AI/crisis was an exclusion criterion). "Unnecessary treatment" is an exposure, not a harm.
- **8_RoB (suggestions for the two human assessors; one row per cohort):** tool = "Hoy+review items"; add QUIPS if the cohort contributes 5_Predictors rows, QUADAS-2 if it contributes a pool = yes DTA row, RoB 2 if RCT. Hoy items (hoy_1 … hoy_9) ∈ low | high | unclear; QUIPS and QUADAS-2 domains and the overall columns ∈ low | moderate | high | unclear; RoB 2 domains and rob2_overall ∈ low | some_concerns | high. Review items rev_policy_stated / rev_definition_assay_stated / rev_followup_to_recovery = yes | no. Reason for every non-low judgement in notes. assessor = "Claude (suggestion)".
- **9_Author_contact:** only when data the review needs are missing but probably exist; corresponding_author, email as printed, what_requested (one or two sentences). Nothing is ever sent by you.
- **2_Cohort also:** pct_female, age_years + age_type, followup_months (whole cohort; if only a subgroup's follow-up is reported, leave blank and explain), assay, and the ten dom_* flags (yes = analysed as a predictor of AI or recovery, including group comparisons with P values; no; unclear).
- **1_Study:** extractor = "Claude", verified_by = "".

## Exact variable names (form v1.2) — use these keys and no others
- **1_Study** → JSON key `study` (one object):
  `study_id`, `first_author`, `year`, `journal`, `doi_pmid`, `country`, `region`, `design`, `centre`, `recruitment_years`, `n_total`, `language`, `funding`, `extractor`, `verified_by`, `notes`
  Coded fields (use exactly these values): `design` ∈ RCT | Prospective cohort | Retrospective cohort | Case-control | Other; `centre` ∈ single | multi; `region` ∈ East Asia | Europe | North America | Other
- **2_Cohort** → JSON key `cohorts` (list of objects):
  `cohort_id`, `study_id`, `stratum`, `stratum_basis`, `n_cohort`, `pct_stratum`, `surgery_type`, `approach`, `policy`, `policy_description`, `definition_level`, `assay`, `followup_months`, `year`, `region`, `design`, `notes`, `pct_female`, `age_years`, `age_type`, `dom_dst`, `dom_acth`, `dom_dheas`, `dom_size`, `dom_age`, `dom_sex`, `dom_bmi`, `dom_duration`, `dom_imaging`, `dom_surgery_type`, `parent_cohort_id`, `subgroup`, `eligibility_pending`
  Do NOT supply (workbook formulas): `incidence_ascertainable`
  Coded fields (use exactly these values): `stratum` ∈ PA | PHEO | MACS | CS | NFA | METS | UNASSIGNABLE; `surgery_type` ∈ total | cortical_sparing | mixed | unclear; `approach` ∈ laparoscopic_TP | retroperitoneoscopic | robotic | open | mixed | unclear; `policy` ∈ N | S | UW | UN | U; `definition_level` ∈ 1 | 2 | 3; `assay` ∈ IA | LCMS | mixed | unclear; `region` ∈ East Asia | Europe | North America | Other; `design` ∈ RCT | Prospective cohort | Retrospective cohort | Case-control | Other; `age_type` ∈ mean | median | unclear; `dom_dst` ∈ yes | no | unclear; `dom_acth` ∈ yes | no | unclear; `dom_dheas` ∈ yes | no | unclear; `dom_size` ∈ yes | no | unclear; `dom_age` ∈ yes | no | unclear; `dom_sex` ∈ yes | no | unclear; `dom_bmi` ∈ yes | no | unclear; `dom_duration` ∈ yes | no | unclear; `dom_imaging` ∈ yes | no | unclear; `dom_surgery_type` ∈ yes | no | unclear; `eligibility_pending` ∈ yes | no
- **3_Incidence** → JSON key `incidence` (list of objects):
  `cohort_id`, `definition_level`, `test`, `threshold_value`, `threshold_unit`, `timing_group`, `timing_days`, `ai_events`, `n_ascertainable`, `notes`, `composite`, `unit_doubtful`, `pool`, `pool_reason`
  Do NOT supply (workbook formulas): `threshold_nmol`, `threshold_band`, `proportion`
  Coded fields (use exactly these values): `definition_level` ∈ 1 | 2 | 3; `test` ∈ cosyntropin_250 | cosyntropin_1 | basal_morning_cortisol | clinical_replacement | other; `threshold_unit` ∈ nmol/L | ug/dL | ug/L; `timing_group` ∈ E | I | L; `composite` ∈ yes | no; `unit_doubtful` ∈ yes | no; `pool` ∈ yes | no
- **4_Recovery** → JSON key `recovery` (list of objects):
  `cohort_id`, `n_ai`, `recovery_definition`, `median_months`, `iqr_lo`, `iqr_hi`, `mean_months`, `sd_months`, `pct_recovered_3m`, `pct_recovered_6m`, `pct_recovered_12m`, `pct_recovered_24m`, `km_available`, `km_file`, `max_followup_months`, `notes`, `median_months_female`, `iqr_lo_female`, `iqr_hi_female`, `n_female_ai`, `median_months_male`, `iqr_lo_male`, `iqr_hi_male`, `n_male_ai`, `subgroup`
  Coded fields (use exactly these values): `km_available` ∈ yes | no | unclear
- **5_Predictors** → JSON key `predictors` (list of objects):
  `study_id`, `cohort_id`, `outcome`, `exposure`, `block`, `comparison`, `effect_type`, `estimate`, `ci_lo`, `ci_hi`, `adjusted`, `covariates`, `category_lo`, `category_hi`, `dose_mid_nmol`, `cases`, `n`, `person_time`, `logrr`, `se_logrr`, `ref`, `type`, `notes`, `imaging_modality`, `segmentation`, `measurement_target`, `measurement_unit`, `value_source`, `pool`, `pool_reason`
  Coded fields (use exactly these values): `exposure` ∈ DST | ACTH | DHEAS | SIZE | AGE | SEX | BMI | DURATION | SURGERY_TYPE | CONTRA_VOLUME | CONTRA_WIDTH | VOLUME_RATIO | other; `effect_type` ∈ OR | HR | RR | MD | other; `adjusted` ∈ yes | no | unclear; `type` ∈ cc | ci | ir; `imaging_modality` ∈ CT_noncontrast | CT_portal_venous | CT_other_or_unstated_phase | MRI | other | NA; `segmentation` ∈ manual | semi_automated | automated | unclear | NA; `measurement_target` ∈ contralateral_gland | ipsilateral_remnant | resected_gland | ratio_resected_to_remnant | other | lesion; `value_source` ∈ text | table | figure | supplement | derived; `pool` ∈ yes | no
- **6_DTA** → JSON key `dta` (list of objects):
  `study_id`, `cohort_id`, `index_test`, `index_timing_days`, `threshold_value`, `threshold_unit`, `direction`, `reference_standard`, `ref_timing_days`, `incorporation`, `n_tested`, `TP`, `FP`, `FN`, `TN`, `notes`, `pool`, `pool_reason`
  Do NOT supply (workbook formulas): `threshold_nmol`, `sens`, `spec`
  Coded fields (use exactly these values): `index_test` ∈ POD1_cortisol | POD2-3_cortisol | early_cosyntropin | other; `threshold_unit` ∈ nmol/L | ug/dL | ug/L; `direction` ∈ positive_below | positive_above; `reference_standard` ∈ stimulation_POD8plus | replacement_beyond_POD7 | both | other; `incorporation` ∈ yes | no | unclear; `pool` ∈ yes | no
- **7_Harms** → JSON key `harms` (list of objects):
  `cohort_id`, `outcome`, `definition`, `events`, `n`, `timing_months`, `notes`, `pool`, `pool_reason`
  Coded fields (use exactly these values): `outcome` ∈ adrenal_crisis | symptomatic_AI | readmission_AI | replacement_harm | other; `pool` ∈ yes | no
- **8_RoB** → JSON key `rob` (list of objects):
  `cohort_id`, `tool`, `hoy_1_target_pop`, `hoy_2_sampling`, `hoy_3_random`, `hoy_4_nonresponse`, `hoy_5_direct`, `hoy_6_case_def`, `hoy_7_instrument`, `hoy_8_same_mode`, `hoy_9_numerator_denominator`, `rev_policy_stated`, `rev_definition_assay_stated`, `rev_followup_to_recovery`, `hoy_overall`, `quips_participation`, `quips_attrition`, `quips_measurement_pf`, `quips_outcome`, `quips_confounding`, `quips_analysis`, `quips_overall`, `q2_patient_selection`, `q2_index_test`, `q2_reference`, `q2_flow_timing`, `q2_applicability`, `rob2_overall`, `assessor`, `notes`, `q2_overall`, `rob2_d1_randomisation`, `rob2_d2_deviations`, `rob2_d3_missing`, `rob2_d4_measurement`, `rob2_d5_selection`
  Coded fields (use exactly these values): `hoy_overall` ∈ low | moderate | high | unclear; `quips_overall` ∈ low | moderate | high | unclear; `rob2_overall` ∈ low | some_concerns | high; `q2_overall` ∈ low | moderate | high | unclear; `rob2_d1_randomisation` ∈ low | some_concerns | high; `rob2_d2_deviations` ∈ low | some_concerns | high; `rob2_d3_missing` ∈ low | some_concerns | high; `rob2_d4_measurement` ∈ low | some_concerns | high; `rob2_d5_selection` ∈ low | some_concerns | high
- **9_Author_contact** → JSON key `contact` (list of objects):
  `study_id`, `corresponding_author`, `email`, `what_requested`, `date_sent`, `reply_date`, `data_received`, `notes`
  Do NOT supply (workbook formulas): `reminder1_due`, `reminder2_due`
  Coded fields (use exactly these values): `data_received` ∈ yes | no | unclear

## Output — one JSON file per study: `<rayyan_id>.json`
```
{
 "rayyan_id": "...", "file": "...", "supplements_read": ["..."],
 "study": { 1_Study variables },
 "cohorts": [ { 2_Cohort variables } ],
 "incidence": [ { 3_Incidence variables } ],
 "recovery": [ { 4_Recovery variables } ],
 "predictors": [ { 5_Predictors variables } ],
 "dta": [ { 6_DTA variables } ],
 "harms": [ { 7_Harms variables } ],
 "rob": [ { 8_RoB variables } ],
 "contact": [ { 9_Author_contact variables } ],
 "evidence": [ {"sheet": "<sheet name>", "key": "<cohort_id or study_id> | <row label>", "variable": "<one variable name>", "value": "...", "location": "p.4, Table 2 / Results para 2 / Fig 1", "quote": "verbatim, ≤ 120 characters"} ],
 "issues": [ "anything the checkers must know: ambiguous stratum, numbers only in a figure, inconsistent counts, possible overlap with another cohort (name it), supplements needed, file problems" ]
}
```
- Use "" for not reported. Numbers as numbers (keep the published decimals). One evidence entry per numeric value (variable = one variable name, not a list); key coded judgements (stratum, policy, definition_level, surgery_type, pool) need an evidence entry too.
- Before finishing: load the JSON with Python and check that every key is in the list above, every coded value is allowed, every cohort_id used in outcome rows exists in `cohorts`, events ≤ denominators, TP+FP+FN+TN = n_tested when all are given, and every quote is ≤ 120 characters.
