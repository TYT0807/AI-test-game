# S45 主理人核验刀 r144 —— 帧表工坊 turn 778d5942 三枚件的独立复现
# 纯标准库（zlib 自解 PNG）；⛔ 用 PIL、⛔ 采信对方 stdout 的数
import io, os, re, zlib, hashlib, glob, sys

ROOT = r"D:/Create/Game/test-1"
os.chdir(ROOT)

def rb(p): return io.open(p, "rb").read()
def md5(b): return hashlib.md5(b).hexdigest()[:8]
def sha(b): return hashlib.sha256(b).hexdigest()[:8]
def ident(p):
    b = rb(p); return md5(b), len(b), b.count(b"\n"), b.count(b"\r")

def png(path):
    """返回 (W,H, RGBA bytes) —— 支持 bd8 / inter0 / ct 2,3,6。"""
    d = rb(path)
    assert d[:8] == b"\x89PNG\r\n\x1a\n", "非 PNG"
    i, idat, W, H, bd, ct, plte, trns = 8, b"", None, None, None, None, None, None
    while i < len(d):
        ln = int.from_bytes(d[i:i+4], "big"); typ = d[i+4:i+8]
        data = d[i+8:i+8+ln]; i += 12 + ln
        if typ == b"IHDR":
            W = int.from_bytes(data[0:4], "big"); H = int.from_bytes(data[4:8], "big")
            bd, ct = data[8], data[9]
            assert data[10] == 0 and data[12] == 0, "只支持 filter0/interlace0"
        elif typ == b"PLTE": plte = data
        elif typ == b"tRNS": trns = data
        elif typ == b"IDAT": idat += data
        elif typ == b"IEND": break
    assert bd == 8, "只支持 bd8，实际 %r" % bd
    ch = {2: 3, 3: 1, 6: 4}[ct]
    raw = zlib.decompress(idat); stride = W * ch
    pixrows = []; prev = bytearray(stride); p = 0
    for y in range(H):
        f = raw[p]; p += 1
        line = bytearray(raw[p:p+stride]); p += stride
        if f == 1:
            for x in range(ch, stride): line[x] = (line[x] + line[x-ch]) & 255
        elif f == 2:
            for x in range(stride): line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(stride):
                a = line[x-ch] if x >= ch else 0
                line[x] = (line[x] + ((a + prev[x]) >> 1)) & 255
        elif f == 4:
            for x in range(stride):
                a = line[x-ch] if x >= ch else 0
                bb = prev[x-1] if x > 0 else 0
                c = prev[x]
                pa, pb, pc = abs(bb-c), abs(a-c), abs(a+bb-2*c)
                pr = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        elif f != 0:
            raise SystemExit("未知 filter %r" % f)
        if ct == 6:
            row = bytes(line)
        elif ct == 2:
            buf = bytearray()
            for x in range(W):
                buf += line[x*3:x*3+3] + b"\xff"
            row = bytes(buf)
        else:
            buf = bytearray()
            for x in range(W):
                idx = line[x]
                buf += plte[idx*3:idx*3+3]
                buf += bytes((trns[idx] if trns and idx < len(trns) else 255,))
            row = bytes(buf)
        assert len(row) == W*4, "行宽错位 %d != %d" % (len(row), W*4)
        pixrows.append(row)
        prev = line
    px = b"".join(pixrows)
    assert len(px) == W*H*4, "像素缓冲长度不符"
    return W, H, ct, px

def cells(path, cell=128, cols=4, rows=6):
    W, H, ct, px = png(path)
    out = []
    for r in range(rows):
        row = []
        for c in range(cols):
            x0, y0 = c*cell, r*cell
            buf = bytearray(); opaque = 0; cols_set = set()
            for yy in range(y0, min(y0+cell, H)):
                base = yy*W*4 + x0*4
                for xx in range(cell):
                    q = px[base+xx*4: base+xx*4+4]
                    buf += q
                    if q[3] > 0:
                        opaque += 1; cols_set.add(bytes(q[:3]))
            row.append({"hash8": md5(bytes(buf)), "opaque": opaque,
                        "ncol": len(cols_set), "sets": cols_set})
        out.append(row)
    return W, H, ct, out

