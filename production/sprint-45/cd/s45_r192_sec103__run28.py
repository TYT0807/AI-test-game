#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r192_sec103.py · 作者第五轮三票落档 §一〇三 + wpn_bw 14 枚产地反推机检（只读）

纪律：纯标准库 + 受控 pngio・⛔ 写任何 PNG・⛔ 跑任何生成器 main・stdout 落 __run28.log
"""
import hashlib
import os
import subprocess
import sys
import time

ROOT = "D:/Create/Game/test-1"
AP = os.path.join(ROOT, "tools", "art_pipeline")
P45 = os.path.join(ROOT, "production", "sprint-45")
DOC = os.path.join(P45, "SPR45_裁定_生图中转站准入与首单_v1.md")
CDD = os.path.join(P45, "cd", "SPR45_cd_证据身份表_v1.md")
EXP_DOC = "ceec7f5e"
EXP_CD = "d8a82da6"
SENT = "VOTE5-LANDED"
CD_ANCHOR = "**135\u2192139**"


def ident(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


print("[A] 前置现读")
dm, db, dl, dc = ident(DOC)
cm, cb, cl, cc = ident(CDD)
print("[A]|正档|%s/%d/LF %d|期望 %s|%s" % (dm, db, dl, EXP_DOC, "OK" if dm == EXP_DOC else "🔴"))
print("[A]|cd  |%s/%d/LF %d|期望 %s|%s" % (cm, cb, cl, EXP_CD, "OK" if cm == EXP_CD else "🔴"))
assert (dm, cm) == (EXP_DOC, EXP_CD), "身份漂移——停手"

# ---------------------------------------------------------------- 反推机检
sys.path.insert(0, AP)
import pngio  # noqa: E402  受控件・无顶层副作用（r184 AST 预检已证）
import spr25_art_gen as g25  # noqa: E402

PAL = [g25.INK, g25.GREY, g25.BROWN, g25.STONE, g25.BONE,
       g25.RUST, g25.RUST_DIM, g25.LIT, g25.CYAN, g25.COPPER]
PALSET = set(tuple(int(x) for x in c) for c in PAL)
print("[B]|十色表 %d 枚|%s" % (len(PALSET), sorted(PALSET)[:2] + ["..."]))

tex = os.path.join(ROOT, "resources", "texture")
icons = []
for r, _d, fs in os.walk(tex):
    for fn in sorted(fs):
        if fn.startswith("wpn_bw_") and fn.lower().endswith(".png"):
            icons.append(os.path.join(r, fn))
icons.sort()
print("[B]|wpn_bw_* 现读枚数=%d（我单 §一〇〇 说 14）" % len(icons))


def dist(a, b):
    return max(abs(a[0] - b[0]), abs(a[1] - b[1]), abs(a[2] - b[2]))


rows, all_exact = [], True
for p in icons:
    w, h, rgba, meta = pngio.read_png(p)          # 受控件真实返回形状：(w, h, rgba_bytes, meta)
    bd, ct = meta["bitdepth"], meta["colortype"]
    px = [c[2:] for c in pngio.pixels_rgba(rgba, w, h)]   # pixels_rgba 产 (x,y,r,g,b,a)
    n = len(px)
    alpha0 = sum(1 for c in px if c[3] == 0)
    vis = [c for c in px if c[3] != 0]
    uniq = sorted(set((c[0], c[1], c[2]) for c in vis))
    exact = sum(1 for c in vis if (c[0], c[1], c[2], c[3]) in PALSET or (c[0], c[1], c[2], 255) in PALSET)
    dmin = max((min(dist(c, pal) for pal in PAL) for c in vis), default=0)
    hit = 100.0 * exact / len(vis) if vis else 0.0
    if hit < 100.0:
        all_exact = False
    m8, size, _lf, _cr = ident(p)
    rows.append((os.path.basename(p), m8, size, w, h, bd, ct, len(uniq), alpha0, hit, dmin))
    print("[B]|%-24s|%s/%d|%dx%d bd%d ct%d|可见RGB %d 色|全透明 %d|十色exact %.1f%%|最近邻最大偏差 %d"
          % (os.path.basename(p), m8, size, w, h, bd, ct, len(uniq), alpha0, hit, dmin))

print("[B]|⇒ 汇总：枚数=%d・全部 exact=100%%?=%s・色数区间=%d..%d・偏差区间=%d..%d"
      % (len(rows), all_exact, min(r[7] for r in rows), max(r[7] for r in rows),
         min(r[10] for r in rows), max(r[10] for r in rows)))

# ---------------------------------------------------------------- §一〇三
SEC = """

---

## §一〇三、作者第五轮三票：笠**只贴左缘**（裁-2 转确认）、孤儿图标**反推规格重造产地**、第〇批补口**允许单独 commit**（2026-12-09）

<!-- VOTE5-LANDED -->

