#!/usr/bin/env python3
"""Pair two smoke logs, report how far the NUMBERS drifted once the text matches.

Answers a question the mask comparator cannot: MASK-EQUAL only says the log has the
same shape; it is silent on whether the underlying simulation moved. This prints
max/mean absolute delta over aligned numeric tokens, plus the number of lines whose
masked (non-numeric) text still differs.

Usage: python spr43_driftstat.py A.log B.log
"""
import difflib
import re
import sys

NUM = re.compile(r"-?\d+(?:\.\d+)?")


def lines(path):
    with open(path, encoding="utf-8", errors="replace") as fh:
        return [ln.rstrip("\r\n") for ln in fh]


def main():
    a, b = lines(sys.argv[1]), lines(sys.argv[2])
    sm = difflib.SequenceMatcher(None, [NUM.sub("#", x) for x in a],
                                 [NUM.sub("#", x) for x in b])
    text_diff = 0
    pairs = 0
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        if tag == "replace" and (i2 - i1) == (j2 - j1):
            for x, y in zip(range(i1, i2), range(j1, j2)):
                if NUM.sub("#", a[x]) != NUM.sub("#", b[y]):
                    text_diff += 1
                pairs += 1
        else:
            text_diff += abs((i2 - i1) - (j2 - j1))
    deltas = []
    for x, y in zip(a, b):
        if NUM.sub("#", x) != NUM.sub("#", y):
            continue
        na, nb = NUM.findall(x), NUM.findall(y)
        if len(na) != len(nb):
            continue
        for p, q in zip(na, nb):
            try:
                deltas.append(abs(float(p) - float(q)))
            except ValueError:
                pass
    n = len(deltas)
    mx = max(deltas) if n else 0.0
    print("aligned-lines-with-different-masked-text = %d" % text_diff)
    print("numeric-pairs-compared = %d" % n)
    print("max_abs_delta = %.4f" % mx)
    print("mean_abs_delta = %.4f" % ((sum(deltas) / n) if n else 0.0))
    print("nonzero = %d (%.1f%%)" % (sum(1 for d in deltas if d > 0),
                                     100.0 * sum(1 for d in deltas if d > 0) / n if n else 0.0))
    print("delta_gt_1 = %d  delta_gt_10 = %d" % (sum(1 for d in deltas if d > 1),
                                                 sum(1 for d in deltas if d > 10)))
    # Group deltas by the "label=" that precedes each token, so a counter that moves
    # (kills, doors) is not buried among sub-pixel coordinates.
    print("--- per-label ---")
    stats = {}
    for x, y in zip(a, b):
        if NUM.sub("#", x) != NUM.sub("#", y):
            continue
        mx_ = NUM.finditer(x)
        my_ = NUM.finditer(y)
        for px, py in zip(mx_, my_):
            if px.group() == py.group():
                continue
            lab = re.search(r"([A-Za-z_][A-Za-z_0-9-]*)=[\-+]?$", x[:px.start()])
            key = lab.group(1) if lab else "other"
            try:
                d = abs(float(px.group()) - float(py.group()))
            except ValueError:
                continue
            c = stats.setdefault(key, [0, 0.0])
            c[0] += 1
            c[1] = max(c[1], d)
    for k in sorted(stats, key=lambda z: -stats[z][1]):
        print("label=%-12s changed=%-4d max_delta=%s" % (k, stats[k][0], ("%.4f" % stats[k][1])))
    if not stats:
        print("label=<none> changed=0 max_delta=0 (all numeric tokens identical)")


if __name__ == "__main__":
    main()
