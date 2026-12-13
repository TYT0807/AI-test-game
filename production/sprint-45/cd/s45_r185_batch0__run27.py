#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""s45_r185_batch0.py · 主理人独立复现 S46 第〇批（补齐 V-5 双侧 + 四条必写项现读）

纪律：纯标准库・只读・⛔ 写任何 PNG／⛔ 改动被量件・stdout 必须落 __run27.log
锚点纪律：查找键全 ASCII，CJK 只进打印（血账 42/43 + 本会话「笠」两次错字教训）
"""
import hashlib
import os
import subprocess
import sys

ROOT = "D:/Create/Game/test-1"
AP = os.path.join(ROOT, "tools", "art_pipeline")
TOOLS = os.path.join(ROOT, "_tools")
DOC = os.path.join(AP, "ART_PIPELINE.md")
BASE = os.path.join(TOOLS, "s46_artpipe_baseline_run2.log")
VLOGS = ["s46_artpipe_verify_run2.log", "s46_artpipe_verify_run3.log", "s46_artpipe_verify_run4.log"]
DOMAINS = ("scripts/", "resources/", "scene/", "project.godot")
COPIES = ["pngio.py", "spr25_art_gen.py", "spr26_art_gen.py", "build_hero128.py"]


def ident(p):
    b = open(p, "rb").read()
    return "%s %d B/LF %d/CR %d" % (hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13))


def git(*a):
    p = subprocess.run(["git"] + list(a), cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    return p.returncode, p.stdout.decode("utf-8", "replace").replace("\r\n", "\n")


def sec(t):
    print("\n" + "=" * 78 + "\n" + t + "\n" + "=" * 78)


sec("[0] 当次现扫身份（血账：⛔ 从任何上一份报告抄号）")
for label, p in [("HEAD-doc", DOC), ("verify_pipeline", os.path.join(AP, "verify_pipeline.json"))]:
    if label == "verify_pipeline":
        continue
    print("[0]|%-18s|%s|%s" % (label, os.path.relpath(p, ROOT).replace("\\", "/"), ident(p) if os.path.exists(p) else "MISSING"))
for f in COPIES + ["verify_pipeline.py"]:
    p = os.path.join(AP, f)
    print("[0]|copy  %-22s|%s" % (f, ident(p) if os.path.exists(p) else "MISSING"))
for f in VLOGS + ["s46_artpipe_baseline_run2.log", "s46_artpipe_baseline.py"]:
    p = os.path.join(TOOLS, f)
    print("[0]|_tools %-34s|%s" % (f, ident(p) if os.path.exists(p) else "MISSING"))

sec("[1] 提交面：HEAD / 在册枚数 / 是否 push")
rc, out = git("log", "-1", "--format=%h %ad %s", "--date=format:%m-%d %H:%M:%S")
print("[1]|git log -1|%s|rc=%d" % (out.strip(), rc))
rc, out = git("ls-files", "tools/art_pipeline")
tracked = [l for l in out.split("\n") if l.strip()]
print("[1]|git ls-files tools/art_pipeline = %d 枚" % len(tracked))
for l in tracked:
    print("[1]|  tracked| %s" % l)
rc, out = git("log", "origin/main", "-1", "--format=%h %ad %s", "--date=format:%m-%d %H:%M:%S")
print("[1]|origin/main tip|%s" % out.strip())
print("[1]|⇒ HEAD 与 origin tip %s（⛔ 未 push 判据：两者不同且 origin tip 早于本批）"
      % ("不同" if "4cfaa3e" not in out else "相同＝已 push＝红"))

sec("[2] V-5 双侧比对：baseline 件非空 + 实跑 --against（血账 41 基线非空律）")
if not os.path.exists(BASE):
    print("[2]|🔴 baseline 件不在盘 ⇒ --against 无从成立")
    sys.exit(2)
bl = open(BASE, encoding="utf-8", errors="replace").read().replace("\r\n", "\n").split("\n")
pl = [l for l in bl if l.startswith("B1|porcelain|")]
print("[2]|baseline 行数=%d|B1|porcelain| 命中=%d（非空=%s）" % (len(bl), len(pl), len(pl) > 0))
for l in pl:
    print("[2]|  原文| %s" % l[:170])
exp = {}
for l in pl:
    parts = l.split("|")
    if len(parts) >= 5 and "|digest=" in l:
        d = parts[2]
        if d in DOMAINS:
            try:
                exp[d] = (int(parts[3].split("=")[1]), parts[4].split("=")[1])
            except Exception as e:
                print("[2]|  🔴 解析失败 %s (%s)" % (l[:80], e))
print("[2]|可解析基线域数=%d|%s" % (len(exp), sorted(exp)))
pr = subprocess.run([sys.executable, os.path.join(AP, "verify_pipeline.py"), "--against", BASE],
                    cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
rc, out = pr.returncode, pr.stdout.decode("utf-8", "replace").replace("\r\n", "\n")
v5 = [l for l in out.split("\n") if l.startswith("V5|")]
print("[2]|实跑 rc=%d|V5 行 %d 条" % (rc, len(v5)))
for l in v5:
    print("[2]|  %s" % l[:190])
ver = [l for l in out.split("\n") if l.startswith("VERDICT|")]
print("[2]|%s" % (ver[0] if ver else "🔴 无 VERDICT 行"))
got = {}
for l in v5:
    parts = l.split("|")
    if len(parts) >= 3 and parts[1] in DOMAINS:
        try:
            got[parts[1]] = (int(parts[2].split("=")[1]), parts[3].split("=")[1])
        except Exception:
            pass
for d in DOMAINS:
    if d in exp and d in got:
        print("[2]|%s|基线=%s 现读=%s|逐字相同=%s" % (d, exp[d], got[d], exp[d] == got[d]))

sec("[3] V-1 我自己算（⛔ 跑它的脚本、⛔ 采信它的数）")
ORIG = {"pngio.py": os.path.join(TOOLS, "spr42_gemini_inbox", "_palette", "pngio.py"),
        "spr25_art_gen.py": os.path.join(TOOLS, "spr25_art_gen.py"),
        "spr26_art_gen.py": os.path.join(TOOLS, "spr26_art_gen.py"),
        "build_hero128.py": os.path.join(TOOLS, "zhuliren_scratch", "build_hero128.py")}
nd = 0
for k in COPIES:
    cp, op = os.path.join(AP, k), ORIG[k]
    if not (os.path.exists(cp) and os.path.exists(op)):
        print("[3]|%s|🔴 MISSING copy=%s orig=%s" % (k, os.path.exists(cp), os.path.exists(op)))
        continue
    cb, ob = open(cp, "rb").read(), open(op, "rb").read()
    same = cb == ob
    nd += 0 if same else 1
    print("[3]|%s|%s|md5=%s/%s bytes=%d/%d LF=%d/%d CR=%d/%d|bytes_eq=%s"
          % (k, "EQUAL" if same else "DRIFT",
             hashlib.md5(cb).hexdigest()[:8], hashlib.md5(ob).hexdigest()[:8],
             len(cb), len(ob), cb.count(10), ob.count(10), cb.count(13), ob.count(13), same))
print("[3]|DRIFT 枚数=%d（我单 §五-1 要求 ⛔ 移动 ⇒ 原件必须在原地）" % nd)
rc, out = git("status", "--porcelain", "--", "_tools")
print("[3]|_tools porcelain 行数=%d（gitignore 域，应 0 被跟踪）" % len([l for l in out.split("\n") if l.strip()]))
rc, out = git("ls-files", "_tools")
print("[3]|git ls-files _tools = %d 枚（我单 §一 说 =0）" % len([l for l in out.split("\n") if l.strip()]))

sec("[4] 反证三态是否真在盘（run3 必须含 DRIFT）")
for f in VLOGS:
    p = os.path.join(TOOLS, f)
    if not os.path.exists(p):
        print("[4]|%s|MISSING" % f)
        continue
    ls = open(p, encoding="utf-8", errors="replace").read().replace("\r\n", "\n").split("\n")
    dr = [l for l in ls if "DRIFT" in l]
    vd = [l for l in ls if l.startswith("VERDICT|")]
    print("[4]|%s|LF=%d|DRIFT 行=%d|VERDICT=%s" % (f, len(ls) - 1, len(dr), (vd[0][:120] if vd else "无")))
    for l in dr[:4]:
        print("[4]|   原文| %s" % l[:185])

sec("[5] 我单 §八 四票落文字情况（ASCII 锚点打原文・⛔ 拿 CJK 当查找键）")
txt = open(DOC, encoding="utf-8").read().replace("\r\n", "\n")
lines = txt.split("\n")
for mark in ["CC0", "ZOOM", "monsters", "PIL", "19.4", "6.1", "hero128_atlas", "wpn_bw",
             "ORPHAN", "generated/", "scale"]:
    hit = [(i + 1, l) for i, l in enumerate(lines) if mark in l]
    print("[5]|锚点 '%s' 命中 %d 行" % (mark, len(hit)))
    for i, l in hit[:6]:
        print("[5]|   L%-4d| %s" % (i, l.strip()[:150]))

sec("[6] 孤儿产物必收（18:3x 追写的升级规）在不在第〇批交付里")
allf = os.listdir(AP)
print("[6]|目录实有 %d 件|%s" % (len(allf), sorted(allf)))
hits = 0
for f in allf:
    if not f.endswith((".py", ".md")):
        continue
    t = open(os.path.join(AP, f), encoding="utf-8", errors="replace").read()
    for k in ("wpn_bw", "ORPHAN", "孤儿"):
        if k in t:
            hits += 1
            print("[6]|%s 含 '%s'" % (f, k))
print("[6]|⇒ 追写规命中文件次=%d（0＝本批未接，因 commit 17:15 早于追写 18:3x）" % hits)

sec("[7] 门控未跑（本批 ⛔ 动 .gd）・只登记现读事实")
rc, out = git("status", "--porcelain")
rows = [l for l in out.split("\n") if l.strip()]
print("[7]|porcelain 总行数=%d" % len(rows))
gd = [l for l in rows if l[3:].endswith(".gd")]
png = [l for l in rows if l[3:].endswith(".png")]
print("[7]|其中 .gd 脏行=%d|.png 脏行=%d" % (len(gd), len(png)))
for l in gd[:12]:
    print("[7]|  gd| %s" % l[:110])
for l in png[:12]:
    print("[7]|  png| %s" % l[:110])
rc, out = git("diff", "--stat", "HEAD", "--", "tools/art_pipeline")
print("[7]|tools/art_pipeline vs HEAD 差异|%s" % (out.strip() or "无（工作区与 commit 一致）"))
print("\n[done] r185 只读复现结束")