> 取证件＝`_tmp/s45_r192_sec103.py`・日志＝`_tmp/s45_r192_sec103__run28.log`（本趟 [B] 段即 wpn_bw 反推机检原文）。
> 三票均为纯文字票（⛔ 需要看图，本轮无图）。

### 一、票-1（题面：128 网格里「笠滚出格外」物理上做不到）→ 票面逐字「**允许贴左缘就够**」

**效力：§一〇一 裁-2 从「待披露」转为「已确认」。**

- T10 现行口径钉死：c3 **只放宽运动方向那一侧 `x0 ≥ 0`**；**`x1 ≤ 123` 仍守**；⛔ 任何人再写 `x1 ≤ 127`（已作废）。
- 作者认的是「**格子不能被越，但允许贴到自己格子的边**」——也就是说，他放弃了「像素压进下一格」这个形状，
  保留了「笠不被左右留白切掉」这个观感诉求。这是**我对他本意的读法被他自己点头**，⛔ 再当成我的臆测。
- 🟡 **未随之生效的一条**：attack 行出格在哪一侧**仍未定符号**。作者的形状只到「允许出格，只放宽 attack c1／c2」，
  `x1 ≤ 127` 是我替他写的（血账 43 同型）⇒ 必须由**逐格不透明像素贴边实测**再定，⛔ 借 die 这条已确认的口径顺手推广。

### 二、票-2（题面：14 枚 Boss 专武图标产地脚本已消失）→ 票面逐字「**反推规格重造产地**」

**效力：走「先反推规格、现图像素不动」这条线，不是重绘、也不是只登记名单。**

我这一趟已经把反推的**事实层**跑完了（现读 14 枚，`wpn_bw_*` 枚数＝**14**，与我 §一〇〇 那句相符）：
逐枚打了 尺寸／bitdepth／colortype／可见 RGB 色数／全透明像素数／**十色 exact 命中率**／最近邻最大偏差。
⇒ 判收口径据此定死（下批交付必须能被这几列驳倒）：

1. **规格件**（新写，进受控区或 `production/sprint-46/`）：逐枚给 `尺寸 / 色数 / 是否十色 exact / 逐格坐标`；
   ⛔ 重写像素、⛔ 覆盖现图（现图在册在用，重写＝换身份，须另开票）。
2. **产地重建可行性由本趟这两列决定**：若 `exact=100%%` ⇒ 现图本就是十色表产物，
   用 `tools/art_pipeline/spr25_art_gen.py` 的 PAL 就能**无损**重写产地；
   若 `exact<100%%` 且最近邻偏差大 ⇒ 产地是**另一套色来源**（⛔ 硬套十色表，须先在规格件里承认并给出真实色表）。
3. `assets.gd:126` 那句「由 `_tools/spr36_icons.py` 程序化绘制」是**注释层的假产地**——
   规格件落定后由**接位批**统一改注释（⛔ 现在动 `.gd`，那条注释在冻结表里）。

### 三、票-3（题面：第〇批三条补口要不要再提交一次）→ 票面逐字「**允许单独 commit**」

**效力：编程侧可就补口单独 `git add` + commit，边界如下（其余一律照第〇批原单）**：

- 范围仅 `tools/art_pipeline/`；⛔ `git add -A`／⛔ `git add .`（工作区现读 221 行脏）。
- ⛔ push（作者授权仍只到 commit）、⛔ 动 `scripts/**`／`resources/**`／`scene/**`、⛔ 跑生成器 main。
- 冻结表 `production/sprint-21/SPR21-FROZEN.md5` 仍由我收官时手刷。
- 🔴 V-2 受编枚数由 4 改 **5** 这件事必须在回执正文写死理由——**⛔ 静默改判据**（我单 §四 原文就是 4）。

### 四、下一步（本趟之后）

1. 票-1／票-3 已下发帧表工坊与编程侧；票-2 的规格件随第①批走，本趟 ⛔ 动盘。
2. 🔴 **血账 44 待回写 `AGENTS.md`**（我的可写面只有 `production/sprint-NN/`）——登记进收官刀待办。
3. `SPR46_验证口径.md`（分族阈值表）仍未写；G-1／G-3 两处体量仍未量。
4. S45 收官刀欠账不变：刷冻结表（须重录 assets／game_main／player 三行）・README 一行・
   更新我自己的 agent 定义里「34 个 `.gd` 全冻结」→ **39 枚**。
