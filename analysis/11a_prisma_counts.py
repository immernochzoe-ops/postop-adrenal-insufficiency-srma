"""11a_prisma_counts.py — PRISMA 2020 counts for the screening part of the flow (identification → studies included at full text),
computed from the final decision files of every screening step, with the documented totals asserted.

Usage (from the project folder or anywhere):  python3 -I analysis/11a_prisma_counts.py ROOT OUT_DIR
  ROOT    = the project folder (`Postop AI MA`), which holds screening/ and searches/
  OUT_DIR = results/prisma/

Writes PRISMA_counts_screening_2026-11-25.csv (one row per box, with how it was derived and from which file),
PRISMA_fulltext_exclusion_reasons_2026-11-25.csv (reasons by stream and step) and prisma_screening_counts.json (read by
11_results_tables_figures.R, which adds the extraction stage from Study_index and draws Figure 1).

Constants that cannot be recomputed because the 7–8 Sep 2026 export files were lost (11 Sep folder reset) are taken from
03_Search_log_v1.md and marked as such. Standard library only. Written 25 Nov 2026.

28 Nov 2026 (CF 08:39 "1 乙", 09:09 "同意", 14:22 "按建议"): the trial registers, searched again without a date limit on 28 Nov 2026, are a
fourth stream (D; searches/registers_2026-11-28/). The 12 ClinicalTrials.gov registrations of the 7–8 Sep set that reached full text and were
recorded as not retrieved are counted as assessed on the registration (stream A). The 10 registrations screened both in the 7–8 Sep set and
in the update search (screening/registers_in_both_streams_2026-11-28.csv) are counted once, in the 7–8 Sep stream: in stream B they move to
"already in the 7-8 Sep search set".
"""
import csv, collections, json, os, sys

ROOT, OUT = sys.argv[1], sys.argv[2]
os.makedirs(OUT, exist_ok=True)
S = os.path.join(ROOT, 'screening')
U = os.path.join(ROOT, 'searches', 'update_2026-11-20')
RG = os.path.join(ROOT, 'searches', 'registers_2026-11-28')
RGS = 'searches/registers_2026-11-28/screening/'


def rd(path):
    with open(path, encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f))


def js(path):
    with open(path, encoding='utf-8') as f:
        return json.load(f)


def cnt(rows, key):
    return collections.Counter(r[key] for r in rows)


rows = []   # stream, step, box, n, derivation, source


def put(stream, step, box, n, how, src):
    rows.append(dict(stream=stream, step=step, box=box, n=int(n), derivation=how, source=src))
    return int(n)


LOG = '03_Search_log_v1.md (export files lost on 11 Sep 2026; counts as logged)'
DB1 = 'A. Databases (7-8 Sep 2026 search)'
DB2 = 'B. Databases and registers (update search, 20 Nov 2026)'
OTH = 'C. Other methods (citation searching, Google Scholar, studies cited by update-search records)'
REG4 = 'D. Trial registers searched again without a date limit (28 Nov 2026)'

# ------------------------------------------------------------------ A. 7–8 Sep 2026 search
src7 = {'PubMed (MEDLINE)': 4731, 'Embase (Ovid)': 8544, 'Scopus': 6497, 'Web of Science SCIE': 3576, 'CNKI (unique)': 1588, 'Wanfang': 3919}
for k, v in src7.items():
    put(DB1, 'identification', f'records from {k}', v, 'search log, source table', LOG)
ident7 = put(DB1, 'identification', 'records identified (exported)', sum(src7.values()), 'sum of the six databases', LOG)
assert ident7 == 28855, ident7
put(DB1, 'identification', 'registrations noted, not imported to Rayyan (ClinicalTrials.gov 36, ICTRP 11)', 47,
    'search log; the 28,855 are the six databases only (sum checks); not imported, screening not documented; superseded by the register '
    'searches of 28 Nov 2026 without a date limit (stream D; CF 28 Nov 2026 08:39)', LOG)
