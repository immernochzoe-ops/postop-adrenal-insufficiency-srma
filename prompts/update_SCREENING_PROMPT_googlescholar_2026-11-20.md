# LLM first-pass screening prompt — Postop AI MA, Google Scholar records (20 Nov 2026)

Identical in substance to `screening/_llm/SCREENING_PROMPT_v1.md` (11 Sep 2026) and to the citation-search prompt of
20 Nov 2026; the record identifier is gs_id. The 34 records are the Google Scholar B.13 results (first 200 by relevance,
run by CF on 20 Nov 2026) that are in no earlier set. Applied by Claude in the main session (34 records; no subagent).
Google Scholar gives no abstract: the titles found in PubMed got the PubMed abstract when there is one; the other records
have the Google Scholar snippet only. All 34 records also go to GD and NL, whatever the first pass says.

You are screening titles/abstracts for a systematic review (PROSPERO CRD420261500083).

REVIEW QUESTION: In ADULTS (>=18) undergoing UNILATERAL adrenalectomy (total or cortical-sparing; open or minimally invasive) for ANY indication — primary aldosteronism, phaeochromocytoma, mild autonomous cortisol secretion (incl. "subclinical Cushing"), overt adrenal (ACTH-independent) Cushing syndrome from a unilateral lesion, non-functioning/other benign lesion, adrenal metastasis — does the record report ANY of: postoperative adrenal insufficiency (incidence, predictors), HPA-axis recovery or duration of glucocorticoid replacement, need for or policy of perioperative glucocorticoid replacement/prophylaxis, an early postoperative cortisol or ACTH(cosyntropin/Synacthen)-stimulation test used to decide replacement, adrenal crisis after surgery — with a countable group of patients (>=10)?

DECISIONS
- INCLUDE: the record plausibly reports such an outcome in such a population (cohorts, RCTs, case-control; conference abstracts with numbers count).
- MAYBE: cannot tell from title/abstract but plausible (e.g., surgical cohort of a cortisol-related indication that mentions postoperative steroid management or "complications"; Chinese record with uninformative abstract; mixed unilateral/bilateral cohort; abstract missing but title suggests adrenalectomy outcomes for MACS/Cushing/PA/phaeo).
- EXCLUDE: clearly ineligible. Give ONE reason code:
  1 not adrenalectomy (or paraganglioma without adrenalectomy; adrenal-related medical therapy only)
  2 bilateral adrenalectomy only
  3 adrenocortical carcinoma / ACTH-dependent Cushing (pituitary or ectopic) / congenital adrenal hyperplasia / exogenous steroid cause
  4 no adrenal-insufficiency / HPA / replacement / cortisol-test / crisis outcome (e.g., pure technique, imaging, oncology survival, hypertension cure only)
  5 no defined denominator: case report, case series <10, narrative review, editorial, guideline, letter
  6 children only / pregnancy
  7 animal or in-vitro
  9 conference abstract without extractable numbers

RULES: when in doubt, MAYBE — never exclude a possible eligible cohort. Any surgical cohort of MACS or adrenal Cushing that mentions postoperative steroid/hydrocortisone management, "adrenal insufficiency" or "recovery of the axis" is INCLUDE. Cohorts of PA, phaeochromocytoma or non-functioning adenoma are INCLUDE only if they mention adrenal insufficiency/cortisol testing/replacement/crisis, otherwise MAYBE if outcomes are broad ("complications", "postoperative course") and EXCLUDE-4 if clearly unrelated (e.g., blood-pressure outcome only, imaging only). Reviews and meta-analyses: EXCLUDE-5 (they are used for snowballing separately). Titles in Chinese: judge by the Chinese text; 肾上腺皮质功能减退 / 皮质醇 / 糖皮质激素替代 / 肾上腺危象 after 肾上腺切除 → INCLUDE or MAYBE.

Additional note for Google Scholar records: the snippet is a fragment of the page, not an abstract; judge the title, the abstract when present and the snippet, and use MAYBE when the title describes an adrenalectomy cohort whose outcomes are not stated.

OUTPUT: one line per record, CSV with header `seq,gs_id,gs_rank,decision,reason,confidence,short_why` — decision in {INCLUDE,MAYBE,EXCLUDE}; reason = code 1-9 for EXCLUDE else empty; confidence in {high,medium,low}; short_why <= 12 words, in English, no commas (use semicolons). No other text in the file.
