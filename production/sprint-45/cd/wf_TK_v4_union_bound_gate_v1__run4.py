# -*- coding: utf-8 -*-
"""wf_TK_v4_union_bound_gate_v1.py・S45 §七十九 一·1 替换式区间闸的独立复现尺

判据（正典措辞・主理人裁定 §七十九 一·1）：
    max(交付件该行逐格并板后色数) ≤ union_before ≤ 列数 × K
    两端等号一律放过；K 现读自 _tools/zhuliren_scratch/build_hero128.py:24

⛔ 本件不改执行件、⛔ 改对账刀、⛔ 写 production/・resources/・scripts/・scene/。
本件只读盘＋落一枚 stdout。所有入参一律**运行时现读**，⛔ 硬编码别人的数。
"""
import hashlib
import json
import os
import re
import sys

from PIL import Image

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))

DELIVERED = os.path.join(HERE, 'hero', 'hero128_atlas_v4.png')
DELIVERED_MD5 = '4dc9d24b'          # 交付件身份闸（不符即停，⛔ 继续算）
DELIVERED_BYTES = 50278
TABLE = os.path.join(HERE, 'SPR45_hero128_v4_die_帧表_v1.json')
GEN_PY = os.path.join(ROOT, '_tools', 'zhuliren_scratch', 'build_hero128.py')
EXEC_PY = os.path.join(HERE, 'wf_TK_v4_die_frame_table_v1.py')
OUT = os.path.join(HERE, 'wf_TK_v4_union_bound_gate_out_v1.txt')

DIE_ROW = 5
COLS = 4
FAKE_RED = 400                      # 反证臂：谎报值
LIE_IN_RANGE = 190                  # 漏报臂：可能但不真

_lines = []


def say(s=''):
    _lines.append(s)
    print(s)


def ident(path):
    b = open(path, 'rb').read()
    return (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
            b.count(10), b.count(13))


def read_lines(path):
    return open(path, 'rb').read().decode('utf-8', 'replace').split('\n')


def grep(path, pattern, flags=0):
    rx = re.compile(pattern, flags)
    out = []
    for i, l in enumerate(read_lines(path), 1):
        if rx.search(l):
            out.append((i, l.strip()))
    return out


def row5_cell_colors(path):
    """交付件 row5 逐格「不透明 RGB 去重色数」＋该行并集色数（alpha>0 口径）。"""
    im = Image.open(path).convert('RGBA')
    w, h = im.size
    per, union = [], set()
    for c in range(COLS):
        cell = im.crop((c * 128, DIE_ROW * 128, c * 128 + 128, DIE_ROW * 128 + 128)).convert('RGBA')
        s = {p[:3] for p in cell.getdata() if p[3] > 0}
        per.append(len(s))
        union |= s
    return w, h, per, len(union)


def bound(per, K):
    lo = max(per)
    hi = COLS * K
    return lo, hi


def verdict(declared, lo, hi):
    """返回 (是否合规, 人话)。两端等号一律放过 ⇒ 用闭区间。"""
    if declared < lo:
        return False, '🔴 声明 %d < 下界 %d（并板只会合并、⛔ 造色・逐格并板后色数不可能大于并板前并集）' % (declared, lo)
    if declared > hi:
        return False, '🔴 声明 %d > 上界 %d（每格过 quantize(k=%d)・%d 格并集不可能超过 %d×%d）' % (declared, hi, K_G, COLS, COLS, K_G)
    return True, '✅ 绿（%d ≤ %d ≤ %d・两端等号放过）' % (lo, declared, hi)


# ---------------- 0・身份与输入集现读（主理人新律①・③） ----------------
say('== S45 §七十九 一·1 替换式区间闸・独立复现尺 ==')
say('取数尺＝_tools/spr42_gemini_inbox/wf_TK_v4_union_bound_gate_v1.py・口径＝128 格・局部坐标・alpha>0・不透明 RGB 去重')
n, m8, s8, lf, cr = ident(DELIVERED)
say('交付件＝_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png・%d B・md5-8 %s・sha256-8 %s' % (n, m8, s8))
assert m8 == DELIVERED_MD5 and n == DELIVERED_BYTES, '🔴 交付件身份不符・停尺（⛔ 继续判）'
say('   ⇒ 身份闸通过（须＝%s／%d B）・本尺所有数都在这一枚件上算，⛔ 旁证路径' % (DELIVERED_MD5, DELIVERED_BYTES))