dedup1 = put(DB1, 'identification', 'duplicates removed (DOI, PMID, normalised title)', 28855 - 16978, '28,855 - 16,978', LOG)
dedup2 = put(DB1, 'identification', 'duplicates deleted in Rayyan', 398, 'Rayyan review 2290860: 16,978 imported, 398 deleted', LOG)
llm = rd(os.path.join(S, '_llm', 'LLM_first_pass_all_v1.csv'))
scr7 = put(DB1, 'screening', 'records screened (title/abstract)', len(llm), 'rows of the LLM first-pass file (all records)', 'screening/_llm/LLM_first_pass_all_v1.csv')
assert scr7 == 28855 - dedup1 - dedup2 == 16580
c = cnt(llm, 'llm_decision')
assert (c['INCLUDE'], c['MAYBE'], c['EXCLUDE']) == (332, 1497, 14751), c
put(DB1, 'screening', 'AI first pass (all records): INCLUDE', c['INCLUDE'], 'count', 'screening/_llm/LLM_first_pass_all_v1.csv')
put(DB1, 'screening', 'AI first pass (all records): MAYBE', c['MAYBE'], 'count', 'screening/_llm/LLM_first_pass_all_v1.csv')
put(DB1, 'screening', 'AI first pass (all records): EXCLUDE', c['EXCLUDE'], 'count', 'screening/_llm/LLM_first_pass_all_v1.csv')

cal = rd(os.path.join(S, 'Calibration_300_final_decisions_2026-09-18.csv'))
cc = cnt(cal, 'FINAL')
assert len(cal) == 300 and (cc['Include'], cc['Maybe'], cc['Exclude']) == (20, 14, 266), cc
put(DB1, 'screening', 'calibration sample screened by GD and NL (CF arbitration)', len(cal), 'rows', 'screening/Calibration_300_final_decisions_2026-09-18.csv')
cal_ex = put(DB1, 'screening', 'calibration sample: excluded', cc['Exclude'], 'FINAL = Exclude', 'screening/Calibration_300_final_decisions_2026-09-18.csv')
cal_keep = put(DB1, 'screening', 'calibration sample: kept (Include 20, Maybe 14); to full text on 22 Nov 2026 (calibration batch)', cc['Include'] + cc['Maybe'],
               'FINAL = Include or Maybe', 'screening/Calibration_300_final_decisions_2026-09-18.csv')

s1 = rd(os.path.join(S, 'Stage1_decisions_3235_after_arbitration_2026-09-24.csv'))
cs = cnt(s1, 'FINAL'); cset = cnt(s1, 'set')
assert len(s1) == 3235 and (cs['Include'], cs['Maybe'], cs['Exclude']) == (279, 1122, 1834), cs
assert (cset['llm_keep'], cset['audit']) == (1786, 1449), cset
put(DB1, 'screening', 'stage 1, human set (NL with the AI first pass as second screener, CF arbitration): AI keeps', cset['llm_keep'], 'set = llm_keep',
    'screening/Stage1_decisions_3235_after_arbitration_2026-09-24.csv')
put(DB1, 'screening', 'stage 1, human set: 10 % random audit sample of AI excludes', cset['audit'], 'set = audit',
    'screening/Stage1_decisions_3235_after_arbitration_2026-09-24.csv')
s1_ex = put(DB1, 'screening', 'stage 1, human set: excluded', cs['Exclude'], 'FINAL = Exclude', 'screening/Stage1_decisions_3235_after_arbitration_2026-09-24.csv')
s1_keep = put(DB1, 'screening', 'stage 1, human set: to full text (Include 279, Maybe 1,122)', cs['Include'] + cs['Maybe'], 'FINAL = Include or Maybe',
              'screening/Stage1_decisions_3235_after_arbitration_2026-09-24.csv')
ai_only = scr7 - len(cal) - len(s1)
assert ai_only == (c['EXCLUDE'] - collections.Counter(r['llm_decision'] for r in llm if r['source'] == 'calibration')['EXCLUDE'] - cset['audit']) == 13045
put(DB1, 'screening', 'AI excludes outside the human sets', ai_only, '16,580 - 300 - 3,235 (= AI excludes outside the calibration sample, minus the audit sample)',
    'derived')
ax = rd(os.path.join(S, 'Audit_extension_final_decisions_2036_2026-10-20.csv'))
ca = cnt(ax, 'FINAL'); st = collections.Counter((r['step'][0], r['FINAL']) for r in ax)
assert len(ax) == 2036 and (ca['Include'], ca['Maybe'], ca['Exclude']) == (7, 193, 1836), ca
put(DB1, 'screening', 'audit extension (Chinese AI excludes, abstract < 300 characters) re-examined', len(ax), 'rows',
    'screening/Audit_extension_final_decisions_2036_2026-10-20.csv')