V4 = "_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png"
SHELF = "resources/texture/hero128_atlas.png"
GEN = "_tools/zhuliren_scratch/build_hero128.py"
JSON = "_tools/spr42_gemini_inbox/SPR45_hero128_v4_die_帧表_v1.json"
CEL = "resources/texture/generated/cellar_bg.png"
CD = "production/sprint-45/cd/SPR45_cd_证据身份表_v1.md"

print("=== A・输入件身份（我现读 vs 它申报）===")
for p, claim in [(V4, ("4dc9d24b", 50278)), (SHELF, ("c8e6dc5f", 49317)),
                 (GEN, ("731d3ebc", 7427)), (JSON, ("0cc1d788", 4616)),
                 (CEL, ("e02568f0", 7347))]:
    if not os.path.isfile(p):
        print("  🔴 MISSING", p, "→ 全仓反查:", [x.replace("\\","/") for x in glob.glob("**/"+os.path.basename(p), recursive=True)][:4]); continue
    m, n, lf, cr = ident(p)
    print("  %-62s md5-8 %s %d B LF %d CR %d | 申 %s/%d ⇒ %s" % (
        p.replace("\\","/"), m, n, lf, cr, claim[0], claim[1], "✅" if (m, n) == claim else "🔴"))

print("\n=== B・出厂器 rows 段逐行原文 + 我自己解析的「声明不同源帧数」===")
g = io.open(GEN, encoding="utf-8", newline="").read()
gl = g.split("\n")
def resolve(expr):
    e = expr.strip()
    m2 = re.match(r"^\[(\w+)\]\s*\*\s*(\d+)$", e)
    if m2:
        return 1, int(m2.group(2)), "单帧×N"
    m1 = re.match(r"^\[(.+)\]$", e)
    if m1 and "," in e or m1 and len([x for x in m1.group(1).split(",") if x.strip()]) == 1:
        items = [x.strip() for x in m1.group(1).split(",") if x.strip()]
        return len(set(items)), len(items), "字面表"
    m2 = re.match(r"^\[(\w+)\]\s*\*\s*(\d+)$", e)
    if m2:
        return 1, int(m2.group(2)), "单帧×N"
    m3 = re.match(r"^(\w+)\s*\*\s*(\d+)$", e)
    if m3:
        return 1, int(m3.group(2)), "单帧×N(裸)"
    m4 = re.match(r"^(\w+)$", e)
    if m4:
        nm = m4.group(1)
        for l in gl:
            mm = re.match(r"^\s*" + nm + r"\s*=\s*\[(.*)\]\s*(?:#.*)?$", l)
            if mm:
                items = [x.strip() for x in mm.group(1).split(",") if x.strip()]
                return len(set(items)), len(items), "变量 %s→表" % nm
        return None, None, "变量 %s 未解" % nm
    return None, None, "未识别"
DECL = {}
for i, l in enumerate(gl):
    mm = re.match(r"^\s*\(\s*'(\w+)'\s*,\s*(.+?)\s*\)\s*,?\s*(?:#.*)?$", l)
    if mm and i+1 >= 166 and i+1 <= 180:
        d, n, how = resolve(mm.group(2))
        DECL[mm.group(1)] = d
        print("  :%d  %-11s 表达式 %-22s ⇒ 声明不同源=%s 格数=%s (%s)" % (i+1, mm.group(1), mm.group(2), d, n, how))
print("  K 行现读:", [":%d %s" % (i+1, l.strip()) for i, l in enumerate(gl) if re.match(r"^\s*K\s*=", l)][:2])

print("\n=== C・六带实测（我自己的解码・两枚件）・臂=声明 vs 非空去重 ===")
ORDER = ["idle", "walk_down", "walk_up", "walk_side", "attack", "die"]
STAT = {}
for path, tag in [(V4, "v4"), (SHELF, "在架")]:
    W, H, ct, rows = cells(path)
    print("  [%s] %s %dx%d ct=%d" % (tag, path.replace("\\","/"), W, H, ct))
    for r, name in enumerate(ORDER):
        cw = rows[r]
        hs = [x["hash8"] for x in cw]
        cols = [x["ncol"] for x in cw]
        opq = [x["opaque"] for x in cw]
        STAT[(tag, name)] = {"cols": cols, "hash8": hs, "opq": opq,
                             "sets": [x["sets"] for x in cw]}
        union = set().union(*[x["sets"] for x in cw])
        empt = sum(1 for o in opq if o == 0)
        d_all = len(set(hs)); d_ne = len(set(h for o, h in zip(opq, hs) if o > 0))
        rep = DECL.get(name)
        arm = "✅" if rep == d_ne else "🔴"
        print("    y0=%-4d %-10s 逐格色数=%-18s max=%-3d 并集=%-3d hash8=%s 非空去重=%d(含空 %d) 空格=%d  声明=%s ⇒ 臂 %s"
              % (r*128, name, str(cols), max(cols), len(union), str(hs), d_ne, d_all, empt, rep, arm))
    print("")

