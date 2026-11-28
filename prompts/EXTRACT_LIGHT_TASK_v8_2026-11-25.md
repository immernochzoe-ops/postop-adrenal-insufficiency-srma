# Light-pass extraction (class C/D) — Postop AI MA (PROSPERO CRD420261500083) — task file v8, 25 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx`. Coding rules: `EXTRACT_TASK_v13_2026-11-24.md` (D1–D24 and the batch rules R1–R84). Read it completely first: every rule there applies here too, and only the scope is smaller.

This file replaces v7 (24 Nov 2026), which light-pass batch 7 used (with task file v12). Changes in v8: the rules are those of task file v13 (the batch-9 rules R80–R83 and the light-pass rule R84, CF 24 Nov 2026); the list of rules that matter most adds R80(c), R81(a)–(c), R82, R83 and R84(a)–(b), with one line on writing when a course ends (R79(b)); R83 is also cited under Flags and R84(d) under Promote. Changes in v7 (from v6, 18 Nov 2026, which light-pass batches 5 and 6 used, with task files v10 and v11): the rules are those of task file v12 (the data-lock rule R69, the batch-8 rules R70–R78 and the light-pass rule R79, CF 20 and 24 Nov 2026); the list of rules that matter most adds R71, R73(a), R75(c), R77(a) and R79(a)–(d), and R79(f) is cited under Promote. Changes in v6 (from v5, 17 Nov 2026, which light-pass batch 4 used): the rules are those of task file v10 (batch-7 rules R62–R67 and the light-pass rule R68, CF 18 Nov 2026); the list of rules that matter most adds R62, R63 and R64(b), and R68 is cited under Promote and in the language note. (v5 had added R55, R56, R57, R60 and R61; v4 added R47, R48, R51, R52 and R54; v3 added R39, R40, R46 and the "CHECK:" tag to v2; v2 replaced v1 of 5 Nov 2026, which no batch used.)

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
| 3_Incidence | every row the paper reports, coded exactly as in task file v13: definition_level only when met, pool and pool_reason |
| 7_Harms | every row: adrenal crisis, symptomatic AI, readmission for AI, replacement harm, other |
| 8_RoB | one Hoy suggestion per cohort ("Hoy+review items"); assessor = "Claude (suggestion)" |
| 4_Recovery, 5_Predictors, 6_DTA | **not filled** — see "Promote" below |
| 9_Author_contact | not filled (no author queries; CF, 17 Nov 2026) |

Give evidence (location + verbatim quote ≤ 120 characters) for every number and every key coded judgement (stratum, policy, definition_level, surgery_type, pool), exactly as in the full pre-fill.

## Rules that matter most in a light pass (new in v2)

Class C and D papers are mostly surgical series that mention adrenal insufficiency or steroids in a sentence or two. The rules below decide most of their coding. They are all in task file v13; this list only tells you where to look.
- **Policy.** The boundary cases of R4 and R19, and R26 for papers that do not describe their perioperative practice:
  - glucocorticoids mentioned only as treatment of patients with clinical AI → N, inferred, rev_policy_stated = no, for every cohort of the paper (R55(e), new in v5);
  - glucocorticoids never mentioned, and postoperative AI only reported as a complication or a count → U, with N (inferred) as the other reading in policy_description (R61(a), new in v5);
  - a count from a timed test done in every patient, with nothing for the group on perioperative glucocorticoids, on treatment of the patients with AI or on the test deciding replacement (background sentences about other patients and cited reviews do not count) → U, not S (R62(a), new in v6; it narrows R55(a)); the row is pool = no, with "poolable under the S (R55(a)), N or UW readings" in pool_reason;
  - only some named patients stated not to have received glucocorticoids, nothing said for the others (≥ 20 % of the cohort), AI only a timed-test count and treatment of the patients with AI not stated → U, with the N reading in policy_description; N when the patients not described are < 20 % (R71, new in v7);
  - in a phaeochromocytoma series, hydrocortisone (or "hormone supplementation") given only for postoperative hypotension, with no outcome data → policy only (R1(a)), N inferred, no harms row (R79(a), new in v7);
  - a fixed perioperative short course for everyone that is written to end on or before POD3, with no glucocorticoid described after it and no sign of continued replacement → S (R79(b), new in v7, an extension of R4(i)); a longer course or one of unstated length → UN or U as before;
  - when you code UN or U for a course of glucocorticoid, write in policy_description when the course is written to end (the day, or "end not stated"), so that R79(b) can be checked (new in v8: light-pass batch 6 left Balci_2015 UN, and the human check changed it to S, CF 25 Nov 2026);
  - a statement that no patient received glucocorticoids → N;
  - "no patient needed replacement" alone → U;
  - a rule by diagnosis is a stated policy, and the groups outside it are N, with "N, implied by the stated by-diagnosis rule (R19(d))" in policy_description (R47(e)); a protocol that the paper only cites does not set its code (R47(b)); the boundary between U, N and S is R47(g) (new in v4).