put(DB1, 'screening', 'audit extension: excluded by title rules', st[('1', 'Exclude')], 'step 1', 'screening/Audit_extension_final_decisions_2036_2026-10-20.csv')
put(DB1, 'screening', 'audit extension: excluded by blind AI triage of title and visible abstract', st[('2', 'Exclude')], 'step 2',
    'screening/Audit_extension_final_decisions_2036_2026-10-20.csv')
put(DB1, 'screening', 'audit extension: excluded by CF after a blind AI re-read of the complete abstract', st[('3', 'Exclude')], 'step 3',
    'screening/Audit_extension_final_decisions_2036_2026-10-20.csv')
ax_ex = ca['Exclude']
ax_keep = put(DB1, 'screening', 'audit extension: to full text (Include 7, Maybe 193)', ca['Include'] + ca['Maybe'], 'FINAL = Include or Maybe',
              'screening/Audit_extension_final_decisions_2036_2026-10-20.csv')
ai_never = put(DB1, 'screening', 'excluded by the AI first pass alone (no human read; protocol §5.3)', ai_only - len(ax), '13,045 - 2,036', 'derived')
ex7 = put(DB1, 'screening', 'records excluded at title/abstract (total)', cal_ex + s1_ex + ax_ex + ai_never, '266 + 1,834 + 1,836 + 11,009', 'derived')
ft7 = put(DB1, 'screening', 'records to full text (total)', cal_keep + s1_keep + ax_keep, '34 + 1,401 + 200', 'derived')
assert ex7 + ft7 == scr7

REASONS = {'E1': 'not adrenalectomy', 'E2': 'bilateral only, or unilateral results not separable (< 80 %)',
           'E3': 'carcinoma, ACTH-dependent or other excluded cause only', 'E4': 'no adrenal-insufficiency, HPA, replacement, test or crisis outcome',
           'E5': 'no defined denominator (case report, series < 10, review, editorial, letter)', 'E6': 'children or pregnancy only',
           'E7': 'animal or in-vitro', 'E8': 'other report of an included study (linked; counted once)', 'E9': 'conference abstract without numbers'}
reason_rows = []


def fulltext(stream, step, sought, not_retr, included, excluded_reasons, ongoing, src, note='', ong_how='NO-RESULTS 5; partial text that did not settle the call 1',
             awaiting=0):
    put(stream, f'full text: {step}', 'reports sought for retrieval', sought, 'rows', src)
    put(stream, f'full text: {step}', 'reports not retrieved', not_retr, note or 'NO-FULLTEXT / not retrieved', src)
    put(stream, f'full text: {step}', 'reports assessed for eligibility', sought - not_retr, 'sought - not retrieved', src)
    for code, n in sorted(excluded_reasons.items()):
        reason_rows.append(dict(stream=stream, step=step, reason=code, label=REASONS.get(code, code), n=n))
    put(stream, f'full text: {step}', 'reports excluded', sum(excluded_reasons.values()), 'sum of reasons', src)
    if ongoing:
        put(stream, f'full text: {step}', 'ongoing studies / awaiting classification', ongoing, ong_how, src)
        put(stream, f'full text: {step}', 'ongoing studies / awaiting classification: of which awaiting classification', awaiting,
            'completed study without results or a report (CF 28 Nov 2026 14:22), or partial text that did not settle the call' if awaiting
            else 'none', src)
    put(stream, f'full text: {step}', 'reports included', included, 'decision = Include', src)
    assert sought == not_retr + sum(excluded_reasons.values()) + ongoing + included, (step, sought)


def reasons(rs, key):
    return dict(collections.Counter(r[key] for r in rs))


f1 = rd(os.path.join(S, 'Stage2_final_decisions_1401_2026-10-17.csv'))
d = cnt(f1, 'FINAL_decision'); assert (d['Include'], d['Exclude'], d['NO-FULLTEXT']) == (403, 740, 258), d
assert len(f1) == s1_keep
RS = rd(os.path.join(RG, 'screening', 'merge', 'Stage2_registers_final_decisions_20_2026-11-28.csv'))
rs_main = {r['record']: r for r in RS if r['record'].isdigit()}      # the 12 registrations of the 7-8 Sep set (Rayyan ids), CF 09:09
f1d = {r['rayyan_id']: r for r in f1}
assert len(rs_main) == 12 and all(f1d[k]['FINAL_decision'] == 'NO-FULLTEXT' for k in rs_main), 'registrations not as recorded on 17 Oct'
f1x = [dict(dec=rs_main[r['rayyan_id']]['final_decision'], reason=rs_main[r['rayyan_id']]['final_reason'], listing=rs_main[r['rayyan_id']]['listing'])
       if r['rayyan_id'] in rs_main else dict(dec=r['FINAL_decision'], reason=r['FINAL_reason'], listing='') for r in f1]
