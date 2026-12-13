# -*- coding: utf-8 -*-
"""_anchor_selfcheck_v2.py — 主理人侧锚句唯一性自检（v2・另起 stem・⛔ 覆盖 v1）
v1（`aff02c69`）留在盘上不删＝史账（我自己 23:0x 给编程侧立的那条：改版即另起 stem）。

v2 比 v1 只多一件事，但那是 §61.3-① 那个病的根治：
  v1 把两件量具的**路径写死** ⇒ 编程侧一改 stem（他们已改出 `_s55_anchor_probe_v2.py`・23:07）**我就静默失覆盖**，
      而"没抽到"长得跟"全通过"一模一样——正是我 v1 漏抽第三条锚的同一个形状，只是搬到文件层。
  v2 **自己现扫** `_tools/sp46_quality/**/*.py` 里**文本含 `doc_anchor` 的件**（＝真把锚当东西用的那些件）・
      件数与清单每趟印出来・**⛔ 我列名单**。
判定口径与 v1 相同：候选＝AST 摘字符串常量（len ≥8・CJK／全角 ≥2・⛔ 换行／%／路径／扩展名）∩ 正稿命中 ≥1・
每条必须**恰命中 1 行**・任何一条 ≠1 ⇒ rc＝1・**M＝0 ⇒ rc＝1（⛔ 记作通过）**。
负控 `--selftest`：把一条在册锚句整行复制进临时正稿・必须报红（否则本件自己失明 ⇒ rc＝1）・临时件即删。
"""
import argparse
import ast
import glob
import hashlib
import io
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DOC = os.path.abspath(os.path.join(HERE, "..", "..", "SPR47_设计实稿_世界尺度换代与真点同轴_v1.md"))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
BASE = os.path.join(ROOT, "_tools", "sp46_quality")
TOKEN = u"doc_anchor"
MIN_LEN = 8
MIN_CJK = 2
EXT = re.compile(r"\.(py|md|json|png|txt|gd|tscn|log)\b")
P = u"ANCHECK2|"


def cjk_count(s):
    return sum(1 for c in s if (u"一" <= c <= u"鿿") or (u"＀" <= c <= u"￯"))


def tool_files():
    """现扫：⛔ 手写清单・⛔ 认 stem."""
    out = []
    for p in sorted(glob.glob(os.path.join(BASE, "**", "*.py"), recursive=True)):
        try:
            if TOKEN in io.open(p, encoding="utf-8", errors="ignore").read():
                out.append(p)
        except Exception:
            continue
    return out


def literals(path):
    out = []
    try:
        tree = ast.parse(io.open(path, encoding="utf-8").read())
    except Exception as e:
        return None, repr(e)
    for n in ast.walk(tree):
        if isinstance(n, ast.Constant) and isinstance(n.value, str):
            s = n.value
            if len(s) < MIN_LEN or "\n" in s or "%" in s:
                continue
            if cjk_count(s) < MIN_CJK or "/" in s or "\\" in s or EXT.search(s):
                continue
            if s not in out:
                out.append(s)
    return out, None


def callsites(path):
    """🔴 v2 并入的一条（编程侧 `_s60_anchor_precheck_v2.py` :11 抓到・我采纳）：
    **刀体调用点上的引句无条件入选**・即便正稿 0 命中也要报——被"∩ 命中 ≥1"捞掉＝把「锚已失效」读成「没这条锚」."""
    out = []
    try:
        tree = ast.parse(io.open(path, encoding="utf-8").read())
    except Exception:
        return out
    for n in ast.walk(tree):
        if isinstance(n, ast.Call):
            nm = getattr(n.func, "id", None) or getattr(n.func, "attr", None)
            if nm in (u"doc_anchor", u"f"):
                for arg in n.args:
                    if isinstance(arg, ast.Constant) and isinstance(arg.value, str):
                        if arg.value not in out:
                            out.append(arg.value)
    return out


