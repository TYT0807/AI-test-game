# -*- coding: utf-8 -*-
"""_s67_traj_recount_v1.py — 我侧独立复算编程侧补账（⛔ import 它任何件・⛔ 采信其数字）
① 两枚 `__recon-` 件的「剥头回归」我自己验（一条命令可复现的那件事）
② 轨迹我自己重放：Write＝链重置・Edit＝逐枚套用・找不到 old_string 才记「未产生态步」
   自己数操作枚数／段头／可复原字节态／盘上现态是否在集合里・与它印的数对账
③ 印出它把那个词「拆两段写」的实际字面形（供我判扫描面是否失覆盖）
"""
import hashlib
import io
import json
import os
import re
import time

PP = u"D:/Create/Game/test-1/_tools/sp46_quality/_r286v2_prevprobe"
TS = (u"C:/Users/TangUser/.qoder/projects/D--SteamLibrary-steamapps-common-Godot-Engine/"
      u"d132347b-8276-5eb9-a379-7e9edf5ddb80.jsonl")
W = u"S67B|"
RECON = [(u"_s63_postgate_probe_v1__recon-47e373f1.py", u"47e373f1", 20285, 313),
         (u"_s55_anchor_probe_v1__recon-edd94438.py", u"edd94438", 5327, 91)]
TARGETS = [u"_s63_postgate_probe_v1.py", u"_s55_anchor_probe_v1.py"]
CLAIM = {u"_s63_postgate_probe_v1.py": (u"47e373f1", u"52006f65", 44),
         u"_s55_anchor_probe_v1.py": (u"edd94438", u"e0eae78d", 7)}


def m8(s):
    return hashlib.md5(s.encode("utf-8")).hexdigest()[:8]


def m8b(b):
    return hashlib.md5(b).hexdigest()[:8]


print(W + u"轨迹件＝%s・%d B／md5-8 `%s`・mtime %s" % (
    os.path.basename(TS), os.path.getsize(TS), m8b(open(TS, "rb").read()),
    time.strftime("%H:%M:%S", time.localtime(os.path.getmtime(TS)))))

print(W + u"① 剥头回归（我自己剥我自己算）：")
for nm, want, ws, wl in RECON:
    p = os.path.join(PP, nm)
    b = open(p, "rb").read()
    parts = b.split(b"\n")
    body = b"\n".join(parts[2:])
    print(W + u"  `%s`・自身 `%s`／%d B／LF %d・首两行＝%d B／%d 行・剥后 body＝`%s`／%d B／LF %d"
          u"・⇄文件名 `%s` 相等＝%s・⇄回执声称 %d B／LF %d 相等＝%s" % (
              nm, m8b(b), len(b), b.count(b"\n"), len(parts[0]) + len(parts[1]) + 2, 2,
              m8b(body), len(body), body.count(b"\n"), want, m8b(body) == want,
              ws, wl, (len(body) == ws and body.count(b"\n") == wl)))
    print(W + u"      首行＝%s" % parts[0].decode("utf-8", "replace")[:70])
    print(W + u"      次行＝%s" % parts[1].decode("utf-8", "replace")[:110])

print(W + u"② 轨迹我自己重放（逐目标・不读它任何常量）：")
ops = {t: [] for t in TARGETS}
basenames = {os.path.basename(t): t for t in TARGETS}
tool_keys = set()
with io.open(TS, encoding="utf-8", errors="replace") as fh:
    for ln, line in enumerate(fh, 1):
        hit = None
        for bn, t in basenames.items():
            if bn in line and u"file_path" in line:
                hit = t
                break
        if not hit:
            continue
        try:
            rec = json.loads(line)
        except Exception:
            print(W + u"  🔴 轨迹行 %d 不可解・登记" % ln)
            continue
        stack = [rec]
        while stack:
            nd = stack.pop()
            if isinstance(nd, dict):
                if nd.get(u"type") in (u"tool_use",) and nd.get(u"name") in (u"Edit", u"Write", u"MultiEdit"):
                    inp = nd.get(u"input") or {}
                    fp = inp.get(u"file_path") or u""
                    if os.path.basename(fp) in basenames:
                        tool_keys |= set(inp.keys())
                        ops[basenames[os.path.basename(fp)]].append((ln, nd.get(u"name"), inp))
                stack.extend(nd.values())
            elif isinstance(nd, list):
                stack.extend(nd)

