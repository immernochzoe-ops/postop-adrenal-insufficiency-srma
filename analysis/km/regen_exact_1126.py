"""regen_exact_1126.py — re-create the exact-reconstruction files of digitise_km_1125.py (digitised/<curve_id>_IPD_exact.csv) without
re-tracing the figures. Written 26 Nov 2026, when GD's check found two censoring times of Heinrich 2019 misread (932 and 940 days; the
paper's text and figure give 933 and 947): the corrected times were entered in digitise_km_1125.py, and this script wrote the files from
that script's own `exact` table with that script's own writing loop. Kim 2016 (both curves) and Berr 2015 came out byte-identical to the
files of 25 Nov 2026; only Heinrich_2019_PA_IPD_exact.csv changed (two rows).
Usage (from analysis/):  python3 -I km/regen_exact_1126.py km/digitise_km_1125.py km/digitised
Standard library only."""
import ast, os, sys

src, out = sys.argv[1], sys.argv[2]
tree = ast.parse(open(src, encoding='utf-8').read())
node = [n for n in tree.body if isinstance(n, ast.Assign) and getattr(n.targets[0], 'id', None) == 'exact']
assert len(node) == 1, 'the exact table was not found once'
# the table holds only numbers, lists, list repetition and a division: evaluated without builtins
exact = eval(compile(ast.Expression(node[0].value), src, 'eval'), {'__builtins__': {}}, {})
for cid, (ev, ce, sc) in exact.items():       # the same loop as in digitise_km_1125.py
    rows = sorted([(round(t * sc, 4), 1) for t in ev] + [(round(t * sc, 4), 0) for t in ce])
    with open(os.path.join(out, cid + '_IPD_exact.csv'), 'w') as fh:
        fh.write('time,event\n')
        for t, e in rows:
            fh.write(f'{t},{e}\n')
    print(f'{cid}: exact IPD, n = {len(rows)}, events = {sum(e for _, e in rows)}')
