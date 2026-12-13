#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r196_sec106.py · 作者第七轮追问（0.75）+ 运行时原型授权 落 §一〇六；r195 两枚入册"""
import hashlib
import os
import shutil
import time

ROOT = "D:/Create/Game/test-1"
P45 = os.path.join(ROOT, "production", "sprint-45")
CD = os.path.join(P45, "cd")
DOC = os.path.join(P45, "SPR45_裁定_生图中转站准入与首单_v1.md")
CDD = os.path.join(CD, "SPR45_cd_证据身份表_v1.md")
EXP_DOC = "d5a8adf2"
EXP_CD = "5465a4cc"
SENT = "VOTE7-LANDED"


def ident(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


print("[A] 前置现读")
dm, db, dl, dc = ident(DOC)
cm, cb, cl, cc = ident(CDD)
print("[A]|正档|%s/%d/LF %d/CR %d|期望 %s|%s" % (dm, db, dl, dc, EXP_DOC, "OK" if dm == EXP_DOC else "🔴"))
print("[A]|cd  |%s/%d/LF %d/CR %d|期望 %s|%s" % (cm, cb, cl, cc, EXP_CD, "OK" if cm == EXP_CD else "🔴"))
assert (dm, cm) == (EXP_DOC, EXP_CD), "身份漂移——停手"

SEC = """

---

## §一〇六、作者第七轮：他反问「**不能是 0.75 嘛？**」＋拍「**先运行时原型再授权**」（2026-12-09）

<!-- VOTE7-LANDED -->

### 一、票面逐字与我的处理（⛔ 拿算术替他否决，也⛔ 拿算术替他放行）

| 题 | 作者票面逐字 | 效力 |
|---|---|---|
| ZOOM 取值 | 「**不能是 0.75 嘛？**」 | 🟡 **不是票，是问句**。⇒ `ZOOM=0.75` **不排除**，改为进原型实测项；§一〇五 二 那句「保硬边的可行值只有 {1.0／0.5／0.25}」**收窄为「只有整数比天然保硬边」**，0.75 归入「要实测才知道坏到什么程度」那一档。 |
| 脱冻结面 | 「**先运行时原型再授权**」 | 🔴 **硬约束**：⛔ 改任何 `.gd`（39 枚冻结面一枚都不动）・⛔ 刷 `SPR21-FROZEN.md5`・原型一律**运行时覆盖**（`-s` SceneTree 驱动 + `root.get_node("Game")` 取节点后 `set` 属性），产物只落 `_tools/`（gitignored）＋截图。 |

### 二、0.75 到底会怎样：两条实现路径，判据不同

算术（本趟现读口径沿用 §一〇五 二）：`TILE=128 × ZOOM=0.75 ⇒ 每格 96 屏 px`・视野 `1280/96 × 720/96 = 13.33 × 7.50`（floor **13×7＝91 格**）。
**91 格这个视野本身不差**（现状 400 格是「一览全房」，220 格偏大，50 格看不见墙）——所以 0.75 唯一的疑点就是**像素质感**，而它取决于走哪条路：

- **路 A｜运行时非整数缩放**：图集切格仍 128，`camera.zoom = 0.75`。`128→96` 是 **4:3 非整数比**：
  每 4 列源像素压成 3 列屏像素 ⇒ 逐列宽度不齐（1/2/1/2…）。`filter=Nearest` 下**静止画面通常可看**，
  但**滚动时每帧对齐关系会变 ⇒ 爬像素（pixel crawling）**；`filter=Linear` 则直接糊。
- **路 B｜把切格改成 96**：`HERO_ATLAS_CELL := 128` → 96、图集重切、`ZOOM=1.0`。
  源＝屏 1:1 ⇒ **硬边天然成立、零爬像素**，视野与 A 完全相同（91 格）。
  代价：`hero128_atlas.png`（512×768＝4×6 格）得按 96 重切＝**美术重排**（非重画造型，是切格重排），
  且 `assets.gd:300` 的 region 式与 `:256` 常量都要改（脱冻结）。

⇒ **我的推荐顺位：A 先跑（零成本、只读），用实测决定要不要付 B 的重排代价。**
若 A 的爬像素在滚动镜头下肉眼可忍 ⇒ 0.75 直接成立、⛔ 动图集；若不可忍 ⇒ 只剩「0.75 走 B 重排」或「退回整数比 0.5」两选一，那时再开票。

### 三、🔴 原型点单（可证伪判据・交编程侧）

环境变量式沿用现网探针口径（`SMOKE=1`・`SMOKE_SEED` 必钉・⛔ 动 `scripts/**`）：

1. **三档 × 两态共 6 组**：`ZOOM ∈ {1.0, 0.75, 0.5}`（`TILE=128` 运行时覆盖 `camera.zoom` 与
   `TileMapLayer.tile_set.tile_size`／`texture_region_size`）×〔**静止帧**・**滚动帧**〕。
   滚动帧必须真的移动相机（同一段位移、同一 seed），⛔ 只截静帧就当验过。
2. **硬边实测口径**（⛔ 「看起来还行」）：逐帧对同一矩形区域做 `Nearest` 解码，统计
   **① 连续同色像素游程长度的分布**（整数比下恒等，4:3 下会出现 2,1,2,1 交替）・
   **② 滚动前后同一源像素的落点漂移矩阵**（爬像素的直接证据）・
   **③ 边缘像素是否出现源色表外的新色**（`filter` 是否为线性）。三项都要逐档打印枚数。
3. **判收口径**：作者要看图才能判 ⇒ **必须先出 `present_visualization` 页**（六宫格：三档 × 两态），
   纯文字票不算目视。
4. ⛔ 改 `.gd`・⛔ 刷冻结表・⛔ 写 `resources/**`；产物只落 `_tools/s46_zoom128/`＋截图，取证件成对 `_runN.log`。
5. 🔴 一条我已现读、会影响原型结论的耦合：`ARENA_W := 44`／`ARENA_H := 28`（`game_main.gd:59/:60`）与
   `player.gd:630`・`slug.gd:292-293` 的 `* 16.0` 是**绑死 TILE=16 的字面量**——原型里若只覆盖 `TILE`，
   可玩区会算成 4 倍大的空场；⇒ 原型必须**同时按 `16→128` 比例覆盖那三处乘数**，否则截出来的「空旷」是假象。

### 四、下一步

1. 点单已可下发（⛔ 等 ZOOM 定值——本轮就是要拿原型去定它）。
2. 定值回来后再写 `SPR46_设计实稿_尺度统一` ＋ 脱冻结授权票。
3. `SPR46_验证口径.md`（分族阈值表）仍未写；它得含本节这三列实测口径，否则「硬边有没有破」无法验收。
4. 🔴 血账 44 待回写 `AGENTS.md`（收官刀）；本趟再自证一次：**⛔ 用 Unicode 转义写查找键**（上一趟「趟」的码点写错造了个假红）。
"""

txt = open(DOC, encoding="utf-8").read()
if SENT in txt:
    print("[B][SKIP] §一〇六 已落")
else:
    with open(DOC, "a", encoding="utf-8", newline="\n") as f:
        f.write(SEC)
    print("[B]|§一〇六 已落 EOF")
nm, nb, nl, nc = ident(DOC)
lg = open(DOC, encoding="utf-8").read().split("\n")
sn = [i for i, l in enumerate(lg) if SENT in l]
hdr = [i for i in range(sn[0] - 1, -1, -1) if lg[i].startswith("## ")][0] if sn else -1
print("[B]|正档终值|%s/%d B/LF %d/CR %d|哨兵 @ %s|所属节标题 @ %s"
      % (nm, nb, nl, nc, [i + 1 for i in sn], [i + 1 for i in [hdr]] if hdr >= 0 else "未定位"))
print("[B]|节标题原文| %s" % (lg[hdr] if hdr >= 0 else "——"))

print("\n[C] cd 第卒趟：r195 两对入册（自引用坑已修：跑完后由本刀登）")
PAIRS = [
    ("_tmp/s45_r195_sec105.py", "s45_r195_sec105__run29b.py",
     "🔴 作者第六轮两票落档臂（世界格真升 128・推翻 P-3 后半句）+ cd 表行改写"),
    ("_tmp/s45_r195_sec105__run29b.log", "s45_r195_sec105__run29b.log",
     "本臂 stdout・§一〇五 的 ZOOM 五档表与重画规模枚数的落档记录"),
]
rows = []
for src_rel, dst, use in PAIRS:
    src = os.path.join(ROOT, src_rel)
    if not os.path.exists(src):
        print("[C]|🔴 源不在盘|%s" % src)
        continue
    shutil.copyfile(src, os.path.join(CD, dst))
    sm, sb, sl, sc = ident(src)
    tm, tb, tl, tc = ident(os.path.join(CD, dst))
    print("[C]|%s|%s/%d/LF %d|相符=%s" % (dst, sm, sb, sl, (sm, sb, sl) == (tm, tb, tl)))
    assert (sm, sb, sl) == (tm, tb, tl), "回读不符——停手"
    mt = time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(src)))
    rows.append("| `%s` | `%s` | `%s` | %d | LF %d | CR %d | %s | %s |" % (dst, src_rel, sm, sb, sl, sc, mt, use))

