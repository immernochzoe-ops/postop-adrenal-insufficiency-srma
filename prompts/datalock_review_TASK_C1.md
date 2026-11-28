# Task C1 — R79(b) at the lock rebuild (read COMMON.md first)
Candidates: `scan/C1_R79b_short_course.txt` — 106 cohorts coded U or UN whose policy_description matched a short-course pattern (POD1–3,
24–72 h, "3 days", …), plus Chen_1990. Output: `/mnt/user-data/outputs/lock2_1125/review/C1.json`.
Rules to read in task file v13: R79 (all of it, especially (b)), R4 (i) and (ii), R47 (d) and (g), R26, R55(e), R61(a), R42(e).
Decide for each cohort whether its texts (policy_description first; the cohort notes and the study notes in all_rows.json if needed)
describe a FIXED perioperative short course of glucocorticoid FOR THE WHOLE COHORT that is WRITTEN TO END ON OR BEFORE POD3, with no
glucocorticoid described after it and no sign of continued replacement. Then (R79(b)) the policy becomes S:
- op set policy (old U/UN → "S"), and op replace_text on policy_description so that it starts "S (R79(b), applied at the lock rebuild,
  25 Nov 2026): " followed by the decisive course description (keep the quotes already there) and ends with "Other reading: <old code>
  (<why the old code was given>)." — rewrite any sentence that states the old code (R53(e));
- in "reason", list the cohort's 3_Incidence rows (row, test, events/n, level, pool) whose pooling could change under S (an R21(vi)-type
  level-3 row may become possible); do not build or change incidence rows in this task.
Precedents: Chen_1990 (light-pass batch 5: "from the day before surgery to the first 3 postoperative days", nothing after) → S, decided
by CF on 24 Nov 2026 (light-pass batch 6, Q2): its verdict is change. Li_2022 (hydrocortisone 200 mg during surgery, 100 mg POD1, 50 mg
POD2, nothing after) S; Balci_2015 ("continued for 3 days after surgery") S.
Not affected (no_change): a course written to run beyond POD3 or of unstated length (R47(d): UN or U as before); cover for only part of
the cohort (the rest not described, ≥ 20 %); glucocorticoid only for patients with suspected AI or symptoms (N/U by R26, R61(a)); texts
where POD1–3 refers to a test day, a cortisol draw or a complication rather than the course; cohorts already S.
No papers are given for this task: decide from the texts; when the decision depends on the paper, use cf_question and say what to read.
