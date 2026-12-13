# -*- coding: utf-8 -*-
"""wf_TK_v4_union_bound_gate_v2.py・S45 §八十三 五 的改尺件（取代 v1・⛔ 原地改 v1）

为什么另立 v2 而不是原地改 v1：
  v1 已升格入受控目录 `production/sprint-45/cd/wf_TK_v4_union_bound_gate_v1__run4.py`（存活记录律・旧行不抹）。
  同名原地改会让「哪一趟的件」在盘上歧义 ⇒ 本件另立名，升格后缀按主理人 §八十三 三＝`__run7`。

本件落实 §八十三 五 的五件（⛔ 加件、⛔ 造 preboard）：
  1) defect 1：每一处读数自带 `y0・row 基序・格 box` 三元声明，⛔ 裸写「row5」
  2) defect 2：一趟只写**一枚**正源 stdout；R2 改为「同路径连跑两次・上一次落盘件 md5 打进本次 stdout」
  3) **43** 入固定臂（连同 44／256／257／400／190／声明值一起常驻，⛔ 每次手跑）
  4) ③ 条件版自相矛盾闸 **先于** ④ 替换式区间闸上岗（③＝④ 的 🔴 硬前置・§八十三 二）
  5) 每个数标注「来自哪件・哪次现读・哪一格」；界／阈值类判据上岗前先代真件（真件报红＝判闸错・⛔ 判件错）

⛔ 改执行件／对账刀・⛔ 写 production/・resources/・scripts/・scene/・⛔ git・⛔ 出图 API・⛔ 动 D:/大纲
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
DELIVERED_MD5 = '4dc9d24b'
DELIVERED_BYTES = 50278
TABLE = os.path.join(HERE, 'SPR45_hero128_v4_die_帧表_v1.json')
GEN_PY = os.path.join(ROOT, '_tools', 'zhuliren_scratch', 'build_hero128.py')
EXEC_PY = os.path.join(HERE, 'wf_TK_v4_die_frame_table_v1.py')
OUT = os.path.join(HERE, 'wf_TK_v4_union_bound_gate_out_v2.txt')   # 唯一正源・⛔ 第二枚

DIE_ROW = 5                 # 0 基行号
COLS = 4
CELL = 128
ALPHA_RULE = 'alpha>0'
COLOR_RULE = '不透明 RGB 去重（RGB 三元组・⛔ 含 alpha）'

# 固定臂（主理人 §八十三 五·2 把 43 入册；其余为既有臂・常驻）
ARM_DECL = 192              # 本件声明值（运行时被 JSON 现读值覆盖，此处仅作期望对照）
ARM_LO_M1 = 43              # 下界-1 ⇒ 必红
ARM_LO_EQ = 44              # 下界等号 ⇒ 必绿
ARM_HI_EQ = 256             # 上界等号 ⇒ 必绿
ARM_HI_P1 = 257             # 上界+1 ⇒ 必红
ARM_LIE = 400               # 大谎 ⇒ 必红
ARM_LEAK = 190              # 可能但不真 ⇒ 绿（限度披露）

_lines = []


def say(s=''):
    _lines.append(s)


def ident(path):
    b = open(path, 'rb').read()
    return (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
            b.count(10), b.count(13))


def read_lines(path):
    return open(path, 'rb').read().decode('utf-8', 'replace').split('\n')


def grep(path, pattern):
    rx = re.compile(pattern)
    return [(i, l.strip()) for i, l in enumerate(read_lines(path), 1) if rx.search(l)]


def band_decl(row):
    """defect 1 修复：任何读数前先声明 y0／基序／格 box（三元组），⛔ 裸写行号。"""
    y0 = row * CELL
    boxes = ['(%d,%d,%d,%d)' % (c * CELL, y0, c * CELL + CELL - 1, y0 + CELL - 1) for c in range(COLS)]
    return ('y0＝%d・row 基序＝0 基（0 基第 %d 行・1 基读法会落到 y0＝%d，⛔ 混）'
            '・格 box＝%s・c∈{%s}・口径＝%s／%s' % (
                y0, row, (row - 1) * CELL, ' '.join(boxes), ','.join(str(c) for c in range(COLS)),
                ALPHA_RULE, COLOR_RULE))


def row_colors(path, row):
    im = Image.open(path).convert('RGBA')
    per, union = [], set()
    for c in range(COLS):
        cell = im.crop((c * CELL, row * CELL, c * CELL + CELL, row * CELL + CELL)).convert('RGBA')
        s = {p[:3] for p in cell.getdata() if p[3] > 0}
        per.append(len(s))
        union |= s
    return im.size, per, len(union)


def bound_gate(v, lo, hi, K):
    """④ 替换式区间闸（两端等号一律放过＝闭区间）。"""
    if v < lo:
        return False, '🔴 声明 %d < 下界 %d（并板只合并不造色・逐格并板后色数不可能大于并板前并集）' % (v, lo)
    if v > hi:
        return False, '🔴 声明 %d > 上界 %d（每格过 quantize(k=%d)・%d 格并集不可能超过 %d×%d）' % (v, hi, K, COLS, COLS, K)
    return True, '✅ 绿（%d ≤ %d ≤ %d・两端等号放过）' % (lo, v, hi)


def contradiction_gate(requested, declared, readback_union):
    """③ 条件版自相矛盾闸（§八十二 四・§八十三 一）。仅在**请求豁免**时生效。"""
    if not requested:
        return None, '闸不生效（该轮未请求豁免 ⇒ 两键走真字段对账・等号不红）'
    if declared <= readback_union:
        return False, ('🔴 自相矛盾：既声称并了板（请求豁免），声明并集 %d 却不大于并板结果 %d'
                       '（声称合并却给不出比结果更大的并集＝不可能）' % (declared, readback_union))
    return True, '✅ 闸不响（请求豁免 ∧ 声明 %d > 回读并集 %d ⇒ 与数自洽）' % (declared, readback_union)


def build(prev_md5, prev_bytes, det=None):
    _lines[:] = []
    say('== S45 §八十三 五・改尺件 v2（defect 1＋2／43 固定臂／③ 先于 ④）==')
    say('取数尺＝_tools/spr42_gemini_inbox/wf_TK_v4_union_bound_gate_v2.py・⛔ 动 v1（v1 已升格 cd／__run4 存活记录）')
    say('口径＝128 格・局部坐标・%s・%s' % (ALPHA_RULE, COLOR_RULE))
    say()

    # ---- 0・身份与输入集（律①：立判据前先 grep 输入常量・四元组） ----
    n, m8, s8, lf, cr = ident(DELIVERED)
    say('【0・身份闸】交付件＝_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (n, m8, s8, lf, cr))
    assert m8 == DELIVERED_MD5 and n == DELIVERED_BYTES, '🔴 交付件身份不符・停尺（⛔ 继续判）'
    say('   ⇒ 身份闸通过（须＝%s／%d B）・本尺所有数都在这一枚件上算・⛔ 旁证路径' % (DELIVERED_MD5, DELIVERED_BYTES))

    khit = grep(GEN_PY, r'^K\s*=\s*(\d+)')
    assert len(khit) == 1, '🔴 build_hero128.py 里 K 定义行不唯一・停尺'
    K = int(re.search(r'(\d+)', khit[0][1]).group(1))
    kn, km8, _, klf, _ = ident(GEN_PY)
    say('   K 现读＝_tools/zhuliren_scratch/build_hero128.py:%d「%s」⇒ K=%d（件身份 %d B・md5-8 %s・LF %d・CR 0・本回合现读）' % (khit[0][0], khit[0][1], K, kn, km8, klf))

    say('【0b・输入集现读】执行件像素源（⛔ 凭文件名推定）：')
    for i, l in grep(EXEC_PY, r'W\.CUT\s*=\s*B\.load\(\)|assert hashlib\.md5\(open\(V3'):
        say('   _tools/spr42_gemini_inbox/wf_TK_v4_die_frame_table_v1.py:%d ＝ %s' % (i, l[:104]))
    for i, l in grep(GEN_PY, r'^SRC\s*='):
        say('   _tools/zhuliren_scratch/build_hero128.py:%d ＝ %s ⇒ **执行件像素源＝概念图本身**' % (i, l))
    say('   会造新色的两处工序（本尺⛔ 凭记忆）：')
    mc = grep(GEN_PY, r'MEDIANCUT|def quantize')
    lz = grep(EXEC_PY, r'LANCZOS|to_blue\(')
    for i, l in mc:
        say('      _tools/zhuliren_scratch/build_hero128.py:%d ＝ %s' % (i, l[:96]))
    for i, l in lz:
        say('      _tools/spr42_gemini_inbox/wf_TK_v4_die_frame_table_v1.py:%d ＝ %s' % (i, l[:96]))
    pre = [f for f in sorted(os.listdir(HERE)) if 'preboard' in f] + \
          [f for f in sorted(os.listdir(os.path.join(HERE, 'hero'))) if 'preboard' in f] + \
          [f for f in sorted(os.listdir(os.path.join(HERE, '_r2'))) if 'preboard' in f]
    say('   ⇒ 并板前那批格落盘数＝%d 枚（现扫三处目录・件名含 preboard）⇒ §八十三 五 本轮 ⛔ 造，仍排最后' % len(pre))
    say()

    # ---- 1・读数（defect 1：每处自带 y0／基序／box） ----
    size, per, union = row_colors(DELIVERED, DIE_ROW)
    lo = max(per)
    hi = COLS * K
    say('【1・读数】交付件尺寸＝%dx%d' % size)
    say('   带声明：%s' % band_decl(DIE_ROW))
    say('   逐格不透明 RGB 色数＝%s（格序 c0→c3・与上面 box 一一对应）' % per)
    say('   下界 max(逐格)＝%d（来自 _tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png・y0＝%d・格＝c%d・本回合现读）' % (
        lo, DIE_ROW * CELL, per.index(lo)))
    say('   上界 列数×K＝%d×%d＝%d（列数＝%s・K 来自 build_hero128.py:%d）' % (COLS, K, hi, COLS, khit[0][0]))
    say('   该行并集＝%d（四格 box 之并・同件同回合）' % union)
    say()

    # ---- 1b・六带全表（⛔ 我自己选带：全列出＋标明本判据用哪一带） ----
    say('【1b・六带全表】同一件、同回合现读（⛔ 只挑有利的那一带・本判据用 y0＝%d）：' % (DIE_ROW * CELL))
    for r in range(6):
        _, p2, u2 = row_colors(DELIVERED, r)
        mark = '  ← 本判据用（die 行）' if r == DIE_ROW else ''
        say('   y0＝%-4d 逐格=%-22s max=%-3d 并集=%d%s' % (r * CELL, p2, max(p2), u2, mark))
    say()

    # ---- 2・③ 条件版自相矛盾闸（前置・⛔ 后置） ----
    tn, tm8, _, tlf, _ = ident(TABLE)
    d = json.load(open(TABLE, encoding='utf-8'))
    declared = d['并板']['union_before']
    board_decl = d['并板']['board']
    notes = d['并板'].get('标注', {})
    requested = '过程量' in json.dumps(notes, ensure_ascii=False)
    say('【2・③ 条件版自相矛盾闸】（§八十二 四・§八十三 一・③＝④ 的 🔴 硬前置・⛔ 只上 ④）')
    say('   声明值现读＝_tools/spr42_gemini_inbox/SPR45_hero128_v4_die_帧表_v1.json:%s「union_before: %d」・件身份 %d B・md5-8 %s・LF %d・CR 0・本回合现读' % (
        grep(TABLE, r'"union_before":\s*\d+')[0][0], declared, tn, tm8, tlf))
    say('   请求豁免＝%s（判据：并板.标注 值里含「过程量」・标注键＝%s）' % (requested, sorted(notes.keys())))
    say('   回读并集＝%d（来自 %s・y0＝%d・本回合现读）' % (union, '交付件 row5', DIE_ROW * CELL))
    g3, why3 = contradiction_gate(requested, declared, union)
    say('   ⇒ ③ 判定：%s' % why3)
    if requested:
        say('   ⇒ 两键处置：`并板.union_before`／`并板.T` **列出**并写 `N/A-BY-DESIGN`・⛔ 报 🔴（③ 不响时）')
        say('      ⚠ 限度：豁免锚＝board 自洽（声明 %d == 回读 %d）；声明值本身**不可回读**、此键不构成证据。' % (board_decl, union))
    say('   【2b・board 自洽（真字段・恒判）】声明 %d vs 回读 %d ⇒ %s' % (
        board_decl, union, '✅ 合' if board_decl == union else '🔴 不合'))
    say('   【2c・③ 的反证臂（本盘无「未并板轮」样本 ⇒ 用声明值算术模拟・⛔ 冒充真件跑过）】')
    for v, note in [(union, '声明＝回读并集（未并板轮的诚实形态）・请求豁免时必红'),
                    (union - 1, '声明＜回读并集・必红'),
                    (declared, '本件声明・不红')]:
        gg, ww = contradiction_gate(True, v, union)
        say('      声明 %-4d ⇒ %s ・%s' % (v, '🔴 红' if gg is False else ('✅ 不响' if gg else '—'), note))
    say('      ⇒ ③ 能跑出红＝臂不空 ✓・但「未并板轮」的真件本盘 ⛔ 在盘，此臂属**算术模拟**、如实标注')
    say()

    # ---- 3・④ 替换式区间闸 ----
    say('【3・④ 替换式区间闸】判据＝max(交付件该行逐格并板后色数) ≤ union_before ≤ 列数 × K・两端等号放过')
    say('   真件代入（主理人律②：真件报红＝判闸错・⛔ 判件错）：声明 %d・区间 [%d, %d]' % (declared, lo, hi))
    g4, why4 = bound_gate(declared, lo, hi, K)
    say('   ⇒ %s' % why4)
    say('   固定臂（常驻・⛔ 每次手跑）：')
    exp = [(ARM_LO_M1, False), (ARM_LO_EQ, True), (ARM_HI_EQ, True), (ARM_HI_P1, False),
           (ARM_LIE, False), (ARM_LEAK, True), (declared, True)]
    allarm = True
    for v, want in exp:
        got, w = bound_gate(v, lo, hi, K)
        tag = '✅ 预期相符' if got == want else '🔴 预期不符'
        allarm &= (got == want)
        say('      声明 %-4d ⇒ %-6s ・%s' % (v, '绿' if got else '红', tag))
        say('           %s' % w)
    say('   ⇒ 固定臂 %s' % ('✅ 全部预期相符（含 43 ⇒ 🔴・257 ⇒ 🔴）' if allarm else '🔴 有臂不符・判据或臂错'))
    say()

    # ---- 4・限度 ----
    say('【4・限度】（照抄进任何引用本尺的正文・⛔ 当成已闭合）')
    say('   ① ④ 只排**不可能的数**，不排**可能但不真的数**：声明 %d 落 [%d, %d] 内 ⇒ 判绿（见臂 6）。' % (ARM_LEAK, lo, hi))
    say('      ⇒ 该谎只有靠「同源可回读的逐格并板前色数」才抓得住，而那批格落盘数＝0（见 0b）。')
    say('   ② 上界 %d 的成立前提＝每格过 quantize(k=%d)（现读＝build_hero128.py:%s）；' % (hi, K, '／:'.join(str(i) for i, _ in mc)))
    say('      换量化器或改 K ⇒ 上界须随 K 现读重算，⛔ 沿用本件的 %d。' % hi)
    say('   ③ ③ 的「未并板轮」分支在真件上⛔ 被跑过（本盘无该样本），本尺只给算术模拟臂。')
    say('   ④ 本尺⛔ 判 union_before 真不真，只判「这数还可不可能」。')
    say()

    # ---- 5・R2（defect 2：同路径连跑・上一次落盘件 md5 打进本次 stdout・⛔ 第二枚件） ----
    say('【5・R2 同路径连跑证明】正源＝%s（唯一・⛔ 落第二枚件）' % os.path.basename(OUT))
    say('   确定性自证＝同一入参（含同一条 prev-md5）独立构造正文两次・逐字节相同＝%s' % det)
    if prev_md5:
        say('   上一次同路径落盘件（run-1）md5-8＝%s・%d B ⇒ 本次（run-N）把它的 md5 打进本行・⛔ 另写副本件' % (prev_md5, prev_bytes))
        say('   ⚠ 诚实披露：正因本行记的是**上一次**的 md5，run-1 与 run-N 的正文会差这一行（设计使然）；')
        say('      数字段（【1】～【4】【6】）与 run-1 是否逐字相同，由终端打印的「差异行数」给出（应为 1）。')
    else:
        say('   首跑（无同路径前件）⇒ 本次落盘即 run-1 基线・下一趟起本行记上一次 md5。')
        say('   ⚠ 诚实披露：本小节行数固定为 4 行（首跑与后续跑同形），')
        say('      这样「上一次 vs 本次」的差异只会落在记 md5 的那一行上・⛔ 因行数变化把下游整体错位。')
    say()

    # ---- 6・结论 ----
    green = (g3 is True) and g4 and allarm and (board_decl == union)
    say('【6・结论】')
    say('   三元组复现：max＝%d（%s・y0＝%d・本回合现读）・列数×K＝%d×%d＝%d（K：%s・%d）・结论＝声明 %d ∈ [%d, %d] ⇒ %s' % (
        lo, '交付件 row5', DIE_ROW * CELL, COLS, K, hi, '_tools/zhuliren_scratch/build_hero128.py:%d' % khit[0][0], K, declared, lo, hi, '绿' if g4 else '红'))
    say('   四闸汇总：③ 条件版 %s・board 自洽 %s・④ 替换式 %s・固定臂 %s' % (
        '✅' if g3 else '🔴', '✅' if board_decl == union else '🔴', '✅' if g4 else '🔴', '✅' if allarm else '🔴'))
    say('   ⇒ 与主理人 §八十／§八十三 的三数逐字同＝%s' % ('是' if green else '否'))
    say('   ⛔ 交付件字节变动・⛔ 动执行件／对账刀・⛔ 写 production/・resources/・scripts/・scene/・⛔ 落第二枚 stdout')

    return '\n'.join(_lines) + '\n'


# ---- 主流程：先读上一次落盘件（同路径连跑证据）⇒ 只写一枚 ----
prev_md5, prev_bytes, prev_lines = None, 0, None
if os.path.exists(OUT):
    pb = open(OUT, 'rb').read()
    prev_md5 = hashlib.md5(pb).hexdigest()[:8]
    prev_bytes = len(pb)
    prev_lines = pb.decode('utf-8').split('\n')

body_a = build(prev_md5, prev_bytes, None)
body_b = build(prev_md5, prev_bytes, None)
det = (body_a == body_b)
body = build(prev_md5, prev_bytes, det)
with open(OUT, 'w', encoding='utf-8', newline='\n') as f:
    f.write(body)
nb = open(OUT, 'rb').read()
new_md5 = hashlib.md5(nb).hexdigest()[:8]
print(body, end='')
print('stdout（唯一正源）＝_tools/spr42_gemini_inbox/%s・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (
    os.path.basename(OUT), len(nb), new_md5, hashlib.sha256(nb).hexdigest()[:8],
    nb.count(10), nb.count(13)))
print('   确定性自证（同入参两次独立构造）＝%s' % det)
if prev_md5:
    new_lines = nb.decode('utf-8').split('\n')
    len_equal = (len(prev_lines) == len(new_lines))
    diff_idx = [i + 1 for i, (a, b) in enumerate(zip(prev_lines, new_lines)) if a != b]
    print('   上一次同路径落盘件 md5-8＝%s・本次＝%s・行数 %d→%d・差异行号＝%s' % (
        prev_md5, new_md5, len(prev_lines), len(new_lines), diff_idx))
    if not len_equal:
        print('   ⚠ 行数不等 ⇒ 按序号对行的差异在此**不可信**（下游整体错位），本趟只作长度证据・差异行号截到短件末尾')
    for i in diff_idx[:6]:
        print('      :%-3d 旧＝%s' % (i, prev_lines[i - 1][:70]))
        print('      :%-3d 新＝%s' % (i, new_lines[i - 1][:70]))
    only_sec5 = len_equal and all(
        ('上一次同路径落盘件' in prev_lines[i - 1] or '上一次同路径落盘件' in new_lines[i - 1]
         or '首跑' in prev_lines[i - 1] or '首跑' in new_lines[i - 1]
         or '本次内两次' in prev_lines[i - 1] or '确定性自证' in new_lines[i - 1]) for i in diff_idx)
    print('   ⇒ 差异是否全部落在【5・R2】那一节＝%s（是 ⇒ 数字段逐字未动）・本节两分支行数已对齐＝4 行' % only_sec5)
else:
    print('   首跑・本次落盘即 run-1 基线（下一趟起 stdout 内会记录上一次 md5）')
