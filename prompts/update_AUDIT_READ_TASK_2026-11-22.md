# Blind title/abstract re-read — audit extension of the update search (22 Nov 2026)

You are one independent reader in the audit extension of a systematic review (PROSPERO CRD420261500083). Your batch holds
about 100 bibliographic records, each with a blind key `k` (A0001–A4272). Decide each record on its own title, abstract and
the other fields shown. You see no identifiers and no earlier decision; do not try to find them.

**Use only these files:** this task file, `show.py`, `check_read_out.py`, your own batch `batches/read_batch_NN.jsonl` and your
own output `out/read_out_NN.jsonl`. Do not open any other batch, output, key or folder, and do not search the web.

## Criteria (stage 1 of the review; wording unchanged, clarifications in the last two paragraphs)

REVIEW QUESTION: In ADULTS (>=18) undergoing UNILATERAL adrenalectomy (total or cortical-sparing; open or minimally invasive)
for ANY indication — primary aldosteronism, phaeochromocytoma, mild autonomous cortisol secretion (incl. "subclinical
Cushing"), overt adrenal (ACTH-independent) Cushing syndrome from a unilateral lesion, non-functioning/other benign lesion,
adrenal metastasis — does the record report ANY of: postoperative adrenal insufficiency (incidence, predictors), HPA-axis
recovery or duration of glucocorticoid replacement, need for or policy of perioperative glucocorticoid replacement/prophylaxis,
an early postoperative cortisol or ACTH (cosyntropin/Synacthen) stimulation test used to decide replacement, adrenal crisis
after surgery — with a countable group of patients (>=10)?

DECISIONS
- INCLUDE: the record plausibly reports such an outcome in such a population (cohorts, RCTs, case-control; conference
  abstracts with numbers count).
- MAYBE: cannot tell from title/abstract but plausible (e.g., surgical cohort of a cortisol-related indication that mentions
  postoperative steroid management or "complications"; Chinese record with uninformative abstract; mixed
  unilateral/bilateral cohort; abstract missing but title suggests adrenalectomy outcomes for MACS/Cushing/PA/phaeo).
- EXCLUDE: clearly ineligible. Give ONE reason code:
  1 not adrenalectomy (or paraganglioma without adrenalectomy; adrenal-related medical therapy only)
  2 bilateral adrenalectomy only
  3 adrenocortical carcinoma / ACTH-dependent Cushing (pituitary or ectopic) / congenital adrenal hyperplasia / exogenous
    steroid cause
  4 no adrenal-insufficiency / HPA / replacement / cortisol-test / crisis outcome (e.g., pure technique, imaging, oncology
    survival, hypertension cure only)
  5 no defined denominator: case report, case series <10, narrative review, editorial, guideline, letter
  6 children only / pregnancy
  7 animal or in-vitro
  9 conference abstract without extractable numbers

RULES: when in doubt, MAYBE — never exclude a possible eligible cohort. Any surgical cohort of MACS or adrenal Cushing that
mentions postoperative steroid/hydrocortisone management, "adrenal insufficiency" or "recovery of the axis" is INCLUDE.
Cohorts of PA, phaeochromocytoma or non-functioning adenoma are INCLUDE only if they mention adrenal insufficiency/cortisol
testing/replacement/crisis, otherwise MAYBE if outcomes are broad ("complications", "postoperative course") and EXCLUDE-4 if
clearly unrelated (e.g., blood-pressure outcome only, imaging only). Reviews and meta-analyses: EXCLUDE-5. Titles in
Chinese: judge by the Chinese text; 肾上腺皮质功能减退 / 皮质醇 / 糖皮质激素替代 / 肾上腺危象 after 肾上腺切除 → INCLUDE or
MAYBE.

The `note` field: "Wanfang list-view snippet" — the abstract is a truncated snippet; judge what is there and use MAYBE when
the snippet is cut before the outcomes of a plausible adrenalectomy cohort. "trial-registry record" — judge the registered
population and outcomes; a registration of an eligible cohort or trial is MAYBE. "no abstract available" — judge the title;
use MAYBE when the title describes an adrenalectomy cohort whose outcomes are not stated.

Records about other organs or diseases (e.g., cholecystectomy, kidney, thyroid, pituitary surgery, medical treatment only)
are EXCLUDE-1. A record that only mentions cortisol as a stress marker of another operation is EXCLUDE-1.

## How to work

1. See your records ten at a time: `python3 -I show.py NN 1 10`, then `11 20`, … up to the last one (the script prints the
   number of records). Read every record fully before deciding.
2. Write your output `out/read_out_NN.jsonl`: one JSON object per line, one line per record, in batch order:
   `{"k": "A0123", "decision": "INCLUDE|MAYBE|EXCLUDE", "reason": "" or "1"–"7" or "9", "confidence": "high|medium|low",
   "evidence": "<verbatim words from the title or abstract that drive the call, ≤ 30 words; empty if there is no text to quote>",
   "why": "<≤ 15 words, English>"}`. Reason only for EXCLUDE. Quote the evidence exactly as printed (Chinese stays Chinese).
3. Run `python3 -I check_read_out.py NN` and fix whatever it reports until it prints `OK`.
4. Reply with: the counts of INCLUDE / MAYBE / EXCLUDE, the keys of your INCLUDE and MAYBE records with one line each, and
   any record you found hard to call. Nothing else.
