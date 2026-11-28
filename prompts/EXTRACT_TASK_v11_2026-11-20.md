# Data-extraction pre-fill — Postop AI MA (PROSPERO CRD420261500083) — task file v11, 20 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx` (unchanged). This file replaces task file v10 (18 Nov 2026). Every Include has been extracted or excluded (19 Nov 2026), and the data lock was made on 20 Nov 2026; v11 adds the data-lock rule R69, which decided the overlaps and applies to studies that the search update adds. (v10 replaced v9 of 17 Nov 2026, which batch 7 used.)

Tiered extraction applies from batch 2 on (CF, 21 Oct 2026; confirmed 5 Nov 2026):
- This file is for the full workflow v2. It applies to the Includes of feasibility class A and B.
- Class C and D studies get a light pass with their own task file, `EXTRACT_LIGHT_TASK_v6_2026-11-18.md`.
- Class E studies are excluded at extraction once CF has confirmed each of them.

**Changes from v10 (20 Nov 2026, after CF's decision of 11:21, "按建议", on the data-lock overlap workbook):**
1. **Data-lock rule R69** (overlap decisions at data lock; sensitivity analyses S-OV1 and S-OV2; data-integrity exclusions) in the new section "Data-lock rule R69", after R68. The decision workbook is `datalock_2026-11-20/Datalock_overlap_decisions_for_CF_2026-11-20.xlsx`; the overlap sets, groups and row roles are in the data-lock workbook (`datalock_2026-11-20/Extraction_datalock_2026-11-20.xlsx`, sheet Overlap_sets, column lock_overlap) and the pair codes in `Cohort_overlap_matrix_2026-10-21.xlsx`.
2. Pointers to R69 were added to R13 and R25.
3. Song_2015 and Chu_2018 were excluded for a data-integrity concern (R69(h)), as Zhao_2014 and Zhao_2015a; a paper whose results nearly duplicate another paper's from a different hospital or period is flagged with "OVERLAP:" in issues, naming the other paper, and decided by CF.

**Changes from v9 (18 Nov 2026, after CF's decisions of 09:11 and 21:11):**
1. **Batch-7 rules.** The 6 batch rules R62–R67 that CF accepted for batch 7 (18 Nov 2026, 21:11, "按建议"; `batch07_2026-11-18/build/rules_batch07.json`) are in the new section "Batch-7 rules R62–R67". Where one of them refines an earlier rule, it takes precedence. Three sub-points change earlier rules: R62(a) narrows R55(a) (a test-defined whole-series count is U, not S, when the paper describes no perioperative glucocorticoid practice for the group and says neither whether the patients with AI were treated nor whether the test result decided replacement); R62(b) overrides R61(c) (a positive status count after POD7 is pooled only when the paper rules out stops between POD8 and the count); R64(b) narrows R41(g) (when a duration phrase can serve as the statement that all stopped). Short pointers to them were added to R39(d), R41(g), R55(a) and R61(c) (Thompson_2021), and to the passages that R63(a), R63(b), R64 and R66(a) also change or qualify: R38(a) with the batch-4 marker list, R41(g) (R64(a)), R46(f), R46(h) and R61(c) (Tang_2018, ScottHWJr_1985, Huang_2016).
2. **Light-pass rule R68** (the same series reported twice, papers in Polish, Dutch and Japanese, promotion and exclusion; light-pass batch 4, CF 18 Nov 2026, 09:11).
3. **R39(d)** now has the parenthesis of its approved Chinese original, which the English had left out: "队列的 definition_level 仍为 3（有事件的状态计数就是第 3 级），notes 相应改写" ("The cohort's definition_level stays 3 (a status count with events is level 3), and notes are rewritten accordingly").
4. **New fixed marker words** for sensitivity analyses: see the start of the batch-7 section.
5. **Promoted studies** may now also come from light-pass batch 4 (`light04_2026-11-17/prefill/`).
6. No new variable, coded value or pool_reason category.

**Earlier changes (v9, from v8, 17 Nov 2026, after CF's decision of 10:05):**
1. **Batch-6 rules.** The 6 batch rules R55–R60 that CF accepted for batch 6 (17 Nov 2026, 10:05, "其他所有您的query都「按建议」"; `batch06_2026-11-14/rules_batch06.json`) are in the new section "Batch-6 rules R55–R60". Where one of them refines an earlier rule, it takes precedence.
2. **R38(g) reworded** (R59(a)): a hazard ratio for time to recovery is entered as printed and inverted at analysis, not at extraction, and comparison ends with the fixed wording "RECOVERY HR: > 1 = faster recovery (invert at analysis)". The approved Chinese reads: "恢复时间的 HR 也照原文录入（字段保留印出值），comparison 以固定词写明方向；分析时取倒数、CI 互换". The earlier wording ("the printed value kept in notes (as D13 for SEX)") could be read as inversion at extraction.
3. **Light-pass rule R61** (policy when glucocorticoids are never mentioned, a Basque paper, promotion and exclusion; light-pass batch 3, same reply).
4. **No author queries** (CF, 17 Nov 2026: "鉴于之前发给作者邮件的回馈情况，我不打算再去发邮件征询paper中的细节了"). Do not draft queries; `contact` stays an empty list. Where a rule mentions asking the authors, write the open question in notes as a sentence beginning "open question (authors not asked):" (after any fixed marker that must open the notes), and code as the rule says for no reply (see 9_Author_contact). The 11 queries sent on 5 Nov 2026 are handled as described there; replies that arrive before data lock are still used.
5. **New fixed marker words** for sensitivity analyses: see the start of the batch-6 section.
6. **Promoted studies** may now also come from light-pass batch 3 (`light03_2026-11-14/prefill/`).
7. No new variable, coded value or pool_reason category.

**Earlier changes (v8, from v7, 14 Nov 2026, after CF's decisions of 13:56):**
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

## Coding rules (form README v1.1 + v1.2, D1–D24, and batch rules R1–R14, R15–R25, R26–R37, R38–R46, R47–R54, R55–R61 and R62–R68, and the data-lock rule R69)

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
  - yes when unilateral surgery (or another inclusion criterion) is not stated. Extract anyway, and write the open question in notes (no author queries; see 9_Author_contact).
  - (i) "Unilateral" not stated, but each patient had one tumour, bilateral disease was excluded, or PA was lateralised → no; give the basis in notes.
  - (ii) "Adult" not stated:
    - adult department and no patient < 18 recorded → no;
    - some patients < 18 but ≥ 80 % adults and not separable → no, with a note;
    - the proportion of children is unknown and possibly large (e.g. "all ages") → yes.
- **Overlapping cohorts (D22).** A subset of another extracted cohort (surgery-type group, indication subgroup, selected subgroup) gets `parent_cohort_id` and a `subgroup` description. Never let a reader add parent and subsets together.
- **Overlap between reports [R13].** If the paper says its patients were reported elsewhere, or that it includes another report's patients, write "OVERLAP: …" in `issues` and name the other report (its registry ID when your prompt gives it). Do not decide which report is primary; the overlap matrix and CF do that (at data lock: R69).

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
  - (v) Impossible printed counts (events > denominator) → events blank, printed numbers in notes, pool = no ("impossible count"), and the open question in notes.
  - (vi) Taper milestones under universal replacement are not AI → no row; mention them in notes.
  - (vii) AI counts that appear only in the preoperative work-up, with no postoperative time → no row; notes.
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
  - (vi) An effect whose P value contradicts its CI → pool = no ("internally inconsistent"), and the open question in notes.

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
- **No author queries (CF, 17 Nov 2026).** CF decided to send no further queries to authors. Do not draft any: `contact` stays an empty list.
- **Open questions.** Where a rule says that the authors are asked, or mentions an author query, write the question in the notes of the row concerned as a sentence beginning "open question (authors not asked):". A fixed marker that a rule puts at the start of the notes (e.g. "timing not reported", "NON-KM MEDIAN", "INCONSISTENT COUNT", "SUBSET COMPOSITION UNKNOWN", "STATUS COUNT", "parent of subsets") stays first. Code as the rule says for the case without a reply (for example eligibility pending, pool = no).
- **Queries already sent.** The 11 queries sent on 5 Nov 2026 stay in the sending log; do not copy them into `contact`. If your prompt says that the study was queried then and the query has not been answered: code what the paper itself allows; where a row depends on the query, keep it with pool = no and the category the query concerns; name the query in the row's notes ("author query of 5 Nov 2026, e-mail N, no reply"), not as an open question; and write "AUTHOR QUERY PENDING: e-mail N — <what is missing>" in `issues`. If your prompt quotes a reply that arrived before data lock, use it as a source ("AUTHOR REPLY USED: …"; location "author reply (e-mail N, date)").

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
  - (a) Read R9(vi) numerically: treat printed values as rounded. If no combination of rounding reproduces the printed P (beyond approximation error), pool = no ("internally inconsistent") and write the point in notes as an open question.
  - (b) An effect whose unit is not reported: keep the row (D11), write "unit not reported" in comparison and set pool = no with the category "unit not reported"; the open question goes into notes.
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
  - Every other pairing with a study not yet extracted is UNK in the overlap table until both are extracted (R13(ii)); flag it with "OVERLAP:" in issues. All of them were decided at data lock by R69 (20 Nov 2026).

### Batch-3 rules R26–R37 (CF, 11 Nov 2026, "按建议")
Where one of these rules refines a rule above, it takes precedence. The examples are batch-3 studies.

- **R26 Policy when the paper does not describe its perioperative practice.**
  - (a) Glucocorticoids are mentioned only as treatment for patients with clinical AI (e.g. a short course of prednisone), and routine cover is not mentioned → N (R19(d)), not U. Say in policy_description that the code is inferred, and set rev_policy_stated = no (Zhang_2010, Kong_2001, Yang_2026; for Yang the alternative reading S would also be poolable). An author's advice in the Discussion to give glucocorticoids after surgery is not the practice reported (Kong_2001).
  - (b) The paper states that no patient received glucocorticoids after surgery → N; its level-3 zero-event row is poolable without waiting for an author reply (Asari_2006: "After surgery, all patients had sufficient adrenal function without hormone therapy" → PHEO 0/12).
  - (c) The paper says only that no patient "needed" replacement, and routine perioperative cover cannot be excluded → U, pool = no, with the open question in notes (Suurd_2025: Table IV counts only the patients who needed replacement).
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
Where one of these rules refines a rule above, it takes precedence. The examples are batch-4 studies. Several rules introduce fixed marker words; write them exactly as given, because sensitivity analyses search for them: "composite:" (start of a predictor outcome with a D4 composite definition; R66(a)), "cut-off not reported", "mixed timing", "severity-restricted", "clinically suspected, not biochemically confirmed:" (start of a harms definition), "survey-elicited symptoms", "NON-KM MEDIAN" (start of recovery notes), "DST cut-off not stated" (stratum_basis).

- **R38 Predictors (5_Predictors).**
  - (a) The outcome definition alone does not decide whether a predictor row is pooled: D11, R9 and R23 have no outcome condition, and the protocol's limit on composite definitions (§3.3, D4) concerns incidence rows. A row that meets the row conditions is pool = yes; the outcome starts with "composite:" and states the definition (only for the composite definitions of D4; an outcome defined only by symptoms starts with "clinically suspected, not biochemically confirmed:" instead, R66(a), new in v10), and a sensitivity analysis keeps only predictors of level-defined outcomes (as Tian_2024a, Hamidi_2026). Aggarwal_2026: Table III age, sex and DST ORs and both DST category rows pool = yes; its Table III ACTH OR stays pool = no as "internally inconsistent" (CI 0.09–6.8 per 1 pg/mL beside 0.95 (0.83–1.04) for the same covariate in Table IV; open question in notes).
  - (b) "Glucocorticoids still taken 1 year after surgery", modelled in all operated patients (Aggarwal Table IV: 76 of 160 without AI), is an unconditional fixed-time outcome, not delayed recovery among patients with AI: outcome "persistent AI — glucocorticoids beyond 1 year, all operated patients", pool = yes, pooled only with other unconditional fixed-time outcomes.
  - (c) DST category rows (R9(i)) whose cases are the AI events of a cohort with policy U or UN are pool = no ("policy UN or U"), like its incidence rows. R9(v) (a cut-off chosen by ROC in the same data) also applies to such rows (Chulkov_2025).
  - (d) dose_mid: when the paper prints a group's mean or median, use it for closed and open groups alike (one convention per study, as R9(ii)); otherwise the midpoint of a closed group, and R9(ii)/D14 for an open group. The other value goes into notes (Foster_2021: 83.87 nmol/L, midpoint 93.81 in notes).
  - (e) Analysis n (D12): fill it when it is stated or follows from explicit statements (whole cohort analysed, missing values excluded beforehand, no missing data); leave it blank when it would be a guess or values may be missing (Sugiura_2018: n = 64; the complete-case models of Kim_2016 and Aggarwal: blank).
  - (f) R9(i) (category count rows) is for the DST only; similar groupings of other variables, such as tumour size, get no row (Chulkov: CT size > 39 mm).
  - (g) Hazard ratios for the duration of replacement or the time to recovery are entered as printed: the fields keep the printed values (the one exception is D13: SEX rows are still inverted to male versus female, with the printed value in notes), and comparison states the direction (reworded 17 Nov 2026, R59(a)):
    - an HR whose event is prolonged replacement (Sugiura Table 2: HR > 1 = longer replacement): as printed, with the direction in comparison; no fixed wording;
    - an HR for time to recovery (the event is recovery or stopping replacement, so HR > 1 = faster recovery): as printed, and comparison ends with the fixed wording "RECOVERY HR: > 1 = faster recovery (invert at analysis)". This includes the SEX row of such a model: after the D13 inversion its direction is still > 1 = faster recovery, and it ends with the same wording.

    Before "delayed recovery" effects are pooled, the analysis sets > 1 = delayed recovery: it inverts the recovery HRs and swaps their CIs. Recovery HRs are not inverted at extraction, and their printed values are not repeated in notes.
  - (h) dom_*: yes = the paper prints a result for the factor and AI or recovery (estimate, P value or "no association"); unclear = the paper says the factor was measured and compared but prints no result (Prete_2017 dom_acth); no = not measured, or clearly not analysed against AI or recovery. dom_imaging = yes only for imaging volumetry (volume or width of the contralateral or remnant gland; form and protocol §3.3). A CT/MRI laterality classification is not one of the ten domains → no, with the comparison in notes (Aggarwal).
- **R39 Incidence (3_Incidence).**
  - (a) Morning sampling is stated but no cut-off, unit or assay: level 2 by analogy with R21(i), test basal_morning_cortisol, threshold blank, pool = yes; notes say "cut-off not reported", so that threshold-band models leave the row out; the open question goes into notes (Billmann_2021: 53/234).
  - (b) One event count that combines planned tests of different timing groups and is not split by test: timing_group and timing_days of the first planned test (Billmann: E, day 2); notes say "mixed timing" and list the later tests. R8(xi)'s "last day" stays for zero-event windows.
  - (c) Under universal cover (UW/UN) the number still on replacement at a fixed time (not a withdrawal test done in every patient) is persistence, i.e. recovery data: no incidence row (R21(iii), extended from "last follow-up" to any fixed time). The count goes to 4_Recovery (pct_recovered at that time, or notes). Create a test row only when the paper says every patient had a withdrawal test by that time (basal or stimulation, either → composite, D4; e.g. Eller-Vainicher_2010, Morelli_2018) (Prete_2017: the two 2-month rows deleted).
  - (d) Under a non-universal policy, a zero status count at a fixed time after POD7 ("no patient needed replacement at 1 month") is a level-3 zero only if the paper excludes replacement between POD8 and that time. If an earlier count still had patients on replacement (e.g. at 1 week), definition_level is blank and pool_reason starts "definition not met" (Li_2010a: six 1-month zero rows — the parent, both surgery-type subgroups, CS, CS total resection and PHEO; 4/41 were still on replacement at 1 week; the CS partial-resection row 0/6 stays level 3 because its 1-week count was already 0). The cohort's definition_level stays 3 (a status count with events is level 3), and notes are rewritten accordingly. Positive status counts: R62(b) (new in v10).
  - (e) A level-3 count that is only a minimum (some treated patients stopped in hospital, stop dates not reported): keep level 3 and the documented count, give the range in notes, pool = no ("definition not met — replacement beyond POD7 not recorded for k of n treated patients (true count k–n)"; another main category, if any, first) (Huo_NA: 8/39, true count 8–12).
  - (f) A parent incidence row that includes events of a subgroup under protocol universal replacement (UN): definition_level blank; the level-3 count is the subgroup row with policy N or S (Lowery_2017: parent 6/16 blank, sCS 2/11 level 3). 2_Cohort.definition_level may stay 3 (R8(ii)).
  - (g) 2_Cohort.definition_level: fill the level of any protocol-meeting criterion that the paper states for the cohort, even when the authors' main definition is composite (R8(ii)); leave it blank only when the only stated definition is composite or the criterion is invalid in that cohort (e.g. dexamethasone, R37(i)) (Aggarwal: 2).
  - (h) R33 also applies to the zero-event rows of 3_Incidence: timing_days = the longest individual window among the patients in the denominator after R22 (months × 30.44; exact table values when printed); a level-3 row keeps timing_group I (D3) (Takayasu_1979: PA 4810, PHEO 4414 days).
  - (i) Printed counts that contradict each other, with no table to decide (Inoue_2012: abstract "5 of 6", results "all CS patients"): enter one count, the other reading in notes, pool = no ("internally inconsistent"), until a table or an author reply decides.
- **R40 Harms (7_Harms).**
  - (a) The same events are entered once, under the paper's label (R37(iii)). A separate symptomatic_AI row is created only when the paper itself reports symptomatic AI (its own words or count, as Shen_2006) or lists every AI event (R21(iv)); otherwise the notes of the crisis row say that the crisis patients had symptoms. A zero statement that names two outcomes still gives two rows (R36(vii)) (Huo_NA: symptomatic_AI 12/39 deleted).
  - (b) Rows with outcome "other" are never pooled. A death row that repeats events already in a symptomatic_AI or readmission_AI row is pool = no ("duplicate or overlapping row"). adrenal_crisis only under R37(iii) (He_2012: no crisis row).
  - (c) A count that comes from a single narrated case can be pooled only for severe, hospital-level outcomes (readmission, crisis) and only when the paper reports the complications of the whole cohort (R37(iii), Johnson_2024). Symptomatic AI needs a count or a completeness statement (R8(x), R21(iv)), because milder episodes go unrecorded (He_2012: symptomatic_AI pool = no, pool_reason "definition not met — single narrated fatal case"; readmission_AI pool = yes; the death row, outcome other, pool = no).
  - (d) A severity-restricted crisis zero (Billmann: "Addison crisis requiring ICU admission" 0/234, Clavien-Dindo grade 4): keep adrenal_crisis 0/n, pool = yes, quote the restriction in definition, and write "severity-restricted" in notes; whether crises were treated outside the ICU goes into notes as an open question.
  - (e) Empirically treated "suspected AI" (glucocorticoids for symptoms suggesting AI, not confirmed biochemically) counted as symptomatic AI: pool = yes; the definition starts "clinically suspected, not biochemically confirmed:" (Aggarwal).
  - (f) A statement covering all patients that excludes all withdrawal symptoms "even adrenal failure" also excludes crisis: two zero rows (symptomatic_AI and adrenal_crisis, pool = yes, never added) (Xu_2015).
  - (g) Persistent hypotension after phaeochromocytoma removal treated with glucocorticoids, which the paper does not link to AI: no 7_Harms row (R35). R37(iii)'s "intravenous glucocorticoids for hypotension or shock" applies only when the paper links the event to AI (Kutovyi_2021).
  - (h) Symptoms elicited by a questionnaire of non-specific complaints (Chulkov: questionnaire at 2 months plus 08:00 cortisol < 295 nmol/L, 19/45): symptomatic_AI pool = yes, notes "survey-elicited symptoms, point prevalence at 2 months".
  - (i) "No AI requiring hospital or emergency care": one readmission_AI 0/n row whose notes say that it also covers crises; no adrenal_crisis row (Kozen_2025).
- **R41 Recovery (4_Recovery).**
  - (a) A median that counts, for patients still on replacement at the closing date, the time to that date as their duration is neither a Kaplan–Meier median nor a median among the recovered: keep it in median_months; notes start "NON-KM MEDIAN" and give the number censored (Prete_2017: CS 18.5 and parent 9 marked, individual durations not printed; the SH-PACS median of 6 is not marked, because it has no censoring if the paper's list of patients still on hydrocortisone is complete).
  - (b) Mean replacement time among those who stopped: n_ai = patients replaced and followed; the mean goes into mean_months (R10(i); not used in median/KM pooling) and notes say that it covers only those who stopped and so underestimates the replacement time of the whole cohort; a median among the recovered goes into notes (D23) (Wei_2013, Xu_2015).
  - (c) Mean ± SD and median both printed, with censoring and numbers unclear (Hirsch_2018: 26.3 ± 34.7, median 12; 16 of 45 still on treatment): mean and SD in the fields, the median in notes, n_ai blank (UN, R10(i)).
  - (d) % recovered is entered when it follows from complete individual durations (a printed duration of T months counts as stopped at T, as R16(iv)) or from exact printed ranges; the derivation goes into notes (Lowery sCS; Xu: 0 at 3 months, arm B also 0 at 6 months). R16(iv) remains the rule for 100 % when all stopped.
  - (e) The last withdrawal is counted from discharge and the discharge day is not reported: use R16(iv) only at times for which it holds for any stay ≤ 2 months, give the bound in notes and leave earlier times blank (Huo_NA).
  - (f) No recovery row from a single narrated case (R8(x), R36(i)); the narrative stays in the cohort notes (Zhang_2011).
  - (g) Under UN, a mean replacement time of all patients replaced by protocol: n_ai blank (R10(i); R10(iii) only for test-guided UW), notes "all n replaced". R16(iv) needs a statement that every treated patient stopped; it cannot come from the upper end of a duration range (He_2012: one patient died on day 50 while on replacement). R64(b) (new in v10) sets out when a duration phrase can serve as that statement. R64(a) (new in v10): a death within the stated period blocks 100 % only when the patient is stated to have been on replacement at death.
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
  - (e) R36(v) applies only when the outcome can move patients into or out of the group's denominator (Kong_2001: postoperative AI can establish the diagnosis; "those not given steroids"; "those not needing replacement"). A subgroup whose membership is fixed before the outcome (period, DST, preoperative category, intraoperative decision on cover) is judged by the usual row conditions: the stated handling is its policy, and selection bias goes into hoy_2 and a sensitivity analysis (Foster_2021: no-glucocorticoid group 0/14 → pool = yes; open questions in notes: whether these 14 were all operated in 1996–2008 with a DST read as normal, and whether any was later tested or treated for AI). When a necessary criterion separates the group and an optional criterion includes postoperative AI, name this in stratum_basis only (Inoue_2012).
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
  - (f) Crisis zeros by elimination from a complete list of complications are kept (R21(iv); Jiao_2010 0/16, Toniato_2009 0/23). R63(a) (new in v10): the paper must state that the list is complete ("included" or "such as" does not), and these two rows are re-checked at data lock.
  - (g) A Russian "acute adrenal insufficiency" with no description of symptoms or treatment → incidence row only; "acute" alone does not make it a crisis, so no crisis row (Sadriev_2015).
  - (h) Policy and promotion boundaries:
    - a steroid statement about a few patients (Goto_2020: perioperative cover for the 2 patients without a contralateral adrenal) does not show, under R21(vi), that the others received none: no level-3 zero row (no 0/65), not promoted; the harms zeros stay and are spot-checked;
    - after universal cover, a planned test whose "no AI" is inferred from group means is not an event count, so there is no poolable row even under UW (Chu_2018 0/70, Hao_2017 0/67, not promoted). The two papers have nearly identical methods and tables from different hospitals, possibly a duplicate publication: OVERLAP flagged, to be settled before data lock;
    - "A replacement dose of hydrocortisone was given to all patients", placed right after the sentence on cortisol-secreting tumours, may refer only to those patients: keep the literal UN, give the S reading in policy_description; the cohort contributes its policy only (Bansal_2025). R63(b) (new in v10): such a literal reading codes the policy; it does not build poolable zero rows;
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
  - (a) A level-2 row without the postoperative day of the test (nor whether glucocorticoids were given before the test): keep level 2 and pool = yes, leave timing_group and timing_days blank, and start notes with the fixed marker "timing not reported", so that models by timing group leave the row out; the open question goes into notes (by analogy with R39(a); Ricciato_2014 14/16).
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
    - write the question in notes as an open question (after the marker).

    4_Recovery has no pool field, so the notes marker takes the place of R39(i)'s pool = no.
  - (d) R32(a) also applies to subgroup rows of 4_Recovery: a maximum follow-up printed only for the whole cohort is entered for a subgroup only when the subgroup is ≥ 80 % of the cohort. Otherwise max_followup_months is blank, and notes give the range and the shortest value known for the subgroup (Papierska_2015, recovery subgroup of 3 → blank).
  - (e) Follow-up printed only for the patients actually followed: when ≥ 80 % were followed, enter it as the cohort value, with notes "among the <n> followed" (the number followed in place of <n>, e.g. "among the 191 followed") and the number not followed; when < 80 %, leave it blank and give the range in notes (the 80 % limit of R24(i) and R32(a); Lin_NA 31 (191/236), Fu_2015 10 (19/21)). Ricciato_2014's 30.9 months: the abstract gives it for the whole operated group, and Table 3 prints it for 15 of 16 → keep it, quoting the abstract in notes.
  - (f) Courses of exogenous ACTH (Wu_1992: of 46 patients, 29, 10, 3, 3 and 1 received 1, 2, 3, 4 and 5 courses of 14 days; whether a further course was given depended on the authors' judgement of adrenal recovery): keep a 4_Recovery row without numbers (R10(ii); months and % blank), set dom_duration and dom_size = yes from the cross-tables by disease duration and tumour size, and derive no number from the course counts.
  - (g) A 4_Recovery row is created only when the paper reports a recovery-type result: durations, stop dates, % recovered, persistence counts, symptom resolution (R10(ii)), or course counts set by the authors' judgement of adrenal recovery ((f), Wu_1992). Delete a placeholder row without such a result (all months blank; a table "time" column of unclear definition) and add it back only if a supplement or a reply to a query already sent gives durations (Ren_2024 4_Recovery[0]; open question in notes on the time column of Table 1).
- **R50 Predictors (5_Predictors).**
  - (a) Protocol §7.4 pools adjusted and unadjusted estimates separately, so R9(iii) (pool only the final model) applies within each group. A single-variable regression (adjusted = no) is not a step of the adjusted model: the final estimate of each group is pool = yes, and the other steps of the adjusted model are "duplicate or overlapping row" (Kubo_2025: the single-variable rows of Table 2 stay pool = yes).
  - (b) The coding of a binary factor is not stated, and the printed statistics contradict 0/1 coding (β/B differs from the single-variable regression while the continuous factors agree; an SE too small for a whole group difference; JMP's scaled estimate equals B): comparison "unit not reported", pool = no ("unit not reported", R23(b)), with the open question in notes; do not double B (Kubo_2025 Tables 3a/3b: sex, lumbar fracture, Cushingoid appearance). Without such evidence, read 0/1 and write "coding assumed from the label" in comparison (Kubo_2025: the single-variable rows of Table 2).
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
  - (b) R44(g)'s preserved remnant needs the paper's own description of the operation (methods, results, tables) stating partial resection, enucleation or a preserved remnant for ≥ 80 % of the cohort. A passing Discussion sentence on "recovery of the residual adrenal tissue" is not enough → unclear, with the open question in notes. A linked report cannot set the surgery type under R18(a) (Cui_2012: cortical_sparing → unclear).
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

### Batch-6 rules R55–R60 (CF, 17 Nov 2026, 10:05, "其他所有您的query都「按建议」")
Where one of these rules refines a rule above, it takes precedence. R59(a) rewords R38(g); the new wording is in R38(g) itself. The examples are batch-6 studies. New fixed wordings, to be written exactly as given, because sensitivity analyses and checkers search for them:
- "SUBSET COMPOSITION UNKNOWN" (start of 4_Recovery notes, R58(j));
- "RECOVERY HR: > 1 = faster recovery (invert at analysis)" (end of comparison, R38(g), R59(a));
- "distribution-free bound from printed mean ± SD", together with "value derived" (4_Recovery notes, R58(e));
- "N (R19(d)), stated for this subgroup" (policy_description, R55(g));
- "published discussion" (location of evidence, R56(d));
- "treated as an adult department under R51(b)" (notes, R56(g));
- "no overlap expected (disjoint periods: …)" (after "OVERLAP:" in issues, R60(d));
- "open question (authors not asked):" (begins a sentence in notes, after any marker that must open the notes; see 9_Author_contact).

Four earlier wordings now apply more widely: "data-driven cut-off" (R50(d)) also as a marker in the notes of 6_DTA rows (R59(c)); "severity-restricted" (R40(d)) also for replacement-harm zeros (R60(c)); "parent of subsets" (R17(i)) also at the start of 4_Recovery notes (R56(b)); "diagnosis label only" (R31(b), R51(c)) also for CS cohorts whose statement of Cushing features cannot be confirmed for ≥ 80 % (R56(c)).

Quotations below from papers not in English are translations; evidence quotes stay in the paper's own language.

- **R55 Policy.**
  - (a) The third case of R47(g) (a systematic postoperative test in every patient is stated and its result decides replacement → S, inferred) also covers a paper that defines AI by a timed postoperative test (or by a composite of such a test and a clinical criterion) and reports the whole-series count under that definition, even without the words "every patient was tested": the whole-series count shows that the test was applied to all patients (except those already given glucocorticoids for clinical reasons). Zhang_2023: AI = (i) POD1 08:00 cortisol < 10 µg/dL, or (ii) perioperative haemodynamic instability needing empirical intravenous glucocorticoids; "112 patients developed AI". The patients counted under (ii) may not have been tested, but replacement was still selective (by the test or by clinical need), not universal cover → S (inferred, R19(d)). R62(a) (new in v10) narrows this case: when the paper says nothing about perioperative glucocorticoids for the group, about treatment of the patients with AI, or about the test result deciding replacement, the count is U.
  - (b) Universal replacement whose withdrawal is decided by a named test with a stated criterion, where the test was done in most but not all patients (UW needs ≥ 80 % tested; see below) (Berr_2015: cosyntropin test in 76 of the whole series of 89 = 85.4 %; end point "adequate response to stimulation or physician's recommendation"): UW (R47(c), R42(b)), with UN as a sensitivity reading in policy_description. When < 80 % of the patients had the test → UN. An alternative end point "or physician's recommendation" next to the test does not change UW.
  - (c) A named test planned in every patient, with each tapering step decided by its result, is a withdrawal test with a stated criterion under R47(c)/R42(b) even when the criterion is qualitative → UW. Zhu_2020: 08:00 cortisol and ACTH every week, the dose "reduced appropriately according to the results", the previous dose resumed when cortisol "fell markedly"; tested while on prednisone → hoy_7_instrument = high (R19(b)); UN (R4(ii)) as a sensitivity reading in policy_description.
  - (d) A clinician-chosen share of empirical cover that is known only among the patients selected for postoperative AI (Hurtado_2018: 48 of 81 AI patients = 59.3 %; the number of operated patients not reported): selection on AI inflates this share (empirical cover is itself one of the AI entry criteria), so the share can be fixed neither below 20 % nor at ≥ 80 %, and R4(v) cannot decide either → U, as R42(d); the S and UW readings go into policy_description. R47(a) is not needed.
  - (e) Read R26(a) and R47(g) at paper level. When the paper describes no perioperative practice and mentions glucocorticoids only as treatment of postoperative AI, every cohort of the series is N (inferred, rev_policy_stated = no), with U as the other reading in policy_description. Among papers that mention glucocorticoids, U applies only when the paper's sole glucocorticoid information is a count of patients "needing replacement" (R26(c)); cohorts are coded differently only when the paper states different practices for them (R47(e)). For a group with only zero counts, the definition_level of its 0/n incidence row stays blank unless the paper states that nobody received glucocorticoids (R26(b), R21(vi)). Reincke_1992 NFA: N (inferred), not U (the study was then excluded at extraction, R56(f)).
  - (f) R47(f) codes advice given in the Discussion literally only when the advice is followed directly by the group's own result under that protocol. When the advice is followed by cases of the group that were not managed that way and were treated only after symptoms, it is a lesson, not the group's practice. Liu_2008 ("in suspected subclinical cortisolism, attention should be paid to glucocorticoid supplementation during and after surgery", followed by 3 patients with postoperative hypofunction given oral dexamethasone, tapered until 1 year after surgery) → N (inferred, R26(a), R47(g)), rev_policy_stated = no, S in policy_description; its level-3 row 3/126 stays pool = yes.
  - (g) A group outside a by-diagnosis rule whose management the paper states explicitly (Alesina_2024_MACS: subclinical patients "observed first, not replaced", oral glucocorticoids started only on signs of hypocortisolism): policy_description says "N (R19(d)), stated for this subgroup". R47(e)'s fixed wording "N, implied by the stated by-diagnosis rule (R19(d))" is only for groups whose management is not stated but follows from the rule.
  - (h) A paper that states cover for one diagnostic group only (Maehana_2012: "routine postoperative cortisol supplementation" in the SCS patients), while its other groups (21 operated NFA) have neither outcome data nor any glucocorticoid description: keep R12(iii) and build cohorts only for the groups with outcomes. R47(e) decides how a cohort that is built is coded; it does not require a policy-only cohort for a group without outcomes.
- **R56 Strata and eligibility.**
  - (a) A cohort with cortisol excess (CS or MACS) in which PBMAH/PPNAD and unilateral lesions are mixed:
    - patients with named PBMAH/PPNAD (the paper names macronodular or pigmented micronodular hyperplasia, R43(d)) count in the ineligible share even after unilateral surgery, as under R51(a) (their unilateral operations are "describe only", not pooled);
    - like ACC under R7(i), they stay in the denominator of pct_stratum and out of the CS or MACS numerator, because they are not the target population of unilateral lesions;
    - pct_stratum is the confirmed minimum (R18(b)); when the side of surgery or the distribution of diagnoses is unknown, use the distribution-free bound and give both readings in notes.

    Cohorts made up entirely of PBMAH/PPNAD are unchanged: CS or MACS by hormonal phenotype, every row "PBMAH/PPNAD – describe only" (R43(d), R51(a); Lowery_2017_CS, Chevais_2023_CS, Osswald_2019_CS_PBMAH). "Nodular hyperplasia" in the pathology of a PA series is not PBMAH/PPNAD (Sun_NA). Batch 6:
    - VandeVen_2025_CS: CS can be confirmed only for ≥ 26/35 = 74.3 % (at most 28/35) → UNASSIGNABLE, pct_stratum blank, cohort_id unchanged (R12(ii), R18(b), R24(iii));
    - Sippel_2008: eligible share ≤ 26/32 = 81.3 % (25–26/32 if every ACTH-dependent patient had bilateral surgery); eligibility_pending stays yes, and the crisis row 1/32 stays pool = no ("eligibility pending");
    - Alesina_2024 (9 patients with macronodular hyperplasia on pathology, 2 partial and 7 total resections, not reported by diagnosis): pct_stratum of the three CS cohorts 80.9 (114/141), 83.3 (30/36) and 80.0 (84/105), still CS, eligible share ≥ 93 %; Alesina_2024_MACS (18 subclinical patients, up to 9 of whom may be these hyperplasias): MACS and the eligible share can be confirmed only for ≥ 9/18 = 50 % → UNASSIGNABLE (pct_stratum blank, cohort_id unchanged), eligibility_pending = yes (as Sippel_2008); these cohorts' rows are pool = no anyway;
    - Berr_2015_CS (22/26) and Hurtado_2018 already left these patients out of CS; only the wording of their explanations changed.
  - (b) A cohort that is UNASSIGNABLE because of one separately reported subgroup outside the stratum, while the rest has ≥ 10 patients, is ≥ 80 % one stratum by the printed counts and has its own printed results: build the rest as a subset cohort (D22; as Bruedgam_2023 under R16(i), R51(d)), and mark the parent's rows of that sheet "parent of subsets" (R17(i); 4_Recovery has no pool field, so the marker opens its notes). VandeVen_2025:
    - new subset cohort VandeVen_2025_CS_unilateral (28 unilateral lesions = 35 − 7; CS ≥ 26/28 = 92.9 %; parent VandeVen_2025_CS), with its own 8_RoB row;
    - the recovery row of the unilateral lesions (median 11.0 months, type not stated, km_available unclear) belongs to the subset, not to the parent;
    - the number of minors is unknown → eligibility_pending = yes (R6(ii));
    - pct_female, age_years and followup_months are those of the 35 (the subset is 28/35 = 80.0 %, R24(i));
    - the subset's dom_* flags are no, because the factor analysis was done only in the whole series and is recorded at the parent (unclear); this avoids counting it twice;
    - the rows of the 7 PBMAH patients stay with the parent (describe only);
    - the parent's Kaplan–Meier row (35 patients: median 12.1 months, 49.3 % at 12 and 86.9 % at 24 months) is "parent of subsets".

    The trade-off: once eligibility is resolved, the unstratified recovery analysis cannot use the parent's Kaplan–Meier row either, and the subset has only a median of unstated type; for now no poolable row is lost, because the parent is UNASSIGNABLE and eligibility pending.
  - (c) A population-level statement of Cushing features that covers only part of the patients, and whose distribution-free bound cannot confirm ≥ 80 %: keep the authors' label CS, add "diagnosis label only" to stratum_basis and give the printed bounds (as Hirsch_2018 under R43(c), R51(c)). The general rule:
    - the population statement covers the whole cohort, or its distribution-free bound (R18(b) applied to features) reaches 80 % → R43(f) holds, no marker;
    - otherwise → CS by the authors' label, with the marker;
    - UNASSIGNABLE only when the paper names a subclinical or mild group, or its criteria put ≥ 20 % outside overt CS.

    Osswald_2019_CS: Cushing signs in 28/35 in Table 1 (80 % of those with data), i.e. 28–32 of 39 = 72–82 % → marker. The same paper's PBMAH cohort (15/22; 15–18 of 25 = 60–72 %) gets the marker by the same rule (describe only; no effect on pooling).
  - (d) A discussion printed with the paper (discussants' questions and the authors' answers) is part of the paper: location "published discussion"; it may be used for what it states. Vague quantifiers such as "most" or "many" cannot confirm ≥ 80 % and do not by themselves change a stratum (Sippel_2008: "most of them actually did have symptoms" → still UNASSIGNABLE).
  - (e) Adenomas co-secreting aldosterone and cortisol count as CS under D8 when the paper states Cushing's clinical features for the group that contains them (Parksook_2020, Discussion: "all of our patients with adrenal CS had obvious clinical manifestations of cortisol excess", R43(f)). "PA with documented cortisol co-secretion → MACS" applies only to co-secretion without stated Cushing features. Parksook_2020_CS stays CS, pct_stratum 81.8.
  - (f) A study in which every stratum has < 10 operated patients is flagged "EXCLUDE AT EXTRACTION?" (R14, R45(a), R51(h); as Inoue_2012 and Kobayashi_1990). Reincke_1992 (NFA 8, MACS 7, CS 8) was excluded at extraction; its rows were moved out.
  - (g) Descriptors:
    - A paper that does not say "adult" and prints only the age as mean ± SD, with no sign of patients < 18 (no paediatric unit, no "all ages") (Song_2022, Daitch_1997): R24(ii) applies → eligibility_pending = no. Notes give the department and the ages as printed, and say "adult" only when the paper itself does (first case of R6(ii)); do not derive a distribution-free bound for age (R51(b)).
    - R51(b)'s "adult department" is judged by the kind of department (urology, surgery or endocrinology of a general hospital, with no mention of paediatrics); the paper need not use the word "adult" (as Xie_2012 and Wu_1992 in batch 5). Notes say "treated as an adult department under R51(b)", not as the paper's own words. Batch 6: the notes of Zhang_1999 (ages 15–56, the same department as Wu_1992; whether its crisis row can be pooled depends on this, R60(a)) and Alesina_2024 (source series aged 12–83; its rows are pool = no anyway) were rewritten this way.
    - No age for the cohort, but one that can be computed from printed subgroup means and sizes or from individual values, with ≥ 80 % of the group being cohort members (R24(i)): enter the computed mean in age_years (age_type mean); notes give the formula, the rounding range, the composition of the group and the time point (R16 and R44(e) applied to descriptors; Valimaki_1984: 38.2, rounding range 38.14–38.23, time point not stated).
    - The extent of surgery is coded from the operative grouping in the methods and tables (R32(b), R46(i), R20(a)). A contrary statement in the Discussion, with the possible share, goes into the subset's notes; one Discussion sentence does not make the extent mixed, and the moderator analysis by surgery type can drop such a subset in a sensitivity analysis (Sun_NA_PA_total: the Discussion says that 7 patients had an operation preserving part of the gland and dividing the central vein; the methods and Table 3.2 count total resections).
    - The two cases of R20(a) (partial resection rejected; the rest of the gland removed) are examples. When the paper describes partial resection as a separate technique reserved for another group, and this cohort's operation as removal of the gland, that too shows that partial resection was not this cohort's practice → total, with both quotes in notes. "Adrenalectomy" without such a contrast stays unclear (R20(a), R44(g); Guo_2015: 47 adenomas total; subtotal resection only in the 5 AIMAH).
- **R57 Incidence (3_Incidence).**
  - (a) R27 requires a record of replacement after POD7 for every patient counted. A printed duration of test-defined AI is not such a record unless the paper says that these patients were replaced (the mirror image of Koh_2024). Rows that a promotion rule names (as R54(f)) are checked against the paper like any light-pass draft. Ueland_2025 ("postoperative adrenal insufficiency, lasting from 3 to 6 months"; replacement stated for 1 of the 5): no level-3 row, 2_Cohort.definition_level blank; the composite-definition row 5/21 (pool = no) and the recovery row stay.
  - (b) A protocol that tests at POD7 and continues replacement only when the test fails (the structure of R19(a)) gives 2_Cohort.definition_level = 3 (R39(g)). But a count is a level-3 row only when the paper links the patients counted to the failed test, or to replacement after POD7 (R19(a), R27). Otherwise: test other, level blank, pool = no ("definition not met"), with the R19(a) reading in notes. Sun_NA: undefined AI 2/52 (total resection 2/24, partial 0/28) unchanged; definition_level 3 in all three cohorts; no poolable row.
  - (c) A count defined by a level-1 criterion plus a test condition (Rossi_2000's "dynamic AI" = normal basal cortisol and ACTH-stimulated cortisol < 500 nmol/L), whose excluded patients the paper counts in another row (undefined "overt AI"): keep level 1 (test other, threshold as printed), pool = no, and pool_reason "definition not met — … minimum (true count k–n)", as R39(e). R8(iv) ("conjunctive definition", level blank) is only for a definition joined to a condition that is not a test (such as symptoms), whose excluded patients are counted nowhere.
  - (d) A planned test later than 3 months after surgery (including checks after replacement has stopped and function has recovered) is recovery or persistence data, not incidence data: build no 3_Incidence row; write it in 4_Recovery notes, and when its time is given and its denominator equals n_ai, it can also be entered as % recovered (pct_recovered_3m/6m/12m/24m) at that time. A withdrawal test off replacement within 3 months is still incidence data (R19(a), R39(c), R42(b)). The AI window of the protocol (§3.3) runs from POD1 to 3 months, and the form's timing groups are "E ≤ 7 d | I 8 d–6 wk | L > 6 wk–3 mo" (so the I/L boundary is at 6 weeks, not at day 30/31); under universal cover such a late test is not a withdrawal test either (R39(c)). The window convention for level-3 zero-event rows (R33, R39(h)) is unaffected. Valimaki_1984: ACTH tests and 08:00 cortisol 1–15 years after surgery stay in notes.
  - (e) A mixed series whose eligible part is < 80 % (R7, D1) because the other patients had no adrenal surgery (pituitary or ectopic tumour surgery), with the AI count printed only for the whole series: the "notes only" of R41(h) (recovery) and R50(h) (predictors) extends to 3_Incidence and 7_Harms. The whole-series count goes into the cohort notes, and no row is built. Zhang_2023: whole series 112/129, at most 71/129 = 55.0 % eligible.
  - (f) POD1–3 cortisol drawn during ongoing planned postoperative hydrocortisone cover (given on the day before or on the day of sampling, with no stated withdrawal interval) is "definition not met" (level blank, pool = no); this extends R37(i). There is no fixed 24-hour rule, because it would contradict R4(i): a single preoperative or intraoperative stress dose still follows R4(i), and a planned withdrawal test after a stated interval still follows R19(b) (hoy_7_instrument = high when the interval is < 24 h). Wang_2023b (hydrocortisone 100 mg during surgery, 200 mg on POD0 and 200 mg on POD1): coding unchanged.
- **R58 Recovery (4_Recovery).**
  - (a) A subgroup row whose mean is linked to a printed number of patients who stopped replacement, while the number replaced and followed is not printed (Saiko_1993's subgroups by decade: 8 patients in the 1970s, 10 in the 1980s): n_ai = the number behind the mean (8, 10), and notes say that only those who stopped are counted. For such subgroup rows n_ai is the number who stopped, an exception to R41(b); the whole-cohort row still follows R41(b) (Saiko_1993: n_ai = 30, replaced and followed).
  - (b) A mean that the paper links to a printed group which its own table shows the mean cannot cover (Daitch_1997: "all adenoma patients", 27, of whom 26 survived the perioperative period; Table 4 contradicts 16.8 ± 9.1 months; INCONSISTENT COUNT, R49(c)): n_ai blank, and the printed group (27; 26 survivors) is given in the explanation that follows INCONSISTENT COUNT. R49(a) uses a linked number only when the paper's own data agree with it; the "literal values" of R49(c) are the printed statistics, not a denominator that the paper itself contradicts.
  - (c) median_months takes only a median printed by the paper (D23). A median computed from complete individual durations, including a Kaplan–Meier median, goes only into notes, marked as computed: 4_Recovery has no value_source field, and the result depends on conventions (Daitch_1997 4_Recovery[1]: 37 months computed from Table 4, with 6 censored and the subgroup selected on follow-up > 24 months; Rossi_2000: a curve exactly at 0.5 reads as 6 or as 10.5 months). Fixed-time % recovered derived under R41(d) are still entered in their fields.
  - (d) When the paper prints recovery durations separately by type or severity of AI, add one subgroup row per type (subgroup = the paper's label). Never add them into the whole-group row, which stays the main row; the form's subgroup field exists for this ("severe vs moderate AI"). Rossi_2000_UNASSIGNABLE: overt AI n_ai 2, 0/50/50/100 % at 3/6/12/24 months; dynamic AI n_ai 2, 0/50/50/50 % (R41(d)); notes say that the group's treatment is not described and that the dynamic duration is the duration of the biochemical abnormality.
  - (e) Distribution-free bound (Samuelson's inequality). When the paper states that every replaced patient has stopped (the statement that R41(g) and R16(iv) require) and prints the mean m ± SD s of the stopping times of all n, the latest stopping time is ≤ m + s·√(n − 1). Compute it with the upper rounding limits of m and s. When the bound is below a time point that lies within follow-up, % recovered = 100 at that time point and later (up to the end of follow-up); notes say "distribution-free bound from printed mean ± SD", give the computation, and mark "value derived" (as R18(b) for strata). Zhu_2020 ("all 56 patients came off replacement"): sparing group (ASS) ≤ 12.31 weeks → 100 at 3 and 6 months; total group (TA) ≤ 15.77 weeks → 100 at 6 months; whole cohort 100 at 6 months; TA and the whole cohort blank at 3 months (3 months = 13.04 weeks). Song_2022 does not state that every patient stopped (and its replacement is itself inferred), so nothing is entered; its bounds (sparing ≤ 4.16 weeks, resection ≤ 9.57 weeks) go into notes as information only.
  - (f) Surgery-type subsets that do not overlap and together make up the parent cohort (their n add up to the parent's), each with a printed mean ± SD and none with INCONSISTENT COUNT: compute the parent's mean and SD from the printed group statistics with the formula for combining groups (Cochrane Handbook) and enter them in the parent row's mean_months and sd_months as derived values (same number of decimals as the subset rows; the effect of rounding in notes; by analogy with R16 and R44(e)). The subset rows serve only the moderator analysis by surgery type and are never used together with the parent (R45(e), R51(g)). This is an exception to R36(ix) ("take the row the paper reports directly; derived values in notes") for recovery means. Other splits (e.g. the two arms of a randomised trial: Li_2018, which also has INCONSISTENT COUNT) are not combined. Zhu_2020: parent n_ai 56, mean 5.553 weeks = 1.278 months, SD 2.421 weeks = 0.557 months. Wang_2023b: parent n_ai 200, mean 5.63 months, SD 1.18 months. Song_2022 (no whole-cohort values in the paper): a new parent row, n_ai 45, mean 3.11 weeks = 0.72 months, SD 1.27 weeks = 0.29 months, max_followup_months 3 (% recovered blank, see (e)).
  - (g) R49(d) and R32(a) apply to every 4_Recovery row whose n_ai is < 80 % of the group whose follow-up is printed, with or without a subgroup label: max_followup_months blank, with the range and the shortest known value in notes (Liu_2008: 3 replaced among the 131 followed → max_followup_months blank instead of 84; such rows of earlier batches are checked at data lock). R49(b) still allows 100 % up to the longest printed follow-up. R49(d) only forbids carrying the whole cohort's maximum over to a subgroup: a maximum fixed by the subgroup's own printed data together with the cohort's upper bound may be entered, with both quotes in notes (Zhu_2020 ASS: 12, because 2 patients were re-examined at 12 months; TA blank, shortest known 8 months).
  - (h) A paper that gives both a fixed follow-up schedule for every operated patient and an actual follow-up printed for only some of them, saying that the data are incomplete for the others (Liu_2020: schedule 3, 6 and 12 months; complete data for 31 of 41, 11.6 ± 7.2 months; 75.6 % < 80 %): the actual follow-up takes precedence → blank under R49(e), with the schedule and the mean in notes. R44(h) uses a schedule only when no actual follow-up is given.
  - (i) A printed whole-group mean that differs from the value computed from the group means only by a small arithmetic difference, and changes no count (Alesina_2024: 21 months printed, 21.6–21.9 computed from the two group means; mean follow-up 107 versus 107.8, apparently truncated): no INCONSISTENT COUNT; keep the literal value and explain in notes. R49(c)'s marker is for counts or bounds that contradict each other.
  - (j) A recovery row that covers only part of a cohort's AI patients, whose composition is not reported, so that the row's eligible (or stratum) share may be < 80 %: keep the row under the cohort, and start notes with the fixed marker "SUBSET COMPOSITION UNKNOWN" and the bounds. The recovery analysis uses such rows only in sensitivity analyses (as INCONSISTENT COUNT, R49(c)).
    - No marker when the printed composition guarantees ≥ 80 % (distribution-free bound, R18(b)).
    - No marker is needed in an eligibility-pending cohort (e.g. Sippel_2008): its rows are out of the main analysis anyway.
    - Rows of an UNASSIGNABLE but eligible cohort can enter the unstratified analysis (R17(ii)), so they get the marker when the subset's eligible share may be < 80 % (this concerns the eligible share only, not the stratum share).

    Parksook_2020: only 8 of the 22 AI patients were followed at the centre, with diagnoses not reported; at most 4 of the 22 have ACC, so the eligible share of the 8 lies between 4/8 and 8/8 (cohort 18/22 = 81.8 %).
- **R59 Predictors and DTA.**
  - (a) Recovery hazard ratios are entered as printed and inverted at analysis, as R38(g) now says. comparison ends with the fixed wording "RECOVERY HR: > 1 = faster recovery (invert at analysis)". SEX rows are still inverted to male versus female under D13; a SEX row of a recovery HR keeps the direction > 1 = faster recovery and ends with the same wording. Hurtado_2018's 26 rows, Kim_2016 and Kozen_2025 were entered this way; the fixed wording is added to them at data lock. effect_type stays HR when the methods describe a Cox model; a table label "OR" goes into notes (Hurtado_2018).
  - (b) Parallel multivariable models (different covariate sets, none called the final or main model; Hurtado_2018 Table 4, models 1–4): for each exposure, pool the first model in the paper's order whose statistics for that exposure are internally consistent. The rows of the other models are "duplicate or overlapping row", and the notes of the pooled row give the values of every model. Do not take "the model the authors cite": the model the authors cite is the one in which the factor is significant (Hurtado: sex cited from model 4, P = 0.002, while models 1 and 3 give 0.24 and 0.58), which would bias the pooled estimate away from the null. R9(iii) and R50(a) concern the steps of one model, not parallel models.
  - (c) 6_DTA rows whose cut-off was chosen by ROC/Youden in the same data: R50(d) ("data-driven cut-off" → pool = no for predictor DST category rows) does not extend to 6_DTA. Judge pool by the conditions of D16, set q2_index_test = high (8_RoB), and write the fixed marker "data-driven cut-off" in the row's notes, so that sensitivity analyses can drop such rows; when the row is pool = no for another reason, pool_reason is unchanged. Chevais_2023 (POD1 cortisol < 325 nmol/L; PBMAH/PPNAD, describe only): marker in notes.
- **R60 Harms and other points.**
  - (a) The example of R46(d) is "no signs of adrenal insufficiency and no other obvious complication". Its second half is not required: an undefined statement of "no adrenocortical insufficiency (phenomena)" that covers the whole cohort and the whole observation period excludes a crisis by itself (a crisis is the most severe form of AI) → adrenal_crisis 0/n, pool judged by the row conditions. "Only a 3_Incidence row" under R8(ix) and R52(d) rules out only a separate symptomatic_AI row, not a crisis row; UN or U does not block harms rows (Li_2013, Xu_2015). Zhang_1999 ("no adrenocortical insufficiency or similar phenomena occurred in this group"): adrenal_crisis 0/21, timing_months 60, pool = yes (its eligibility rests on R51(b) as an adult department, R56(g)).
  - (b) Statements limited to one period ("during replacement") or listing only some symptoms (Li_2018: no adrenocortical hypofunction "in either group during glucocorticoid replacement", the results listing "chest tightness, palpitations, limb weakness, sweating, diarrhoea, etc."), and statements that exclude only "obvious steroid-withdrawal symptoms" (Guo_2015: its Discussion names steroid-withdrawal syndrome and adrenal crisis as the two consequences of AI), do not cover AI as a whole and do not exclude a crisis: no adrenal_crisis row; keep only the symptomatic_AI row, with notes saying that crisis is not mentioned. R40(f) needs a statement that names crisis or adrenal failure.
  - (c) A severity-restricted zero of adverse effects of replacement, given only in the conclusion (Guo_2015: "no serious adverse reactions to the glucocorticoids"; the methods scheduled glucose, electrolyte and blood-pressure checks in every patient): keep replacement_harm 0/47, pool = yes, and write "severity-restricted" in notes (by analogy with R40(d)). The sentence concerns adverse effects of glucocorticoids in the study's own patients; it is not a general complication statement (R35). The section in which a result appears does not by itself decide pooling. The weak definition goes into risk of bias, and the sensitivity analysis without "severity-restricted" rows drops the row.
  - (d) An OVERLAP issue saying that no overlap is expected stays under "OVERLAP:", so that the overlap matrix records the pair: write "no overlap expected (disjoint periods: …)" with the source of each period. Once both periods are confirmed by their own papers, CF sets the pair to "no overlap" (Zhang_1999 and Wu_1992, same department: Wu_1992 January 1970 to December 1989, Zhang_1999 October 1991 to December 1997 → no overlap).
  - (e) Process (arbiters and build scripts; nothing changes for your coding): two disagreement items that share one id (two fragment edits of the same notes field) keep only one decision in batch_build.py, so the arbiter gives one "other" decision with the whole merged text. From batch 7, batch_compare.py gives each fragment its own id (or merges the fragments of one field into one item), and arbiter_validate.py flags duplicate ids.
  - (f) Papers in Japanese (Saiko_1993) and Russian (Chevais_2023) that the list tags "en": pre-fill, check and arbitration work from the original. Their rows are left out of the by-hand sample (R45(f), as Chulkov_2025); the reviewers check them with AI translation, every number against the tables of the original, and the Methods say so. If GD or NL can read Japanese or Russian, CF can return these rows to the sample (redrawing it).
  - (g) Text corrections that an arbiter's note requires are made under R53(e), which is already in force (wording only; they are not disagreement items). Osswald_2019: the recovery notes say that the denominator 38 is assumed, not printed (as the arbiter ruled for the 3_Incidence notes); 22/38 and 16/38 hold only if the denominator is 38.

### Light-pass rule R61 (CF, 17 Nov 2026, 10:05, same reply; light-pass batch 3, questions Q1–Q3 and sheet I)
- **R61 Policy when neither glucocorticoids nor treatment is mentioned, a Basque paper, and promotion (light-pass batch 3).**
  - (a) A paper that mentions neither glucocorticoids nor any treatment and reports postoperative AI only as a complication or a count → U, with N (inferred) as the other reading in policy_description. Such a paper has no glucocorticoid information at all, so R55(e)'s "U applies only when …", which concerns papers that mention glucocorticoids, does not limit this case. N (inferred) needs postoperative AI that was reported and treated (R26(a), R42(f), R47(g), R55(e)); the treatment may also follow from the paper's own data without glucocorticoids being named (Quadri_2018: the single AI case was the series' only readmission → N, inferred). Ding_2022 and Wang_2016: U; EnekoG-A_2026: N → U (written at step 9).
  - (b) A Basque full text (EnekoG-A_2026, tagged "en" in the list) is handled as the Russian paper of R46(i) and the Japanese papers of R54(e): the spot check uses no AI tool; if the reviewers cannot read Basque, its 2 rows drawn for the check are marked CANNOT with the language (Basque) in the note and counted separately, not in the light-pass error rate. Neither the English nor the Spanish abstract has an AI count.
  - (c) Promotion and exclusion (sheet I of light-pass batch 3). The PROMOTE criteria of the light-pass task file and R54(f) stand. Promoted to the full workflow (batch 7), each starting from its light-pass JSON in `light03_2026-11-14/prefill/`:
    - Thompson_2021: level-3, poolable counts (policy N, inferred) of patients still on cortisone for AI at the first visit (about 4–6 weeks): CS 87/121, MACS 22/44, NFA 14/97. Unilateral surgery is not stated, but once the patients with bilateral tumours are removed, every cohort's eligible share is ≥ 84 %. As in light-pass batches 1 and 2, poolable incidence rows go to the full workflow, which checks N against U, whether the counts at the visit are only minima (R39(e)), and the NFA stratum (DST values missing). R62(b) (new in v10) then set all three counts to pool = no;
    - Tang_2018: the Results, read literally, give UN, as the light pass coded it. If the perioperative glucocorticoids were given only to the patients with aldosterone- and cortisol-producing adenomas (A/CPA; the Discussion's "formal perioperative preparation" for hypercortisolism), the 392 pure APA are N under the by-diagnosis rule (R47(e)), and Table 3's 0/392 (every 08:00 cortisol normal) is a poolable level-2 row (R39(a), R48(a)). Promoted under R54(f) (a rule may give a poolable row); the full workflow decides from the paper and Supplementary Data S1 (CF was asked to download it); if neither settles it, the literal UN stays, with the open question in notes (see 9_Author_contact). Batch 7 kept the literal UN, so the 0/392 row is pool = no; R63(b) (new in v10): this literal reading codes the policy and builds no poolable zero row (no crisis 0/392);
    - ScottHWJr_1985: under universal cover (UN), the 35 patients with unilateral benign adenomas (the 2 total bilateral resections excluded) were "off cortisone within 3–6 months" → n_ai 35, 100 % at 6 months (follow-up 1–30 years; also at 12 and 24 months), as Yuan_2012a of light-pass batch 1 (14/14 off replacement within 6 months). The full workflow checks the patient who died of myocardial infarction at 3 months and the word "usually". R64(a) (new in v10) kept the 100 % (the death censored);
    - Huang_2016: CS 52, UN, "postoperative replacement for 6–9 months" → 0 % at 3 months, 100 % at 12 and 24 months (n_ai 52; follow-up 6–27 months). Whether this is each patient's actual duration or the planned course is not stated; the full workflow decides whether a recovery row can be built (R54(f)). Possible overlap with 660570599 (CS series of the same university, 2003–2013), flagged. R64(b) and (d) (new in v10) then kept n_ai 52 and 0 % at 3 months but left 12 and 24 months blank; R67 (new in v10) records the pair with 660570599 (He_2014) as a possible partial overlap (UNK), both crisis rows pooled.

    Excluded at extraction:
    - Sandooja_2025: an observational comparison of hydrocortisone with prednisone (allocated by period, not randomised) in patients enrolled because of established postoperative AI; all three conditions of R51(f) hold (as Xu_2016 in batch 5); unilateral adrenalectomy is not stated, and there is no usable outcome;
    - Albiger_2015: the only eligible operations are 12 unilateral resections for BMAH (overt CS 8, cyclic CS 1, subclinical 3); every stratum < 10, and all are PBMAH, describe only (R14, R45(a); as Inoue_2012 in batch 4 and Muth_2011 in light-pass batch 1);
    - Liu_2023: the review outcomes concern only 14 unilateral resections for PBMAH (MACS 8, CS 6), every stratum < 10 and all PBMAH, describe only; the 119 patients with unilateral adenoma CS have no postoperative outcome and no steroid policy (R14, R45(a));
    - Song_2011: 10 patients of different diagnoses (non-functioning 5, PA 3, cortisol-producing adenoma 1, phaeochromocytoma 1); every stratum < 10; the only AI datum is CS 1/1 (R14, R45(a)).
  - (d) Question Q3 of light-pass batch 3 changed only the instructions of the human spot check (a probe count that the extraction already records in another row or in notes is OK, with the place named); nothing changes for the AI readers.

### Batch-7 rules R62–R67 (CF, 18 Nov 2026, 21:11, "按建议")
Where one of these rules refines a rule above, it takes precedence. R62(a) narrows R55(a); R62(b) overrides what R61(c) said about Thompson_2021's visit counts; R64(b) narrows R41(g); R63(a), R63(b), R64(a) and R66(a) qualify R46(f), R46(h), R41(g) and R38(a). The examples are batch-7 studies. New fixed wordings, to be written exactly as given, because sensitivity analyses search for them:
- "STATUS COUNT" (start of the notes of a status-count row in 3_Incidence, R62(b));
- "no usable estimate" (right after the pool_reason category "definition not met", R66(b));
- "poolable under the S (R55(a)), N or UW readings" (in the pool_reason, category "policy UN or U", of a test-defined row coded U under R62(a));
- "R9(v) applied to the exposure" (in the pool_reason, category "definition not met", of a predictor row whose exposure was measured after surgery on a day the paper does not state, so that its value may be affected by the outcome or its treatment; R66(f)).

Two earlier wordings now apply more widely: "clinically suspected, not biochemically confirmed:" (R40(e), R52(b)) also at the start of predictor outcomes defined only by symptoms (R66(a)); "distribution-free bound from printed mean ± SD" (R58(e)) also for the bound of R64(c).

Quotations below from papers not in English are translations; evidence quotes stay in the paper's own language.

- **R62 Policy and incidence counts.**
  - (a) When the paper describes no perioperative glucocorticoid practice for the group, does not say whether the patients with AI were treated, and does not say whether the test result decided replacement, and AI is only the count of a timed test done in every patient: U (R61(a)), not S inferred under R55(a). R55(a) only waives the literal words "every patient was tested". The third case of R47(g) presupposes that the paper states that the patients with AI were treated and that the test result decided replacement (R19(d)); treatment without the test deciding replacement is N (R42(a)). Background sentences about other patients, and cited reviews, are not glucocorticoid information for the group (as R26(a) for Kong_2001). This narrows R55(a). Such a row is pool = no ("policy UN or U"), and pool_reason says "poolable under the S (R55(a)), N or UW readings", so that sensitivity analyses can find these test-defined rows. Arlt_2017 meets R55(a) literally (test-defined AI, a whole-series count, "all patients underwent a postoperative cosyntropin test"): U, not S (inferred); its level-1 row 13/45 is pool = no.
  - (b) Status counts (the number still on replacement at a visit after POD7) stay level 3 (R27; R39(d): a status count with events is level 3), but they are pooled only when the paper rules out that any patient stopped between POD8 and the visit (for example, it prints each patient's duration of replacement, or states that the patients replaced after POD7 were all still on replacement at that visit). Otherwise pool = no, with pool_reason "definition not met — status count at <time>: stops between POD8 and the count not excluded" (the words may name the visit, as in the batch-7 rows, "… and the visit not excluded"; sensitivity analyses search for "STATUS COUNT"). This extends R39(d), which required stops in that interval to be excluded only for zero counts, to positive counts.
    - When the printed numbers already show that some patients stopped between discharge and the visit (Thompson_2021 MACS: 25/42 at discharge and 22/44 at the visit, so at least 2 stopped, on unknown days, possibly before POD8), use R39(e)'s wording "true count k–n".
    - Start the notes with the fixed marker "STATUS COUNT", for sensitivity analyses.
    - This overrides R61(c), which called Thompson_2021's three first-visit counts poolable level-3 counts that needed only R39(e)'s check for minima (and R48(f) limits R39(e) to counts that the paper itself reports as minima, so under the earlier rules Thompson's CS 87/121 and NFA 14/97 would have been pool = yes).
    - Batch 7: Thompson_2021 CS 87/121, NFA 14/97 and MACS 22/44 (MACS also depends on the unanswered author query, e-mail 10) are pool = no, and so is Liao_2024 4/51 (the time of the visit is not stated; it may also be persistent replacement at the last follow-up, R21(iii)).
    - At data lock, positive status counts at a visit after POD8 in earlier batches are re-checked under this rule (e.g. Li_2010a).
  - (c) Patients with bilateral tumours (not hyperplasia) whose side of surgery is not stated, in a cohort with cortisol excess: they do not count towards the confirmed CS minimum (protocol §3.1: CS means Cushing's syndrome caused by a unilateral lesion), but they stay in the MACS numerator (MACS is defined biochemically), where they affect only the eligible share. Bilateral disease called hyperplasia is outside the numerator in both strata (R43(d), R56(a)). Thompson_2021_CS: pct_stratum 85.0 (108/127; not 86.6); Thompson_2021_MACS: 97.8 (44/45).
- **R63 Zero-event harms rows.**
  - (a) "Included" or "such as" does not state that a list is complete. A crisis zero row built by elimination needs a statement that the list is complete (all complications recorded, R52(e); "the only complications were"; or a table listing every event by group, R21(iv)). Otherwise build no row (R35) and write the list in the cohort notes. When glucocorticoids were tapered only after discharge, a list that covers only the hospital stay does not cover the main risk period either (by analogy with R60(b)). ScottHWJr_1985 ("Postoperative complications included …"): no crisis 0/35 row. At data lock, crisis zero rows built by elimination under R46(f) in earlier batches (e.g. Jiao_2010 0/16, Toniato_2009 0/23) are re-checked for a statement of completeness.
  - (b) A zero statement with a general subject ("none of our patients") is limited by the sentence itself (a clause that names one subgroup; a reason that applies only to that subgroup) and by results statements about one group only. Build no zero row for the other groups: R60(a) requires a statement that covers the whole cohort. The literal readings of R46(h) and R61(c) serve to code the policy from vague statements about cover (so that rows stay out of pooling), not to build poolable zero rows. Tang_2018: "PA patients with hypercortisolism were identified before surgery; therefore, none of our patients experienced postoperative adrenal crises due to formal perioperative preparation for hypercortisolism" (Discussion, paragraph 7), and the Results give crisis 0 only for the 22 co-secreting patients → no crisis 0/392 row for the 392 patients with pure APA.
- **R64 Recovery (4_Recovery).**
  - (a) The paper states without condition that every replaced patient stopped within a period, but 1 patient died within that period (possibly one of them), and whether that patient was still on replacement at death is not stated (ScottHWJr_1985: "the patients were weaned off cortisol within 3 to 6 months"; 1 patient died of myocardial infarction 3 months after surgery): keep the 100 % that the statement supports (the death censored), and write the competing-risk reading (34/35) and the open question in notes. Leave the values blank under R41(g) (He_2012) only when the paper states that the patient was still on replacement at death.
  - (b) A duration phrase can serve as the statement that every replaced patient stopped (read as an exact range, R41(d), R16(iv); the reading as a planned course goes into notes) when all three conditions hold:
    - the phrase clearly refers to the whole replaced group;
    - the paper states that all stopped, or every patient's follow-up is longer than the upper end of the range, or at the last follow-up all patients had a test that can only be done after replacement has stopped (e.g. LDDST);
    - the paper reports no replaced patient who died, was lost to follow-up or was still on replacement.

    This narrows R41(g)'s literal "it cannot come from the upper end of a duration range": R41(g)'s block applies only when one of the three conditions fails.
    - Perogamvros_2015 ("seven of 14 patients were put on hydrocortisone (for up to 6 months)"; no statement that all stopped; follow-up printed only as 53.9 ± 21.3 months, shortest follow-up unknown; at the last follow-up all 14 had an LDDST, which shows that the 7 courses had ended): 100 % from 6 months (the third way of meeting the second condition).
    - Iacobone_2012 ("discontinued in 3–6 weeks in all patients"; follow-up 24–120 months): 100 % from 3 months. The Results also state that 24-h UFC, morning ACTH and DST were all normal within 6 months and stayed normal to the last follow-up.
    - Huang_2016 ("postoperative replacement lasted 6–9 months"): n_ai 52 (see (d)); the shortest replacement was 6 months, so 0 % at 3 months. 12 and 24 months are left blank (the light-pass draft's 100 % is not carried over), because the paper has no statement such as "all stopped" and the shortest follow-up (6 months) is shorter than the upper end of the range (9 months).
  - (c) When follow-up is printed only as mean ± SD (no range or maximum), R49(b)'s 100 % is entered up to the mean (the longest follow-up cannot be shorter than the mean); notes say "distribution-free bound from printed mean ± SD" (this fixed wording is also used for this bound, not only for R58(e)'s Samuelson bound) and "value derived"; time points after the mean stay blank. Perogamvros_2015 (follow-up 53.9 ± 21.3 months): 100 at 12 and 24 months.
  - (d) When no number of patients is printed next to the duration of replacement, but the subject of the paragraph is all patients and the follow-up range in the same paragraph applies to all patients: n_ai = the number of all patients, under R49(a) (Huang_2016: 52).
- **R65 Strata.**
  - (a) pct_stratum of a MACS cohort is the share with a non-suppressed DST (R7(iii), R30, R43(b)), not the share of the authors' stricter composite label (Perogamvros_2015's SH = cortisol > 1.8 µg/dL after LDDST plus one of low ACTH, high midnight serum cortisol or high UFC: 12/14). The label's share goes into stratum_basis, which also says so when the "normal" cut-off is not printed. Perogamvros_2015: at baseline none of the 14 had a normal cortisol after LDDST (p. 722); with the patient of (b) out of the numerator (the denominator stays 14), pct_stratum = 92.9 (13/14). The label's share (12/14, and possibly only ≥ 11/14 = 78.6 % with that patient out of the numerator) is not necessarily ≥ 80 %, so this rule decides the stratum.
  - (b) R43(d) ("bilateral disease called hyperplasia") and R62(c): in a series of bilateral lesions only, a patient whose lesion itself is called hyperplasia (e.g. "diffuse hyperplasia") has bilateral disease called hyperplasia. The patient counts in the ineligible share and stays out of the MACS numerator (but in the denominator, R56(a)). Hyperplasia of the tissue next to an adenoma ("one adenoma, with or without hyperplasia of the adjacent adrenal tissue") does not count: the lesion itself is an adenoma.
    - Perogamvros_2015 has 1 patient with "diffuse hyperplasia": pct_stratum 92.9 (13/14), eligible share 13/14 = 92.9 %, still MACS (as R62(c) treats Thompson_2021's bilateral hyperplasia).
    - The share of named hyperplasia, 1/14 = 7.1 % < 20 %, does not make the whole cohort "describe only" under R51(a).
    - The pathology's "a dominant nodule and multiple micro- and macronodules" (6/14, without the word "hyperplasia") is not named hyperplasia. The reading that counts these 6 as hyperplasia too (MACS confirmed only for ≥ 7/14 → UNASSIGNABLE, every row describe only) goes into stratum_basis and notes.
- **R66 Predictors and subsets.**
  - (a) "composite:" is only for the composite definitions of D4. A predictor outcome defined only by symptoms (clinical recognition, with or without empirical treatment, and no cortisol or ACTH test) falls under R52(b) and starts with its fixed wording "clinically suspected, not biochemically confirmed:" (as the same event is already written in 7_Harms). R38(a)'s sensitivity analysis by definition level drops rows that start with either of the two fixed wordings. Level-3 outcomes (still on replacement after POD7), R38(b)'s "persistent AI" and R50(c)'s outcomes of replacement duration are unaffected and do not take this wording. Pooling status is unchanged. Sha_2025: in its 54 predictor rows only the opening words of the outcome change. At data lock, earlier batches are checked for symptom-defined predictor outcomes marked "composite:".
  - (b) A per-unit effect printed as 1.00 (1.00–1.00): rounding to two decimals makes the standard error unusable, but the printed P can be reproduced, so the row is not internally inconsistent under R23(a). pool = no, in the category "definition not met" followed directly by the fixed wording "no usable estimate" (R50(g) already uses this category for predictor rows that lack a quantity needed for pooling); other reasons come after it, and the values are entered as printed. Sha_2025: the 17th, 34th, 35th and 54th predictor rows (row_id 17, 34, 35 and 54).
  - (c) Counts printed by subgroup in a comparison table (one column with the outcome, one without) can build subsets: the subgroup's count in the outcome column is the number of events, and the printed subgroup size is the denominator (equal to the sum of the two columns, R16(ii), R48(i)). Subsets by surgery type follow R45(e) and R51(g) (pool_reason starts "subset of parent"; the parent's pooling status is unchanged); subsets by indication follow R51(d). Sha_2025: two subset cohorts by extent of resection (total 60/109, partial 17/39; Table 4.2), each with incidence rows, harms rows (pool = no, subset of parent) and a risk-of-bias row.
  - (d) When the indication subsets are all UNASSIGNABLE and cannot enter a stratified model (Sha_2025: functional 74/110, non-functional 3/38): build their 3_Incidence rows, but write their harms counts only in the notes of the whole-series harms row; the whole series' row (77/148) is judged on its own conditions and stays pool = yes. This is an exception to R51(d) (Walker_2017: even when a cohort is split into UNASSIGNABLE subsets, its row in a sheet with subset rows is "parent of subsets") and to D1 (every reported row is built): such subsets cannot enter any stratified model (R45(d), R17(ii)), and the unstratified analysis should keep the whole series.
  - (e) When a subset's eligible share is < 80 % only in the worst case, and the ineligible patients only possibly exist and are not named by the paper (Sha_2025: the number with ACC is not reported; "more than 90 %" are adenomas): eligibility_pending stays no, with the lower bound in notes (as R51(b) for minors not printed). R56(a)'s "only ≥ x confirmed → pending" applies only when ineligible patients named by the paper (PBMAH, ACTH-dependent CS) cannot be assigned. Such subset rows are pool = no anyway (subsets by extent of resection: subset of parent; the non-functional subset: definition not met), so the condition "eligible share < 80 %" does not affect them.
  - (f) Recorded (no decision was needed). Single-factor ORs that the paper calls "age-adjusted" equal the crude ORs computed from the counts of Table 4.2 (all 23 categorical comparisons of the 13 categorical variables reproduce), so adjusted = no, and 27 of the 35 single-factor rows are pool = yes. The 8 rows not pooled:
    - 4 postoperative exposures (postoperative serum potassium, sodium and cortisol, and 24-h UFC; the day of measurement is not stated, and the values may be affected by the outcome or its treatment): "definition not met", with "R9(v) applied to the exposure" in pool_reason, a new use of R9(v);
    - 2 aldosterone/renin ratios without a unit;
    - 1 internally inconsistent P value;
    - 1 effect printed as 1.00 (1.00–1.00), see (b).

    The multivariable model of Table 4.8 adjusts for postoperative serum cortisol, 24-h UFC, potassium and sodium: all its 19 rows are pool = no (R9(v)), with the sparse-data estimates noted (e.g. 122.18, 705.93). The "risk multiples" in the text disagree with the ORs of the table; the table is entered.
- **R67 Overlap: Huang_2016 (batch 7) and He_2014 (light-pass batch 2).** Same department (urology, First Affiliated Hospital of Guangxi Medical University). He_2014 is a thesis on 2003–2013: adenoma CS 52, crisis 2/52 (pool = yes, light-pass batch 2). Huang_2016 covers 2009–2012: CS 52, crisis 2/52 (pool = yes). The numbers of patients and crises are the same, but the two groups differ (He_2014 vs Huang_2016):
  - sex: female 44/52 vs 48/52;
  - side, left/right: 29/23 vs 24/28;
  - age: mean 30.2 ± 9.4 years, 3 patients aged 10–19, vs mean 40 years, range 21–57;
  - surgical approach;
  - follow-up: none after discharge vs 6–27 months.

  So they are not the same group; patients operated on in 2009–2012 may be in both (partial overlap). The pair is UNK in the overlap matrix; both crisis rows are pooled; the sensitivity analysis leaves out He_2014 (no follow-up after discharge, so the risk of the taper period is missed). Huang_2016's recovery row is unaffected. This differs from R68(a) (Tang_2011 and Li_2013, counted once), because those two papers report the same group of 227, while here the groups clearly differ and the overlap is at most partial.

### Light-pass rule R68 (CF, 18 Nov 2026, 09:11; light-pass batch 4, questions Q1–Q2 and sheet I)
- **R68 The same series reported twice, papers in Polish, Dutch and Japanese, and promotion (light-pass batch 4).**
  - (a) Tang_2011 (light-pass batch 4) and Li_2013 (light-pass batch 1) both come from the urology department of Tianjin Medical University General Hospital; each reports 227 laparoscopic operations for PA, with almost the same sentence on "no adrenocortical insufficiency and no obvious complication"; only the printed periods differ (1999–2009 and 2007–2012). They are one series, and its crisis zero is pooled once: Li_2013's rows (in the light-1 final) are kept; Tang_2011's adrenal_crisis 0/227 is pool = no ("duplicate or overlapping row"; written at step 9 of light-pass batch 4, after the spot check), and the overlap matrix records the pair as the same series.
  - (b) Papers in Polish (Ziaja_2007), Dutch (Ali_2014) and Japanese (Ushiyama_1996), all three tagged "en" in the list (the tags were corrected to pl, nl and ja at CF's request), are handled as the Russian, Japanese and Basque papers of R46(i), R54(e) and R61(b): the spot check uses no AI tool; rows that a reviewer cannot read are marked CANNOT, with the language in the note, and are counted separately, not in the light-pass error rate.
  - (c) Promotion and exclusion (sheet I of light-pass batch 4). The PROMOTE criteria of the light-pass task file and R54(f) stand. Promoted to the full workflow (batch 7), each starting from its light-pass JSON in `light04_2026-11-17/prefill/`:
    - Liao_2024: a level-3 count (MACS, 4/51 still on glucocorticoid at follow-up), read like Thompson_2021's visit counts; R62(b) then set it to pool = no;
    - Arlt_2017: a level-1 row, 13/45 failing a 250 µg cosyntropin test on POD10–14, pool = no only because the policy was coded U; R62(a) kept U;
    - Perogamvros_2015: recovery data (seven patients replaced "for up to 6 months"); see R64(b), (c);
    - Sha_2025: published ORs with 95 % CI for AI in 148 operations (sex, BMI, ACTH, tumour size, extent of resection); see R66;
    - Iacobone_2012 (CF's decision): its Results report normal 24-h UFC, morning ACTH and DST in all 20 patients within 6 months, lasting to the last follow-up (median 38.5 months), which is recovery data with a number of patients and a time point (R54(f), as Huang_2016); see R64(b).

    Tagged PROMOTE by its reader and not promoted:
    - Guo_2020: AI counts by group (PA with ACS 3/8, PA alone 3/23, P = 0.161). The "PA with ACS" group required morning ACTH < 2.2 pmol/L as well as DST cortisol > 50 nmol/L, and 21 patients with DST cortisol > 50 nmol/L and unsuppressed ACTH are in neither group. The groups are therefore not categories split at a DST cut-off (R9(i)) and give no DST category rows, and the AI count is a count of glucocorticoid given for symptoms (definition not met). Promotion would add no poolable data (R54(f)); the symptomatic-AI row 3/23 of the PA-alone group is already pooled as a harms row.

    Excluded at extraction (every stratum < 10; R14, R45(a); as Song_2011 and Reincke_1992):
    - Lerch_1993: 14 unilateral operations for 4 diagnoses (non-functioning 5, phaeochromocytoma 3, PA 4, cortisol-producing adenoma 2), every stratum < 10; the only AI datum (level 3, 2/14, of which CS 2/2) is also in a stratum < 10;
    - Chen_2009: 14 retroperitoneoscopic unilateral operations (PA 3, cortisol-producing adenoma 2, non-functioning adenoma 2, myelolipoma 2, cyst 2, phaeochromocytoma 3), every stratum < 10 (non-functioning at most 6); the only AI datum is 1/14.

### Data-lock rule R69 (CF, 20 Nov 2026, 11:21, "按建议"; data-lock overlap workbook)

- **R69 Overlap decisions at data lock.** Applies to every pair of the overlap matrix and of the OVERLAP flags still undecided at data lock.
  - Basis: protocol v1.4: reports of one cohort, linked by institution, recruitment period and authors, are counted once, the most complete report being primary.
  - (a) Nothing counted twice: if no outcome type is pooled in both reports in a compatible stratum (same stratum; or an UNASSIGNABLE row, except for incidence, whose UNASSIGNABLE rows are not in the stratum models, R17(ii)), or one report is not extracted, the pair is UNK — nothing counted twice. The analysis script stops if such a pair later has an outcome type pooled in both.
  - (b) Different periods: the recruitment periods in the finals do not overlap, or touch only at the boundary (at most a few months), and neither report says it includes the other → IND.
  - (c) Different patients: different hospitals or units (including a link only through a co-author's affiliation), or rows that describe different patients (different strata or diagnoses, e.g. overt vs subclinical Cushing's, unilateral vs bilateral disease) → IND for those rows.
  - (d) One cohort, counted once: same hospital or unit and overlapping periods, where a paper says the patients were reported before, the counts, events or patient tables coincide, or at least half of the smaller report's period or patients can be in the other, and nothing shows that the groups differ → SUB (one within the other), SAME (the same patients) or PARTIAL (periods partly overlap). For each outcome type all reports of the centre form one overlap set with one main report (several only if their periods do not overlap); the next report is 'alt' (swapped in for the main report in S-OV1), the others 'out'.
  - (e) Main report, in this order: (1) harms — the row that covers the main risk period (follow-up after discharge, through the taper) over a row limited to the hospital stay (as R11(iv) within a cohort, and R67); (2) recovery — a row with n_ai and a statistic that 03_recovery.R pools (median, % recovered at 3/6/12/24 months, Kaplan–Meier curve) over a row with only a mean or no n_ai; (3) more patients when the difference is ≥ 10 %; (4) a row in a stratum over an UNASSIGNABLE row; (5) full workflow over light pass, then longer follow-up, then the later report.
  - (f) Possible partial overlap (as R67): same hospital, or a multicentre or national series that includes the other report's centre, but only part of the patients can be shared (the groups differ; less than half of the smaller report's period or patients; a national database, matrix README) → UNK (R67): both pooled; S-OV2 leaves out one report — the one of which a larger share can be shared, or, if that is unknown, the smaller.
  - (g) Sensitivity analyses for every pooled outcome: S-OV1 — in every overlap set the alt report replaces the main report; S-OV2 — the reports named under (f) are left out. The data-lock workbook records each row's role (column lock_overlap) and the sets (sheet Overlap_sets). Earlier decisions (R25, R13(i), R67, R68(a)) are recorded the same way without change, except that the Athens set now also contains Perysinakis_2013.
  - (h) Data integrity: Song_2015 and Chu_2018 report near-identical results (means and SDs at many time points) to Yuan_2012b and Hao_2017, which come from other hospitals and periods; both are excluded for a data-integrity concern, as Zhao_2014 and Zhao_2015a (21 Oct 2026); the earlier reports are kept.
  - Result at data lock (20 Nov 2026): every pair of the matrix and of the OVERLAP flags has a final code (832 pairs; 28 appended to the matrix); 34 overlap sets counted once (8 of them earlier decisions: R25, R13(i), R68(a)) and 21 groups with R67 handling (3 earlier); the Athens set (OV26) now has Perysinakis_2013 as main report (Perogamvros_2015 alt, Vassiliadi_2011 out); for Morelli_2018 × Eller-Vainicher_2010 the decision of 21 Oct applies to DST, the predictor both report (OV18).
  - Studies added by the search update: flag overlaps with "OVERLAP:" as before; when the lock is rebuilt, their pairs are decided by R69 and the sets and groups are extended.

### Starting from a light-pass JSON (promoted studies, new in v7)
Some studies of a batch were first read in the light pass and promoted because they have poolable rows or recovery data. Your prompt then names the light-pass JSON (`light01_2026-11-13/prefill/<rayyan_id>.json`, `light02_2026-11-13/prefill/<rayyan_id>.json`, `light03_2026-11-14/prefill/<rayyan_id>.json` or `light04_2026-11-17/prefill/<rayyan_id>.json`). Use it as a draft, not as a source:
- read the paper yourself, from the start, and check every cohort, row, value and quote of the draft against it;
- fill what the light pass left empty: 4_Recovery, 5_Predictors and 6_DTA, with full evidence (9_Author_contact stays empty);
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
- **9_Author_contact** → JSON key `contact` (list of objects; leave it empty, see 9_Author_contact above):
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
 "contact": [],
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
  - "AUTHOR QUERY PENDING: e-mail N — …" (the study was queried on 5 Nov 2026 and has no reply; see 9_Author_contact; new in v9)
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
