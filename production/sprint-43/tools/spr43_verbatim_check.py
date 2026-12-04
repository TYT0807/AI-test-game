#!/usr/bin/env python3
# SPR43 §5「尺子等价性」的逐字等值自检：我对 S42 Goertzel 原式的拷贝，除函数名外必须一字节不差。
# 依据 SPR43_验证口径.md:127「凡标『逐字』的引用，交付前必须程序化等值比对，并把 True/False ＋ 两侧长度写在引用旁」。
# 跑法：python production/sprint-43/tools/spr43_verbatim_check.py     （不等则 rc=1）
import io
import os
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))

SRC = os.path.join(ROOT, "_tools", "spr42_measure", "sfx_band_edge.py")
SRC_RANGE = (61, 69)  # def goertzel ... return（grep -n "def goertzel" 坐实）
MINE = os.path.join(HERE, "spr43_band_edge.py")


def lines(p):
    if not os.path.isfile(p):
        raise SystemExit("缺文件 %s" % p)
    return io.open(p, encoding="utf-8").read().split("\n")


def main():
    src = lines(SRC)
    target = sys.argv[1] if len(sys.argv) > 1 else MINE
    mine = lines(target)
    i = [n for n, l in enumerate(mine) if "def goertzel_ref" in l]
    if len(i) != 1:
        raise SystemExit("锚点不唯一：%s 命中 %d" % (target, len(i)))
    start = i[0]
    body = [l.replace("def goertzel_ref(", "def goertzel(") for l in mine[start:start + 10]]
    body = [x for x in body if not x.lstrip().startswith('"""')]
    orig = src[SRC_RANGE[0] - 1:SRC_RANGE[1]]
    a, b = "".join(orig), "".join(body)
    print("SRC %s:%d-%d  rows=%d  chars=%d" % (SRC, SRC_RANGE[0], SRC_RANGE[1], len(orig), len(a)))
    print("MINE %s def@%d  rows=%d  chars=%d" % (target, start + 1, len(body), len(b)))
    same = a == b
    print("EQUAL= %s  len %d %d  rows %d %d" % (same, len(a), len(b), len(orig), len(body)))
    if not same:
        for n, (x, y) in enumerate(zip(orig, body)):
            if x != y:
                print("FIRST-DIFF row %d\n  src : %r\n  mine: %r" % (n + 1, x, y))
                break
        print("ABORT 逐字等值不成立")
        return 1
    print("OK 除函数名外逐字等值成立")
    return 0


if __name__ == "__main__":
    sys.exit(main())