dx = cnt(f1x, 'dec')
assert (dx['Include'], dx['Exclude'], dx['NO-FULLTEXT'], dx['NO-RESULTS']) == (403, 747, 246, 5), dx
fulltext(DB1, 'stage-1 records (closed 17 Oct 2026; the 12 registrations among them assessed on the registration, 28 Nov 2026)', len(f1),
         dx['NO-FULLTEXT'], dx['Include'], reasons([x for x in f1x if x['dec'] == 'Exclude'], 'reason'), dx['NO-RESULTS'],
         'screening/Stage2_final_decisions_1401_2026-10-17.csv; ' + RGS + 'merge/Stage2_registers_final_decisions_20_2026-11-28.csv',
         'journal or thesis records available only as an abstract counted as not retrieved (protocol §10)',
         ong_how='registrations without results (NO-RESULTS): ongoing, or awaiting classification if completed',
         awaiting=sum(x['listing'] == 'awaiting classification' for x in f1x))
put(DB1, 'full text: stage-1 records (closed 17 Oct 2026; the 12 registrations among them assessed on the registration, 28 Nov 2026)',
    'registrations assessed on the registration (CF 28 Nov 2026 09:09)', len(rs_main),
    'ClinicalTrials.gov registrations of the 7-8 Sep set recorded as not retrieved on 17 Oct 2026', RGS + 'merge/Stage2_registers_final_decisions_20_2026-11-28.csv')
f2 = rd(os.path.join(S, 'Stage2_audit_extension_final_decisions_200_2026-11-05.csv'))
d = cnt(f2, 'final_decision'); assert (d['Include'], d['Exclude'], d['NO-FULLTEXT']) == (25, 100, 75), d
assert len(f2) == ax_keep
fulltext(DB1, 'audit-extension records (closed 5 Nov 2026)', len(f2), d['NO-FULLTEXT'], d['Include'],
         reasons([r for r in f2 if r['final_decision'] == 'Exclude'], 'final_reason'), 0, 'screening/Stage2_audit_extension_final_decisions_200_2026-11-05.csv',
         '73 not retrievable + 2 wrong files (another article with the same title)')
f3 = rd(os.path.join(S, 'Stage2_calibration_batch_34_final_decisions_2026-11-23.csv'))
d = cnt(f3, 'final_decision'); assert (d['Include'], d['Exclude'], d['NO-FULLTEXT']) == (12, 19, 3), d
assert len(f3) == cal_keep
fulltext(DB1, 'calibration batch (records kept at the stage-1 calibration; closed 23 Nov 2026)', len(f3), d['NO-FULLTEXT'], d['Include'],
         reasons([r for r in f3 if r['final_decision'] == 'Exclude'], 'final_reason'), 0, 'screening/Stage2_calibration_batch_34_final_decisions_2026-11-23.csv')

# ------------------------------------------------------------------ B and C. update search, 20 Nov 2026
dd = js(os.path.join(U, 'screening', 'dedup_summary.json'))['per_source']
for k, v in dd.items():
    put(DB2, 'identification', f'records from {k.replace("_", " ")}', v['records'], 'dedup summary', 'searches/update_2026-11-20/screening/dedup_summary.json')
id2 = put(DB2, 'identification', 'records identified', sum(v['records'] for v in dd.values()), 'sum of the ten sources', 'searches/update_2026-11-20/screening/dedup_summary.json')
inf = put(DB2, 'identification', 'already in the 7-8 Sep search set (screened there)', sum(v['in_frozen_set'] for v in dd.values()), 'sum', 'dedup summary')
dup = put(DB2, 'identification', 'duplicates across sources', sum(v['duplicate_across_sources'] for v in dd.values()), 'sum', 'dedup summary')
BOTH = {r['upd_id']: r for r in rd(os.path.join(RG, 'screening', 'registers_in_both_streams_2026-11-28.csv'))}
upd = rd(os.path.join(U, 'screening', 'update_to_screen.csv'))
assert len(BOTH) == 10 and set(BOTH) <= {r['upd_id'] for r in upd}
inf2 = put(DB2, 'identification', 'registrations already in the 7-8 Sep search set, found on 28 Nov 2026 (counted there)', len(BOTH),
           'the copies carry different titles (official, brief), so the update\'s title match missed them; matched by registry number and title',
           RGS + 'registers_in_both_streams_2026-11-28.csv')
