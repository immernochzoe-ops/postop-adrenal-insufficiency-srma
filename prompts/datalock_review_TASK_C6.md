# Task C6 — R81(a) at the lock rebuild (read COMMON.md first)
Candidates: `scan/C6_R81a_untested_complication.txt` — 24 incidence rows (test other or clinical_replacement, events > 0) whose notes
mention a complication or Clavien grade and glucocorticoid treatment, in cohorts without a symptomatic_AI harms row. Output:
`/mnt/user-data/outputs/lock2_1125/review/C6.json`. Rules: R81 (all), R52 (b)–(d), R40 (c)–(g), R37 (iii), R8 (ix), R46, R63 (a), R21 (iv).
R81(a): an AI event that the paper records as a complication, treated with glucocorticoid and NOT tested gets, besides the incidence row
(definition not met), a 7_Harms symptomatic_AI row whose definition starts "clinically suspected, not biochemically confirmed:"; counted
in a complete, graded complication table it is pooled under the usual row conditions (R40(c) second sentence); a single narrated case is
not (R40(c) first sentence); Clavien–Dindo IV alone is not a crisis (no crisis row, no crisis zero by elimination). R8(ix)'s second and third
points still apply to bare AI labels with neither treatment nor clinical description. A cortisol-defined count is outside the rule.
Read the paper for every candidate (paths in scan/paper_paths.json) before proposing a row; model the new 7_Harms row on the existing
7_Harms rows of the same final (row_id pattern, columns, fixed wordings) and give evidence. Many candidates will be no_change (the event was
tested; the count is cortisol-defined; it is already a harms row of another outcome; the "complication" wording is the review's, not the
paper's); say which.
