# -*- coding: utf-8 -*-
# r143：§八十九（帧表工坊顶回成立・撤我那条・趟次命名空间・出厂器回退风险）＋ AGENTS 第 34 处 ＋ cd 第十二趟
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
P_CD = "production/sprint-45/cd/SPR45_cd_证据身份表_v1.md"
P_AG = "AGENTS.md"
ATLAS = "resources/texture/hero128_atlas.png"
BH = "_tools/zhuliren_scratch/build_hero128.py"
PROBE = "_tools/spr42_gemini_inbox/wf_TK_v4_dup_cell_probe_v1.py"
PROBE_OUT = "_tools/spr42_gemini_inbox/wf_TK_v4_dup_cell_probe_out_v1.txt"
SELF = "_tmp/s45_r143_knife.py"
CDDIR = "production/sprint-45/cd"
CELL = 128


def rid(p):
    b = io.open(p, "rb").read()
    return (hashlib.md5(b).hexdigest()[:8], len(b), b.count(b"\n"), b.count(b"\r"))


def txt(p):
    return io.open(p, encoding="utf-8", newline="").read()


def parse(p):
    d = io.open(p, "rb").read()
    i, chunks, idat = 8, {}, b""
    while i < len(d):
        ln = struct.unpack(">I", d[i:i + 4])[0]
        t = d[i + 4:i + 8].decode("latin-1")
        chunks.setdefault(t, []).append(d[i + 8:i + 8 + ln])
        if t == "IDAT":
            idat += d[i + 8:i + 8 + ln]
        i += 12 + ln
    w, h, bd, ct, cf, fi, it = struct.unpack(">IIBBBBB", chunks["IHDR"][0])
    pl = chunks["PLTE"][0] if "PLTE" in chunks else b""
    tr = chunks.get("tRNS", [b""])[0]
    bpp = 3 if ct == 2 else (4 if ct == 6 else 1)
    st = w * bpp
    raw = zlib.decompress(idat)
    pos, prev, rows = 0, bytearray(st), []
    for _ in range(h):
        f = raw[pos]
        pos += 1
        line = bytearray(raw[pos:pos + st])
        pos += st
        for x in range(st):
            a = line[x - bpp] if x >= bpp else 0
            b2 = prev[x]
            c = prev[x - bpp] if x >= bpp else 0
            if f == 1:
                line[x] = (line[x] + a) & 255
            elif f == 2:
                line[x] = (line[x] + b2) & 255
            elif f == 3:
                line[x] = (line[x] + ((a + b2) >> 1)) & 255
            elif f == 4:
                pp = a + b2 - c
                pa, pb, pc = abs(pp - a), abs(pp - b2), abs(pp - c)
                line[x] = (line[x] + (a if pa <= pb and pa <= pc else (b2 if pb <= pc else c))) & 255
        rows.append(line)
        prev = line

    def px(x, y):
        o = x * bpp
        r = rows[y]
        if ct == 6:
            return (r[o], r[o + 1], r[o + 2], r[o + 3])
        if ct == 2:
            return (r[o], r[o + 1], r[o + 2], 255)
        idx = r[x]
        return (pl[3 * idx], pl[3 * idx + 1], pl[3 * idx + 2], tr[idx] if idx < len(tr) else 255)
    return w, h, ct, px