scr2 = put(DB2, 'screening', 'records screened (title/abstract)', len(upd) - len(BOTH), 'rows of update_to_screen.csv, less the 10 registrations counted in the 7-8 Sep stream',
           'searches/update_2026-11-20/screening/update_to_screen.csv')
assert (id2, inf, dup, len(upd), scr2) == (3541, 230, 625, 2686, 2676) and id2 - inf - dup - inf2 == scr2

cm = js(os.path.join(U, 'citation', 'citation_merge_summary.json'))
put(OTH, 'identification', 'citation searching: Scopus "cited by" and "references" records', cm['source_records']['scopus'], 'merge summary', 'searches/update_2026-11-20/citation/citation_merge_summary.json')
put(OTH, 'identification', 'citation searching: OpenCitations records', cm['source_records']['opencitations_europepmc'], 'merge summary', 'same')
put(OTH, 'identification', 'citation searching: snowball candidates (12_Feasibility §12.5)', cm['source_records']['snowball'], 'merge summary', 'same')
cit_id = put(OTH, 'identification', 'citation searching: distinct works', cm['unique_works'], 'merge summary', 'same')
fa = cm['fates']
for k in ['is an Include', 'in the 7-8 Sep search set (already screened)', 'in the 20 Nov update set (screened there)', 'no title (identifier only)',
          'off topic (not about adrenal surgery)']:
    put(OTH, 'identification', f'citation searching, removed before screening: {k}', fa[k],
        'automated keyword rule (title, abstract, keywords match neither block #1 nor #2 AND #3)' if k.startswith('off topic') else 'merge summary', 'same')
cit = rd(os.path.join(U, 'citation', 'citation_to_screen.csv'))
cit_scr = put(OTH, 'screening', 'citation searching: records screened', len(cit), 'rows of citation_to_screen.csv', 'searches/update_2026-11-20/citation/citation_to_screen.csv')
assert cit_scr == fa['to screen'] == cm['unique_works'] - sum(v for k, v in fa.items() if k != 'to screen') == 2322
gs = js(os.path.join(U, 'googlescholar', 'gs_summary.json'))
gs_id = put(OTH, 'identification', 'Google Scholar: first 200 records by relevance', gs['exported'], 'GS summary', 'searches/update_2026-11-20/googlescholar/gs_summary.json')
gs_known = put(OTH, 'identification', 'Google Scholar, removed before screening: already an Include or in another set', gs['exported'] - gs['to_screen'],
               'Include 41, 7-8 Sep set 109, citation set 13, update set 3', 'same')
gs_scr = put(OTH, 'screening', 'Google Scholar: records screened', gs['to_screen'], 'GS summary', 'same')

st1_all = rd(os.path.join(U, 'screening', 'merge', 'Stage1_update_final_decisions_2026-11-21.csv'))
st1 = [r for r in st1_all if r['record_id'] not in BOTH]      # the 10 registrations are counted in the 7-8 Sep stream
o1 = collections.Counter((r['origin'], r['final_decision']) for r in st1)
og = collections.Counter(r['origin'] for r in st1)
assert len(st1_all) - len(st1) == 6 and (og['update search'], og['citation search'], og['Google Scholar']) == (387, 377, 34), og
ax2_all = rd(os.path.join(U, 'screening', 'merge', 'Stage1_update_auditext_final_decisions_2026-11-23.csv'))
ax2 = [r for r in ax2_all if r['record_id'] not in BOTH]
assert len(ax2_all) - len(ax2) == 4
o2 = collections.Counter((r['origin'], r['final_decision']) for r in ax2)
pool_less = {'update': len(set(BOTH) - {r['record_id'] for r in st1_all}), 'citation': 0}   # of the 10, those in the AI-exclude pool
bs = js(os.path.join(U, 'screening', 'audit_ext_2026-11-22', 'build_summary.json'))
f4_all = rd(os.path.join(U, 'screening', 'merge', 'Stage2_update_final_decisions_142_2026-11-22.csv'))
f4 = [r for r in f4_all if r['record'].split(';')[0].strip() not in BOTH]
f5 = rd(os.path.join(U, 'screening', 'merge', 'Stage2_update_auditext_final_decisions_44_2026-11-24.csv'))
assert len(f4_all) - len(f4) == 6 and not any(r['record'].split(';')[0].strip() in BOTH for r in f5)
f6 = rd(os.path.join(U, 'screening', 'merge', 'Stage2_update_cited2_final_decisions_2_2026-11-25.csv'))
ORIG4 = {'数据库与注册库更新检索': 'update search', '数据库更新检索': 'update search', '引文检索': 'citation search', 'Google Scholar': 'Google Scholar'}


