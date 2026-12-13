# r159・二次修正点单的独立核验刀（⛔ 采信编程侧自报数・全部现读现算）
import io, os, re, hashlib, subprocess, difflib
ROOT = r"D:/Create/Game/test-1"
os.chdir(ROOT)
GEN = "_tools/zhuliren_scratch/build_hero128.py"
CDPRE = "production/sprint-45/cd/build_hero128__run15.py"


def rb(p): return open(p, "rb").read()
def m8(b): return hashlib.md5(b).hexdigest()[:8]


new = rb(GEN)
old = rb(CDPRE)
nl = new.decode("utf-8").split("\n")
ol = old.decode("utf-8").split("\n")
print("=== 0 身份 ===")
print("  在册 __run15（注释一次落地态）%s／%d B／LF %d／CR %d" % (m8(old), len(old), old.count(10), old.count(13)))
print("  盘上现态                       %s／%d B／LF %d／CR %d" % (m8(new), len(new), new.count(10), new.count(13)))
print("  已改=%s（若 False＝它还没落，本刀什么都别判）" % (m8(new) != m8(old)))

print("\n=== 1 代码面必须逐字未动（只许注释文本变） ===")
def codeline(s):
    s = s.strip()
    return bool(s) and not s.startswith("#")
cn = [l for l in nl if codeline(l)]
co = [l for l in ol if codeline(l)]
print("  非注释代码行 旧 %d／新 %d・集合全等=%s" % (len(co), len(cn), cn == co))
stripped_new = [l.strip() for l in nl if codeline(l)]
stripped_old = [l.strip() for l in ol if codeline(l)]
print("  逐行（含缩进）全等=%s" % (stripped_new == stripped_old))

print("\n=== 2 difflib：改动必须只落在注释行 ===")
diff = list(difflib.unified_diff(ol, nl, lineterm="", n=0))
hunks = [d for d in diff if d.startswith("@@")]
print("  hunk 数=%d・+ 行=%d／- 行=%d" % (len(hunks),
      sum(1 for d in diff if d.startswith("+") and not d.startswith("+++")),
      sum(1 for d in diff if d.startswith("-") and not d.startswith("---"))))
bad = []
for d in diff:
    if d[:1] in "+-" and not d.startswith("++" + " +"[:0] + "-") and not d.startswith("---") and not d.startswith("+++"):
        if codeline(d[1:]): bad.append(d)
print("  🔴 其中落在**代码行**上的改动=%d 条" % len(bad))
for d in bad[:6]: print("     ", d[:120])
for d in diff:
    if d.startswith(("+", "-")) and not d.startswith(("++", "--")):
        print("   %s %s" % (d[0], d[1:].strip()[:150]))

print("\n=== 3 行号字面量必须清零（我点单的核心） ===")
for pat in (r":175", r":184", r":185", r":\d{3}", r":\d{2,3}\b"):
    hits = [(i + 1, l.strip()) for i, l in enumerate(nl) if re.search(pat, l)]
    print("  %-12s 命中 %d 处：%s" % (pat, len(hits), [h[1][:70] for h in hits[:4]]))

print("\n=== 4 我点单给的语句锚必须逐字在盘 ===")
for anchor in ("`rows` 段里 `('die', [idle] * 4)` 那一行",
               "atlas.save('hero128_atlas_v1.png')",
               "json.dump("):
    print("  %-46s 命中 %d 行" % (anchor[:44], sum(1 for l in nl if anchor in l)))

print("\n=== 5 六行注释块仍在两处（内容随改动变，只比结构） ===")
blk = [i for i, l in enumerate(nl) if "本件是 hero128_atlas_v1.png 的产出器" in l]
print("  块首命中行=%s・注释总行数=%d" % ([i + 1 for i in blk], sum(1 for l in nl if l.strip().startswith("#"))))
print("  声明段现号：rows=[ 在 :%s・die 行在 :%s・save 在 :%s・dump 在 :%s" % (
    [i + 1 for i, l in enumerate(nl) if re.match(r"\s*rows\s*=\s*\[", l)],
    [i + 1 for i, l in enumerate(nl) if "('die'" in l],
    [i + 1 for i, l in enumerate(nl) if "atlas.save(" in l and not l.strip().startswith("#")],
    [i + 1 for i, l in enumerate(nl) if "json.dump(" in l and not l.strip().startswith("#")]))

print("\n=== 6 自证 + 卫生 + 冻结面 ===")
r = subprocess.run("python -m py_compile %s" % GEN, shell=True, capture_output=True, text=True)
print("  py_compile rc=%d・%s" % (r.returncode, (r.stderr or "").strip()[:160]))
pc = "_tools/zhuliren_scratch/__pycache__"
print("  __pycache__ 又长出来了=%s：%s" % (os.path.isdir(pc), os.listdir(pc) if os.path.isdir(pc) else "-"))
print("  我那次给 __doc__ / 首行未破=%s" % (nl[0][:60],))
q = subprocess.run("md5sum -c production/sprint-21/SPR21-FROZEN.md5", shell=True, capture_output=True, text=True)
print("  冻结对账 rc=%d・OK=%d・FAILED=%d・表 %s" % (q.returncode,
      sum(1 for l in q.stdout.split("\n") if l.endswith(": OK")),
      sum(1 for l in q.stdout.split("\n") if "FAILED" in l), m8(rb("production/sprint-21/SPR21-FROZEN.md5"))))
print("  ⛔ 本刀没动任何文件")
