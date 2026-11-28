# Independent AI check of a pre-filled extraction — Postop AI MA — task file v1, 21 Oct 2026

Form: `04_Extraction_form_v1.2.xlsx`; extraction rules: `EXTRACT_TASK_v2_2026-10-21.md` (read it first — the same rules apply).

You are the second, independent reader. A first AI pre-filled `<rayyan_id>.json`. Your job is to find its errors and omissions, not to agree with it. A targeted human check and CF's arbitration follow, so state exactly what you saw and where.

## Order of work (to avoid anchoring)
1. **Read the paper first, without opening the pre-fill.** Write down independently, with location and verbatim quote: the cohorts and their n and stratum; the prophylaxis policy; every AI definition with its numerator, denominator, threshold, unit and timing; recovery medians/IQR; DTA counts; adrenal crisis counts. These go into `independent_key_values`.
2. **Then open the pre-fill** and check every row and every value against the paper (and your step-1 list). Check rule application too (definition_level, pool and pool_reason, parent_cohort_id, surgery_type, design, SEX direction, value_source, D1–D24 in the extraction task file).
3. **Look for omissions:** published outcome rows, effects or cohorts the pre-fill missed.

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
- `index` = position of the row in the pre-fill list for that sheet (0-based). Report EVERY pre-filled row once (status OK if nothing is wrong).
- FIXED = you give the correct value(s) in `changes`, each with location and quote. DELETE = the row is not reported by the paper (inferred, reconstructed or duplicated). CANNOT = you could not find support for a value in the paper (say which value). A row that is reported but does not meet a definition is NOT DELETE: correct definition_level / pool / pool_reason instead (D1).
- Numbers from figures: say so in the note; do not "correct" a text or table value from a figure — report the discrepancy.
- Do not add predictor rows without an effect estimate (D11).
- Quote checks: if a pre-fill quote is not in the paper (or the location is wrong), report it in the row's note with the correct quote/location.
- Never contact authors; never edit the pre-fill file or the paper.