- **Zero-event statements.** R8(xi), R15, R21, R22, R33, R34 and R35: when a whole-series statement may be split by stratum, which denominator to use, what timing to enter, and that a general "no serious complications" creates no crisis row.
- **Level 3.** R27: the row needs a record that every patient counted was still on replacement after POD7.
- **Strata.** R7 and R18 (benign non-adenoma lesions are NFA; a phaeochromocytoma with cortisol secretion is MACS), R30 (PA with cortisol co-secretion needs an abnormal DST), R31 (a CS cohort accepted on the diagnosis label alone says "diagnosis label only" in stratum_basis).
- **MACS from printed DST values (new in v8).** R84(a): when the printed post-dexamethasone cortisols (or a distribution-free bound) show that ≥ 80 % of the patients are > 50 nmol/L (1.8 µg/dL) and there is no overt CS, code MACS, even when the paper calls them normal by an older, wider limit (< 138 nmol/L); write the paper's own label (e.g. NFA) in stratum_basis as the other reading. The paper's own criterion decides the stratum only when no values are printed (R43(b)).
- **R14 and R1(b) (new in v8).** R82: a reported cohort of ≥ 10 patients whose labels and pathology put ≥ 80 % in one stratum is not "a stratum < 10", even when D9 makes it UNASSIGNABLE for want of a DST: code it UNASSIGNABLE (pct_stratum blank) and say in the cohort notes why R14 does not apply (an extension of R79(c)). R84(b): a persistence count (e.g. "definitive hypocortisolism" 0/n) is a recovery-type outcome (R49(g)), so R1(b) does not apply, even when the count gives no n_ai and makes no row; it goes in the cohort notes.
- **Mixed series.** R17 for UNASSIGNABLE parents and their stratum subsets; cohort_id is a fixed key (R24(iii)).
- **Strata and exclusion (new in v7).** R14 counts cohorts after the ≥ 80 % labelling: a cohort labelled by the ≥ 80 % rule with ≥ 10 patients, as the paper reports it, is not a stratum < 10 (R79(c)), and a patient of unknown stratum is not added to a group to reach 10 (R78(b)); no cohort for a group whose diagnostic criteria include "no AI after surgery" (R73(a)); a claims-coded CS cohort whose authors say subclinical and overt CS "could not be differentiated", with no named subclinical group, is CS with "diagnosis label only" (R75(c)).
- **Severity-restricted zeros (new in v7).** R77(a): write "severity-restricted" (R40(d)) also when the Results qualify a crisis zero ("no severe adrenal crises") and only the Conclusions do not.
- **Study descriptors.** design (R3, with the clarification of 13 Nov 2026), centre (R12(i), R24(iv)), surgery type (R53(a), (b)), follow-up (R32, R49(e), R53(d)), region by country, not by city: Russia → Europe (R79(d), new in v7).
- **Crisis and symptom rows (new in v3).** R37(iii), R40 and R46: each event once, under the paper's label; a post-phaeochromocytoma shock treated with pressors, fluids or transfusion and no glucocorticoid is "other", not a crisis; intravenous glucocorticoid without hypotension or shock, not called a crisis, is symptomatic AI only; a single narrated case gives no poolable symptomatic-AI row.
- **Untested AI events, minimum counts and severity (new in v8).** R81(a): an AI event that the paper records as a complication, treated with glucocorticoid and not tested, gets — besides the incidence row (definition not met) — a 7_Harms symptomatic_AI row whose definition starts "clinically suspected, not biochemically confirmed:" (R52(b)); counted in a complete, graded complication table it is not a narrated case and is pooled under the usual row conditions (R40(c)); Clavien–Dindo grade IV alone does not meet the crisis definition: no crisis row and no crisis zero by elimination unless the paper calls the event a crisis or records hypotension or shock treated with intravenous glucocorticoid. R81(b): when the sentence that reports the events covers only some of the patients at risk and nothing is said for the others, a positive harms count is a minimum: enter the printed count, pool = no, "definition not met — minimum: … (true count a–b)", with the bounds in notes; results reported only by group get no whole-series parent row (R76(a)). R81(c): "severity-restricted" (R40(d)) also when a crisis zero rests on a complication list read as covering the follow-up and the Results qualify it as perioperative and by Clavien grade.
- **Patients still on glucocorticoid at discharge (new in v8).** R80(c): in a cohort with routine cover of unknown length (U), a count of patients still on glucocorticoid at discharge who are the patients of an incidence row gets no separate row; it goes in notes only (persistence data taken during cover, R39(c), R74(a)).
- **Crisis labels (new in v4).** R52 and R54: a "crisis" whose described events contradict the label (fever, gastrointestinal upset) is other; one count of "crisis or shock" is an upper bound for crisis (pool = no); an undefined crisis in a phaeochromocytoma series keeps its label, stays pool = yes and gets a "CHECK:" tag; "steroid withdrawal syndrome" is symptomatic AI; an event recognised clinically and treated with glucocorticoid, with no diagnostic test, is symptomatic_AI with the definition starting "clinically suspected, not biochemically confirmed:" (R52(b), R54(b)); no crisis zero by elimination after an admission of unknown severity.
- **Incidence timing and counts (new in v4).** R48: "timing not reported" for a level-2 row without a test day; the upper end of a window inside one timing group, and timing_days blank for a window across a boundary; no derived level-3 "minimum" rows; a subgroup of < 10 within a stratum gets no cohort.
- **Strata (new in v4).** R51: bilateral series with > 20 % named hyperplasia are "PBMAH/PPNAD – describe only"; "diagnosis label only" for every label-only CS cohort; subsets by indication follow R17(i), by surgery type R45(e).
- **Strata and eligibility (new in v5).** R56: named PBMAH/PPNAD in a mixed cohort with cortisol excess are ineligible and outside the CS or MACS numerator (pct_stratum = the confirmed minimum); "diagnosis label only" when a statement of Cushing features covers only part of the cohort and its distribution-free bound cannot confirm ≥ 80 % (R56(c)); "adult": write it only when the paper says it, or "treated as an adult department under R51(b)".
- **Incidence and harms (new in v5).** R57: no level-3 row from a printed AI duration alone; a test later than 3 months after surgery is recovery data, not an incidence row: put it in the cohort notes (4_Recovery is not filled in the light pass), and write PROMOTE when it gives recovery data with a number of patients; POD1–3 cortisol drawn under ongoing hydrocortisone cover is "definition not met". R60: an undefined statement of "no adrenocortical insufficiency" covering the whole cohort and period gives adrenal_crisis 0/n (pool by the row conditions); a statement limited to one period or to a few symptoms gives no crisis row; "severity-restricted" for a severity-limited zero of replacement harms; "no overlap expected (disjoint periods: …)" stays an OVERLAP issue.
- **Status counts and zero rows (new in v6).** R62(b): the number still on replacement at a visit after POD7 stays level 3 but is pool = no ("definition not met — status count at <time>: stops between POD8 and the count not excluded") unless the paper rules out stops between POD8 and the visit; notes start "STATUS COUNT". A status count that is pool = no under this rule is therefore no longer a reason to write PROMOTE (R61(c)'s Thompson_2021 counts are pool = no); one that the paper makes poolable still is. R63: no crisis zero by elimination from a list of complications that is not stated to be complete ("included", "such as"); a list that covers only the hospital stay does not support a crisis zero when glucocorticoids were tapered after discharge; and a zero statement that its own sentence ties to one subgroup gives no zero row for the other groups. R62(c): in a cohort with cortisol excess, bilateral tumours not called hyperplasia, with the side of surgery not stated, are out of the confirmed CS minimum but stay in the MACS numerator; bilateral disease called hyperplasia is out of the numerator in both strata (R43(d), R56(a)).
- **Recovery data for PROMOTE (new in v6).** R64(b): a duration phrase ("discontinued in 3–6 weeks in all patients") counts as the statement that every replaced patient stopped only when it refers to the whole replaced group, all stopped (stated, or every patient followed beyond the upper end of the range, or a test done in all patients at the last follow-up that can only be done after replacement has stopped), and no replaced patient died, was lost or was still on replacement. Write PROMOTE when that gives recovery data with a number of patients.
- **Persistence and fixed-time counts (new in v3).** R39(c) and (d): under universal cover, "still on replacement at 2 months" is recovery data, not an incidence row; a zero status count at a fixed time is level 3 only if replacement between POD8 and that time is excluded.
- **Explanations must match the coding**, as in the full pre-fill.

## Promote instead of extracting

R61(c) (new in v5) lists the studies promoted and excluded in light-pass batch 3, R68(c) (new in v6) those of light-pass batch 4, with the one PROMOTE tag that was not followed (Guo_2020), R79(f) (new in v7) those of light-pass batch 6 (Tian_2021, Yildirim_2021, Li_2022 and Liu_2026 promoted; Lin_2021 not promoted; Bernini_2003 excluded), and R84(d) (new in v8) the one of light-pass batch 7 (Goto_2023 promoted for its recovery data; none excluded; under R84(b), Billmann_2021b was kept without PROMOTE: its persistence count is an outcome, but promotion would add no poolable data, R54(f)); the criteria below are unchanged.

R54(f) (new in v4) adds two points from light-pass batch 2 to the criteria below: write PROMOTE also when a rule may give the study a poolable row (Sun_NA, R19(a)); do not write it when promotion would add no poolable data (recovery only after operations outside the protocol; "all off replacement" with no time point; only a description of when tests were done; an abstract with a median but no number of patients).

Write "PROMOTE: <what you found, with location>" in `issues` when the paper has any of the following:
- a 3_Incidence row that meets its definition and would be pool = yes;
- recovery data with a number of patients (median/mean time to recovery or to stopping replacement, a KM curve, % recovered at a time point);
- a published effect estimate (OR/HR/RR/MD with CI) or DST category counts for AI or recovery;
- an early-versus-later DTA comparison with an independent reference.

The probe of 21 Oct was read before the batch rules R15–R37 existed. Under R15, R21(vi), R26 and R34 a zero-event statement in a series without testing can now give a poolable level-3 row (batch 3 gained four such rows). So code every incidence row by the rules, and promote whenever a row comes out pool = yes; this will happen more often than was expected on 5 Nov. Fill 3_Incidence as usual even when you promote. The study then goes through the full workflow v2 (independent AI check, CF, targeted human check), and your JSON serves as its pre-fill.

## Flags (as in task file v13)
- "EXCLUDE AT EXTRACTION? …" in `issues`, for any of these:
  - no outcome and no postoperative steroid policy (R1b);
  - every stratum < 10 patients (R14, R45(a));
  - a treatment trial selected on established postoperative AI, with unilateral surgery not stated and no poolable row (R51(f));
  - outside the review.
- "OVERLAP: …" (R83, new in v8: when the paper neither cites the other report nor suggests that patients are shared, write no OVERLAP flag, also for the same-unit pairs that your prompt lists; write the shared unit, both periods and their sources in the 1_Study notes instead — the pair still reaches the overlap sheet of the batch and is decided under R69 at the lock rebuild), "SUPPLEMENT NEEDED: …", "REGISTRY ID: …", and "LANGUAGE: <language> full text" when the paper is not in the language of its list tag (as task file v13; light-pass batches so far had Russian, Japanese, Basque, Polish and Dutch papers tagged "en": R46(i), R54(e), R61(b), R68(b)).
- **"CHECK: <sheet>[<index>] <why>"** (new in v3), one issue per row, when you want a human to look at a row against the paper: a coding that depends on one sentence, a count by elimination you are unsure of, a label that may not fit the protocol definition (e.g. "CHECK: 7_Harms[0] the paper calls it a crisis but describes pressors and transfusion only"). <sheet> is the form sheet name and <index> the 0-based position of the row in that sheet's list. Every CHECK row goes into the human spot check. Use it for real doubts, not as a routine.

## Output
- **File:** one JSON per study, `<rayyan_id>.json`, in the format of task file v13 ("Output").
- **Lists:** keep `recovery`, `predictors`, `dta` and `contact` as empty lists.
- **Validator:** run the validator named in your prompt. It knows the light-pass scope (`--light`), so empty sheets are not errors. Fix every ERROR it reports.