def tit_abs(stream, origin_keys, n_screened, ai_pool_key, label, who):
    hum = sum(og[o] for o in origin_keys)
    keep = sum(o1[(o, d)] for o in origin_keys for d in ('Include', 'Maybe'))
    put(stream, 'screening', f'{label}: screened by GD and NL (CF arbitration): {who}', hum,
        'origin in the stage-1 final decisions', 'searches/update_2026-11-20/screening/merge/Stage1_update_final_decisions_2026-11-21.csv')
    put(stream, 'screening', f'{label}: excluded by GD and NL', hum - keep, 'final decision = Exclude', 'same')
    put(stream, 'screening', f'{label}: to full text from the human screen', keep, 'final decision = Include or Maybe', 'same')
    pool = n_screened - hum
    if ai_pool_key:
        assert pool == bs['by_origin'][ai_pool_key] - pool_less[ai_pool_key], (label, pool)
        put(stream, 'screening', f'{label}: AI excludes outside the human set, re-read blind (audit extension, §5.3)', pool, f'{n_screened} - {hum}',
            'searches/update_2026-11-20/screening/audit_ext_2026-11-22/build_summary.json')
        mb = sum(o2[(o, d)] for o in origin_keys for d in ('Include', 'Maybe', 'Exclude'))
        put(stream, 'screening', f'{label}: audit extension, excluded at the blind AI re-read', pool - mb, f'{pool} - {mb} Maybe', 'derived')
        k2 = sum(o2[(o, d)] for o in origin_keys for d in ('Include', 'Maybe'))
        put(stream, 'screening', f'{label}: audit extension, re-read Maybe screened by GD and NL: excluded', mb - k2, 'final decision = Exclude',
            'searches/update_2026-11-20/screening/merge/Stage1_update_auditext_final_decisions_2026-11-23.csv')
        put(stream, 'screening', f'{label}: audit extension, to full text', k2, 'final decision = Maybe', 'same')
        keep += k2
    put(stream, 'screening', f'{label}: records excluded at title/abstract (total)', n_screened - keep, 'derived', 'derived')
    put(stream, 'screening', f'{label}: records to full text (total)', keep, 'derived', 'derived')
    return keep


WHO = 'the AI keeps, a 10 % random audit sample of AI excludes, Chinese AI excludes with abstracts < 300 characters and the snowball candidates'
k_upd = tit_abs(DB2, ['update search'], scr2, 'update', 'update search', WHO)
k_cit = tit_abs(OTH, ['citation search'], cit_scr, 'citation', 'citation searching', WHO)
k_gs = tit_abs(OTH, ['Google Scholar'], gs_scr, None, 'Google Scholar', 'all records')


def ft_stream(stream, step, rs, origin_vals, src):
    sub = [r for r in rs if ORIG4[r['origin']] in origin_vals]
    box = collections.Counter(r['prisma_box'] for r in sub)
    nr = box['not retrieved']
    ongoing = box['ongoing / awaiting classification'] + box['not retrieved in full (partial text did not settle the call)']
    exc = {b.replace('excluded ', ''): n for b, n in box.items() if b.startswith('excluded ')}
    fulltext(stream, step, len(sub), nr, box['included'], exc, ongoing, src,
             ong_how='registrations without results (NO-RESULTS, ongoing); partial text that did not settle the call (awaiting classification)',
             awaiting=box['not retrieved in full (partial text did not settle the call)'])
    return len(sub), box['included']


