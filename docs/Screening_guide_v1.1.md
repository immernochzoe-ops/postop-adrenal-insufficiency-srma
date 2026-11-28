# Screening guide — Postop AI MA (v1.1, 13 Sep 2026; supersedes v1 of 11 Sep, now in `_to_delete/`)

For Guanxiong Ding (GD) and Ning Li (NL) (screeners) and Chenchen Feng (CF, arbiter). Protocol reference: `02_Protocol_v1.1_PRISMA-P.md` §3 and §5. Chinese task sheet for the screeners: `screening/Stage1_briefing_GD_NL_v2_Rayyan.md`.

What changed from v1: stage-1 human screening now runs in a dedicated Rayyan review with one account per reviewer (the single-account/Excel route of 11–13 Sep is closed — see `screening/Stage1_invalid_result_2026-09-13.md`); the screening criteria and the nine exclusion reasons are configured inside Rayyan; labels are optional; "when in doubt" is now **Maybe** (Rayyan has the decision; Maybe = goes to full text).

## 1. The question in one line
Does this record report, for adults after **unilateral** adrenalectomy, anything about postoperative adrenal insufficiency, HPA recovery, glucocorticoid replacement, a postoperative cortisol or ACTH-stimulation test, or adrenal crisis — with a countable group of patients (≥ 10)?

## 2. Rayyan setup (configured 13 Sep 2026 from the owner account)
- **Stage-1 review 2302253** "Postop AI MA – Stage 1 title/abstract screening (3,235 records; PROSPERO CRD420261500083)". Owner: CF. Reviewers with their own accounts: GD and NL, invited 13 Sep; NL logged in the same day.
- Records: exactly the 3,235 stage-1 records (§5), imported from `screening/Stage1_3235_records_for_Rayyan.ris`; each carries the note "stage1-2026-09; original review 2290860". Author and journal fields are hidden.
- **Blind mode ON** until both reviewers have finished; CF unblinds for conflict resolution only.
- **Screening criteria** (button top right, visible to every member): inclusion I1–I6 and exclusion E1–E9, worded as in §3–4.
- **Reason picker** (button "Reason" under each record): lists E1–E9. Rayyan seeds the picker from labels in use, so the nine reason labels sit on the last record (688975630, 后腹腔镜手术治疗肾上腺疾病, 附52例报告) under the owner's account with **no decision** — ignore the owner's labels at export. Rayyan's built-in reasons (wrong population, wrong outcome, …) stay visible: do not use them.
- Labels: optional. `CHINESE` (Chinese full text needed), `ABSTRACT-ONLY` (conference abstract with numbers), `MIXED` (unilateral + bilateral cohort). The reason code is mandatory for every Exclude; nothing else is.
- Highlights (review-wide, configured 13 Sep): green "Keywords for include" = adrenal insufficiency, hypoadrenalism, hypocortisolism, cortisol, cosyntropin, Synacthen, ACTH stimulation, hydrocortisone, glucocorticoid replacement, steroid replacement, adrenal crisis, HPA axis, 肾上腺皮质功能减退, 皮质醇, 糖皮质激素, 肾上腺危象; red "Keywords for exclude" = bilateral, carcinoma, mitotane, pituitary, Cushing's disease, ectopic, children, paediatric, pediatric, pregnancy, 双侧, 皮质癌, 儿童, 垂体. Highlights are hints, not decisions ("bilateral" also appears in eligible mixed cohorts). The pre-loaded RCT/animal keywords (randomized, placebo, rats …) are Rayyan defaults and irrelevant here; Chinese terms match poorly because of Rayyan's tokeniser.
- **Original review 2290860** keeps the full 16,580-record set. It receives the final decisions only after stage 1 is closed (CF writes them in; Claude prepares the list).

## 3. Exclusion reasons (exactly as in the Rayyan picker; one per record)
- **E1** Not adrenalectomy: medical therapy only; paraganglioma without adrenalectomy; adrenal biopsy/ablation only.
- **E2** Bilateral adrenalectomy only (no unilateral patients, or unilateral not separable and < 80 %).
- **E3** Adrenocortical carcinoma / ACTH-dependent Cushing (pituitary or ectopic) / congenital adrenal hyperplasia / exogenous glucocorticoid cause — as the sole population.
- **E4** No adrenal-insufficiency / HPA / replacement / cortisol-test / crisis outcome (technique-only, imaging, oncologic survival, blood-pressure or biochemical cure only).
- **E5** No defined denominator: case report, case series < 10 patients, narrative review, systematic review/meta-analysis, editorial, guideline, letter.
- **E6** Children only (< 18 y) or pregnancy only.
- **E7** Animal or in-vitro study.
- **E8** Duplicate publication of an included report (same cohort, no additional outcome).
- **E9** Conference abstract without extractable numbers (keep if numbers are present; label ABSTRACT-ONLY).

