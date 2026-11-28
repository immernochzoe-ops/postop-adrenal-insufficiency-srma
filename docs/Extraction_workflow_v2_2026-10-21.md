# Extraction workflow v2 — AI-assisted extraction with a targeted human check (adopted 21 Oct 2026)

**Status:** adopted 21 Oct 2026 (CF accepted the recommendations) and registered in PROSPERO as minor amendment v1.3, published 21 Oct 2026 (texts: `../01_PROSPERO_record_and_amendment_v1.md`, Part B0-4). It replaces "two extractors independently; Claude may pre-fill; every value verified by a human" (form README v1.1). Basis:
- the 13-study pilot (`pilot_2026-10-20/`);
- CF's decisions of 21 Oct ("按建议");
- GD and NL's feedback that AI reads and extracts better than the human eye, so every later step should be AI-assisted.

## Steps per batch (≈ 30 studies)

| # | Step | Who | Output |
|---|---|---|---|
| 1 | Batch list: Includes not yet extracted, with full text and any supplements present (`fulltext/Supplements/<rayyan_id>_*`) | Claude | batch list |
| 2 | **AI pre-fill** (`EXTRACT_TASK_v2_2026-10-21.md`, 2–3 studies per agent) | Claude | `<rayyan_id>.json` |
| 3 | Automatic checks: variable names, coded lists, links, events ≤ n; quotes against the text layer | Claude (scripts) | check report |
| 4 | **Independent AI check** (`VERIFY_TASK_v1_2026-10-21.md`): reads the paper before looking at the pre-fill, then checks every row | Claude, separate agents | `<rayyan_id>_check.json` |
| 5 | Automatic comparison of 2 and 4: disagreements and rule questions; each disagreement gets a recommendation from a third AI read of the paper (arbiter), and the rule questions are condensed into a few batch rules | Claude (scripts + separate agents) | decision workbook for CF (A rules, B disagreements, C overview, D checks, E overlap, F audit cross-check; from batch 4 G 说明核对: explanations that still state a changed value — must be empty before CF gets the workbook) |
| 6 | **Decisions** on rule questions and disagreements (each item has a recommendation; "按建议" accepts all) | CF | — |
| 7 | Merge into form v1.2, change log | Claude | batch workbook |
| 8 | **Targeted human check** against the paper, without AI (see below) | GD, NL | checked workbook + minutes |
| 9 | Corrections from step 8 applied; residual error rate recorded | Claude | final batch data |

**Note (5 Nov 2026).** In the pilot and batch 1 the reviewers did step 8 with AI assistance and confirmed each item themselves (CF, 20:13). That departs from decision 2 below and from protocol v1.3 §6 item 5. Amendment v1.4 states the deviation; how step 8 runs from batch 2 is open for CF (last section).

**Note (13 Nov 2026).** From batch 2, step 8 is an AI-assisted check of all targeted rows plus a by-hand check, without AI, of a random 20 % of each reviewer's rows (CF, 5 Nov 20:35; PROSPERO v1.4). First results:
- batch 2: 0 of 40 by-hand rows with an error (95 % CI 0–8.8 %) — `batch02_2026-11-05/Batch02_humancheck_2026-11-13.md`;
- the one-off sample of 60 pilot and batch-1 rows: 58 OK, 2 not settled because the sheet lacked what the reviewer needed — `byhand_sample_2026-11-08/Byhand_sample_results_2026-11-13.md`.

The returns led to four changes in the check list from batch 4 (`scripts/batch_build.py`, `scripts/mark_byhand_sample_1113.py`):
- the value column names the outcome of a predictor row and the definition of a recovery row;
- the quote shown belongs to a key variable of the row;
- a row whose value was obtained by arithmetic or by elimination is marked 【含推算值】 and points to the derivation in the row's notes;
- a row without a value to check is left out of the by-hand draw.

Analysis (R scripts in `analysis/`) reads only rows with `pool = yes`, a filled `definition_level` and no `eligibility_pending`.

## Why step 8 stays, and why it is small

