# Independent AI check of a pre-filled extraction — Postop AI MA — task file v3, 8 Nov 2026

Form: `04_Extraction_form_v1.2.xlsx`. Extraction rules: `EXTRACT_TASK_v4_2026-11-08.md`; read it first, because the same rules apply to you. This file replaces VERIFY_TASK v2 (5 Nov 2026), which was used for batch 2.

**Changes from v2 (8 Nov 2026).** The rules now include the batch-2 rules R15–R25, so you check those too. In particular:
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
- **Rule questions:** raise one only when the rules (D1–D24, R1–R25) do not settle the situation. Name the rule you think comes closest.
- **Never** contact authors, and never edit the pre-fill file or the paper.
