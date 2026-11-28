# Trial registers re-searched without a date limit — 28 Nov 2026

CF, 28 Nov 2026, 08:39: "1 乙" — search ClinicalTrials.gov and WHO ICTRP again with the update search's strategies and no date limit, and screen
the records with the current workflow, so that Figure 1 counts the registers in full. Why: the 7 Sep 2026 browser searches of the two registers
(ClinicalTrials.gov 36, ICTRP 11; `03_Search_log_v1.md`) were not imported and their screening is not documented, and the update search of
20 Nov 2026 covered only registrations from 7 Sep 2026.

## Searches (28 Nov 2026, 00:42–00:45 UTC)

- **ClinicalTrials.gov**, API v2: the update's query A (adrenalectomy terms; `searches/update_2026-11-20/scripts/ctgov_update_1120.py`), every
  date: **138** registrations (60 of them also match the steroid block B). `scripts/ctgov_full_1128.py` → `exports/ctgov/`.
- **WHO ICTRP**, advanced search: the update's intervention query, recruitment status ALL, no date of registration: **93 records for 90 trials**
  (the count the update noted for this query without the date limit). The list was shown 100 per page; the XML export was not used (it needs
  the portal's terms to be accepted). For the 46 records not on ClinicalTrials.gov the public record page was read; contact names, addresses,
  telephone numbers and e-mails were not kept. `scripts/ictrp_full_1128.py` → `exports/ictrp/`.

## Deduplication

- One row per trial (`scripts/combine_registers_1128.py` → `screening/registers_all_trials_2026-11-28.csv`): **182 trials** — 138 on
  ClinicalTrials.gov, 1 more NCT record found only by ICTRP (read from the API), 43 ICTRP trials from other registers (none of them names a
  ClinicalTrials.gov record of the set in its linked or secondary IDs).
- Already screened (`scripts/match_screened_1128.py`, `classify_screened_1128.py`, `match_frozen_1128.py` →
  `screening/registers_screening_status_2026-11-28.csv`): a trial counts as screened only if a copy of its registration was screened (a
  ClinicalTrials.gov or ICTRP record, or a CENTRAL, Embase or Rayyan record of a registration, matched on any of its registry numbers or on the
  title); an article that only names the registry number is another report and does not count.
  - **67** in the update search of 20 Nov 2026 (mostly CENTRAL's copies of registrations; CENTRAL was searched in full that day);
  - **20** in the main review's 7–8 Sep set: the Rayyan set holds 47 ClinicalTrials.gov registrations (journal "clinicaltrials.gov"; the six
    database exports add up to the 28,855 records of the search log, so they came with a database, most likely Embase);
  - **95 to screen** (`screening/registers_to_screen_2026-11-28.csv`, T001–T095; ClinicalTrials.gov records completed from the API with design,
    interventions, primary outcomes and ages).

## Stage 1

- **LLM first pass** (`screening/llm/`: the stage-1 prompt, unchanged in substance; the update's note on registry records applies to every
  record): MAYBE 12, EXCLUDE 83 (reason 4: 57; 1: 21; 3: 2; 5: 2; 2: 1), no INCLUDE.
- **Forms for GD and NL** (`scripts/build_stage1_registers_forms_1128.py` → `screening/forms/`), the update's rules and format: (a) every LLM
  include or maybe, 12; (b) Chinese short-abstract excludes, none; (c) a 10 % random audit of the other excludes, 8 of 83 (seed 20261128) — 20
  records, shuffled, review IDs Q001–Q020, blind to the LLM decision and the stratum; key in
  `Stage1_registers_key_DO_NOT_SHOW_REVIEWERS_2026-11-28.csv`. Copies placed in the reviewers' folders for CF
  to send; returns expected as `Stage1_registers_GD_2026-11-28_done.xlsx` and `…_NL_…`.

## Stage-1 returns (28 Nov 2026, 10:31; CF 10:32 "files in")

- `screening/returns/` (`Stage1_registers_GD_2026-11-28_done.xlsx`, `…_NL_…`; root copies moved to `_to_delete/`), checked and merged by `scripts/merge_stage1_registers_1128.py` → `screening/merge/`: both forms complete, nothing changed outside the answer columns apart from one trailing space on each instructions sheet; every record decided.
- κ GD–NL 0.89 (three levels and keep vs exclude; no Include): both keep 7 (Maybe) → stage 2; both exclude 12; 1 disagreement → CF (Q012, NCT05888753, textbook outcome: GD Maybe, NL E4; Claude suggests Maybe). Audit sample (stratum c): 0 of 8 kept by a reviewer. Of the 12 LLM MAYBEs, 4 were excluded by both reviewers.

## The 12 registrations of the main review (CF 09:09)

CF 28 Nov 2026, 09:09 ("同意"): the 12 ClinicalTrials.gov registrations of the main review that reached stage 2 and were recorded as "not retrieved" (no publication found; `screening/Stage2_final_decisions_1401_2026-10-17.csv`) are assessed on the registration, as the update search did, together with the registrations kept at this stage 1: NCT07573163, NCT07605156, NCT05368090, NCT06955286, NCT07558135 (ARISE), NCT07558811, NCT07361874, NCT07282223, NCT06520111, NCT05853302, NCT04225494, NCT07110168. Four of them were also assessed in the update search as CENTRAL copies (NCT07558135 and NCT07558811: no results, "ongoing studies"; NCT07361874: E4; NCT07573163: excluded at stage 1).

## Registrations counted in both streams

Ten of the 47 ClinicalTrials.gov registrations of the 7–8 Sep set were screened again in the update search as CENTRAL copies (NCT07573163, NCT07558135, NCT07558811, NCT07361874, NCT01676025, NCT04860180, NCT02001051, NCT01246739, NCT06250699, NCT02618694): the two copies carry different titles (official and brief), so the update's title match did not remove them. When the registers enter the PRISMA counts they are counted once, in the 7–8 Sep stream (the update's rule for records already in the 7–8 Sep search). No included study changes.

