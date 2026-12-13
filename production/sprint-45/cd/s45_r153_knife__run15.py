#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r153：清单 v2 的行锚全审计——把 `v4:NNN`／`out:NNN` 逐枚取出，现场印那行的真实内容。
判据：锚指过去的那行必须含被claim的语义（人工读印出的行）・命中不到的锚＝腐烂。"""
import os
import re

ROOT = r"D:/Create/Game/test-1"
INB = os.path.join(ROOT, "_tools", "spr42_gemini_inbox")
MD = open(os.path.join(INB, "SPR45_帧表工坊_对照臂尺面改动清单_v2.md"), encoding="utf-8").read()
GATE = open(os.path.join(INB, "wf_TK_v4_union_bound_gate_v4.py"), encoding="utf-8").read().split("\n")
OUT = open(os.path.join(INB, "wf_TK_v4_union_bound_gate_out_v4.txt"), encoding="utf-8").read().split("\n")
print("尺面行数=%d・正源行数=%d" % (len(GATE), len(OUT)))

pairs = []
for m in re.finditer(r"`?v4:(\d+)(?:[–-]:?(\d+))?`?", MD):
    a = int(m.group(1))
    b = int(m.group(2)) if m.group(2) else a
    pairs.append(("v4", a, b, m.start()))
for m in re.finditer(r"`?out:(\d+)(?:[–-]:?(\d+))?`?", MD):
    a = int(m.group(1))
    b = int(m.group(2)) if m.group(2) else a
    pairs.append(("out", a, b, m.start()))
# out: 与 v3:/v2: 混排时别把 70ff491e 那种 md5 当锚
print("锚枚数=%d（v4=%d・out=%d）" % (len(pairs), sum(1 for x in pairs if x[0] == "v4"),
                                   sum(1 for x in pairs if x[0] == "out")))
oob = [x for x in pairs if x[2] > (len(GATE) if x[0] == "v4" else len(OUT))]
print("越界锚=%s" % (oob,))
seen = set()
for kind, a, b, pos in sorted(pairs, key=lambda x: (x[0], x[1])):
    src = GATE if kind == "v4" else OUT
    ctx = MD[max(0, pos - 60):pos].replace("\n", " ")[-58:]
    if (kind, a, b) in seen:
        continue
    seen.add((kind, a, b))
    print("--- %s:%d–%d  ←「…%s」" % (kind, a, b, ctx))
    for i in range(a, min(b, len(src)) + 1):
        print("      :%d %s" % (i, src[i - 1].strip()[:175]))
