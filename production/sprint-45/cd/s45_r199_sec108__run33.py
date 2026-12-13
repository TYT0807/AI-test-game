#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r199_sec108.py · 第卅四趟：作者第八轮两票（等大重问闭环＋蓝母题）＋ r198 两枚入册"""
import hashlib
import os
import shutil
import time

ROOT = "D:/Create/Game/test-1"
DOC = os.path.join(ROOT, "production", "sprint-45", "SPR45_裁定_生图中转站准入与首单_v1.md")
CD = os.path.join(ROOT, "production", "sprint-45", "cd")
CDD = os.path.join(CD, "SPR45_cd_证据身份表_v1.md")
EXP_DOC = "395fd2af"
EXP_CD = "9dadf572"
SENT = "SEC108-LANDED"
ANCHOR = "当生效裁定**。 |"

LOG = os.path.join(ROOT, "_tmp", "s45_r199_sec108__run33.log")
assert not os.path.exists(LOG), "取证 log 已存在——换号"
out = open(LOG, "w", encoding="utf-8", newline="\n")


def pr(s):
    print(s)
    out.write(s + "\n")


def ident(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


dm, db, dl, dc = ident(DOC)
cm, cb, cl, cc = ident(CDD)
pr("[A]|正档|%s/%d B/LF %d/CR %d|期望 %s|%s" % (dm, db, dl, dc, EXP_DOC, "OK" if dm == EXP_DOC else "MISMATCH"))
pr("[A]|cd|%s/%d B/LF %d/CR %d|期望 %s|%s" % (cm, cb, cl, cc, EXP_CD, "OK" if cm == EXP_CD else "MISMATCH"))
assert dm == EXP_DOC and cm == EXP_CD, "身份漂移——停手"

ls = open(DOC, encoding="utf-8").read().replace("\r\n", "\n").split("\n")

hit = [i for i, l in enumerate(ls) if ANCHOR in l]
pr("[B]|锚点命中=%s（期望 1）" % [i + 1 for i in hit])
assert len(hit) == 1, "锚点非唯一——停手"
i5 = hit[0]
pr("[B]|原行尾 60 字| " + ls[i5][-60:])
if "12-09 22:2x 已闭环" in ls[i5]:
    pr("[B][SKIP] 闭环标记已在")
else:
    ls[i5] = ls[i5].replace(ANCHOR, "当生效裁定**。🟢 **12-09 22:2x 已闭环（见 §一〇八）**："
                  "判断栏重问后作者拍「**原样维持，不追求等大**」＝**读法甲成立**・「零改数值」恢复生效；"
                  "但前提句以 §一〇七 二 的 **10 等／9 小／14 大／4 Boss** 分布为准，⛔ 任何人再写「都已等大」或拿「等大」当整改理由**。 |", 1)
    pr("[B]|新行尾 70 字| " + ls[i5][-70:])
    assert ls[i5].rstrip().endswith("|"), "改写后行尾未闭合——停手"

if any(SENT in l for l in ls):
    pr("[C][SKIP] §一〇八 已落")
    sec_at = [i + 1 for i, l in enumerate(ls) if l.startswith("## §一〇八")][0]
else:
    SEC = """

## §一〇八、作者第八轮两票：**「原样维持，不追求等大」**＋**蓝条留作主角识别符**（2026-12-09）

> 哨兵 `SEC108-LANDED`・刀 `_tmp/s45_r199_sec108.py`・本趟 stdout 由下一把刀入册。
> 触发原因：§一〇七 证伪了我喂给票-5 的前提，判断栏重问。⛔ 这轮不重问就会让一条假事实永久长在裁定里。

### 一、两票票面（逐字・判断栏选项名）

| 编号 | 问句（我给的原话摘要） | 作者选 | 票面逐字 |
|---|---|---|---|
| **票-6** | 「维持等大」按哪种读法执行（四选：原样维持／杂兵压平／只保证主角不小于杂兵／先别改等我把 scale 副作用查清） | **第一项** | 「**原样维持，不追求等大**」 |
| **票-7** | die 行左侧那道横向蓝条（218.7 度・实测 601–825 枚）留不留（四选：留／只留轮廓不填色／去掉／我还没看图先别问） | **第一项** | 「**留，作为主角识别符**」 |

### 二、票-6 的四条后果

1. 🟢 **§一〇五 票-5 的「零改数值」恢复生效**——但**换了地基**：从「因为它们已等大所以别动」
   改成「**因为现状（含 Boss 2.0–2.4 倍）就是设计，所以别动**」。⛔ 再在任何文档里写「主角与敌人屏上已等大」。
2. ✅ **`SPR46_验证口径.md` §三 PC-1 那条恒等式 `r ≡ w_enemy / w_hero == s_cfg` 升为正式验收**——
   它恰好就是「原样维持」的可测形式（现状逐条保留、且不随 ZOOM 与源格迁移漂移）。
   我上一小时写它时是按「比『应当相等』更强的判据」设计的，现在它同时成了**票面口径的机器翻译**，
   ⇒ **⛔ 编程侧改判据**，按 PC-1 跑即可。
3. 🔴 **反向禁令下发三方**：⛔ 任何人（含帧表工坊在回收件判词里、含我自己在下批设计稿里）
   以「主角与杂兵应当等大」为理由改 `data.gd` 的 scale、`_hero_scale()` 或敌人造型占比。
   真实分布（10 等／9 小／14 大／4 Boss）现成为**口径的一部分**，写进 `SPR46_设计实稿` §二·补。
4. 🟡 我原来给的第四选项（「先别改，等我把 scale 对碰撞体的副作用查清」）**未被选**，
   ⇒ 但那条**技术疑问本身没被否决**：`Node2D.scale` 在 Godot 4 里对 `CollisionShape2D` 的作用我仍未坐实。
   它现在降级为**实施前置检查项**（⛔ 动 scale 数值前必查），⛔ 再当决策前提挂着。

### 三、票-7 的后果：蓝是识别符，⛔ 是通用能量色

1. 🟢 die 行那道横向蓝条**保留**（帧表工坊目视读作「闪避残影」，作者认下「主角识别符」这一层语义）。
2. 🔴 已下的那条裁定因此**更硬**而非作废：冷槽 `#3F5B8E` 实测 hue ≈ **218.7 度**，
   **落进蓝[200,250) 桶**——既然蓝已被作者指定为「主角识别符」，那**任何拿色桶统计能量特效的地方都会把冷槽误计为蓝**。
   ⇒ **能量计数必须加位置项**（体外残影＝计，机身轮廓内槽位＝不计）由 🟡 建议升为 🔴 **硬规**。
3. ⇒ 主角族的「蓝」从此有**唯一合法语义**：识别符（残影／轮廓）。⛔ 用它表达能量、护盾、状态高亮——
   那会把「一眼认出是谁」这个 P-1 重绘的全部收益稀释掉。敌我共色问题进 P-1 验收条款。

### 四、账面变化

- §一〇七 三 的「两种读法待裁」→ **已解**（读法甲）。
- §一〇六 四 待裁项「蓝的母题」→ **已解**（留・识别符）。
- 仍未答：**VETO-1**（视野 vs 质感，等原型）・**VETO-3**（路 B 切格 96 与「源格 128」字面冲突）。
- 新登记疑点（不阻塞）：**§一〇四 缺号**仍未坐实是漏写还是主动跳（§一〇七 七）。
"""
    ls.extend(SEC.split("\n"))
    sec_at = [i + 1 for i, l in enumerate(ls) if l.startswith("## §一〇八")][0]
    pr("[C]|§一〇八 已追加|标题行=%d|哨兵行=%s" % (sec_at, [i + 1 for i, l in enumerate(ls) if SENT in l]))

with open(DOC, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(ls))
fm, fb, fl, fc = ident(DOC)
d2 = open(DOC, encoding="utf-8").read().split("\n")
bad = [i + 1 for i, l in enumerate(d2) if l.startswith("|") and not l.rstrip().endswith("|")]
pr("[D]|正档终值|%s/%d B/LF %d/CR %d|§一〇八@%d|未闭合表行=%s" % (fm, fb, fl, fc, sec_at, bad if bad else "无"))

# ---- cd ----
PAIRS = [
    ("_tmp/s45_r198_sec107.py", "s45_r198_sec107__run32.py",
     "🔴 §一〇七 落档刀（帧表工坊驳回成立・血账 45・票-5 挂起）＋把 r197 两枚入册"),
    ("_tmp/s45_r198_sec107__run32.log", "s45_r198_sec107__run32.log",
     "该刀 stdout・**由本趟（r199）事后补登**（自引用时序坑・趟次恒为 N+1）"),
]
rows = []
for src_rel, dst, use in PAIRS:
    src = os.path.join(ROOT, src_rel)
    if not os.path.exists(src):
        pr("[E]|源件不在盘 " + src)
        continue
    shutil.copyfile(src, os.path.join(CD, dst))
    sm, sb, sl, sc = ident(src)
    nm, nb, nl, nc = ident(os.path.join(CD, dst))
    pr("[E]|%s|源=%s/%d/LF %d|副本=%s/%d/LF %d|相符=%s" % (dst, sm, sb, sl, nm, nb, nl, (sm, sb, sl) == (nm, nb, nl)))
    assert (sm, sb, sl) == (nm, nb, nl), "回读不相符——停手"
    mt = time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(src)))
    rows.append("| `%s` | `%s` | `%s` | %d | LF %d | CR %d | %s | %s |" % (dst, src_rel, sm, sb, sl, sc, mt, use))

