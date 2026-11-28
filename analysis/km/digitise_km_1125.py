"""Digitise the published Kaplan–Meier recovery curves (protocol §7.3; 25 Nov 2026).
Reads the figure images (extracted from the full-text PDFs in fulltext/, or the two PMC figure files in fulltext/Supplements/),
traces each curve column by column (km_tools.py) and writes digitised/<curve_id>.csv (time in months, survival = proportion not
yet recovered / still on replacement). Axis calibration: linear fit through the tick-label centres (values read from the figure).
Usage: python3 -I digitise_km_1125.py FULLTEXT_DIR OUT_DIR
Curves with few steps (Kim 2016, Berr 2015, Heinrich 2019) are reconstructed exactly by hand from the step heights, the number of
patients and the censoring marks; their event and censoring times are listed at the end of this script."""
import os, sys
import numpy as np
import pymupdf
from PIL import Image
from skimage.color import rgb2hsv
from scipy.ndimage import binary_dilation
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from km_tools import (load, dark, runs, lin, ticks_below, ticks_left, trace_track, fill_occluded, monotone)

FT, OUT = sys.argv[1], sys.argv[2]
FIG = os.path.join(OUT, 'figs'); DIG = os.path.join(OUT, 'digitised')
os.makedirs(FIG, exist_ok=True); os.makedirs(DIG, exist_ok=True)


def page_image(pdf, page, name):
    doc = pymupdf.open(os.path.join(FT, pdf)); pg = doc[page - 1]
    img = pg.get_images(full=True)[0]
    pix = pymupdf.Pixmap(doc, img[0])
    if pix.n - pix.alpha >= 4:
        pix = pymupdf.Pixmap(pymupdf.csRGB, pix)
    p = os.path.join(FIG, name); pix.save(p)
    return p


def fit(px_list, values):
    a, b = np.polyfit(px_list, values, 1)
    return lambda p: a * np.asarray(p, dtype=float) + b, lambda v: (np.asarray(v, dtype=float) - b) / a


def save(cid, t, v, kind):
    s = 1 - np.asarray(v) if kind == 'F' else np.asarray(v)
    s = np.clip(s, 0, 1); t = np.asarray(t)
    keep = t >= 0; t, s = t[keep], np.minimum.accumulate(s[keep])
    t = np.r_[0.0, t]; s = np.r_[1.0, s]
    with open(os.path.join(DIG, cid + '.csv'), 'w') as fh:
        fh.write('time,surv\n')
        for a, b in zip(t, s):
            fh.write(f'{a:.4f},{b:.5f}\n')
    print(f'{cid}: {len(t)} points, S(end) = {s[-1]:.3f} at {t[-1]:.1f} months')


CHK = os.path.join(OUT, 'checks'); os.makedirs(CHK, exist_ok=True)


def overlay(src, xs, lv, box, name, scale=1):
    """the traced points in magenta on the figure, for the human check of every curve read from a figure (protocol §6)"""
    from PIL import ImageDraw
    im = Image.open(src).convert('RGB'); d = ImageDraw.Draw(im)
    for x, y in zip(xs, lv):
        d.rectangle((int(x), int(round(y)) - 1, int(x), int(round(y)) + 1), fill=(255, 0, 255))
    c = im.crop(box)
    if scale != 1:
        c = c.resize((int(c.width * scale), int(c.height * scale)), Image.LANCZOS)
    c.save(os.path.join(CHK, name + '_trace_check.png'))


def hsv_of(img):
    h = rgb2hsv(img / 255.0)
    return h[..., 0] * 360, h[..., 1], h[..., 2]


# ---------------------------------------------------------------- Chacko 2026, Fig 2 (A: MACS red; B: ACTH-independent orange)
src = page_image('Papers/660557913.pdf', 6, 'Chacko_2026_p6_img0.png'); img = load(src)
Hh, S, V = hsv_of(img); dk = dark(img, 160)
red = (S > 0.45) & ((Hh < 18) | (Hh > 340))
orange = (S > 0.5) & (Hh >= 24) & (Hh <= 42) & (img[..., 0] > 170) & (img[..., 1] > 110)
for cid, mask, axrow, ycol, box in [('Chacko_2026_MACS', red, 297, 153, (157, 52, 690, 292)),
                                    ('Chacko_2026_CS', orange, 296, 882, (886, 52, 1388, 292))]:
    xt = ticks_below(dk, axrow, ycol - 20, ycol + 560, depth=8, gap=0)
    yt = ticks_left(dk, ycol, 40, 300, depth=8, gap=0)
    fx = lin(xt[0], 0, xt[-1], 5 * (len(xt) - 1)); fy = lin(yt[-1], 0.0, yt[0], 1.0)
    xs, lv, th = trace_track(mask, box[0], box[2], box[1], box[3], start_row=yt[-1], increasing_rows=False)
    save(cid, fx(xs), monotone(fy(lv + (th - 1) / 2), decreasing=False), 'F')
    overlay(src, xs, lv, (box[0] - 40, box[1] - 10, box[2] + 5, box[3] + 30), cid)