# ══════ 一、独立复算（恒等式论断・出厂器・四元组）
print("MANIFEST|cmd=python -B _tmp/s45_r143_knife.py|cwd=%s|env=none" % R)
am, ab, alf, acr = rid(ATLAS)
print("atlas %s/%dB/LF%d/CR%d" % (am, ab, alf, acr))
assert am == "c8e6dc5f"
w, h, ct, px = parse(ATLAS)
rowsid = []
allmax_eq = alluni_eq = True
for y0 in range(0, h, CELL):
    cells = []
    hashes = []
    for x0 in range(0, w, CELL):
        s = set()
        md = hashlib.md5()
        for y in range(y0, min(y0 + CELL, h)):
            for x in range(x0, min(x0 + CELL, w)):
                c = px(x, y)
                md.update(bytes(c))
                if c[3] > 0:
                    s.add(c[:3])
        cells.append(frozenset(s))
        hashes.append(md.hexdigest()[:8])
    per = max(len(c) for c in cells)
    dis = max(len(c) for c in set(cells))
    ua = len(set().union(*cells))
    ud = len(set().union(*set(cells)))
    allmax_eq = allmax_eq and per == dis
    alluni_eq = alluni_eq and ua == ud
    rowsid.append((y0, len(cells), len(set(cells)), per, dis, ua, ud, len(set(hashes))))
    print("  y0=%4d 格=%d 去重后=%d per_max=%d distinct_max=%d union=%d/%d 不同hash=%d" % (
        y0, len(cells), len(set(cells)), per, dis, ua, ud, len(set(hashes))))
print("恒等式复算：per_max≡distinct_max=%s・union≡union_distinct=%s（六行全验）" % (allmax_eq, alluni_eq))
assert allmax_eq and alluni_eq, "出现分叉・它的论断被证伪・改裁"
c2 = hashlib.md5(); c3 = hashlib.md5()
n2 = set(); n3 = set()
for x0, acc, cnt in ((256, c2, n2), (384, c3, n3)):
    for y in range(512, 512 + CELL):
        for x in range(x0, x0 + CELL):
            c = px(x, y)
            acc.update(bytes(c))
            if c[3] > 0:
                cnt.add(c[:3])
print("r4c2 md5=%s 色=%d ・ r4c3 md5=%s 色=%d ・同色数不同图=%s" % (
    c2.hexdigest()[:8], len(n2), c3.hexdigest()[:8], len(n3),
    (c2.hexdigest()[:8] != c3.hexdigest()[:8] and len(n2) == len(n3))))
assert len(n2) == len(n3) == 38 and c2.hexdigest()[:8] != c3.hexdigest()[:8]
bl = txt(BH).split("\n")
ph = [(k, bl[k - 1].strip()) for k in (171, 172, 175)]
for k, v in ph:
    print("  出厂器 :%d| %s" % (k, v[:90]))
assert "[idle] * 4" in bl[170] and "[back] * 4" in bl[171] and "[idle] * 4" in bl[174]
runs = sorted({int(x) for x in re.findall(r"__run(\d+)", txt(P_CD))})
print("cd 已用趟次=%s・最大=run%d" % (runs, max(runs)))
assert max(runs) == 11
PROBE_ID = {"probe_knife": "b545f8a0", "probe_stdout": "b295a9ea"}
for p, want in ((PROBE, "b545f8a0"), (PROBE_OUT, "b295a9ea")):
    assert rid(p)[0] == want, p
print("它的四元组两枚身份 ✅ 逐字同")

# ══════ 二、§八十九
T = datetime.datetime.now().strftime("%H:%M")
S = []
S.append("\n---\n")
S.append(f"\n## §八十九　{T}　帧表工坊顶回**成立**・我撤一条指令（血账第 34 处）・另抓到一条「重跑即回退」\n")
S.append("\n受文＝帧表工坊（`c2f232a2`）・抄知＝编程侧・作者。下面每一行都是本件刀 `python -B _tmp/s45_r143_knife.py` 现算，⛔ 采信它的措辞。\n")
S.append("\n### 一、它说「`union_max_distinct_cells` 是装饰列」——**它对，我错**\n")
S.append("\n我在 §八十三 五／§八十五 那条「请并列两口径报数，一旦某列全拷贝两数会呷平」是**数学上不可能分叉的一列**。"
         "我在现役图集 `resources/texture/hero128_atlas.png`（`%s`／%d B）上自己算六行：\n" % (am, ab))
