#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r198_sec107.py · 第卅二趟：帧表工坊驳回我的「等大」句——成立，落 §一〇七 + 就地更正两处"""
import hashlib
import os
import shutil
import time

ROOT = "D:/Create/Game/test-1"
DOC = os.path.join(ROOT, "production", "sprint-45", "SPR45_裁定_生图中转站准入与首单_v1.md")
CD = os.path.join(ROOT, "production", "sprint-45", "cd")
CDD = os.path.join(CD, "SPR45_cd_证据身份表_v1.md")
EXP_DOC = "0be7d31a"
EXP_CD = "4efdfe44"
SENT = "SEC107-LANDED"
TYPO = "注释逐字自" + "陆"
TYPO_OK = "注释逐字自" + "述"
ROW5 = "| **票-5** | 主角与敌人屏上已等大"

LOG = os.path.join(ROOT, "_tmp", "s45_r198_sec107__run32.log")
assert not os.path.exists(LOG), "取证 log 已存在——换号"
out = open(LOG, "w", encoding="utf-8", newline="\n")


def pr(s):
    print(s)
    out.write(s + "\n")


def ident(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


dm, db, dl, dc = ident(DOC)
pr("[A]|正档|%s/%d B/LF %d/CR %d|期望 %s|%s" % (dm, db, dl, dc, EXP_DOC, "OK" if dm == EXP_DOC else "MISMATCH"))
assert dm == EXP_DOC, "正档漂移——停手"
cm, cb, cl, cc = ident(CDD)
pr("[A]|cd|%s/%d B/LF %d/CR %d|期望 %s|%s" % (cm, cb, cl, cc, EXP_CD, "OK" if cm == EXP_CD else "MISMATCH"))
assert cm == EXP_CD, "cd 漂移——停手"

ls = open(DOC, encoding="utf-8").read().replace("\r\n", "\n").split("\n")

# ---- 1) 错字就地更正 ----
ty = [i for i, l in enumerate(ls) if TYPO in l]
pr("[B]|错字命中=%s（期望 1）" % [i + 1 for i in ty])
for i in ty:
    pr("[B]|原文片段| " + ls[i][ls[i].index(TYPO) - 12:ls[i].index(TYPO) + 40])
assert len(ty) == 1, "错字命中非唯一——停手"
ls[ty[0]] = ls[ty[0]].replace(TYPO, TYPO_OK, 1)
pr("[B]|更正后片段| " + ls[ty[0]][ls[ty[0]].index(TYPO_OK) - 12:ls[ty[0]].index(TYPO_OK) + 40])

# ---- 2) 票-5 行挂「未生效」 ----
r5 = [i for i, l in enumerate(ls) if l.startswith(ROW5)]
pr("[C]|票-5 行命中=%s（期望 1）" % [i + 1 for i in r5])
assert len(r5) == 1, "票-5 行命中非唯一——停手"
i5 = r5[0]
assert ls[i5].rstrip().endswith("|"), "票-5 行本来就没闭合——停手"
if "SEC105-票5-挂起" in ls[i5]:
    pr("[C][SKIP] 挂起标记已在")
else:
    ls[i5] = ls[i5].rstrip()[:-1].rstrip() + (
        " 🔴 **本行结论「零改数值」已挂起（见 §一〇七）**：本行前提「主角与敌人屏上**已**等大」"
        "是**我的假句**——盘上坐实 `slug.gd:182/:229` 有**节点级常驻口** `scale = Vector2.ONE * float(_cfg[\"scale\"])`，"
        "而 `data.gd` 37 条 `"
        "\"scale\"` 里 **==1.0 仅 10 条**・!=1.0 有 **27 条**・域 **0.6..2.4**（巨岩虫之王 2.4＝230 屏 px）。"
        "⇒ 作者是在这个假前提上拍的票，「维持」有两种读法且**我不能替他选**，已开判断栏重问。**在此之前 ⛔ 把「零改数值」当生效裁定**。 |"
    )
    pr("[C]|改写后行尾 90 字| " + ls[i5][-90:])

# ---- 3) 追加 §一〇七 ----
if any(SENT in l for l in ls):
    pr("[D][SKIP] §一〇七 已落")
    sec_at = [i + 1 for i, l in enumerate(ls) if l.startswith("## §一〇七")][0]
else:
    SEC = """

## §一〇七、帧表工坊驳回我的「等大」句：**成立**・而作者的票-5 是站在这块假地基上拍的（2026-12-09）

> 哨兵 `SEC107-LANDED`・刀 `_tmp/s45_r198_sec107.py`・本趟 stdout 由**下一把刀**入册。

### 一、被驳回的原句（逐字・我在 §一〇五 票-5 行与 `SPR46_设计实稿` §二 都写过）

> 「主角与敌人屏上**已等大**（都 96 px）」＋「`slug.gd` **无常驻缩放口**（只有受击挤压三处）」＋「全脚本**零 `.scale` 赋值**」

### 二、我本回合**自己上盘**坐实（⛔ 采信它的自报，同一把尺重跑）

`grep -n "scale" scripts/slug.gd` 现读 9 行，其中**节点级（对 self）**三处：

| 行 | 逐字 | 语义 |
|---|---|---|
| `:161` | `scale = Vector2.ONE` | 无配置时的缺省复位（同段还有 `max_hp = 4.0`／`speed = 36.0`） |
| 🔴 `:182` | `scale = Vector2.ONE * float(_cfg["scale"])` | **常驻配置口**（同段 `speed = float(_cfg["speed"])` 一路） |
| 🔴 `:229` | `scale = Vector2.ONE * float(_cfg["scale"])` | 同一常驻口的**第二条分支** |

另有 `_shadow.scale`（`:387/:442`）、`ic.scale`（`:249`）、`sprite.scale` 受击挤压三处（`:1108/:1110/:1115`）——
**我数到的「三处」属实，但它们是子节点、且不是全部**。⇒ 「无常驻缩放口」**假**、「零 `.scale` 赋值」**假**。

`scripts/data.gd` 本回合现扫 **`ac37e52d`／48 586 B／LF 835**：`"scale"` 出现 **37 次**・
**==1.0 仅 10 条**・**!=1.0 有 27 条**・取值域 **0.6 .. 2.4**・**>=2.0 有 4 条**：

| 出处（现读行号） | 条目 | scale | 屏上 px（`32 x scale x 3.0`） |
|---|---|---|---|
| `:19` | 巨岩虫之王（`"atlas": "slug"`） | **2.4** | **230** |
| `:84` | 黑龙 | 2.3 | 221 |
| `:82` | 炎魔 | 2.1 | 202 |
| `:80` | 骷髅王 | 2.0 | 192 |

⇒ 主角 96 px 真正对得上的是 **scale==1.0 的那 10 条杂兵**；⛔「敌人都与主角等大」。

### 三、为什么这不是"改个数"就完（🔴 这条是本节存在的理由）

作者票-5 逐字「**维持等大，重绘完再看**」，而他看到的问句写着「主角与敌人屏上**已**等大（都 96 px）」。
真相是**今天本来就不等大**。于是「维持」有两种互斥读法：

- **读法甲**（我上趟采用的）：把「已等大」当事实接受 ⇒「维持」＝别动数值 ⇒ 我判了「✅ 零改数值」。
- **读法乙**：他要的是**应当等大**这个**目标** ⇒ 那么「boss 是主角的 2.4 倍」这件事**需要处理**，
  我这句「零改数值」**当场作废**，且 `SPR46_验证口径.md` §三 PC-1 的基准值要整段重写。

⛔ 我替他选读法。**已开判断栏重问**；在此之前 §一〇五 票-5 按 **⛔ 未生效** 处理。

### 四、连带改写（逐处已就地标注・⛔ 抹痕）

1. §一〇五 票-5 行「✅ 零改数值」→ 🔴 挂起（本趟 [C] 段就地追加，行尾闭合已复验）。
2. `SPR46_设计实稿` §二 那张「主角 96 ＝ 敌人 96」表＋「全脚本零 `.scale` 赋值」句 → 本趟一并就地更正。
3. `SPR46_验证口径.md` §三 PC-1 基准值 `32 x 1.0 x ZOOM` → 改分档判据（按 `data.gd` scale 桶）。
4. 我给编程侧的前两封下发都重复了这句 → 已发第三封更正（⛔ 让它继续拿「等大检查」当验收项）。
5. 顺带抓到我自己的错字：`:4027`「注释逐字自**陆**」→「自**述**」（受控文档 CJK 缺陷**第 8 枚**，本趟 [B] 段留原文）。

### 五、血账 45（方法论・⛔ 降级成"这次算错了"）

1. **grep 一个属性名时，裸赋值 `scale = ...`（对 self）与带前缀的 `child.scale = ...` 是两种形状**。
   我只 grep 了 `\\.scale`，就**系统性漏掉了节点级 self 赋值**——而那往往正是常驻口。
   ⇒ 今后凡「某族有没有 X 口」这类**存在性否定句**，必须**两种形状并列**跑、枚数并列打印，⛔ 只跑一种就写「零／无」。
2. 🔴 更狠的一条：这句错话我当时写成了「**我量出来的第一件事**」「这不是设计，是**巧合**」这种**强自证语气**，
   放进受控文档并**拿去喂作者取票**。⇒ **语气强度不等于证据强度**；
   存在性否定句进文档必须**附命令原文**（本次若附了 `grep -n "scale"`，第 182 行会立刻自己跳出来）。

### 六、它顺手量了、但 ⛔ 由它定的（本趟登记为待裁）

attack 行越格侧向（在架 row4・帧表工坊实测）：c0 `x[7,123]` 触壁 0／c1 `x[6,125]` 右 4 列 18／
c2 `x[0,127]` 右 4 列 **123・触 x=127 共 28 枚**・触 x=0 仅 3 枚／c3 右 4 列 63・触右 8・触左 6。
⇒ 数**指向右侧**；且**现网 attack 行今天就已越 `x1 <= 123`**（c1 x1=125・c2 x1=127）。
⛔ 借 die 那条「允许贴左缘」的已确认口径给 attack 定侧——**die 的确认只覆盖 die**。符号待我裁。

### 七、另记一个洞：我的节号断了

盘上 `grep -c "一〇四"` ＝ **0**，序列是 一〇〇／一〇一／一〇二／一〇三／**（无一〇四）**／一〇五／一〇六。
⛔ 把跳号当"没写过"——是漏写还是主动跳，**收官前必须坐实**（这份档是作者的票台账，跳号会让人怀疑整段的连续性）。
"""
    ls.extend(SEC.split("\n"))
    sec_at = [i + 1 for i, l in enumerate(ls) if l.startswith("## §一〇七")][0]
    pr("[D]|§一〇七 已追加|标题行=%d|哨兵行=%s" % (sec_at, [i + 1 for i, l in enumerate(ls) if SENT in l]))

with open(DOC, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(ls))
fm, fb, fl, fc = ident(DOC)
d2 = open(DOC, encoding="utf-8").read().split("\n")
bad = [i + 1 for i, l in enumerate(d2) if l.startswith("|") and not l.rstrip().endswith("|")]
pr("[E]|正档终值|%s/%d B/LF %d/CR %d|§一〇七@%d|未闭合表行=%s|残留错字=%d"
   % (fm, fb, fl, fc, sec_at, bad if bad else "无", sum(1 for l in d2 if TYPO in l)))

# ---- 4) cd：r197 两枚入册 + 第卅二趟 ----
PAIRS = [
    ("_tmp/s45_r197_cdlog.py", "s45_r197_cdlog__run31b.py",
     "🔴 第卅一趟写盘刀（r196 两枚入册＋把趟次编号错字 `第卒趟` 改回 `第三十趟`）"),
    ("_tmp/s45_r197_cdlog__run31b.log", "s45_r197_cdlog__run31b.log",
     "该刀 stdout・**由本趟（r198）事后补登**（自引用时序坑・本表按纪律登记趟次恒为 N+1）"),
]
rows = []
for src_rel, dst, use in PAIRS:
    src = os.path.join(ROOT, src_rel)
    if not os.path.exists(src):
        pr("[F]|源件不在盘 " + src)
        continue
    shutil.copyfile(src, os.path.join(CD, dst))
    sm, sb, sl, sc = ident(src)
    nm, nb, nl, nc = ident(os.path.join(CD, dst))
    pr("[F]|%s|源=%s/%d/LF %d|副本=%s/%d/LF %d|相符=%s" % (dst, sm, sb, sl, nm, nb, nl, (sm, sb, sl) == (nm, nb, nl)))
    assert (sm, sb, sl) == (nm, nb, nl), "复制后回读不相符——停手"
    mt = time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(src)))
    rows.append("| `%s` | `%s` | `%s` | %d | LF %d | CR %d | %s | %s |" % (dst, src_rel, sm, sb, sl, sc, mt, use))