## Stage 1 closed (CF 28 Nov 2026, 10:40: "Q012 按建议；二筛可以")

- Q012 → Maybe. Stage 1: 8 registrations kept (the 7 both reviewers kept, and Q012; all LLM MAYBEs), 12 excluded by both reviewers (4 LLM MAYBEs and the 8 audit records), 75 LLM excludes outside the human set → 87 of 95 excluded. `scripts/finalize_stage1_registers_1128.py` → `screening/merge/Stage1_registers_final_decisions_2026-11-28.csv` and the stage-2 list `screening/Stage2_registers_list_2026-11-28.csv`.

## Stage 2 (28 Nov 2026)

- **Records:** 20 registrations, RS01–RS20: RS01–RS08 kept at stage 1 (ClinicalTrials.gov 6, ICTRP 2); RS09–RS20 the 12 ClinicalTrials.gov registrations of the main review recorded as "not retrieved" at stage 2 on 17 Oct 2026 (CF 09:09).
- **Texts** (`scripts/prep_stage2_registers_1128.py`, `render_registrations_pdf_1128.py`, `render_pmc_jats_1128.py`): each registration as of 28 Nov 2026 (ClinicalTrials.gov API v2; ICTRP record pages, contact details left out) → `stage2/registration_pdfs/` (the Markdown sources and API records are in the JSON zip). Registry numbers were looked up in PubMed and Europe PMC and in each registration's reference list: the study's own report was found for RS05 (Rubio-García 2024, Updates Surg, PMID 38316738; the PDF CF downloaded, 28 Nov 11:01) and RS08 (Prakobpon 2021, BMC Surg, PMID 33522915; open access, rendered from the Europe PMC full-text XML, so its pages are that PDF's pages), neither in our database searches → `stage2/linked/`.
- **Method** (the update search's stage 2 of 21 Nov 2026; CF 10:40): the update's task file adapted for registrations (`stage2/llm_stage2/SCREEN_TASK_S2R_2026-11-28.md`: criteria verbatim; registrations screened on the registered protocol; the registrant's reference types not trusted; the study's own report screened as the record; E8 to a study excluded later allowed and flagged for CF; NO-RESULTS as confirmed by CF). Two independent AI passes, A for GD's form and B for NL's form, blind to each other; a third read on disagreements (`ARBITER_TASK_S2R_2026-11-28.md`; for RS08 it was also given Santingamkun_2022's full text and its data-lock entries); a blind fourth reader on a random sample of agreed records (4: two high-confidence excludes, one other exclude, one NO-RESULTS; seed 20261128). One change from the update: the tags of NO-RESULTS records are compared too (`scripts/compare_ab_s2r_1128.py`).
- **Result:** 19 of 20 same decision (κ over all decisions 0.88; Include vs Exclude κ 0 because only one record was called Include, observed agreement 14 of 15). Conflict RS08 (A E8 → Santingamkun_2022, B Include CS/TOTAL) and tag difference RS16 (surgery MIXED-SURGERY vs UNCLEAR). Third read: RS08 E8 → Santingamkun_2022 (the same KCMH laparoscopic series; its one I4 sentence, hydrocortisone on the day of surgery for the CS patients, clarifies the policy already extracted), RS16 UNCLEAR. Fourth reader: 4 of 4 same decision. Proposed: Exclude 15 (E4 13; E8 2: RS08 → Santingamkun_2022, RS19 → Fiore_2022, a study CF excluded on 5 Nov 2026), NO-RESULTS 5 (RS11, RS12, RS13 ARISE, RS14 GRAFT_PA, RS16), no new Include. The three studies cited in the registrations that looked eligible were all screened before (Araujo-Castro 2023: E4 at stage 2 of the main review; Fujimoto 2013: E5 at stage 2 of the update; Greilsamer 2019: E4 at stage 1 of the update). RS09, RS13, RS14 and RS15 are among the 10 registrations counted in both streams; the calls match the update's.
- **Files:** forms `screening/forms/Stage2_registers_GD_2026-11-28.xlsx` (pass A) and `…_NL_…` (pass B), placed with `stage2/Stage2_registers_files_2026-11-28.zip` (the 20 registration PDFs and the 2 reports) in GD and /NL for CF to send. Merge workbook for CF: `screening/merge/Stage2_registers_merge_for_CF_2026-11-28.xlsx` (Summary with the points for CF, Merge_20, Verification). AI passes, third read, verification and the working files: `stage2/llm_stage2/s2r_screening_json_2026-11-28.zip` (the ClinicalTrials.gov API records in it without the contact names, telephone numbers and e-mails). Scripts: `scripts/compare_ab_s2r_1128.py`, `pick_verify_sample_s2r_1128.py`, `build_forms_s2r_1128.py`, `add_summary_s2r_1128.py`, `screen_check_s2r.py`.

## Stage-2 returns (28 Nov 2026, 14:04; CF 14:05 "交回了")

- `screening/returns/` (`Stage2_registers_GD_2026-11-28_done.xlsx`, `…_NL_…`; root copies moved to `_to_delete/`), checked against the forms as sent and merged by `scripts/merge_returns_registers_1128.py` → `screening/merge/Stage2_registers_merged_decisions_20_2026-11-28.csv` and `screening/merge/Stage2_registers_checked_merge_for_CF_2026-11-28.xlsx` (说明, 待CF确认, 审核者改动, 合并结果_20, PRISMA).
- Both forms unchanged outside the answer columns (the finish date left as sent); every record decided, every Exclude with a reason, every E8 with its study. GD changed RS16's surgery tag (MIXED-SURGERY → UNCLEAR, as the third read proposed); NL changed RS11 (NO-RESULTS → E1: all registered arms are EUS-RFA, adrenalectomy only a comparison group).
- GD and NL decide alike on 18 of 20 (κ 0.74 over Include, Exclude and NO-RESULTS); same reason and duplicate on all 14 both exclude; same tags on all 18 decided alike. They differ on RS08 (GD E8 → Santingamkun_2022, NL Include CS/TOTAL) and RS11 (GD NO-RESULTS, NL E1). Claude proposes GD's call on both (RS08: the same KCMH series, the one I4 sentence clarifies the policy already extracted; RS11: the registration registers postoperative hypocortisolism for unilateral-adrenalectomy controls who appear to be enrolled, number not given). With the proposals the result equals the 11:31 merge: Exclude 15 (E4 13; E8 2: RS08 → Santingamkun_2022, RS19 → Fiore_2022), NO-RESULTS 5 (RS11, RS12, RS13, RS14, RS16), no new Include.
- For CF (sheet 待CF确认): RS08 and RS11, and the four points of 11:31 on which GD and NL agree: RS19 (E8 to a study CF excluded on 5 Nov), RS16 (completed, unpublished: "awaiting classification" rather than "ongoing"), RS14 (weak NO-RESULTS) and RS15 (weak E4).

## Final decisions and PRISMA (CF 28 Nov 2026, 14:22: "按建议")

- `scripts/finalize_stage2_registers_1128.py` → `screening/merge/Stage2_registers_final_decisions_20_2026-11-28.csv`: RS08 E8 → Santingamkun_2022; RS11 NO-RESULTS; RS19 E8 → Fiore_2022; RS16 awaiting classification; RS14 NO-RESULTS; RS15 E4. Of 20: Exclude 15 (E4 13, E8 2), ongoing 4 (RS11, RS12, RS13 ARISE, RS14 GRAFT_PA), awaiting classification 1 (RS16), no new Include. Column `listing` says ongoing or awaiting classification.
- `scripts/find_both_streams_1128.py` → `screening/registers_in_both_streams_2026-11-28.csv`: the 10 registrations screened in both the 7–8 Sep set and the update search (matched on the brief or official title; the Rayyan copies carry no registry number), with the decisions of both streams.
- PRISMA (`analysis/11a_prisma_counts.py`, stream D; Figure 1 and Table S1 of the results draft): the registers searched on 28 Nov 2026 (231 records → 182 trials → 87 already screened → 95 screened → 8 to full text → 8 excluded); the 12 registrations of the 7–8 Sep set counted as assessed on the registration; the 10 registrations in both streams counted once, in the 7–8 Sep stream.