**Why it stays:**
- The pilot's two AI checks erred and disagreed:
  - NL's "correction" of a correct Wu 2025 quote (checked against the page image).
  - GD's deletion of Heinrich 17/100, contradicted by Fig 2a.
  - 35 opposite row calls; 148 values changed by only one of them and 9 changed differently.
- The 36 adjusted ORs one check read from PMC forest plots are exactly the kind of value AI misreads.
- The protocol and PROSPERO say every value is verified by a human. Reviewers and editors will ask how the AI output was validated.

**What it covers.** Only the rows that carry the review's results or the known AI weak points. In the pilot this was 189 rows for 13 studies, about 15 rows and ~15 minutes per study:
- every cohort, incidence, recovery, DTA and harms row;
- every number read from a figure;
- rows where the two AI passes disagreed or CF changed a value;
- AI-added rows;
- scanned papers;
- a random 20 % of the remaining predictor rows.

**Who and how.** GD and NL each check half of each batch, by hand, and log minutes. Two studies per batch are checked by both, to estimate human agreement.

**Output for the Methods.** Scope of the human check, minutes per study, values corrected (the residual error rate after two AI passes) and human–human agreement.

## Decisions (confirmed by CF, 21 Oct 2026)
1. Adopt this workflow (steps 1–9) for the remaining Includes and the audit-extension finds.
2. GD and NL do step 8 by hand (no AI tools for that step), split as above.
3. PROSPERO: amendment v1.3 (published 21 Oct 2026) describes AI-assisted extraction with independent AI verification and targeted human verification — done.

## Tiered extraction from batch 2 (CF 21 Oct 2026, 16:01; confirmed 5 Nov 2026)

The feasibility probe (report 12) classed every Include by the data it can contribute. From batch 2 on, the depth of extraction follows that class:

| Class | Studies left on 5 Nov 2026 | Workflow |
|---|---|---|
| A — poolable incidence | 36 (37 less Zhao 2014, excluded for data integrity on 21 Oct) | full workflow (steps 1–9 above); task files `EXTRACT_TASK_v3_2026-11-05.md` and `VERIFY_TASK_v2_2026-11-05.md` |
| B — recovery, DST or DTA data | 68, plus 2 from the audit extension if D2 confirms them | full workflow |
| C/D — non-poolable counts, or policy only | 233: C 184 (185 less the Zhao 2015 thesis, excluded for data integrity) and D 49; plus 22 from the audit extension | light pass (below) |
| E — nothing usable or ineligible | 21, plus 1 from the audit extension | excluded at extraction, each after CF's confirmation (`E_class_exclusions_for_CF_2026-11-05.xlsx`) |

**Task files v3 (5 Nov 2026).**
- `EXTRACT_TASK_v3_2026-11-05.md` replaces v2. Changes:
  - the batch-1 rules R1–R14 are written into the coding rules;
  - study_id comes from the registry;
  - "explanations must match the coding";
  - author replies are a source;
  - studies to exclude at extraction are flagged;
  - pool_reason starts with a fixed category.
- `VERIFY_TASK_v2_2026-11-05.md` replaces v1. It checks the same rules.
- `EXTRACT_LIGHT_TASK_v2_2026-11-13.md` is the light pass (v1 of 5 Nov was never used; it is in `_to_delete/`).
- The validator `scripts/extract_validate_v12.py` has two new switches:
  - `--task3`: the pool_reason category, plus stale explanations that point to another stratum;
  - `--light`: recovery, predictor, DTA and contact lists must be empty.

  Without the switches it runs exactly the batch-1 checks.

**Batch plan.**
- **Batch 2 (started 5 Nov 2026; steps 8–9 done 13 Nov 2026, final file `batch02_2026-11-05/Batch02_extraction_final_2026-11-13.xlsx`):** 20 studies. These are the 19 class-A studies whose strict audit confirmed a poolable row, plus Engin 2026, whose author confirmed the missing items on 5 Nov.
  - List: `batch02_2026-11-05/Batch02_list_2026-11-05.csv`, made by `scripts/batch_select_class.py`.
  - Its last columns hold the audit's rows for the automatic cross-check; they are not shown to the AI readers.
