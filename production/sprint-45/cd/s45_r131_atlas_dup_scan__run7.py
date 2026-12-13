# -*- coding: utf-8 -*-
# r131：在架 v3b 与交付件 v4 的逐格重复结构对扫（A／B 取舍的机检依据）＋ 帧表工坊 v2 尺本体身份
import io, os, time, hashlib, collections

ROOT = r"D:/Create/Game/test-1"


def ident(p):
    b = io.open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


from PIL import Image

CANDS = [("在架 v3b", "resources/texture/hero128_atlas.png"),
         ("交付件 v4", "_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png"),
         ("cd 受控 v4", "production/sprint-45/cd/hero128_atlas_v4__run1.png")]
for tag, rel in CANDS:
    p = os.path.join(ROOT, rel)
    if not os.path.exists(p):
        print("%s(%s) 缺件" % (tag, rel))
        continue
    m, by, lf, cr = ident(p)
    im = Image.open(p).convert("RGBA")
    W = im.size[0] // 4
    H = im.size[1] // 6
    tab = collections.OrderedDict()
    ncell = {}
    for r in range(6):
        for c in range(4):
            box = (c * W, r * H, c * W + W, r * H + H)
            sub = im.crop(box)
            tab["r%dc%d" % (r, c)] = hashlib.md5(sub.tobytes()).hexdigest()[:8]
            ncell["r%dc%d" % (r, c)] = len(frozenset(q[:3] for q in sub.getdata() if q[3] > 0))
    g = collections.defaultdict(list)
    for k, v in tab.items():
        g[v].append(k)
    dups = {v: ks for v, ks in g.items() if len(ks) > 1}
    print("== %s・%s /%dB・%dx%d・格 %dx%d ==" % (tag, m, by, im.size[0], im.size[1], W, H))
    print("   格数=%d・不同像素=%d・重复组=%d" % (len(tab), len(set(tab.values())), len(dups)))
    for v, ks in sorted(dups.items(), key=lambda x: -len(x[1])):
        print("   🔴 %s：%s" % (v, ",".join(ks)))
    print("   逐行不同像素数：r0=%d r1=%d r2=%d r3=%d r4=%d r5=%d" % tuple(
        len(set(tab["r%dc%d" % (r, c)] for c in range(4))) for r in range(6)))
    print("   逐行格色数（min-max）：%s" % " ".join("r%d[%d-%d]" % (
        r, min(ncell["r%dc%d" % (r, c)] for c in range(4)),
        max(ncell["r%dc%d" % (r, c)] for c in range(4))) for r in range(6)))
    if tag == "交付件 v4":
        io.open(os.path.join(ROOT, "_tmp/s45_r131_v4_cells.txt"), 'wb').write(
            u"\n".join(u"%s=%s colors=%d" % (k, tab[k], ncell[k]) for k in tab).encode('utf-8'))
        print("   （逐格明细已落 _tmp/s45_r131_v4_cells.txt・gitignored）")

print("\n== 帧表工坊 v2 尺本体 ==")
qp = os.path.join(ROOT, "_tools/spr42_gemini_inbox/wf_TK_v4_union_bound_gate_v2.py")
m, by, lf, cr = ident(qp)
print("   %s /%dB /LF%d /CR%d・mtime %s" % (m, by, lf, cr,
      time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(qp))) if False else "-"))
tp = io.open(qp, encoding='utf-8').read()
for kw in ("N/A-BY-DESIGN", "y0", "77f632fd", "def arm", "FIXED", "43", "257", "newline"):
    print("   关键词 %-14s 命中=%d" % (kw, tp.count(kw)))
print("   旧 _r2/ubgate_run1.txt 已删＝%s" % (not os.path.exists(
    os.path.join(ROOT, "_tools/spr42_gemini_inbox/_r2/ubgate_run1.txt"))))
print("\nDONE r131")
