# Appendix B — Search strategies (update search, 20 November 2026)

PROSPERO CRD420261500083. Update window: records added on or after 7 September 2026 (the frozen search of 7–8 September 2026 holds 16,580 records after deduplication, Rayyan review 2290860). CENTRAL had not been searched before and was searched in full. All searches were run on 20 November 2026 (Asia/Shanghai time).

**Reconstruction note.** The exact 7 September strings were lost with the export files in the 11 September folder reset. The strategies below rebuild the documented concept blocks (A: adrenal surgery; B: adrenal insufficiency, HPA axis, glucocorticoid replacement, cortisol/ACTH testing, adrenal crisis) and broaden them: block B is replaced by `#1 adrenalectomy terms OR (#2 adrenal/indication terms AND #3 surgery terms AND #4 outcome terms)`. The PubMed reconstruction was calibrated on the frozen set before the update was run (table at the end of the PubMed section).

## B.1 PubMed (MEDLINE, in-process and PubMed-not-MEDLINE)

Interface: NCBI E-utilities (esearch), run 2026-11-20 04:06 UTC. No language or date limit other than line 7.

| # | Search | Records |
|---|---|---|
| 1 | `Adrenalectomy[Mesh] OR adrenalectom*[tiab] OR "adrenal-sparing"[tiab] OR "cortical-sparing"[tiab] OR "cortex-sparing"[tiab] OR retroperitoneoscop*[tiab] OR "Adrenal Gland Diseases/surgery"[Mesh] OR "Adrenal Glands/surgery"[Mesh]` | 37,348 |
| 2 | `adrenal*[tiab] OR suprarenal[tiab] OR pheochromocytoma*[tiab] OR phaeochromocytoma*[tiab] OR aldosteronoma*[tiab] OR aldosteronism[tiab] OR incidentaloma*[tiab] OR cushing*[tiab] OR hypercortisol*[tiab] OR "autonomous cortisol"[tiab] OR "Adrenal Gland Diseases"[Mesh] OR "Adrenal Glands"[Mesh]` | 260,849 |
| 3 | `surg*[tiab] OR resect*[tiab] OR operat*[tiab] OR postoperativ*[tiab] OR "post-operative"[tiab] OR perioperativ*[tiab] OR laparoscop*[tiab] OR robot*[tiab] OR excision[tiab] OR removal[tiab] OR "surgery"[sh] OR "Surgical Procedures, Operative"[Mesh]` | 7,225,863 |
| 4 | `"Adrenal Insufficiency"[Mesh] OR "adrenal insufficiency"[tiab] OR hypoadrenal*[tiab] OR hypocortisol*[tiab] OR "adrenal crisis"[tiab] OR "adrenal crises"[tiab] OR "Pituitary-Adrenal System"[Mesh] OR "HPA axis"[tiab] OR "hypothalamic-pituitary-adrenal"[tiab] OR Hydrocortisone[Mesh] OR cortisol[tiab] OR hydrocortisone[tiab] OR glucocorticoid*[tiab] OR Glucocorticoids[Mesh] OR steroid*[tiab] OR corticosteroid*[tiab] OR Cosyntropin[Mesh] OR cosyntropin[tiab] OR synacthen[tiab] OR tetracosactide[tiab] OR ACTH[tiab] OR "Adrenocorticotropic Hormone"[Mesh] OR "adrenal function"[tiab] OR "adrenal reserve"[tiab]` | 677,502 |
| 5 | `#1 OR (#2 AND #3 AND #4)` | 49,036 |
| 6 | `#5 NOT (animals[mh] NOT humans[mh])` | 31,916 |
| 7 | `#6 AND (("2026/09/07"[EDAT] : "3000"[EDAT]) OR ("2026/09/07"[MHDA] : "3000"[MHDA]))` | 321 |

Calibration on the frozen search (line 6 limited to Entrez date ≤ 2026/09/07):

| Check | Result |
|---|---|
| records retrieved | 31,670 |
| PubMed-origin records in the frozen Rayyan set retrieved | 4,574 / 4,626 |
| PubMed-indexed Includes retrieved | 188 / 191 (missed: Walz_2011 (PMID 21409793), Chiu_2015 (PMID 25689449), Aydin_2021 (PMID 34712073)) |
| seed studies retrieved | 15 / 15 |