lines = open(CDD, encoding="utf-8").read().replace("\r\n", "\n").split("\n")
if any("s45_r195_sec105__run29b.py" in l for l in lines):
    print("[D][SKIP] 表行已存在")
else:
    last = max(i for i, l in enumerate(lines) if l.startswith("| `"))
    lines[last + 1:last + 1] = rows
    print("[D]|表尾插入于原第 %d 行之后|新增 %d" % (last + 1, len(rows)))
hit = [i for i, l in enumerate(lines) if l.startswith("- **") and "20:4x" in l]
assert len(hit) == 1, "第廿九趟锚点非唯一：%s" % [i + 1 for i in hit]
if any(l.startswith("- **") and "s45_r196_sec106" in l for l in lines):
    print("[E][SKIP] 第卒趟已在")
else:
    NOTE = ("- **第卒趟（12-09 21:1x、⛔ 覆盖前九趟）**：作者**第七轮**到的不是票是问句——「**不能是 0.75 嘛？**」"
            "⇒ ⛔ 我拿整数比算术替他否决，`0.75` 转**实测项**（`TILE=128×0.75 ⇒ 每格 96 屏 px・视野 floor 13×7＝91 格`，"
            "视野本身是三档里最像「能玩」的一档，疑点只在像素质感）；两条实现路径分列："
            "**路 A** 运行时非整数缩放（128→96＝4:3，Nearest 下静止可看、滚动会爬像素）・"
            "**路 B** 切格改 96 + `ZOOM=1.0`（硬边天然成立、视野同 91 格，代价＝图集重排）。推荐 A 先跑零成本。"
            "**另一票**「**先运行时原型再授权**」＝🔴 硬约束：⛔ 改任何 `.gd`（39 枚冻结面一枚不动）・⛔ 刷冻结表・"
            "原型全走 `-s` 驱动 + `root.get_node(\"Game\")` 运行时覆盖。点单已写进 §一〇六 三："
            "三档 ×〔静帧／滚动帧〕共 6 组・硬边三列实测（游程分布／落点漂移矩阵／源色表外新色）・"
            "🔴 必须同时按 16→128 比例覆盖 `ARENA_W/H` 与 `* 16.0` 那三处乘数（否则截出来的「空旷」是假象）・"
            "判图前先出 `present_visualization` 六宫格。r195 两对入册（表体 **145→147**）。"
            "本刀自己的 stdout ⛔ 由本刀登记（血账 44 自引用时序坑），留下一趟补登。\n")
    lines[hit[0]:hit[0]] = [NOTE]
    print("[E]|第卒趟插入于 L%d" % (hit[0] + 1))
with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(lines))

b = open(CDD, "rb").read()
t = b.decode("utf-8").split("\n")
r2 = [i for i, l in enumerate(t) if l.startswith("| `")]
print("[F]|cd 终值|%s/%d B/LF %d/CR %d|表体=%d|未闭合=%s|趟次行=%d"
      % (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13), len(r2),
         [i + 1 for i in r2 if not t[i].rstrip().endswith("|")] or "无",
         sum(1 for l in t if l.startswith("- **"))))
print("\n[done] r196")
