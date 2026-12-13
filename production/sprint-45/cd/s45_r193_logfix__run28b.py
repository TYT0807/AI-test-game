#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r193_logfix.py · 补登 r192 的真实 stdout + 两条本趟自犯缺陷入台账

判据锚点全 ASCII；⛔ 用 \\uXXXX 转义写查找键（本趟刚因此造了个假红）
"""
import hashlib
import os
import shutil
import time

ROOT = "D:/Create/Game/test-1"
CDD = os.path.join(ROOT, "production", "sprint-45", "cd", "SPR45_cd_证据身份表_v1.md")
SRC_LOG = os.path.join(ROOT, "_tmp", "s45_r192_sec103__run28.log")
EXP_CD = "1c0fffdf"


def ident(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


print("[A] 前置现读")
cm, cb, cl, cc = ident(CDD)
lm, lb, ll, lc = ident(SRC_LOG)
print("[A]|cd|%s/%d B/LF %d/CR %d|期望 %s|%s" % (cm, cb, cl, cc, EXP_CD, "OK" if cm == EXP_CD else "🔴"))
print("[A]|log 真身（跑完后重算）|%s/%d B/LF %d/CR %d" % (lm, lb, ll, lc))
assert cm == EXP_CD, "cd 身份漂移——停手"
assert lb > 0, "log 仍是 0 字节——停手"

print("\n[B] 覆盖 cd/ 里那枚 0 字节副本并回读")
dst = os.path.join(os.path.dirname(CDD), "s45_r192_sec103__run28.log")
shutil.copyfile(SRC_LOG, dst)
tm, tb, tl, tc = ident(dst)
print("[B]|副本|%s/%d B/LF %d/CR %d|与源相符=%s" % (tm, tb, tl, tc, (tm, tb, tl) == (lm, lb, ll)))
assert (tm, tb, tl) == (lm, lb, ll), "回读不符——停手"

print("\n[C] 改写 cd 表里那一行（锚点＝ASCII 件名）")
lines = open(CDD, encoding="utf-8").read().replace("\r\n", "\n").split("\n")
hit = [i for i, l in enumerate(lines) if l.startswith("| `s45_r192_sec103__run28.log`")]
print("[C]|命中=%s（期望 1）" % [i + 1 for i in hit])
assert len(hit) == 1, "锚点非唯一——停手"
i = hit[0]
old = lines[i]
print("[C]|原文| %s" % old[:150])
cells = old.split("|")
assert cells[1].strip().startswith("`s45_r192"), "列序不符——停手"
cells[3] = " `%s` " % lm
cells[4] = " %d " % lb
cells[5] = " LF %d " % ll
cells[6] = " CR %d " % lc
cells[7] = " %s " % time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(SRC_LOG)))
cells[8] = (" 🔴 本趟 stdout・§一〇三 二 那三列判收口径的全部原始数字在此（逐枚 14 行 + 汇总行）。"
            "**本行由 `_tmp/s45_r193_logfix.py` 事后补登**：原登记是 0 字节／`d41d8cd9`，"
            "因为**刀在自己运行中 promote 了自己正在写的 stdout**（那一刻它当然是空的）——见本趟注。 |")
lines[i] = "|".join(cells)
print("[C]|新行| %s" % lines[i][:190])

NOTE_ADD = (" 🔴 **本趟自犯两件、当场改掉并留证**：① **刀 ⛔ promote 自己正在写的 stdout**——"
            "`s45_r192_sec103.py` 在 [D] 段读 `_tmp/...__run28.log` 时那文件还是 0 字节，于是把 `d41d8cd9`/0 B "
            "登记进了受控表；修法＝跑完后由外部刀 `s45_r193_logfix.py` 重算真身（`5c4dee69`／2 670 B）再补登，"
            "**该补登行本身已写明是事后登记，⛔ 冒充当场取号**。⇒ 新律：**取证件的 stdout 只能由「下一把刀」或同回合的 shell 登记，⛔ 由产生它的那次运行自登**。"
            "② 我在同一把刀的 [G] 段用 `\\u8d9b` 当「趟」的查找键，**码点写错**（真是 U+8D9F），于是打印出 `趟次=0`——"
            "一个纯自造的假红，被 ASCII 结构锚点 `^- \\*\\*第廿` 现场驳回（真值 28 条、第廿八趟在 :152）。"
            "⇒ 这是本会话第三次 CJK 错字（笠→笪、附→陀、趟→\\u8d9b），且**转义写法比直接打字更危：肉眼核不出来**。"
            "新律：**⛔ 用 `\\uXXXX` 写查找键**；键优先 ASCII，非用 CJK 不可时直接打真字并现场打印命中原文。")
idx = [k for k, l in enumerate(lines) if l.startswith("- **") and "**135→139**" in l]
assert len(idx) == 1, "第廿七趟锚点非唯一：%s" % [k + 1 for k in idx]
j = idx[0] - 1 if "PIPECOUNT-LESSON" in lines[idx[0] - 1] else idx[0]
tgt = [k for k, l in enumerate(lines) if l.startswith("- **") and "20:0x" in l]
assert len(tgt) == 1, "第廿八趟锚点非唯一：%s" % [k + 1 for k in tgt]
j = tgt[0]
if "s45_r193_logfix" in lines[j]:
    print("[D][SKIP] 补记已在")
else:
    lines[j] = lines[j] + NOTE_ADD
    print("[D]|已并入第廿八趟（L%d）" % (j + 1))

with open(CDD, "w", encoding="utf-8", newline="\n") as f:
    f.write("\n".join(lines))

print("\n[E] 终值复核（只用结构锚点）")
b = open(CDD, "rb").read()
t = b.decode("utf-8").split("\n")
rows = [k for k, l in enumerate(t) if l.startswith("| `")]
unclosed = [k + 1 for k in rows if not t[k].rstrip().endswith("|")]
tao = [k + 1 for k, l in enumerate(t) if l.startswith("- **")]
print("[E]|cd|%s/%d B/LF %d/CR %d" % (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)))
print("[E]|表体=%d|未闭合行=%s|趟次行(ASCII 锚 `^- \\*\\*`)=%d|最新趟=%s"
      % (len(rows), unclosed or "无", len(tao), t[tao[0]][:34]))
print("[E]|r192 log 行现读| %s" % [l for l in t if l.startswith("| `s45_r192_sec103__run28.log`")][0][:130])
print("\n[done] r193")
