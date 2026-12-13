#!/usr/bin/env python3
# _tools/s45v5_write_provenance.py・§五 归账用的**写操作溯源**（只读会话 jsonl・⛔ 改任何生产件）
# 目的＝把 12-05..12-09 所有 Edit/Write 到 scripts/{player,assets,game_main}.gd 的动作捞出来・
#   带时间戳・所属会话・被替换的原文片段・授权批次（从片段里的 SPR4x 标记猜）・供回执逐行归账。
import json, os, re, sys, glob

TARGETS = ("scripts/player.gd", "scripts/assets.gd", "scripts/game_main.gd")
WRITE_TOOLS = {"Edit", "Write", "MultiEdit", "NotebookEdit"}
FILES = glob.glob(r"C:/Users/TangUser/.qoder/projects/*/*.jsonl")

def walk(o):
    """yield every dict anywhere in the structure"""
    if isinstance(o, dict):
        yield o
        for v in o.values():
            yield from walk(v)
    elif isinstance(o, list):
        for v in o:
            yield from walk(v)

rows = []
for fp in FILES:
    try:
        fh = open(fp, encoding="utf-8", errors="replace")
    except OSError as e:
        print("SKIP", fp, e)
        continue
    with fh:
        for ln in fh:
            if '"file_path"' not in ln:
                continue
            try:
                obj = json.loads(ln)
            except Exception:
                continue
            ts = obj.get("timestamp") or obj.get("ts") or ""
            for d in walk(obj):
                if d.get("type") == "tool_use" and d.get("name") in WRITE_TOOLS:
                    p = (d.get("input") or {}).get("file_path", "")
                    p2 = p.replace("\\", "/")
                    if p2.endswith(TARGETS):
                        inp = d["input"]
                        frag = (inp.get("old_string") or inp.get("content") or "")[:70].replace("\n", "\\n")
                        rows.append((str(ts)[:19], os.path.basename(fp)[:8], p2.split("/")[-1],
                                     d["name"], frag))
rows.sort()
print(f"PROV|writes_found={len(rows)}|scanned_files={len(FILES)}")
last_date = None
for r in rows:
    if r[0][:10] != last_date:
        last_date = r[0][:10]
        print(f"--- {last_date} ---")
    print("%s  sess=%s  %-14s %-9s | %s" % (r[0], r[1], r[2], r[3], r[4]))
