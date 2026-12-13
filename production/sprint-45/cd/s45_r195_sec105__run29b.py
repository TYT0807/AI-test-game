#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r195_sec105.py · 作者第六轮两票落 §一〇五（世界格真升 128・需改 ZOOM）+ cd 第廿九趟"""
import hashlib
import os
import shutil
import time

ROOT = "D:/Create/Game/test-1"
P45 = os.path.join(ROOT, "production", "sprint-45")
CD = os.path.join(P45, "cd")
DOC = os.path.join(P45, "SPR45_裁定_生图中转站准入与首单_v1.md")
CDD = os.path.join(CD, "SPR45_cd_证据身份表_v1.md")
EXP_DOC = "0baf22e1"
EXP_CD = "1acef9c6"
SENT = "VOTE6-LANDED"

SEC = """

---

## §一〇五、作者第六轮两票：**世界格真升 128（他自翻「⛔ 动 ZOOM」）**・主角与敌人**维持等大**待重绘（2026-12-09）

<!-- VOTE6-LANDED -->

> 取证件＝`_tmp/s45_r194_zoom128.py`・日志＝`_tmp/s45_r194_zoom128__run29.log`（本档 §二 那张 ZOOM 扫描表全部出自该趟现读）。
> 两票均为纯文字票。⛔ 本趟未动任何盘上生产件。

### 一、票面逐字与效力

| 编号 | 题面（我给的形状） | 作者票面逐字 | 效力 |
|---|---|---|---|
| **票-4** | 「全栈迁 128」怎么重述（128 当世界格同屏只剩 3×1 格，与玩法互斥） | 「**世界格真升 128（需改 ZOOM）**」 | 🔴 **方向级・他自翻自己第四轮的 P-3 后半句**（P-3 原文＝「敌人 32→128 的补偿走敌人节点加 scale，⛔ 动 `ZOOM`」）。⇒ `const ZOOM := 3.0`（`game_main.gd:67`）从**禁令**转为**必改项**；P-3 的**前半句（敌人节点加 scale）仍有效**，只是不再是唯一补偿口。 |
| **票-5** | 主角与敌人屏上已等大（都 96 px），要不要拉开 | 「**维持等大，重绘完再看**」 | ✅ 零改数值。⇒ **不动 `_hero_scale()` 缺省 0.25**、不动敌人；比例问题挂到 P-1 重绘落地后目视再定（判图必先出 `present_visualization` 页）。 |

谱系（⛔ 覆盖旧票）：§九十九 P-3（不动 ZOOM）→ **§一〇五 票-4 推翻其后半句**、前半句保留。§九十五 表行 1「全局 128 迁移」→ 由票-4 **确认其字面义**（我上一批读成「只主角用 128」的推荐项作废）。

### 二、🔴 我必须先摊给他看的一条：**「视野不变」与「保硬边」在世界格 128 下不可同时成立**

现读基准（本趟我自己解 IHDR・与编程侧普查逐档全等）：`TILE := 16`（`game_main.gd:61`）・`ZOOM := 3.0`（`:67`）・视口 1280×720・`stretch=canvas_items`
⇒ 屏上每格 **48 px**・视野 **26.67×15.00 ＝ 400 格**・可见世界 426.67×240.00 世界 px。

`TILE=128` 下扫 ZOOM（每格屏 px ＝ 128×ZOOM）：

| ZOOM | 每格屏 px | 视野（floor） | 源→屏比 | 硬边 |
|---|---|---|---|---|
| 1.0 | 128 | **10×5＝50 格** | ÷1 | ✅ 保（但同屏只见 50 格，房间基本看不见边界） |
| 0.75 | 96 | 13×7＝91 格 | 非整数 | 🔴 破 |
| **0.5** | **64** | **20×11＝220 格** | **÷2** | ✅ **保——三档整数比里唯一接近现状的** |
| 0.375 | 48 | **26×15＝390 格（≈现状视野）** | 非整数 | 🔴 **破**——「视野完全不变」这一档**恰好落在唯一会坏硬边的比值上** |
| 0.25 | 32 | 40×22＝880 格 | ÷4 | ✅ 保（但每格比现在还小 33%，角色会变米粒子） |

⇒ 三条结论，⛔ 我替他挑：
1. **保硬边的可行值只有 `ZOOM ∈ {1.0, 0.5, 0.25}`**（128→128／64／32 是整数比）。我的推荐＝**0.5**：视野 220 格（现状的 55%）、每格 64 屏 px（比现状 48 略大）、像素硬边原样保住。
2. **「视野和今天一模一样」＝ZOOM 0.375＝每格 48 px＝128→48 非整数比**——直接把本项目第一硬规（`spr25_art_gen.py:15`「硬边像素，无抗锯齿」）打破，除非另定重采样口径。这条必须他认了才走。
3. 🔴 **升世界格 128 会连带强制所有精灵源升格**：敌群 32 源在 `ZOOM=0.5` 下屏上只有 16 px（现在 96 px），要靠 `scale=6.0` 补回来＝放大糊图＝破硬边。⇒ **P-1「敌人重绘为原创」从「可选的美术债」升级为 128 迁移的硬前置**，两件事必须同一批。

### 三、代价如实登记（⛔ 隐瞒工程量）

- **必改 `.gd` 6 枚**（编程侧 K2 现读・我未复核）：`assets／game_main／hud／player／slug／upgrade_panel`——**全在 `SPR21-FROZEN.md5` 的 39 枚内** ⇒ 需要一次**脱冻结授权 + 收官重录**（表由我刷）。
- 🔴 我已现读坐实的**硬编码点**：`game_main.gd:5209` 碰撞四点 `Vector2(-8,-8)…(8,8)`（＝TILE/2 却没写成 TILE/2）、`:5376 … + Vector2(16,16)`、`ARENA_W := 44 / ARENA_H := 28`（`:59/:60`）与 `player.gd:630`・`slug.gd:292-293` 的 `* 16.0` 耦合。⇒ 只改 `const TILE` 不够，**这些地方不同步改就是碰撞盒与画面错位**。
- **重画规模（我本趟现读枚数）**：`16×16` **56 枚**（占在盘 50%）・`32×32` 27 枚・非方 27 枚・`monsters/` 21・`generated/` 83・`瓦片.png 64×64`（＝4×4 格 @16，@128 需重排成 512×512）。
- ⚠ E1 指纹含**房间格坐标**（`game_main.gd:1837-1854`，rooms 键是 `Vector2i`）⇒ 房间排布单位一变，指纹串就漂。这条是编程侧读的，我未跑门控验证（UNEXECUTED）。

### 四、下一步

1. 🔴 **再开一次判断栏（两项，一次问清）**：① `ZOOM` 取哪个值（0.5 推荐／1.0／0.25／认 0.375 并另定重采样口径）；② 授权哪几枚 `.gd` 脱冻结。⛔ 没这两句我不动 S46 实施单。
2. `SPR46_设计实稿_尺度统一` 待这两票才能起笔（我原先写的「美术先迁、代码后迁」**已改正**：`tile_size` 与 `±8` 字面量不自洽会让代码先红，顺序是**代码与字面量同批改、美术按新格制重排**）。
3. 第〇批补口已授权单独 commit（§一〇三 票-3），与本轮无关，编程侧可并行。
4. `wpn_bw_*` 14 枚产地可无损重建（§一〇三 二）——这条不受 128 迁移影响，因为它们是 **UI 图标档**，按 P-2 口径不归程序化精灵族的尺寸约束。
"""

