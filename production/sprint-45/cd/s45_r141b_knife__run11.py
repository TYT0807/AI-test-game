# -*- coding: utf-8 -*-
# r141b：接续 r141（cd 断言误减 1 致⛔ 写盘）——只做 cd 第十趟＋AGENTS 第 32 处＋终态自检
import datetime
import hashlib
import io
import os
import re
import shutil
import struct
import zlib

R = r"D:/Create/Game/test-1"
os.chdir(R)
try:
    import sys
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass
P_ADJ = "production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md"
P_ORD = "production/sprint-45/SPR45_实施单_编程侧_背景件程序化两刀_v1.md"
P_CD = "production/sprint-45/cd/SPR45_cd_证据身份表_v1.md"
P_AG = "AGENTS.md"
BG = "resources/texture/generated/cellar_bg.png"
ATLAS = "resources/texture/hero128_atlas.png"
KNIFE = "_tools/s45v6_a_prime_v8.py"
LOG1 = "_tools/s45v6_a_prime_v8_run1.log"
LOG2 = "_tools/s45v6_a_prime_v8_run2.log"
JF = "_tools/s45v6_v8_baseline.json"
MINE = "_tmp/s45_r140_verify_aprime.py"
CDDIR = "production/sprint-45/cd"
CORE = (139, 80, 180, 120)


def rid(p):
    b = io.open(p, "rb").read()
    return (hashlib.md5(b).hexdigest()[:8], len(b), b.count(b"\n"), b.count(b"\r"))


def txt(p):
    return io.open(p, encoding="utf-8", newline="").read()


# ── 0. 先确认 r141 已落的两件是真的落了（⛔ 重复 append）
lm = txt(P_ADJ)
n87 = lm.count("## §八十七")
lo = txt(P_ORD)
print(f"裁定 §八十七 命中={n87}（应为 1）・身份 {rid(P_ADJ)[0]}・LF {len(lm.split(chr(10)))-1}")
assert n87 == 1, "§八十七 命中异常・⛔ 再 append"
assert "✅ 12-09 已完成" in lo and "已点头・SPR45 §八十七 三" in lo
print(f"实施单已带结清标记・身份 {rid(P_ORD)[0]}・LF {len(lo.split(chr(10)))-1}")

# ── 1. 把那枚 log 的判定行按原文再坐实一遍（r141 里我 keyed 错了，只影响回显）
print("\n=== 它 log(run2) 原文关键行 ===")
for ln in txt(LOG2).splitlines():
    if ln.startswith(("V8NEW", "V8XCHK", "MANIFEST")):
        print("   " + ln.strip()[:170])
for ln in txt(LOG1).splitlines():
    if "Error" in ln:
        print("   RUN1 " + ln.strip()[:110])

# ── 2. 独立重算（不复用 r141 的内存态）
def parse_png(p):
    d = io.open(p, "rb").read()
    i, idat, chunks = 8, b"", {}
    while i < len(d):
        ln = struct.unpack(">I", d[i:i + 4])[0]
        typ = d[i + 4:i + 8].decode("latin-1")
        chunks.setdefault(typ, []).append(d[i + 8:i + 8 + ln])
        if typ == "IDAT":
            idat += d[i + 8:i + 8 + ln]
        i += 12 + ln
    w, h, bd, ct, comp, filt, inter = struct.unpack(">IIBBBBB", chunks["IHDR"][0])
    plte = chunks["PLTE"][0] if "PLTE" in chunks else b""
    return dict(w=w, h=h, ct=ct, interlace=inter, palette=plte, idat=idat,
                n_idat=len(chunks.get("IDAT", [])), n_chunks=len(chunks),
                has_trns="tRNS" in chunks, plte_entries=len(plte) // 3 if plte else 0,
                md5_8=hashlib.md5(d).hexdigest()[:8], bytes=len(d))


