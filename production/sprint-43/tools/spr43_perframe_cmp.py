#!/usr/bin/env python3
"""Compare two t_perframe.gd logs: is the tick/frame ratio identical, and where do the
cars first disagree on each recorded column?

Usage: python spr43_perframe_cmp.py A.log B.log [--context 5]
Column-agnostic parsing: any `name=value` token on a [PF] row is taken by name, so adding a
column to the probe never silently zeroes a comparator (that bug cost a false "pairs=0" once).
"""
import re
import sys

ROW = re.compile(r"^\[PF\] f=(\d+)\b")
KV = re.compile(r"([a-z_][a-z0-9_]*)=(\S+)")
INT = ("f", "pf", "phf", "ms", "kills", "en", "rs", "fs", "eb", "pr", "cr", "nb")
FLOAT = ("d", "gt", "phfr")
STATE = ("gt", "kills", "en", "rs", "fs", "pl", "eb", "pr", "cr", "nb", "bpos")
IDEAL = 1.0 / 60.0


def parse(path):
    out = []
    with open(path, encoding="utf-8", errors="replace") as fh:
        for ln in fh:
            if not ROW.match(ln):
                continue
            r = {}
            for k, v in KV.findall(ln):
                if k in INT:
                    r[k] = int(v)
                elif k in FLOAT:
                    r[k] = float(v)
                else:
                    r[k] = v
            r["raw"] = ln.rstrip("\n")
            out.append(r)
    return out


def ratio_report(tag, rows):
    if not rows:
        print("%s NO-ROWS" % tag)
        return
    d_ph = set()
    d_pf = set()
    d_ms = []
    for prev, cur in zip(rows, rows[1:]):
        d_ph.add((cur["phf"] - prev["phf"]) - (cur["f"] - prev["f"]))
        d_pf.add((cur["pf"] - prev["pf"]) - (cur["f"] - prev["f"]))
        d_ms.append(cur["ms"] - prev["ms"])
    last = rows[-1]
    print("%s rows=%d f=%d pf=%d phf=%d ms=%d" % (tag, len(rows), last["f"], last["pf"], last["phf"], last["ms"]))
    print("%s   phf-per-f delta set = %s (0 => ticks locked 1:1 to probe frames)" % (tag, sorted(d_ph)))
    print("%s   pf-per-f  delta set = %s" % (tag, sorted(d_pf)))
    print("%s   phf-f = %d   pf-f = %d" % (tag, last["phf"] - last["f"], last["pf"] - last["f"]))
    if d_ms:
        print("%s   ms step: min=%d max=%d  sum=%d" % (tag, min(d_ms), max(d_ms), sum(d_ms)))
    bad = [r["f"] for r in rows if abs(r["gt"] * 60.0 - r["pf"]) > 1.5]
    print("%s   frames where 60*Game.time != process_frames: n=%d first=%s" % (tag, len(bad), bad[:3]))


def delta_report(tag, rows):
    rows = [r for r in rows if "d" in r]
    if not rows:
        print("%s   d= column absent (older probe build)" % tag)
        return
    vals = [r["d"] for r in rows]
    over = [r["f"] for r in rows if abs(r["d"] - IDEAL) > 1e-6]
    print("%s   d(_process delta): distinct=%d min=%.6f max=%.6f sum=%.4f  vs 60*gt span=%.4f"
          % (tag, len(set(vals)), min(vals), max(vals), sum(vals), rows[-1]["gt"] - rows[0]["gt"]))
    print("%s   frames with d != 1/60: n=%d (%.2f%%) first=%s"
          % (tag, len(over), 100.0 * len(over) / len(rows), over[:3]))


def norm(key, v):
    # esig/bpos embed get_instance_id(); those numbers are per-process memory identity and
    # differ on frame 1 by construction, so they are masked before the "first divergence" scan.
    return re.sub(r"\d{9,}", "#", v) if key in ("esig", "bpos") else v


def first_diff(a, b, key):
    n = min(len(a), len(b))
    for i in range(n):
        if key not in a[i] or key not in b[i]:
            return None, "absent"
        if norm(key, a[i][key]) != norm(key, b[i][key]):
            return a[i]["f"], ""
    return None, "none-within-%d" % n


def main():
    a, b = parse(sys.argv[1]), parse(sys.argv[2])
    ctx = 5
    if "--context" in sys.argv:
        ctx = int(sys.argv[sys.argv.index("--context") + 1])
    ratio_report("A", a)
    ratio_report("B", b)
    delta_report("A", a)
    delta_report("B", b)
    n = min(len(a), len(b))
    dd = [a[i]["f"] for i in range(n) if "d" in a[i] and "d" in b[i] and a[i]["d"] != b[i]["d"]]
    print("--- d= cross-car equality (aligned by index): pairs=%d unequal=%d first=%s" % (n, len(dd), dd[:3]))
    print("--- first differing frame per column ---")
    for key in STATE + ("phf", "ms", "phfr", "esig"):
        f, note = first_diff(a, b, key)
        if note == "absent":
            continue
        print("  %-6s first=%s %s" % (key, "f=%d" % f if f is not None else "-", note if f is None else ""))
    if not a or not b:
        return
    cand = [first_diff(a, b, k)[0] for k in STATE]
    cand = [c for c in cand if c is not None]
    if not cand:
        return
    i = min((j for j in range(n) if a[j]["f"] in cand), default=None)
    if i is None:
        return
    print("--- context around first divergence (f=%d) ---" % a[i]["f"])
    for j in range(max(0, i - ctx), min(n, i + ctx + 1)):
        mark = "<<" if j == i else "  "
        print("%s f=%d | A: %s | B: %s" % (mark, a[j]["f"], a[j]["raw"][5:], b[j]["raw"][5:]))


if __name__ == "__main__":
    main()
