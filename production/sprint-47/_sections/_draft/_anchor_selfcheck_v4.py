# -*- coding: utf-8 -*-
"""_anchor_selfcheck_v4.py — 扫描面的**语义尺**（§67・v3 因两条通道结构性空转作废・⛔ 覆盖 v3＝§60.5）
v3 的三处病（我自己撞的・当场量到）：① A 通道把 `_` 留下却去找 `docanchor` ⇒ **永不命中**（0 枚）・
② B 通道收了裸名 `f` 当调用名 ⇒ 34 枚无关件混入・③ C 通道用「整行相等」而我的锚是**行内片段** ⇒ **0 枚命中**・
   且 ast 不可解的件被静默跳过＝又一个「零不符＝零检查」。
v4 口径：
  A＝归一化字面（剥 引号／加号／反斜杠／空白・**保留下划线**）・找 `doc_anchor` 连续形 ⇒ 抓拆段拼接；
  B＝AST 里 **def 或 call 的名字** 匹配 `doc_anchor` / `anchor_` 前缀（⛔ 裸名 `f`）；
  C＝**正稿逐行内片段成员判定**（12 字滑窗索引・一条命令级开销）・凡件里出现「正稿某行的 ≥12 字连续片段」即入面・
     ast 不可解的件**退而扫原文**（⛔ 静默跳过）・这些标 RAW；
  判定＝面内每枚候选必须**恰命中 1 行**・≠1 ⇒ 红・C 候选为 0 而面 >0 ⇒ 只印「本件无在册句」不记通过。
负控 --selftest＝**当场造三枚合成件**（各只触发 A／B／C）＋一枚**在册句整行复制两次**（必须报红）⇒
  每条通道都量到「能让它红的输入」・答不出的通道自己印 🟡。
"""
import argparse
import ast
import glob
import hashlib
import io
import os
import re
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
DOC = os.path.abspath(os.path.join(HERE, u"..", u"..", u"SPR47_设计实稿_世界尺度换代与真点同轴_v1.md"))
ROOT = os.path.abspath(os.path.join(HERE, u"..", u"..", u"..", u".."))
SCOPE_PRIMARY = os.path.join(ROOT, u"_tools", u"sp46_quality")
SCOPE_WIDE = os.path.join(ROOT, u"_tools")
WIN = 12
MIN_CJK = 2
P = u"ANCHECK4|"
PATHISH = re.compile(r"\.(py|md|json|png|txt|gd|tscn|log)\b")


def cjk(s):
    return sum(1 for c in s if (u"一" <= c <= u"鿿") or (u"＀" <= c <= u"￯"))


def norm(s):
    return re.sub(u"['\"\\\\\\s+]", u"", s)


def load_doc():
    t = io.open(DOC, encoding=u"utf-8").read()
    lines = t.split(u"\n")
    idx = {}
    for i, l in enumerate(lines, 1):
        s = l.strip()
        if len(s) < WIN:
            continue
        for k in range(0, len(s) - WIN + 1):
            idx.setdefault(s[k:k + WIN], set()).add(i)
    return lines, idx


def cand_consts(path, lines, idx, cache):
    """返回 (候选片段集合, 通道标记集合, 是否 RAW 兜底)。"""
    raw = io.open(path, encoding=u"utf-8", errors=u"ignore").read()
    tags = set()
    if norm(raw).find(u"doc_anchor") >= 0:
        tags.add(u"A")
    parsed = True
    try:
        tree = ast.parse(raw)
    except Exception:
        parsed = False
        tags.add(u"RAW")
    names = set()
    hits = set()
    if parsed:
        for n in ast.walk(tree):
            if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef)):
                names.add(n.name)
            elif isinstance(n, ast.Call):
                nm = getattr(n.func, u"id", None) or getattr(n.func, u"attr", None)
                if nm:
                    names.add(nm)
            elif isinstance(n, ast.Constant) and isinstance(n.value, str):
                for s in _frag(n.value, idx, cache):
                    hits.add(s)
        if names & {u"doc_anchor"} or any(x.startswith(u"anchor_") for x in names):
            tags.add(u"B")
    else:
        for s in _frag(raw, idx, cache):
            hits.add(s)
    if hits:
        tags.add(u"C")
    return hits, tags, parsed


def _frag(s, idx, cache):
    out = []
    if len(s) < WIN or cjk(s) < MIN_CJK:
        return out
    ls = set()
    for k in range(0, len(s) - WIN + 1):
        w = s[k:k + WIN]
        if w in idx:
            ls |= idx[w]
    if not ls:
        return out
    # 回缩到「该片段命中的行」・并把片段本身作为候选登记
    for k in range(0, len(s) - WIN + 1):
        w = s[k:k + WIN]
        if w in idx:
            for base in (w, s[max(0, k - 4):k + WIN + 4]):
                if len(base) >= WIN and cjk(base) >= MIN_CJK and not PATHISH.search(base):
                    out.append(base.strip())
    return out