Update set: 321 records (12 already in the frozen set by PMID; 15 after DOI and title matching at deduplication).

## B.2 Embase (Ovid)

Embase 1974 to 2026 November 17 (Ovid, via Fudan University library WebVPN; CF logged in); run 2026-11-20 12:33-12:39 Asia/Shanghai.

| # | Search | Records |
|---|---|---|
| 1 | `exp adrenalectomy/` | 28,622 |
| 2 | `(adrenalectom* or adrenal-sparing or cortical-sparing or cortex-sparing or retroperitoneoscop*).ti,ab,kw.` | 26,578 |
| 3 | `exp adrenal disease/su` | 13,772 |
| 4 | `or/1-3` | 40,761 |
| 5 | `(adrenal* or suprarenal or pheochromocytoma* or phaeochromocytoma* or aldosteronoma* or aldosteronism or incidentaloma* or cushing* or hypercortisol* or autonomous cortisol).ti,ab,kw.` | 243,339 |
| 6 | `(surg* or resect* or operat* or postoperativ* or post-operative or perioperativ* or laparoscop* or robot* or excision or removal).ti,ab,kw.` | 6,333,841 |
| 7 | `exp adrenal insufficiency/ or exp hydrocortisone/ or exp glucocorticoid/ or exp corticotropin/ or exp tetracosactide/ or exp hypothalamus hypophysis adrenal system/` | 1,090,220 |
| 8 | `exp glucocorticoid/  [check line run to verify line 7; not used in the strategy]` | 1,036,099 |
| 9 | `(adrenal insufficiency or hypoadrenal* or hypocortisol* or adrenal crisis or adrenal crises or HPA axis or hypothalamic-pituitary-adrenal or cortisol or hydrocortisone or glucocorticoid* or steroid* or corticosteroid* or cosyntropin or synacthen or tetracosactide or acth or adrenal function or adrenal reserve).ti,ab,kw.` | 886,553 |
| 10 | `7 or 9` | 1,579,147 |
| 11 | `5 and 6 and 10` | 19,748 |
| 12 | `4 or 11` | 53,051 |
| 13 | `(exp animal/ or nonhuman/) not exp human/` | 8,168,388 |
| 14 | `12 not 13` | 41,294 |
| 15 | `limit 14 to dc=20260907-20261120` | 481 |

Export: lines 15, records 1-481, RIS, Complete Reference -> PostopAIMA_Embase_update_2026-11-20.ris (481 TY records). Original 7 Sep 2026 Embase strategy (18 lines, 8,544 records) was lost; this is the reconstruction (concept blocks of 03_Search_log_v1.md, broadened). Map Term to Subject Heading off.

## B.3 Scopus

Elsevier Scopus, advanced search, institutional sign-in (Fudan University); run 20 Nov 2026.

| # | Search | Records |
|---|---|---|
| 1 | `(TITLE-ABS-KEY(adrenalectom* OR "adrenal-sparing" OR "cortical-sparing" OR "cortex-sparing" OR retroperitoneoscop*) OR (TITLE-ABS-KEY(adrenal* OR suprarenal OR pheochromocytoma* OR phaeochromocytoma* OR aldosteronoma* OR aldosteronism OR incidentaloma* OR cushing* OR hypercortisol* OR "autonomous cortisol") AND TITLE-ABS-KEY(surg* OR resect* OR operat* OR postoperativ* OR "post-operative" OR perioperativ* OR laparoscop* OR robot* OR excision OR removal) AND TITLE-ABS-KEY("adrenal insufficiency" OR hypoadrenal* OR hypocortisol* OR "adrenal crisis" OR "adrenal crises" OR "HPA axis" OR "hypothalamic-pituitary-adrenal" OR cortisol OR hydrocortisone OR glucocorticoid* OR steroid* OR corticosteroid* OR cosyntropin OR synacthen OR tetracosactide OR acth OR "adrenal function" OR "adrenal reserve")))` | 62,752 |
| 2 | `(TITLE-ABS-KEY(adrenalectom* OR "adrenal-sparing" OR "cortical-sparing" OR "cortex-sparing" OR retroperitoneoscop*) OR (TITLE-ABS-KEY(adrenal* OR suprarenal OR pheochromocytoma* OR phaeochromocytoma* OR aldosteronoma* OR aldosteronism OR incidentaloma* OR cushing* OR hypercortisol* OR "autonomous cortisol") AND TITLE-ABS-KEY(surg* OR resect* OR operat* OR postoperativ* OR "post-operative" OR perioperativ* OR laparoscop* OR robot* OR excision OR removal) AND TITLE-ABS-KEY("adrenal insufficiency" OR hypoadrenal* OR hypocortisol* OR "adrenal crisis" OR "adrenal crises" OR "HPA axis" OR "hypothalamic-pituitary-adrenal" OR cortisol OR hydrocortisone OR glucocorticoid* OR steroid* OR corticosteroid* OR cosyntropin OR synacthen OR tetracosactide OR acth OR "adrenal function" OR "adrenal reserve"))) AND ORIG-LOAD-DATE AFT 20260906` | 395 |