def unfilter(info):
    w, h = info["w"], info["h"]
    raw = zlib.decompress(info["idat"])
    pos, prev, out = 0, bytearray(w), []
    for _ in range(h):
        f = raw[pos]
        pos += 1
        line = bytearray(raw[pos:pos + w])
        pos += w
        if f == 1:
            for x in range(1, w):
                line[x] = (line[x] + line[x - 1]) & 255
        elif f == 2:
            for x in range(w):
                line[x] = (line[x] + prev[x]) & 255
        elif f == 3:
            for x in range(w):
                a = line[x - 1] if x else 0
                line[x] = (line[x] + ((a + prev[x]) >> 1)) & 255
        elif f == 4:
            for x in range(w):
                a = line[x - 1] if x else 0
                c = prev[x - 1] if x else 0
                b = prev[x]
                pp = a + b - c
                pa, pb, pc = abs(pp - a), abs(pp - b), abs(pp - c)
                line[x] = (line[x] + (a if (pa <= pb and pa <= pc) else (b if pb <= pc else c))) & 255
        else:
            assert f == 0
        out.append(line)
        prev = line
    return out


def Lum(rgb):
    return 0.299 * rgb[0] + 0.587 * rgb[1] + 0.114 * rgb[2]


info = parse_png(BG)
assert info["md5_8"] == "e02568f0", "被量件已变・停"
rows = unfilter(info)
pal = info["palette"]
idx2hex = {v: "%02X%02X%02X" % tuple(pal[3 * v:3 * v + 3])
           for v in sorted({rows[y][x] for y in range(info["h"]) for x in range(info["w"])})}
cnt = {}
for y in range(CORE[1], CORE[3] + 1):
    for x in range(CORE[0], CORE[2] + 1):
        cnt[rows[y][x]] = cnt.get(rows[y][x], 0) + 1
area = sum(cnt.values())
mean = sum(Lum(pal[3 * v:3 * v + 3]) * n for v, n in cnt.items()) / area
h2 = {v: k for k, v in idx2hex.items()}
one_px = (Lum(pal[3 * h2["1B1617"]:3 * h2["1B1617"] + 3])
          - Lum(pal[3 * h2["131011"]:3 * h2["131011"] + 3])) / area
print(f"\n重算 面积={area} 均值={mean:.6f} 色集=" + " ".join(
    f"#{idx2hex[v]}×{n}" for v, n in sorted(cnt.items(), key=lambda z: -z[1])) +
    f" 界通过={mean <= 17.0531 + 0.01} 单像素={one_px:.6f}⇒{0.01/one_px:.2f} 枚")
assert area == 1722 and round(mean, 4) == 17.0531 and one_px and round(one_px, 6) == 0.003832
a_md5, a_bytes = rid(ATLAS)[0], rid(ATLAS)[1]
assert a_md5 == "c8e6dc5f"
print(f"atlas {a_md5}/{a_bytes}B・cellar_bg {info['md5_8']}/{info['bytes']}B（IDAT {info['n_idat']}・chunks {info['n_chunks']}・ct={info['ct']}・tRNS={info['has_trns']}）")

# ── 3. cd 第十趟
PROMO = [(KNIFE, "s45v6_a_prime_v8__run10.py",
          "阶段 A′ 尺本体（写死 box (139,80,180,120)・`BOUND_MEAN = 17.0531 + 0.01`・均值与色集并联・含 PIL 第二腿・`0.117` 命中 0）——SPR45 §八十七 二 逐条 `grep -Fn` 的实物"),
         (LOG2, "s45v6_a_prime_v8_run2__run10.log",
          "阶段 A′ 判定趟 stdout（DOOR_CORE 面积 1722／均值 17.0531／色集两支／verdict=GREEN 取等号・XCHECK 与实稿 §五·补二 逐字同）"),
         (JF, "s45v6_v8_baseline__run10.json",
          "新 V8 基线指纹 `901711ed`（§八十七 一 那四数的机读面）・CR＝LF＝CRLF"),
         (LOG1, "s45v6_a_prime_v8_run1_crash__run10.log",
          "🔴 **崩趟**（`TypeError`・`ihdr_of` 解包形状）・13:52:27・**无 manifest 行**——「16 秒自愈」与卫生令一（失败趟也要 manifest）的字节见证"),
         (MINE, "s45_r140_verify_aprime__run10.py",
          "主理人独立复现刀（自带 stdlib PNG 解码・五种 filter 全实现＋PIL 腿）・产出 §八十七 一 那张对表")]