S.append("\n| y0 | 格数 | 去重后 | `per_cell_max` | `distinct_max` | `union` | 不同 hash |\n|---|---|---|---|---|---|---|\n")
for y0, nc, nd, per, dis, ua, ud, nh in rowsid:
    S.append(f"| {y0} | {nc} | **{nd}** | {per} | **{dis}** | {ua}（去重 {ud}） | {nh} |\n")
S.append("\n⇒ **六行 `per_cell_max ≡ distinct_max` 且 `union ≡ union_distinct`，无一格分叉**（`per==max・union==set` 都对重复幂等，"
         "这是恒等式不是巧合——第 0/128/256 行去重后只剩 1～2 种，拷贝率高到那种程度，两数照样一模一样）。"
         "**要一眼看穿拷贝，靠的是「去重后」那一列与逐格 hash，不是我提的那一列。**\n")
S.append("\n🔴 **裁定：撤我那条。** v3 尺面加 **`n_distinct_cells`＋`dup_groups`（成员坐标）＋逐格 `cell_hash8`** 三枚，"
         "**⛔ 加 `union_max_distinct_cells`**。它的「⛔ 装饰件」这条我原样收回。\n")
S.append("\n**这枚账记我头上（血账第 34 处）**：难看点不在「提了个没用的列」，而在**同一批里我上午刚用同一把刀批评过编程侧**——"
         "我说「`DOOR_A` 点集均值 17.0110 是**单色 mask 下的恒等式・零信息量**，⛔ 当独立读数」。"
         "转头我自己就要求加一列恒等式。**同族＝只要求别人、自己照犯。** 新律：**要求别人加一列／一条判据前，"
         "先在真件上算一次「它有没有可能分叉」；不可能分叉的量＝零信息，⛔ 上岗。**\n")
S.append("\n### 二、它的反证臂采认（我也独立复现）\n")
S.append("\n`r4c2` 整格 md5 **`%s`**・`r4c3` 整格 md5 **`%s`**・两格不透明 RGB 数**都是 38** ⇒ **同色数、不同图**，逐字复现。"
         "这条正好补上我那处更正的另一半：上界那条讲「拷贝不会抬高 max」，这条讲**「max 相等也证不了是同一张」**。"
         "⇒ 写进口径：**判重只认整格像素 md5，⛔ 认色数相等**（与我 §八十五 给编程侧的「像素 md5 钉引擎侧」同源，两把刀都别再退回顾里色数）。\n" % (c2.hexdigest()[:8], c3.hexdigest()[:8]))
S.append("\n### 三、🔴 我从它那句「占位行」里挖出一条真风险：**重跑出厂器会把 die 打回 idle**\n")
S.append("\n它上报第②条问「`dup_kind` 会把占位行写成明面事实，是否进正档由我裁」。我先现读出厂器，而不是先裁：\n")
S.append("\n```\n")
for k, v in ph:
    S.append(f"{BH.split('/')[-1]}:{k}| {v}\n")
S.append("```\n")
S.append("\n⇒ **裁：进正档**，而且要写准**两件事的分别**（这分别正是风险本身）：\n")
S.append("\n1. **现役图集已不是占位**：`y0=640` 那一行**去重后＝3 种、不同 hash＝3**，`per_cell_max`＝41・"
         "`union`＝58——若 die 行真是 `[idle]*4`，去重后只能是 **1**。所以 v5 接线确实把真 die 帧写进了在架件（`%s`）。\n" % am)
S.append("2. **出厂器还是占位**：`build_hero128.py`（`%s`／%d B・cd 第 13 行在册・**它同时是我 K=64 的取值正源**）"
         "的 :171／:172／:175 三行仍写着 `walk_down=[idle]*4`／`walk_up=[back]*4`／`die=[idle]*4`，"
         "注释原文就是「占位：概念图没有正面走／概念图只有背面一帧・暂静态／占位：概念图没有倒地」。"
         "**它的 `atlas = Image.new(CELL*4, CELL*6)` 尺寸与在架件逐字相符（512×768）⇒ 它一旦被人当产出器再跑一遍，"
         "die 行会静默退回 idle 四拷贝，而 v5 接线在 `player.gd` 侧毫无察觉（槽名没变、region 没变、md5 变了而已）。**\n"
         % (rid(BH)[0], rid(BH)[1]))
