# r148 —— 补 r147 未闭合的三件：E1 正源逐字对・冻结对账重跑・光斑被矩形切掉的量
import io, os, re, hashlib, glob, subprocess
ROOT = r"D:/Create/Game/test-1"
os.chdir(ROOT)
def rb(p): return io.open(p, "rb").read()
def m8(b): return hashlib.md5(b).hexdigest()[:8]

print("=== 1) E1 指纹正源到底在哪（⛔ 我上一把刀只搜了一个文件就报 0 命中）===")
cands = []
for p in glob.glob("production/**/*.md", recursive=True):
    t = io.open(p, encoding="utf-8", errors="ignore").read()
    if "fingerprint" in t or "SMOKE-META" in t:
        for i, l in enumerate(t.split("\n")):
            if "fingerprint" in l or "SMOKE-META" in l:
                cands.append((p, i+1, len(l.rstrip("\n")), l.strip()))
print("  全 production/ 命中 %d 行，分布在 %d 个文件" % (len(cands), len(set(c[0] for c in cands))))
for p, i, n, l in cands:
    if re.search(r"treasure|super_secret", l):
        print("  %-58s :%-4d 长=%d  %s" % (p.replace("\\","/"), i, n, l[:110]))
print("\n  三档引擎 log 里的 fingerprint 行原文与长度：")
eng = {"12345": "_tools/s45v6_G4_12345.log", "777": "_tools/s45v6_G4_777.log", "42": "_tools/s45v6_G4_42.log", "churn_a": "_tools/s45v6_churn_a.log"}
lines = {}
for k, p in eng.items():
    t = io.open(p, encoding="utf-8", errors="ignore").read()
    fp = [l.rstrip("\r\n") for l in t.split("\n") if "[SMOKE-META]" in l and "fingerprint" in l]
    lines[k] = fp
    for l in fp: print("    %-8s 长=%d  %s" % (k, len(l), l[-72:]))
print("  三档互不相同:", len(set(lines["12345"][0] if lines["12345"] else "" ) ) , set(len(v[0]) for v in lines.values() if v))
print("  churn_a 与 12345 同种子同串:", lines["churn_a"] and lines["12345"] and lines["churn_a"][0] == lines["12345"][0])
print("  正源串（production 内）与三档逐字节比对：")
for p, i, n, l in cands:
    if re.search(r"treasure|super_secret", l):
        for k, v in lines.items():
            if v: print("    正源:%s(%d) vs %s(%d) 全等=%s" % (os.path.basename(p)[:26], n, k, len(v[0]), l == v[0]))
print("  它申报的三档字节 71+69／88+83／91+87 ⇒ 我实测各档行长:", {k: [len(x) for x in v] for k, v in lines.items()})

print("\n=== 2) 冻结对账（我自己重跑・相对路径）===")
r = subprocess.run("md5sum -c production/sprint-21/SPR21-FROZEN.md5", shell=True, capture_output=True, text=True)
okl = [l for l in r.stdout.split("\n") if l.endswith(": OK")]
fal = [l for l in r.stdout.split("\n") if "FAILED" in l]
print("  rc=%d OK=%d FAILED=%d" % (r.returncode, len(okl), len(fal)))
for l in fal: print("   ", l.strip()[:120])
print("  表身份 %s mtime 未动校验=%s" % (m8(rb("production/sprint-21/SPR21-FROZEN.md5")), os.path.getmtime("production/sprint-21/SPR21-FROZEN.md5") < 1765190000))

print("\n=== 3) 光斑被许可域切掉的枚数（我眼判那条平头的量化）===")
import zlib, struct
def read_idx(path):
    d = rb(path); i, idat, plte, hdr = 8, b"", None, None
    while i < len(d):
        ln = int.from_bytes(d[i:i+4], "big"); typ = d[i+4:i+8]; data = d[i+8:i+8+ln]; i += 12 + ln
        if typ == b"IHDR": hdr = (int.from_bytes(data[0:4],"big"), int.from_bytes(data[4:8],"big"))
        elif typ == b"PLTE": plte = data
        elif typ == b"IDAT": idat += data
        elif typ == b"IEND": break
    W, H = hdr; raw = zlib.decompress(idat); grid = []; prev = bytearray(W); p = 0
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
    return W, H, [plte[k*3:k*3+3] for k in range(len(plte)//3)], grid
W, H, pal, g = read_idx("resources/texture/generated/cellar_bg.png")
DOM = {"lamp_l": (37, 37, 68, 76, (53.2976, 28.5238)), "lamp_r": (252, 37, 283, 76, (268.5061, 28.3780))}
LAMP = set("604035 6E594B A58266".split()); WEB = set("39322F 332A28".split())
for nm, (x0, y0, x1, y1, (cx, cy)) in DOM.items():
    clipped = []; blocked = []
    for y in range(int(cy), 200):
        for x in range(0, W):
            d = ((x+0.5-cx)**2 + (y+0.5-cy)**2) ** 0.5
            if d < 21.0 and y >= y0:
                inside = x0 <= x <= x1 and y0 <= y <= y1
                col = pal[g[y][x]].hex().upper()
                if not inside: clipped.append((x, y))
                elif col in LAMP or col in WEB: blocked.append((x, y, col))
    xs = [p[0] for p in clipped]
    print("  %s 域外被切的环像素=%d 枚（x 范围 %s）・域内但被 mask 守卫挡下=%d 枚" % (nm, len(clipped), (min(xs), max(xs)) if xs else "-", len(blocked)))
    print("     环需要 x∈[%.1f,%.1f] 而域只给 [%d,%d] ⇒ 左右各被切约 %.1f px 宽" % (cx-21, cx+21, x0, x1, max(cx-21-x0, x1-(cx+21)) if x1 > cx+21 else cx-21-x0))