src4 = 'searches/update_2026-11-20/screening/merge/Stage2_update_final_decisions_142_2026-11-22.csv'
src5 = 'searches/update_2026-11-20/screening/merge/Stage2_update_auditext_final_decisions_44_2026-11-24.csv'
src6 = 'searches/update_2026-11-20/screening/merge/Stage2_update_cited2_final_decisions_2_2026-11-25.csv'
a = ft_stream(DB2, 'update-search records (closed 22 Nov 2026)', f4, {'update search'}, src4)
b = ft_stream(DB2, 'update-search records from the audit extension (closed 24 Nov 2026)', f5, {'update search'}, src5)
assert a[0] + b[0] == k_upd
c1 = ft_stream(OTH, 'citation-searching records (closed 22 Nov 2026)', f4, {'citation search'}, src4)
c2 = ft_stream(OTH, 'citation-searching records from the audit extension (closed 24 Nov 2026)', f5, {'citation search'}, src5)
assert c1[0] + c2[0] == k_cit
g1 = ft_stream(OTH, 'Google Scholar records (closed 22 Nov 2026)', f4, {'Google Scholar'}, src4)
assert g1[0] == k_gs
put(OTH, 'identification', 'studies cited by update-search records and found by no search (P3; by hand)', len(f6), 'rows', src6)
c3 = ft_stream(OTH, 'studies cited by update-search records (closed 25 Nov 2026)', f6, {'citation search'}, src6)

# ------------------------------------------------------------------ D. trial registers searched again without a date limit, 28 Nov 2026
cts = js(os.path.join(RG, 'exports', 'ctgov', 'ctgov_strategy_full.json'))
ics = js(os.path.join(RG, 'exports', 'ictrp', 'ictrp_strategy_full.json'))
put(REG4, 'identification', 'records from ClinicalTrials.gov', cts['total_A'], 'API v2, query A of the update search, no date limit',
    'searches/registers_2026-11-28/exports/ctgov/ctgov_strategy_full.json')
put(REG4, 'identification', 'records from ICTRP', ics['records'], f"advanced search, recruitment status all, no date of registration ({ics['records']} "
    f"records for {ics['trials']} trials)", 'searches/registers_2026-11-28/exports/ictrp/ictrp_strategy_full.json')
id4 = put(REG4, 'identification', 'records identified', cts['total_A'] + ics['records'], 'sum of the two registers', 'derived')
trials = rd(os.path.join(RG, 'screening', 'registers_all_trials_2026-11-28.csv'))
dup4 = put(REG4, 'identification', 'duplicates (one row per trial)', id4 - len(trials),
           f'{id4} records - {len(trials)} trials (ICTRP records of ClinicalTrials.gov trials; ICTRP records of the same trial)',
           RGS + 'registers_all_trials_2026-11-28.csv')
c4s = cnt(rd(os.path.join(RG, 'screening', 'registers_screening_status_2026-11-28.csv')), 'status')
in_u = put(REG4, 'identification', 'already screened in the update search of 20 Nov 2026 (a copy of the registration)',
           c4s['already screened (update search, 20 Nov 2026)'], 'status', RGS + 'registers_screening_status_2026-11-28.csv')
in_f = put(REG4, 'identification', 'already screened in the 7-8 Sep search set (a copy of the registration)',
           c4s['already screened (7-8 Sep search, Rayyan)'], 'status', RGS + 'registers_screening_status_2026-11-28.csv')
tos = rd(os.path.join(RG, 'screening', 'registers_to_screen_2026-11-28.csv'))
scr4 = put(REG4, 'screening', 'records screened (title/abstract)', len(tos), 'rows of registers_to_screen', RGS + 'registers_to_screen_2026-11-28.csv')
assert (id4, len(trials), scr4) == (231, 182, 95) and scr4 == c4s['to screen'] == len(trials) - in_u - in_f
llm4 = rd(os.path.join(RG, 'screening', 'llm', 'out_registers_2026-11-28.csv'))
c4 = cnt(llm4, 'decision')
assert len(llm4) == scr4 and (c4['INCLUDE'], c4['MAYBE'], c4['EXCLUDE']) == (0, 12, 83), c4
put(REG4, 'screening', 'AI first pass (all records): MAYBE', c4['MAYBE'], 'count', RGS + 'llm/out_registers_2026-11-28.csv')
put(REG4, 'screening', 'AI first pass (all records): EXCLUDE', c4['EXCLUDE'], 'count', RGS + 'llm/out_registers_2026-11-28.csv')
h4 = rd(os.path.join(RG, 'screening', 'merge', 'Stage1_registers_final_decisions_2026-11-28.csv'))
ch4 = cnt(h4, 'final_decision')
put(REG4, 'screening', 'registers: screened by GD and NL (CF arbitration): the AI maybes and a 10 % random audit sample of AI excludes', len(h4),
    'rows', RGS + 'merge/Stage1_registers_final_decisions_2026-11-28.csv')