## 4. Decision rules
- **When in doubt → Maybe.** Never exclude a possibly eligible cohort: a wrong Maybe costs minutes at full text; a wrong Exclude loses a study.
- MACS / adrenal Cushing surgical cohorts that mention *any* postoperative steroid or hydrocortisone management, "adrenal insufficiency" or "recovery of the axis" → Include.
- PA / phaeochromocytoma / non-functioning cohorts → Include if adrenal insufficiency, cortisol testing, replacement or crisis is mentioned; Maybe if outcomes are broad ("complications", "postoperative course"); Exclude-E4 if clearly unrelated.
- Surgical-technique papers → Include/Maybe only if AI or steroid outcomes appear in the abstract, or the record is Chinese with an uninformative abstract (label CHINESE).
- Mixed unilateral/bilateral cohorts → Include or Maybe if unilateral results are separable or the unilateral share is ≥ 80 %.
- PA cohorts with cortisol co-secretion → Include; the stratum is decided at extraction (→ MACS).
- Chinese-language records: judge by the Chinese text — 肾上腺切除 + 肾上腺皮质功能减退 / 皮质醇 / 糖皮质激素替代 / 肾上腺危象 → Include or Maybe.
- Reviews and meta-analyses → Exclude-E5 (kept aside for snowballing).

## 5. LLM first pass (protocol §5.3) — what the humans actually screen
1. **Calibration (done 12 Sep 2026)**: 300 random records dual-screened by GD and NL (κ 0.74 three-level, 0.80 exclude-vs-keep); Claude Sonnet screened the same 300 blind and captured 18/18 either-reviewer includes → deployment gate (≥ 98 %) passed. Report: `screening/Calibration_report_2026-09-12.md`. 17 disagreements await CF (`Calibration_300_disagreements_for_CF_arbitration.xlsx`).
2. **Full first pass (done 12 Sep 2026)**: all 16,580 records → INCLUDE 332 / MAYBE 1,497 / EXCLUDE 14,751 (`screening/_llm/LLM_first_pass_all_v1.csv`).
3. **Stage-1 human set = 3,235 records**: every LLM include/maybe (1,786) plus a random 10 % audit sample of LLM excludes (1,449), shuffled together. Reviewers cannot tell, and must not guess, which record is which; the key is `screening/_llm/Stage1_key_DO_NOT_SHOW_REVIEWERS.csv` (never shown to GD/NL).
4. If the audit sample contains any eligible study, the audit extends to all 14,494 remaining LLM excludes.
5. Conflicts → CF. κ between GD and NL is reported for the human-screened set; the calibration κ is the benchmark.

## 6. Checkpoints
- **20 % checkpoint** (~650 records per reviewer): CF exports (Review settings → Export, decisions + reasons; the zip arrives by e-mail with `articles.ris` and `customizations_log.csv`) → file in `screening/exports/` → Claude computes κ and lists disagreements with reasons. Proceed at κ ≥ 0.7; otherwise re-brief and re-screen the first block.
- **End of stage 1 (target 15 Oct 2026)**: export; Claude computes κ, the conflict list and the audit-sample result; CF spot-checks 100 decisions per reviewer against the abstracts (a systematic pattern of non-reading voids that reviewer's set) and arbitrates the conflicts; final decisions go into review 2290860; PRISMA counts; retrieve full texts (Fudan library / interlibrary; Chinese via CNKI/Wanfang PDF).
- **Full-text stage (target 15 Nov 2026)**: duplicate screening in Rayyan full-text mode; reasons E1–E9 plus E10 = "outcome not extractable by stratum after author contact".

## 7. What to send Claude and when
- The Rayyan export zip at each checkpoint (drop it into `screening/exports/`).
- Any full text where the stratum or the AI definition is unclear — Claude drafts the author query (`04_Extraction_form_v1.xlsx`, sheet 9_Author_contact).
