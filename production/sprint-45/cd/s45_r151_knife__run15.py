#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r151：帧表工坊 v4 三件的独立复现 + 出厂器注释落地后的锚点漂移实测。
B1 现读 build_hero128.py 的注释与锚点漂移（拿在册 stdout 当编辑前基线）
B2 沙箱复跑 v4 尺（HERE 指回原目录・OUT 改到我 _tmp・⛔ 碰他们那枚正源）
B3 我的复跑件 vs 他们的在册件 逐行比对
"""
import hashlib
import os
import re
import subprocess
import sys

ROOT = r"D:/Create/Game/test-1"
INB = os.path.join(ROOT, "_tools", "spr42_gemini_inbox")
TMP = os.path.join(ROOT, "_tmp")
GATE = os.path.join(INB, "wf_TK_v4_union_bound_gate_v4.py")
INSTED = os.path.join(INB, "wf_TK_v4_union_bound_gate_out_v4.txt")
GEN = os.path.join(ROOT, "_tools", "zhuliren_scratch", "build_hero128.py")
MYOUT = os.path.join(TMP, "s45_r151_repro_out_v4.txt")


def md5_8(b):
    return hashlib.md5(b).hexdigest()[:8]


print("=== B1 出厂器现读（注释落地核） ===")
g = open(GEN, "rb").read()
print("B1| 现身份 md5-8=%s bytes=%d LF=%d CR=%d" % (md5_8(g), len(g), g.count(10), g.count(13)))
gl = g.decode("utf-8").split("\n")
print("B1| 非注释非空行代码行数=%d" % len([x for x in gl if x.strip() and not x.strip().startswith("#")]))
# 在册 stdout 记录的编辑前锚点
base = {24: "K = 64", 134: None, 140: None, 175: "('die', [idle] * 4)", 184: "atlas.save('hero128_atlas_v1.png')",
        185: "json.dump(manifest"}
print("B1| 在册锚点（out_v4 记录的 731d3ebc 态）→ 现文件同文所在行：")
for ln, frag in sorted(base.items()):
    if frag is None:
        continue
    hits = [i + 1 for i, x in enumerate(gl) if frag in x]
    d = ("shift=%+d" % (hits[0] - ln)) if hits else "MISSING"
    print("   :%d  %-44s 现命中=%s  %s" % (ln, frag, hits, d))
ann = [i + 1 for i, x in enumerate(gl) if "本件是 hero128_atlas_v1.png 的产出器" in x]
scale = [i + 1 for i, x in enumerate(gl) if "实测脱钩" in x]
jiew = [i + 1 for i, x in enumerate(gl) if "接位到 resources/ 需人为一步" in x]
print("B1| 注释块命中：首行=%s・实测脱钩行=%s・接位行=%s（各应 2 处）" % (ann, scale, jiew))
for i in range(min(ann) - 1, min(ann) + 6) if ann else []:
    print("   :%d %s" % (i + 1, gl[i]))
MINE = [
    "# ⛔ 本件是 hero128_atlas_v1.png 的产出器，⛔ 是盘上任一枚在架图集的产出器。",
    "#    实测脱钩（12-09・主理人 r144/r147・尺＝wf_TK_v4_union_bound_gate_v3__run13.py/62d7948f）：",
    "#    :175 ('die', [idle] * 4) 声明不同源帧＝1，而 resources/texture/hero128_atlas.png(c8e6dc5f)",
    "#    与 _tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png(4dc9d24b) 的 die 带实测都＝3 形。",
    "#    ⇒ 重产前先跑那把尺逐行对账；对不上停手报主理人，⛔「我记得后来改过」。",
    "#    ⇒ :184/:185 保存相对路径 hero128_atlas_v1.png（CWD 依赖），接位到 resources/ 需人为一步。",
]
txt = g.decode("utf-8")
print("B1| 我给的六行是否逐字在盘＝%s（命中 %d/6）" % (all(x in gl for x in MINE), sum(x in gl for x in MINE)))
print("B1| 两处块首行=%s・六行文本各出现次数=%s" % (
    [i + 1 for i, x in enumerate(gl) if x == MINE[0]], [txt.count(x) for x in MINE]))
print("B1| 出现 hero128_atlas_v1.png 字样的总命中=%d・出现 hero/hero128_atlas_v4.png 字样=%d" % (
    sum(x.count("hero128_atlas_v1.png") for x in gl), sum(x.count("hero128_atlas_v4.png") for x in gl)))

print()
print("=== B2 沙箱复跑 v4 尺（只改 HERE/OUT・其余一字不动） ===")
src = open(GATE, encoding="utf-8").read()
assert "HERE = os.path.dirname(os.path.abspath(__file__))" in src, "HERE 形态变了，停手"
assert "OUT = os.path.join(HERE, 'wf_TK_v4_union_bound_gate_out_v4.txt')" in src, "OUT 形态变了，停手"
patched = src.replace("HERE = os.path.dirname(os.path.abspath(__file__))", "HERE = %r" % INB)
patched = patched.replace("OUT = os.path.join(HERE, 'wf_TK_v4_union_bound_gate_out_v4.txt')",
                          "OUT = %r" % MYOUT)
COPY = os.path.join(TMP, "s45_r151_gate_v4_repro.py")
open(COPY, "w", encoding="utf-8", newline="\n").write(patched)
print("B2| 复跑件=%s md5-8=%s bytes=%d（原尺 md5-8=%s bytes=%d）・差异只在 HERE/OUT 两行" % (
    os.path.basename(COPY), md5_8(open(COPY, "rb").read()), os.path.getsize(COPY),
    md5_8(open(GATE, "rb").read()), os.path.getsize(GATE)))
if os.path.exists(MYOUT):
    os.remove(MYOUT)
r = subprocess.run([sys.executable, COPY], capture_output=True, text=True, encoding="utf-8", errors="replace")
print("B2| rc=%d・stderr 前 300=%r" % (r.returncode, r.stderr[:300]))
if not os.path.exists(MYOUT):
    print("B2| ⚠ 复跑未落盘——停，读 stdout 尾部找原因")
    print(r.stdout[-1500:])
    sys.exit(1)
mine = open(MYOUT, "rb").read()
print("B2| 我的复跑件 md5-8=%s bytes=%d LF=%d CR=%d" % (md5_8(mine), len(mine), mine.count(10), mine.count(13)))
print("B2| 末三行：")
for l in mine.decode("utf-8").rstrip("\n").split("\n")[-3:]:
    print("   " + l[:220])

print()
print("=== B3 我的复跑 vs 在册 run-4（正源件在盘未动的证据另测） ===")
inst = open(INSTED, "rb").read()
print("B3| 在册正源现身份 md5-8=%s bytes=%d LF=%d（清单 v2 声明 0f5daba2／24 432／LF 180 ⇒ 相符＝%s）・mtime=%s" % (
    md5_8(inst), len(inst), inst.count(10),
    (md5_8(inst) == "0f5daba2" and len(inst) == 24432),
    __import__("time").strftime("%H:%M:%S", __import__("time").localtime(os.path.getmtime(INSTED)))))
a = inst.decode("utf-8").split("\n")
b = mine.decode("utf-8").split("\n")
print("B3| 行数 %d vs %d ⇒ %s" % (len(a), len(b), "等" if len(a) == len(b) else "不等"))
dx = [i + 1 for i in range(min(len(a), len(b))) if a[i] != b[i]]
print("B3| 差异行号=%s（共 %d 行）" % (dx, len(dx)))
for i in dx[:20]:
    print("   --- :%d" % i)
    print("     在册: %s" % a[i - 1][:200])
    print("     复跑: %s" % b[i - 1][:200])
same = len(a) == len(b) and not dx
print("B3| 逐字全等＝%s" % same)
