# Data-yield probe — Postop AI MA (PROSPERO CRD420261500083), 21 Oct 2026 (re-run 22 Nov 2026 for the 47 new Includes)

> **Re-run on 22 Nov 2026 for the 47 new Includes** (35 from the update search, ids F###; 12 from the calibration batch of the main review, ids = Rayyan IDs). The instructions below are unchanged from 21 Oct except for the file locations: your papers are listed in `/mnt/user-data/outputs/probe47/groups_probe/<G>.tsv` (the id in the first column is the `rayyan_id` you write); digests `/mnt/user-data/outputs/probe47/digests/<id>.txt`; text layer `/mnt/user-data/outputs/probe47/text/<id>.txt` (digits can be garbled — verify every number you rely on on the rendered page); OCR `/mnt/user-data/outputs/probe47/ocr/<id>.txt` (where it exists); the full text `/mnt/user-data/outputs/probe47/files/<file>` (file column of your group; a few are `.md` abstracts or PDFs rendered from PMC XML); output `/mnt/user-data/outputs/probe47/probe/<id>.json`; validator `/mnt/user-data/outputs/probe47/probe_check.py`. Many of these papers are in Russian, Turkish, Portuguese, Japanese, Korean or Chinese: read them in their own language and quote verbatim.

You are helping decide whether this meta-analysis can be written. For each paper you are given, find out **what data it can contribute**. This is a triage probe, not a full extraction. Aim for about 3–6 minutes per paper. Be accurate about what is and is not reported, and never guess numbers.

## The review
- **Population:** adults who had a UNILATERAL adrenalectomy (total or partial) for primary aldosteronism (PA), phaeochromocytoma (PHEO), mild autonomous cortisol secretion / subclinical Cushing (MACS), overt adrenal Cushing syndrome (CS), non-functioning adenoma (NFA) or adrenal metastasis (METS).
- **Outcomes:**
  - postoperative adrenal insufficiency (AI): incidence, recovery time, predictors;
  - diagnostic accuracy of EARLY postoperative cortisol;
  - adrenal crisis.

## How to read
1. Open the digest first: `/mnt/user-data/outputs/probe47/digests/<id>.txt`. It holds the title, the first 3,000 characters, and every passage that mentions cortisol, steroids, insufficiency, crisis, recovery, ACTH, DST, sensitivity and similar terms.
2. If the digest shows relevant outcome data but the numbers are incomplete (e.g. "Table 2"), open the full text: ``/mnt/user-data/outputs/probe47/files/<file>`` (text layer: `/mnt/user-data/outputs/probe47/text/<id>.txt`).
   - Text PDFs: use `pdftotext -layout`.
   - Tables: render the page (`pdftoppm -r 120 -png -f N -l N in.pdf out`) and look at it with the Read tool.
   - PMC XML: the body and tables are in the file.
3. For papers marked "OCR": the OCR text is in `/mnt/user-data/outputs/probe47/ocr/<id>.txt`, with page markers `===== PAGE n =====`.
   - Chinese OCR contains errors. Before recording any number you rely on, render that page and read it yourself.
   - For long theses, the Chinese abstract (摘要, first pages) and the results chapter (结果) are usually enough.
4. Work in your own scratch folder; never modify input files. Do not search the web.

## Coding rules
**Poolable incidence row** (`poolable = yes`) needs ALL of the following:
- **Population:** adults with unilateral surgery, ≥ 80 % of one stratum (or the paper gives stratum-level numbers).
- **AI definition:** one of
  - (a) a stimulation test (ACTH/cosyntropin/Synacthen, insulin tolerance test, metyrapone) → `stimulation`;
  - (b) MORNING basal cortisol below a stated threshold → `morning_cortisol`;
  - (c) glucocorticoid replacement continuing BEYOND postoperative day 7 because of AI, in patients not all given replacement by protocol → `replacement_beyond_POD7`.
- **Policy:**
  - N: no routine steroid;
  - S: selective or test-guided, including a single intraoperative stress dose;
  - UW: everyone covered, then a structured withdrawal test for everyone; the incidence is the result at that test.
- **Counts:** events and denominator, including "none of the n patients".

**Not poolable** (`poolable = no`, give the reason in `why_not`):
- universal cover without testing (UN), or unclear policy (U);
- composite or undefined definitions; cortisol at a random or unstated time;
- symptoms only;
- treatment at discharge only;
- denominators selected on the outcome;
- mixed series without stratum numbers;
- bilateral cases or children not separable (< 80 % eligible).

**Edge cases** (the same rules as the full extraction):
- **Zero-event statement under no prophylaxis.** A statement such as "no patient required glucocorticoid replacement" under policy N → `replacement_beyond_POD7`, 0/n, poolable yes.
- **Basal screen, then stimulation test only in screen-positives** → `composite`, poolable no ("composite – sensitivity only").
- **Low cortisol AND symptoms both required** → `other`, poolable no ("conjunctive definition").
- **Eligible share.** Bilateral surgery, carcinoma, ACTH-dependent Cushing and children together must be ≤ 20 % of a cohort; otherwise poolable no ("eligible share < 80 %").
- **Strata:**
  - A "hypercortisolism" group with no evidence of ACTH independence → stratum MIXED.
  - PA with documented cortisol co-secretion → MACS.
  - PBMAH/PPNAD → not poolable.
  - Partial (cortical-sparing) adrenalectomy is eligible.
- **Small strata.** Each stratum needs ≥ 10 patients. If every stratum has < 10 and no stratum-level data are given → yield E ("all strata < 10").
- **Not AI:**
  - mineralocorticoid deficiency;
  - dose-tapering milestones under universal replacement;
  - AI counts reported only in a preoperative-workup paragraph.
- **Impossible counts** (events > n) → events null, poolable no.

**Recovery:** median or mean time to HPA recovery or to stopping replacement; a Kaplan–Meier curve; or % recovered at a stated time. Give the number with AI.

**DST predictor:** an effect estimate (OR/HR/RR/mean difference with CI) for post-dexamethasone cortisol, or DST categories with cases/n, for AI or recovery. P-values or group means alone are `group_comparison_only`.

**DTA:**
- Requires an EARLY index test (POD1–3 cortisol, or an ACTH test in the first week) against a LATER reference (stimulation test ≥ POD8, or replacement beyond POD7) that is independent of the index test.
- Record whether a 2×2 table is published or exactly reconstructable (from n, sensitivity and specificity).
- A ROC of a preoperative test is NOT DTA here.

**Crisis:** adrenal crisis counts with a denominator.

**Yield class:**
- **A:** at least one poolable incidence row.
- **B:** no poolable incidence, but at least one of: recovery data with n; DTA 2×2 (published or reconstructable) with an independent reference; DST effect estimate or categories.
- **C:** only non-poolable incidence and/or crisis/symptom counts.
- **D:** only the perioperative steroid policy.
- **E:** nothing relevant, or clearly ineligible (bilateral only, children, carcinoma only, no adrenalectomy outcome).

## Output — one JSON per paper: `/mnt/user-data/outputs/probe47/probe/<id>.json`
```
{"rayyan_id": "...", "label": "FirstAuthor Year", "read": "digest | digest+fulltext | ocr+images",
 "design": "RCT | prospective | retrospective | case series | thesis | other", "n_patients": 0,
 "cohorts": [{"stratum": "PA|PHEO|MACS|CS|NFA|METS|MIXED", "n": 0}],
 "eligibility_doubt": "",
 "policy": "N|S|UW|UN|U",
 "incidence": [{"stratum": "...", "definition": "stimulation|morning_cortisol|replacement_beyond_POD7|composite|random_or_unstated_cortisol|clinical_undefined|symptoms_only|other",
                "threshold": "", "timing": "", "events": 0, "n": 0, "poolable": "yes|no", "why_not": "", "quote": "≤120 chars verbatim", "where": "p.4 Table 2"}],
 "recovery": [{"stratum": "...", "type": "median|mean|KM_curve|pct_recovered|range_only", "value": "", "n_ai": 0, "where": ""}],
 "dst_predictor": {"present": "effect_estimate|categories|group_comparison_only|none", "detail": ""},
 "other_effect_estimates": ["ACTH", "size", "age", "sex", "BMI", "DHEAS", "duration", "imaging"],
 "dta": {"present": "2x2_published|reconstructable|sens_spec_only|none", "index_test": "", "reference": "", "independent_reference": "yes|no|unclear", "thresholds": "", "n": 0},
 "crisis": {"events": null, "n": null},
 "yield": "A|B|C|D|E",
 "key_message": "one sentence: what this paper can contribute to the review"}
```
- Use `null` for numbers that are not reported, `[]` for empty lists, and `"none"` where a field asks for presence.
- Every poolable incidence row needs a verbatim quote (≤ 120 characters) and its location.
- Before you finish, run:
  `python3 /mnt/user-data/outputs/probe47/probe_check.py /mnt/user-data/outputs/probe47/probe/<id>.json`
  Fix every error it reports.