## B.4 Web of Science Core Collection

Web of Science Core Collection, edition Science Citation Index Expanded (SCI-EXPANDED) 1900-present; access: webofscience.clarivate.cn, institutional sign-in through CARSI (Fudan University), done by CF; the Fudan WebVPN route hung after Search twice; run 2026-11-20 13:24-13:26 CST (advanced search).

| # | Search | Records |
|---|---|---|
| 1 | `TS=(adrenalectom* OR "adrenal-sparing" OR "cortical-sparing" OR "cortex-sparing" OR retroperitoneoscop*) OR (TS=(adrenal* OR suprarenal OR pheochromocytoma* OR phaeochromocytoma* OR aldosteronoma* OR aldosteronism OR incidentaloma* OR cushing* OR hypercortisol* OR "autonomous cortisol") AND TS=(surg* OR resect* OR operat* OR postoperativ* OR "post-operative" OR perioperativ* OR laparoscop* OR robot* OR excision OR removal) AND TS=("adrenal insufficiency" OR hypoadrenal* OR hypocortisol* OR "adrenal crisis" OR "adrenal crises" OR "HPA axis" OR "hypothalamic-pituitary-adrenal" OR cortisol OR hydrocortisone OR glucocorticoid* OR steroid* OR corticosteroid* OR cosyntropin OR synacthen OR tetracosactide OR ACTH OR "adrenal function" OR "adrenal reserve"))` | 31,682 |
| 2 | `#1 AND LD=(2026-09-07/2026-11-20)` | 162 |

Export: RIS (Full Record), records 1-162, exported by CF (the export overlay did not respond to the browser extension) -> PostopAIMA_WoS_update_2026-11-20.ris (162 records, UTF-8 with BOM, md5 f3c7d4502ef976a0e54a5ebe7cdaf6f6)

## B.5 Cochrane Central Register of Controlled Trials (CENTRAL)

Cochrane Central Register of Controlled Trials (CENTRAL), Cochrane Library (Wiley), Issue 11 of 12, November 2026; access: Cochrane Library through Fudan University WebVPN (direct access refused by Cloudflare, error 1005); run 2026-11-20 13:03-13:07 CST (Search manager); export 13:07 CST; limits: none (CENTRAL had not been searched before: full search, no date window).

| # | Search | Records |
|---|---|---|
| 1 | `MeSH descriptor: [Adrenalectomy] explode all trees` | 119 |
| 2 | `(adrenalectom* OR "adrenal-sparing" OR "cortical-sparing" OR "cortex-sparing" OR retroperitoneoscop*):ti,ab,kw` | 370 |
| 3 | `(adrenal* OR suprarenal OR pheochromocytoma* OR phaeochromocytoma* OR aldosteronoma* OR aldosteronism OR incidentaloma* OR cushing* OR hypercortisol* OR "autonomous cortisol"):ti,ab,kw` | 15,379 |
| 4 | `(surg* OR resect* OR operat* OR postoperativ* OR "post-operative" OR perioperativ* OR laparoscop* OR robot* OR excision OR removal):ti,ab,kw` | 506,327 |
| 5 | `("adrenal insufficiency" OR hypoadrenal* OR hypocortisol* OR "adrenal crisis" OR "adrenal crises" OR "HPA axis" OR "hypothalamic-pituitary-adrenal" OR cortisol OR hydrocortisone OR glucocorticoid* OR steroid* OR corticosteroid* OR cosyntropin OR synacthen OR tetracosactide OR ACTH OR "adrenal function" OR "adrenal reserve"):ti,ab,kw` | 89,679 |
| 6 | `#1 OR #2 OR (#3 AND #4 AND #5)` | 1,686 |