put(REG4, 'screening', 'registers: excluded by GD and NL', ch4['Exclude'], 'final decision = Exclude', RGS + 'merge/Stage1_registers_final_decisions_2026-11-28.csv')
k4 = put(REG4, 'screening', 'registers: to full text from the human screen', ch4['Include'] + ch4['Maybe'], 'final decision = Maybe (Q012: CF 28 Nov 2026 10:40)',
         RGS + 'merge/Stage1_registers_final_decisions_2026-11-28.csv')
ai4 = put(REG4, 'screening', 'registers: excluded by the AI first pass alone (no human read)', scr4 - len(h4), f'{scr4} - {len(h4)}', 'derived')
assert ai4 == c4['EXCLUDE'] - (len(h4) - c4['MAYBE'])        # every record outside the human set is an AI exclude
put(REG4, 'screening', 'registers: records excluded at title/abstract (total)', scr4 - k4, 'derived', 'derived')
put(REG4, 'screening', 'registers: records to full text (total)', k4, 'derived', 'derived')
rs_new = [r for r in RS if not r['record'].isdigit()]
assert len(rs_new) == k4 == 8
bx4 = cnt(rs_new, 'prisma_box')
fulltext(REG4, 'registrations kept at stage 1 (closed 28 Nov 2026)', len(rs_new), 0, bx4['included'],
         {b.replace('excluded ', ''): n for b, n in bx4.items() if b.startswith('excluded ')}, bx4['ongoing / awaiting classification'],
         RGS + 'merge/Stage2_registers_final_decisions_20_2026-11-28.csv',
         'assessed on the registration; the study\'s own report screened where found (RS05, RS08)', ong_how='registrations without results (NO-RESULTS)',
         awaiting=sum(r['listing'] == 'awaiting classification' for r in rs_new))

# ------------------------------------------------------------------ totals
tot = collections.defaultdict(int)
for r in rows:
    if r['step'].startswith('full text'):
        tot[(r['stream'], r['box'])] += r['n']
for (s, bx), n in sorted(tot.items()):
    put(s, 'full text: all steps of this stream', bx, n, 'sum over the steps above', 'derived')
inc_total = sum(n for (s, bx), n in tot.items() if bx == 'reports included')
assert inc_total == 484, inc_total
put('ALL', 'full text: all streams', 'reports included at full text (= Study_index rows)', inc_total, 'sum', 'derived')
for bx in ['reports sought for retrieval', 'reports not retrieved', 'reports assessed for eligibility', 'reports excluded', 'ongoing studies / awaiting classification',
           'ongoing studies / awaiting classification: of which awaiting classification']:
    put('ALL', 'full text: all streams', bx, sum(n for (s, b), n in tot.items() if b == bx), 'sum', 'derived')

with open(os.path.join(OUT, 'PRISMA_counts_screening_2026-11-25.csv'), 'w', encoding='utf-8', newline='') as f:
    w = csv.DictWriter(f, fieldnames=['stream', 'step', 'box', 'n', 'derivation', 'source']); w.writeheader(); w.writerows(rows)
rr = collections.defaultdict(int)
for r in reason_rows:
    rr[(r['stream'], r['reason'], r['label'])] += r['n']
with open(os.path.join(OUT, 'PRISMA_fulltext_exclusion_reasons_2026-11-25.csv'), 'w', encoding='utf-8', newline='') as f:
    w = csv.DictWriter(f, fieldnames=['stream', 'step', 'reason', 'label', 'n']); w.writeheader(); w.writerows(reason_rows)
    for (s, code, lab), n in sorted(rr.items()):
        w.writerow(dict(stream=s, step='all steps of this stream', reason=code, label=lab, n=n))
    for code in sorted({r['reason'] for r in reason_rows}):
        w.writerow(dict(stream='ALL', step='all streams', reason=code, label=REASONS.get(code, code), n=sum(n for (s, c2_, l), n in rr.items() if c2_ == code)))
J = {f"{r['stream'].split('.')[0]}|{r['step']}|{r['box']}": r['n'] for r in rows}
assert len(J) == len(rows), 'duplicate PRISMA keys'
with open(os.path.join(OUT, 'prisma_screening_counts.json'), 'w', encoding='utf-8') as f:
    json.dump(J, f, ensure_ascii=False, indent=1)
print(f'{len(rows)} PRISMA rows; reports included at full text: {inc_total}')
for (s, bx), n in sorted(tot.items()):
    print(f'  {s[:60]:60s} | {bx:45s} | {n}')
print('  reasons (all streams):', {code: sum(n for (s, c2_, l), n in rr.items() if c2_ == code) for code in sorted({r['reason'] for r in reason_rows})})
