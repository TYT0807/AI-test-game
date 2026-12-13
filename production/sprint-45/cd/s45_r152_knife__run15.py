#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""r152：补齐三处差异行 + 执行件锚点核实 + 背景刀 d4644eb9→现件 的逐字 diff。"""
import difflib
import hashlib
import os

ROOT = r"D:/Create/Game/test-1"
INB = os.path.join(ROOT, "_tools", "spr42_gemini_inbox")


def md5_8(p):
    b = open(p, "rb").read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(10), b.count(13)


print("=== C1 r151 未打印的三行差异 ===")
a = open(os.path.join(INB, "wf_TK_v4_union_bound_gate_out_v4.txt"), encoding="utf-8").read().split("\n")
b = open(os.path.join(ROOT, "_tmp", "s45_r151_repro_out_v4.txt"), encoding="utf-8").read().split("\n")
for i in (153, 163, 173):
    print("--- :%d" % i)
    print("  在册: %s" % a[i - 1][:230])
    print("  复跑: %s" % b[i - 1][:230])
print("C1| 差异行里**不含任何数字读数**核验：把两文的行号锚全部抹掉（:\\d+ 与 md5-8 十六进制串与件字节数）后是否逐字等＝", end="")
import re


def scrub(s):
    s = re.sub(r":\d+", ":N", s)
    s = re.sub(r"\b[0-9a-f]{8}\b", "H", s)
    s = re.sub(r"\b\d{4,6}\b", "B", s)
    return s


sa = [scrub(x) for x in a]
sb = [scrub(x) for x in b]
print("%s（差异行抹锚后仍不同的行号＝%s）" % (len(sa) == len(sb) and all(x == y for x, y in zip(sa, sb)),
                                            [i + 1 for i in range(min(len(sa), len(sb))) if sa[i] != sb[i]]))

print()
print("=== C2 执行件锚点 :48/:224 现读 ===")
ex = os.path.join(INB, "wf_TK_v4_die_frame_table_v1.py")
print("C2| 执行件身份=%s mtime 现读" % (md5_8(ex),))
el = open(ex, encoding="utf-8").read().split("\n")
for i in (47, 48, 223, 224):
    print("   :%d %s" % (i, el[i - 1][:150]))
for pat in (r"OUT_D\s*=", r"write_atlas\("):
    hits = [(i + 1, l.strip()[:120]) for i, l in enumerate(el) if __import__("re").search(pat, l)]
    print("   grep %r → %s" % (pat, hits))

print()
print("=== C3 背景刀在册基线 vs 现件（逐字 diff） ===")
OLD = os.path.join(ROOT, "production", "sprint-45", "cd", "s45v6_bg_knife_b__run14.py")
NEW = os.path.join(ROOT, "_tools", "s45v6_bg_knife_b.py")
print("C3| 基线=%s 现件=%s" % (md5_8(OLD), md5_8(NEW)))
ol = open(OLD, encoding="utf-8").read().split("\n")
nl = open(NEW, encoding="utf-8").read().split("\n")
d = list(difflib.unified_diff(ol, nl, lineterm="", n=1))
print("C3| diff 块行数=%d・增=%d 删=%d" % (len(d), sum(1 for x in d if x.startswith("+") and not x.startswith("+++")),
                                        sum(1 for x in d if x.startswith("-") and not x.startswith("---"))))
for x in d:
    if x.startswith(("+", "-", "@@")):
        print("   " + x[:190])
print("C3| NOT_A_GATE 命中现件行号=%s" % [i + 1 for i, l in enumerate(nl) if "NOT_A_GATE" in l])
print("C3| 定义面逐字未动核验（10 个关键常量行）：")
keys = ["COEF=", "CORE=", "BOUND=", "ALLOWED=", "DOMAINS=", "LAMP_MASK=", "WEB_MASK=", "STEP=", "RING_R=", "RING_COL=",
        "DOOR_X=", "OPEN="]
for k in keys:
    o = [l.strip() for l in ol if l.strip().startswith(k)]
    n = [l.strip() for l in nl if l.strip().startswith(k)]
    print("   %-12s 基线=%s 现件=%s 等＝%s" % (k, o[:1], n[:1], o == n))