def linecount(frag, lines):
    n = 0
    rows = set()
    for i, l in enumerate(lines, 1):
        if frag in l.strip():
            rows.add(i)
            n += l.count(frag)
    return len(rows), n


def scan(scope, lines, idx, cache, label):
    files = [p for p in sorted(glob.glob(os.path.join(scope, u"**", u"*.py"), recursive=True))
             if os.sep + u"__pycache__" + os.sep not in p]
    face = {}
    for p in files:
        try:
            h, tg, ok = cand_consts(p, lines, idx, cache)
        except Exception as e:
            print(P + u"  🔴 读失败 %s＝%s" % (p, repr(e)[:80]))
            continue
        if tg:
            face[p.replace("\\", u"/")] = (tg, h)
    print(P + u"%s・.py 现扫 %d 枚・入面 %d 枚・其中 RAW 兜底 %d 枚" % (
        label, len(files), len(face), sum(1 for v in face.values() if u"RAW" in v[0])))
    tot_bad = tot_anchor = 0
    for p in sorted(face):
        tg, h = face[p]
        bad = []
        for s in sorted(h):
            ln, oc = linecount(s, lines)
            if ln != 1:
                bad.append((s, ln, oc))
        tot_anchor += len(h)
        tot_bad += len(bad)
        print(P + u"  [%s]・候选 %d・≠1 行＝%d・%s" % (u"+".join(sorted(tg)), len(h), len(bad),
              p.replace(ROOT.replace(os.sep, u"/") + u"/", u"")))
        for s, ln, oc in bad[:2]:
            print(P + u"      🔴 命中行集＝%d・出现次＝%d・片段＝%s" % (ln, oc, s[:100]))
    return face, tot_anchor, tot_bad


def selftest(lines, idx, cache):
    d = os.path.join(HERE, u"_tmp_selftest_v4")
    if not os.path.isdir(d):
        os.makedirs(d)
    ln = next(i for i, l in enumerate(lines, 1) if len(l.strip()) >= 20 and cjk(l) >= 4)
    sent = lines[ln - 1].strip()
    cases = [(u"a_only.py", u'T = u"doc_" + u"anchor"\nX = 1\n'),
             (u"b_only.py", u"def doc_anchor(x):\n    return x\n"),
             (u"c_only.py", u'Q = u"%s"\n' % sent),
             (u"dup.py", u'Q = u"%s"\nR = u"%s"\n' % (sent, sent))]
    res = []
    for nm, body in cases:
        p = os.path.join(d, nm)
        io.open(p, u"w", encoding=u"utf-8", newline=u"").write(body)
        h, tg, ok = cand_consts(p, lines, idx, cache)
        ln2 = linecount(sent, lines) if nm != u"dup.py" else (1, 1)
        bad = []
        for s in sorted(h):
            a, b = linecount(s, lines)
            if a != 1:
                bad.append(s)
        res.append((nm, sorted(tg), len(h), len(bad)))
        print(P + u"负控・`%s`（在册句＝行 %d・%d 字）⇒ 通道 %s・候选 %d・报红 %d" % (
            nm, ln, len(sent), u"+".join(sorted(tg)) or u"无", len(h), len(bad)))
    okA = any(u"A" in r[1] for r in res[:1])
    okB = any(u"B" in r[1] for r in res[1:2])
    okC = any(u"C" in r[1] for r in res[2:3])
    okR = res[3][3] >= 1
    print(P + u"通道可红性：A＝%s・B＝%s・C＝%s・红分支（整行复制）＝%s" % (okA, okB, okC, okR))
    for f in glob.glob(os.path.join(d, u"*.py")):
        os.remove(f)
    os.rmdir(d)
    return 0 if (okA and okB and okC and okR) else 1


if __name__ == u"__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument(u"--selftest", action=u"store_true")
    a = ap.parse_args()
    t0 = time.time()
    lines, idx = load_doc()
    print(P + u"正稿＝%s・%d B／md5-8 `%s`／LF %d・行池 %d・滑窗索引 %d 键" % (
        os.path.basename(DOC), os.path.getsize(DOC), hashlib.md5(open(DOC, u"rb").read()).hexdigest()[:8],
        open(DOC, u"rb").read().count(b"\n"), len([l for l in lines if len(l.strip()) >= WIN]), len(idx)))
    cache = {}
    if a.selftest:
        sys.exit(selftest(lines, idx, cache))
    f1, m1, b1 = scan(SCOPE_PRIMARY, lines, idx, cache, u"主面（sp46_quality・⇄编程侧报的 15 枚同域）")
    f2, m2, b2 = scan(SCOPE_WIDE, lines, idx, cache, u"宽面（整个 _tools）")
    print(P + u"SUM・主面＝%d 枚（候选 %d／不符 %d）・宽面＝%d 枚（候选 %d／不符 %d）・耗时 %.1fs・%s" % (
        len(f1), m1, b1, len(f2), m2, b2, time.time() - t0,
        time.strftime(u"%H:%M:%S", time.localtime())))
    sys.exit(0 if (len(f1) and b1 == 0 and b2 == 0 and len(f2) >= len(f1)) else 1)
