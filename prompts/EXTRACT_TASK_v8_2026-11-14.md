# Data-extraction pre-fill — Postop AI MA (PROSPERO CRD420261500083) — task file v8, 14 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx` (unchanged). This file replaces task file v7 (13 Nov 2026), which batch 5 used.

Tiered extraction applies from batch 2 on (CF, 21 Oct 2026; confirmed 5 Nov 2026):
- This file is for the full workflow v2. It applies to the Includes of feasibility class A and B.
- Class C and D studies get a light pass with their own task file, `EXTRACT_LIGHT_TASK_v4_2026-11-14.md`.
- Class E studies are excluded at extraction once CF has confirmed each of them.

**Changes from v7 (14 Nov 2026, after CF's decisions of 13:56):**
1. **Batch-5 rules.** The 7 batch rules R47–R53 that CF accepted for batch 5 (14 Nov 2026, 13:56, "第 5 批和轻量第 2 批 - 按建议"; `batch05_2026-11-13/rules_batch05.json`) are in the new section "Batch-5 rules R47–R53". Where one of them refines an earlier rule, it takes precedence. R49(a) amends R41(g) and R10(iii): n_ai is the number replaced and followed whenever the paper links the recovery statistic to a known number.
2. **Light-pass rule R54** (crisis labels, Japanese papers and promotion; light-pass batch 2, same reply).
3. **New fixed marker words** for sensitivity analyses: see the start of the batch-5 section.
4. **New pool_reason category** "data-driven cut-off" (R50(d)), and a **new exclusion ground** at extraction: a treatment trial of patients selected on established postoperative AI, with unilateral surgery not stated and no poolable row (R51(f)).
5. **Promoted studies** may now also come from light-pass batch 2 (`light02_2026-11-13/prefill/`).
6. No new variable or coded value.

**Earlier changes (v7, from v6, 13 Nov 2026, after CF's decisions of 14:56):**
1. **Batch-4 rules.** The 8 batch rules R38–R45 that CF accepted for batch 4 (13 Nov 2026, 14:56, "按建议"; `batch04_2026-11-13/rules_batch04.json`) are in the new section "Batch-4 rules R38–R45". Where one of them refines an earlier rule, it takes precedence.
2. **Light-pass rule R46** (crisis coding and other points from light-pass batch 1; CF, same reply).
3. **Fixed marker words** for sensitivity analyses: see the start of the batch-4 section.
4. **Promoted studies** start from their light-pass JSON (new section "Starting from a light-pass JSON").
5. No new variable or coded value. A predictor row with a composite outcome is no longer pool = no for that reason alone (R38(a)).
6. **New issue tag** "LANGUAGE: <language> full text" when the full text is not in the language given in your prompt (batch 4 and light-pass batch 1 each had a Russian paper tagged "en"). It is a reporting convention, not a coding rule.

**Earlier changes (v6, from v5, 13 Nov 2026):**
1. **R3 (design) clarified.** CF accepted this on 13 Nov 2026 (09:04, "按建议") after the human check of batch 2: a retrospective analysis of a prospective registry or cohort is coded Retrospective cohort when the authors describe the analysis as retrospective; Prospective cohort is for a study that was itself run to a prospective protocol. The rule is under "Surgery and design".
2. No new variable, coded value or pool_reason category.

**Earlier changes (v5, from v4, 11 Nov 2026):**
1. **Batch-3 rules.** The 12 batch rules R26–R37 that CF accepted for batch 3 (11 Nov 2026, 07:43, "按建议"; `batch03_2026-11-08/rules_batch03.json`) are in the new section "Batch-3 rules R26–R37" below. Where one of them refines an earlier rule, it takes precedence.
2. No new variable, coded value or pool_reason category. One wording convention is new: the stratum_basis of a CS cohort accepted on the diagnosis label alone says "diagnosis label only" (R31(b)), so that the sensitivity analysis without such cohorts can find them.
3. Corrected after an independent check of the English against the approved Chinese rules (11 Nov 2026): R27, R29, R31, R32, R36(ix) and R37(i).

**Earlier changes (v4, from v3, 8 Nov 2026):**
1. **Batch-2 rules.** The 11 batch rules R15–R25 that CF accepted for batch 2 (5 Nov 2026, 20:35, "按建议"; `batch02_2026-11-05/rules_batch02.json`) are in the new section "Batch-2 rules R15–R25" below. Where one of them refines an earlier rule, it takes precedence.
2. **cohort_id is a fixed key** [R24(iii)] (Identifiers).
3. **New pool_reason category** "unit not reported" [R23(b)].

**Earlier changes (v3, from v2):**
1. **Batch-1 rules.** The 14 batch rules R1–R14 that CF accepted for batch 1 (21 Oct 2026, "按建议"; `batch01_2026-10-21/rules_batch01.json`) are now part of the coding rules below, marked [R1]…[R14]. The human check of batch 1 challenged R7(i) and R8(xi); CF confirmed both on 5 Nov 2026.
2. **study_id** comes from the study-ID registry (`Study_ID_registry_2026-10-21.csv`) and is given to you with each study.
3. **Explanations must match the coding** (new section below). This is the lesson of the batch-1 human check.
4. **Author replies** received by the review team are a data source (`Author_queries_sent_log_2026-11-05.md`).
5. **Studies to exclude at extraction** are flagged in `issues`, not dropped. CF decides.
6. **pool_reason** starts with a category from a fixed list.
7. **Correction (5 Nov 2026, 14:40).** Benign non-adenoma lesions (myelolipoma, cyst, ganglioneuroma) are in the NFA stratum, as protocol §3.1 says; they are not outside the review.

You pre-fill the review's extraction form for the study files you are given. An independent AI check and a targeted human check follow, so:
- extract only what the paper reports;
- never estimate;
- never fill a cell from general knowledge;
- give a location and a verbatim quote for every number and every key coded judgement.

Blank is better than a guess.

## The review
Adults undergoing UNILATERAL adrenalectomy (total or cortical-sparing/partial; open or minimally invasive) for any indication. Outcomes:
- incidence of postoperative adrenal insufficiency (AI);
- recovery of the HPA axis / duration of glucocorticoid replacement;
- predictors of AI or of delayed recovery;
- diagnostic accuracy of EARLY postoperative cortisol (or an early ACTH test) for a LATER, independent reference;
- adrenal crisis / symptomatic AI;
- harms of replacement;
- (additional outcome) the perioperative glucocorticoid policy.

## Reading the files
- **Files.**
  - Full text: `fulltext/Papers/<rayyan_id>.pdf` or `.xml`.
  - Supplementary files, when retrieved: `fulltext/Supplements/<rayyan_id>_*`. Read the supplement too. If the paper cites supplementary tables that are not in the folder, list them in `issues` as "SUPPLEMENT NEEDED: …".
- **How to read.**
  - PDF with text: `pdftotext -layout`; render table pages (`pdftoppm -r 150`) and LOOK at them before taking numbers from a table.
  - Scans: render every page and read it visually.
  - PMC XML: body text and every `<table-wrap>` (also in `<floats-group>`); figures are NOT in the XML.
- **Unrelated articles.** Some PDFs contain parts of unrelated articles on the same pages: use only the article whose title you were given.
- **Author replies.** When your prompt quotes an author's reply to a query from the review team, the reply is a source.
  - Location: "author reply (e-mail N, date)"; quote it verbatim.
  - Where the reply answers the question asked (for example, it corrects a typographical error or states that every operation was unilateral), the reply's value is used. The paper's printed value goes into notes.
  - Write "AUTHOR REPLY USED: …" in `issues`.
- **Scratch.** Work in your own scratch folder; do not modify input files.

## Studies that should not be extracted in full (flag them; CF decides)
- **No review outcome [R1].** The study reports no AI incidence, recovery, predictor, DTA, crisis/symptomatic-AI or replacement-harm data:
  - (a) If it reports the perioperative steroid policy, extract 1_Study, 2_Cohort (with policy and policy_description) and 8_RoB. It contributes to the policy outcome only; there are no outcome rows.
  - (b) If it reports neither an outcome nor a postoperative steroid policy, extract 1_Study and 2_Cohort and write in `issues`: "EXCLUDE AT EXTRACTION? no review outcome and no postoperative steroid policy (R1b)".
  - (c) If the outcomes are only in supplementary files that are not in the folder, write "SUPPLEMENT NEEDED: …".
- **Strata too small [R14].** Every stratum has < 10 patients, also when stratum-level data are given (R45(a)). Write "EXCLUDE AT EXTRACTION? every stratum < 10 patients (protocol §3.2; R14)". Do not split a whole-series zero-event statement into stratum rows.
- **Treatment trial selected on established AI [R51(f)].** Every patient was enrolled because of established postoperative AI, unilateral surgery is not stated and no row is poolable: write "EXCLUDE AT EXTRACTION? treatment trial selected on established postoperative AI (R51(f))" and extract the rows as usual.
- **Outside the review.** The operation is not an adrenalectomy for an adrenal indication: write "EXCLUDE AT EXTRACTION? <reason>" and extract 1_Study and 2_Cohort only. Examples:
  - a normal adrenal removed en bloc with a nephrectomy or with a retroperitoneal sarcoma (R7(iv));
  - a lesion excised without removing adrenal tissue (e.g. cyst excision only), when the paper says so.
- **Not outside the review (correction of 5 Nov 2026, 14:40).** Myelolipoma, adrenal cyst, ganglioneuroma and other benign lesions with a normal hormonal work-up belong to the "non-functioning / other benign" stratum, coded NFA (protocol §3.1). They are NOT a reason to exclude a study or to remove patients from a denominator. An earlier version of this file listed cysts and ganglioneuromas as outside the review; that was wrong.

## Coding rules (form README v1.1 + v1.2, D1–D24, and batch rules R1–R14, R15–R25, R26–R37, R38–R46 and R47–R54)

### Identifiers [R2]
- **study_id:** use the registry ID given in your prompt (e.g. Zhang_2007a). Check the first author and year against the paper; if they differ, keep the registry ID and say so in `issues`.
- **Surnames:** hyphenated surnames keep the hyphen and spaces are removed (Eller-Vainicher_2010, HallinThompson_2021).
- **cohort_id:** study_id + "_" + stratum (+ "_" + a short subgroup label when needed). Every outcome row points to a cohort_id.
- **cohort_id is a fixed key [R24(iii)].** Once the pre-fill has created a cohort_id, a later change of stratum changes only stratum, pct_stratum and stratum_basis, never the cohort_id (Wang_2017b_MACS, Shen_2006_MACS, Koide_2004_MACS).

### Strata and eligibility
- **Strata** (PA | PHEO | MACS | CS | NFA | METS | UNASSIGNABLE), ≥ 80 % rule:
  - PA with documented cortisol co-secretion → MACS.
  - Subclinical Cushing / possible autonomous cortisol secretion → MACS.
  - Overt ACTH-independent Cushing from a unilateral lesion → CS. Patients the authors describe as having clinical Cushing features count as CS (D8).
  - NFA ("non-functioning / other benign", protocol §3.1): non-functioning adenoma, myelolipoma, cyst, ganglioneuroma and other benign lesions with a normal hormonal work-up. For adenomas, NFA needs a normal DST, or ≥ 80 % of patients in whom MACS is excluded; otherwise UNASSIGNABLE (D9).
  - PBMAH/PPNAD unilateral surgery: extract, with notes "PBMAH/PPNAD — describe, not pooled".
  - Exclude pituitary/ectopic Cushing and bilateral adrenalectomies when they can be separated.
- **Eligible share [R7, D19].** Count together every patient outside the protocol: bilateral surgery, adrenocortical carcinoma (ACC), ACTH-dependent Cushing, children.
  - A cohort whose eligible share is ≥ 80 % stays poolable. State the share in notes.
  - Below 80 %, its outcome rows are pool = no ("eligible share < 80 %").
- **Stratum rules [R7].**
  - (i) A cortisol-secreting carcinoma is ACC and does not count towards CS (Zhang_2007a: adenomas 57/72 = 79.2 % → UNASSIGNABLE; CF confirmed 5 Nov 2026).
  - (ii) An author's "hypercortisolism" group with no evidence of adrenal adenoma / ACTH independence, in which Cushing's disease was not excluded → UNASSIGNABLE.
  - (iii) A "subclinical Cushing" group in which it cannot be confirmed that ≥ 80 % met the DST criterion → UNASSIGNABLE; do not split it.
  - (iv) A normal adrenal removed routinely with a nephrectomy → UNASSIGNABLE (see "Outside the review").
- **UNASSIGNABLE cohorts [R12(ii)]:** leave pct_stratum blank and write the composition in stratum_basis.
- **Policy reported for one subgroup only [R12(iii)].** A series that reports the steroid policy for one indication subgroup only: create only that subgroup's cohort and describe the whole series in notes.
- **eligibility_pending (D17, [R6]):**
  - yes when unilateral surgery (or another inclusion criterion) is not stated. Extract anyway and draft an author query (English-language papers only, see 9_Author_contact).
  - (i) "Unilateral" not stated, but each patient had one tumour, bilateral disease was excluded, or PA was lateralised → no; give the basis in notes.
  - (ii) "Adult" not stated:
    - adult department and no patient < 18 recorded → no;
    - some patients < 18 but ≥ 80 % adults and not separable → no, with a note;
    - the proportion of children is unknown and possibly large (e.g. "all ages") → yes.
- **Overlapping cohorts (D22).** A subset of another extracted cohort (surgery-type group, indication subgroup, selected subgroup) gets `parent_cohort_id` and a `subgroup` description. Never let a reader add parent and subsets together.
- **Overlap between reports [R13].** If the paper says its patients were reported elsewhere, or that it includes another report's patients, write "OVERLAP: …" in `issues` and name the other report (its registry ID when your prompt gives it). Do not decide which report is primary; the overlap matrix and CF do that.

### Surgery and design
- **surgery_type (D7, [R5]):**
  - ≥ 80 % total → total;
  - ≥ 80 % cortical-sparing (partial adrenalectomy, enucleation) → cortical_sparing;
  - otherwise mixed, with the proportions in notes;
  - "unilateral adrenalectomy" alone, without proportions → unclear.
- **approach** ∈ laparoscopic_TP | retroperitoneoscopic | robotic | open | mixed | unclear. Same ≥ 80 % rule. Laparoscopic without saying transperitoneal or retroperitoneal → unclear.
- **design (D10, [R3]):**
  - A consecutive surgical series with a clear denominator and a stated direction of data collection → Retrospective cohort or Prospective cohort, whatever the authors call it ("case series", "descriptive").
  - A retrospective analysis of a prospective registry or cohort (clarified 13 Nov 2026): when the authors describe the analysis as retrospective ("we retrospectively analyzed …") → Retrospective cohort. Prospective cohort is only for a study that was itself run to a prospective protocol.
    - Wang_2021a and Bruedgam_2023, retrospective analyses of the prospective German Conn's registry → Retrospective cohort.
    - Heinrich_2019, which its authors call a "prospective registry study" → Prospective cohort.
    - Studies that call themselves a retrospective review of a prospectively maintained database were already coded Retrospective cohort in batches 1–3 (Taylor_2026, Raffaelli_2017, Ortiz_2016).
    - Quote the authors' wording in notes.
  - No direction stated at all → Other (your inference in notes).
  - Explicit random allocation → RCT; contradictions go in notes, and RoB 2 domain 1 is judged accordingly.
- **centre [R12(i)]:** one department operating in two affiliated hospitals → single (both sites in notes).
- **region [R12(iv)]:** Turkey → Europe; Iraq, Thailand → Other.
- **pct_stratum (D20):** fill whenever determinable.

### Policy
- **Codes:** N none | S selective/test-guided | UW universal with structured withdrawal testing | UN universal without | U unclear. Quote the policy sentence in policy_description.
- **Boundary cases [R4]:**
  - (i) One stress dose for everyone (pre- or intra-operative), postoperative treatment on demand → S. Mention the stress dose in policy_description; it does not prevent postoperative ascertainment of AI.
  - (ii) Everyone kept on replacement and tapered by follow-up visits, with no named withdrawal test or stopping criterion → UN.
  - (iii) Treatment by diagnosis (only Cushing / cortisol-secreting adenomas): treated share of the cohort < 20 % → S; ≥ 80 % → UN; who was treated or for how long unclear → U.
  - (iv) Universal perioperative cover plus a timed withdrawal test for every patient → UW.
  - (v) A parent cohort whose strata had different policies → code the majority stratum's policy and describe each stratum's policy in policy_description.

### 3_Incidence
- **One row per cohort × definition × timing.** Keep every row the paper reports (D1).
- **definition_level** is filled ONLY when the protocol definition is met:
  - 1 = stimulated test (ACTH/cosyntropin, ITT, metyrapone).
  - 2 = MORNING basal cortisol below a threshold. D5: random or unstated sampling time → test = other, level blank.
  - 3 = clinical replacement continuing BEYOND POD7, not protocol-universal. D2: treatment at discharge, a POD1 diagnosis or the start of treatment is not enough → test = clinical_replacement, level blank. Level-3 rows are timing_group I (D3).
- **Composite definitions** (basal OR stimulated, ± ITT grey zone): level and threshold blank, composite = yes (D4).
- **Units.** threshold_value + threshold_unit exactly as printed; unit ∈ nmol/L | ug/dL | ug/L. If the printed unit is implausible, unit_doubtful = yes and explain in notes (D6).
- **Zero-event statements** with a denominator: enter 0/n and quote it.
- **Special cases [R8]:**
  - (i) A stimulation test, with an ITT added for indeterminate results (no basal criterion) → level 1, not composite.
  - (ii) 2_Cohort.definition_level: fill it whenever an AI definition is stated, even without event counts.
  - (iii) A basal-cortisol screen with stimulation only for the screen-positive → composite (D4); sensitivity analyses only.
  - (iv) "Low cortisol AND symptoms" (a conjunctive definition) → test other, level blank, composite no, pool = no ("conjunctive definition").
  - (v) Impossible printed counts (events > denominator) → events blank, printed numbers in notes, pool = no ("impossible count"), and an author query if the paper is in English.
  - (vi) Taper milestones under universal replacement are not AI → no row; mention them in notes.
  - (vii) AI counts that appear only in the preoperative work-up, with no postoperative time → no row; notes (and an author query if the paper is in English).
  - (viii) "No patient received replacement" with policy N → a 0/n level-3 row (timing I). The Hoy items reflect the weak ascertainment.
  - (ix) Symptom-only zero-event statements:
    - Under universal replacement (UN), a symptom-only zero-event statement → 7_Harms symptomatic_AI is the main record. If a 3_Incidence row is kept, it is pool = no. The two are never added.
    - An undefined "adrenocortical insufficiency" without symptoms or tests goes in 3_Incidence only.
    - A 7_Harms row that counts the same events as an undefined incidence row → pool = no.
  - (x) Counts assembled from case narratives → no row. A denominator implied only by a section heading → keep the row, pool = no.
  - (xi) A zero-event statement that covers the whole cohort:
    - Remove from the denominator the patients who are ineligible and exactly identifiable, or who could not show AI because they were on protocol treatment (Wang_2010 PA 0/71; Yuan_2012b 0/32, with the 2 Cushing's disease patients removed; CF confirmed 5 Nov 2026).
    - Do not remove anyone when there are events.
    - An observation window (e.g. POD1–7) → timing_days = its last day.
  - (xiii) Mineralocorticoid deficiency is not AI in this review → 7_Harms other, pool = no.
- **pool** = yes only if:
  - the row meets its definition;
  - the policy is N, S or UW;
  - eligibility is not pending;
  - the eligible share is ≥ 80 %;
  - the stratum has ≥ 10 patients;
  - the denominator is not selected on the outcome.

  Otherwise pool = no with a pool_reason (see below).

### pool_reason (all sheets with pool) [R8(xii)]
pool_reason starts with ONE of these categories, then " — " and the specifics:
- definition not met
- policy UN or U
- eligibility pending
- eligible share < 80 %
- stratum < 10 patients
- denominator selected on outcome
- composite – sensitivity only
- conjunctive definition
- subset of parent
- parent of subsets
- internally inconsistent
- impossible count
- PBMAH/PPNAD – describe only
- same-day concordance
- duplicate or overlapping row
- unit not reported [R23(b)]
- data-driven cut-off [R50(d)]

Example: "definition not met — replacement not shown beyond POD7". UNASSIGNABLE is not itself a pool_reason.

### 4_Recovery
- **Basic fields:**
  - n_ai, and recovery_definition (quoted).
  - The Kaplan–Meier median is the primary median_months (D23). Medians among recovered patients go to notes.
  - Months = days ÷ 30.44 or weeks ÷ 4.345; published values go in notes.
  - % recovered at 3/6/12/24 months only when published for the same denominator as n_ai; otherwise notes.
  - `subgroup` for subgroup rows (e.g. severe vs moderate AI).
- **Special cases [R10]:**
  - (i) Only a mean duration of replacement, n_ai unknown → keep the row (mean_months, n_ai blank). It does not enter the median/KM pooling.
  - (ii) Only resolution of symptoms, no HPA re-assessment → keep the row with the months blank, notes "recovery not assessed".
  - (iii) In a UW cohort where everyone was replaced and stopped by test, n_ai = the number replaced with stopping data.
  - (iv) Recovery percentages at two time points with different denominators → keep each, and say in notes that they cannot be combined.

### 5_Predictors
- **What is a row (D11).** ONLY published effects: OR/HR/RR/MD with CI (block pairwise), or dose-response category rows. Group means, counts or P values without an effect estimate are NOT rows: set the matching dom_* flag in 2_Cohort and summarise direction and P in the cohort notes.
- **Dose-response category rows:**
  - category bounds in nmol/L, dose_mid_nmol, cases, n, ref 1/0, type cc|ci|ir;
  - open top category midpoint = 1.2 × lower bound (D14).
- **Effect fields:**
  - adjusted yes/no + covariates.
  - n = the n of that analysis; blank if not reported (D12).
  - SEX = male vs female: invert published female-vs-male ratios (1/estimate, swapped CI) and negate differences; keep the published values in notes (D13).
  - `value_source` ∈ text | table | figure | supplement | derived. Numbers read from a figure = figure (D15); they stay pool blank until a human has checked them against the figure. When text/table and figure disagree, use the text/table value and note the figure.
- **Imaging fields** only when the paper states the measurement method; measurement_target lesion for tumour/adenoma measurements (D21).
- **Special cases [R9]:**
  - (i) Two groups split at one DST cut-off with case counts only (no effect estimate) → dose-response category rows (cases/n). Counts reconstructed exactly from a published sensitivity/specificity may be used, value_source = derived.
  - (ii) Open categories: use the group's published median or mean as dose_mid when the paper gives one. Otherwise the top category takes 1.2 × its lower bound (D14) and the bottom category's lower bound is 0.
  - (iii) The same exposure in several model steps → pool the authors' final model; the other steps pool = no ("duplicate or overlapping row").
  - (iv) A 2×2 table that could be reconstructed but was not analysed by the authors is not entered.
  - (v) An OR at a cut-off chosen by ROC in the same data, or a model adjusted for a variable affected by the outcome → pool = no. Midnight ACTH is coded ACTH but pool = no (not comparable with morning ACTH).
  - (vi) An effect whose P value contradicts its CI → pool = no ("internally inconsistent"), and an author query if the paper is in English.

### 6_DTA (D16)
- **What qualifies.** An EARLY index test (POD1–3 cortisol or an early ACTH test) against a LATER, independent reference (stimulation ≥ POD8, or replacement beyond POD7).
- **Coding:**
  - direction = positive_below for cortisol tests (test positive when cortisol is BELOW the threshold);
  - incorporation = yes if the index test decided the reference/replacement;
  - TP/FP/FN/TN only when published or exactly reconstructable from published counts (arithmetic in notes).
- **Same-day comparisons** of basal vs stimulated cortisol: enter as reference_standard other, pool = no ("same-day concordance").
- **No independent reference and no counts** → do not create a DTA row; say so in `issues`.

### 7_Harms
- **Coding:**
  - outcome ∈ adrenal_crisis | symptomatic_AI | readmission_AI | replacement_harm | other;
  - events / n / timing_months (the time of the events, not the length of follow-up);
  - pool = no when the denominator was selected on the outcome (e.g. AI or crisis was an exclusion criterion).
- "Unnecessary treatment" is an exposure, not a harm.
- **Special cases [R11]:**
  - (i) Wound infection that the authors attribute to glucocorticoids → other, pool = no.
  - (ii) Event times given as an interval → use its upper end (e.g. "the 2nd postoperative week" → 0.46 months).
  - (iii) Drug adverse effects in a trial comparing two replacement drugs → replacement_harm (even when the symptoms overlap with AI), pool = no (a treatment comparison, not an incidence).
  - (iv) One pooled row per cohort and harm. If several rows with different, possibly overlapping windows describe the same harm, pool the row that covers the main risk period; the others are pool = no ("duplicate or overlapping row").

### 8_RoB (suggestions for the two human assessors; one row per cohort)
- **tool** = "Hoy+review items"; add QUIPS if the cohort contributes 5_Predictors rows, QUADAS-2 if it contributes a pool = yes DTA row, RoB 2 if RCT.
- **Values:**
  - Hoy items (hoy_1 … hoy_9) ∈ low | high | unclear;
  - QUIPS and QUADAS-2 domains and the overall columns ∈ low | moderate | high | unclear;
  - RoB 2 domains and rob2_overall ∈ low | some_concerns | high;
  - review items rev_policy_stated / rev_definition_assay_stated / rev_followup_to_recovery = yes | no.
- **Reasons:** give a reason for every non-low judgement in notes.
- **assessor** = "Claude (suggestion)".

### 9_Author_contact
- **When.** Only when data the review needs are missing but probably exist; corresponding_author, email as printed, what_requested (one or two sentences).
- **Which papers.** English-language papers only (CF, 21 Oct 2026). If your prompt says the study was already queried on 5 Nov 2026, do not draft a new query for the same question; record the existing query in notes instead.
- **Status.** A draft is a suggestion. CF decided on 5 Nov 2026 not to wait for replies, and nothing is ever sent by you.

### 2_Cohort also
- pct_female, age_years + age_type.
- followup_months for the whole cohort. If only a subgroup's follow-up is reported, leave it blank and explain.
- assay.
- The ten dom_* flags: yes = analysed as a predictor of AI or recovery, including group comparisons with P values; no; unclear.

### 1_Study
extractor = "Claude", verified_by = "".

### Batch-2 rules R15–R25 (CF, 5 Nov 2026, "按建议")
Where one of these rules refines a rule above, it takes precedence. The examples are batch-2 studies.

- **R15 Whole-series zero-event statements.** A statement such as "no patient with a non-Cushing unilateral tumour needed replacement" may be split into one 0/n row per stratum when that stratum's number of eligible (unilateral) patients follows exactly from the paper and is ≥ 10 (level 3 etc., pool judged as usual). The whole-series row then becomes the parent: pool = no ("parent of subsets"). R14 applies only when every stratum has < 10 patients.
  - Inconsistent counts (e.g. 12 in Methods, 14 in Discussion) are not exact: do not split.
  - If a few patients with two diseases cannot be assigned, so that a stratum's n is only a range, remove them from the zero-event denominators of both strata, use the lower bound and give the range in notes (Knyazeva_2025: PHEO 0/175, PA 0/204).
- **R16 Rows from exact arithmetic on printed counts.** When every term is a printed, non-overlapping count of the same cohort and no assumption is needed, the row counts as reported. Keep it, write the arithmetic in notes and set value_source to derived. Counts pieced together from case narratives stay excluded (R8(x)). This covers:
  - (i) subtracting a published subgroup from the whole series (Bruedgam_2023: 22/100 minus MACS 4/14 → PA without MACS 18/86); the whole series becomes the parent, pool = no;
  - (ii) adding counts (Ibrahimli_2026: 71 = 18 + 53);
  - (iii) back-calculating from a printed percentage when exactly one integer fits (Morelli_2022: 40 % × 25 = 10);
  - (iv) when every treated patient had stopped replacement by a stated time, % recovered at that time and later = 100 (Engin_2026).
- **R17 Mixed parents and UNASSIGNABLE cohorts.**
  - (i) When a mixed cohort has stratum subsets, the parent's 3_Incidence, 4_Recovery and 7_Harms rows are pool = no ("parent of subsets") whatever the threshold. Its DTA and DST dose-response rows are judged as usual, because these are not stratified by indication.
  - (ii) Rows of an UNASSIGNABLE cohort may be pool = yes on the row criteria (R8(xii)); the analysis keeps them out of the stratum models.
- **R18 Stratum confirmation.**
  - (a) A linked report of the same patients (linked in the overlap table, statements consistent) may confirm stratum and eligibility facts only; outcome data still come from each report itself (Wang_2018a's inclusion criterion DST > 1.8 µg/dL confirms MACS for Wang_2017b).
  - (b) R7(iii) is strict: a share meeting the DST criterion is confirmed only by a distribution-free bound (mean and SD that guarantee ≥ 80 %), not by a normal approximation.
  - (c) Myelolipomas, cysts, ganglioneuromas and other benign non-adenoma lesions with a normal work-up are NFA, "other benign" (protocol §3.1). They are in the review and are not removed from zero-event denominators. Only an operation stated to remove no adrenal tissue (cyst deroofing alone) is outside the review. Adenomas still need D9 (normal DST).
  - (d) A phaeochromocytoma with cortisol co-secretion inside a MACS series is coded MACS, as PA with cortisol co-secretion is. Subclinical Cushing's with no test or cut-off stated → UNASSIGNABLE (R7(iii)).
- **R19 Policy.**
  - (a) In a UW cohort whose withdrawal test is on or before POD7 and in which only test failures continue replacement, the level-3 events are the test failures: level 3, timing I, pool yes (not added to the test row). If universal cover itself continues beyond POD7: pool = no.
  - (b) A planned withdrawal with a timed test in every patient counts as UW (R4(iv)), even if the hold was shorter than 24 h. That validity issue goes to RoB (hoy_7 high) and the sensitivity analyses.
  - (c) A test whose name or timing is not stated → UN.
  - (d) N = no routine glucocorticoids (no prophylaxis, no stress dose for everyone) and no systematic postoperative test that decides treatment; clinically suspected AI is treated as usual. S = a stated postoperative test decides replacement, or a single stress dose for everyone (R4(i)). Both are poolable.
- **R20 Surgery type and approach.**
  - (a) total when the paper shows that the whole gland was removed and partial resection was not the practice (the authors reject partial resection, or describe removing the rest of the gland). "Adrenalectomy", "unilateral adrenalectomy" or "removal of the adrenal" alone stay unclear.
  - (b) The ≥ 80 % surgery-type share uses n_cohort as denominator, like pct_stratum; the share among unilateral operations goes into notes.
  - (c) approach = unclear when no proportions are published; mixed only when published proportions show that no approach reaches 80 %.
- **R21 Incidence and harms details.**
  - (i) A stimulation test without dose or cut-off: level 1, test other, threshold blank, poolable, with a note.
  - (ii) Two cut-offs for the same measurement in one cohort: in the same threshold band, pool the authors' main definition and set the other to pool = no ("duplicate or overlapping row"); in different bands, both may be pool = yes, with "not additive" in notes (each model uses one row per cohort).
  - (iii) Counts of patients "still on glucocorticoids at last contact" measure persistence, not incidence: enter no timing-L incidence row; put them in 4_Recovery or notes.
  - (iv) When the paper lists all events completely by group, zero counts by elimination may be entered (Shen_2006: CS 0/14 for symptomatic AI and for crisis). R8(x) concerns case narratives that do not claim completeness.
  - (v) Symptomatic AI and adrenal crisis are different outcomes; one group may have a pool = yes row for each (R11(iv) concerns one outcome).
  - (vi) When the paper explicitly restricts glucocorticoids to certain patients and times, with no sign of continued replacement, an R8(viii)-type 0/n level-3 row may be entered; the weak ascertainment shows in Hoy6/Hoy9. If the paper is silent on glucocorticoids, enter no row.
- **R22 R8(xi) extended.** R8(xi) applies to every zero-event row in 3_Incidence and 7_Harms: remove exactly identifiable, non-overlapping ineligible patients (Alesina_2010 CS: 8 bilateral, 1 ACC, 1 Cushing's disease → 0/89). Rows with events are not reduced. Say so in notes.
  - For an undefined zero-event statement about follow-up, also remove the patients who had already reached the outcome and were on replacement (Ibrahimli_2026: 0/139 → 0/107, original n in notes; test other, level blank, pool = no).
  - Benign non-adenoma lesions are not a reason to remove patients (R18(c)).
- **R23 Predictors.**
  - (a) Read R9(vi) numerically: treat printed values as rounded. If no combination of rounding reproduces the printed P (beyond approximation error), pool = no ("internally inconsistent") and add the point to the author query.
  - (b) An effect whose unit is not reported: keep the row (D11), write "unit not reported" in comparison and set pool = no with the category "unit not reported"; the authors are asked.
- **R24 Coding conventions.**
  - (i) Age and sex reported only for a larger group: fill them if the operated cohort is ≥ 80 % of that group, with the group and its n in notes.
  - (ii) No "adults" and no ages: eligibility_pending = no when nothing points to patients under 18 (no paediatric setting, no "all ages"); give the reason in notes.
  - (iii) cohort_id is a fixed key (see Identifiers).
  - (iv) centre = single when the patients analysed come from one centre under one protocol and no other contributing centre is named, even if the database is called "multicenter"; quote it in notes.
  - (v) A general statement that the database was used in earlier studies does not trigger OVERLAP unless the study named is in the registry.
- **R25 Overlaps decided by CF (5 Nov 2026).**
  - Hunt_1975 is primary over Biglieri_1966 (PA; Biglieri pool = no).
  - Wang_2019 is primary over Wang_2018a and Wang_2017b (MACS; both pool = no).
  - Wang_2021a is a subset of Heinrich_2019 (Wang_2021a pool = no).
  - For PA, Heinrich_2019 is primary over Bruedgam_2023 (Bruedgam's PA rows for sensitivity only; its MACS row stays).
  - Kahramangil_2022 and Ibrahimli_2026 are independent (disjoint strata).
  - Every other pairing with a study not yet extracted is UNK in the overlap table until both are extracted (R13(ii)); flag it with "OVERLAP:" in issues.

### Batch-3 rules R26–R37 (CF, 11 Nov 2026, "按建议")
Where one of these rules refines a rule above, it takes precedence. The examples are batch-3 studies.

- **R26 Policy when the paper does not describe its perioperative practice.**
  - (a) Glucocorticoids are mentioned only as treatment for patients with clinical AI (e.g. a short course of prednisone), and routine cover is not mentioned → N (R19(d)), not U. Say in policy_description that the code is inferred, and set rev_policy_stated = no (Zhang_2010, Kong_2001, Yang_2026; for Yang the alternative reading S would also be poolable). An author's advice in the Discussion to give glucocorticoids after surgery is not the practice reported (Kong_2001).
  - (b) The paper states that no patient received glucocorticoids after surgery → N; its level-3 zero-event row is poolable without waiting for an author reply (Asari_2006: "After surgery, all patients had sufficient adrenal function without hormone therapy" → PHEO 0/12).
  - (c) The paper says only that no patient "needed" replacement, and routine perioperative cover cannot be excluded → U, pool = no; the author query decides (Suurd_2025: Table IV counts only the patients who needed replacement).
- **R27 What a level-3 row needs.** R19(a) decides only whether such a row can be pooled. The row itself needs a record that every patient counted was still on replacement after POD7:
  - a duration of replacement (a minimum or a range of more than 7 days);
  - replacement noted at a visit or test after POD7; or
  - the whole group still on replacement at a stated time after POD7.

  A median or IQR alone is not enough (D2). If the paper says only "replacement until recovery", create no level-3 row; add one if a supplement or an author reply gives the durations (Koh_2024). A reported replacement row without such a record keeps definition_level blank (D2; Ortiz_2016). Vassiliadi_2011's level-3 row, 4/10, meets the rule.
- **R28 "Immediate postoperative" timing.** A test done "in the immediate postoperative period" counts as an early test within POD7 (timing E). This satisfies R19(a) and R19(c) (Vassiliadi_2011: UW, level 3, 4/10, pool = yes).
- **R29 No rows at another study's cut-offs.** Levels 1 and 2 use the study's own cut-off or threshold (protocol §3.2). Do not derive an incidence row at a cut-off that the paper mentions only when it describes other studies: R16 completes counts for the study's own definitions and does not create new ones. Put counts that follow exactly into the notes of the study's own row (Zelinka_2022: no rows for < 138 nmol/L, 0/150, or < 275 nmol/L, 1/150).
- **R30 PA with cortisol co-secretion.** Only an abnormal DST establishes co-secretion (protocol §3.1). Patients without a DST still count as PA, and an abnormal UFC or late-night salivary cortisol alone does not change the stratum (Zelinka_2022 stays PA: 124/150 = 82.7 %). A group defined by any abnormal DST, UFC or late-night salivary cortisol, whose DST quartiles guarantee only ≥ 77 % with an abnormal DST, is not confirmed as MACS under R18(b) → UNASSIGNABLE (Johnson_2024, PA/HC group).
- **R31 Cushing syndrome by biochemistry or by label.**
  - (a) "Overt" Cushing defined by the authors with a biochemical cut-off only (e.g. 1 mg DST ≥ 5.0 µg/dL), without clinical features → UNASSIGNABLE, because D8 requires clinical Cushing features (Ortiz_2016_CS, 5 patients; the cohort_id stays, R24(iii)).
  - (b) A diagnosis of "Cushing syndrome" or "Cushing adenoma", with no subclinical category and no evidence against overt disease → CS. Give the basis in stratum_basis and say there that CS rests on the diagnosis label alone, with the words "diagnosis label only" (use them only for such cohorts): a sensitivity analysis leaves these cohorts out (Zhang_2014b_CS, 106 patients). Where a table of presenting complaints is mutually exclusive (as in Zhang_2014b), do not read it as the share of patients with Cushing features.
- **R32 Follow-up.**
  - (a) A follow-up value reported only for a larger group is used only if the cohort is ≥ 80 % of that group (as R24(i)). Otherwise leave the follow-up value (followup_months or max_followup_months) blank and give the range in notes (Kong_2001: max_followup_months blank; Zhou_2017a_CS: max_followup_months 48 is the upper end for all 97 patients → blank).
  - (b) When a table and the text disagree for the same cohort, use the table value and put the text value in notes (Asari_2006: Table 1, 120.4 months; text and abstract, 81.5 months).
- **R33 Timing of a zero-event statement with individual windows.** Use the upper end of the longest observation window and give the range and the mean in notes (R8(xi), R22). Koie_1998: replacement for 7–33 months → 33. Zhang_2014b: follow-up 6–36 months → 36. With zero events this value only marks the window; it changes no count.
- **R34 Lower bound when diagnosis or side is unknown.** For zero-event rows only, R15's lower bound may also be used when some patients' diagnosis or side is unknown. Enter the lower bound if it follows exactly from printed counts by subtraction and is ≥ 10, and give the range in notes (Zhou_2017a: PA 0/43, possibly 43–58). Every patient in the lower bound is certainly PA and certainly had no event, so the count is exact; representativeness goes into notes and RoB.
- **R35 No row from a general complication statement.** A general statement such as "no serious perioperative complications", which names neither adrenal crisis nor AI, creates no 7_Harms row; mention it in the cohort notes (Zhou_2017a). R21(iv) allows zeros by elimination only from a complete list of events.
- **R36 Further details.**
  - (i) A self-selected re-test subgroup of fewer than 10 patients gets no cohort and no rows (Honda_2013: 6 patients re-tested at 1 year).
  - (ii) A "still on replacement at discharge" row (D2, pool = no) whose discharge day is unknown: leave the timing blank (Ortiz_2016, 9/22).
  - (iii) Table values that contradict the authors' own count under their stated criterion:
    - if the paper says the criterion was applied at the physician's discretion, keep the count and put the contradiction in notes and RoB (Ortiz_2016, PA 0/9);
    - if the criterion was strict, pool = no ("internally inconsistent").
  - (iv) An increment criterion (e.g. a cortisol rise of ≥ 5 µg/dL): threshold blank, notes start with "INCREMENT CRITERION", level 1 (Koie_1998).
  - (v) Groups whose membership can be decided by the outcome → pool = no ("denominator selected on outcome"; Kong_2001).
  - (vi) A protocol that can only have been run prospectively (consent at enrolment, measurements planned before and after surgery) may be coded Prospective cohort, with the inference stated in notes (Jia_NA).
  - (vii) A level-3 zero-event row (R21(vi)) and a symptomatic-AI zero-event row supported by the same statement may both be pool = yes. They are two outcomes in separate models and are never counted twice in one model (Zhang_2014b, Jia_NA).
  - (viii) A parent cohort treated by diagnosis, with a treated share between 20 % and 80 %: code each stratum subset's policy separately; the parent follows R4(v) (Zhang_2014b).
  - (ix) Of a stratum row and a surgery-type subgroup row, enter the one the paper reports directly; put the count obtained by elimination in notes (Yang_2026: PA total adrenalectomy 4/39 entered; the PA stratum 4/44 in notes).
  - (x) For information (merge step): when a coded value changes after the pre-fill, the change log carries the new value; from batch 4 on, the build also marks the pre-fill's evidence entries for that value as superseded. Your part is the rule "Explanations must match the coding" below.
- **R37 Partial dexamethasone, same-day DTA, crisis or readmission, completeness statements.**
  - (i) Some patients received a long-acting glucocorticoid perioperatively (Johnson_2024: dexamethasone 4–10 mg on POD0 in 68 of 207), which suppresses POD1–3 cortisol. Exact counts for the unexposed patients (printed, or by R16) are graded, and their pool status judged, as usual. Whole-cohort POD1–3 cortisol rows are pool = no ("definition not met — some patients received dexamethasone"). R4(i) still applies to stress doses that do not interfere with the measurement.
  - (ii) Same-day concordance DTA: enter only the authors' defining and recommended cut-offs (Johnson_2024: ≤ 5 and ≤ 10 µg/dL), pool = no; the table's other cut-offs go into notes.
  - (iii) Code adrenal_crisis only when the paper calls the event a crisis, reports intravenous glucocorticoids for hypotension or shock, or otherwise meets the protocol definition. Otherwise code readmission_AI and give the details in the symptomatic-AI row (Johnson_2024: one readmission, no crisis row).
  - (iv) A completeness statement tied to a test covers only the patients who had that test:
    - rows with events use the number tested (Johnson_2024, OH 2/39);
    - zero-event rows use the number tested minus those still on replacement at discharge (R22: MACS 0/28, PA/HC 0/11, PA 0/26);
    - the parent row (2/152) is pool = no.
  - (v) "No patient needed replacement again after withdrawal" → a 3_Incidence follow-up row with an undefined definition: test other, level blank, timing L, patients who never stopped removed (R22), pool = no — as for Ibrahimli_2026. No 7_Harms row (Kim_2016, 0/34).

### Batch-4 rules R38–R45 (CF, 13 Nov 2026, 14:56, "按建议")
Where one of these rules refines a rule above, it takes precedence. The examples are batch-4 studies. Several rules introduce fixed marker words; write them exactly as given, because sensitivity analyses search for them: "composite:" (start of a predictor outcome), "cut-off not reported", "mixed timing", "severity-restricted", "clinically suspected, not biochemically confirmed:" (start of a harms definition), "survey-elicited symptoms", "NON-KM MEDIAN" (start of recovery notes), "DST cut-off not stated" (stratum_basis).

- **R38 Predictors (5_Predictors).**
  - (a) The outcome definition alone does not decide whether a predictor row is pooled: D11, R9 and R23 have no outcome condition, and the protocol's limit on composite definitions (§3.3, D4) concerns incidence rows. A row that meets the row conditions is pool = yes; the outcome starts with "composite:" and states the definition, and a sensitivity analysis keeps only predictors of level-defined outcomes (as Tian_2024a, Hamidi_2026). Aggarwal_2026: Table III age, sex and DST ORs and both DST category rows pool = yes; its Table III ACTH OR stays pool = no as "internally inconsistent" (CI 0.09–6.8 per 1 pg/mL beside 0.95 (0.83–1.04) for the same covariate in Table IV; author query).
  - (b) "Glucocorticoids still taken 1 year after surgery", modelled in all operated patients (Aggarwal Table IV: 76 of 160 without AI), is an unconditional fixed-time outcome, not delayed recovery among patients with AI: outcome "persistent AI — glucocorticoids beyond 1 year, all operated patients", pool = yes, pooled only with other unconditional fixed-time outcomes.
  - (c) DST category rows (R9(i)) whose cases are the AI events of a cohort with policy U or UN are pool = no ("policy UN or U"), like its incidence rows. R9(v) (a cut-off chosen by ROC in the same data) also applies to such rows (Chulkov_2025).
  - (d) dose_mid: when the paper prints a group's mean or median, use it for closed and open groups alike (one convention per study, as R9(ii)); otherwise the midpoint of a closed group, and R9(ii)/D14 for an open group. The other value goes into notes (Foster_2021: 83.87 nmol/L, midpoint 93.81 in notes).
  - (e) Analysis n (D12): fill it when it is stated or follows from explicit statements (whole cohort analysed, missing values excluded beforehand, no missing data); leave it blank when it would be a guess or values may be missing (Sugiura_2018: n = 64; the complete-case models of Kim_2016 and Aggarwal: blank).
  - (f) R9(i) (category count rows) is for the DST only; similar groupings of other variables, such as tumour size, get no row (Chulkov: CT size > 39 mm).
  - (g) A hazard ratio whose event is prolonged replacement (Sugiura Table 2: HR > 1 = longer replacement) is entered as printed, with the direction stated in comparison. Before "delayed recovery" effects are pooled, the analysis sets > 1 = delayed recovery: an HR for time to recovery is inverted, its CI swapped and the printed value kept in notes (as D13 for SEX).
  - (h) dom_*: yes = the paper prints a result for the factor and AI or recovery (estimate, P value or "no association"); unclear = the paper says the factor was measured and compared but prints no result (Prete_2017 dom_acth); no = not measured, or clearly not analysed against AI or recovery. dom_imaging = yes only for imaging volumetry (volume or width of the contralateral or remnant gland; form and protocol §3.3). A CT/MRI laterality classification is not one of the ten domains → no, with the comparison in notes (Aggarwal).
- **R39 Incidence (3_Incidence).**
  - (a) Morning sampling is stated but no cut-off, unit or assay: level 2 by analogy with R21(i), test basal_morning_cortisol, threshold blank, pool = yes; notes say "cut-off not reported", so that threshold-band models leave the row out, and the authors are asked (Billmann_2021: 53/234).
  - (b) One event count that combines planned tests of different timing groups and is not split by test: timing_group and timing_days of the first planned test (Billmann: E, day 2); notes say "mixed timing" and list the later tests. R8(xi)'s "last day" stays for zero-event windows.
  - (c) Under universal cover (UW/UN) the number still on replacement at a fixed time (not a withdrawal test done in every patient) is persistence, i.e. recovery data: no incidence row (R21(iii), extended from "last follow-up" to any fixed time). The count goes to 4_Recovery (pct_recovered at that time, or notes). Create a test row only when the paper says every patient had a withdrawal test by that time (basal or stimulation, either → composite, D4; e.g. Eller-Vainicher_2010, Morelli_2018) (Prete_2017: the two 2-month rows deleted).
  - (d) Under a non-universal policy, a zero status count at a fixed time after POD7 ("no patient needed replacement at 1 month") is a level-3 zero only if the paper excludes replacement between POD8 and that time. If an earlier count still had patients on replacement (e.g. at 1 week), definition_level is blank and pool_reason starts "definition not met" (Li_2010a: six 1-month zero rows; the CS partial-resection row 0/6 stays level 3 because its 1-week count was already 0). The cohort's definition_level stays 3.
  - (e) A level-3 count that is only a minimum (some treated patients stopped in hospital, stop dates not reported): keep level 3 and the documented count, give the range in notes, pool = no ("definition not met — replacement beyond POD7 not recorded for k of n treated patients (true count k–n)"; another main category, if any, first) (Huo_NA: 8/39, true count 8–12).
  - (f) A parent incidence row that includes events of a subgroup under protocol universal replacement (UN): definition_level blank; the level-3 count is the subgroup row with policy N or S (Lowery_2017: parent 6/16 blank, sCS 2/11 level 3). 2_Cohort.definition_level may stay 3 (R8(ii)).
  - (g) 2_Cohort.definition_level: fill the level of any protocol-meeting criterion that the paper states for the cohort, even when the authors' main definition is composite (R8(ii)); leave it blank only when the only stated definition is composite or the criterion is invalid in that cohort (e.g. dexamethasone, R37(i)) (Aggarwal: 2).
  - (h) R33 also applies to the zero-event rows of 3_Incidence: timing_days = the longest individual window among the patients in the denominator after R22 (months × 30.44; exact table values when printed); a level-3 row keeps timing_group I (D3) (Takayasu_1979: PA 4810, PHEO 4414 days).
  - (i) Printed counts that contradict each other, with no table to decide (Inoue_2012: abstract "5 of 6", results "all CS patients"): enter one count, the other reading in notes, pool = no ("internally inconsistent"), until a table or an author reply decides.
- **R40 Harms (7_Harms).**
  - (a) The same events are entered once, under the paper's label (R37(iii)). A separate symptomatic_AI row is created only when the paper itself reports symptomatic AI (its own words or count, as Shen_2006) or lists every AI event (R21(iv)); otherwise the notes of the crisis row say that the crisis patients had symptoms. A zero statement that names two outcomes still gives two rows (R36(vii)) (Huo_NA: symptomatic_AI 12/39 deleted).
  - (b) Rows with outcome "other" are never pooled. A death row that repeats events already in a symptomatic_AI or readmission_AI row is pool = no ("duplicate or overlapping row"). adrenal_crisis only under R37(iii) (He_2012: no crisis row).
  - (c) A count that comes from a single narrated case can be pooled only for severe, hospital-level outcomes (readmission, crisis) and only when the paper reports the complications of the whole cohort (R37(iii), Johnson_2024). Symptomatic AI needs a count or a completeness statement (R8(x), R21(iv)), because milder episodes go unrecorded (He_2012: symptomatic_AI pool = no, pool_reason "definition not met — single narrated fatal case"; readmission_AI pool = yes; the death row, outcome other, pool = no).
  - (d) A severity-restricted crisis zero (Billmann: "Addison crisis requiring ICU admission" 0/234, Clavien-Dindo grade 4): keep adrenal_crisis 0/n, pool = yes, quote the restriction in definition, and write "severity-restricted" in notes; the author query asks about crises treated outside the ICU.
  - (e) Empirically treated "suspected AI" (glucocorticoids for symptoms suggesting AI, not confirmed biochemically) counted as symptomatic AI: pool = yes; the definition starts "clinically suspected, not biochemically confirmed:" (Aggarwal).
  - (f) A statement covering all patients that excludes all withdrawal symptoms "even adrenal failure" also excludes crisis: two zero rows (symptomatic_AI and adrenal_crisis, pool = yes, never added) (Xu_2015).
  - (g) Persistent hypotension after phaeochromocytoma removal treated with glucocorticoids, which the paper does not link to AI: no 7_Harms row (R35). R37(iii)'s "intravenous glucocorticoids for hypotension or shock" applies only when the paper links the event to AI (Kutovyi_2021).
  - (h) Symptoms elicited by a questionnaire of non-specific complaints (Chulkov: questionnaire at 2 months plus 08:00 cortisol < 295 nmol/L, 19/45): symptomatic_AI pool = yes, notes "survey-elicited symptoms, point prevalence at 2 months".
  - (i) "No AI requiring hospital or emergency care": one readmission_AI 0/n row whose notes say that it also covers crises; no adrenal_crisis row (Kozen_2025).
- **R41 Recovery (4_Recovery).**
  - (a) A median that counts, for patients still on replacement at the closing date, the time to that date as their duration is neither a Kaplan–Meier median nor a median among the recovered: keep it in median_months; notes start "NON-KM MEDIAN" and give the number censored (Prete_2017: CS 18.5 and parent 9 marked, individual durations already requested in the author query; the SH-PACS median of 6 is not marked, because it has no censoring if the paper's list of patients still on hydrocortisone is complete).
  - (b) Mean replacement time among those who stopped: n_ai = patients replaced and followed; the mean goes into mean_months (R10(i); not used in median/KM pooling) and notes say that it covers only those who stopped and so underestimates the replacement time of the whole cohort; a median among the recovered goes into notes (D23) (Wei_2013, Xu_2015).
  - (c) Mean ± SD and median both printed, with censoring and numbers unclear (Hirsch_2018: 26.3 ± 34.7, median 12; 16 of 45 still on treatment): mean and SD in the fields, the median in notes, n_ai blank (UN, R10(i)).
  - (d) % recovered is entered when it follows from complete individual durations (a printed duration of T months counts as stopped at T, as R16(iv)) or from exact printed ranges; the derivation goes into notes (Lowery sCS; Xu: 0 at 3 months, arm B also 0 at 6 months). R16(iv) remains the rule for 100 % when all stopped.
  - (e) The last withdrawal is counted from discharge and the discharge day is not reported: use R16(iv) only at times for which it holds for any stay ≤ 2 months, give the bound in notes and leave earlier times blank (Huo_NA).
  - (f) No recovery row from a single narrated case (R8(x), R36(i)); the narrative stays in the cohort notes (Zhang_2011).
  - (g) Under UN, a mean replacement time of all patients replaced by protocol: n_ai blank (R10(i); R10(iii) only for test-guided UW), notes "all n replaced". R16(iv) needs a statement that every treated patient stopped; it cannot come from the upper end of a duration range (He_2012: one patient died on day 50 while on replacement).
  - (h) A mixed cohort with at most 54 % eligible patients and only whole-cohort recovery data (Agrawal_2026: 41 of 103 had pituitary surgery): rows only for the adrenal CS cohort; whole-cohort values in notes.
- **R42 Policy.**
  - (a) A planned postoperative cortisol test that does not decide replacement (only a few patients "needing" it were supplemented and most low values went untreated), with no routine cover mentioned → N (inferred; R26(a), R19(d)), not S (Billmann).
  - (b) Universal hydrocortisone plus a named withdrawal test with a stated criterion, done in every patient at the planned stop (after hydrocortisone is stopped, at a scheduled visit), counts as a timed test under R4(iv) even without a fixed postoperative day → UW. R19(c)'s UN remains for tests whose name or criterion is not stated (Shen_2006) (Sugiura_2018: UW).
  - (c) R4(v)'s "majority policy" is a policy that covers > 50 % of the patients; when none does, use (d) (Zhang_2011: the largest group, PA 20/65, had no glucocorticoids and routine glucocorticoids concerned only 25–32 of 65 → N, inferred).
  - (d) Treatment by diagnosis with the number treated not reported: when the printed counts can place the treated share neither below 20 % nor at ≥ 80 %, and R4(v) cannot decide → U, rev_policy_stated = yes. A subgroup with printed composition is coded on its own share (Huo_NA: parent U; the crisis subgroup, 1/12 treated → S).
  - (e) Planned postoperative preventive replacement for a share of the patients chosen by the clinicians (or by preoperative findings), none for the others: treat it as R4(iii) — < 20 % → the others' policy; ≥ 80 % → UN (UW with a timed test); 20–80 % → U (Furuta_2009: 13/18 → U; Furuta_2015_MACS of batch 1, 6/8 → U at data lock).
  - (f) R26(a) also applies to an undefined "postoperative AI": no perioperative practice described, only replacement for those who developed AI → N (inferred, rev_policy_stated = no); S, an equally possible reading, goes into policy_description (Saini_2024).
- **R43 Strata.**
  - (a) A stated inclusion criterion contradicted by the paper's own table (Sugiura: 1 mg DST > 1.8 µg/dL, but Table 1 minimums 1 and 1.1): the criterion cannot confirm the share (R18(a)); give the bound that the printed data confirm (R18(b)); below 80 % → UNASSIGNABLE, pct_stratum blank, composition in stratum_basis (R12(ii)).
  - (b) A named DST that is a necessary diagnostic criterion, ≥ 80 % non-suppressed, but no numeric cut-off printed: MACS under protocol §3.1 (the study's own criterion with biochemical documentation); R18(d) means "neither test nor cut-off → UNASSIGNABLE". stratum_basis contains the fixed words "DST cut-off not stated" (Furuta_2009). Patients non-suppressed only at the 8 mg DST count under the study's criterion.
  - (c) Overt CS as the inclusion criterion, with only a general admission that incidentaloma-detected patients "may be subclinical" (no count, criterion or test results): not contrary evidence → CS, stratum_basis "diagnosis label only" with the printed bound (Hirsch_2018: 10–23 of 50 detected as incidentalomas) (R31(b)). An ICD-10 diagnosis plus a UFC criterion (≥ 2–4 × ULN), with no clinical features and no subclinical category, is also R31(b) (Agrawal_2026).
  - (d) PBMAH/PPNAD "describe only" applies when the paper names macro- or micronodular hyperplasia, or calls the bilateral disease hyperplasia (Lowery_2017). Bilateral lesions not called hyperplasia (Aggarwal's bilateral subgroup) are not treated as PBMAH.
  - (e) R36(v) applies only when the outcome can move patients into or out of the group's denominator (Kong_2001: postoperative AI can establish the diagnosis; "those not given steroids"; "those not needing replacement"). A subgroup whose membership is fixed before the outcome (period, DST, preoperative category, intraoperative decision on cover) is judged by the usual row conditions: the stated handling is its policy, and selection bias goes into hoy_2 and a sensitivity analysis (Foster_2021: no-glucocorticoid group 0/14 → pool = yes; the author query also asks whether these 14 were all operated in 1996–2008 with a DST read as normal, and whether any was later tested or treated for AI). When a necessary criterion separates the group and an optional criterion includes postoperative AI, name this in stratum_basis only (Inoue_2012).
  - (f) A group-level statement of Cushing features that names the cohort's diagnosis satisfies D8: CS without "diagnosis label only", the statement quoted in stratum_basis (Zhang_2011_CS).
- **R44 Descriptors.**
  - (a) n_total is at least the sum of the top-level cohorts. When an article has top-level cohorts outside its own stated study size, n_total = all its patients included in the review, and the paper's study size goes into notes (Sugiura: 64 + 21 = 85).
  - (b) Israel → Other (added to R12(iv)).
  - (c) Operations done before 1990, before endoscopic adrenal surgery: approach = open, notes "inferred from the operation dates" (Takayasu_1979; Biglieri_1966 at data lock). A series that spans 1990 follows the paper.
  - (d) Follow-up: when mean and median are both printed, enter the median and give the mean in notes; when only one is printed, enter it and state its type in notes (Hirsch: median 48, mean 60 in notes).
  - (e) R32(b)'s "table value" includes a mean computed exactly, with no assumption, from a table that lists every patient (R16); the computation and the text value go into notes (Takayasu_1979_CS: 1103/15 = 73.5; text 78). When an assumption would be needed, use the text value (Takayasu PHEO: Table 3 includes the time of a patient who died → text value 93; PA: text 96, which agrees with the table mean 94.5).
  - (f) When a cohort reports only age at onset or at diagnosis, age_years takes that value and notes state the time point; leave it blank only when the cohort has no age at all (Wei_2013: 38.7, as Koie_1998 and Asari_2006).
  - (g) "Adenoma resection" names the lesion, not the extent → surgery_type unclear; cortical_sparing only when partial resection, enucleation or a preserved remnant is stated; total only under R20(a) (Wei).
  - (h) A fixed follow-up schedule that applies to every patient ("blood pressure at 6 months", or only "visits at 3, 6 and 12 months") can serve as follow-up even when printed only for a larger group; R32(a)'s 80 % limit does not apply to a schedule (Li_2010a: 6; Wonglhaw_2024: 12).
- **R45 Other.**
  - (a) When every stratum has < 10 patients, R14 applies even if stratum-level data are given: protocol §3.2's minimum is per stratum, and the whole-series row is the parent of the stratum subsets (R17(i)), so no row can be pooled. Flag "EXCLUDE AT EXTRACTION?" (Inoue_2012, excluded by CF on 13 Nov; light pass: Muth_2011, Gunlusoy_2004).
  - (b) A table missing from the file (e.g. a PMC XML with only an image reference): "SUPPLEMENT NEEDED: …" in issues, e.g. "SUPPLEMENT NEEDED: PDF or Table 1 image of the main paper (kju-53-414-i001.jpg)". "FIGURE ONLY" is only for values that can be read only from a figure.
  - (c) When two pool_reason categories apply, start with the category that a rule imposes unconditionally (e.g. R17(i) "parent of subsets") and give the other defect after " — " (Foster_2021).
  - (d) R17(i) applies only when a subset has a row for the same outcome in the same sheet. Policy-only subsets (R12(iii), R36(viii)) do not trigger it, and the parent row is judged on the row conditions (R17(ii)) (Zhang_2011: crisis 1/65 → pool = yes).
  - (e) A single-stratum cohort reported both as a whole and by surgery type: pool the whole-cohort row; the surgery-type subsets are pool = no ("subset of parent"). A moderator analysis of surgery type may use the subsets instead of the parent, never both (Billmann).
  - (f) Chulkov_2025's full text is in Russian (the list said "en"); the AI pre-fill, check and arbitration used the Russian original. Its rows are left out of the by-hand draw, because they cannot be checked without AI translation; the reviewer (GD) checks them with AI translation, confirming every number against the paper's tables, and the Methods say so. Had GD or NL read Russian, CF could have kept the rows in the draw. (In a light-pass spot check, which is done without any AI tool, see R46(i).)

### Light-pass rule R46 (CF, 13 Nov 2026, 14:56, "按建议"; light-pass batch 1, questions Q1–Q3)
- **R46 Crisis coding and other points from the light pass.**
  - (a) A "crisis" that is shock or hypotension after phaeochromocytoma removal, treated with pressors, fluids or transfusion and no glucocorticoid, or attributed by the authors to catecholamines (noradrenaline), is not an adrenal crisis: outcome other, pool = no (as R40(g)). Zhang_2014a: crisis 2/103 → 1/103, plus 1 other; Zhu_2010: the whole-series 1/48 → other, while its zeros by elimination (PA 0/24, CS 0/15) stay.
  - (b) An undefined crisis with no reported diagnosis keeps the paper's label (Yao_2020 2/62, pool = no; Su_2019 2/46; Mu_2010 3/54, called crises in the abstract).
  - (c) Intravenous glucocorticoid without hypotension or shock, in an event the paper does not call a crisis → symptomatic_AI only, no crisis row (Xie_2021 1/76, Coste_2017 1/520).
  - (d) Only a statement of "no signs of adrenal insufficiency and no other obvious complication" → adrenal_crisis 0/n, as Jia_NA of batch 3 (Li_2013 0/227).
  - (e) A fall in blood pressure during surgery after the tumour was removed, treated with ephedrine and glucocorticoid and in half of the cases attributed to blood loss → other (Li_1986).
  - (f) Crisis zeros by elimination from a complete list of complications are kept (R21(iv); Jiao_2010 0/16, Toniato_2009 0/23).
  - (g) A Russian "acute adrenal insufficiency" with no description of symptoms or treatment → incidence row only; "acute" alone does not make it a crisis, so no crisis row (Sadriev_2015).
  - (h) Policy and promotion boundaries:
    - a steroid statement about a few patients (Goto_2020: perioperative cover for the 2 patients without a contralateral adrenal) does not show, under R21(vi), that the others received none: no level-3 zero row (no 0/65), not promoted; the harms zeros stay and are spot-checked;
    - after universal cover, a planned test whose "no AI" is inferred from group means is not an event count, so there is no poolable row even under UW (Chu_2018 0/70, Hao_2017 0/67, not promoted). The two papers have nearly identical methods and tables from different hospitals, possibly a duplicate publication: OVERLAP flagged, to be settled before data lock;
    - "A replacement dose of hydrocortisone was given to all patients", placed right after the sentence on cortisol-secreting tumours, may refer only to those patients: keep the literal UN, give the S reading in policy_description; the cohort contributes its policy only (Bansal_2025);
    - under UN, a symptomatic case treated until about POD10 is not level 3: the protocol's level 3 needs replacement that is not universal, and R19(a) extends it only to UW (Jiao_2010).
  - (i) Text and table disagree: use the table (R32(b)) and give the text value in notes (Ma_2018: vomiting in the hydrocortisone arm, text 1, Table 1 2). A light-pass paper in a language the reviewers cannot read (Sadriev_2015, Russian; Gunlusoy_2004, Turkish, excluded): the spot check uses no AI tool, so rows that cannot be read are marked CANNOT with the language in the note and counted separately, not as errors; CF can name a reader, or allow AI translation as for Chulkov_2025 (R45(f)), with this stated in the results.

### Batch-5 rules R47–R53 (CF, 14 Nov 2026, 13:56, "第 5 批和轻量第 2 批 - 按建议")
Where one of these rules refines a rule above, it takes precedence; R49(a) amends R41(g) and R10(iii). The examples are batch-5 studies. New fixed wordings, to be written exactly as given, because sensitivity analyses and checkers search for them:
- "timing not reported" (start of incidence notes, R48(a));
- "INCONSISTENT COUNT" (recovery notes, R49(c));
- "data-driven cut-off" (pool_reason category, R50(d));
- "coding assumed from the label" (comparison, R50(b));
- "crisis neither confirmed nor excluded" (harms notes, R52(c));
- "N, implied by the stated by-diagnosis rule (R19(d))" (policy_description, R47(e));
- "among the <n> followed", with the number followed in place of <n>, e.g. "among the 191 followed" (notes on follow-up, R49(e));
- "definition not met — DST read on urinary 17-OHCS, no serum-cortisol bounds" (pool_reason, R50(g));
- "one combined analysis (MACS + adrenal CS), count once" (2_Cohort notes, R50(h));
- "not checkable from the paper" (the checker's note, R53(c));
- in R54: "definition not met — the counted events are fever and gastrointestinal upset" (pool_reason, R54(a)).

Two earlier wordings now apply more widely: "diagnosis label only" (R31(b)) to every CS cohort accepted on the label alone (R51(c)), and "clinically suspected, not biochemically confirmed:" (R40(e)) to every event described in R52(b).

- **R47 Policy.**
  - (a) R42(e)'s "20–80 % covered → U" applies only when the covered patients have no timed test. When all patients have the same timed test and the cover is given to one diagnostic stratum with a planned withdrawal (that stratum UW, R4(iv), R19(b)), code the policy that covers > 50 % of the patients (R36(viii) with R4(v)/R42(c)). Lee_2017: author query e-mail 3 (question 2) is unanswered, so the parent stays U for now (33/99, pool = no). If the reply says that the other 53 patients received no glucocorticoid: the SH subset UW; PA, PHEO and NFA N (inferred; S if the POD5 result decided replacement); the parent N (53/99 uncovered); 33/99 as an UNASSIGNABLE row with pool = yes (R17(ii)). If question 1 gives event counts by group, the parent row becomes "parent of subsets" (R17(i)).
  - (b) An in-house protocol that the paper cites but does not describe does not set this paper's policy code, even when another extracted report describes it: R18(a) is for strata and eligibility only. Code from the paper's own words (when inferred, rev_policy_stated = no) and put the reading of the cited protocol in policy_description. DeAlcubierre_2026 cites the protocol of Bonaventura_2024 (UW in batch 1), but says itself that every operated patient had a postoperative HPA-axis assessment and that only the 9 with AI were replaced → S (inferred).
  - (c) Universal replacement "until the ACTH stimulation test normalised": the test is named and every patient's withdrawal depends on it, so it is a withdrawal test with a stated criterion under R42(b), even without dose, cut-off or timing → UW. UN only when the name of the test or the withdrawal criterion is not stated (R42(b) on R19(c)) (DeLaVilleon_2016).
  - (d) The last branch of R4(iii) ("who was treated or for how long unclear → U") is subordinate to the share branches (< 20 % → S; ≥ 80 % → UN). "Unclear who was treated → U" applies only when the printed counts cannot fix the share (R42(d)). "Unclear for how long → U" applies only when the duration decides the code, that is, when ≥ 80 % are covered and both stress dosing (S, R4(i)) and continued cover (UN) are possible. Fu_2015: the 4 hypercortisolism patients (4/21 = 19 %) received glucocorticoids from 2 days before surgery, end not stated → parent S, not U (as the Lin_NA parent in batch 5).
  - (e) A stated rule that decides who receives perioperative glucocorticoids, including a rule by diagnosis, is a stated policy (rev_policy_stated = yes). Groups outside the rule are coded N, and their policy_description says "N, implied by the stated by-diagnosis rule (R19(d))", without citing R26(a). The "inferred N" of R26(a) and R42(f) is only for papers that describe no perioperative practice at all (Walker_2017: two policy_description texts rewritten, codes unchanged).
  - (f) A protocol given in the Discussion in advisory wording ("can be …", "can usually be …"), in a paragraph that ends with the group's own result ("in our 15 patients cortical function had recovered at 3 months"): code it literally (UN, rev_policy_stated = yes) and give U as a sensitivity reading in policy_description (Wang_2007). Kong_2001's advice did not concern the study's own patients, which is why R26(a) applied there.
  - (g) The boundary between R26(c) and R26(a):
    - the only glucocorticoid information is a count of patients "needing (replacement)", zero included, and no postoperative assessment of every patient is described → U (R26(c); Balci_2020);
    - postoperative AI is reported and treated, and no routine cover is mentioned → N, inferred (R26(a), R42(f));
    - in addition, a systematic postoperative test in every patient is stated and its result decides replacement → S, inferred (R19(d); DeAlcubierre_2026); if the test does not decide replacement, N (R42(a)).

    A high share of overt CS goes into notes and risk of bias only; it does not change the code.
- **R48 Incidence (3_Incidence).**
  - (a) A level-2 row without the postoperative day of the test (nor whether glucocorticoids were given before the test): keep level 2 and pool = yes, leave timing_group and timing_days blank, and start notes with the fixed marker "timing not reported", so that models by timing group leave the row out; ask the authors (by analogy with R39(a); Ricciato_2014 14/16).
  - (b) An event count from one planned test done within a printed window: when the window lies within one timing group, timing_days = the upper end of the printed window and timing_group follows from it; the protocol schedule goes into notes (Klose_2004: "2–3 weeks" → 21, I). A window across a timing-group boundary: see (c). Among planned tests, R39(b)'s "mixed timing" is still used only for counts that combine several of them.
  - (c) A planned test whose window crosses a timing-group boundary ("in the second postoperative month" = days 31–60, across the I/L boundary): timing_group from the upper end of the window (L); timing_days blank, because the test day is unknown and any single day would be an estimate; the window in notes; no "mixed timing" (Papierska_2015, Papierska_2014).
  - (d) A cumulative count without a planned test, with every event day printed: timing_days = the last event day (as R11(ii) for the matching 7_Harms row); when the event days fall in different timing groups, notes add "mixed timing". When the event days are not printed, use the last day of the observation window (R8(xi)) (Yuan_2012a: L, 75 days; pool = no for other reasons).
  - (e) Counts of a larger or another in-house series given only in the Discussion, outside the analysed cohort, with composition, laterality and policy not described: no cohort and no rows; mention them in the cohort notes and in issues. A series that contains the analysed cohort is never extracted separately, and n_total stays that of the analysed series (Cui_2012: 0/218 and 11/124).
  - (f) A paper's count that is not itself a level-3 count ("treated with glucocorticoids within 1 month", 7/35), where replacement beyond POD7 can be shown for only some patients: keep the paper's count row with definition_level blank and pool = no (R27: "A reported replacement row without such a record keeps definition_level blank"), and give the bounds in notes (4–7/35; PA 0–2/12; NFA 2–5/23). Derive no level-3 "minimum" rows (4/35, 0/12, 2/23): a level-3 row of 0/12 would be read as a zero-event result. R39(e) is only for a paper that itself reports a level-3 count that is a lower bound (Huo_NA) (Ren_2024).
  - (g) A subgroup of < 10 patients chosen by the physicians within a stratum of ≥ 10 (Karsli_2026: 4 of 23 MACS patients not covered under institutional practice): no subgroup cohort. The subgroup's rows hang under the stratum cohort with pool = no, category "stratum < 10 patients", stating that the row's denominator is < 10 (protocol §3.2's minimum of 10 applies to row denominators too). No level-3 row of 0/4.
  - (h) When R14 or R45(a) blocks the whole study, every row's pool_reason starts with "stratum < 10 patients" and the row's own defect follows after " — " (adds to R45(c)); the order does not affect any result if the study is excluded at extraction (Kobayashi_1990).
  - (i) No whole-cohort count is printed, but the sizes of both groups of a comparison by outcome status are (Lozano_2025: all 467 had a CST; the POD1 cortisol comparison has 466, 148 with SAI and 318 without): the two group sizes are printed, non-overlapping counts, and their sum is the exact denominator of the patients measured (R16(ii)). Use the comparison with the largest total, give the number it misses in notes, and judge pool as usual (Lozano_2025 whole series 148/466, "parent of subsets").
- **R49 Recovery (4_Recovery).**
  - (a) n_ai = the number replaced and followed (under UN, everyone replaced by protocol), whenever the paper links the recovery statistic (mean, median, % recovered, or "all had stopped by a time") to a known number. n_ai is blank only when the number behind the statistic is not stated (R41(c), R10(i): Hirsch_2018; in batch 5 He_2017 and Karsli_2026). This amends R41(g) (a mean over everyone replaced under UN used to leave n_ai blank; He_2012 keeps n_ai blank, because its number was not stated) and R10(iii) (no longer limited to UW). When n_ai is blank, no % recovered stays in the fields (basic rule: % only for the same denominator as n_ai); it goes into notes. Notes say that n_ai is the number replaced and followed, and whether withdrawal was decided by a test (as Wei_2013 and Xu_2015 in batch 4). Batch 5: Shen_2021 36, Yuan_2012a 14, Wang_2007 15; rows that already had % with n_ai blank: Perysinakis_2013 29, Iacobone_2005 50, Zhu_2015a 90/31/59, Xie_2012 59, Inoue_2020 24/11/13.
  - (b) R16(iv) ("100 at that time and later") is used only up to the end of follow-up printed in the paper:
    - with a fixed follow-up, up to that time (Yuan_2012a, and Engin_2026 of batch 2: 6 months → 100 at 3 and 6 months, 12 and 24 months blank);
    - with a range, up to the longest printed follow-up, provided the paper states that every replaced patient had stopped (Zhu_2015a 5–24 months, Xie_2012 6–24 months, Iacobone_2005 13–264 months → 100 at 24 months).

    Huo_NA's 100 at 24 months rests in addition on a minimum follow-up of more than 1 year and an explicit statement of "no long-term replacement".
  - (c) Printed recovery values that contradict each other (DeLaVilleon_2016: the ">24 mo" counts of Table III contradict the SCSA IQR upper bound of 24 and the whole-group median of 24, unless ">24" includes patients who stopped at exactly 24 months):
    - keep the literal values;
    - start notes with the fixed marker "INCONSISTENT COUNT" (right after R41(a)'s "NON-KM MEDIAN" when that is present) and give the other reading (61.5 and 45.8 may be lower bounds only), so that the recovery analysis can leave the row out or use it in a sensitivity analysis;
    - add the question to the author query.

    4_Recovery has no pool field, so the notes marker takes the place of R39(i)'s pool = no.
  - (d) R32(a) also applies to subgroup rows of 4_Recovery: a maximum follow-up printed only for the whole cohort is entered for a subgroup only when the subgroup is ≥ 80 % of the cohort. Otherwise max_followup_months is blank, and notes give the range and the shortest value known for the subgroup (Papierska_2015, recovery subgroup of 3 → blank).
  - (e) Follow-up printed only for the patients actually followed: when ≥ 80 % were followed, enter it as the cohort value, with notes "among the <n> followed" (the number followed in place of <n>, e.g. "among the 191 followed") and the number not followed; when < 80 %, leave it blank and give the range in notes (the 80 % limit of R24(i) and R32(a); Lin_NA 31 (191/236), Fu_2015 10 (19/21)). Ricciato_2014's 30.9 months: the abstract gives it for the whole operated group, and Table 3 prints it for 15 of 16 → keep it, quoting the abstract in notes.
  - (f) Courses of exogenous ACTH (Wu_1992: of 46 patients, 29, 10, 3, 3 and 1 received 1, 2, 3, 4 and 5 courses of 14 days; whether a further course was given depended on the authors' judgement of adrenal recovery): keep a 4_Recovery row without numbers (R10(ii); months and % blank), set dom_duration and dom_size = yes from the cross-tables by disease duration and tumour size, and derive no number from the course counts.
  - (g) A 4_Recovery row is created only when the paper reports a recovery-type result: durations, stop dates, % recovered, persistence counts, symptom resolution (R10(ii)), or course counts set by the authors' judgement of adrenal recovery ((f), Wu_1992). Delete a placeholder row without such a result (all months blank; a table "time" column of unclear definition) and add it back when the authors give durations (Ren_2024 4_Recovery[0]; the author query asks about the time column of Table 1).
- **R50 Predictors (5_Predictors).**
  - (a) Protocol §7.4 pools adjusted and unadjusted estimates separately, so R9(iii) (pool only the final model) applies within each group. A single-variable regression (adjusted = no) is not a step of the adjusted model: the final estimate of each group is pool = yes, and the other steps of the adjusted model are "duplicate or overlapping row" (Kubo_2025: the single-variable rows of Table 2 stay pool = yes).
  - (b) The coding of a binary factor is not stated, and the printed statistics contradict 0/1 coding (β/B differs from the single-variable regression while the continuous factors agree; an SE too small for a whole group difference; JMP's scaled estimate equals B): comparison "unit not reported", pool = no ("unit not reported", R23(b)), and ask the authors; do not double B (Kubo_2025 Tables 3a/3b: sex, lumbar fracture, Cushingoid appearance). Without such evidence, read 0/1 and write "coding assumed from the label" in comparison (Kubo_2025: the single-variable rows of Table 2).
  - (c) In a U or UN cohort, an outcome of replacement duration (never replaced = 0 months; still on replacement = counted to the closing date): pool = yes when the row conditions are met (R38(a); R38(c) concerns only DST category rows whose cases are AI events in U/UN cohorts). The outcome states this mixture. The bias shows in the QUIPS outcome and attrition domains, and a sensitivity analysis can leave out duration outcomes from U/UN cohorts (Kubo_2025).
  - (d) DST category rows whose cut-off was chosen by ROC in the same data (R9(v)) are always pool = no. When the study also has a pre-specified cut-off, build a second set of two-category rows (exact sums, R16); it can be pooled once the policy allows (R38(c)), and the two sets never enter the same model. New pool_reason category "data-driven cut-off", placed first (R45(c)). Lee_2017: 61 nmol/L is the Youden cut-off and 83 the second ROC cut-off → the four rows are pool = no with pool_reason starting "data-driven cut-off"; a new 138 nmol/L set: ≤ 138, 15/81 (0–138, dose_mid 69, reference) and > 138, 18/18 (open, dose_mid 165.6, D14), value_source derived, pool = no for now ("policy UN or U"; author query e-mail 3 unanswered).
  - (e) An effect in a subset of the authors' sensitivity analysis, given only in the text ("data not shown"): no row; put it in the notes of the main row. A subset cohort and rows only when the exposure belongs to the ten domains and the subset n is exact (R16) (D22; pool = no, "subset of parent") (Lee_2017 model VIII, OR 51.96: the subset of 57 does not match the printed accuracy of 83.6 %).
  - (f) dom_surgery_type concerns the extent of unilateral resection (total versus cortical-sparing). A comparison of unilateral surgery (extent not stated) with bilateral function-preserving surgery is not this domain → no, with the comparison in notes (Lozano_2025 parent: yes → no; as R38(h) for CT/MRI laterality).
  - (g) A dexamethasone test read on urinary 17-OHCS (≤ 3 mg/day = suppressed), at two doses: still build the rows under R9(i), with category bounds and dose_mid blank and the reading and doses in comparison/notes, pool = no; when this is the only defect, the category is "definition not met — DST read on urinary 17-OHCS, no serum-cortisol bounds" (Kobayashi_1990, excluded at extraction).
  - (h) One analysis that combines two extracted cohorts (Chacko_2026 Table 2: ACTH and DHEA-S analysed only in MACS + adrenal CS, 127 patients, all eligible): dom_acth and dom_dheas = yes in both cohorts, with notes "one combined analysis (MACS + adrenal CS), count once". Factors analysed only in all 242 patients (52.5 % eligible) stay unclear; multivariable effects of the whole series go into notes only, with no rows (R41(h) extended to 5_Predictors).
- **R51 Strata and eligibility.**
  - (a) A series in which every patient has bilateral lesions, where the paper (or a linked report on the same patients, R18(a)) names (macro)nodular or adrenocortical hyperplasia in more than 20 %: PBMAH/PPNAD count as the ineligible share (R7, D19). Every outcome row is "PBMAH/PPNAD – describe only"; stratum_basis gives the named share and its bounds; a row's own unconditional defect goes first in pool_reason (R45(c)) (Papierska_2015: 3 of 14 named = 21 %, and 11–14 of 14 through Papierska_2014; Papierska_2014: 20/23).
  - (b) A minimum age below 18 years with the number of minors not printed (Xie_2012: 16–72 years, at least 71.2 % adults; Wu_1992: 13–57 years, at least 74.5 %): R18(b)'s distribution-free bound is not extended to age. In a series from an adult department with no "all ages" statement, eligibility_pending = no and the eligible share is treated as ≥ 80 %, with the bound in notes (Xie_2012: crisis 0/59 stays pool = yes).
  - (c) A CS cohort with only the diagnosis label and no clinical description or criteria, which the authors distinguish from SCS: keep CS and write "diagnosis label only" in stratum_basis (the R31(b) marker now applies to every CS cohort accepted this way), so that the sensitivity analysis without label-only cohorts removes it too (Inoue_2020_CS; such cohorts of earlier batches, e.g. Sugiura_2018_CS, are reviewed at data lock).
  - (d) A mixed cohort split by indication (functional status, hormone type), even into UNASSIGNABLE subsets, follows R17(i): in a sheet where the subsets have rows for the same outcome, the parent row is pool = no with "parent of subsets" first, and the subsets are judged on their own row conditions. R45(e) ("subset of parent") is for cohorts split by surgery type (see (g)), not by indication (Walker_2017).
  - (e) A single event whose diagnosis is named in the narrative creates no stratum cohort: when the paper reports outcomes only for its own groups, the event stays at group level and the diagnosis goes into notes (Hong_2014: crisis 1/49 stays in the non-hypercortisolism group, no PA row 1/23; as Zhang_2011).
  - (f) New exclusion ground at extraction (CF, 14 Nov 2026): a treatment trial that enrolled patients selected on established postoperative AI, with unilateral surgery not stated and no poolable row. Flag "EXCLUDE AT EXTRACTION?" (Xu_2016: herbal plus Western medicine versus Western medicine alone in 68 patients with postoperative AI; side, extent and indication of surgery not stated; CT "both adrenals reduced in size"). R1 (no review outcome) does not strictly apply, because adverse effects of replacement (R11(iii)) are harms outcomes; the exclusion rests on the three conditions together: selection on established AI, unilateral surgery not stated, and no poolable row. Extract the rows as usual; once CF confirms the exclusion, the build moves them to the removed-rows sheet.
  - (g) A cohort reported both as a whole and by surgery type, whether it is a single stratum or mixed (UNASSIGNABLE), follows R45(e): the surgery-type subsets start pool_reason with "subset of parent" (R45(c)) and serve only the moderator analysis of surgery type. When the parent row cannot be pooled, a subset row cannot take its place in the main model either, because cortical-sparing subsets selected on tumour features would bias incidence downwards (Balci_2020: LPA 0/15 and LTA 1/25).
  - (h) Every stratum < 10 patients: flag "EXCLUDE AT EXTRACTION?" (R14, R45(a)), as for Inoue_2012, Muth_2011 and Gunlusoy_2004 (Kobayashi_1990, Japanese: 10 cortical lesions, 9 of them adenomas; excluded by CF on 14 Nov 2026).
- **R52 Harms (7_Harms).**
  - (a) A positive count of an undefined "steroid withdrawal syndrome" is symptomatic_AI, with the paper's label quoted in definition; pooling follows the usual row conditions (Shen_2021 2/40: pool = no, "internally inconsistent", because the printed 3.33 % matches neither 2/40 nor 2/36). Batch 4's zero for the same label (Xu_2015) is symptomatic_AI as well; coding positive counts as other would let the label add zeros but never events. The quoted label lets a sensitivity analysis remove these rows. adrenal_crisis stays under R37(iii) only.
  - (b) R40(e)'s marker "clinically suspected, not biochemically confirmed:" applies to every symptomatic-AI event that rests on clinical recognition plus glucocorticoid treatment with no diagnostic cortisol or ACTH test reported, whatever the paper's label (it need not say "suspected"), and to zero rows built on the same case definition. It does not apply to events with a recorded measurement, even one without a cut-off (e.g. Kobayashi_1990's low urinary 17-OHCS and serum cortisol) (Lin_NA: five rows).
  - (c) When one of the listed AI events led to an admission of unreported severity (whether there was hypotension or intravenous glucocorticoid is not reported), or the paper equates the withdrawal syndrome with crisis ("亦或称肾上腺危象", "also called adrenal crisis"): no crisis zero by elimination and no adrenal_crisis row; keep readmission_AI, with notes "crisis neither confirmed nor excluded" (Yuan_2012a).
  - (d) An abstract's "no manifestation of adrenocortical insufficiency occurred after surgery" (术后无肾上腺皮质功能不全现象发生), with no symptoms listed (the results say only "no adrenocortical insufficiency or crisis occurred"), is an undefined AI statement: for AI it gives a 3_Incidence row only (R8(ix)), and no separate symptomatic_AI 0/n row (Xie_2012; its adrenal_crisis 0/59 row stays, R51(b)).
  - (e) A paper that states that all complications were recorded, with no crisis among the complications listed: adrenal_crisis 0/n by elimination, pool judged by the row conditions (R21(iv), R46(f)) (Balci_2020 0/40: the authors recorded all complications, and the only ones listed by group were 3 grade-1 events treated with antipyretics and analgesics).
- **R53 Descriptors and other.**
  - (a) R20(a) total: a denial of partial resection anywhere in the paper (removal of the tumour only, or of fragments), together with the paper's own statement that the gland was removed → total, with both quotes in notes (Papierska_2014: the introduction rejects tumour-only removal for AIMAH; Papierska_2015: the discussion rejects fragment removal when the diameters differ by < 1 cm).
  - (b) R44(g)'s preserved remnant needs the paper's own description of the operation (methods, results, tables) stating partial resection, enucleation or a preserved remnant for ≥ 80 % of the cohort. A passing Discussion sentence on "recovery of the residual adrenal tissue" is not enough → unclear, with a question in the author query. A linked report cannot set the surgery type under R18(a) (Cui_2012: cortical_sparing → unclear).
  - (c) Rows of 9_Author_contact for queries already sent come from the sending log, which the checker cannot check against the paper: the checker gives them status CANNOT with the note "not checkable from the paper", and the arbiter checks recipient, address, date and wording against the sending log (Lee_2017, e-mail 3).
  - (d) When the only follow-up stated is a fixed schedule for every patient (visits at 1 and 5 years), followup_months is the time of the last scheduled visit (R44(h)). When the end of enrolment and the submission date do not allow every patient to have completed it, notes give the number seen at the last visit and the contradiction in dates; no median is derived from flow-chart counts (DeAlcubierre_2026: 60 months; 8 of 13 operated patients had the 5-year visit; enrolment until April 2023, submission September 2025).
  - (e) After an arbiter's verdict, the explanations are updated, and factual slips that the arbiter notes are corrected, even outside the disagreement items (text only; R36(x), "Explanations must match the coding") (Shen_2021_CS: the notes said that the 3 re-operated patients "did not stop replacement", which the paper does not say → "whether they stopped is not stated"; Kubo_2025: "n = 124" rewritten in the notes of the sex row after its n was left blank; one wording in Shen_2021's recovery row).

### Light-pass rule R54 (CF, 14 Nov 2026, 13:56, "第 5 批和轻量第 2 批 - 按建议"; light-pass batch 2, questions Q1–Q2 and sheet I)
- **R54 Crisis labels, Japanese papers and promotion (light-pass batch 2).**
  - (a) A paper's "adrenal crisis" count that its own description of the events contradicts (Qu_2015: 5/124, but Table 2 counts only fever in 3 and gastrointestinal upset in 2, with no hypotension or shock): code the events as the table describes them, outcome other, pool = no ("definition not met — the counted events are fever and gastrointestinal upset"); no adrenal_crisis row. R40(a)'s rule of the paper's label assumes that the description of the events does not contradict the label.
  - (b) Restlessness after the switch to oral prednisone, corrected with intravenous hydrocortisone, without hypotension or shock and not called AI by the paper (Zeng_2008, 2/23): symptomatic_AI under R46(c), pool = yes, with the definition starting "clinically suspected, not biochemically confirmed:" (R52(b)).
  - (c) One count of "crisis or shock" requiring the ICU (Zhong_2018, 4/254) is an upper bound for crisis: keep the paper's label, pool = no, and state in notes that the count is an upper bound for crisis.
  - (d) An undefined "crisis" with no reported diagnosis in a phaeochromocytoma series (Gu_2026 4/60, Wang_NAb 2/223): keep the paper's label (R46(b)) and pool = yes. In the light pass, also flag the row with "CHECK: 7_Harms[<index>] …", so that the human spot check verifies whether hypotension from catecholamine withdrawal can be excluded (R46(a)). If the paper shows hypotension treated with pressors or fluids and no glucocorticoid → other.
  - (e) Japanese papers in the light pass (Shuin_2012, tagged "en" in the list, and Kitahara_1983) are handled as the Russian paper of R46(i): the spot check uses no AI tool; if the reviewers cannot read Japanese, the rows drawn for the check are marked CANNOT with the language (Japanese) in the note and counted separately, not in the light-pass error rate.
  - (f) Promotion (sheet I of light-pass batch 2). The PROMOTE criteria of the light-pass task file stand. Ueland_2025 (level 3, 5/21, plus recovery data) and Sun_NA were promoted to the full workflow; Sun_NA because a rule may give it a poolable row (under R19(a) the 2 AI cases may be the failures of the POD7 test, level 3 2/52; the full workflow decides). Write PROMOTE in such a case too. Do not write PROMOTE when promotion would add no poolable data. These four studies were tagged PROMOTE by their readers and were not promoted:
    - recovery only after operations outside the protocol (Diner_2005);
    - "all off replacement at the survey" with no time point (Imai_2000);
    - only a description of when the tests were done, with no recovery data for individual patients (Kitahara_1983);
    - a conference abstract with a median time to withdrawal but no number of patients treated (Tunali_2026).

### Starting from a light-pass JSON (promoted studies, new in v7)
Some studies of a batch were first read in the light pass and promoted because they have poolable rows or recovery data. Your prompt then names the light-pass JSON (`light01_2026-11-13/prefill/<rayyan_id>.json` or `light02_2026-11-13/prefill/<rayyan_id>.json`). Use it as a draft, not as a source:
- read the paper yourself, from the start, and check every cohort, row, value and quote of the draft against it;
- fill what the light pass left empty: 4_Recovery, 5_Predictors, 6_DTA and 9_Author_contact, with full evidence;
- keep the draft's cohort_ids (R24(iii)); if one is wrong, keep it and say why in issues;
- remove the light-pass tag "PROMOTE: …" from issues. Answer the draft's other issues: drop those that your reading settles, and keep the rest;
- the output is an ordinary full pre-fill JSON, validated with `--task3` (not `--light`).

### Explanations must match the coding (new in v3)
Every text field that explains a coded value must state the coding you finally applied. This covers stratum_basis, policy_description, pool_reason and notes.
- If a rule changes a value you had first coded differently, rewrite the explanation.
- Never leave a sentence that describes the earlier coding, for example "→ CS by the ≥ 80 % rule" for a cohort you then coded UNASSIGNABLE, or "denominator includes the 2 Cushing's disease patients" for a row whose denominator excludes them.
- In batch 1, the human check found three cohorts with such stale sentences, and a reviewer took them for coding errors.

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
- Start these `issues` entries with a fixed prefix, so that the build script can sort them:
  - "EXCLUDE AT EXTRACTION? …"
  - "SUPPLEMENT NEEDED: …"
  - "OVERLAP: …"
  - "AUTHOR REPLY USED: …"
  - "FIGURE ONLY: …" (a number available only in a figure)
  - "REGISTRY ID: …" (author or year differs from the registry)
  - "LANGUAGE: …" (the full text is not in the language given in your prompt; new in v7)
- Before finishing, load the JSON with Python and check that:
  - every key is in the list above;
  - every coded value is allowed;
  - every cohort_id used in outcome rows exists in `cohorts`;
  - events ≤ denominators;
  - TP+FP+FN+TN = n_tested when all four are given;
  - every quote is ≤ 120 characters;
  - every pool_reason starts with one of the categories above.

  Then run the validator named in your prompt and fix every ERROR.
