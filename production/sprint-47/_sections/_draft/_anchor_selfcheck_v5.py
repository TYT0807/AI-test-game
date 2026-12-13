# -*- coding: utf-8 -*-
"""_anchor_selfcheck_v5.py — 扫描面语义尺・**负控跑通版**（§67・v3／v4 各自作废的原因见下・⛔ 覆盖旧 stem）
v3 作废因：A 找 `docanchor`（下划线被留下）＝永不中・C 用「整行相等」而我的锚是行内片段＝0 中・B 收裸名 `f`＝灌进 34 枚噪声。
v4 作废因（它自己的 --selftest 当场抓住・⛔ 我蒙对）・三条都是**结构性空转**：
  ① A 仍不中：`u"doc_" + u"anchor"` 剥掉引号加号后是 `udoc_uanchor`——**第二个字面量的 `u` 前缀挡在中间**・
     剥字符永远剥不干净 ⇒ A 改为**在 AST 上做字符串常量折叠**（BinOp Add／JoinedStr・⛔ 靠剥字面）；
  ② 「红分支」测的是**件**复制、而命中数是在**正稿**里数的 ⇒ 那条负控**永远测不到红**・
     改为**造临时正稿副本**把在册句整行多写一遍（同 v2 的原口径）；
  ③ 一枚在册句被切成 65 条滑窗候选 ⇒ M 虚高、判定不可读 ⇒ 改为**合并成极大连续片段**・被包含的片段丢掉。
判定＝面内每条极大片段必须在正稿**恰命中 1 行**・≠1 ⇒ 红・面 >0 而候选＝0 ⇒ 只印「无在册句・⛔ 记通过」。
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
P = u"ANCHECK5|"
PATHISH = re.compile(r"\.(py|md|json|png|txt|gd|tscn|log)\b")


def cjk(s):
    return sum(1 for c in s if (u"一" <= c <= u"鿿") or (u"＀" <= c <= u"￯"))


def build(lines):
    idx = {}
    for i, l in enumerate(lines, 1):
        s = l.strip()
        if len(s) < WIN or cjk(s) < MINQ:
            continue
        for k in range(len(s) - WIN + 1):
            idx.setdefault(s[k:k + WIN], set()).add(i)
    return idx


MINQ = 2


def folded_strs(tree):
    """AST 折叠：字符串常量・`+` 拼成的串・f-string 的静态部分・三件套都算进去。"""
    out = []

    def ev(n):
        if isinstance(n, ast.Constant) and isinstance(n.value, str):
            return n.value
        if isinstance(n, ast.BinOp) and isinstance(n.op, ast.Add):
            a, b = ev(n.left), ev(n.right)
            if a is not None and b is not None:
                return a + b
            if a is not None or b is not None:
                return (a or u"") + (b or u"")
            return None
        if isinstance(n, ast.JoinedStr):
            return u"".join(ev(v) or u"" for v in n.values)
        if isinstance(n, ast.FormattedValue):
            return ev(n.value) or u""
        return None

    for n in ast.walk(tree):
        if isinstance(n, (ast.Constant, ast.BinOp, ast.JoinedStr)):
            v = ev(n)
            if v:
                out.append(v)
    return out


def spans(text, idx):
    """把 text 里命中滑窗的位置合并成极大连续片段・返回去包含后的片段清单。"""
    n = len(text)
    if n < WIN:
        return []
    hit = [False] * n
    for k in range(n - WIN + 1):
        if text[k:k + WIN] in idx:
            for j in range(k, k + WIN):
                hit[j] = True
    out, i = [], 0
    while i < n:
        if hit[i]:
            j = i
            while j < n and hit[j]:
                j += 1
            seg = text[i:j]
            if len(seg) >= WIN and cjk(seg) >= MINQ and not PATHISH.search(seg):
                out.append(seg.strip())
            i = j
        else:
            i += 1
    res = []
    for s in sorted(set(out), key=len, reverse=True):
        if not any(s in t and s != t for t in res):
            res.append(s)
    return res


def line_hits(frag, lines):
    return [i for i, l in enumerate(lines, 1) if frag in l.strip()]


def look(path, lines, idx):
    raw = io.open(path, encoding=u"utf-8", errors=u"ignore").read()
    tags, frags = set(), []
    try:
        tree = ast.parse(raw)
    except Exception:
        tree = None
        tags.add(u"RAW")
    if tree is not None:
        for v in folded_strs(tree):
            if u"doc_anchor" in v:
                tags.add(u"A")
                break
        nm = set()
        for n in ast.walk(tree):
            if isinstance(n, (ast.FunctionDef, ast.AsyncFunctionDef)):
                nm.add(n.name)
            elif isinstance(n, ast.Call):
                x = getattr(n.func, u"id", None) or getattr(n.func, u"attr", None)
                if x:
                    nm.add(x)
        if u"doc_anchor" in nm or any(x.startswith(u"anchor_") for x in nm):
            tags.add(u"B")
        for v in folded_strs(tree):
            frags += spans(v, idx)
    if tree is None:
        if u"doc_anchor" in re.sub(u"\\s", u"", raw):
            tags.add(u"A-RAW")
        frags += spans(raw, idx)
    fr = []
    for s in sorted(set(frags), key=len, reverse=True):
        if not any(s in t and s != t for t in fr):
            fr.append(s)
    if fr:
        tags.add(u"C")
    return tags, fr


def scan(scope, lines, idx, label):
    files = [p for p in sorted(glob.glob(os.path.join(scope, u"**", u"*.py"), recursive=True))
             if os.sep + u"__pycache__" + os.sep not in p]
    face = {}
    for p in files:
        try:
            tg, fr = look(p, lines, idx)
        except Exception as e:
            print(P + u"  🔴 读失败＝%s・%s" % (p, repr(e)[:70]))
            continue
        if tg:
            face[p] = (tg, fr)
    print(P + u"%s・.py 现扫 %d 枚・入面 %d 枚（RAW 兜底 %d 枚）・通道计数 A=%d B=%d C=%d" % (
        label, len(files), len(face), sum(1 for v in face.values() if u"RAW" in v[0]),
        sum(1 for v in face.values() if any(t.startswith(u"A") for t in v[0])),
        sum(1 for v in face.values() if u"B" in v[0]), sum(1 for v in face.values() if u"C" in v[0])))
    bad_all = 0
    for p in sorted(face):
        tg, fr = face[p]
        bad = [(s, line_hits(s, lines)) for s in fr if len(line_hits(s, lines)) != 1]
        bad_all += len(bad)
        print(P + u"  [%s]・在册片段 %d 条・≠1 行＝%d・%s" % (
            u"+".join(sorted(tg)), len(fr), len(bad), p.replace(ROOT.replace(os.sep, u"/") + u"/", u"")))
        for s, h in bad[:2]:
            print(P + u"      🔴 命中 %d 行（%s）・片段＝%s" % (len(h), h[:6], s[:110]))
    return face, bad_all


def selftest(lines, idx):
    d = os.path.join(HERE, u"_tmp_selftest_v5")
    if not os.path.isdir(d):
        os.makedirs(d)
    ln = next(i for i, l in enumerate(lines, 1) if len(l.strip()) >= 20 and cjk(l) >= 4)
    sent = lines[ln - 1].strip()
    ok = {}
    cases = [(u"a.py", u'T = u"doc_" + u"anchor"\n', u"A"),
             (u"b.py", u"def anchor_x():\n    return 1\n", u"B"),
             (u"c.py", u'Q = u"%s"\n' % sent, u"C")]
    for nm, body, want in cases:
        p = os.path.join(d, nm)
        io.open(p, u"w", encoding=u"utf-8", newline=u"").write(body)
        tg, fr = look(p, lines, idx)
        ok[want] = (want in tg) if want != u"C" else (want in tg and len(fr) >= 1)
        print(P + u"负控・`%s` ⇒ 通道 %s・片段 %d 条・该通道能命中＝%s" % (nm, u"+".join(sorted(tg)) or u"无", len(fr), ok[want]))
    dup = list(lines)
    dup.insert(ln, sent)
    idx2 = build(dup)
    p = os.path.join(d, u"c.py")
    tg, fr = look(p, dup, idx2)
    bad = [s for s in fr if len(line_hits(s, dup)) != 1]
    ok[u"RED"] = len(bad) >= 1
    print(P + u"负控・同一件对**整行复制一次的临时正稿** ⇒ 片段 %d 条・报红 %d 条・红分支走到＝%s" % (len(fr), len(bad), ok[u"RED"]))
    io.open(os.path.join(d, u"_dup_doc.md"), u"w", encoding=u"utf-8", newline=u"").write(u"")
    for f in glob.glob(os.path.join(d, u"*")):
        os.remove(f)
    os.rmdir(d)
    print(P + u"通道可红性＝%s・临时件已清（盘上残留 %d 枚）" % (ok, len(glob.glob(os.path.join(HERE, u"_tmp_selftest_v5", u"*"))) if os.path.isdir(d) else 0))
    return 0 if all(ok.values()) else 1


if __name__ == u"__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument(u"--selftest", action=u"store_true")
    ap.add_argument(u"--wide", action=u"store_true")
    a = ap.parse_args()
    t0 = time.time()
    lines = io.open(DOC, encoding=u"utf-8").read().split(u"\n")
    idx = build(lines)
    print(P + u"正稿＝%s・%d B／md5-8 `%s`／LF %d・滑窗索引 %d 键" % (
        os.path.basename(DOC), os.path.getsize(DOC),
        hashlib.md5(open(DOC, u"rb").read()).hexdigest()[:8], open(DOC, u"rb").read().count(b"\n"), len(idx)))
    if a.selftest:
        sys.exit(selftest(lines, idx))
    f1, b1 = scan(SCOPE_PRIMARY, lines, idx, u"主面（sp46_quality）")
    b2 = 0
    f2 = f1
    if a.wide:
        f2, b2 = scan(SCOPE_WIDE, lines, idx, u"宽面（整个 _tools）")
    print(P + u"SUM・主面＝%d 枚／不符＝%d・宽面＝%d 枚／不符＝%d・耗时 %.1fs・%s" % (
        len(f1), b1, len(f2), b2, time.time() - t0, time.strftime(u"%H:%M:%S", time.localtime())))
    sys.exit(0 if (len(f1) and b1 == 0 and b2 == 0) else 1)
