# Task C7 — R74(f) at the lock rebuild: Su_2026 and Song_2022 (read COMMON.md first)
Candidates: `scan/C7_R74f_Su_Song.txt` (all rows of Su_2026, a Chinese paper of the update search, F104, and Song_2022). Output:
`/mnt/user-data/outputs/lock2_1125/review/C7.json`. Rules: R74 (all, especially (f)), R58 (e), R64 (b)–(c), R69 (h) (the data-integrity
exclusions Song_2015 and Chu_2018), R41.
1. Su_2026: R74(f) says its 3-month recovery values stay blank until its data integrity is re-checked at the lock rebuild (CF, 24 Nov
   2026): the paper prints a baseline SD of disease duration impossible for its range (6–60 months, SD 3.37; from range and mean the SD is
   ≥ 6.2 months), and the derived 100 % rests wholly on the printed SDs. Read the paper (F104) and check, like R69(h): are the other printed
   statistics internally consistent (t and P values reproduce from means, SDs and n; percentages from counts; table totals; group sizes;
   ranges vs SDs vs means), and are its results plausible against comparable papers in the data (search all_rows.json for similar cohorts)?
   Report every inconsistency found, with location. Then give ONE recommendation as a cf_question on the recovery row (or rows): fill the
   3-month 100 % under R74(f) (with the fixed notes "distribution-free bound from printed mean ± SD" and "value derived"), keep it blank, or
   exclude the study under R69(h) — with the facts for each option. Do not propose ops for Su_2026; the decision is CF's.
2. Song_2022: R74(f) says it stays blank because its replacement is inferred (second reason of R58(e)) and is re-checked under R74(f).
   Read the paper and decide whether R74(f)'s three conditions hold and whether the inference problem remains; verdict no_change or
   cf_question with the facts.
All other rows of the two studies: no_change ("not part of the R74(f) re-check").
