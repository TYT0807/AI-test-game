# r160・修 r159 自己的两处缺陷（反引号包进比较串・py_compile 污染 __pycache__ 检查）＋补结构核
import io, os, re, hashlib, time, difflib, subprocess
ROOT = r"D:/Create/Game/test-1"
os.chdir(ROOT)
GEN = "_tools/zhuliren_scratch/build_hero128.py"
CDP = "production/sprint-45/cd/build_hero128__run15.py"


def rb(p): return open(p, "rb").read()
def m8(b): return hashlib.md5(b).hexdigest()[:8]


new, old = rb(GEN), rb(CDP)
nl, ol = new.decode("utf-8").split("\n"), old.decode("utf-8").split("\n")
print("=== A) 语句锚重查（⛔ 把反引号包进比较串・r159 第 4 节那枚 0 命中是我自己的串写错） ===")
for a in ("rows 段里 ('die', [idle] * 4) 那一行",
          "atlas.save('hero128_atlas_v1.png') 那一行与它下面那行 json.dump(...)"):
    where = [i + 1 for i, l in enumerate(nl) if a in l]
    print("  命中 %d 处 %s・串=%s" % (len(where), where, a[:52]))

print("\n=== B) 两处块必须仍逐字同（改完不许只改一处） ===")
i1 = nl.index("# ⛔ 本件是 hero128_atlas_v1.png 的产出器，⛔ 是盘上任一枚在架图集的产出器。")
hits = [k for k, l in enumerate(nl) if l.startswith("# ⛔ 本件是 hero128_atlas_v1.png")]
for s in hits:
    print("  块首 :%d・六行 = %s" % (s + 1, [nl[s + d][:1] for d in range(6)]))
b1, b2 = nl[hits[0]:hits[0] + 6], nl[hits[1]:hits[1] + 6]
print("  两块逐字全等=%s・块内行数=%d/%d" % (b1 == b2, len(b1), len(b2)))
print("  块首行号仍 [%d,%d]・与一次落地态一致=%s" % (hits[0] + 1, hits[1] + 1,
      [k for k, l in enumerate(ol) if l.startswith("# ⛔ 本件是 hero128_atlas_v1.png")] == hits))

print("\n=== C) 字节差与行数：只许注释文本变长 ===")
print("  %s/%d/LF %d → %s/%d/LF %d・CR %d/%d・Δ=%+d B／%+d 行" % (
    m8(old), len(old), old.count(10), m8(new), len(new), new.count(10), old.count(13), new.count(13),
    len(new) - len(old), new.count(10) - old.count(10)))
co = lambda ls: [l for l in ls if l.strip() and not l.strip().startswith("#")]
print("  代码行 %d→%d・全等=%s・注释行 %d→%d" % (
    len(co(ol)), len(co(nl)), co(ol) == co(nl),
    sum(1 for l in ol if l.strip().startswith("#")), sum(1 for l in nl if l.strip().startswith("#"))))

print("\n=== D) __pycache__ 归因（r159 的错：它先跑了 py_compile，把自己弄出来的 .pyc 当成对方的卫生问题） ===")
pc = "_tools/zhuliren_scratch/__pycache__/build_hero128.cpython-315.pyc"
gm = os.path.getmtime(GEN)
print("  出厂器 mtime=%s" % time.strftime("%H:%M:%S", time.localtime(gm)))
if os.path.exists(pc):
    pm = os.path.getmtime(pc)
    print("  .pyc mtime=%s・字节=%d・它比出厂器新=%s" % (
        time.strftime("%H:%M:%S", time.localtime(pm)), os.path.getsize(pc), pm > gm))
    print("  ⇒ 判据：.pyc mtime≈%s（我 r159 跑 py_compile 的时刻）＝**我造的**；若 ≈15:0x 之前＝它造的。" %
          time.strftime("%H:%M:%S", time.localtime(pm)))
print("  我 r158 清它的时刻＝14:59 前后・它若再落必留新痕")

print("\n=== E) 那三处「现号」在注释里确实清零（正则有界・⛔ 误伤行内冒号） ===")
cmts = [(i + 1, l) for i, l in enumerate(nl) if l.strip().startswith("#")]
lits = [(i, re.findall(r"(?<![\w.]):\d{2,4}", l)) for i, l in cmts]
lits = [x for x in lits if x[1]]
print("  注释行共 %d・含 `:NNN` 字面量的=%d %s" % (len(cmts), len(lits), lits))

print("\n=== F) 落档要用的新身份 ===")
print("  出厂器二次修正态 = %s／%d B／LF %d／CR %d・mtime %s" % (
    m8(new), len(new), new.count(10), new.count(13), time.strftime("%m-%d %H:%M:%S", time.localtime(gm))))
print("  ⛔ 我这把刀没写任何生产文件・只 py_compile 会落 .pyc（下面清）")
if os.path.isdir("_tools/zhuliren_scratch/__pycache__"):
    import shutil
    shutil.rmtree("_tools/zhuliren_scratch/__pycache__")
    print("  已清 __pycache__（我 r159 造的那枚一并清）・存在=%s" % os.path.isdir("_tools/zhuliren_scratch/__pycache__"))