cl = txt(P_CD).split("\n")
body0 = sum(1 for v in cl if v.startswith("| `") and "---" not in v)
last = max(k for k, v in enumerate(cl) if v.startswith("| `"))
NEWROWS = []
for srcp, dst, why in PROMO:
    m, b, lf, cr = rid(srcp)
    mt = datetime.datetime.fromtimestamp(os.path.getmtime(srcp)).strftime("%m-%d %H:%M:%S")
    dpath = os.path.join(CDDIR, dst)
    if os.path.exists(dpath):
        dm, db = rid(dpath)[0], rid(dpath)[1]
        assert (dm, db) == (m, b), f"{dst} 在盘但身份不符 {dm}/{db} vs {m}/{b}・停"
        print(f"  升格 {dst:46s} {m}/{b}B/LF{lf}/CR{cr} ✓（r141 已复制・回读同值・复用不覆盖）")
    else:
        shutil.copyfile(srcp, dpath)
        m2, b2, lf2, cr2 = rid(dpath)
        assert (m, b) == (m2, b2), f"{dst} 复制校验不符"
        print(f"  升格 {dst:46s} {m2}/{b2}B/LF{lf2}/CR{cr2} ✓回读")
    NEWROWS.append(f"| `{dst}` | `{srcp.replace(chr(92), '/')}` | `{m}` | {b} | {lf} | {cr} | {mt} | {why} |")
cl = cl[:last + 1] + NEWROWS + cl[last + 1:]
now = datetime.datetime.now().strftime("%H:%M:%S")
NOTE = (f"- **第十趟（2026-12-09 {now}・刀＝`_tmp/s45_r141_knife.py`＋`_tmp/s45_r141b_knife.py`・⛔ 覆盖前九趟）**："
        f"§八十七 依赖的五枚入表（表体 {body0}→**{body0 + 5} 行**）——编程侧阶段 A′ 的尺本体／判定趟 stdout／基线指纹 json"
        "（`901711ed`）・**外加它那枚只有 traceback 的崩趟 log**（卫生令一的实物起因・链证优先于整洁）・以及我自己的独立复现刀 r140。"
        "🔴 本趟同时定注两件：① 两枚 G7 CSV **仍未加 `dup_kind` 列**（现 18 列・仍逐字节全等 `112a556e`／7 983／LF 71）、"
        "**已裁「加列」（SPR45 §八十七 四）**——加列后本表 `s45v5_G7_tree__run8.csv` 那行字面⛔ 改、失效判读以新趟注为准（归 hero128 v7，与背景刀无关）；"
        f"② 我自查节里那条 `resources/texture/generated/hero128_atlas.png` **MISSING 是我凭印象拼路径造的假红**"
        f"（真身＝`resources/texture/hero128_atlas.png`＝**{a_md5}／{a_bytes} B**・mtime 12-09 09:12:07・未动・血账第 32 处）。"
        "另记一刀自身：`r141` 首趟在 cd 写盘**之前**因断言误减 1 而终止（`count-1 == body0+5`），故本注的落盘刀是 r141b——"
        "**失败趟的件名仍记 r141、动作完成记 r141b**，⛔ 把两趟当一趟。🔴 全局趟次计数器已用到 **run10**，下一趟＝**run11**。")