def evaluate(lines, notes):
    cands, forced = [], []
    for p in tool_files():
        lits, err = literals(p)
        rel = os.path.relpath(p, ROOT).replace(os.sep, u"/")
        if err:
            notes.append(u"🔴 解析失败＝%s・%s" % (rel, err))
            continue
        cs = callsites(p)
        for s in cs:
            if s not in forced:
                forced.append(s)
        hit = [s for s in lits if any(s in l for l in lines)]
        if hit:
            notes.append(u"%s・常量 %d・调用点 %d・在正稿有命中 %d" % (rel, len(lits), len(cs), len(hit)))
        for s in hit:
            if s not in cands:
                cands.append(s)
    for s in forced:
        if s not in cands:
            cands.append(s)
    report, bad = [], 0
    for s in cands:
        hits = [i for i, l in enumerate(lines, 1) if s in l]
        tag = u"调用点" if s in forced else u"常量"
        if len(hits) != 1:
            bad += 1
            state = u"🔴 **锚已失效（正稿 0 命中）**" if not hits else u"🔴 命中 %d 处" % len(hits)
            report.append(u"%s・[%s] %s・引句＝`%s`" % (state, tag, hits, s[:44]))
        else:
            report.append(u"  ✔ :%d・[%s]・`%s`" % (hits[0], tag, s[:44]))
    return cands, bad, report


def run(label, path):
    raw = open(path, "rb").read()
    lines = raw.decode("utf-8").split("\n")
    print(P + u"%s・源＝%d B／md5-8 %s／LF %d／CR %d"
          % (label, len(raw), hashlib.md5(raw).hexdigest()[:8], raw.count(b"\n"), raw.count(b"\r")))
    notes = []
    cands, bad, report = evaluate(lines, notes)
    for n in notes:
        print(P + u"%s・抽取・%s" % (label, n))
    M = len(cands)
    print(P + u"%s・候选 M＝%d・⛔ 本件内无手抄句表・⛔ 手写件清单（现扫含 `%s` 的 .py）" % (label, M, TOKEN))
    if M == 0:
        print(P + u"%s・🔴 **候选为 0**＝抽取失效・**⛔ 记作通过**（§60.4 同形）" % label)
        return M, -1
    for r in report:
        print(P + u"%s・%s" % (label, r))
    print(P + u"%s・SUM・候选 M＝%d・判定不符＝%d・唯一命中＝%d・rc＝%d"
          % (label, M, bad, M - bad, 1 if bad else 0))
    return M, bad


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ledger", default=DOC)
    ap.add_argument("--selftest", action="store_true")
    a = ap.parse_args()
    if not os.path.isfile(a.ledger):
        print(P + u"🔴 正稿盘上查无＝%s" % a.ledger)
        return 1
    tf = tool_files()
    print(P + u"扫描・`sp46_quality/**/*.py` 里含 `%s` 的件＝**%d 枚**（其中在盘正主・其余为归档快照／prevprobe）"
          % (TOKEN, len(tf)))
    if not tf:
        print(P + u"🔴 **一件都没扫到**＝口径失效・⛔ 记作通过")
        return 1
    M, bad = run("在册", a.ledger)
    rc = 1 if (bad != 0) else 0
    if not a.selftest:
        return rc
    lines = io.open(a.ledger, encoding="utf-8").read().split("\n")
    notes = []
    cands, _, _ = evaluate(lines, notes)
    if not cands:
        print(P + u"NEG・🔴 无候选可复制・负控无从跑・rc＝1")
        return 1
    probe = cands[0]
    src_line = [l for l in lines if probe in l][0]
    tmp = os.path.join(HERE, u"_anchor_selfcheck_v2_negative_tmp.md")
    io.open(tmp, "w", encoding="utf-8", newline=u"").write(
        u"\n".join(lines + [u"（负控・故意整行重复一条在册锚句）" + src_line]) + u"\n")
    _, nbad = run("负控", tmp)
    os.remove(tmp)
    print(P + u"NEG・复制锚＝`%s`・判定不符＝%d・期望 ≥1・量具失明＝%s"
          % (probe[:30], nbad, str(nbad < 1)))
    print(P + u"NEG・临时件已删＝%s" % str(not os.path.exists(tmp)))
    if nbad < 1:
        return 1
    print(P + u"VERDICT・在册 rc＝%d・负控真报红＝True・**v2 上岗合格**" % rc)
    return rc


if __name__ == "__main__":
    sys.exit(main())