clines = open(CDD, encoding="utf-8").read().replace("\r\n", "\n").split("\n")
if any("s45_r198_sec107__run32.py" in l for l in clines):
    pr("[F][SKIP] 表行已存在")
else:
    last = max(i for i, l in enumerate(clines) if l.startswith("| `"))
    clines[last + 1:last + 1] = rows
    pr("[F]|表尾插入于原第 %d 行之后|新增 %d 行" % (last + 1, len(rows)))

if any(l.startswith("- **第三十四趟") for l in clines):
    pr("[G][SKIP] 趟次行已存在")
else:
    first = min(i for i, l in enumerate(clines) if l.startswith("- **第"))
    TRIP = ("- **第三十四趟（12-09 22:2x・刀＝`_tmp/s45_r199_sec108.py`・⛔ 覆盖前十二趟）**："
            "r198 两枚自证件入表（表体 151→**153 行**）。本趟内容是**把上一趟那个假前提的账结清**："
            "判断栏重问后作者拍「**原样维持，不追求等大**」⇒ §一〇五 票-5 的「零改数值」**恢复生效但换了地基**"
            "（从「已等大所以别动」改成「现状含 Boss 2.0–2.4 倍就是设计所以别动」），"
            "§一〇七 三 的两读法待裁**已解**；同轮另拍「蓝条**留，作为主角识别符**」⇒ "
            "**能量计数必须加位置项**那条由建议升为硬规（冷槽 `#3F5B8E` 实测 hue 约 218.7 度，正落蓝桶会误计）。"
            "🔴 **反向禁令**：⛔ 今后任何文档／判词／实施单再写「主角与敌人屏上已等大」或以「应当等大」为由动 scale。"
            "🟡 我给的第四选项（先查 `Node2D.scale` 对碰撞体的副作用）**未被选但疑问未死**，"
            "降级为「动 scale 前必查」的前置项，⛔ 拿它当已解答。")
    clines[first:first] = [TRIP]
    pr("[G]|新趟插入于第 %d 行" % (first + 1))

with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(clines))
gm, gb, gl, gc = ident(CDD)
c2 = open(CDD, encoding="utf-8").read().split("\n")
body = sum(1 for l in c2 if l.startswith("| `") and l.rstrip().endswith("|"))
trips = sum(1 for l in c2 if l.startswith("- **第") and "趟" in l[:24])
pr("[H]|cd 终值|%s/%d B/LF %d/CR %d|表体=%d|未闭合=%s|趟次行=%d"
   % (gm, gb, gl, gc, body,
      [i + 1 for i, l in enumerate(c2) if l.startswith("| `") and not l.rstrip().endswith("|")] or "无", trips))
seq = [l[4:l.index("（")] for l in c2 if l.startswith("- **第") and "趟" in l[:24]]
pr("[H]|趟次序(前5)|%s" % seq[:5])
pr("\n[done] r199")
out.close()
