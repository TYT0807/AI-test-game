# -*- coding: utf-8 -*-
"""S47・票B 自证调试10：统计 _select_partition 的「可达分区图」退化程度。
若大量 seed 给出全 0 / 无 x 依赖 / 无 y 依赖的图，则 seed->系数 的移位配对错。
同时打印 a、b 的线性系数分布。只读，纯标准库。"""
import os
import sys
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402


def coeffs(seed, nparts, bx, by, small):
    """复刻 _select_partition 内部，返回 (A1,B1,K1,A2,B2,K2) 即 a、b 对 x、y 的系数。"""
    s = seed & ac._M32
    if small:
        pass
    s = (s + (nparts - 1) * 1024) & ac._M32
    rnum = ac._hash52(s)
    v = [0] * 12
    for i, sh in enumerate((0, 4, 8, 12, 16, 20, 24, 28, 18, 22, 26)):
        v[i] = (rnum >> sh) & 0xF
    v[11] = ((rnum >> 30) | ((rnum << 2) & ac._M32)) & 0xF
    v = [q * q for q in v]
    if s & 1:
        sh1 = 4 if (s & 2) else 5
        sh2 = 6 if nparts == 3 else 5
    else:
        sh1 = 6 if nparts == 3 else 5
        sh2 = 4 if (s & 2) else 5
    sh3 = sh1 if (s & 0x10) else sh2
    for i in (0, 2, 4, 6):
        v[i] >>= sh1
    for i in (1, 3, 5, 7):
        v[i] >>= sh2
    for i in (8, 9, 10, 11):
        v[i] >>= sh3
    return (v[0], v[1], (rnum >> 14) & 0x3F, v[2], v[3], (rnum >> 10) & 0x3F,
            sh1, sh2, sh3)


def main():
    bx = by = int(sys.argv[1]) if len(sys.argv) > 1 else 4
    nparts = int(sys.argv[2]) if len(sys.argv) > 2 else 2
    small = (bx * by) < 32
    maps = {}
    deg = Counter()
    for seed in range(1024):
        rows = ["".join(str(ac._select_partition(seed, i, j, 0, nparts, small))
                        for i in range(bx)) for j in range(by)]
        pm = "/".join(rows)
        maps[pm] = maps.get(pm, 0) + 1
        if set(pm.replace("/", "")) == {"0"}:
            deg["all0"] += 1
        c = coeffs(seed, nparts, bx, by, small)
        if c[0] == 0 and c[3] == 0:
            deg["no_x_dep_at_all"] += 1
        if c[1] == 0 and c[4] == 0:
            deg["no_y_dep_at_all"] += 1
        if c[0] == c[3] and c[1] == c[4]:
            deg["parallel(a==b slopes)->all0_or_all1"] += 1
    print("nparts=%d %dx%d small=%s: distinct maps=%d / 1024 seeds" % (nparts, bx, by, small, len(maps)))
    for k, n in deg.most_common():
        print("   %-40s %d" % (k, n))
    print("   出现次数最多的 5 张图:")
    for pm, n in sorted(maps.items(), key=lambda kv: -kv[1])[:5]:
        print("      x%-4d %s" % (n, pm))
    # 对照：官方 spec 里 seed=0 与 seed=1 的 4x4 二分区图应当是「斜分」而非全 0
    print("   seed=0:", ["".join(str(ac._select_partition(0, i, j, 0, nparts, small))
                              for i in range(bx)) for j in range(by)])
    print("   seed=1:", ["".join(str(ac._select_partition(1, i, j, 0, nparts, small))
                              for i in range(bx)) for j in range(by)])


if __name__ == "__main__":
    main()
