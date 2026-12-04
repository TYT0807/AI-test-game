#!/usr/bin/env python3
# SPR43 V-E ⑤ 的取数件：两车日志按「四条逐字锚点 ＋ 数值掩码签名集」比对，⛔ 拿整份日志逐字节当判据。
# 跑法：python production/sprint-43/tools/spr43_maskcmp.py <logA> <logB>
# 掩码口径正本见 production/sprint-43/SPR43_验证口径.md:104（s/-?\d+(\.\d+)?/#/g 后取模式集合做差集）。
import difflib
import io
import os
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
NUM = re.compile(r"-?\d+(\.\d+)?")
ANCHORS = (
    "[SMOKE] validate problems=",
    "[SMOKE-META] fingerprint",
    "done checked=",
)


def rd(p):
    if not os.path.isfile(p):
        raise SystemExit("缺文件 %s" % p)
    return io.open(p, encoding="utf-8", errors="replace").read().split("\n")


def mask(lines):
    return [NUM.sub("#", l) for l in lines]


def diffcount(a, b):
    n = 0
    for tag, i1, i2, j1, j2 in difflib.SequenceMatcher(None, a, b).get_opcodes():
        if tag != "equal":
            n += max(i2 - i1, j2 - j1)
    return n


def anchor_rows(lines, key):
    return [l for l in lines if key in l]


def main():
    if len(sys.argv) < 3:
        raise SystemExit("用法：spr43_maskcmp.py <logA> <logB>")
    A, B = rd(sys.argv[1]), rd(sys.argv[2])
    ma, mb = mask(A), mask(B)
    print("A=%s  lines=%d" % (sys.argv[1], len(A)))
    print("B=%s  lines=%d" % (sys.argv[2], len(B)))
    print("原始行数差 = %d ｜ 原始不等行 = %d" % (len(A) - len(B), diffcount(A, B)))
    print("② 掩码后按序不等行 = %d" % diffcount(ma, mb))
    sa, sb = set(x for x in ma if x.strip()), set(x for x in mb if x.strip())
    only_a, only_b = sorted(sa - sb), sorted(sb - sa)
    print("⑤ 掩码签名集：A=%d 类 B=%d 类 ｜ 单边 A=%d B=%d ｜ 合计 %d 类" % (
        len(sa), len(sb), len(only_a), len(only_b), len(only_a) + len(only_b)))
    for x in only_a[:12]:
        print("   只在A: %s" % x[:110])
    for x in only_b[:12]:
        print("   只在B: %s" % x[:110])
    print("--- 四条逐字锚点")
    for k in ANCHORS:
        ra, rb = anchor_rows(A, k), anchor_rows(B, k)
        print("%-26s A=%d 行 B=%d 行 ｜ 逐字等值=%s" % (k, len(ra), len(rb), ra == rb))
        for x in ra[:3]:
            print("     A| %s" % x[:104])
        if ra != rb:
            for x in rb[:3]:
                print("     B| %s" % x[:104])
    for k in ("[ERR]", "ok=false"):
        print("%-26s A=%d B=%d" % (k, sum(x.count(k) for x in A), sum(x.count(k) for x in B)))
    if only_a or only_b:
        verdict = "MASK-DIVERGE(需对白名单)"
    elif diffcount(ma, mb) == 0:
        verdict = "MASK-EQUAL(按序也全等)"
    else:
        verdict = "MASK-SET-EQUAL(集合全等，按序仍差 %d 行)" % diffcount(ma, mb)
    print("判定 = %s" % verdict)
    return 0


if __name__ == "__main__":
    sys.exit(main())