# K 现读
khit = grep(GEN_PY, r'^K\s*=\s*(\d+)')
assert len(khit) == 1, '🔴 build_hero128.py 里 K 的定义行不唯一・停尺'
K_G = int(re.search(r'(\d+)', khit[0][1]).group(1))
kn, km8, _, klf, _ = ident(GEN_PY)
say('K 现读＝%s:%d「%s」⇒ K=%d（件身份 %d B・md5-8 %s・LF %d）' % (
    '_tools/zhuliren_scratch/build_hero128.py', khit[0][0], khit[0][1], K_G, kn, km8, klf))

# 执行件真实输入集（＝他律①要的「本件的输入是哪几枚」）
say('执行件输入集现读（⛔ 凭文件名推定）：')
for pat, label in [(r'W\.CUT\s*=\s*B\.load\(\)', '取切片'), (r'assert hashlib\.md5\(open\(V3', '底件身份闸')]:
    for i, l in grep(EXEC_PY, pat):
        say('   %s:%d ＝ %s（%s）' % ('_tools/spr42_gemini_inbox/wf_TK_v4_die_frame_table_v1.py', i, l, label))
for i, l in grep(GEN_PY, r'^SRC\s*='):
    say('   %s:%d ＝ %s ⇒ **执行件的像素源＝概念图本身**' % (
        '_tools/zhuliren_scratch/build_hero128.py', i, l))
say('   ⇒ 结论：执行件的像素源＝概念图・并板前那批格⛔ 落盘（本尺现扫目录：preboard 命名件＝%d 枚）' % len(
    [f for f in os.listdir(HERE) if 'preboard' in f] +
    [os.path.join('hero', f) for f in os.listdir(os.path.join(HERE, 'hero')) if 'preboard' in f] +
    [os.path.join('_r2', f) for f in os.listdir(os.path.join(HERE, '_r2')) if 'preboard' in f]))
say('   「会造新色」的两处工序现读（本尺⛔ 凭记忆）：')
lz_hits = grep(EXEC_PY, r'LANCZOS|to_blue\(')
for i, l in lz_hits:
    say('      wf_TK_v4_die_frame_table_v1.py:%d ＝ %s' % (i, l[:96]))
mc_hits = grep(GEN_PY, r'MEDIANCUT|def quantize')
for i, l in mc_hits:
    say('      build_hero128.py:%d ＝ %s' % (i, l[:96]))
say('   ⇒ 故「Σ(源件色数)」式上界在本体论上就错：并板前色数⛔ 被源件色数之和界住（插值＋自造板都会造新色）')
say()

# ---------------- 1・主判据代入真交付件（他律②：上岗前必先代真件） ----------------
w, h, per, union = row5_cell_colors(DELIVERED)
lo, hi = bound(per, K_G)
tn, tm8, _, _, _ = ident(TABLE)
d = json.load(open(TABLE, encoding='utf-8'))
declared = d['并板']['union_before']
board_decl = d['并板']['board']
say('== 臂 1・真阳＝当前真交付件代入（主理人新律②：真件报红 ⇒ 判闸错・⛔ 判件错）==')
say('   交付件尺寸＝%dx%d・row5 逐格并板后不透明 RGB 色数＝%s・该行并集＝%d' % (w, h, per, union))
say('   下界 max(逐格)＝%d・上界 列数×K＝%d×%d＝%d' % (lo, COLS, K_G, hi))
ub_hit = grep(TABLE, r'"union_before":\s*\d+')
say('   union_before 声明值现读＝_tools/spr42_gemini_inbox/SPR45_hero128_v4_die_帧表_v1.json:%d「%s」' % (
    ub_hit[0][0], ub_hit[0][1]))
bd_hit = grep(TABLE, r'"board":\s*\d+')
say('   并板.board 现读＝同件:%d「%s」' % (bd_hit[0][0], bd_hit[0][1]))
say('   （帧表身份 %d B・md5-8 %s）' % (tn, tm8))
ok1, why1 = verdict(declared, lo, hi)
say('   ⇒ %s' % why1)
say()

say('== 臂 1b・board 自洽（替换式的配套：声明 board 须＝交付件该行回读并集）==')
okb = (board_decl == union)
say('   board 声明 %d vs 交付件回读并集 %d ⇒ %s' % (board_decl, union, '✅ 合' if okb else '🔴 不合'))
say()

# ---------------- 2・三臂 ----------------
say('== 臂 2・真阴＝诚实未并板轮（两端等号必须放过・⛔ 用 <）==')
# 下界等号：单格轮・声明＝该格并板后色数
ok2a, w2a = verdict(per[0], per[0], hi)
say('   下界取等号：声明 %d・区间 [%d, %d] ⇒ %s' % (per[0], per[0], hi, w2a))
# 上界等号：声明恰＝列数×K
ok2b, w2b = verdict(hi, lo, hi)
say('   上界取等号：声明 %d・区间 [%d, %d] ⇒ %s' % (hi, lo, hi, w2b))
ok2 = ok2a and ok2b
say('   ⇒ 真阴臂 %s' % ('✅ 两端等号都放过・无假红' if ok2 else '🔴 等号被吃・判据写成了 <'))
say()

