# Task C2/C3 — R70(a) and R70(b) at the lock rebuild (read COMMON.md first)
Candidates: `scan/C2_R70a_S_test_duration.txt` (8 cohorts coded S with a test row, no clinical_replacement row, and a duration in their
texts) and `scan/C3_R70b_UW_late_test.txt` (23 cohorts coded UW whose test row may be timed after POD7, no clinical_replacement row).
Each block ends with ">> " and the cohort's incidence rows. Output: `/mnt/user-data/outputs/lock2_1125/review/C23.json`.
Rules to read in task file v13: R70 (all), R27, R19 (a), R21, R57 (b), D1, D2, R39 (c), R62 (b), R74 (a), R36, R53(e).
- R70(a): under S, when the paper records replacement beyond POD7 for EVERY test-positive patient (a minimum duration, or a range, of
  more than 7 days), add a clinical_replacement level-3 row beside the test row in each cohort (timing I, timing_days blank); the notes
  say the row has the same patients as the test row and the two are not to be added; pooling by the row's own conditions.
- R70(b): in a UW cohort whose first withdrawal test may fall after POD7, add the level-3 row (clinical_replacement, timing I) whenever
  R27's record holds for every patient counted; pool = no, pool_reason starting with any unconditional category, then "definition not met
  — hydrocortisone was universal by protocol until the first test at <timing>, so cover may have continued beyond POD7 (R19(a))" (adapt
  the drug and the timing to the paper, keep the rest verbatim).
Read the paper for every cohort where a row may be added (paths in scan/paper_paths.json) and give evidence for every number. Model the
new rows on the existing 3_Incidence rows of the same final (row_id pattern, column set, fixed wordings) and on Mitchell_2009's rows
(search all_rows.json). Expect many no_change: the test is not the withdrawal test that ends universal cover; the patients counted are
not all replaced beyond POD7; the duration refers to recovery after a positive test (persistence data, R39(c), R74(a)); the cohort's
replacement is already recorded as recovery data; etc. Say which in each reason.