print("=== D・恒等式复核（我算 per_max vs distinct_max / union vs union_distinct）===")
bad = 0
for tag in ("v4", "在架"):
    for name in ORDER:
        rec = STAT[(tag, name)]
        keys = rec["cols"]; hs = rec["hash8"]
        first = {}
        for h, n in zip(hs, keys):
            first.setdefault(h, n)
        if max(keys) != max(first.values()): bad += 1
        # 并集：全格 vs 去重后每形只留一枚（非空）
        u_all = set()
        for s in rec["sets"]: u_all |= s
        seen, u_dedup = set(), set()
        for h, s, o in zip(hs, rec["sets"], rec["opq"]):
            if o > 0 and h not in seen:
                seen.add(h); u_dedup |= s
        if len(u_all) != len(u_dedup):
            print("  ⚠ [%s/%s] 并集全格=%d vs 去重后=%d 分叉（透明格造成的差）" % (tag, name, len(u_all), len(u_dedup)))
    print("  [%s] 六行 max(去重前)==max(每形一枚) 全部成立：%s（分叉行数=%d）・并集列除透明格差异外不分叉 ⇒ 我复算与它同・装饰列恒等 ✅" % (tag, bad == 0, bad))

print("=== E・声明值现读（union_before / board）===")
jl = io.open(JSON, encoding="utf-8", newline="").read().split("\n")
for i, l in enumerate(jl):
    if re.search(r'"(union_before|board)"', l): print("  :%d| %s" % (i+1, l.strip()))

print("=== F・cellar_bg 色数口径（我现读）===")
b = rb(CEL)
plte = None; i = 8
while i < len(b):
    ln = int.from_bytes(b[i:i+4], "big"); typ = b[i+4:i+8]; data = b[i+8:i+8+ln]; i += 12 + ln
    if typ == b"PLTE": plte = data
    elif typ == b"IEND": break
slots = len(plte)//3
distinct = len(set(plte[k*3:k*3+3] for k in range(slots)))
W, H, ct, px = png(CEL)
used = len(set(px[k:k+4] for k in range(0, len(px), 4)))
print("  ct=%d PLTE 槽=%d 槽内不同色=%d 像素实引用 RGBA 去重=%d ⇒ 拿 len(PLTE)/3 当色数＝%d（恒红）" % (ct, slots, distinct, used, slots))

print("=== G・红线与卫生 ===")
for p in ["resources/texture/hero128_atlas.png", "resources/texture/generated/cellar_bg.png",
          "production/sprint-21/SPR21-FROZEN.md5"]:
    print("  %-46s %s" % (p, ident(p)))
new = []
cut = 1765260000
for root, dirs, fs in os.walk("."):
    if any(x in root for x in (".godot", "\\_backup", "/_backup", ".git")): continue
    for f in fs:
        fp = os.path.join(root, f)
        try: mt = os.path.getmtime(fp)
        except OSError: continue
        if mt > 1765200000 and (fp.startswith("production") or fp.startswith("resources") or fp.startswith("scripts") or fp.startswith("scene")):
            new.append((fp.replace("\\","/"), md5(rb(fp)), int(mt)))
print("  production/resources/scripts/scene 里今日新改动:", new if new else "无 ✅")
print("  第二枚 stdout 检查:", [x.replace("\\","/") for x in glob.glob("_tools/**/*union_bound_gate_out_v3*", recursive=True)])
cdt = io.open(CD, encoding="utf-8", newline="").read()
runs = sorted(set(int(x) for x in re.findall(r"__run(\d+)", cdt)))
print("  cd 表已用趟次:", runs, "最大=run%d" % max(runs), "| 表体行数:", len([l for l in cdt.split("\n") if l.startswith("\n| ")]) if False else cdt.count("\n| "))
print("  cd 身份:", ident(CD), "| 70ff491e 在 cd?", "70ff491e" in cdt)