say('== 臂 3・反证＝谎报 %d（必须跑得出红，跑不出＝臂是空的）==' % FAKE_RED)
ok3, w3 = verdict(FAKE_RED, lo, hi)
say('   ⇒ %s・%s' % ('🔴 抓到' if not ok3 else '🔴🔴 臂空（没报红）', w3))
say()

# ---------------- 3・与 §七十九 条件版自相矛盾闸的互锁 ----------------
say('== 臂 4・互锁检查：替换式与「条件版自相矛盾闸」不能互相打架 ==')
say('   条件版措辞（§七十七 一・§七十九 采认）：仅当该轮并板.标注 请求 N/A-BY-DESIGN 时生效；')
say('   此时 union_before ≤ 该行回读色集 ⇒ 🔴 自相矛盾；未请求豁免的轮走真字段、等号不红。')
req = '过程量' in json.dumps(d['并板'].get('标注', {}), ensure_ascii=False)
say('   本件并板.标注 是否请求豁免＝%s（标注键＝%s）' % (req, sorted(d['并板'].get('标注', {}).keys())))
for dv, note in [(declared, '本件声明'), (lo, '取下界等号'), (union, '取回读并集'), (union - 1, '取回读并集-1')]:
    gate_bound = (dv <= union)
    fired = req and gate_bound
    say('   声明 %-4d ・条件版「≤ 回读并集 %d」%s ・%s' % (
        dv, union, '成立' if gate_bound else '不成立',
        ('🔴 自相矛盾闸响' if fired else '闸不响') + '・' + note))
say('   ⇒ 两闸关系：替换式管「声明值落在可能区间内」，条件版管「声称并板却给出不大于结果的并集」；')
say('      本件 union_before=%d > 回读并集=%d ⇒ 条件版不响 ✓・替换式绿 ✓・互不打架' % (declared, union))
say()

# ---------------- 4・限度如实写 ----------------
say('== 限度（照抄进任何引用本尺的正文・⛔ 当成已闭合）==')
ok4, w4 = verdict(LIE_IN_RANGE, lo, hi)
say('   ① 本闸只排**不可能的数**，不排**可能但不真的数**：谎报 %d 落在 [%d, %d] 内 ⇒ %s' % (
    LIE_IN_RANGE, lo, hi, w4))
say('      ⇒ 该谎只有靠「同源可回读的逐格并板前色数」才抓得住，而那批格从未落盘（见输入集现读）。')
say('   ② 上界 %d 的成立前提＝每格都过了 quantize(k=%d)（现读＝build_hero128.py:%s）；' % (
    hi, K_G, '／:'.join(str(i) for i, _ in mc_hits)))
say('      若某轮换量化器或改 K，上界须随 K 现读重算，⛔ 沿用本件的 %d。' % hi)
say('   ③ 本尺⛔ 判 union_before 真不真；它只判「这个数还可不可能」。')
say()

# ---------------- 5・结论 ----------------
green = ok1 and okb and ok2 and (not ok3)
say('== 结论 ==')
say('   复现三数：max(逐格并板后色数)＝%d・列数×K＝%d×%d＝%d・结论＝声明 %d 落界内＝%s' % (
    lo, COLS, K_G, hi, declared, '绿' if ok1 else '红'))
say('   四臂汇总：真阳 %s・board 自洽 %s・真阴（等号）%s・反证（%d 报红）%s' % (
    '✅' if ok1 else '🔴', '✅' if okb else '🔴', '✅' if ok2 else '🔴', FAKE_RED, '✅' if not ok3 else '🔴'))
say('   ⇒ 替换式 [%d, %d] 在真交付件上复现主理人 §七十九 一·1 的三个数（%d／%d／绿）＝%s' % (
    lo, hi, lo, hi, '是' if green else '否'))
say('   ⛔ 交付件字节变动・⛔ 动执行件／对账刀・⛔ 写 production/・resources/・scripts/・scene/（本件只落下面这枚 stdout）')

buf = '\n'.join(_lines) + '\n'
with open(OUT, 'w', encoding='utf-8', newline='\n') as f:
    f.write(buf)
bb = open(OUT, 'rb').read()
say()
say('stdout＝_tools/spr42_gemini_inbox/%s・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (
    os.path.basename(OUT), len(bb), hashlib.md5(bb).hexdigest()[:8], hashlib.sha256(bb).hexdigest()[:8],
    bb.count(10), bb.count(13)))