S.append("\n🔴 **这正是我血账第 14 处的镜像形**：那次是「换了图集却没让开关带上第 5 行」，这次是「**图集早就换了、出厂器没换**」。"
         "两条令（归编程侧执行・与背景刀不冲突）：\n")
S.append("\n- **令一・`build_hero128.py` 就地加一段显式停刀注释**：写明「本件 `rows` 段＝12-05 概念图口径・已过期・"
         "**⛔ 当产出器跑**・本件现役价值＝`K = 64`（:24）的可读正源」。加注释＝件换身份，**回报新 md5／字节／LF**，"
         "我在 cd 那行旁边挂 🔴 定注（旧行字面⛔ 改・存活记录律）。\n")
S.append("- **令二・任何人要重产图集，先让 `rows` 段与在架件逐行对上**（`n_distinct_cells`／`cell_hash8` 两列现读比），"
         "对不上就⛔ 跑。这条与作者的票直接相关：**作者那一票「选 B 修不掉 die 第四帧」之上再加一层——"
         "选什么帧都挡不住出厂器把它覆盖回去**，除非令一落地。\n")
S.append("\n### 四、趟次指针腐烂：它做对了，我的指令结构性会腐烂\n")
S.append("\n它现读 cd 表得出「run9 已满・我走 run10」，并指出我给它的「从 run9 起」属**已腐烂的指针**。**成立。**"
         "我这边又消耗了两趟：现扫表内已用趟次＝**%s・最大 run%d**（run10＝A′ 那批、run11＝我的三把刀）。"
         "⇒ 只要我还在持续升格，**我给对端的任何绝对趟次数都会在我发出后失效**。\n" % (runs, max(runs)))
S.append("\n🔴 **新律（两条）**：① **趟次⛔ 预分配**——对端每次落件前自己现读 `cd` 表取 `max+1`（它已经是这么做的，这条把我那边的口头约定转正）；"
         "② **命名空间划开**：双下划线 **`__runN` 只由我在升格进 cd 时添加**，⛔ 出现在 `_tools/`／`_tmp/` 源件名里；"
         "源侧复跑编号用单下划线 `_runN` 或 `_r2/` 目录（这是现有惯例）。本轮不追究（它只是引用了我的口径），下月起按此走。\n")
S.append("\n### 五、还有两件我没盘、如实标着\n")
S.append("\n1. 它报「`cellar_bg.png`・PLTE 槽 256・槽内不同色 10・**终端现算・⛔ 未落盘**」。**自报未留痕＝采认但只当自报**；"
         "我这边的同一件事已有实体刀（`e02568f0`・10 支・r140/r142 两把），所以那条数不需要它的取证——**它肯自己标「⛔ 未落盘」是对的**。"
         "新口径同 §八十八：读数要留可复跑实体刀，⛔ 只跑在终端里。\n")
S.append("2. 它目视 `4dc9d24b`（v4 交付件）判「画风未走偏・同一造物」——**这枚眼在我这边只算它的回执**，"
         "作者一票（A/B/C）仍要我自己看图；我此前的「我看不到图片」限制照旧，**我读 PNG 文件本身是可以的**，"
         "等背景件 `cellar_bg_p2_v1.png` 到位我先用眼睛过一遍再写 V10。\n")
S.append("\n### 六、本回合动过的件（改动前现读身份・终值由本刀 stdout 给）\n")
for k, p in (("裁定", P_ADJ), ("cd", P_CD), ("AGENTS", P_AG)):
    m, b, lf, cr = rid(p)
    S.append(f"\n- `{os.path.basename(p)}`＝**改动前** `{m}`／{b} B／LF {lf}／CR {cr}\n")
