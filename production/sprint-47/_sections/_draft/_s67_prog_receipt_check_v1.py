# -*- coding: utf-8 -*-
"""_s67_prog_receipt_check_v1.py — 我侧独立核编程侧 §六十三 落地回执（⛔ import 它任何件・只读）
核：① 刀体未动 ② 回执点名的每一枚落盘件身份逐枚现读 ③ 扫描面「含该词 .py」枚数我用自己尺复现
    ④ §三那条 post_assert 双行不一致・我直接从刀体源码坐实（grep 原文＋现算 None 语义）
"""
import hashlib
import io
import os
import re
import time

ROOT = u"D:/Create/Game/test-1/_tools/sp46_quality"
PP = os.path.join(ROOT, u"_r286v2_prevprobe")
W = u"S67|"


def ident(p):
    if not os.path.isfile(p):
        return W + u"  查无＝%s" % p
    b = open(p, "rb").read()
    t = b.decode("utf-8", "replace")
    return W + u"  `%s`＝%d B／md5-8 `%s`／sha256-8 `%s`／LF %d／CR %d／%s" % (
        os.path.basename(p), len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
        t.count(u"\n"), b.count(b"\r"), time.strftime("%H:%M:%S", time.localtime(os.path.getmtime(p))))


NAMED = [
    os.path.join(ROOT, u"r286_slot65_audit_v2.py"),
    os.path.join(PP, u"_s63_postgate_probe_v1.py"),
    os.path.join(PP, u"_s63_postgate_probe_v1__2349.log"),
    os.path.join(PP, u"_s63_make_probe_v3.py"),
    os.path.join(PP, u"_s55_anchor_probe_v3.py"),
    os.path.join(PP, u"_s55_anchor_probe_v3__2354.log"),
    os.path.join(PP, u"_s63_pairdiff_v1.py"),
    os.path.join(PP, u"_s63_pairdiff_v1__2355.log"),
    os.path.join(PP, u"_s63_recon_landing_v1.py"),
    os.path.join(PP, u"_s63_recon_landing_v2.py"),
    os.path.join(PP, u"_s63_recon_landing_v2__2358.log"),
    os.path.join(PP, u"_s64_phantom_and_provenance_v1.py"),
    os.path.join(PP, u"_s64_phantom_and_provenance_v1__0008.log"),
    os.path.join(PP, u"_s55_anchor_probe_v1__recon-edd9438.py"),
]
print(W + u"① 回执点名件逐枚现读（%d 枚）：" % len(NAMED))
for p in NAMED:
    print(ident(p))

print(W + u"② prevprobe 目录内 __gen1- ／ __recon- 全部（现扫）・逐枚文件名 md5 ⇄ 自身 md5 是否自证：")
gen, rec = [], []
for nm in sorted(os.listdir(PP)):
    if u"__gen1-" in nm or u"__recon-" in nm:
        (gen if u"__gen1-" in nm else rec).append(nm)
for grp, tag in ((gen, u"gen1"), (rec, u"recon")):
    for nm in grp:
        p = os.path.join(PP, nm)
        m = re.search(r"__(?:gen1|recon)-([0-9a-f]{8})\.py$", nm)
        own = hashlib.md5(open(p, "rb").read()).hexdigest()[:8]
        b = open(p, "rb").read()
        print(W + u"  %s・`%s`／%d B／LF %d／CR %d・文件名 md5＝%s・自身＝%s・自证相等＝%s" % (
            tag, nm, len(b), b.decode("utf-8", "replace").count(u"\n"), b.count(b"\r"),
            m.group(1) if m else u"?", own, (m.group(1) == own) if m else u"?"))

print(W + u"③ 扫描面：目录树内含连续形 `doc_anchor` 的 .py 枚数（我独立数・scope 见下）")
scopes = [ROOT, PP]
word = u"doc_anchor"
hits = {}
for base in scopes:
    for dp, dn, fn in os.walk(base):
        dn[:] = [d for d in dn if d not in (u"__pycache__", u".git")]
        for f in fn:
            if not f.endswith(u".py"):
                continue
            p = os.path.join(dp, f)
            try:
                t = io.open(p, encoding="utf-8", errors="replace").read()
            except OSError:
                continue
            if word in t:
                hits[p.replace("\\", "/")] = t.count(word)
for sp in sorted(hits):
    print(W + u"  命中 %2d 次・%s" % (hits[sp], sp.replace(ROOT.replace("/", os.sep), u"<ROOT>")))
print(W + u"  合计枚数＝%d・总命中＝%d" % (len(hits), sum(hits.values())))
print(W + u"  另数「拆段形」（doc_ + anchor 分写）＝")
for p in sorted(hits):
    pass
split_hits = []
for dp, dn, fn in os.walk(ROOT):
    dn[:] = [d for d in dn if d not in (u"__pycache__", u".git")]
    for f in fn:
        if not f.endswith(u".py"):
            continue
        p = os.path.join(dp, f)
        t = io.open(p, encoding="utf-8", errors="replace").read()
        if word not in t and (u"anchor" in t) and (u"doc_" in t):
            split_hits.append((p.replace("\\", "/"), len(re.findall(r"doc_['\"]?\s*\+?\s*['\"]?anchor", t))))
for p, c in sorted(split_hits):
    print(W + u"  可疑拆段 %d・%s" % (c, p))

print(W + u"④ 刀体 post_assert 双行不一致・原文坐实（现 grep・⛔ 用回执行号）：")
kn = os.path.join(ROOT, u"r286_slot65_audit_v2.py")
lines = io.open(kn, encoding="utf-8", errors="replace").read().split(u"\n")
pat = re.compile(u"未变|从未被测|changed|pre\\.get|POST")
shown = [i for i, l in enumerate(lines, 1) if re.search(u"未变＝|从未被测|changed\\b", l)]
for i in shown:
    print(W + u"  :%d| %s" % (i, lines[i - 1].strip()[:190]))

print(W + u"⑤ None⇄None 语义我现算（不跑刀、纯算式复现）：")
now, pre = {u"a": u"x", u"b": None, u"c": u"y"}, {u"a": u"x", u"c": u"y"}
changed = [p for p in now if now[p] != pre.get(p)]
print(W + u"  now 键 %d・changed 按回执口径＝%d・未变按 len(now)-len(changed)＝%d" % (len(now), len(changed), len(now) - len(changed)))
print(W + u"  其中 b 在 now 为 None、pre 无此键＝pre.get 也 None・None!=None＝%s ⇒ b %s 计入「未变」"
      % (None != None, u"被" if None != None is False else u"未被"))

print(W + u"⑥ 回执 §六 名的三枚『未落盘』现扫（*precheck_v1__run42*／*make_probe_v3*.log／*recon_landing_v1*.log）：")
pats = [u"precheck_v1__run42", u"make_probe_v3", u"recon_landing_v1"]
for pat_ in pats:
    found = []
    for dp, dn, fn in os.walk(ROOT):
        dn[:] = [d for d in dn if d not in (u"__pycache__", u".git")]
        for f in fn:
            if pat_ in f and (u".log" in f or u"run42" in f):
                found.append(os.path.join(dp, f).replace("\\", "/"))
    print(W + u"  `%s` ⇒ %d 枚%s" % (pat_, len(found), u"・" + u"／".join(os.path.basename(x) for x in found) if found else u"（查无）"))
print(W + u"done rc＝%d" % 0)