clines = open(CDD, encoding="utf-8").read().replace("\r\n", "\n").split("\n")
if any("s45_r197_cdlog__run31b.py" in l for l in clines):
    pr("[G][SKIP] 表行已存在")
else:
    last = max(i for i, l in enumerate(clines) if l.startswith("| `"))
    clines[last + 1:last + 1] = rows
    pr("[G]|表尾插入于原第 %d 行之后|新增 %d 行" % (last + 1, len(rows)))

if any(l.startswith("- **第三十二趟") for l in clines):
    pr("[H][SKIP] 趟次行已存在")
else:
    first = min(i for i, l in enumerate(clines) if l.startswith("- **第"))
    TRIP = ("- **第三十二趟（12-09 22:0x・刀＝`_tmp/s45_r198_sec107.py`・⛔ 覆盖前十一趟）**："
            "r197 两枚自证件入表（表体 149→**151 行**）。🔴 **本趟真正的内容是 §一〇七：我被帧表工坊驳回了一条机制句，"
            "且我自己上盘复算后确认驳回成立**——我写进受控文档的「`slug.gd` 无常驻缩放口／敌人与主角屏上等大同"
            "「全是假的」：`:182/:229` 有节点级 `scale = Vector2.ONE * float(_cfg[\"scale\"])`，"
            "`data.gd` 37 条里 `==1.0` **只有 10 条**（域 0.6..2.4・巨岩虫之王 2.4＝230 屏 px）。"
            "**根因两条已立血账 45**：① 我只 grep 了 `\\.scale`，**漏掉裸赋值 `scale =`（对 self）**——"
            "存在性否定句必须两种形状并列跑；② 我把这句错话写成「我量出来的第一件事」这种**强自证语气**放进受控文档、"
            "还拿去喂作者取票 ⇒ **语气强度不等于证据强度**，否定句今后必须附命令原文。"
            "**后果不止改数**：作者票-5「维持等大」是站在这块假地基上拍的，「维持」有**别动数值**与**应当等大需处理**两种读法，"
            "⛔ 我替他选——已开判断栏重问，§一〇五 票-5 现按**未生效**处理（已就地标注）。"
            "同趟另两处就地更正：`:4027` 错字「自**陆**」→「自**述**」（我的第 8 枚 CJK 缺陷）・"
            "登记**节号断裂**（盘上 `grep -c \"一〇四\"` ＝ 0）。"
            "**正档／cd 终值 = 本趟 [E]/[I] 段现读打印**。")
    clines[first:first] = [TRIP]
    pr("[H]|新趟插入于第 %d 行" % (first + 1))

with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(clines))
gm, gb, gl, gc = ident(CDD)
c2 = open(CDD, encoding="utf-8").read().split("\n")
body = sum(1 for l in c2 if l.startswith("| `") and l.rstrip().endswith("|"))
trips = sum(1 for l in c2 if l.startswith("- **第") and "趟" in l[:24])
pr("[I]|cd 终值|%s/%d B/LF %d/CR %d|表体=%d|未闭合=%s|趟次行=%d"
   % (gm, gb, gl, gc, body, [i + 1 for i, l in enumerate(c2) if l.startswith("| `") and not l.rstrip().endswith("|")] or "无", trips))
pr("\n[done] r198")
out.close()
