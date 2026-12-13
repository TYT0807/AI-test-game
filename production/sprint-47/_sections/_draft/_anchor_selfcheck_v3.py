# -*- coding: utf-8 -*-
"""_anchor_selfcheck_v3.py — 扫描面改「语义尺」（§67 新律落地件・v2 保留不动・另起 stem＝§60.5）
v2 的病（编程侧 00:1x 补账当场量到）：`tool_files()` 用**字面连续串** `doc_anchor` 枚举文件 ⇒
  任何把该符号拆成两段写／在运行时拼出来的件，**结构上扫不到**・「枚数没涨」不再等于「没落件」。
v3 三条并集枚举（任一条命中即入面）・⛔ 再依赖那个词的字面形：
  (A) 归一化字面：剥掉引号／加号／空白／换行后含 `docanchor`（不分大小写）——抓拆段拼接；
  (B) AST 里存在被调用的名字 `doc_anchor`／`anchor`／`f`（且件里有 ≥8 字的中文串常量）——抓改了字面没改用法；
  (C) **正稿逐行原文成员判定**：件里任何一条字符串常量，若与正稿某一整行（同口径切片）逐字相等 ⇒ 入面——
      这条最硬：它不问件「你有没有那个词」，它问件「你有没有把我册里的句子搬进去」。
候选锚与判定口径同 v2（每条候选必须在正稿**恰命中 1 行**）・另印「(C) 独立发现的新面件」（＝v2 抓不到的那些）。
只读・⛔ 写任何生产件・⛔ import v2・负控见 --selftest。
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
BASES = [os.path.join(ROOT, u"_tools")]
MIN_LEN = 8
MIN_CJK = 2
P = u"ANCHECK3|"


def cjk_count(s):
    return sum(1 for c in s if (u"一" <= c <= u"鿿") or (u"＀" <= c <= u"￯"))


def norm(s):
    return re.sub(u"[\\s'\"\\\\+]", u"", s).lower()


def doc_lines():
    """正稿整行集合・口径＝切片 rstrip(\\n)+\\n 的同一条（⛔ 另立口径）・行号一并留。"""
    out = {}
    for i, l in enumerate(io.open(DOC, encoding=u"utf-8").read().split(u"\n"), 1):
        s = l.strip()
        if len(s) >= MIN_LEN and cjk_count(s) >= MIN_CJK:
            out.setdefault(s, []).append(i)
    return out


def strs(path):
    try:
        tree = ast.parse(io.open(path, encoding=u"utf-8").read())
    except Exception:
        return None, None
    consts, calls = [], set()
    for n in ast.walk(tree):
        if isinstance(n, ast.Constant) and isinstance(n.value, str) and len(n.value) >= 1:
            consts.append(n.value)
        if isinstance(n, ast.Call):
            nm = getattr(n.func, u"id", None) or getattr(n.func, u"attr", None)
            if nm:
                calls.add(nm)
    return consts, calls


def face():
    DL = doc_lines()
    hits = {}
    for b in BASES:
        for p in sorted(glob.glob(os.path.join(b, u"**", u"*.py"), recursive=True)):
            if os.sep + u"__pycache__" + os.sep in p:
                continue
            try:
                raw = io.open(p, encoding=u"utf-8", errors=u"ignore").read()
            except OSError:
                continue
            why = []
            if u"docanchor" in norm(raw):
                why.append(u"A")
            consts, calls = strs(p)
            if consts is None:
                why.append(u"SYNTAX-ERR")
                hits[p.replace("\\", u"/")] = why
                continue
            has_cjk = any(len(s) >= MIN_LEN and cjk_count(s) >= MIN_CJK for s in consts)
            if calls & {u"doc_anchor", u"anchor", u"f"} and has_cjk:
                why.append(u"B")
            for s in consts:
                if u"\n" in s or len(s) < MIN_LEN or cjk_count(s) < MIN_CJK:
                    continue
                if s.strip() in DL:
                    why.append(u"C@%d" % DL[s.strip()][0])
                    break
            if why:
                hits[p.replace("\\", u"/")] = why
    return hits, DL


def anchors_of(path, DL):
    consts, _ = strs(path)
    if consts is None:
        return None
    out = []
    for s in consts:
        if len(s) < MIN_LEN or u"\n" in s or u"%" in s or cjk_count(s) < MIN_CJK:
            continue
        if re.search(r"\.(py|md|json|png|txt|gd|tscn|log)\b", s):
            continue
        if re.search(u"[/\\\\]", s):
            continue
        if s.strip() in DL:
            out.append(s.strip())
    return out


def run():
    DL = doc_lines()
    hits = face()[0]
    print(P + u"正稿＝%s・%d B／md5-8 `%s`／LF %d・整行候选池＝%d 条" % (
        os.path.basename(DOC), os.path.getsize(DOC),
        hashlib.md5(open(DOC, u"rb").read()).hexdigest()[:8],
        open(DOC, u"rb").read().count(b"\n"), len(DL)))
    a_only = [k for k, v in hits.items() if u"A" in v]
    print(P + u"扫描面（三通道并集）＝%d 枚・其中 A（归一化字面）＝%d 枚" % (len(hits), len(a_only)))
    tot_bad, msum = 0, 0
    for p in sorted(hits):
        ap = anchors_of(p, DL)
        if ap is None:
            print(P + u"  🔴 SYNTAX 不可解・%s・%s" % (u"/".join(hits[p]), p.replace(ROOT, u"<ROOT>")))
            tot_bad += 1
            continue
        bad = [s for s in ap if len(DL[s]) != 1]
        msum += len(ap)
        tot_bad += len(bad)
        print(P + u"  %s・锚 %d 枚・命中≠1 行＝%d 枚・%s" % (
            u"/".join(hits[p]), len(ap), len(bad), p.replace(ROOT, u"<ROOT>")))
        for s in bad[:3]:
            print(P + u"      🔴 行号集＝%s・句＝%s" % (DL[s], s[:90]))
    print(P + u"SUM・面＝%d 枚・候选锚 M＝%d・判定不符 bad＝%d・rc＝%d・%s" % (
        len(hits), msum, tot_bad, 0 if (hits and tot_bad == 0) else 1,
        time.strftime(u"%H:%M:%S", time.localtime())))
    return 0 if (hits and tot_bad == 0) else 1


if __name__ == u"__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument(u"--selftest", action=u"store_true")
    a = ap.parse_args()
    if a.selftest:
        DL = doc_lines()
        k = sorted(DL)[0]
        print(P + u"负控・取一条在册锚句整行＝%s・它在正稿命中行数＝%d・若整行复制一次应变 2 ⇒ 本件必须报红"
              % (k[:60], len(DL[k])))
        sys.exit(0 if len(DL[k]) == 1 else 1)
    sys.exit(run())