print("[A] 前置现读")


def ident2(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


dm, db, dl, dc = ident2(DOC)
cm, cb, cl, cc = ident2(CDD)
print("[A]|正档|%s/%d B/LF %d/CR %d|期望 %s|%s" % (dm, db, dl, dc, EXP_DOC, "OK" if dm == EXP_DOC else "🔴"))
print("[A]|cd  |%s/%d B/LF %d/CR %d|期望 %s|%s" % (cm, cb, cl, cc, EXP_CD, "OK" if cm == EXP_CD else "🔴"))
assert (dm, cm) == (EXP_DOC, EXP_CD), "身份漂移——停手"

txt = open(DOC, encoding="utf-8").read()
if SENT in txt:
    print("[B][SKIP] §一〇五 已落")
else:
    with open(DOC, "a", encoding="utf-8", newline="\n") as f:
        f.write(SEC)
    print("[B]|§一〇五 已落 EOF")
nm, nb, nl, nc = ident2(DOC)
lg = open(DOC, encoding="utf-8").read().split("\n")
print("[B]|正档终值|%s/%d B/LF %d/CR %d|§一〇五 @ %s|§一〇三 仍在=%s"
      % (nm, nb, nl, nc, [i + 1 for i, l in enumerate(lg) if l.startswith("## \u00a7\u4e00\u3007\u4e94")],
         any(l.startswith("## \u00a7\u4e00\u3007\u4e09") for l in lg)))

print("\n[C] cd 第廿九趟：r193 / r194 两对入册（表体 141→145）")
PAIRS = [
    ("_tmp/s45_r193_logfix.py", "s45_r193_logfix__run28b.py",
     "🔴 补登臂：修「刀 promote 自己正在写的 stdout」造成的 0 字节登记・并改写表行・含两条本会话自犯尺缺陷的修法"),
    ("_tmp/s45_r193_logfix__run28b.log", "s45_r193_logfix__run28b.log",
     "本臂 stdout・`[E]` 段以结构锚点复核表体 141／未闭合行 无／趟次行 28"),
    ("_tmp/s45_r194_zoom128.py", "s45_r194_zoom128__run29.py",
     "🔴 §一〇五 取证件：自带 struct 解 IHDR 的现盘普查 + ZOOM 扫描（⛔ 不依赖受控件・⛔ 写盘）"),
    ("_tmp/s45_r194_zoom128__run29.log", "s45_r194_zoom128__run29.log",
     "本臂 stdout・§二 那张五行 ZOOM 表与 §三 重画规模枚数的全部原始出处"),
]
rows = []
for src_rel, dst, use in PAIRS:
    src = os.path.join(ROOT, src_rel)
    if not os.path.exists(src):
        print("[C]|🔴 源不在盘|%s" % src)
        continue
    tgt = os.path.join(CD, dst)
    shutil.copyfile(src, tgt)
    sm, sb, sl, sc = ident2(src)
    tm, tb, tl, tc = ident2(tgt)
    print("[C]|%s|%s/%d/LF %d|相符=%s" % (dst, sm, sb, sl, (sm, sb, sl) == (tm, tb, tl)))
    assert (sm, sb, sl) == (tm, tb, tl), "回读不符——停手"
    mt = time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(src)))
    rows.append("| `%s` | `%s` | `%s` | %d | LF %d | CR %d | %s | %s |" % (dst, src_rel, sm, sb, sl, sc, mt, use))

