# Light-pass extraction (class C/D) — Postop AI MA (PROSPERO CRD420261500083) — task file v2, 13 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx`. Coding rules: `EXTRACT_TASK_v6_2026-11-13.md` (D1–D24 and the batch rules R1–R37, with R3 as clarified on 13 Nov 2026). Read it completely first: every rule there applies here too, and only the scope is smaller.

This file replaces v1 (5 Nov 2026), which no batch used. Changes: the rules are those of task file v6; the section "Rules that matter most in a light pass" is new; PROMOTE is no longer expected to be rare.

## Why a light pass

The feasibility probe of 21 Oct 2026 read every Include and classed it by the data it can contribute (`feasibility_2026-10-21/`, report 12):

| Class | What the study has |
|---|---|
| C | Only non-poolable incidence and/or crisis or symptom counts |
| D | Only the perioperative steroid policy |

These studies feed the descriptive parts of the review:
- the policy map;
- the crisis and symptomatic-AI tables;
- the table of why incidence could not be pooled;
- the predictor-domain map;
- the study-characteristics table.

They do not feed the pooled analyses. CF chose tiered extraction on 21 Oct 2026 and confirmed it on 5 Nov 2026: one AI pass, automatic checks, and a human spot check, instead of the full two-pass workflow.

## What you extract

| Sheet | Light pass |
|---|---|
| 1_Study | all variables |
| 2_Cohort | all variables, including policy + policy_description, definition_level (when an AI definition is stated), the ten dom_* flags, pct_female, age, followup_months, eligibility_pending |
| 3_Incidence | every row the paper reports, coded exactly as in task file v6: definition_level only when met, pool and pool_reason |
| 7_Harms | every row: adrenal crisis, symptomatic AI, readmission for AI, replacement harm, other |
| 8_RoB | one Hoy suggestion per cohort ("Hoy+review items"); assessor = "Claude (suggestion)" |
| 4_Recovery, 5_Predictors, 6_DTA | **not filled** — see "Promote" below |
| 9_Author_contact | not filled (no author queries for class C/D) |

Give evidence (location + verbatim quote ≤ 120 characters) for every number and every key coded judgement (stratum, policy, definition_level, surgery_type, pool), exactly as in the full pre-fill.

## Rules that matter most in a light pass (new in v2)

Class C and D papers are mostly surgical series that mention adrenal insufficiency or steroids in a sentence or two. The rules below decide most of their coding. They are all in task file v6; this list only tells you where to look.
- **Policy.** The boundary cases of R4 and R19, and R26 for papers that do not describe their perioperative practice:
  - glucocorticoids mentioned only as treatment of patients with clinical AI → N, inferred, rev_policy_stated = no;
  - a statement that no patient received glucocorticoids → N;
  - "no patient needed replacement" alone → U.
- **Zero-event statements.** R8(xi), R15, R21, R22, R33, R34 and R35: when a whole-series statement may be split by stratum, which denominator to use, what timing to enter, and that a general "no serious complications" creates no crisis row.
- **Level 3.** R27: the row needs a record that every patient counted was still on replacement after POD7.
- **Strata.** R7 and R18 (benign non-adenoma lesions are NFA; a phaeochromocytoma with cortisol secretion is MACS), R30 (PA with cortisol co-secretion needs an abnormal DST), R31 (a CS cohort accepted on the diagnosis label alone says "diagnosis label only" in stratum_basis).
- **Mixed series.** R17 for UNASSIGNABLE parents and their stratum subsets; cohort_id is a fixed key (R24(iii)).
- **Study descriptors.** design (R3, with the clarification of 13 Nov 2026), centre (R12(i), R24(iv)), follow-up (R32).
- **Explanations must match the coding**, as in the full pre-fill.

## Promote instead of extracting

Write "PROMOTE: <what you found, with location>" in `issues` when the paper has any of the following:
- a 3_Incidence row that meets its definition and would be pool = yes;
- recovery data with a number of patients (median/mean time to recovery or to stopping replacement, a KM curve, % recovered at a time point);
- a published effect estimate (OR/HR/RR/MD with CI) or DST category counts for AI or recovery;
- an early-versus-later DTA comparison with an independent reference.

The probe of 21 Oct was read before the batch rules R15–R37 existed. Under R15, R21(vi), R26 and R34 a zero-event statement in a series without testing can now give a poolable level-3 row (batch 3 gained four such rows). So code every incidence row by the rules, and promote whenever a row comes out pool = yes; this will happen more often than was expected on 5 Nov. Fill 3_Incidence as usual even when you promote. The study then goes through the full workflow v2 (independent AI check, CF, targeted human check), and your JSON serves as its pre-fill.

## Flags (as in task file v6)
- "EXCLUDE AT EXTRACTION? …" in `issues`, for any of these:
  - no outcome and no postoperative steroid policy (R1b);
  - every stratum < 10 patients (R14);
  - outside the review.
- "OVERLAP: …", "SUPPLEMENT NEEDED: …", "REGISTRY ID: …".

## Output
- **File:** one JSON per study, `<rayyan_id>.json`, in the format of task file v6 ("Output").
- **Lists:** keep `recovery`, `predictors`, `dta` and `contact` as empty lists.
- **Validator:** run the validator named in your prompt. It knows the light-pass scope (`--light`), so empty sheets are not errors. Fix every ERROR it reports.
