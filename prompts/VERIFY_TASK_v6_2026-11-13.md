# Independent AI check of a pre-filled extraction — Postop AI MA — task file v6, 13 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx`. Extraction rules: `EXTRACT_TASK_v7_2026-11-13.md`; read it first, because the same rules apply to you. This file replaces VERIFY_TASK v5 (13 Nov 2026), which batch 4 used.

**Changes from v5 (13 Nov 2026, after CF's decisions of 14:56).** The rules now include the batch-4 rules R38–R45 and the light-pass rule R46, so you check those too. In particular:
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
3. **Look for omissions:** published outcome rows, effects or cohorts that the pre-fill missed. Also check the reverse: a study that should have been flagged "EXCLUDE AT EXTRACTION?" (R1b, R14, outside the review) and was not.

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
- **Rule questions:** raise one only when the rules (D1–D24, R1–R46) do not settle the situation. Name the rule you think comes closest.
- **Never** contact authors, and never edit the pre-fill file or the paper.
