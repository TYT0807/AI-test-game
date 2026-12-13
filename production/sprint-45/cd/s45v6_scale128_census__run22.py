# -*- coding: utf-8 -*-
"""S46 前置盘点 K1／K6a・resources 全 PNG 尺度普查 ＋ 引用面反查・只读・零依赖。

用法：python _tools/s45v6_scale128/s45v6_scale128_census.py <趟号>
日志名由趟号携带（⛔ 写死常量）・同名存在即拒写（⛔ 覆盖在册件）。
"""
import hashlib
import os
import struct
import sys
import time

ROOT = r"D:\Create\Game\test-1"
RES = r"resources"
CORPUS_DIRS = [r"scripts", r"scene"]
MAX_REF_LINES = 6
TEXT_CLIP = 150

RUN = (sys.argv[1] if len(sys.argv) > 1 else "").strip()
assert RUN and RUN.isdigit(), "必须给十进制趟号：census.py <N>"
LOG = r"_tools\s45v6_scale128\s45v6_scale128_census_run%s.log" % RUN

_lines = []


def pr(s):
    _lines.append(s)


def mt(p):
    return time.strftime("%m-%d %H:%M:%S", time.localtime(os.path.getmtime(p)))


def png_head(p):
    with open(p, "rb") as f:
        b = f.read(33)
    assert b[:8] == b"\x89PNG\r\n\x1a\n", "非 PNG: %s" % p
    assert b[12:16] == b"IHDR", "首块非 IHDR: %s" % p
    w, h, depth, ctype, comp, filt, inter = struct.unpack(">IIBBBBB", b[16:29])
    return w, h, depth, ctype, inter


def ident(p):
    with open(p, "rb") as f:
        raw = f.read()
    return hashlib.md5(raw).hexdigest()[:8], len(raw)


def load_corpus():
    files = []
    for d in CORPUS_DIRS:
        base = os.path.join(ROOT, d)
        for r, _ds, fs in os.walk(base):
            for fn in fs:
                if fn.lower().endswith((".gd", ".tscn")):
                    files.append(os.path.join(r, fn))
    out = []
    for p in sorted(files):
        try:
            txt = open(p, "rb").read().decode("utf-8", "replace")
        except OSError:
            continue
        out.append((os.path.relpath(p, ROOT).replace("\\", "/"), txt.splitlines()))
    return out


def refs_for(stem, ext, rel, corpus):
    hits = []
    needles = ["%s%s" % (stem, ext), stem]
    tail = "/".join(rel.split("/")[-2:])
    for fp, lines in corpus:
        for i, ln in enumerate(lines, 1):
            low = ln.lower()
            if stem.lower() in low or tail.lower() in low:
                hits.append((fp, i, ln.strip()[:TEXT_CLIP]))
    del needles
    return hits


