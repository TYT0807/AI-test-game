#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r187_row4.py · §九十五 表行 4 就地更正（旧 die 先例已被 §一〇一 裁-1 推翻）

锚点＝ASCII 串 "attack c1/c2"（现读全档命中 1 行）・哨兵＝"R4PTR"
"""
import hashlib
import os

DOC = "D:/Create/Game/test-1/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md"
ANCHOR = "attack c1/c2"
SENT = "R4PTR"
EXP = "fe00c304"

b = open(DOC, "rb").read()
print("[A]|%s/%d B/LF %d/CR %d|期望 %s|%s"
      % (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13), EXP,
         "OK" if hashlib.md5(b).hexdigest()[:8] == EXP else "🔴 漂移"))
assert hashlib.md5(b).hexdigest()[:8] == EXP, "正档身份漂移——停手"

txt = b.decode("utf-8")
lines = txt.split("\n")
hit = [i for i, l in enumerate(lines) if ANCHOR in l]
print("[B]|锚点 '%s' 命中行=%s（期望 1）" % (ANCHOR, [i + 1 for i in hit]))
assert len(hit) == 1, "锚点非唯一——停手"
i = hit[0]
if SENT in lines[i]:
    print("[C][SKIP] 哨兵已命中，该行改过——⛔ 二次替换")
else:
    old = lines[i]
    assert old.startswith("| 4 |"), "该行不是表行 4：%s" % old[:12]
    print("[C]|原文整行逐字| %s" % old)
    new = ("| 4 | **刀光被格边裁**＝「允许出格，只放宽 attack c1/c2」 | "
           "🔴 **本行原引用的 die 先例「c3 放宽 x1 ≤ 127」已被 §一〇一 裁-1 推翻**"
           "（现行＝只放宽**运动方向那一侧** `x0 ≥ 0`、`x1 ≤ 123` 仍守）"
           "⇒ ⛔ 再拿「同律」当 attack 行的立据。**仍成立的那半句**（作者的形状，未变）："
           "放宽只给动作件那两三格、⛔ 四格全放宽。**待坐实的那半句**：attack 出格在哪一侧，"
           "必须由**挥刀方向的可观测判据**定（逐格打印不透明像素的贴边行／列），⛔ 由我替他把符号写死——"
           "此处的 `x1 ≤ 127` 与 die 那处同型，都是**我的转写**（血账 43），"
           "S46 点单里我先按实测哪侧贴边再定符号。<!--R4PTR--> |")
    lines[i] = new
    with open(DOC, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(lines))
    print("[C]|已替换于原第 %d 行" % (i + 1))

b2 = open(DOC, "rb").read()
t2 = b2.decode("utf-8").split("\n")
print("[D]|终值|%s/%d B/LF %d/CR %d"
      % (hashlib.md5(b2).hexdigest()[:8], len(b2), b2.count(10), b2.count(13)))
print("[D]|哨兵命中行数=%d|§一〇一 仍在=%s|%s 仍命中=%d"
      % (sum(1 for l in t2 if SENT in l),
         any(l.startswith("## \u00a7\u4e00\u3007\u4e00") for l in t2), ANCHOR,
         sum(1 for l in t2 if ANCHOR in l)))
x127 = [i + 1 for i, l in enumerate(t2) if "127" in l and "x1" in l]
print("[E]|仍含「x1 … 127」字样的行=%s（逐行现场读，⛔ 拿计数当缺陷）" % x127)
for n in x127:
    print("[E]|  L%-5d| %s" % (n, t2[n - 1].strip()[:170]))
print("\n[done] r187")