Line 6: Cochrane Reviews 45, Protocols 2, Trials (CENTRAL) 1,639, Editorials 0, Special Collections 0, Clinical Answers 0. Exported: 1,639 trials, RIS (EndNote) with abstracts: PostopAIMA_CENTRAL_2026-11-20.ris (md5 f915951d93723db2780c994783abca5c). Same concept blocks as the reconstructed PubMed/Embase/Scopus strategies. adrenal* also retrieves adrenaline/adrenalin, so the set includes anaesthesia trials that mention adrenaline and steroids; these are removed at screening.

## B.6 CNKI (China National Knowledge Infrastructure) 总库

CNKI 总库 (kns.cnki.net), professional search, anonymous; run 20 Nov 2026.

```
SU=('肾上腺切除'+'肾上腺部分切除'+'肾上腺肿瘤切除'+'肾上腺腺瘤切除'+'肾上腺手术'+'嗜铬细胞瘤切除'+'醛固酮瘤切除') OR (SU%'肾上腺切除' AND SU%('肾上腺皮质功能减退'+'肾上腺皮质功能不全'+'肾上腺功能不全'+'皮质醇'+'糖皮质激素'+'激素替代'+'肾上腺危象'))
```

Filter: 更新时间 = 最近半年 → 43 records (4 already in the frozen set by title; 39 new).

## B.7 Wanfang Data

Wanfang (s.wanfangdata.com.cn), anonymous search; run 20 Nov 2026.

```
题名或关键词:(肾上腺切除) or (主题:(肾上腺切除) and 主题:(肾上腺皮质功能减退 or 皮质醇 or 糖皮质激素替代 or 肾上腺危象))
```

Limit: publication year 2025–2026 (Wanfang has no load-date filter; overlap with the frozen set removed by title at deduplication) → 475 records.

## B.8 Europe PMC (preprints)

Europe PMC, preprints (SRC:PPR), REST API; run 2026-11-20 04:08 UTC.

```
SRC:PPR AND (TITLE_ABS:(adrenalectom* OR "adrenal-sparing" OR "cortical-sparing" OR "cortex-sparing" OR retroperitoneoscop*) OR (TITLE_ABS:(adrenal* OR suprarenal OR pheochromocytoma* OR phaeochromocytoma* OR aldosteronoma* OR aldosteronism OR incidentaloma* OR cushing* OR hypercortisol* OR "autonomous cortisol") AND TITLE_ABS:(surg* OR resect* OR operat* OR postoperativ* OR "post-operative" OR perioperativ* OR laparoscop* OR robot* OR excision OR removal) AND TITLE_ABS:("adrenal insufficiency" OR hypoadrenal* OR hypocortisol* OR "adrenal crisis" OR "adrenal crises" OR "HPA axis" OR "hypothalamic-pituitary-adrenal" OR cortisol OR hydrocortisone OR glucocorticoid* OR steroid* OR corticosteroid* OR cosyntropin OR synacthen OR tetracosactide OR ACTH OR "adrenal function" OR "adrenal reserve"))) AND FIRST_IDATE:[2026-09-07 TO 2026-12-31]
```

All dates: 262; update window: 9; validation preprint PPR558788 retrieved: True.

## B.9 ClinicalTrials.gov

ClinicalTrials.gov, API v2 (query.term, Essie syntax); run 2026-11-20 04:10 UTC.

A: `(adrenalectomy OR adrenalectomies OR "adrenal surgery" OR "adrenal gland surgery" OR "partial adrenalectomy" OR "cortical sparing" OR "adrenal sparing" OR retroperitoneoscopic)`

A AND B: `(adrenalectomy OR adrenalectomies OR "adrenal surgery" OR "adrenal gland surgery" OR "partial adrenalectomy" OR "cortical sparing" OR "adrenal sparing" OR retroperitoneoscopic) AND ("adrenal insufficiency" OR hypoadrenalism OR hypocortisolism OR "adrenal crisis" OR cortisol OR hydrocortisone OR glucocorticoid OR glucocorticoids OR steroid OR steroids OR corticosteroid OR cosyntropin OR synacthen OR tetracosactide OR ACTH OR "HPA axis" OR "adrenal function")`