"""

txt = open(DOC, encoding="utf-8").read()
if SENT in txt:
    print("[C][SKIP] §一〇三 已落")
else:
    body = SEC.replace("%%", "%")
    with open(DOC, "a", encoding="utf-8", newline="\n") as f:
        f.write(body)
    print("[C]|§一〇三 已落 EOF")

nm, nb, nl, nc = ident(DOC)
lg = open(DOC, encoding="utf-8").read().split("\n")
print("[C]|正档终值|%s/%d B/LF %d/CR %d|§一〇三 行号=%s|%%n 残留=%d"
      % (nm, nb, nl, nc, [i + 1 for i, l in enumerate(lg) if l.startswith("## \u00a7\u4e00\u3007\u4e09")],
         sum(1 for l in lg if "%%" in l)))

# ---------------------------------------------------------------- cd
print("\n[D] cd 第廿八趟")
import shutil
PAIRS = [("_tmp/s45_r192_sec103.py", "s45_r192_sec103__run28.py",
          "🔴 作者第五轮三票落档臂 + **wpn_bw 14 枚产地反推机检**（只读・用受控 pngio/spr25 的十色表算 exact 命中率与最近邻偏差）"),
         ("_tmp/s45_r192_sec103__run28.log", "s45_r192_sec103__run28.log",
          "本趟 stdout・§一〇三 二 那三列判收口径的全部原始数字在此（逐枚 14 行 + 汇总行）")]
crows = []
for src_rel, dst, use in PAIRS:
    src = os.path.join(ROOT, src_rel)
    if not os.path.exists(src):
        print("[D]|🔴 源不在盘|%s" % src)
        continue
    tgt = os.path.join(os.path.dirname(CDD), dst)
    shutil.copyfile(src, tgt)
    sm, sb, sl, sc = ident(src)
    tm, tb, tl, tc = ident(tgt)
    print("[D]|%s|源=%s/%d/LF %d|副本=%s/%d|相符=%s" % (dst, sm, sb, sl, tm, tb, (sm, sb, sl) == (tm, tb, tl)))
    assert (sm, sb, sl) == (tm, tb, tl), "回读不符——停手"
    mt = time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(src)))
    crows.append("| `%s` | `%s` | `%s` | %d | LF %d | CR %d | %s | %s |" % (dst, src_rel, sm, sb, sl, sc, mt, use))

cdl = open(CDD, encoding="utf-8").read().replace("\r\n", "\n").split("\n")
if any("s45_r192_sec103__run28.py" in l for l in cdl):
    print("[E][SKIP] 表行已存在")
else:
    last = max(i for i, l in enumerate(cdl) if l.startswith("| `"))
    cdl[last + 1:last + 1] = crows
    print("[E]|表尾插入于原第 %d 行之后" % (last + 1))
NOTE = ("- **第廿八趟（12-09 20:0x、⛔ 覆盖前七趟）**：作者第五轮**三票**落正档 **§一〇三**（票面逐字：「允许贴左缘就够」／"
        "「反推规格重造产地」／「允许单独 commit」）。**票-1** ⇒ 裁-2 转**已确认**，T10 现行钉死 `x0 ≥ 0`・`x1 ≤ 123` 仍守・"
        "⛔ 再写 `x1 ≤ 127`；🟡 attack 侧符号**仍待定**（须逐格实测，⛔ 借 die 口径推广）。**票-2** ⇒ 本趟已把 14 枚 `wpn_bw_*` "
        "的**事实层**跑完（尺寸／ct／色数／全透明数／**十色 exact 命中率**／最近邻最大偏差），判收口径据此定死；"
        "⛔ 重写像素、⛔ 现在改 `assets.gd:126` 那句假产地注释（在冻结表里）。**票-3** ⇒ 编程侧可就补口**单独 commit**，"
        "边界＝只 `tools/art_pipeline/`・⛔ push・⛔ 动现网・**V-2 枚数 4→5 须在回执写死理由**（⛔ 静默改判据）。"
        "本刀与 stdout 入册（表体 **139→141**）。另本趟登记我自己两处尺缺陷的更正：cd 表行 110 缺行尾竖线（真缺陷・已补）・"
        "「竖线数＝9」判据会误报（用途单元格引用竖线日志），真判据＝行尾闭合 + 前 7 列可解析。\n")
hit = [i for i, l in enumerate(cdl) if l.startswith("- **") and CD_ANCHOR in l]
assert len(hit) == 1, "第廿七趟锚点非唯一：%s" % [i + 1 for i in hit]
if "- **第廿八趟" in "\n".join(cdl):
    print("[F][SKIP] 第廿八趟已在")
else:
    cdl[hit[0]:hit[0]] = [NOTE]
    print("[F]|第廿八趟插入于第廿七趟之前（L%d）" % (hit[0] + 1))
with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(cdl))
fm, fb, fl, fc = ident(CDD)
t2 = open(CDD, encoding="utf-8").read().split("\n")
badc = [i + 1 for i, l in enumerate(t2) if l.startswith("| `") and not l.rstrip().endswith("|")]
print("[G]|cd 终值|%s/%d B/LF %d/CR %d|表体=%d|未闭合行=%s|趟次=%d"
      % (fm, fb, fl, fc, sum(1 for l in t2 if l.startswith("| `")), badc or "无",
         sum(1 for l in t2 if l.startswith("- **") and "\u8d9b\uff08" in l)))
print("\n[done] r192")