lines = open(CDD, encoding="utf-8").read().replace("\r\n", "\n").split("\n")
if any("s45_r194_zoom128__run29.py" in l for l in lines):
    print("[D][SKIP] 表行已存在")
else:
    last = max(i for i, l in enumerate(lines) if l.startswith("| `"))
    lines[last + 1:last + 1] = rows
    print("[D]|表尾插入于原第 %d 行之后|新增 %d" % (last + 1, len(rows)))
hit = [i for i, l in enumerate(lines) if l.startswith("- **") and "20:0x" in l]
assert len(hit) == 1, "第廿八趟锚点非唯一：%s" % [i + 1 for i in hit]
if any(l.startswith("- **") and "s45_r194_zoom128" in l for l in lines):
    print("[E][SKIP] 第廿九趟已在")
else:
    NOTE = ("- **第廿九趟（12-09 20:4x、⛔ 覆盖前八趟）**：作者**第六轮两票**落正档 **§一〇五**。"
            "**票-4** 逐字「世界格真升 128（需改 ZOOM）」＝🔴 **他自己推翻 §九十九 P-3 的后半句**（P-3 前半句「敌人节点加 scale」保留）"
            "・`const ZOOM := 3.0` 由禁令转必改项；**票-5**「维持等大，重绘完再看」⇒ ⛔ 动 `_hero_scale()` 缺省 0.25・比例挂到 P-1 落地后目视再定。"
            "我这把尺（`s45_r194`・自带 IHDR 解析）现读 **113 枚全等**（16×16=56／32×32=27／非方=27／≥64 边长=10——"
            "**那句「9 枚」是我错、编程侧纠得对**）。🔴 硬结论：**「视野不变」与「保硬边」在 TILE=128 下不可兼得**——"
            "保硬边的整数比只有 ZOOM ∈ {1.0(50 格)／0.5(220 格・推荐)／0.25(880 格)}，而**现状视野 400 格恰好落在 ZOOM=0.375 这个非整数比上**（128→48 破硬边）。"
            "⇒ 另加一条连带强制：**敌人源必须同步升 128**（否则靠 scale=6 补＝糊图），P-1 由美术债升级为 128 迁移硬前置。"
            "代价登记：必改 6 枚 `.gd` 全在 39 枚冻结表内（需脱冻结授权＋我重录）・`ARENA_W/H := 44/28` 与 `* 16.0` 耦合・"
            "`:5209` 碰撞四点 ±8・E1 指纹含房间格坐标（UNEXECUTED）。**下两项必须再拍**：ZOOM 取值／哪几枚 `.gd` 授权脱冻结。"
            "r193／r194 两对入册（表体 **141→145**）。\n")
    lines[hit[0]:hit[0]] = [NOTE]
    print("[E]|第廿九趟插入于 L%d（第廿八趟之前）" % (hit[0] + 1))
with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(lines))

b = open(CDD, "rb").read()
t = b.decode("utf-8").split("\n")
rows2 = [i for i, l in enumerate(t) if l.startswith("| `")]
print("[F]|cd 终值|%s/%d B/LF %d/CR %d|表体=%d|未以 \" |\" 结尾的表行=%s|趟次行=%d"
      % (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13), len(rows2),
         [i + 1 for i in rows2 if not t[i].rstrip().endswith("|")] or "无",
         sum(1 for l in t if l.startswith("- **"))))
print("[F]|⛔ 本刀自己的 stdout 不在本趟登记（自引用时序坑・由下一把刀补登）")
print("\n[done] r195")