# ---------------------------------------------------------------- Ahn 2021, Fig 4B (black line; 0-120 months)
src = page_image('Calibration_batch_2026-11-22/K11_660558643.pdf', 9, 'Ahn_2021_p9_img0.png'); img = load(src)
dk = dark(img, 120)
fx, _ = fit([2207.0, 2379.5, 2548.5, 2723.5, 2896.5, 3068.0, 3240.5, 3411.0, 3584.5, 3758.0, 3931.5], np.arange(0, 121, 12))
fy, py = fit([150.5, 402.0, 653.5, 904.5, 1156.0], [1.0, 0.75, 0.5, 0.25, 0.0])
xs, lv, th = trace_track(dk, 2120, 4005, 100, 1200, start_row=float(py(1.0)), increasing_rows=True)
save('Ahn_2021_CS', fx(xs), monotone(fy(lv - (th - 1) / 2), True), 'S')
overlay(src, xs, lv, (2050, 60, 4010, 1260), 'Ahn_2021_CS', scale=0.5)

# ---------------------------------------------------------------- Lee 2026, Fig 2 (MACS solid, CS dashed; grey CI bands)
src = page_image('Papers/660557761.pdf', 6, 'Lee_2026_p6_img0.png'); img = load(src)
dk = dark(img, 120); dk2 = dark(img, 90)
yt = ticks_left(dk, 92, 0, 490, depth=6, gap=0); xt = ticks_below(dk, 486, 80, 646, depth=6, gap=0)
fx = lin(xt[0], 0, xt[-1], 60); fy = lin(yt[-1], 0.0, yt[0], 1.0)
px = lin(0, xt[0], 60, xt[-1]); py = lin(0.0, yt[-1], 1.0, yt[0])
xs, lv, th = trace_track(dk2, 100, 640, 5, 480, start_row=yt[0], increasing_rows=True, base_tol=4)
save('Lee_2026_MACS', fx(xs), monotone(fy(lv - (th - 1) / 2), True), 'S')
overlay(src, xs, lv, (60, 0, 646, 536), 'Lee_2026_MACS', scale=1.6)
m = np.zeros_like(dk2)                                               # mask the traced MACS curve, including its vertical parts
for x, y in zip(xs, lv):
    m[int(round(y)) - 4:int(round(y)) + 3, x] = True
for i in range(1, len(xs)):
    if xs[i] == xs[i - 1] + 1 and abs(lv[i] - lv[i - 1]) > 1:
        a, b = sorted((lv[i - 1], lv[i])); m[int(a) - 4:int(b) + 3, xs[i]] = True
m = binary_dilation(m, iterations=1)
y5 = int(round(float(py(0.5))))
m[y5 - 3:y5 + 4, int(px(0)):int(px(14.3))] = True                 # dashed reference line at 0.5
for tv in (8.2, 14.8):                                               # dashed reference lines at the two medians
    xv = int(round(float(px(tv)))); m[y5 + 4:int(py(0.0)) + 2, xv - 3:xv + 4] = True
xs, lv, th = trace_track(dk2 & ~m, 100, 640, 5, 480, start_row=yt[0], increasing_rows=True, base_tol=4, max_tol=30)
save('Lee_2026_CS', fx(xs), monotone(fy(lv - (th - 1) / 2), True), 'S')
overlay(src, xs, lv, (60, 0, 646, 536), 'Lee_2026_CS', scale=1.6)

# ---------------------------------------------------------------- Hamidi 2026, Fig 6A (blue, overall)
src = os.path.join(FT, 'Supplements/660557971_Hamidi_2026_figure6.jpg'); img = load(src)
Hh, S, V = hsv_of(img)
blue = (S > 0.35) & (Hh > 195) & (Hh < 228)
fx, _ = fit([42.5, 74, 104, 135.5, 166.5, 197.5, 227.5, 257.5, 289, 320, 350, 381], np.arange(0, 36, 3))
fy, py = fit([22.5, 47.5, 73.0, 97.5, 121.5, 146.5, 171.5, 197.0, 220.5, 245.5, 271.0], np.arange(1.0, -0.01, -0.1))
xs, lv, th = trace_track(blue, 45, 401, 20, 270, start_row=float(py(1.0)), increasing_rows=True, base_tol=4, max_tol=25)
save('Hamidi_2026_MACS', fx(xs), monotone(fy(lv - (th - 1) / 2), True), 'S')
overlay(src, xs, lv, (0, 0, 450, 300), 'Hamidi_2026_MACS', scale=2)