i9 = next(k for k, v in enumerate(cl) if v.startswith("- **第九趟"))
cl = cl[:i9] + [NOTE, ""] + cl[i9:]
NEWC = "\n".join(cl)
got = sum(1 for v in NEWC.split("\n") if v.startswith("| `") and "---" not in v)
assert got == body0 + 5, f"表体 {got} != {body0 + 5}"
with io.open(P_CD, "w", encoding="utf-8", newline="") as f:
    f.write(NEWC)
print(f"cd 第十趟写盘：表体 {body0} -> {got} 行・{rid(P_CD)[0]}・LF {len(NEWC.split(chr(10)))-1}")

# ── 4. AGENTS 血账第 32 处
la = txt(P_AG)
lines = la.split("\n")
roll = next(k for k, v in enumerate(lines) if "血账同族**三十处**" in v)
assert "第 31 处" in lines[roll] and "第 32 处" not in lines[roll]
ADD = ("・**红线自查的检查串里把路径凭印象拼出来，造出一枚「队友动了在架件」的假红**"
       f"（12-09・第 32 处・SPR45 §八十七 五・我为核验「红线零接触」写了 `resources/texture/generated/hero128_atlas.png` 判它不存在，"
       f"真身＝`resources/texture/hero128_atlas.png`＝**{a_md5}／{a_bytes} B・mtime 09:12:07・身份与此前记录逐字同・根本没动**，"
       "`generated/` 下只有背景件那一档）"
       "——**与第 13 处（凭印象写文件形制）× 第 29 处（凭文件名推输入集）同根第三次，但危害升了一级**："
       "前两次废的是我自己的数，这次若没跑 `find -iname` 反查就直接发函，那句话会以正式裁定的形态变成对队友的一条罪状，"
       "而对方自证成本＝「证明一条不存在的路径没被改」・"
       "**修法＝红线清单里每个路径必由 `glob`／`find` 现生成，⛔ 由「我记得它在这儿」拼；凡检查串报 MISSING／「不存在」，"
       "同回合必须先跑一次全仓名反查才允许成文（救我的那次正是反查，不是记性）**）"
       "・（本行开头「三十处」是立行时的旧数，序号已至 **32**，⛔ 拿它当总数读）")
lines[roll] = lines[roll].rstrip() + ADD
NEWA = "\n".join(lines)
assert NEWA.count("第 32 处") >= 1 and "第 31 处" in NEWA and "第 30 处" in NEWA
with io.open(P_AG, "w", encoding="utf-8", newline="") as f:
    f.write(NEWA)
print(f"AGENTS 第 32 处：LF {len(la.split(chr(10)))-1} -> {len(NEWA.split(chr(10)))-1}・{rid(P_AG)[0]}・CR {rid(P_AG)[3]}")

# ── 5. 终态自检
print("\n=== 终态 ===")
for p in (P_ADJ, P_ORD, P_CD, P_AG):
    m, b, lf, cr = rid(p)
    print(f"  {os.path.basename(p):46s} {m}/{b}B/LF{lf}/CR{cr}")
print("=== 红线 ===")
for p in (BG, ATLAS, "production/sprint-21/SPR21-FROZEN.md5"):
    m, b, _, _ = rid(p)
    print(f"  {os.path.basename(p):24s} {m}/{b}B")
print(f"  产物 cellar_bg_p2_v1.png 存在={os.path.isfile('production/sprint-45/scene/cellar_bg_p2_v1.png')}（应 False）")
print(f"  scene/ 目录存在={os.path.isdir('production/sprint-45/scene')}（应 False）")
print(f"  dup_kind 仍不在列={all('dup_kind' not in txt('_tools/'+f).splitlines()[0] for f in ('s45v5_G7_tree.csv','s45v5_G7_slots.csv'))}")
print(f"  两枚 CSV 仍全等={rid('_tools/s45v5_G7_tree.csv')[0]==rid('_tools/s45v5_G7_slots.csv')[0]==rid(CDDIR+'/s45v5_G7_tree__run8.csv')[0]}")
