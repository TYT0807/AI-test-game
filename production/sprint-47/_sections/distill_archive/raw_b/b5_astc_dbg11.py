# -*- coding: utf-8 -*-
"""S47・票B 自证调试11：按 (nparts, base_mode, dual, pbit) 交叉统计通过/失败。
目的：判定失败究竟集中在「多分区」本身，还是集中在 extra_cem(bm!=0)
或 dual-plane(平面选择位) 这类具体分支。只读，纯标准库。"""
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402


def fields(b16):
    x = int.from_bytes(b16, "little")
    s = ac._BS(x)
    mode = s.rb(11)
    if (mode & 0x1FF) == 0x1FC:
        return {"cls": "void"}
    if mode & 1 or mode & 2:
        if mode & 8:
            layout = (3 if not (mode & 0x100) else 4) if (mode & 4) else 2
        else:
            layout = 1 if (mode & 4) else 0
    else:
        if mode & 0x100:
            layout = 9 if not (mode & 0x80) else (8 if (mode & 0x20) else 7)
        else:
            layout = 6 if (mode & 0x80) else 5
    r = (mode >> 4) & 1
    r |= (mode & 3) << 1 if layout < 5 else (mode & 0xC) >> 1
    a5 = (mode >> 5) & 3
    b7 = (mode >> 7) & 3
    b1 = (mode >> 7) & 1
    dims = {0: (b7 + 4, a5 + 2), 1: (b7 + 8, a5 + 2), 2: (a5 + 2, b7 + 8),
            3: (a5 + 2, b1 + 6), 4: (b1 + 2, a5 + 2), 5: (12, a5 + 2),
            6: (a5 + 2, 12), 7: (6, 10), 8: (10, 6),
            9: (a5 + 6, ((mode >> 9) & 3) + 6)}
    pw, ph = dims[layout]
    dual = (layout != 9) and bool(mode & 0x400)
    pbit = (layout != 9) and bool(mode & 0x200)
    mw = ([9, 11, 15, 19, 23, 31] if pbit else [1, 2, 3, 4, 5, 7])[r - 2]
    enc = ac.ENCODING_MAP[mw]
    nwb = ac._enc_bitlen(enc, pw * ph * (2 if dual else 1))
    n_parts = s.rb(2) + 1
    if n_parts == 1:
        s.rb(4)
        base = 0
    else:
        s.rb(10)
        base = s.rb(6)
    out = {"cls": "normal", "nparts": n_parts, "bm": base & 3,
           "dual": int(dual), "pbit": int(pbit), "em0": (base >> 2) if n_parts > 1 else -1}
    return out


def main():
    names = sys.argv[1:] or sorted({fn[:-5] for fn in os.listdir(st.DATA)
                                   if fn.endswith(".astc")})
    tab = defaultdict(lambda: [0, 0])
    agg = defaultdict(lambda: [0, 0, 0, 0])
    nudges = []
    short = {}
    px = defaultdict(lambda: [0, 0])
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
        for tyy in range(ty):
            for txx in range(tx):
                off = (tyy * tx + txx) * 16
                b16 = blob[off:off + 16]
                f = fields(b16)
                cols = ac.decode_block(b16, None, bx, by)
                if len(cols) < bx * by:
                    short[("/".join(str(k) for k in
                                    (f["cls"], f.get("nparts", 0), f.get("bm", 0))),
                           name)] = (len(cols), b16.hex())
                    continue
                bad = 0
                n = 0
                mx = 0
                hist = []
                for j in range(by):
                    y = h - 1 - (tyy * by + j)
                    for i in range(bx):
                        x = txx * bx + i
                        if x >= bw or y < 0 or y >= bh:
                            continue
                        r, g, b, a = cols[j * bx + i]
                        rr, gr, br, ar = ref[y * bw + x]
                        d = max(abs(r - rr), abs(g - gr), abs(b - br))
                        if has_a:
                            d = max(d, abs(a - ar))
                        n += 1
                        if d > 1:
                            bad += 1
                        hist.append(d)
                        mx = max(mx, d)
                key = (f["cls"], f.get("nparts", 0), f.get("bm", 0),
                       f.get("dual", 0), f.get("pbit", 0))
                tab[key][1] += 1
                tab[key][0] += 1 if bad else 0
                g = agg[key]
                g[0] += 1 if bad else 0
                g[1] += 1 if mx > 16 else 0
                g[2] += 1 if 1 < mx <= 16 else 0
                g[3] += 1
                px[key][1] += n
                px[key][0] += bad
                if bad and mx <= 16 and len(nudges) < 4000:
                    yy = h - 1 - tyy * by
                    nudges.append((name, f.get("nparts", 0), mx, cols[0],
                                 ref[yy * bw + txx * bx] if 0 <= yy < bh else None))
    if short:
        print("=== 解码返回像素数不足 ===")
        for k, v in list(short.items())[:10]:
            print("   ", k, v)
    print("%-24s %7s %7s %6s | %7s %7s %6s | %7s %7s"
          % ("cls/np/bm/dual/pbit", "bad_blk", "all_blk", "bad%", "gross>16", "nudge", "gross%",
             "bad_px", "all_px"))
    for key, (b, t) in sorted(tab.items(), key=lambda kv: (-kv[1][0] / max(1, kv[1][1]))):
        pb, pa = px[key]
        a = agg[key]
        print("%-24s %7d %7d %5.1f%% | %8d %7d %5.1f%% | %7d %7d"
              % ("/".join(str(k) for k in key), b, t, 100.0 * b / max(1, t),
                 a[1], a[2], 100.0 * a[1] / max(1, a[0]), pb, pa))
    from collections import Counter
    print("=== nudge (2<=maxd<=16) 样本的 (解码值 - 答案值) 通道差分布 ===")
    dd = Counter()
    for nm, np_, mx, got, want in nudges[:1500]:
        if got and want:
            dd[tuple(got[i] - want[i] for i in range(3))] += 1
    for k, v in dd.most_common(12):
        print("   %-16s %d" % (str(k), v))
    print("   样本数=%d" % len(nudges))


if __name__ == "__main__":
    main()
