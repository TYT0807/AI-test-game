#!/usr/bin/env python3
# L2/L3 layer comparator per SPR43_主理人裁定_VE拆三层与D9数法钉死.md §1.
# L2 (discrete identity) fields are never masked: same load/frames/flags -> 1 diff = FAIL.
# L3 (continuous) fields report magnitude only; hp is printed on its own line, never folded into "other".
# Occurrences are bucketed by the log line's [TAG] prefix so two formats of the same field
# (room="(0, 2)" vs room="(0,2)") can never be aligned against each other.
# Usage: python spr43_l2state.py <carA.log> <carB.log>
import io
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

PIN = ["state", "floor", "room", "cell", "kills", "enemies", "doors", "dead", "locked",
       "cleared", "weapon", "skill", "mag", "dir", "neighbors", "neighbor", "kind",
       "rooms", "seed", "self_consistent", "resonance"]
CONT = ["pos", "player", "camera", "t", "scale", "from", "d"]
NUM = re.compile(r"-?\d+(?:\.\d+)?")
FIELD = re.compile(r"(?<![A-Za-z0-9_])([A-Za-z_][A-Za-z0-9_]*)=")
TAG = re.compile(r"^\s*\[([A-Za-z0-9-]+)\]")


def grab(path, names):
    out = {}
    with io.open(path, encoding="utf-8", errors="replace") as fh:
        for lineno, line in enumerate(fh, 1):
            m = TAG.match(line)
            tag = m.group(1) if m else "-"
            for f in FIELD.finditer(line):
                if f.group(1) not in names:
                    continue
                val = re.match(r"\([^)]*\)|\S+", line[f.end():])
                out.setdefault((tag, f.group(1)), []).append((lineno, val.group(0) if val else "", line.strip()))
    return out


def compare(a, b, names, numeric):
    rows = []
    keys = sorted(set(a) | set(b))
    for key in keys:
        xa, xb = a.get(key, []), b.get(key, [])
        k = min(len(xa), len(xb))
        bad = 0
        first = None
        deltas = []
        for i in range(k):
            if numeric:
                na, nb = NUM.findall(xa[i][1]), NUM.findall(xb[i][1])
                same = na == nb
                deltas.extend(abs(float(x) - float(y)) for x, y in zip(na, nb))
            else:
                same = xa[i][1] == xb[i][1]
            if not same:
                bad += 1
                if first is None:
                    first = (xa[i][0], xa[i][1], xb[i][1], xa[i][2])
        if k or len(xa) != len(xb):
            rows.append((key, k, len(xa), len(xb), bad, first, deltas))
    return rows


def fmt(rows, verdict):
    printed = 0
    for key, k, na, nb, bad, first, deltas in rows:
        tag, field = key
        if na != nb:
            printed += 1
            print("  FAIL field=%-14s tag=%-12s count A=%d B=%d changed=%d first@logline=%d"
                  % (field, tag, na, nb, bad + abs(na - nb), first[0] if first else -1))
        elif bad:
            printed += 1
            if verdict:
                print("  FAIL field=%-14s tag=%-12s pairs=%-4d changed=%-4d first@logline=%d A=%s B=%s | %s"
                      % (field, tag, k, bad, first[0], first[1], first[2], first[3][:90]))
            else:
                print("  field=%-14s tag=%-12s pairs=%-5d unequal=%-5d (%.1f%%) max=%s mean=%s first@logline=%d"
                      % (field, tag, k, bad, 100.0 * bad / k if k else 0.0,
                         "%.4f" % max(deltas) if deltas else "0",
                         "%.4f" % (sum(deltas) / len(deltas)) if deltas else "0", first[0]))
        else:
            print("  ok   field=%-14s tag=%-12s pairs=%-4d changed=0" % (field, tag, k))
    return printed


def main():
    if len(sys.argv) != 3:
        print("usage: spr43_l2state.py A.log B.log")
        sys.exit(2)
    pa, pb = sys.argv[1], sys.argv[2]
    print("== L2 (pinned, verbatim, %d field names) ==" % len(PIN))
    failed = compare(grab(pa, PIN), grab(pb, PIN), PIN, False)
    print("L2-BUCKETS visited=%d non-equal=%d" % (
        len(failed), sum(1 for r in failed if r[4] or r[2] != r[3])))
    print("-- L2 failures (1 diff = FAIL) --")
    fmt([r for r in failed if r[4] or r[2] != r[3]], True)
    print("-- L2 ok --")
    fmt([r for r in failed if not r[4] and r[2] == r[3]], True)
    print("== L3 (continuous, magnitude only, no threshold) ==")
    fmt(compare(grab(pa, CONT), grab(pb, CONT), CONT, True), False)
    print("== hp (L3, printed alone per ruling) ==")
    fmt(compare(grab(pa, ["hp"]), grab(pb, ["hp"]), ["hp"], True), False)


main()