- **Batch 3 (8 Nov 2026; steps 1–5 done with task files v4/v3; CF decided 11 Nov, "按建议"; rebuilt 11 Nov with the explanations aligned, data unchanged):** the other 16 class-A studies:
  - 10 with rows that wait for an author query;
  - 4 where the strict audit found no poolable row;
  - 2 usable for sensitivity analyses only.
- **Batches 4–6:** class B (68, plus 2), about 23 studies each, with task files v6/v5 and the check list as changed on 13 Nov. Batch 4 starts on CF's word.
- **Light pass:** class C/D in batches of about 60, after PROSPERO v1.4 has registered tiered extraction.

**Load of the human check (step 8).** The pilot and batch 1 took about 4.8 minutes per row checked, which is about an hour per data-rich study (the reviewers' own minutes for AI-assisted checking; a check by hand takes longer). Batch 2 will therefore need roughly 20 reviewer-hours, about 10 each for GD and NL. Batch 3 has 178 rows (GD 96, NL 95), about 15 reviewer-hours; CF sends it when batch 2 is back, so that no reviewer has both batches and the one-off sample in the same week. Batch 2 came back on 13 Nov: 930 minutes for 212 rows (4.4 minutes per row; by-hand rows 5.2 minutes for GD and 8.5 for NL). CF sent the batch-3 copies the same morning; return about 20 Nov. CF may split a batch's check into two halves with separate return dates.

**Cross-check with the feasibility audit (step 5, new).** Every POOL or after-query row of the strict audit is matched with the merged extraction. An audit row with no matching extraction row, or with different counts, becomes an item for CF. The audit rows are those in sheet 2 of `feasibility_2026-10-21/Feasibility_probe_per_study_2026-10-21.xlsx`, also copied into the batch list.

**Light pass (class C/D).**
1. One AI pass per study with `EXTRACT_LIGHT_TASK_v2_2026-11-13.md` (from 13 Nov; v1 of 5 Nov was never used). It covers 1_Study, 2_Cohort (including policy and the dom_* flags), 3_Incidence, 7_Harms and 8_RoB suggestions, with quotes.
2. Automatic checks, including a comparison with the probe of 21 Oct, which is an earlier independent AI read. Differences in policy, incidence counts or crisis counts become flagged rows.
3. Human spot check by GD and NL without AI: a random 10 % of the studies (all their rows) plus every flagged row. The residual error rate is reported.
4. PROMOTE: when a light-pass study turns out to have a poolable incidence row, recovery data, a published effect or a DTA comparison, it goes through the full workflow. Its light-pass JSON serves as the pre-fill.

**Open for CF, with PROSPERO v1.4.**
- **Step 8 from batch 2 — DECIDED: (a)** (CF 5 Nov 2026, 20:35, "按建议"; confirmed with option B of report 13 on 8 Nov). Batch 2: 46 by-hand rows (seed 20261108). Pilot and batch 1: 60 rows once (`byhand_sample_2026-11-08/`). The options were:
  - (a) AI-assisted check of all targeted rows, plus a by-hand random sample of about 20 % of them in each batch (marked in the copies, minutes recorded) and once 60 of the 361 pilot/batch-1 rows; the by-hand rows give the residual error rate — recommended;
  - (b) the whole of step 8 by hand, as registered;
  - (c) AI-assisted only, disclosed as a deviation, with no human-only error rate.
- Tiered extraction changes the registered workflow (v1.3) for class C/D, so it goes into amendment v1.4 before the first light-pass batch. Class A/B batches follow the registered workflow unchanged.
- **Risk of bias for class C/D — DECIDED (b)** (CF 11 Nov 2026, 07:43, "按建议"), as worded in the v1.4 drafts: two human assessors for every study that enters a quantitative synthesis; for studies in descriptive tables only, the LLM's draft judgement is checked by one human assessor. This is stricter than the (b) first sketched here on 5 Nov (AI drafts reported with a 10 % spot check). The other option was (a), two human assessors for all, as registered (about 256 more studies).

## Files
- Form `../04_Extraction_form_v1.2.xlsx`. Task files from batch 2: `EXTRACT_TASK_v3_2026-11-05.md`, `VERIFY_TASK_v2_2026-11-05.md` and `EXTRACT_LIGHT_TASK_v1_2026-11-05.md` (5 Nov 2026; never used, replaced by `EXTRACT_LIGHT_TASK_v2_2026-11-13.md` and moved to `_to_delete/`). The pilot and batch 1 used v2 and v1 (`EXTRACT_TASK_v2_2026-10-21.md`, `VERIFY_TASK_v1_2026-10-21.md`, kept for the record). From batch 3: `EXTRACT_TASK_v4_2026-11-08.md` and `VERIFY_TASK_v3_2026-11-08.md` (batch-2 rules R15–R25 added). From batch 4: `EXTRACT_TASK_v6_2026-11-13.md` and `VERIFY_TASK_v5_2026-11-13.md` (batch-3 rules R26–R37, and the clarification of R3 that CF accepted on 13 Nov 2026 after the batch-2 human check). They replace v5/v4 of 11 Nov, which no batch used (in `_to_delete/`).
- Pilot result, final (steps 8–9 done 5 Nov 2026): `pilot_2026-10-20/Extraction_pilot_13_final_2026-11-05.xlsx`; report `pilot_2026-10-20/Pilot_humancheck_2026-11-05.md` (189/189 rows OK; about 4 minutes per row, more than the 15 minutes per study assumed above). The 21 Oct merged file before the check is in `_to_delete/`.
- Scripts in `scripts/` (batch tools: see `scripts/README.md`).
- Batch 1 (30 Includes, 21 Oct 2026): `batch01_2026-10-21/` — notes in `Batch01_notes_2026-10-21.md`; steps 8–9 done 5 Nov 2026 (`Batch01_extraction_final_2026-11-05.xlsx`, `Batch01_humancheck_2026-11-05.md`). Lesson: when a batch rule changes a coded value, the build must also update the row's explanation — the human check flagged 3 cohorts where it had not.
- Study-ID registry for all Includes: `Study_ID_registry_2026-10-21.csv`.
- Batch 2 (20 class-A studies, from 5 Nov 2026): `batch02_2026-11-05/` — steps 8–9 done 13 Nov 2026 (`Batch02_extraction_final_2026-11-13.xlsx`, `Batch02_humancheck_2026-11-13.md`). GD's two FIX calls were about coding rules, not about numbers: design of Wang_2021a applied (a retrospective analysis of a prospective registry is coded Retrospective cohort; proposed as a clarification of R3), centre of Bruedgam_2023 not applied (R24(iv)); CF confirmed both on 13 Nov 2026 (09:04, "按建议").
- By-hand sample of the pilot and batch 1 (60 rows): `byhand_sample_2026-11-08/` — results `Byhand_sample_results_2026-11-13.md`; two rows wait for a follow-up check by a person.
- Batch 3 (16 class-A studies, from 8 Nov 2026): `batch03_2026-11-08/` — notes in `Batch03_notes_2026-11-08.md`. Rules R26–R37 accepted by CF on 11 Nov 2026 and written into task file v5 and verify task v4. The copies were corrected and rebuilt on 11 Nov (notes there).
- Batch 4 (23 of the 68 class-B studies, from 13 Nov 2026): `batch04_2026-11-13/` — notes in `Batch04_notes_2026-11-13.md`. Rules R38–R45 proposed; decision workbook waiting for CF. The pre-fill and the independent check ran on Claude Fable 5.2 and the arbiters on Claude Opus 5.5 (Fable's usage limit; CF switched the session at about 11:19), so the Methods name both models. New in the human check: a study whose paper cannot be read without AI translation can be left out of the by-hand draw (Chulkov_2025, Russian; CF to confirm). The light pass uses `EXTRACT_LIGHT_TASK_v2_2026-11-13.md` (v1 was never used and is in `_to_delete/`).