def main():
    t0 = time.time()
    assert not os.path.exists(os.path.join(ROOT, LOG)), "日志已在盘・⛔ 覆盖在册件: %s" % LOG
    os.chdir(ROOT)
    pr("== S45/S46 K1 资产尺度普查（只读）==")
    pr("MANIFEST|cmd=%s" % " ".join(sys.argv))
    pr("MANIFEST|cwd_at_start=%s" % os.getcwd())
    pr("MANIFEST|python=%s" % sys.version.split()[0])
    pr("MANIFEST|env={PYTHONIOENCODING=%s,PYTHONUTF8=%s}" % (
        os.environ.get("PYTHONIOENCODING", "<unset>"), os.environ.get("PYTHONUTF8", "<unset>")))
    pr("MANIFEST|被量域=%s/**.png（含子目录，⛔ 跟 .import 同名件）・引用面=%s 全 .gd/.tscn" % (
        RES, "/".join(CORPUS_DIRS)))
    pr("MANIFEST|取数刻=%s" % time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(t0)))

    corpus = load_corpus()
    pr("CORPUS|files=%d" % len(corpus))

    pngs = []
    base = os.path.join(ROOT, RES)
    for r, _ds, fs in os.walk(base):
        for fn in fs:
            if fn.lower().endswith(".png"):
                pngs.append(os.path.join(r, fn))
    pngs.sort(key=lambda p: os.path.relpath(p, ROOT).lower())
    pr("SCAN|png_files=%d" % len(pngs))

    rows = []
    for p in pngs:
        rel = os.path.relpath(p, ROOT).replace("\\", "/")
        w, h, depth, ctype, inter = png_head(p)
        m, size = ident(p)
        stem = os.path.splitext(os.path.basename(p))[0]
        rows.append((rel, stem, w, h, depth, ctype, inter, m, size, mt(p)))

    pr("")
    pr("K1|cols=md5-8|bytes|WxH|bd|ct|inter|mtime|path")
    for rel, stem, w, h, depth, ctype, inter, m, size, t in rows:
        pr("K1|%s|%d|%dx%d|%d|%d|%d|%s|%s" % (m, size, w, h, depth, ctype, inter, t, rel))

    pr("")
    pr("K1BUCKET|按方图边长分档（非方单列）")
    buck = {}
    nonsq = []
    for rel, stem, w, h, _d, _c, _i, _m, _s, _t in rows:
        if w == h:
            buck[w] = buck.get(w, 0) + 1
        else:
            nonsq.append((rel, w, h))
    for k in sorted(buck):
        pr("K1BUCKET|side=%d|n=%d" % (k, buck[k]))
    pr("K1BUCKET|non_square=%d" % len(nonsq))
    for rel, w, h in nonsq:
        pr("K1BUCKET|NONSQ|%dx%d|%s" % (w, h, rel))

    pr("")
    pr("K1REF|逐枚反查（引用面＝scripts/＋scene/）・hits=file:line|原文")
    zero = []
    for rel, stem, w, h, _d, _c, _i, m, _s, _t in rows:
        ext = os.path.splitext(rel)[1]
        hits = refs_for(stem, ext, rel, corpus)
        if not hits:
            zero.append("%s (%dx%d・%s)" % (rel, w, h, m))
        pr("K1REF|%s|%s|hits=%d" % (m, rel, len(hits)))
        for fp, i, ln in hits[:MAX_REF_LINES]:
            pr("K1REF|   %s:%d|%s" % (fp, i, ln))
        if len(hits) > MAX_REF_LINES:
            pr("K1REF|   …另 %d 条未列（全量见 K1REF 计数）" % (len(hits) - MAX_REF_LINES))
    pr("K1REF|未被任何 .gd/.tscn 提到=%d" % len(zero))
    for z in zero:
        pr("K1REF|ORPHAN|%s" % z)

    pr("")
    pr("K6A|同屏精度分布（按边长档列被引用件）・⛔ 结论，只列事实")
    bysize = {}
    for rel, stem, w, h, _d, _c, _i, m, _s, _t in rows:
        if w != h:
            continue
        hits = refs_for(stem, ".png", rel, corpus)
        bysize.setdefault(w, []).append((rel, m, len(hits)))
    for k in sorted(bysize):
        used = [x for x in bysize[k] if x[2] > 0]
        pr("K6A|side=%d|files=%d|其中被引用=%d" % (k, len(bysize[k]), len(used)))
        for rel, m, n in used:
            pr("K6A|   %s|%s|refs=%d" % (rel, m, n))

    pr("")
    pr("EXIT|0")
    pr("MANIFEST|出口刻=%s・耗时=%.2fs・行数=%d" % (
        time.strftime("%Y-%m-%d %H:%M:%S", time.localtime()), time.time() - t0, len(_lines) + 1))
    with open(LOG, "wb") as f:
        f.write(("\n".join(_lines) + "\n").encode("utf-8"))
    sys.stdout.write("WROTE %s・%d 行・%d B\n" % (LOG, len(_lines) + 1,
                                                 os.path.getsize(os.path.join(ROOT, LOG))))


if __name__ == "__main__":
    main()
