# -*- coding: utf-8 -*-
# r134：写账结构化重做（只解析 tool_use 的 Edit/Write・⛔ 字符串命中）
import io, os, json, glob, collections, datetime

BASE = r"C:/Users/TangUser/.qoder/projects"
TARGETS = ("scripts/player.gd", "scripts/assets.gd", "scripts/game_main.gd")
NAMES = {"Edit", "Write", "MultiEdit"}
rows = []
for f in glob.glob(os.path.join(BASE, "*", "*.jsonl")):
    sid = os.path.basename(f)[:8]
    for line in io.open(f, encoding='utf-8', errors='replace'):
        if '"tool_use"' not in line:
            continue
        try:
            rec = json.loads(line)
        except Exception:
            continue
        ts = rec.get("timestamp") or ""
        msg = rec.get("message") or {}
        cont = msg.get("content")
        if not isinstance(cont, list):
            continue
        for it in cont:
            if not isinstance(it, dict) or it.get("type") != "tool_use":
                continue
            if it.get("name") not in NAMES:
                continue
            inp = it.get("input") or {}
            fp = str(inp.get("file_path") or "").replace("\\", "/")
            for t in TARGETS:
                if fp.endswith(t):
                    rows.append((ts, sid, it.get("name"), t))
rows.sort()
print("结构化命中总数=%d" % len(rows))
per = collections.Counter((sid, t) for ts, sid, nm, t in rows)
print("\n== 按会话×件 ==")
for (sid, t), n in sorted(per.items(), key=lambda z: (z[0][1], -z[1], z[0][0])):
    print("   %-9s %-22s 写=%d" % (sid, t, n))
print("\n== 12-09 当日・scripts/player.gd 逐条 ==")
d09 = [r for r in rows if r[0].startswith("2026-12-09") and r[3] == "scripts/player.gd"]
for ts, sid, nm, t in d09:
    loc = (datetime.datetime.strptime(ts[:19], "%Y-%m-%dT%H:%M:%S") + datetime.timedelta(hours=8)).strftime("%H:%M:%S")
    print("   UTC %s・本地 %s・会话 %s・%s" % (ts[:19], loc, sid, nm))
print("   当日 player.gd 写=%d 条" % len(d09))
print("\n== 12-09 当日・另两件 ==")
for t in ("scripts/assets.gd", "scripts/game_main.gd"):
    sub = [r for r in rows if r[0].startswith("2026-12-09") and r[3] == t]
    print("   %s 当日写=%d・会话分布=%s" % (t, len(sub), dict(collections.Counter(r[1] for r in sub))))
    for ts, sid, nm, _ in sub:
        loc = (datetime.datetime.strptime(ts[:19], "%Y-%m-%dT%H:%M:%S") + datetime.timedelta(hours=8)).strftime("%H:%M:%S")
        print("      本地 %s・会话 %s・%s" % (loc, sid, nm))
print("\nDONE r134")