for t in TARGETS:
    seq = ops[t]
    p = os.path.join(PP, t)
    disk_b = open(p, "rb").read() if os.path.isfile(p) else None
    disk = disk_b.decode("utf-8", "replace") if disk_b else None
    cur, states, skipped, segs, nrows = None, [], [], [], []
    for ln, nm, inp in seq:
        if nm == u"Write":
            cur = inp.get(u"content") or u""
            segs.append((ln, m8(cur)))
        elif nm == u"Edit":
            old = inp.get(u"old_string") or u""
            new = inp.get(u"new_string") or u""
            if cur is None:
                skipped.append((ln, u"链未起（无 Write 头）"))
                continue
            if old and cur.count(old) >= 1:
                cur = cur.replace(old, new, 1) if inp.get(u"replace_all") is not True else cur.replace(old, new)
            elif not old:
                skipped.append((ln, u"old_string 为空"))
                continue
            else:
                skipped.append((ln, u"old_string 在链上当前态找不到"))
                continue
        nrows.append((ln, nm, m8(cur)))
        states.append(m8(cur))
    want, diskw, cnt = CLAIM[t]
    print(W + u"  目标 `%s`：操作枚数＝%d（Write %d／Edit %d）・按 Write 切段段头＝%s" % (
        t, len(seq), sum(1 for x in seq if x[1] == u"Write"), sum(1 for x in seq if x[1] == u"Edit"),
        u"／".join(u"行%d→%s" % (a, b) for a, b in segs)))
    print(W + u"    可复原字节态（含重复）＝%d 枚・去重＝%d 枚・跳步＝%d 枚%s" % (
        len(states), len(set(states)), len(skipped),
        u"・" + u"／".join(u"@%d %s" % (a, b) for a, b in skipped) if skipped else u""))
    print(W + u"    目标态 `%s` 在集合＝%s・盘上现态 md5＝`%s`・在集合＝%s・与声称 `%s` 相符＝%s" % (
        want, want in set(states), m8b(disk_b) if disk else u"查无",
        (m8b(disk_b) in set(states)) if disk else u"?", diskw, (m8b(disk_b) == diskw) if disk else u"?"))
    print(W + u"    去重态清单＝%s" % u" ".join(sorted(set(states))))
    print(W + u"    与回执枚数 %d 相符＝%s" % (cnt, len(set(states)) == cnt))
print(W + u"  轨迹里出现过的 input 字段并集＝%s" % u"／".join(sorted(tool_keys)))

print(W + u"③ 那个词的「实际字面形」（含拆段／拼接）现读：")
pat = re.compile(u"[\"'][^\"']*doc_[^\"']*[\"']|doc_\\s*\\+|ANCHOR|anchor")
for nm in sorted(os.listdir(PP)):
    if not nm.endswith(u".py"):
        continue
    p = os.path.join(PP, nm)
    txt = io.open(p, encoding="utf-8", errors="replace").read()
    if u"doc_anchor" in txt:
        continue
    sp = []
    for i, l in enumerate(txt.split(u"\n"), 1):
        if re.search(u"['\"]doc_['\"]|doc_[^a-z_]anchor|u?['\"]_anchor", l) or (u"anchor" in l.lower() and u"doc" in l.lower()):
            sp.append(u":%d %s" % (i, l.strip()[:130]))
    if sp:
        print(W + u"  `%s`（无连续形）・候选行 %d 条：" % (nm, len(sp)))
        for s in sp[:6]:
            print(W + u"    " + s)
print(W + u"done rc＝%d" % 0)
