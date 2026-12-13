# -*- coding: utf-8 -*-
"""S47・票B 自证调试13：分区「重标注」假设扫描。
footprint_4x4 的事实：端点、权重、位预算都对，唯一错误是分区 0/1 整体互换。
于是把 _select_partition 的输出按候选置换（恒等/反序/轮转）重标注，
逐件统计「完全正确的块数」，看哪种置换能吃下 nparts=2/3/4。只读，纯标准库。"""
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

ORIG = ac._select_partition
PERM_NAMES = ["identity", "reverse", "rot+1", "rot+2", "x_only_swap"]
PERMS = {
    "identity": lambda p, n: p,
    "reverse": lambda p, n: n - 1 - p,
    "rot+1": lambda p, n: (p + 1) % n,
    "rot+2": lambda p, n: (p + 2) % n,
    "x_only_swap": lambda p, n: (1 - p) if n == 2 else p,
}


def main():
    names = sys.argv[1:] or sorted({fn[:-5] for fn in os.listdir(st.DATA)
                                   if fn.endswith(".astc")})
    grand = defaultdict(lambda: [0, 0])
    by_np = defaultdict(lambda: [0, 0])
    for name in names:
        ap = os.path.join(st.DATA, name + ".astc")
        bp = os.path.join(st.DATA, name + ".bmp")
        try:
            bx, by, aw, ah, _m = st.astc_header(ap)
            blob = open(ap, "rb").read()[16:]
            bw, bh, _bu, has_a, ref = st.read_bmp(bp)
        except Exception as ex:
            print("skip %s: %s" % (name, ex))
            continue
        w, h = (aw, ah) if ((aw + bx - 1) // bx) * ((ah + by - 1) // by) * 16 <= len(blob) \
            else (bw, bh)
        tx = (w + bx - 1) // bx
        ty = (h + by - 1) // by
        blocks = []
        for tyy in range(ty):
            for txx in range(tx):
                off = (tyy * tx + txx) * 16
                b16 = blob[off:off + 16]
                want = []
                for j in range(by):
                    y = h - 1 - (tyy * by + j)
                    for i in range(bx):
                        x = txx * bx + i
                        if x >= bw or y < 0 or y >= bh:
                            continue
                        want.append((j * bx + i, ref[y * bw + x]))
                if want:
                    blocks.append((b16, want))
        n_mp = sum(1 for b16, _ in blocks
                   if ((int.from_bytes(b16, "little") >> 11) & 3) + 1 > 1)
        line = []
        for pname in PERM_NAMES:
            fn = PERMS[pname]
            ac._select_partition = (lambda seed, x, y, z, nparts, small, _f=fn:
                                    _f(ORIG(seed, x, y, z, nparts, small), nparts)
                                    if nparts > 1 else 0)
            ok = 0
            ok_mp = 0
            for b16, want in blocks:
                np_ = ((int.from_bytes(b16, "little") >> 11) & 3) + 1
                mode = int.from_bytes(b16, "little") & 0x7FF
                if (mode & 0x1FF) == 0x1FC:
                    np_ = 1
                cols = ac.decode_block(b16, None, bx, by)
                good = len(cols) >= bx * by
                if good:
                    for idx, r in want:
                        g = cols[idx]
                        if max(abs(g[0] - r[0]), abs(g[1] - r[1]),
                               abs(g[2] - r[2])) > 1 or (has_a and abs(g[3] - r[3]) > 1):
                            good = False
                            break
                ok += 1 if good else 0
                if np_ > 1:
                    ok_mp += 1 if good else 0
            grand[pname][0] += ok
            grand[pname][1] += len(blocks)
            by_np[pname][0] += ok_mp
            by_np[pname][1] += n_mp
            line.append("%s=%d/%d" % (pname, ok, len(blocks)))
        ac._select_partition = ORIG
        print("%-24s blocks=%-6d multi=%-6d %s" % (name, len(blocks), n_mp, "  ".join(line)),
              flush=True)
    print("\n=== 汇总 ===")
    for p in PERM_NAMES:
        a, b = grand[p]
        c, d = by_np[p]
        print("   %-12s all=%d/%d (%.1f%%)   multi-partition=%d/%d (%.1f%%)"
              % (p, a, b, 100.0 * a / max(1, b), c, d, 100.0 * c / max(1, d)))


if __name__ == "__main__":
    main()