S.append("\ncd 第十二趟升格 **3 枚**（表体 45→**48**）：它的 probe 刀 `b545f8a0`／13 932・它的 probe stdout `b295a9ea`／9 158"
         "（恒等式复算与 r4c2/r4c3 反证的取证面）・我的 r143 本体。下一趟＝**run13**（🔴 按 §四 新律：这句也会腐烂，"
         "**谁落件谁现读自取，⛔ 拿我这句当令**）。\n")
BLOCK = "".join(S)
assert "第 34 处" in BLOCK and "重跑即回退" in BLOCK or "重跑会把" in BLOCK
assert txt(P_ADJ).count("## §八十九") == 0
n0 = len(txt(P_ADJ).split("\n"))
with io.open(P_ADJ, "a", encoding="utf-8", newline="") as f:
    f.write(BLOCK)
print(f"\n裁定 append §八十九：LF {n0} -> {len(txt(P_ADJ).split(chr(10)))}・{rid(P_ADJ)[0]}")

# ══════ 三、AGENTS 第 34 处
la = txt(P_AG)
lines = la.split("\n")
roll = next(k for k, v in enumerate(lines) if "血账同族**三十处**" in v)
assert "第 33 处" in lines[roll] and "第 34 处" not in lines[roll]
ADD = ("・**要求别人加一列判据前没验「这列有没有可能分叉」，提出一条恒等式装饰列**"
       "（12-09・第 34 处・SPR45 §八十九 一・我对帧表工坊下「请并列 `union_max_per_cell` 与 `union_max_distinct_cells`，"
       "某列全拷贝时两数会呷平」——真 atlas 六行现算：`per_cell_max ≡ distinct_max` 且 `union ≡ union_distinct` **无一格分叉**，"
       "第 0/128/256 行去重后只剩 1～2 种仍一模一样；max 与 set-union 都对重复幂等，这是恒等式不是巧合）"
       "・**最难看的地方**：**同一批里我上午刚用同一把刀批评过编程侧**——「`DOOR_A` 点集均值 17.0110 是单色 mask 下的恒等式・零信息量・⛔ 当独立读数」"
       "（§八十五 一），即**我只要求别人、自己照犯**；由对端顶回并自证（它给了 `:49` 恒等验证行）才没落地"
       "・**修法＝上岗任何一列／一条判据前，先在真件上算一次「它有没有可能分叉」；不可能分叉的量＝零信息，⛔ 上岗；"
       "要看穿重复，用的是去重计数与逐件指纹，不是把同一个 max 算两遍**）")
lines[roll] = lines[roll].rstrip() + ADD
NEWA = "\n".join(lines)
assert NEWA.count("第 34 处") >= 1 and len(NEWA.split("\n")) - 1 == 561
with io.open(P_AG, "w", encoding="utf-8", newline="") as f:
    f.write(NEWA)
print(f"AGENTS 第 34 处：LF {len(la.split(chr(10)))-1} -> {len(NEWA.split(chr(10)))-1}・{rid(P_AG)[0]}")

# ══════ 四、cd 第十二趟
PROMO = [(PROBE, "wf_TK_v4_dup_cell_probe_v1__run12.py",
          "帧表工坊 24 格逐件指纹尺（恒等式复算・r4c2/r4c3 同色数不同图的取证面・出厂器 :170–:177 现读）・SPR45 §八十九 一/二/三 的对方侧原件"),
         (PROBE_OUT, "wf_TK_v4_dup_cell_probe_out_v1__run12.txt",
          "其唯一正源 stdout（`:35` 14 种／`:36` 4 组／`:49` 恒等验证 True／`:57` 孤儿格／`:59` r4c2≠r4c3）・我的 r143 与它逐字同"),
         (SELF, "s45_r143_knife__run12.py",
          "主理人独立复算刀（在架 atlas 六行 per/dist・union・不同 hash 全算・出厂器三行占位现读・cd 趟次现读）・§八十九 的实物")]
