# -*- coding: utf-8 -*-
"""S47・票B 自证调试17：坏块按「是否走了 error 分支 / n_values / cbits」归类。
如果坏 np3/np4 块其实是解码器主动判错（洋红）或数值超限，那 np3 假设就是错的。
只读，纯标准库。"""
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402
from b5_astc_dbg8 import parse   # noqa: E402

ERRSIG = (255, 0, 255, 255)


def main():
    names = sys.argv[1:] or sorted({fn[:-5] for fn in os.listdir(st.DATA)
                                    if fn.endswith(".astc")})
    for name in names:
        ap = os.path.join(st.DATA, name + ".astc")
        bp = os.path.join(st.DATA, name + ".bmp")
        bx, by, aw, ah, _m = st.astc_header(ap)
        blob = open(ap, "rb").read()[16:]
        bw, bh, _bu, has_a, ref = st.read_bmp(bp)
        tx, ty = (aw + bx - 1) // bx, (ah + by - 1) // by
        if ty * tx * 16 > len(blob):
            tx, ty = (bw + bx - 1) // bx, (bh + by - 1) // by
        buck = defaultdict(int)
        nbad = 0
        for tyy in range(ty):
            for txx in range(tx):
                b16 = blob[(tyy * tx + txx) * 16:(tyy * tx + txx) * 16 + 16]
                cols = ac.decode_block(b16, None, bx, by)
                worst = 0
                for j in range(by):
                    y = ah - 1 - (tyy * by + j)
                    for i in range(bx):
                        x = txx * bx + i
                        if x >= bw or y < 0 or y >= bh:
                            continue
                        g = cols[j * bx + i]
                        r = ref[y * bw + x]
                        worst = max(worst, max(abs(g[0] - r[0]), abs(g[1] - r[1]),
                                               abs(g[2] - r[2])))
                if worst <= 1:
                    continue
                nbad += 1
                x128 = int.from_bytes(b16, "little")
                mode = x128 & 0x7FF
                if (mode & 0x1FF) == 0x1FC:
                    buck["void"] += 1
                    continue
                d = parse(b16, bx, by)
                err = sum(1 for c in cols if tuple(c) == ERRSIG)
                nv = sum(((m >> 2) + 1) * 2 for m in d["emods"]) if d["emods"] else 0
                key = ("np%d" % d["n_parts"],
                       "errpix" if err else ("short" if len(cols) < bx * by else "decoded"),
                       "nv%d" % nv, "cb%d" % d["cbits"], "dual%d" % int(bool(d["dual"])),
                       "lay%d" % d["layout"])
                buck[key] += 1
        print("== %s bad=%d/%d" % (name, nbad, tx * ty))
        for k, v in sorted(buck.items(), key=lambda kv: -kv[1])[:12]:
            print("     %-6d %s" % (v, k))


if __name__ == "__main__":
    main()
