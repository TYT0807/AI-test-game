#!/usr/bin/env python3
"""SPR43 音频接线批：注册键 → 素材 → 调用点增益 → 落进混音后的实际电平。

存在的理由（主理人 22:3x 令 ＋ 口径 §五 新条）：C1—C8 全量的是**素材本身**，
一次都没量过「这一声经过调用点增益之后落在哪个电平」——所以 sfx_footstep 素材真峰最高
（−2.028 dBTP）这件事，只有把它乘上调用点的 volume_db 才看得出会不会抢战斗音。
别名键（melee_sw→shoot 等）一律先经 assets.gd 注册表解析到**文件名**再取数，
⛔ 拿键名去查素材表（查不到就印 `?`，那就是上一版这段的错）。

跑法（仓根）：
  python production/sprint-43/tools/spr43_mix_table.py
  python production/sprint-43/tools/spr43_mix_table.py --surv other.json
"""
import glob
import json
import os
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

SURV = sys.argv[2] if len(sys.argv) > 2 and not sys.argv[1].startswith("--") else \
    "_tools/spr43_audio/survey/survey.json"
if "--surv" in sys.argv:
    SURV = sys.argv[sys.argv.index("--surv") + 1]

# ① 注册表：键 → wav 文件名（含别名复用，全部从盘上现读，⛔ 抄注释）
src = open("scripts/assets.gd", encoding="utf-8").read()
i = src.find("const SFX :=")
j = src.find("\n}", i)
key2file = {}
for m in re.finditer(r'^\t"([a-z0-9_]+)":\s*preload\("res://resources/audio/([^"]+)"\)', src[i:j], re.M):
    key2file[m.group(1)] = m.group(2)

# ② 素材读数：真峰／积分响度／容器时长／门限后可听时长（silencedetect −40 dB 的 silence_start）
rows = json.load(open(SURV, encoding="utf-8"))["rows"]
byfile = {r["name"]: r for r in rows}

# ③ 调用点：键 → 该键所有调用点的第 3 参数（volume_db），缺省＝0.0；同时数调用点数
calls = {}
vols = {}
dynamic = []
for g in sorted(glob.glob("scripts/*.gd")):
    for ln, line in enumerate(open(g, encoding="utf-8", errors="ignore"), 1):
        s = line.strip()
        if s.startswith("#"):
            continue
        for m in re.finditer(r"\bsfx\(([^)]*)\)", line):
            args = m.group(1).split(",")
            names = re.findall(r'"([a-z0-9_]+)"', args[0])
            if not names:                                   # 变量／拼接首参＝静态判不了
                dynamic.append("%s:%d %s" % (g, ln, s[:60]))
                continue
            v = 0.0
            if len(args) > 2:
                mm = re.findall(r"-?\d+\.?\d*", args[2])
                if mm:
                    v = float(mm[0])
                else:
                    dynamic.append("%s:%d 增益非字面量: %s" % (g, ln, s[:60]))
            for nm in names:                                # 三元式里的两个键都算调用点
                calls[nm] = calls.get(nm, 0) + 1
                vols.setdefault(nm, set()).add(v)

print("file_rows=%d registered_keys=%d keys_called=%d" % (len(rows), len(key2file), len(calls)))
hdr = "%-13s %-19s %5s %7s %8s %7s %-18s %8s %8s" % (
    "key", "file", "calls", "fileTP", "fileLUFS", "dur_ms", "call_vol_db", "effTP", "effLUFS")
print(hdr)
for k in sorted(calls, key=lambda x: (-calls[x], x)):
    f = key2file.get(k)
    r = byfile.get(f or "")
    if r is None:
        print("%-13s %-19s %5d %7s %8s %7s %-18s %8s %8s" % (
            k, f or "UNREGISTERED", calls[k], "—", "—", "—",
            str(sorted(vols[k])), "—", "—"))
        continue
    lu, tp = r.get("lufs_i"), r.get("tp_dbtp")
    vs = sorted(vols[k])
    print("%-13s %-19s %5d %7.2f %8.2f %7d %-18s %8s %8s" % (
        k, f, calls[k], tp if tp is not None else float("nan"),
        lu if lu is not None else float("nan"), r["dur_ms"], str(vs),
        ", ".join("%.1f" % (tp + v) for v in vs) if lu is not None else "NA",
        ", ".join("%.1f" % (lu + v) for v in vs) if lu is not None else "NA"))
print("STATIC-BLIND (⛔ 拿静态零命中证明某键没被用——单 §四 边界态):", dynamic if dynamic else "[]")
print("DISK-NOT-REGISTERED:", sorted(
    f for f in os.listdir("resources/audio")
    if f.endswith(".wav") and f not in set(key2file.values())))
