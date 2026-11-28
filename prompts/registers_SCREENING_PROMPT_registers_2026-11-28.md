# LLM first-pass screening prompt — Postop AI MA, registers re-searched without a date limit (28 Nov 2026)

Identical in substance to `searches/update_2026-11-20/screening/llm/SCREENING_PROMPT_update_2026-11-20.md` (20 Nov 2026), itself identical in
substance to `screening/_llm/SCREENING_PROMPT_v1.md` (11 Sep 2026); only the record identifier changes (t_id, T001–T095, instead of upd_id).
Every record of this set is a trial-registry record (ClinicalTrials.gov or WHO ICTRP), so the update's note on registry records applies to all:
they are judged on the registered population and outcomes; a registration of an eligible cohort or trial is MAYBE (it is used to look for
results), otherwise EXCLUDE with the fitting code. The rest of the prompt (review question, decisions, reason codes 1–9, rules) is unchanged.

OUTPUT: CSV with header `seq,t_id,decision,reason,confidence,short_why`.
