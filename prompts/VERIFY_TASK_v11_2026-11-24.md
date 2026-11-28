# Independent AI check of a pre-filled extraction — Postop AI MA — task file v11, 24 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx`. Extraction rules: `EXTRACT_TASK_v13_2026-11-24.md`; read it first, because the same rules apply to you. This file replaces VERIFY_TASK v10 (24 Nov 2026), which batch 9 used (with task file v12).

**Changes from v10 (24 Nov 2026, after CF's decision of 12:40).** The rules now include the batch-9 rules R80–R83 and the light-pass rule R84 (task file v13), so you check those too. In particular:
- predictors: a conjunctive outcome (symptoms and a cortisol below a threshold) starts with "conjunctive:", and its pooling is judged under R38(a) as usual (R80(a)); the only unit that the paper uses for the same variable elsewhere, or the only conventional unit, is presumed with the fixed wording "unit presumed: <unit> (<source>)" or "unit presumed: <unit> (conventional)", pooling judged as usual, and "unit not reported" is only for a variable with no unit anywhere and no conventional unit (R80(b)); no row for patients still on glucocorticoid at discharge when they are the incidence row's patients under cover of unknown length (R80(c));
- harms: an AI event recorded as a complication, treated with glucocorticoid and not tested, gets a symptomatic_AI row with R52(b)'s fixed wording beside the incidence row, poolable when it is counted in a complete graded complication list; no crisis row from Clavien–Dindo grade IV alone (R81(a)); a positive harms count from a sentence that covers only some of the patients at risk, with no completeness statement for the others, is a minimum, pool = no, "definition not met — minimum: … (true count a–b)", and results reported only by group get no whole-series parent row (R81(b)); a crisis zero from a complication list that is not limited to the hospital stay is kept with "severity-restricted" when the Results qualify it by Clavien grade (R81(c));
- strata and exclusions: R14 does not apply to a reported cohort of ≥ 10 that is UNASSIGNABLE only for want of a DST when its labels and pathology put ≥ 80 % in one stratum (R82); MACS from printed DST values > 50 nmol/L in ≥ 80 % of the patients without overt CS, the paper's own label as the other reading (R84(a)); a persistence count is an outcome, so R1(b) does not apply (R84(b));
- overlaps: no OVERLAP flag for a same-unit report that the paper neither cites nor suggests shares patients; the shared unit (department or hospital), both periods and their sources go into the 1_Study notes (R83); R60(d)'s "no overlap expected" is only for reports that the paper itself mentions or suggests; the same-unit pairs of light-pass batch 7 are UNK or IND (R84(c));
- promotion: Goto_2023 (R84(d)): the recovery row of the 14 MACS patients (n_ai 14, 100 % at 3 months, R41(e)) and the three points that the full workflow settles (UN or S; the crisis zero under R63(a); the overlap with Inoue_2017);
- the fixed wordings listed at the start of the batch-9 section are present where the rules require them.

**Earlier changes (v10, from v9, 24 Nov 2026, after CF's decisions of 08:42 and 09:15).** The rules included the batch-8 rules R70–R78 and the light-pass rule R79 (task file v12; v11 had added the data-lock rule R69), which you check too. In particular:
- definition levels: under S, a level-3 row beside the test row when every test-positive patient was replaced beyond POD7 (R70(a)); in a UW cohort whose first withdrawal test may fall after POD7, a level-3 row, pool = no, with the fixed wording of R70(b); a CRH test is not level 1 (R70(c)); a figure may link a table column to a visit when the figure's values for the same patients agree with values calculated from the table and no figure value enters a field (R70(d));
- policy: U when only some named patients are stated not to have received glucocorticoids, nothing is said for ≥ 20 % of the patients and AI is only a timed-test count (R71); a fixed short course ending on or before POD3 is S (R79(b)); hydrocortisone for postoperative hypotension in a phaeochromocytoma series is the policy N, kept under R1(a), not excluded under R1(b) (R79(a));
- DST and counts: no DST category rows for groups formed by diagnosis (R72(a)); counts that only subtraction gives and a table contradicts stay blank, "internally inconsistent" (R72(b));
- groups: no cohort for a group defined by the absence of AI after surgery (R73(a)); R43(e) kept for an optional postoperative criterion when the paper states that its patients were diagnosed before surgery and no counted event depends on the criterion (R73(b));
- recovery: duration counts mixing planned cover and replacement for AI are recovery data only (R74(a)); inclusive lower bounds give a lower-bound % (R74(b)); drug subgroups as descriptive subgroup rows (R74(c)); n_ai blank when a narrated case contradicts a printed range (R74(d)); n_ai of an aetiological-subgroup cohort counted from those who stopped (R74(e)); the distribution-free bound for 100 % at T and its three conditions, with Su_2026 left blank (R74(f)); no subgroup recovery rows when every subgroup with recovery data is UNASSIGNABLE (R74(g));
- thresholds and descriptors: two cut-offs in one threshold band → the older method's cut-off (R75(a)); printed percentage over a disagreeing count (R75(b)); "diagnosis label only" for a claims-coded CS cohort (R75(c));
- parents and subsets: whole-series parent cohorts and their rows (R76(a)); arm subsets of a whole-trial zero, never added to the parent (R76(b));
- other: "severity-restricted" kept when only the Results qualify a zero (R77(a)); no row for a small investigator-chosen research subgroup with qualitative results (R77(b)); no OVERLAP flag for a report that the paper does not cite (R13, R24(v)); such same-centre pairs are UNK in the overlap matrix and decided at the lock rebuild (R77(c));
- strata and exclusions: R14 counts cohorts as the paper reports them after the ≥ 80 % labelling, with no patient of unknown stratum added to reach 10 (R79(c), R78(b)); R78's decisions under R14 (Kamenicky_2007 and Kobayashi_1993 excluded, Chulkov_2024 kept); region by country (Russia → Europe, R79(d));
- the fixed wordings listed at the start of the batch-8 section are present where the rules require them.

**Earlier changes (v9, from v8, 18 Nov 2026, after CF's decisions of 09:11 and 21:11).** The rules included the batch-7 rules R62–R67 and the light-pass rule R68, which you check too. In particular:
- policy: a test-defined whole-series count is U, not S, when the paper says nothing for the group on perioperative glucocorticoids, on treatment of the patients with AI or on the test deciding replacement (background sentences about other patients and cited reviews do not count) (R62(a), which narrows R55(a)); such a row is pool = no, with "poolable under the S (R55(a)), N or UW readings" in pool_reason;
- incidence: a positive status count at a visit after POD7 stays level 3 but is pool = no ("definition not met — status count at <time>: stops between POD8 and the count not excluded") unless the paper rules out stops between POD8 and the visit; its notes start "STATUS COUNT"; when the printed counts already show stops, R39(e)'s "true count k–n" (R62(b), which overrides R61(c));
- strata: bilateral tumours not called hyperplasia, with the side of surgery not stated, are out of the confirmed CS minimum but stay in the MACS numerator, while bilateral disease called hyperplasia is out of the numerator in both strata (R62(c)); the MACS pct_stratum is the non-suppressed DST share, not a stricter composite label (R65(a)); a lesion itself called hyperplasia in a series of bilateral lesions is out of the MACS numerator, hyperplasia next to an adenoma is not counted (R65(b));
- harms: no crisis zero by elimination from a list not stated to be complete (R63(a)); a zero statement that its own sentence ties to one subgroup gives no zero row for the other groups (R63(b));
- recovery: a death within the stated period does not block 100 % unless the patient is stated to have been on replacement at death (R64(a)); when a duration phrase can serve as the statement that all stopped (three conditions, R64(b)); R49(b)'s 100 % (every replaced patient stated, or shown under R64(b), to have stopped) up to the mean when follow-up is printed only as mean ± SD (R64(c)); n_ai from the subject of the paragraph (R64(d));
- predictors and subsets: symptom-defined predictor outcomes start with "clinically suspected, not biochemically confirmed:", not "composite:" (R66(a)); "no usable estimate" for effects printed as 1.00 (1.00–1.00) (R66(b)); subsets from comparison tables (R66(c)); no harms rows for indication subsets that are all UNASSIGNABLE (R66(d)); possible but unnamed ineligible patients do not make a subset eligibility-pending (R66(e)); "R9(v) applied to the exposure" (R66(f));
- overlap: Huang_2016 and He_2014 possibly overlap in part, both crisis rows pooled (R67); Tang_2011 and Li_2013 are one series, counted once (R68(a));
- the fixed wordings listed at the start of the batch-7 section are present where the rules require them.

**Earlier changes (v8, from v7, 17 Nov 2026, after CF's decision of 10:05).** The rules included the batch-6 rules R55–R60, the reworded R38(g) and the light-pass rule R61. In particular:
- policy: a whole-series count under a timed-test definition falls under the third case of R47(g), S inferred (R55(a)); a withdrawal test done in ≥ 80 % of the patients, or with a qualitative criterion, still makes UW (R55(b), (c)); a share of cover known only among the AI patients is U (R55(d)); R26(a) and R47(g) are read at paper level (R55(e)); advice in the Discussion followed by cases treated only after symptoms is not the practice (R55(f)); "N (R19(d)), stated for this subgroup" (R55(g)); a paper that never mentions glucocorticoids and only counts AI is U (R61(a));
- strata: named PBMAH/PPNAD in a mixed cohort with cortisol excess are ineligible and outside the CS or MACS numerator (R56(a)); a subset cohort for the rest of a cohort made UNASSIGNABLE by one subgroup (R56(b)); "diagnosis label only" when a statement of Cushing features covers only part of the cohort and its distribution-free bound cannot confirm ≥ 80 % (R56(c)); "adult" wording and derived ages (R56(g));
- incidence: no level-3 row from a printed AI duration alone (R57(a)); a count is level 3 only when linked to the failed POD7 test or to replacement after POD7 (R57(b)); tests later than 3 months are recovery data (R57(d)); whole-series AI counts of a mixed series that is < 80 % eligible because the other patients had no adrenal surgery (pituitary or ectopic tumour surgery), printed only for the whole series, go into the cohort notes with no row (R57(e)); POD1–3 cortisol under ongoing cover is "definition not met" (R57(f));
- recovery: n_ai of subgroup means linked to those who stopped (R58(a)); computed medians only in notes (R58(c)); subgroup rows by type of AI (R58(d)); the distribution-free bound (R58(e)); the combined parent mean and SD of surgery-type subsets (R58(f)); maximum follow-up (R58(g)); follow-up when both a schedule and an actual follow-up are printed (R58(h)); "SUBSET COMPOSITION UNKNOWN" (R58(j));
- predictors and DTA: recovery HRs as printed, with the fixed wording at the end of comparison (R38(g), R59(a)); parallel models (R59(b)); "data-driven cut-off" in the notes of ROC-chosen 6_DTA rows (R59(c));
- harms: an undefined statement of no adrenocortical insufficiency covering the whole cohort and the whole observation period gives adrenal_crisis 0/n (R60(a)); statements limited to a period or to some symptoms do not (R60(b)); "severity-restricted" replacement-harm zeros (R60(c)); "no overlap expected" stays an OVERLAP issue (R60(d));
- author queries: there are none any more (CF, 17 Nov 2026). A pre-fill without a 9_Author_contact draft is correct. Do not suggest a query; an open question belongs in notes, as a sentence beginning "open question (authors not asked):" after any marker that opens the notes. A study queried on 5 Nov 2026 without a reply has "AUTHOR QUERY PENDING: e-mail N — …" in issues and the query named in the row's notes; the query is not copied into 9_Author_contact;
- the fixed wordings listed at the start of the batch-6 section are present where the rules require them.

**Earlier changes (v7, from v6, 14 Nov 2026, after CF's decisions of 13:56).** The rules included the batch-5 rules R47–R53 and the light-pass rule R54. In particular:
- policy: a rule by diagnosis is a stated policy, and the groups outside it are N, with "N, implied by the stated by-diagnosis rule (R19(d))" in policy_description (R47(e)); a protocol that the paper only cites does not set its code (R47(b)); "until the ACTH test normalised" is UW (R47(c)); the boundary between U, N and S for papers that say little (R47(g));
- incidence timing: "timing not reported" for a level-2 row without a test day (R48(a)); the upper end of a window inside one timing group, and timing_days blank for a window across a boundary (R48(b), (c)); no derived level-3 "minimum" rows (R48(f));
- recovery: n_ai is the number replaced and followed whenever the statistic is linked to a known number (R49(a)); R16(iv) only up to the printed end of follow-up (R49(b)); "INCONSISTENT COUNT" for contradictory recovery values (R49(c)); no placeholder recovery rows (R49(g));
- predictors: unadjusted and adjusted final estimates are pooled separately (R50(a)); "unit not reported" or "coding assumed from the label" for binary factors (R50(b)); "data-driven cut-off" first for ROC-chosen categories (R50(d));
- strata and harms: "diagnosis label only" for every label-only CS cohort (R51(c)); subsets by indication are R17(i), by surgery type R45(e) (R51(d), (g)); "steroid withdrawal syndrome" is symptomatic AI (R52(a)); the R40(e) marker for every clinically recognised and treated event without a diagnostic test (R52(b)); no crisis zero by elimination after an admission of unknown severity (R52(c));
- author contact: rows of 9_Author_contact for queries already sent come from the sending log: give them status CANNOT with the note "not checkable from the paper" (R53(c));
- crisis labels (R54): events whose description contradicts the label "crisis" are other (R54(a)); one count of "crisis or shock" is an upper bound, pool = no (R54(c)); an undefined crisis in a phaeochromocytoma series keeps its label (R54(d));
- a treatment trial selected on established postoperative AI, with unilateral surgery not stated and no poolable row, should be flagged "EXCLUDE AT EXTRACTION?" (R51(f));
- the fixed wordings listed at the start of the batch-5 section (including those of R54) are present where the rules require them.

**Earlier changes (v6, from v5, 13 Nov 2026, after CF's decisions of 14:56).** The rules included the batch-4 rules R38–R45 and the light-pass rule R46. In particular:
- a predictor row with a composite outcome is pooled when it meets the row conditions, with the outcome starting "composite:" (R38(a)); dom_imaging is yes only for imaging volumetry (R38(h));
- persistence at a fixed time under universal cover is recovery data, not an incidence row (R39(c)); a zero status count at a fixed time is level 3 only if replacement between POD8 and that time is excluded (R39(d));
- each event is entered once, under the paper's label (R40(a)); a single narrated case gives no poolable symptomatic-AI row (R40(c)); a post-phaeochromocytoma shock treated without glucocorticoid is not a crisis (R46(a));
- the fixed marker words listed at the start of the batch-4 section are present where the rules require them;
- planned preventive cover for a clinician-selected 20–80 % is U (R42(e)); n_total is at least the sum of the top-level cohorts (R44(a)); operations before 1990 are open (R44(c)).

For a promoted study the pre-fill started from a light-pass JSON; check it exactly like any other pre-fill.

**Earlier changes (v5, from v4, 13 Nov 2026).** R3 (design) was clarified, so you check it too: a retrospective analysis of a prospective registry or cohort is Retrospective cohort when the authors describe the analysis as retrospective; Prospective cohort is only for a study that was itself run to a prospective protocol.

**Earlier changes (v4, from v3, 11 Nov 2026).** The rules included the batch-3 rules R26–R37. In particular:
- a level-3 row needs a record that every patient counted was still on replacement after POD7; a median or IQR alone is not enough (R27);
- policy is N (inferred, rev_policy_stated = no), not U, when glucocorticoids are mentioned only as treatment of clinical AI (R26(a)); "no patient needed replacement" alone stays U (R26(c));
- no incidence rows at cut-offs that the paper uses only for other studies (R29);
- PA co-secretion needs an abnormal DST (R30); "overt" Cushing defined only biochemically is UNASSIGNABLE, while a CS diagnosis with no subclinical category and no contrary evidence is CS, with "diagnosis label only" in stratum_basis (R31);
- with a partial perioperative long-acting glucocorticoid, whole-cohort POD1–3 cortisol rows are pool = no; exact counts of the unexposed patients are judged as usual (R37(i)).

**Earlier changes (v3, from v2, 8 Nov 2026).** The rules included the batch-2 rules R15–R25. In particular:
- cohort_id is a fixed key (R24(iii)): never rename one; report a stratum change in stratum, pct_stratum and stratum_basis only;
- benign non-adenoma lesions are NFA and stay in the denominators (R18(c));
- whole-series zero statements may be split by stratum (R15);
- rows from exact arithmetic on printed counts are reported rows (R16), not DELETE.

**Earlier changes (v2, from v1).** The rules now include the batch-1 rules R1–R14 and the "explanations must match the coding" rule, so you also check those (step 2). Author replies quoted in your prompt are a source, as for the pre-fill.

You are the second, independent reader. A first AI pre-filled `<rayyan_id>.json`. Your job is to find its errors and omissions, not to agree with it. A targeted human check and CF's arbitration follow, so state exactly what you saw and where.

## Order of work (to avoid anchoring)
1. **Read the paper first, without opening the pre-fill.** Write down independently, with location and verbatim quote:
   - the cohorts, with their n and stratum;
   - the prophylaxis policy;
   - every AI definition, with its numerator, denominator, threshold, unit and timing;
   - recovery medians/IQR;
   - DTA counts;
   - adrenal crisis counts.

   These go into `independent_key_values`.
2. **Then open the pre-fill** and check every row and every value against the paper and your step-1 list. Check how the rules were applied too:
   - definition_level, pool and pool_reason (category first), parent_cohort_id, surgery_type, design, SEX direction, value_source;
   - the eligible share and stratum rules (R7), the policy boundary cases (R4) and the incidence special cases (R8);
   - whether every explanation (stratum_basis, policy_description, pool_reason, notes) states the coding that was finally applied. A stale sentence is a FIXED item for the notes or stratum_basis.
3. **Look for omissions:** published outcome rows, effects or cohorts that the pre-fill missed. Also check the reverse: a study that should have been flagged "EXCLUDE AT EXTRACTION?" (R1b, R14, R51(f), outside the review) and was not.

## What to report — one JSON file per study: `<rayyan_id>_check.json`
```
{
 "rayyan_id": "...",
 "independent_key_values": [ {"sheet": "...", "cohort": "...", "variable": "...", "value": "...", "location": "...", "quote": "≤ 120 characters"} ],
 "rows": [ {"sheet": "3_Incidence", "index": 0, "row_key": "<cohort_id> | <row label>",
            "status": "OK | FIXED | DELETE | CANNOT",
            "changes": [ {"variable": "...", "old": "...", "new": "...", "location": "...", "quote": "..."} ],
            "note": "why (one or two sentences)"} ],
 "added_rows": [ {"sheet": "...", "record": { exact variables of that sheet }, "evidence": [ {"variable": "...", "value": "...", "location": "...", "quote": "..."} ] } ],
 "rule_questions": [ "a situation the rules do not settle, with your suggested coding" ],
 "issue_replies": [ {"index": 0, "view": "agree | disagree | partly", "note": "..."} ]
}
```
- `index` = position of the row in the pre-fill list for that sheet (0-based). Report EVERY pre-filled row once, with status OK if nothing is wrong.
- **Statuses:**
  - FIXED = you give the correct value(s) in `changes`, each with location and quote.
  - DELETE = the row is not reported by the paper (inferred, reconstructed or duplicated).
  - CANNOT = you could not find support for a value in the paper; say which value.
  - A row that is reported but does not meet a definition is NOT DELETE: correct definition_level / pool / pool_reason instead (D1).
- **Numbers from figures:** say so in the note. Do not "correct" a text or table value from a figure; report the discrepancy.
- **Predictor rows:** do not add any without an effect estimate (D11).
- **Quote checks:** if a pre-fill quote is not in the paper, or its location is wrong, report it in the row's note with the correct quote and location.
- **Rule questions:** raise one only when the rules (D1–D24, R1–R84) do not settle the situation. Name the rule you think comes closest.
- **Never** contact authors, and never edit the pre-fill file or the paper.