| Query | First posted ≤ 7 Sep 2026 | First posted ≥ 7 Sep 2026 | Updated ≥ 7 Sep 2026 |
|---|---|---|---|
| A AND B | 60 | 0 | 7 |
| A | 137 | 1 | 14 |

Registrations listed for screening: 14 (new or updated in the window).

## B.10 WHO ICTRP

ICTRP advanced search, Intervention = adrenalectomy OR adrenalectomies OR adrenal surgery OR partial adrenalectomy OR retroperitoneoscopic; recruitment status ALL; date of registration 07/09/2026-20/11/2026 (run 20 Nov 2026, 12:11) → 2 records.

## B.11 Citation searching

Scopus (2026-11-20 13:21-13:35 CST): DOI("...") OR ... OR PMID(...): the DOIs of the 246 Includes that have one and the PMIDs of the 191 Includes that have one, plus the PMIDs of the two seed studies that are not Includes (34558612, 38021202) - 246 DOI and 193 PMID terms; full text in work/scopus_includes_query.txt (12,496 characters; FNV-1a 8853b0cd); Includes found in Scopus: 203.

- Forward: Select all 203 -> View cited by -> 3,709 citing documents -> RIS (citation, bibliographical, abstract & keywords): PostopAIMA_Scopus_citedby_Includes_2026-11-20.ris (md5 of the uncompressed file 39bc385c9501bafcaa4625d8f184f835)
- Backward: Select all 203 -> View references -> 2,762 referenced documents -> RIS (same fields): PostopAIMA_Scopus_references_Includes_2026-11-20.ris (md5 0da913bfff8869d50fe8b60eb96cb946)

OpenCitations Index v2 (run 2026-11-20 06:04 UTC; the Europe PMC citation API answered in about 30 s per request and was switched off): Includes with DOI 246, with PMID 191; Includes linked 178; works citing an Include 3,668, works cited by an Include 2,496.

Merged with the Scopus exports and the snowball candidates: 6,171 distinct works; after removing Includes, records already screened and works not about adrenal surgery (block #1, or #2 AND #3, in title/abstract/keywords): 2,322 records to screen.

OpenAlex (first choice) answered HTTP 429 on 20 Nov 2026 (no-key daily budget of the shared IP used up; a key requires an e-mail address, which the project does not send to external services).

Snowball candidates named in the feasibility checkpoint (12_Feasibility §12.5) were retrieved from Wanfang: 马贵 2012 (现代泌尿外科杂志), 浩一竹 2011 (齐鲁护理杂志), 张婷婷 2011 (内蒙古中医药), 张旭 2007 (中华泌尿外科杂志 28:5–8).

## B.12 Standing search (Lushefski / Mayo adrenal-volume study)

PubMed `Lushefski[au]` and `Mayo AND adrenal volume AND adrenal insufficiency`; Europe PMC `AUTH:"Lushefski" OR ("adrenal volume" AND "adrenal insufficiency" AND Mayo)`. Result: no relevant record: Lushefski records are a pilonidal review, a thyroid surgery study, an Ogilvie case and a phaeochromocytoma case report (41416294, case report, ineligible); the Mayo/adrenal-volume hits are unrelated (40620482 and 41202274 already in the 7-8 Sep set). The expected Mayo adrenal-volume study is not yet indexed.

## B.13 Google Scholar

Google Scholar (scholar.google.com), Articles, sorted by relevance, citations included (default), 20 results per page; run by CF on 20 Nov 2026, 15:27–15:30 (Asia/Shanghai), in his own browser after clearing Google Scholar's reCAPTCHA (Claude's automated paging had been stopped by the session's safety rules).

```
adrenalectomy "adrenal insufficiency" OR hypocortisolism OR "glucocorticoid replacement" OR "hydrocortisone replacement" OR "adrenal crisis" OR "steroid replacement"
```

About 18,200 results; the first 200 (pages 1–10) exported as CSV and RIS (`exports/googlescholar/`, with the export's own README: no abstracts, authors and journals often cut by Google Scholar, no DOI or PMID). Matched to the records already held: 41 Includes (40 studies), 109 in the 7–8 Sep set, 3 in the 20 Nov update set, 13 in the citation set; 34 new records, all screened by GD and NL (check note `googlescholar/GS_check_2026-11-20.md`).
