#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r197_cdlog.py · 第卅一趟：r196 两枚入册（自引用时序坑的补登）+ 表头错字就地更正"""
import hashlib
import os
import shutil
import time

ROOT = "D:/Create/Game/test-1"
CD = os.path.join(ROOT, "production", "sprint-45", "cd")
CDD = os.path.join(CD, "SPR45_cd_证据身份表_v1.md")
EXP_CD = "7d3fed42"
BAD = "第卒趟"
GOOD = "第三十趟"


def ident(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


def rowname(p):
    return os.path.basename(p)


LOG = os.path.join(ROOT, "_tmp", "s45_r197_cdlog__run31b.log")
assert not os.path.exists(LOG), "取证 log 已存在——⛔ 覆盖，换号再跑"
sys_out = open(LOG, "w", encoding="utf-8", newline="\n")


def pr(s):
    print(s)
    sys_out.write(s + "\n")


m, bb, lf, cr = ident(CDD)
pr("[A]|cd|%s/%d B/LF %d/CR %d|期望 %s|%s" % (m, bb, lf, cr, EXP_CD, "OK" if m == EXP_CD else "MISMATCH"))
assert m == EXP_CD, "cd 身份漂移——停手"

PAIRS = [
    ("_tmp/s45_r196_sec106.py", "s45_r196_sec106__run30.py",
     "🔴 §一〇六 落档刀（写盘刀）・作者第七轮「不能是 0.75 嘛？」按**问句**处置：0.75 转实测项、路 A／路 B 两条并记"),
    ("_tmp/s45_r196_sec106__run30.log", "s45_r196_sec106__run30.log",
     "本写盘的 stdout・**由本趟（r197）事后补登**——r196 在自己运行中读自己的 stdout 只能得 0 字节（自引用时序坑第 2 次犯）"),
]
rows = []
for src_rel, dst, use in PAIRS:
    src = os.path.join(ROOT, src_rel)
    if not os.path.exists(src):
        pr("[B]|源件不在盘 " + src)
        continue
    shutil.copyfile(src, os.path.join(CD, dst))
    sm, sb, sl, sc = ident(src)
    nm, nb, nl, nc = ident(os.path.join(CD, dst))
    same = (sm, sb, sl) == (nm, nb, nl)
    pr("[B]|%s|源=%s/%d/LF %d|副本=%s/%d/LF %d|回读相符=%s" % (dst, sm, sb, sl, nm, nb, nl, same))
    assert same, "复制后回读不相符——停手"
    mt = time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(src)))
    rows.append("| `%s` | `%s` | `%s` | %d | LF %d | CR %d | %s | %s |" % (dst, src_rel, sm, sb, sl, sc, mt, use))

cdt = open(CDD, encoding="utf-8").read().replace("\r\n", "\n")
lines = cdt.split("\n")
if any("s45_r196_sec106__run30.py" in l for l in lines):
    pr("[C][SKIP] 表行已存在")
else:
    last = max(i for i, l in enumerate(lines) if l.startswith("| `"))
    lines[last + 1:last + 1] = rows
    pr("[C]|表尾插入于原第 %d 行之后|新增 %d 行" % (last + 1, len(rows)))

# ---- 错字就地更正（第卅趟那条趟次行的标题字） ----
fix = [i for i, l in enumerate(lines) if l.startswith("- **") and BAD in l]
pr("[D]|错字 '%s' 命中=%s（期望 1）" % (BAD, [i + 1 for i in fix]))
assert len(fix) == 1, "错字命中非唯一——停手"
i0 = fix[0]
pr("[D]|原文前 60 字| " + lines[i0][:60])
lines[i0] = lines[i0].replace(BAD, GOOD, 1)
pr("[D]|更正前 60 字| " + lines[i0][:60])
assert "趟（" in lines[i0], "更正后趟次括号丢了——停手"

# ---- 新开一趟 ----
anchor = [i for i, l in enumerate(lines) if l.startswith("- **第三十一趟")]
if anchor:
    pr("[E][SKIP] 趟次行已存在")
else:
    first = min(i for i, l in enumerate(lines) if l.startswith("- **第"))
    TRIP = ("- **第三十一趟（12-09 21:3x・刀＝`_tmp/s45_r197_cdlog.py`・⛔ 覆盖前十趟）**："
            "§一〇六 落档刀的两枚自证件入表（表体 147→**149 行**）。🔴 **本趟登记的实质是又一次自证违例**："
            "`s45_r196` 若按纪律当场登记自己的 stdout，拿到的必然是 **0 字节 `d41d8cd9`**——"
            "因为刀在写盘那一刻还没写完 log（这是**第 2 次**踩，前一次是 `s45_r192`/`s45_r193` 那对）。"
            "⇒ 把纪律写成可执行形：**落档刀的 stdout 一律由下一把刀入册**，本表内 `__runN.log` 的登记趟次恒为 `N+1`。"
            "同趟另做一件**就地更正**：第卅趟趟次行标题被我打成 `第卒趟`（应为 `第三十趟`，与相邻 `第廿八／第廿九` 同族计数），"
            "已单字改正、正文一字未动（原文前 60 字与本趟 [D] 段打印可逐字对）——"
            "**这是我自己在受控文档里的第七个 CJK 错字族缺陷**，与前六次不同在于它落在**趟次编号**上，会让后续按编号取证的会话跳号。"
            "另如实记：本刀**第一次起跳即崩**（`[A]` 段把 md5 串喂给 `%d`・TypeError），"
            "留下的 `_tmp/s45_r197_cdlog__run31.log` 是 **0 字节 / `d41d8cd9`** 的空壳——"
            "按「⛔ 覆盖取证 log」律不删不覆，成功趟记 **`__run31b`**（与 `s45_r195__run29b` 同族先例），空壳⛔ 入表。"
            "**正档终值 = 本趟 [F] 段现读打印**。")
    lines[first:first] = [TRIP]
    pr("[E]|新趟插入于第 %d 行（原第 %d 行下移）" % (first + 1, first + 1))

with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(lines))
fm, fb, fl, fc = ident(CDD)
c2 = open(CDD, encoding="utf-8").read().split("\n")
body = sum(1 for l in c2 if l.startswith("| `") and l.rstrip().endswith("|"))
unclosed = [i + 1 for i, l in enumerate(c2) if l.startswith("| `") and not l.rstrip().endswith("|")]
trips = sum(1 for l in c2 if l.startswith("- **第") and "趟" in l[:24])
pr("[F]|cd 终值|%s/%d B/LF %d/CR %d|表体(行尾闭合)=%d|未闭合行=%s|趟次行=%d"
   % (fm, fb, fl, fc, body, unclosed if unclosed else "无", trips))
pr("[F]|残留 '%s' 命中=%d（期望 0）" % (BAD, sum(1 for l in c2 if BAD in l)))
pr("\n[done] r197")
sys_out.close()
