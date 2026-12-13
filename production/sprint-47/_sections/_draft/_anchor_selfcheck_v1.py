# -*- coding: utf-8 -*-
"""_anchor_selfcheck_v1.py — 主理人侧锚句唯一性自检（⛔ 依赖任何窗的件・⛔ 手抄句表）
出处＝正稿 §60.3／§60.4：我落 §六十 的同一刻把三条在册锚句逐字抄进 :2739，**自己触发了刚立的律**。
        律没有量具＝只是愿望 ⇒ 落这把尺。

口径（全由现读算出・本件内 ⛔ 写死任何一句锚）：
  候选＝**两件量具源码里的字符串常量**（AST 抽取）同时满足
        ①长度 ≥8 ②含 CJK / 全角字符 ≥2（＝"句子"的形状・⛔ 让 `_tools`／`baseline` 这类路径与键名混进来）
        ③不含实际换行／`%`（日志模板串）／`/`／`\\`／已知扩展名（＝不是路径）
        ∩ **在正稿里至少命中 1 行**（＝它确实在引正稿）。
  判定＝每条候选在正稿里的命中行数必须恰＝1・任何一条 ≠1 ⇒ rc＝1。
负控（§60.4 同形・"零不符"＝"零检查"）：
  M＝0 或抽取失败 ⇒ rc＝1（⛔ 记作通过）；`--selftest` 把一条在册锚句的整行**复制**进临时正稿，
  必须报出该锚 2 处命中并 rc＝1 —— 量具能报红，"这趟没报红"才有意义。
用法：python _anchor_selfcheck_v1.py [--ledger <正稿>] [--selftest]
"""
import argparse
import ast
import hashlib
import io
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
DOC = os.path.abspath(os.path.join(HERE, "..", "..", "SPR47_设计实稿_世界尺度换代与真点同轴_v1.md"))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", "..", ".."))
TOOLS = [os.path.join(ROOT, "_tools", "sp46_quality", "r286_slot65_audit_v2.py"),
         os.path.join(ROOT, "_tools", "sp46_quality", "_r286v2_prevprobe", "_s55_anchor_probe_v1.py")]
MIN_LEN = 8
MIN_CJK = 2
EXT = re.compile(r"\.(py|md|json|png|txt|gd|tscn|log)\b")
P = u"ANCHECK|"


def cjk_count(s):
    return sum(1 for c in s if (u"一" <= c <= u"鿿") or (u"＀" <= c <= u"￯"))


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


def evaluate(lines, notes):
    """返回（候选集、不符条数、逐条报告）・候选集的"来源"另记在 notes（⛔ 把"没抽到"混成"全通过"）."""
    cands = []
    for p in TOOLS:
        if not os.path.isfile(p):
            notes.append(u"🔴 量具件查无＝%s" % os.path.basename(p))
            continue
        lits, err = literals(p)
        if err:
            notes.append(u"🔴 %s 解析失败＝%s" % (os.path.basename(p), err))
            continue
        hit = [s for s in lits if any(s in l for l in lines)]
        notes.append(u"%s・字符串常量 %d・在正稿有命中 %d" % (os.path.basename(p), len(lits), len(hit)))
        for s in hit:
            if s not in cands:
                cands.append(s)
    report = []
    bad = 0
    for s in cands:
        hits = [i for i, l in enumerate(lines, 1) if s in l]
        if len(hits) != 1:
            bad += 1
            report.append(u"🔴 命中 %d 处 %s・引句＝`%s`" % (len(hits), hits, s[:44]))
        else:
            report.append(u"  ✔ :%d・`%s`" % (hits[0], s[:44]))
    return cands, bad, report


def run(label, path):
    """跑一遍・返回（候选数 M・不符数 bad）・并打印."""
    raw = open(path, "rb").read()
    lines = raw.decode("utf-8").split("\n")
    print(P + u"%s・源＝%d B・md5-8 %s・LF %d・CR %d"
          % (label, len(raw), hashlib.md5(raw).hexdigest()[:8], raw.count(b"\n"), raw.count(b"\r")))
    notes = []
    cands, bad, report = evaluate(lines, notes)
    for n in notes:
        print(P + u"%s・抽取・%s" % (label, n))
    M = len(cands)
    print(P + u"%s・候选 M＝%d（现读两件量具 ∩ 正稿有命中）・⛔ 本件内无手抄句表" % (label, M))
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
    ap.add_argument("--selftest", action="store_true",
                    help="负控：复制一条在册锚句整行进临时正稿・期望本件报红")
    a = ap.parse_args()
    if not os.path.isfile(a.ledger):
        print(P + u"🔴 正稿盘上查无＝%s・自检无从跑" % a.ledger)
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
    tmp = os.path.join(HERE, u"_anchor_selfcheck_negative_tmp.md")
    io.open(tmp, "w", encoding="utf-8", newline=u"").write(
        u"\n".join(lines + [u"（负控・故意整行重复一条在册锚句）" + src_line]) + u"\n")
    _, nbad = run("负控", tmp)
    os.remove(tmp)
    print(P + u"NEG・复制锚＝`%s`・判定不符＝%d・期望 ≥1・量具失明＝%s"
          % (probe[:30], nbad, str(nbad < 1)))
    print(P + u"NEG・临时件已删＝%s" % str(not os.path.exists(tmp)))
    if nbad < 1:
        return 1
    print(P + u"VERDICT・在册 rc＝%d・负控真报红＝True・**这把尺当场可用**" % rc)
    return rc


if __name__ == "__main__":
    sys.exit(main())
