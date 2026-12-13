#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r150 A 段：14:25 后全仓写面现扫 + 帧表工坊 v4 三件的身份与关键标记现读。
只读盘，不写盘（除本件自身在 _tmp）。"""
import os
import re
import sys
import time
import hashlib

ROOT = r"D:/Create/Game/test-1"
INB = os.path.join(ROOT, "_tools", "spr42_gemini_inbox")


def id8(p):
    b = open(p, "rb").read()
    return (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13),
            time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(p))))


print("=== A1 今日 14:25 之后的全仓写面（排除 .godot/.git/_backup） ===")
cut = time.mktime(time.strptime("2026-12-09 14:25", "%Y-%m-%d %H:%M"))
rows = []
for dirpath, dirnames, filenames in os.walk(ROOT):
    dirnames[:] = [d for d in dirnames if d not in (".godot", ".git", "_backup")]
    for fn in filenames:
        p = os.path.join(dirpath, fn)
        try:
            m = os.path.getmtime(p)
        except OSError:
            continue
        if m > cut:
            rows.append((m, os.path.relpath(p, ROOT).replace("\\", "/"), os.path.getsize(p)))
for m, rel, sz in sorted(rows):
    print("%s  %9d  %s" % (time.strftime("%H:%M:%S", time.localtime(m)), sz, rel))
print("A1| 枚数=%d" % len(rows))

print()
print("=== A2 v4 三件身份 ===")
for f in ("wf_TK_v4_union_bound_gate_v4.py",
          "wf_TK_v4_union_bound_gate_out_v4.txt",
          "SPR45_帧表工坊_对照臂尺面改动清单_v2.md"):
    p = os.path.join(INB, f)
    print("%-52s %s" % (f, id8(p)))

print()
print("=== A3 v4 尺面源内的关键标记（逐字命中行） ===")
src = open(os.path.join(INB, "wf_TK_v4_union_bound_gate_v4.py"), "rb").read().decode("utf-8")
sl = src.split("\n")
pats = {
    "PRODUCER_NOT_THIS_ONE": "判词分派是否兑现",
    "EXPECT_SOURCE": "生产关系现读是否兑现",
    "empty_cells": "键名是否兑现",
    "ACCEPTED_WITH_STALE_PRODUCER": "旧判词",
    "NOT_A_GATE": "披露行（这该在编程侧那侧，出现即越界）",
    "OUT": "写盘路径",
}
for name in sorted(pats):
    hits = [(i + 1, sl[i].strip()) for i in range(len(sl)) if name in sl[i]]
    print("-- %s (%s) 命中 %d" % (name, pats[name], len(hits)))
    for ln, txt in hits[:14]:
        print("   :%d %s" % (ln, txt[:150]))

print()
print("=== A4 v4 尺面源里所有写盘动作 ===")
for i in range(len(sl)):
    if re.search(r"\.write_text|open\([^)]*,\s*[\"']w", sl[i]) or ("OUT" in sl[i] and "=" in sl[i] and "Path" in sl[i]):
        print("   :%d %s" % (i + 1, sl[i].strip()[:160]))
