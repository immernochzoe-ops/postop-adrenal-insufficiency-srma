# Task OV — overlap decisions (R69) for the lock rebuild (read COMMON.md first; its input list and evidence rules apply)
The data lock of 20–21 Nov 2026 decided every pair then known (rule R69; CF 21 Nov 2026, 11:21, "按建议"). The rebuild adds 52 studies
(update search, calibration batch, audit extension, cited studies; batches 8–10 and light-pass batches 6–8). A script listed the pairs
that now need a decision: `/mnt/user-data/outputs/lock2_1125/scan/overlap_need_decision.json` (26 pairs: both reports extracted, no
decision in the matrix, and at least one outcome type pooled in both in a compatible stratum; each with the shared rows, the strata and
the extraction-time flags with CF's accepted suggestion). Output: `/mnt/user-data/outputs/lock2_1125/review/OV.json`.

Read: rule R69 in task file v13 (all of it) and R13, R67, R83; the 20 Nov specification
`/mnt/user-data/outputs/datalock_1120/scripts/overlap_spec_1120.py` (format of SETS, PGROUPS and PAIRS, and the existing sets OV01–OV34 and
groups OVP01–OVP21 — a new pair may belong to an existing set or group of the same centre and outcome: then extend it instead of making a
new one). Facts per study: the 1_Study row (centre, recruitment_years, n_total, notes) and the cohort rows in all_rows.json.

For each of the 26 pairs give: code (IND, UNK, SUB, SAME or PARTIAL), the R69 point, and for each shared pooled outcome type its handling:
'disjoint' (IND: different periods or patients), 'na' (nothing pooled in main for one side), 'set:<id>' (count once; R69(d)–(e)), or
'pgroup:<id>' (possible partial overlap, both pooled, one left out in S-OV2; R69(f)). Reasons in English and Chinese (one sentence each,
with the hospitals/units and periods).
- Pairs whose flags already carry CF's accepted "IND (R69(b)/(c), confirmed at the lock rebuild)" or "not an overlap candidate (only named
  as a coding precedent)": confirm from the 1_Study rows that the hospitals or periods differ and code IND (R69(b) or (c)); read the papers
  only if the 1_Study rows leave doubt.
- Pairs flagged R13(i) (the paper states the overlap) or R13(ii)/UNK with a shared pooled outcome — at least Lee_2026 × Ahn_2021,
  Ahn_2021 × Kim_2016, Kahramangil_2022 × Mitchell_2009, Chulkov_2025 × Chulkov_2024, Hunt_1975 × Silen_1966, Ibrahimli_2026 × Akkus_2026 —
  read the two papers' methods (centre, department, recruitment period, inclusion, patient numbers, statements about earlier reports;
  paths: scan/paper_paths.json, and Lee_2026 `/mnt/user-data/uploads/Adr Meta/Postop AI MA/fulltext/Papers/660557761.pdf`, Ahn_2021
  `…/fulltext/Calibration_batch_2026-11-22/K11_660558643.pdf`, Mitchell_2009 `…/fulltext/Calibration_batch_2026-11-22/K05_660559841.pdf`,
  Chulkov_2025 `…/fulltext/Papers/660567599.pdf`, Hunt_1975 `…/fulltext/Papers/660561889.pdf`, Ibrahimli_2026 `…/fulltext/Papers/660557919.pdf`,
  Chulkov_2024 `…/searches/update_2026-11-20/fulltext/F013_C0496.pdf`, Silen_1966 `…/F045_C1283.pdf`, Akkus_2026 `…/F096_U0144.pdf`) and
  decide by R69(d)–(f), with evidence. For a set, give members and roles by R69(e) (main, alt, out) with filters (cohorts or rows of the
  study's final) where only some rows are in the set; for a group, the report(s) left out in S-OV2 by R69(f).
Output JSON: {"task": "OV", "reviewer_notes": "...", "pairs": [{"a", "b", "code", "rule", "types": {<outcome>: <handling>}, "why_en",
"why_zh", "paper_checked", "evidence": [...]}], "new_sets": [<dicts in the SETS format, ids OV35, OV36, …>], "extend_sets": [{"set": "OVxx",
"add_members": [...], "why_en", "why_zh"}], "new_pgroups": [<PGROUPS format, ids OVP22, …>], "extend_pgroups": [...]}. Final reply: one
line per pair (a × b: code, handling, one-line why), at most 400 words.
