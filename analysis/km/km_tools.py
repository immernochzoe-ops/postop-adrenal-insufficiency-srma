"""Helpers to digitise Kaplan–Meier curves from raster figures (25 Nov 2026, Postop AI MA, protocol §7.3).
The axis calibration is read from the tick marks found in the image; the tick values are read from the figure by eye and
written in each figure's script. Curves are traced by colour (or darkness) column by column."""
import numpy as np
from PIL import Image


def load(path):
    return np.asarray(Image.open(path).convert('RGB')).astype(float)


def dark(img, thr=110):
    return img.mean(axis=2) < thr


def runs(v):
    """start/end indices of True runs in a 1-D boolean array"""
    v = np.concatenate([[False], v, [False]])
    d = np.diff(v.astype(int))
    return list(zip(np.where(d == 1)[0], np.where(d == -1)[0] - 1))


def long_lines(mask, axis, min_len):
    """rows (axis=0) or columns (axis=1) holding a run of >= min_len True pixels; returns [(index, start, end)]"""
    out = []
    n = mask.shape[0] if axis == 0 else mask.shape[1]
    for i in range(n):
        v = mask[i, :] if axis == 0 else mask[:, i]
        for s, e in runs(v):
            if e - s + 1 >= min_len:
                out.append((i, s, e))
    return out


def ticks_below(mask, row, x0, x1, depth=12, gap=1):
    """x positions of short vertical tick marks hanging below a horizontal axis line at `row`"""
    zone = mask[row + gap + 1: row + gap + 1 + depth, x0:x1 + 1]
    col = zone.sum(axis=0)
    xs = [x0 + (s + e) / 2 for s, e in runs(col >= max(3, depth // 2))]
    return xs


def ticks_left(mask, col, y0, y1, depth=12, gap=1):
    """y positions of short horizontal tick marks left of a vertical axis line at `col`"""
    zone = mask[y0:y1 + 1, col - gap - depth: col - gap]
    row = zone.sum(axis=1)
    ys = [y0 + (s + e) / 2 for s, e in runs(row >= max(3, depth // 2))]
    return ys


def lin(p0, v0, p1, v1):
    """pixel -> value map through two calibration points"""
    a = (v1 - v0) / (p1 - p0)
    return lambda p: v0 + a * (np.asarray(p, dtype=float) - p0)


def colour_mask(img, rgb, tol):
    d = np.sqrt(((img - np.asarray(rgb, dtype=float)) ** 2).sum(axis=2))
    return d < tol


def trace(mask, x0, x1, y0, y1, decreasing=True):
    """Column-wise trace of a step curve inside the box. For each column: the rows covered by the mask.
    Returns arrays (x, y_level) where y_level is the curve level after any drop in that column (the lowest point for a
    decreasing survival curve in image rows = the largest row index), corrected by half the line thickness."""
    sub = mask[y0:y1 + 1, x0:x1 + 1]
    xs, top, bot = [], [], []
    for j in range(sub.shape[1]):
        r = np.where(sub[:, j])[0]
        if len(r) == 0:
            continue
        xs.append(x0 + j); top.append(y0 + r.min()); bot.append(y0 + r.max())
    xs, top, bot = map(np.asarray, (xs, top, bot))
    thick = np.median(bot - top + 1)
    level = (bot - (thick - 1) / 2) if decreasing else (top + (thick - 1) / 2)
    return xs, level, top, bot, thick


def monotone(v, decreasing=True):
    v = np.asarray(v, dtype=float).copy()
    if decreasing:
        for i in range(1, len(v)):
            v[i] = min(v[i], v[i - 1])
    else:
        for i in range(1, len(v)):
            v[i] = max(v[i], v[i - 1])
    return v


def steps_from_trace(t, s, min_drop=0.002):
    """reduce a column-wise (t, S) trace to the corner points of the step function: (t_k, S_k) where S drops"""
    out = [(float(t[0]), float(s[0]))]
    for i in range(1, len(t)):
        if s[i] < out[-1][1] - min_drop:
            out.append((float(t[i]), float(s[i])))
    return out


def save_points(path, t, s, note=''):
    with open(path, 'w', encoding='utf-8') as f:
        if note:
            f.write('# ' + note.replace('\n', ' ') + '\n')
        f.write('time,surv\n')
        for a, b in zip(t, s):
            f.write(f'{a:.4f},{b:.5f}\n')


def trace_track(mask, x0, x1, y0, y1, start_row, increasing_rows=False, max_gap_cols=200, base_tol=6, max_tol=15):
    """Follow one curve column by column: in each column take the run of mask pixels that contains or lies nearest to the
    current level, so that stray pixels of other curves are ignored. Rows grow downwards. For a survival curve drawn
    downwards (S decreasing) set increasing_rows=True: the new level is the bottom of the run; for a cumulative curve
    drawn upwards, the new level is the top of the run. Returns (xs, level_rows, thickness)."""
    sub = mask[y0:y1 + 1, x0:x1 + 1]
    lev = start_row - y0
    xs, lv, th_list = [], [], []
    miss = 0
    for j in range(sub.shape[1]):
        rr = runs(sub[:, j])
        if not rr:
            miss += 1
            if miss > max_gap_cols and xs:
                break
            continue
        # distance of each run to the current level
        def dist(r):
            s, e = r
            if s - 2 <= lev <= e + 2:
                return 0
            # a run on the side the curve may move to (down for a survival curve) is cheaper than one on the wrong side
            ahead = (s > lev) if increasing_rows else (e < lev)
            d = min(abs(s - lev), abs(e - lev))
            return d * (0.5 if ahead else 2.0)
        best = min(rr, key=dist)
        if dist(best) > min(max_tol, base_tol + 1.5 * miss):
            miss += 1
            if miss > max_gap_cols and xs:
                break
            continue
        miss = 0
        s, e = best
        th_list.append(e - s + 1)
        new = e if increasing_rows else s
        # only move in the allowed direction (monotone). A run that reaches clearly past the current level on BOTH sides is
        # a censoring mark ('+' or '|') or a crossing line, not a drop: keep the level.
        mark = (s < lev - 2.5) and (e > lev + 2.5) and abs((lev - s) - (e - lev)) <= 3
        if increasing_rows:
            if mark:
                pass
            elif e - s + 1 > 3:
                lev = max(lev, new)
            else:
                lev = (s + e) / 2 if not xs else max(lev, (s + e) / 2)
        else:
            if mark:
                pass
            elif e - s + 1 > 3:
                lev = min(lev, new)
            else:
                lev = (s + e) / 2 if not xs else min(lev, (s + e) / 2)
        xs.append(x0 + j); lv.append(y0 + lev)
    th = float(np.median([t for t in th_list if t <= 4])) if any(t <= 4 for t in th_list) else 2.0
    lv = np.asarray(lv, dtype=float)
    # the level was taken at the run edge for drops; move it to the line centre
    return np.asarray(xs), lv, th


def fill_occluded(mask, occluder, max_gap=60):
    """Join runs of `mask` in a column when the gap between them is covered by another curve (`occluder`),
    i.e. where a curve drawn on top hides part of a vertical drop of the traced curve."""
    out = mask.copy()
    for j in range(mask.shape[1]):
        rr = runs(mask[:, j])
        for (s1, e1), (s2, e2) in zip(rr[:-1], rr[1:]):
            g0, g1 = e1 + 1, s2 - 1
            if 0 < g1 - g0 + 1 <= max_gap and occluder[g0:g1 + 1, j].mean() >= 0.6:
                out[g0:g1 + 1, j] = True
    return out