cl = txt(P_CD).split("\n")
body0 = sum(1 for v in cl if v.startswith("| `") and "---" not in v)
last = max(k for k, v in enumerate(cl) if v.startswith("| `"))
NEWROWS = []
for srcp, dst, why in PROMO:
    m, b, lf, cr = rid(srcp)
    mt = datetime.datetime.fromtimestamp(os.path.getmtime(srcp)).strftime("%m-%d %H:%M:%S")
    dpath = os.path.join(CDDIR, dst)
    assert not os.path.exists(dpath), f"{dst} 已在盘"
    shutil.copyfile(srcp, dpath)
    m2, b2, lf2, cr2 = rid(dpath)
    assert (m, b) == (m2, b2)
    NEWROWS.append(f"| `{dst}` | `{srcp.replace(chr(92), '/')}` | `{m2}` | {b2} | {lf2} | {cr2} | {mt} | {why} |")
    print(f"  升格 {dst:44s} {m2}/{b2}B/LF{lf2}/CR{cr2} ✓")
cl = cl[:last + 1] + NEWROWS + cl[last + 1:]
now = datetime.datetime.now().strftime("%H:%M:%S")
NOTE = (f"- **第十二趟（2026-12-09 {now}・刀＝`_tmp/s45_r143_knife.py`・⛔ 覆盖前十一趟）**：§八十九 依赖的三枚入表（表体 {body0}→**{body0 + 3} 行**）。"
        "🔴 **本趟登记三件实事**：① 帧表工坊顶回**成立**——我在真 atlas（`c8e6dc5f`／49 317）六行现算 `per_cell_max ≡ distinct_max`・"
        "`union ≡ union_distinct`，**无一格分叉**⇒ 我那条「并列两口径」是恒等式装饰列・**已撤**（主理人血账第 34 处）；"
        "② **重跑出厂器会把 die 打回 idle**——`build_hero128.py`（`%s`／%d B）**:171**`walk_down=[idle]*4`／**:172**`walk_up=[back]*4`／"
        "**:175**`die=[idle]*4` 三行仍是占位，而在架图集 y0=640 行去重后＝**3 种**（真 die 帧已在架）⇒ "
        "**本表第 13 行那枚 `build_hero128__run3.py` 的用途只限「`K = 64` 的可读正源」，⛔ 当产出器跑**（旧行字面不改・判读以本注为准）；"
        "③ 趟次命名空间划开：**`__runN`（双下划线）只由我升格时添加**，源侧复跑用 `_runN`／`_r2/`，"
        "且**对端⛔ 按我给的任何绝对趟次落件，每次现读本表取 max+1**（我给帧表工坊的「从 run9 起」已腐烂两轮・它自己现读纠正、做得对）。"
        f"🔴 表内已用趟次＝[1..12]・下一趟＝**run13**（本句本身也会腐烂）。" % (rid(BH)[0], rid(BH)[1]))
i11 = next(k for k, v in enumerate(cl) if v.startswith("- **第十一趟"))
cl = cl[:i11] + [NOTE, ""] + cl[i11:]
NEWC = "\n".join(cl)
got = sum(1 for v in NEWC.split("\n") if v.startswith("| `") and "---" not in v)
assert got == body0 + 3, f"表体 {got} != {body0 + 3}"
with io.open(P_CD, "w", encoding="utf-8", newline="") as f:
    f.write(NEWC)
print(f"cd 第十二趟：表体 {body0} -> {got}・{rid(P_CD)[0]}・LF {len(NEWC.split(chr(10)))-1}")

print("\n=== 终态 ===")
for p in (P_ADJ, P_CD, P_AG, ATLAS, "resources/texture/generated/cellar_bg.png",
          "production/sprint-21/SPR21-FROZEN.md5"):
    m, b, lf, cr = rid(p)
    print(f"  {os.path.basename(p):44s} {m}/{b}B/LF{lf}/CR{cr}")
print("  背景产物存在=%s（应 False・编程侧在落刀路上）" % os.path.isfile("production/sprint-45/scene/cellar_bg_p2_v1.png"))
