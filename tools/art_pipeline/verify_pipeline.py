#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""tools/art_pipeline/verify_pipeline.py · SPR46 第〇批・收编完整性机检

判据（SPR46 实施单 §四）：
  V-1 逐枚相等   受控副本 vs `_tools/` 原件的 MD5-8／字节数／LF 数三项并列打印，任一项不等 → DRIFT
  V-2 口径不扩   受控目录内受编 `.py` 枚数＝4 且名单逐字相等（⛔ 把中间态件搬进来）
  V-3 import 无副作用  四枚各起独立进程 `import`（⛔ 跑 main），import 前后 `resources/` 全仓
                  PNG 的 MD5-8 清单必须逐字相等
  V-4 依赖可解析  每枚的 import 分「标准库／集内／集外第三方」，且 ⛔ 出现指回 `_tools` 的 sys.path
                  兜底；解析不到 → NEEDS-CANON（⛔ 改文件内容绕过）
  V-5 现网零改动  `git status --porcelain` 里 scripts/・resources/・scene/・project.godot 四项
                  条目集合与基线逐字相同（`--against` 指向 baseline 件日志时生效）

纪律：纯标准库・只读・⛔ 写任何 PNG・⛔ 改动被量件・退出码 0＝全绿，非 0＝有红。
用法：python tools/art_pipeline/verify_pipeline.py [--against <baseline log>]
"""
import ast
import hashlib
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
SELF = "verify_pipeline.py"
# 受编名单（文件名 -> 原件相对路径）・⛔ 由本件推导，逐字来自 SPR46 实施单 §二
CANON = {
    "pngio.py": os.path.join("_tools", "spr42_gemini_inbox", "_palette", "pngio.py"),
    "spr25_art_gen.py": os.path.join("_tools", "spr25_art_gen.py"),
    "spr26_art_gen.py": os.path.join("_tools", "spr26_art_gen.py"),
    "build_hero128.py": os.path.join("_tools", "zhuliren_scratch", "build_hero128.py"),
}
DOMAINS = ("scripts/", "resources/", "scene/", "project.godot")
STDLIB_HINT = {"argparse", "os", "sys", "random", "struct", "zlib", "colorsys", "json",
               "collections", "hashlib", "subprocess", "ast", "time", "math", "re", "io"}

fails = []


def ident(path):
    b = open(path, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


def png_manifest():
    rows = []
    for r, _ds, fs in os.walk(os.path.join(ROOT, "resources")):
        for fn in fs:
            if fn.lower().endswith(".png"):
                p = os.path.join(r, fn)
                rel = os.path.relpath(p, ROOT).replace("\\", "/")
                m, size, _lf, _cr = ident(p)
                rows.append(("%s %s" % (m, rel), "%s %s %d" % (m, rel, size)))
    rows.sort(key=lambda s: s[0].split(" ", 1)[1].lower())
    return rows


def rows_dig(rows, idx):
    return hashlib.md5("\n".join(r[idx] for r in rows).encode("utf-8")).hexdigest()[:8]


def porcelain():
    rc, so = git("status", "--porcelain")
    lines = [l for l in so.replace("\r\n", "\n").split("\n") if l.strip()]
    per = {}
    for d in DOMAINS:
        sel = sorted(l for l in lines if l[3:].startswith(d))
        per[d] = (len(sel), hashlib.md5("\n".join(sel).encode("utf-8")).hexdigest()[:8])
    return len(lines), per


def git(*a):
    p = subprocess.run(["git"] + list(a), cwd=ROOT, stdout=subprocess.PIPE,
                       stderr=subprocess.STDOUT)
    return p.returncode, p.stdout.decode("utf-8", "replace")


def main():
    against = None
    if "--against" in sys.argv:
        against = sys.argv[sys.argv.index("--against") + 1]
    print("V0|here=%s|root=%s|python=%s" % (HERE, ROOT, sys.version.split()[0]))

    # ---------------------------------------------------------------- V-1
    print("V1|逐枚相等（MD5-8／字节／LF 三项并列）・⛔ 只看文件存在")
    for name in sorted(CANON):
        cp = os.path.join(HERE, name)
        op = os.path.join(ROOT, CANON[name])
        if not (os.path.exists(cp) and os.path.exists(op)):
            print("V1|%s|MISSING|copy=%s orig=%s" % (name, os.path.exists(cp), os.path.exists(op)))
            fails.append("V1-MISSING:" + name)
            continue
        cm, cb, cl, cc = ident(cp)
        om, ob, ol, oc = ident(op)
        same_bytes = open(cp, "rb").read() == open(op, "rb").read()
        state = "EQUAL" if (cm, cb, cl) == (om, ob, ol) and same_bytes else "DRIFT"
        print("V1|%s|%s|copy=%s/%d B/LF %d/CR %d|orig=%s/%d B/LF %d/CR %d|bytes_eq=%s"
              % (name, state, cm, cb, cl, cc, om, ob, ol, oc, same_bytes))
        if state == "DRIFT":
            fails.append("V1-DRIFT:" + name)

    # ---------------------------------------------------------------- V-2
    print("V2|口径不扩（受编 .py 枚数＝4）・本件自身不入列（口径修正见回执・⛔ 静默）")
    pys = sorted(f for f in os.listdir(HERE) if f.endswith(".py") and f != SELF)
    print("V2|受编 .py=%d|%s|期望=4 且名单逐字相等" % (len(pys), ",".join(pys)))
    extra = sorted(set(pys) - set(CANON))
    missing = sorted(set(CANON) - set(pys))
    if extra:
        print("V2|EXTRA（多搬＝红）|%s" % ",".join(extra))
        fails.append("V2-EXTRA:" + ",".join(extra))
    if missing:
        print("V2|MISSING|%s" % ",".join(missing))
        fails.append("V2-MISSING:" + ",".join(missing))
    others = sorted(f for f in os.listdir(HERE) if not f.endswith(".py"))
    print("V2|非 .py 件（登记・不判色）|%s" % (",".join(others) or "无"))

    # ---------------------------------------------------------------- V-3
    print("V3|import 无副作用（独立进程・⛔ 跑 main）・对照面=resources/ 全仓 PNG MD5-8 清单")
    base_rows = png_manifest()
    print("V3|before|png=%d|digest=%s|digest_sized=%s（digest_sized 可与 baseline 件 B2 的 manifest_digest 直接对）"
          % (len(base_rows), rows_dig(base_rows, 0), rows_dig(base_rows, 1)))
    for name in sorted(CANON):
        mod = name[:-3]
        p = subprocess.run([sys.executable, "-c", "import %s" % mod],
                           cwd=HERE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                           env=dict(os.environ, PYTHONPATH=HERE, PYTHONDONTWRITEBYTECODE="1"))
        after = png_manifest()
        same = [r[0] for r in after] == [r[0] for r in base_rows]
        delta = sorted({r[0] for r in after} ^ {r[0] for r in base_rows})
        tail = p.stdout.decode("utf-8", "replace").replace("\r\n", "\n").strip().split("\n")[-2:]
        print("V3|%s|rc=%d|png_after=%d|digest=%s|清单逐字相等=%s%s"
              % (mod, p.returncode, len(after), rows_dig(after, 0), same,
                 "" if same else "|DELTA=%s" % ("; ".join(delta[:4]) or "同集不同序")))
        if not same:
            fails.append("V3-MUTATED:" + mod)
        if p.returncode != 0:
            fails.append("V3-IMPORT-FAIL:" + mod)
        if tail and any(l.strip() for l in tail):
            print("V3|%s|  子进程尾行=%s" % (mod, " / ".join(t[:140] for t in tail if t.strip())))
    pyc = [os.path.join(HERE, d) for d in os.listdir(HERE) if d == "__pycache__"]
    print("V3|副产物|__pycache__=%s（PYTHONDONTWRITEBYTECODE=1 已置）" % (pyc or "无"))

    # ---------------------------------------------------------------- V-4
    print("V4|依赖可解析（受控目录自洽）・⛔ sys.path 指回 _tools/")
    for name in sorted(CANON):
        p = os.path.join(HERE, name)
        t = ast.parse(open(p, encoding="utf-8").read(), p)
        top, rel = set(), set()
        for n in ast.walk(t):
            if isinstance(n, ast.Import):
                top.update(a.name.split(".")[0] for a in n.names)
            elif isinstance(n, ast.ImportFrom):
                if n.level:
                    rel.add("<relative:%d>" % n.level)
                elif n.module:
                    (top if n.level == 0 else rel).add(n.module.split(".")[0])
        inner = sorted(top & set(k[:-3] for k in CANON))
        outside = sorted(x for x in top if x not in STDLIB_HINT and x not in inner)
        resolved = []
        for m in inner:
            ok = os.path.exists(os.path.join(HERE, m + ".py"))
            resolved.append("%s=%s" % (m, "in-dir" if ok else "MISS"))
            if not ok:
                fails.append("V4-NEEDS-CANON:%s" % m)
        sp = []
        for n in ast.walk(t):
            if isinstance(n, ast.Call) and isinstance(n.func, ast.Attribute) \
                    and n.func.attr in ("insert", "append"):
                src = ast.unparse(n)
                if "sys.path" in src:
                    sp.append("L%d %s" % (n.lineno, src[:80]))
        leak = [s for s in sp if "_tools" in s]
        print("V4|%s|stdlib=%s|集内=%s|集外第三方=%s|集内可解析=%s|sys.path 改写=%s|指回 _tools=%s"
              % (name, ",".join(sorted(top & STDLIB_HINT)) or "无", ",".join(inner) or "无",
                 ",".join(outside) or "无", ";".join(resolved) or "不适用（本件无集内 import）",
                 len(sp), "🔴" + ",".join(leak) if leak else "无"))

    # ---------------------------------------------------------------- V-5
    print("V5|现网零改动・git status --porcelain 四项集合")
    rows, per = porcelain()
    print("V5|porcelain_rows=%d" % rows)
    for d in DOMAINS:
        print("V5|%s|rows=%d|digest=%s" % (d, per[d][0], per[d][1]))
    if against:
        txt = open(against, encoding="utf-8", errors="replace").read().replace("\r\n", "\n")
        exp = {}
        for l in txt.split("\n"):
            if l.startswith("B1|porcelain|") and "|digest=" in l:
                parts = l.split("|")
                if len(parts) >= 5 and parts[2] in DOMAINS:
                    exp[parts[2]] = (int(parts[3].split("=")[1]), parts[4].split("=")[1])
        print("V5|against=%s|基线域数=%d" % (os.path.basename(against), len(exp)))
        for d in DOMAINS:
            if d not in exp:
                print("V5|%s|NO-BASELINE（⛔ 判绿也 ⛔ 判红）・如实报" % d)
                continue
            same = exp[d] == per[d]
            print("V5|%s|基线 rows=%d/%s 现读 rows=%d/%s|逐字相同=%s"
                  % (d, exp[d][0], exp[d][1], per[d][0], per[d][1], same))
            if not same:
                fails.append("V5-CHANGED:" + d)
    else:
        print("V5|未给 --against|只打印不判（⛔ 拿单侧数当「零改动」）")

    print("VERDICT|%s|fails=%d%s" % ("ALL_GREEN" if not fails else "RED", len(fails),
                                     ("|" + "; ".join(fails)) if fails else ""))
    return 0 if not fails else 1


if __name__ == "__main__":
    sys.exit(main())
