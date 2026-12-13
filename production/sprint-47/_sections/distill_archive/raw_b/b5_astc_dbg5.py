# -*- coding: utf-8 -*-
"""S47・票B 自证调试5：按块参数聚类失败块，定位坏在哪一类。
对每件测试图逐块解码，记录 (layout,r,pbit,dual,nparts,emods,wenc,cbits,budget)
与该块是否超差，然后按各字段分组统计失败率，输出全失败的字段值。只读。"""
import os
import sys
from collections import defaultdict

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402


def block_fields(b16):
    x = int.from_bytes(b16, "little")
    s = ac._BS(x)
    mode = s.rb(11)
    f = {"mode": mode}
    if (mode & 0x1FF) == 0x1FC:
        f["cls"] = "void"
        return f
    if (mode & 0xF) == 0 or ((mode & 3) == 0 and (mode & 0x1C0) == 0x1C0):
        f["cls"] = "reserved"
        return f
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
    nwv = pw * ph * (2 if dual else 1)
    nwb = ac._enc_bitlen(enc, nwv)
    f.update(cls="normal", layout=layout, r=r, pw=pw, ph=ph, dual=int(dual),
             pbit=int(pbit), mw=mw, wenc=enc[0] + str(enc[1]), nwb=nwb)
    n_parts = s.rb(2) + 1
    if n_parts == 1:
        emods = [s.rb(4)]
        base = 0
    else:
        s.rb(10)
        base = s.rb(6)
        emods = [0] * n_parts
    bm = base & 3
    non = nwb + s.n
    ex = ({2: 2, 3: 5, 4: 8}[n_parts] if n_parts > 1 else 0) if bm else 0
    non += ex
    psb = 2 if dual else 0
    non += psb
    cbits = 128 - non
    s.rb(cbits)
    s.rb(psb)
    if bm:
        s.rb(ex)
    f["budget"] = int((s.n + nwb) == 128)
    f["nparts"] = n_parts
    f["emods"] = ",".join(str(e) for e in emods)
    f["cbits"] = cbits
    return f


def main():
    names = sys.argv[1:] or sorted({fn[:-5] for fn in os.listdir(st.DATA)
                                   if fn.endswith(".astc")})
    agg = defaultdict(lambda: [0, 0])
    per_file = {}
    worst_fields = []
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
        nbad = ntot = 0
        for tyy in range(ty):
            for txx in range(tx):
                off = (tyy * tx + txx) * 16
                b16 = blob[off:off + 16]
                f = block_fields(b16)
                cols = ac.decode_block(b16, None, bx, by)
                bad = 0
                m = 0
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
                        m = max(m, d)
                        if d > 1:
                            bad += 1
                nbad += 1 if bad else 0
                ntot += 1
                for k in ("cls", "layout", "r", "pw", "ph", "dual", "pbit", "wenc",
                          "nparts", "emods", "cbits", "budget"):
                    if k in f:
                        agg[(k, str(f[k]))][1] += 1
                        agg[(k, str(f[k]))][0] += 1 if bad else 0
                if bad and len(worst_fields) < 12 and m > 40:
                    worst_fields.append((name, txx, tyy, m, bad, f))
        per_file[name] = (nbad, ntot)
        print("%-20s bad_blocks=%d/%d" % (name, nbad, ntot), flush=True)
    print("\n=== 按字段失败率（只列失败块>0 的） ===")
    for (k, v), (bad, tot) in sorted(agg.items(), key=lambda kv: -kv[1][0] / max(1, kv[1][1])):
        if bad:
            print("   %-8s=%-10s bad=%-6d/%-6d %.1f%%" % (k, v, bad, tot, 100.0 * bad / tot))
    print("\n=== 高差样本块 ===")
    for nm, txx, tyy, m, bad, f in worst_fields[:8]:
        print("   %s blk(%d,%d) maxd=%d badpx=%d %s" % (nm, txx, tyy, m, bad, f))


if __name__ == "__main__":
    main()