# ---------------------------------------------------------------- Aggarwal 2026, Fig 2 (red DST <= 5, blue DST > 5)
src = page_image('Papers/660557813.pdf', 4, 'Aggarwal_2026_p4_img0.png'); img = load(src)
Hh, S, V = hsv_of(img)
fx, _ = fit([196.5, 376.0, 559.0, 739.0, 918.0, 1100.0, 1280.0], np.arange(0, 37, 6))
fy, py = fit([34.0, 179.0, 323.0, 470.0, 612.0, 759.0], np.arange(1.0, -0.01, -0.2))
red = (S > 0.4) & ((Hh < 15) | (Hh > 335)); blue = (S > 0.3) & (Hh > 195) & (Hh < 240)
grey = img.mean(axis=2) < 200
for cid, mk in (('Aggarwal_2026_MACS_unilat_DSTle5', fill_occluded(red, blue | grey)),
                ('Aggarwal_2026_MACS_unilat_DSTgt5', fill_occluded(blue, red | grey))):
    xs, lv, th = trace_track(mk, 202, 1282, 20, 757, start_row=float(py(1.0)), increasing_rows=True, base_tol=5, max_tol=40)
    save(cid, fx(xs), monotone(fy(lv - (th - 1) / 2), True), 'S')
    overlay(src, xs, lv, (150, 0, 1304, 820), cid, scale=0.75)

# ---------------------------------------------------------------- Hurtado 2018, Fig 1B (severe CS black; moderate CS dark grey)
src = page_image('Papers/660558926.pdf', 8, 'Hurtado_2018_p8_img0.png'); img = load(src)
g = img.mean(axis=2)
fx, px = fit([469, 501.5, 534, 566, 598.5, 631.5, 663.5, 695.5, 729, 760], np.arange(0, 46, 5))
fy, py = fit([84.0, 121.5, 161.0, 200.5, 240.0, 277.5], np.arange(1.0, -0.01, -0.2))
row0 = float(py(0.0))
xs, lv, th = trace_track(g < 75, 472, 760, 83, 276, start_row=row0, increasing_rows=False, base_tol=4, max_tol=40)
keep = fx(xs) <= 36.3        # the severe curve ends (censored) at 36 months; beyond it the tracker would jump to another curve
xs, lv = xs[keep], lv[keep]
Fsev = monotone(fy(lv + (th - 1) / 2), decreasing=False); tsev = fx(xs)
save('Hurtado_2018_CS_severe', tsev, Fsev, 'F')
overlay(src, xs, lv, (450, 70, 780, 300), 'Hurtado_2018_CS_severe', scale=2)
sev = np.zeros(g.shape, bool); prev = None
for tt, ff in zip(tsev, Fsev):
    x = int(round(float(px(tt)))); y = float(py(ff))
    sev[int(round(y)) - 2:int(round(y)) + 3, x] = True
    if prev is not None and abs(prev - y) > 1:
        a, b = sorted((prev, y)); sev[int(a) - 2:int(b) + 3, x] = True
    prev = y
sev = binary_dilation(sev, iterations=1)
mod = (g < 125) & ~sev
mod[:, :472] = False; mod[:, 761:] = False; mod[:84, :] = False; mod[277:, :] = False
xs, lv, th = trace_track(mod, 472, 760, 83, 276, start_row=row0, increasing_rows=False, base_tol=5, max_tol=90)
save('Hurtado_2018_CS_moderate', fx(xs), monotone(fy(lv + (th - 1) / 2), decreasing=False), 'F')
overlay(src, xs, lv, (450, 70, 780, 300), 'Hurtado_2018_CS_moderate', scale=2)

# ---------------------------------------------------------------- exact reconstructions (event and censoring times)
exact = {
    # Kim 2016 Fig 1: overt CS n = 10 (8 events; censored at 13 and 22 months); subclinical CS n = 26, all recovered, 7 at discharge
    'Kim_2016_CS': ([5, 9, 11, 12, 21, 22, 24, 30], [13, 22], 1.0),
    'Kim_2016_MACS': ([0.25] * 7 + [1] * 2 + [2] * 3 + [4] * 2 + [5] * 4 + [6] + [8] + [9] * 5 + [14], [], 1.0),
    # Berr 2015 Fig 3, unilateral disease (n = 22): step positions and censoring diamonds from the PDF's vector paths (years)
    'Berr_2015_CS_UA': ([1.349, 1.502, 1.571, 1.707, 2.083, 2.946, 4.535, 5.717, 7.901, 10.137],
                        [0.035, 0.939, 2.831, 3.286, 3.965, 5.329, 7.536, 9.113, 16.042, 17.520, 18.994, 19.183], 12.0),
    # Heinrich 2019 Fig 2a (n = 17): steps and censoring bars read from the horizontal segments (days). The last two censoring times
    # are 933 and 947 days, as in the figure and the text (corrected 26 Nov 2026 after GD's check; 932 and 940 had been misread)
    'Heinrich_2019_PA': ([28, 32, 74, 138.5, 274, 293, 293, 340, 352, 358, 364, 476], [70, 146, 176, 933, 947], 1 / 30.44)}
for cid, (ev, ce, sc) in exact.items():
    rows = sorted([(round(t * sc, 4), 1) for t in ev] + [(round(t * sc, 4), 0) for t in ce])
    with open(os.path.join(DIG, cid + '_IPD_exact.csv'), 'w') as fh:
        fh.write('time,event\n')
        for t, e in rows:
            fh.write(f'{t},{e}\n')
    print(f'{cid}: exact IPD, n = {len(rows)}, events = {sum(e for _, e in rows)}')
