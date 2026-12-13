# r147 —— 编程侧阶段 B 的独立复现（数值自算・log 自扫・冻结自对账）
import io, os, re, zlib, struct, hashlib, glob, subprocess, time
from collections import Counter

ROOT = r"D:/Create/Game/test-1"
os.chdir(ROOT)
BASE = "resources/texture/generated/cellar_bg.png"
PROD = "production/sprint-45/scene/cellar_bg_p2_v1.png"

def rb(p): return io.open(p, "rb").read()
def m8(b): return hashlib.md5(b).hexdigest()[:8]

def read_idx(path):
    d = rb(path); i, idat, plte, trns, hdr = 8, b"", None, None, None
    chunks = []
    while i < len(d):
        ln = int.from_bytes(d[i:i+4], "big"); typ = d[i+4:i+8]; data = d[i+8:i+8+ln]; i += 12 + ln
        chunks.append(typ.decode())
        if typ == b"IHDR": hdr = (int.from_bytes(data[0:4],"big"), int.from_bytes(data[4:8],"big"), data[8], data[9], data[10], data[11], data[12])
        elif typ == b"PLTE": plte = data
        elif typ == b"tRNS": trns = data
        elif typ == b"IDAT": idat += data
        elif typ == b"IEND": break
    W, H, bd, ct, comp, filt, inter = hdr
    raw = zlib.decompress(idat); grid = []; prev = bytearray(W); p = 0
    for y in range(H):
        f = raw[p]; p += 1; line = bytearray(raw[p:p+W]); p += W
        if f == 1:
            for x in range(1, W): line[x] = (line[x] + line[x-1]) & 255
        elif f == 2:
            for x in range(W): line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(W): line[x] = (line[x] + ((line[x-1] if x else 0) + prev[x]) >> 1) & 255
        elif f == 4:
            for x in range(W):
                a = line[x-1] if x else 0; bb = prev[x-1] if x else 0; c = prev[x]
                pa, pb, pc = abs(bb-c), abs(a-c), abs(a+bb-2*c)
                pr = a if (pa <= pb and pa <= pc) else (bb if pb <= pc else c)
                line[x] = (line[x] + pr) & 255
        grid.append(list(line)); prev = line
    pal = [plte[k*3:k*3+3] for k in range(len(plte)//3)]
    return dict(W=W, H=H, bd=bd, ct=ct, comp=comp, filt=filt, inter=inter, grid=grid,
                pal=pal, slots=len(plte)//3, tRNS=(trns is not None), chunks=chunks,
                ncol=len(set(plte[k*3:k*3+3] for k in range(len(plte)//3))))

def lum(h): return 0.299*h[0] + 0.587*h[1] + 0.114*h[2]

b0, b1 = read_idx(BASE), read_idx(PROD)
hx0 = lambda g, x, y: b0["pal"][g[y][x]].hex().upper()
H0, H1 = b0["H"], b1["H"]

def comps(g, pal, mask, nmin):
    W, H = b0["W"], b0["H"]; seen = [[False]*W for _ in range(H)]; out = []
    for y in range(H):
        for x in range(W):
            if seen[y][x] or pal[g[y][x]].hex().upper() not in mask: continue
            st = [(x, y)]; seen[y][x] = True; pts = []
            while st:
                cx, cy = st.pop(); pts.append((cx, cy))
                for dy in (-1, 0, 1):
                    for dx in (-1, 0, 1):
                        nx, ny = cx+dx, cy+dy
                        if 0 <= nx < W and 0 <= ny < H and not seen[ny][nx] and pal[g[ny][nx]].hex().upper() in mask:
                            seen[ny][nx] = True; st.append((nx, ny))
            if len(pts) >= nmin:
                xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
                out.append(((min(xs), min(ys), max(xs), max(ys)), len(pts), pts))
    return out

LAMP_MASK = {"604035", "6E594B", "A58266"}; WEB_MASK = {"39322F", "332A28"}
ALLOWED = {"131011", "1B1617"}; STEP = ["131011","1B1617","231C1B","262020","2F2826","332A28","39322F","604035","6E594B","A58266"]
DOMAINS = {"lamp_l": (37, 37, 68, 76), "lamp_r": (252, 37, 283, 76), "door_frame": (127, 68, 192, 161)}

def readings(g, pal):
    r = {}
    ws = sorted([c for c in comps(g, pal, LAMP_MASK, 20) if c[0][1] < 45], key=lambda c: c[0][0])
    r["LAMP_n"] = len(ws)
    for nm, c in zip(("LAMP_L", "LAMP_R"), ws[:2]):
        r[nm] = {"bbox": list(c[0]), "n": c[1], "cx": round(sum(p[0] for p in c[2])/c[1], 4), "cy": round(sum(p[1] for p in c[2])/c[1], 4)}
    A = max(comps(g, pal, {"131011"}, 4), key=lambda c: c[1])
    r["DOOR_A"] = {"bbox": list(A[0]), "n": A[1]}
    pts = [(x, y) for y in range(70, b0["H"]) for x in (range(129, 191)) if pal[g[y][x]].hex().upper() in ALLOWED]
    xs = [p[0] for p in pts]; ys = [p[1] for p in pts]
    r["DOOR_B"] = {"bbox": [min(xs), min(ys), max(xs), max(ys)], "n": len(pts)}
    wb = sorted([c for c in comps(g, pal, WEB_MASK, 20) if 0 < c[0][1] < 100], key=lambda c: (-c[1], c[0]))
    r["WEB9"] = {"count": len(wb), "bboxes": [list(c[0]) for c in wb], "ns": [c[1] for c in wb]}
    return r

print("=== V1・色板（逐值・⛔ 拿 len(PLTE)/3）===")
s0 = set(c.hex().upper() for c in b0["pal"]); s1 = set(c.hex().upper() for c in b1["pal"])
used0 = set(b0["pal"][v].hex().upper() for row in b0["grid"] for v in row)
used1 = set(b1["pal"][v].hex().upper() for row in b1["grid"] for v in row)
print("  基准 槽=%d 槽内不同色=%d 实引用=%d | 产物 槽=%d 不同色=%d 实引用=%d" % (b0["slots"], b0["ncol"], len(used0), b1["slots"], b1["ncol"], len(used1)))
print("  十支集合相等:", used0 == used1, "| 差集:", sorted(used0 ^ used1) or "NONE", "| #A58266 在产物:", "A58266" in used1)
print("  产物实引用枚数 census:", dict(Counter(b1["pal"][v].hex().upper() for row in b1["grid"] for v in row)).__len__(), "支")

print("=== V2・IHDR/chunk/tRNS ===")
print("  基准 %s %s tRNS=%s" % ((b0["W"], b0["H"], b0["bd"], b0["ct"], b0["comp"], b0["filt"], b0["inter"]), b0["chunks"], b0["tRNS"]))
print("  产物 %s %s tRNS=%s" % ((b1["W"], b1["H"], b1["bd"], b1["ct"], b1["comp"], b1["filt"], b1["inter"]), b1["chunks"], b1["tRNS"]))
print("  IHDR 七字段全等:", (b0["W"], b0["H"], b0["bd"], b0["ct"], b0["comp"], b0["filt"], b0["inter"]) == (b1["W"], b1["H"], b1["bd"], b1["ct"], b1["comp"], b1["filt"], b1["inter"]))

print("=== V3・alpha ===")
print("  ct=3 且 tRNS 缺 ⇒ alpha 恒 255：", not b1["tRNS"])

diff = [(x, y) for y in range(H0) for x in range(b0["W"]) if b0["grid"][y][x] != b1["grid"][y][x]]
dset = set(diff)
in_dom = lambda x, y: any(r[0] <= x <= r[2] and r[1] <= y <= r[3] for r in DOMAINS.values())
print("=== V4/V5・改动枚数与域 ===")
print("  V4＝%d 枚（占 57600 的 %.4f%%）・域外＝%d 枚" % (len(diff), 100.0*len(diff)/57600, len([p for p in diff if not in_dom(*p)])))
print("  per_domain:", {k: len([p for p in diff if DOMAINS[k][0] <= p[0] <= DOMAINS[k][2] and DOMAINS[k][1] <= p[1] <= DOMAINS[k][3]]) for k in DOMAINS})
print("  改动像素用到的色（基准侧→产物侧）:", sorted(set((b0["pal"][b0["grid"][y][x]].hex().upper(), b1["pal"][b1["grid"][y][x]].hex().upper()) for x, y in diff)))
CORE = (139, 80, 180, 120)
print("  V8 box 内改动枚数:", len([p for p in diff if CORE[0] <= p[0] <= CORE[2] and CORE[1] <= p[1] <= CORE[3]]))

print("=== V6・五量逐枚（我算・基准 vs 产物）===")
r0, r1 = readings(b0["grid"], b0["pal"]), readings(b1["grid"], b1["pal"])
for k in ("LAMP_n", "LAMP_L", "LAMP_R", "DOOR_A", "DOOR_B", "WEB9"):
    same = r0[k] == r1[k]
    print("  %-8s %s | base=%s | prod=%s" % (k, "✅同值" if same else "🔴位移", r0[k], r1[k] if not same else "（同上）"))
print("  五量零位移总结:", all(r0[k] == r1[k] for k in ("LAMP_L","LAMP_R","LAMP_n","DOOR_A","DOOR_B","WEB9")))

print("=== V7・环（我用基准质心＋它给的 R/域自算）・含散点与外缘披露 ===")
means = {}
for nm, key in (("lamp_l", "LAMP_L"), ("lamp_r", "LAMP_R")):
    cx, cy = r0[key]["cx"], r0[key]["cy"]; dx0, dy0, dx1, dy1 = DOMAINS[nm]
    rings = {1: [], 2: []}
    for y in range(dy0, dy1+1):
        for x in range(dx0, dx1+1):
            d = ((x+0.5-cx)**2 + (y+0.5-cy)**2) ** 0.5
            rings[1 if d < 13.0 else (2 if d < 21.0 else 0)].append((x, y)) if d < 21.0 else None
    for ri in (1, 2):
        vals = [lum(b1["pal"][b1["grid"][y][x]]) for x, y in rings[ri]]
        cols = set(b1["pal"][b1["grid"][y][x]].hex().upper() for x, y in rings[ri])
        means[(nm, ri)] = sum(vals)/len(vals)
        # 散点＝该圈内 4-邻接无同色像素的孤立枚
        cs = set(rings[ri]); col = "2F2826" if ri == 1 else "262020"
        painted = set((x, y) for x, y in rings[ri] if b1["pal"][b1["grid"][y][x]].hex().upper() == col)
        iso = [p for p in painted if not any((p[0]+dx, p[1]+dy) in painted for dx, dy in ((1,0),(-1,0),(0,1),(0,-1)))]
        print("  %s r%d px=%d 整圈纯色=%s 色集=%s 均值=%.6f 实落=%d 孤立散点=%d" % (nm, ri, len(rings[ri]), len(cols) == 1, sorted(cols), means[(nm, ri)], len(painted), len(iso)))
    dl = means[(nm,1)] - means[(nm,2)]
    print("  %s Δ(r1-r2)=%.4f ∈[8,40]=%s ・外缘 r2 vs 墙 #231C1B(%.3f) Δ=%.4f" % (nm, dl, 8 <= dl <= 40, lum(bytes.fromhex("231C1B")), means[(nm,2)] - lum(bytes.fromhex("231C1B"))))
print("  阶梯单调:", sorted(((lum(bytes.fromhex(c)), c) for c in STEP))[-1], "…", "r1>r2>墙 =", means[("lamp_l",1)] > means[("lamp_l",2)] > lum(bytes.fromhex("231C1B")))

print("=== V8・A′ 那把尺的口径（界不重算）===")
n = tot = 0; cnt = Counter()
for y in range(CORE[1], CORE[3]+1):
    for x in range(CORE[0], CORE[2]+1):
        h = b1["pal"][b1["grid"][y][x]]; tot += lum(h); n += 1; cnt[h.hex().upper()] += 1
print("  面积=%d 均值=%.6f 界=%.6f 合=%s 色集=%s ⊆{131011,1B1617}=%s" % (n, tot/n, 17.0531+0.01, tot/n <= 17.0531+0.01, dict(cnt), set(cnt) <= {"131011","1B1617"}))
step = lum(bytes.fromhex("1B1617")) - lum(bytes.fromhex("131011"))
sens = step / n; margin = (17.0531 + 0.01) - tot / n
print("  单枚 #131011→#1B1617 步长=%.3f／面积=%.6f ⇒ 敏感度=%.6f/px・余量=%.6f ⇒ 可抓 %.2f 枚" % (step, n, sens, margin, margin / sens))

print("=== 引擎 log 静态自扫・件身份先反查 ===")
idx = {}
for p in glob.glob("_tools/**/*", recursive=True) + glob.glob("_tools/*"):
    if os.path.isfile(p):
        try: idx[m8(rb(p))] = p
        except OSError: pass
CLAIM = {"2f247eea":"run1 log(作废趟)","e1864dac":"run2 log","629c5ba1":"证书","d4644eb9":"刀","3d6c5747":"探针1","644ddd44":"探针2","3565380b":"门控","9bd9f76f":"冻结对账","19bdce8d":"G1","6d549cf8":"E1a","e8b0de16":"E1b","b6134a2f":"churn","c03ede5b":"G4"}
for k, v in CLAIM.items():
    print("  %s %-12s %s" % (k, v, idx.get(k, "🔴 未找到")))
eng = [idx[k] for k in ("19bdce8d","6d549cf8","e8b0de16","b6134a2f","c03ede5b") if k in idx]
for p in eng:
    t = io.open(p, encoding="utf-8", errors="ignore").read()
    dn = re.findall(r"done checked=(\d+) declared=(\d+)", t)
    print("  %-40s validate problems=0 ×%d | [ERR]=%d | ok=false=%d | SCRIPT ERROR=%d | 探针 %d 条 全等=%s" % (
        os.path.basename(p), t.count("validate problems=0"), t.count("[ERR]"), t.lower().count("ok=false"),
        t.count("SCRIPT ERROR") + t.count("Parse Error"), len(dn), all(a == bb for a, bb in dn)))
    fp = re.findall(r"\[SMOKE-META\].*fingerprint.*", t)
    if fp: print("      fingerprint 行 %d 条・首条末 60 字: %s" % (len(fp), fp[0][-60:]))
print("=== E1 指纹逐字对 SPR32 §5.4 ===")
spr32 = None
for p in glob.glob("production/**/*SPR32*", recursive=True):
    if os.path.isfile(p): spr32 = p; break
if spr32:
    t32 = io.open(spr32, encoding="utf-8", errors="ignore").read()
    lines = [l.strip() for l in t32.split("\n") if "fingerprint" in l.lower() or ("指纹" in l and re.search(r"\d+\+\d+", l))]
    print("  SPR32 件=%s・候选正源行 %d 条" % (spr32, len(lines)))
    for l in lines[:4]: print("    ", l[:150])
    for p in eng:
        t = io.open(p, encoding="utf-8", errors="ignore").read()
        for l in re.findall(r"\[SMOKE-META\].*", t):
            nums = re.findall(r"(\d+)\+(\d+)", l)
            for n1, n2 in nums:
                hit = any(("%s+%s" % (n1, n2)) in x for x in lines)
                if not hit: print("    🔴 未命中正源:", l[:120])
print("=== 冻结对账（我自己跑 md5sum -c）===")
r = subprocess.run(["bash", "-c", "cd '%s' && md5sum -c production/sprint-21/SPR21-FROZEN.md5 2>&1 | tail -6; cd '%s' && md5sum -c production/sprint-21/SPR21-FROZEN.md5 >/dev/null 2>&1; echo rc=$?" % (ROOT, ROOT)], capture_output=True, text=True)
print(r.stdout[-500:], r.stderr[-200:])
r2 = subprocess.run(["bash", "-c", "cd '%s' && md5sum -c production/sprint-21/SPR21-FROZEN.md5 2>/dev/null | grep -c ': OK'" % ROOT], capture_output=True, text=True)
r3 = subprocess.run(["bash", "-c", "cd '%s' && md5sum -c production/sprint-21/SPR21-FROZEN.md5 2>/dev/null | grep -c 'FAILED'" % ROOT], capture_output=True, text=True)
print("  我数 OK=%s FAILED=%s｜冻结表身份 %s mtime %s" % (r2.stdout.strip(), r3.stdout.strip(), m8(rb("production/sprint-21/SPR21-FROZEN.md5")), time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime("production/sprint-21/SPR21-FROZEN.md5")))))
print("=== 作废趟留证（run1 log 里那枚红）===")
if "2f247eea" in idx:
    t = io.open(idx["2f247eea"], encoding="utf-8", errors="ignore").read()
    for l in t.split("\n"):
        if "DOOR_B" in l and ("5106" in l or "zero_disp" in l): print("   ", l.strip()[:190])
print("=== 红线 ===")
for p in (BASE, "resources/texture/hero128_atlas.png", "production/sprint-21/SPR21-FROZEN.md5"):
    b = rb(p); print("  %-52s %s %d B mtime %s" % (p, m8(b), len(b), time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(p)))))
print("  scene/ 内容:", os.listdir("production/sprint-45/scene"))
