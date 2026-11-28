# Task C4/C5 — R80(a) and R80(b) at the lock rebuild (read COMMON.md first)
Candidates: `scan/C4_R80a_conjunctive.txt` (2 predictor rows whose outcome joins symptoms and a cortisol threshold) and
`scan/C5_R80b_units.txt` (57 predictor rows whose unit is not reported or presumed, in any wording). Output:
`/mnt/user-data/outputs/lock2_1125/review/C45.json`. Rules: R80 (all), R23 (b), R38 (a), R66 (a), R8 (iv), R53(e).
- R80(a): an outcome that is conjunctive (symptoms AND a cortisol below a threshold) starts with the fixed word "conjunctive:" (replace_text
  on the outcome field); pooling unchanged.
- R80(b): "unit not reported" (pool = no) only when the paper gives no unit for the variable anywhere and the variable has no
  conventional unit. When the effect table prints no unit but the paper uses only one unit for the variable elsewhere, the comparison says
  "unit presumed: <unit> (<source>)" and pooling is judged as usual; for variables with one conventional unit (age: years; BMI: kg/m²)
  "unit presumed: <unit> (conventional)". Bring the earlier wordings (e.g. "unit presumed from Table I", "nmol/L presumed", "unit not stated;
  Table I reports cm", "presumed; unit not stated") to this form, keeping the source the row already names. A change of pool (e.g. a row
  pool = no only for its unit that now gets a presumed unit) is a cf_question, not a change, unless the rule decides it plainly.
No papers are given: take the source from the row's notes; if the notes name none, use cf_question ("source to be read in the paper").
