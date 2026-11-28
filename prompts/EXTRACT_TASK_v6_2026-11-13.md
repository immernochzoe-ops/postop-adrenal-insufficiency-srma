# Data-extraction pre-fill — Postop AI MA (PROSPERO CRD420261500083) — task file v6, 13 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx` (unchanged). This file replaces task file v5 (11 Nov 2026), which no batch used. Batch 3 used v4 (8 Nov 2026).

Tiered extraction applies from batch 2 on (CF, 21 Oct 2026; confirmed 5 Nov 2026):
- This file is for the full workflow v2. It applies to the Includes of feasibility class A and B.
- Class C and D studies get a light pass with their own task file, `EXTRACT_LIGHT_TASK_v1_2026-11-05.md`.
- Class E studies are excluded at extraction once CF has confirmed each of them.

**Changes from v5 (13 Nov 2026):**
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
- **Strata too small [R14].** Every stratum has < 10 patients and there are no stratum-level data. Write "EXCLUDE AT EXTRACTION? every stratum < 10 patients (protocol §3.2; R14)". Do not split a whole-series zero-event statement into stratum rows.
- **Outside the review.** The operation is not an adrenalectomy for an adrenal indication: write "EXCLUDE AT EXTRACTION? <reason>" and extract 1_Study and 2_Cohort only. Examples:
  - a normal adrenal removed en bloc with a nephrectomy or with a retroperitoneal sarcoma (R7(iv));
  - a lesion excised without removing adrenal tissue (e.g. cyst excision only), when the paper says so.
- **Not outside the review (correction of 5 Nov 2026, 14:40).** Myelolipoma, adrenal cyst, ganglioneuroma and other benign lesions with a normal hormonal work-up belong to the "non-functioning / other benign" stratum, coded NFA (protocol §3.1). They are NOT a reason to exclude a study or to remove patients from a denominator. An earlier version of this file listed cysts and ganglioneuromas as outside the review; that was wrong.

## Coding rules (form README v1.1 + v1.2, D1–D24, and batch rules R1–R14, R15–R25 and R26–R37)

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
- Before finishing, load the JSON with Python and check that:
  - every key is in the list above;
  - every coded value is allowed;
  - every cohort_id used in outcome rows exists in `cohorts`;
  - events ≤ denominators;
  - TP+FP+FN+TN = n_tested when all four are given;
  - every quote is ≤ 120 characters;
  - every pool_reason starts with one of the categories above.

  Then run the validator named in your prompt and fix every ERROR.
