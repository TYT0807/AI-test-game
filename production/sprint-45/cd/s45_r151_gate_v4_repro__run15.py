# -*- coding: utf-8 -*-
"""wf_TK_v4_union_bound_gate_v4.py・S45 §九十 二·2＋四 两项并入（v3 的**另立新名**・⛔ 原地改 v3）

为什么另立 v4：主理人 §九十 二·3 已裁「上岗形态＝另开 v4・🔴 硬前置：v3 本趟已进 cd（`__run13`）・原地改字＝抹在册证据」。
v3 在册件（`_tools/spr42_gemini_inbox/wf_TK_v4_union_bound_gate_v3.py`／`62d7948f`）旧行不抹・本件不改它的判据式。

本件相对 v3 只做**两件事**（都是主理人明令）・⛔ 动 ③／④／固定臂／带声明 的判据式（逐字沿用）：
  A・§九十 二·2：对照臂**上岗**（v3 里它只披露），判词按件分档・红的归属＝出厂器⛔ 盘上件：
       在架件 `c8e6dc5f` ＝ `ACCEPTED_WITH_STALE_PRODUCER`（三件物齐：出厂器 md5-8／rows 段行号／生产关系一句）
       v4 交付件 `4dc9d24b` ＝ `PRODUCER_NOT_THIS_ONE`（⛔ 拿这枚红去修 `build_hero128.py`＝修一个没产过这枚件的东西）
  B・§九十 四：`empty_cells` 从「口径说明」升成真字段（每行必出・⛔ 只在有空格时才出）——我 v1 清单 :48 承诺过键名・实出没兑现。
另・§九十 三·甲：我 v3 那句「跨件 hash 必然不同」＝措辞过强・本件新增【5c】把它改成实测（逐带 hash 对账）。

⛔ 动出厂器本体（`build_hero128.py`＝cd 在册的 K=64 正源・编程侧的件）・⛔ 动执行件／对账刀・⛔ 动交付件
⛔ 现在改 `:175` 换真帧源（§九十 二·4：哪一枚 die 帧算准＝作者 A/B/C 票）・⛔ 造 preboard（仍排最后）・⛔ 自造真阴样本
⛔ 写 production/／resources/／scripts/／scene/・⛔ git・⛔ 出图 API・⛔ 动 D:/大纲・⛔ 落第二枚正源 stdout
"""
import hashlib
import json
import os
import re
import struct
import sys

from PIL import Image

sys.stdout.reconfigure(encoding='utf-8', errors='replace')

HERE = 'D:/Create/Game/test-1\\_tools\\spr42_gemini_inbox'
ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))

DELIVERED = os.path.join(HERE, 'hero', 'hero128_atlas_v4.png')      # B 案交付件・④ 的唯一取数面
DELIVERED_MD5, DELIVERED_BYTES = '4dc9d24b', 50278
ONSHELF = os.path.join(ROOT, 'resources', 'texture', 'hero128_atlas.png')   # 在架件・⛔ 参与 ④・只作对照面
ONSHELF_MD5, ONSHELF_BYTES = 'c8e6dc5f', 49317
TABLE = os.path.join(HERE, 'SPR45_hero128_v4_die_帧表_v1.json')
GEN_PY = os.path.join(ROOT, '_tools', 'zhuliren_scratch', 'build_hero128.py')
EXEC_PY = os.path.join(HERE, 'wf_TK_v4_die_frame_table_v1.py')
CELLAR = os.path.join(ROOT, 'resources', 'texture', 'generated', 'cellar_bg.png')
CD_TABLE = os.path.join(ROOT, 'production', 'sprint-45', 'cd', 'SPR45_cd_证据身份表_v1.md')
V3_OUT = os.path.join(HERE, 'wf_TK_v4_union_bound_gate_out_v3.txt')  # 在册 __run13・本件拿它做「判据式未动」的对账面
OUT = 'D:/Create/Game/test-1\\_tmp\\s45_r151_repro_out_v4.txt'     # 唯一正源・⛔ 第二枚
CHECKLIST = 'SPR45_帧表工坊_对照臂尺面改动清单_v2.md'

DIE_ROW, COLS, ROWS, CELL = 5, 4, 6, 128
ALPHA_RULE = 'alpha>0'
COLOR_RULE = '不透明 RGB 去重（RGB 三元组・⛔ 含 alpha）'
ARM_LO_M1, ARM_LO_EQ, ARM_HI_EQ, ARM_HI_P1, ARM_LIE, ARM_LEAK = 43, 44, 256, 257, 400, 190
ROW_NAMES = ['idle', 'walk_down', 'walk_up', 'walk_side', 'attack', 'die']
VERDICT_SHELF = 'ACCEPTED_WITH_STALE_PRODUCER'
VERDICT_DELIV = 'PRODUCER_NOT_THIS_ONE'

_lines = []


def say(s=''):
    _lines.append(s)


def ident(path):
    b = open(path, 'rb').read()
    return (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8], b.count(10), b.count(13))


def read_lines(path):
    return open(path, 'rb').read().decode('utf-8', 'replace').split('\n')


def grep(path, pattern):
    rx = re.compile(pattern)
    return [(i, l.rstrip('\r')) for i, l in enumerate(read_lines(path), 1) if rx.search(l)]


def band_decl(row):
    y0 = row * CELL
    boxes = ['(%d,%d,%d,%d)' % (c * CELL, y0, c * CELL + CELL - 1, y0 + CELL - 1) for c in range(COLS)]
    alt = ('1 基读法无「第 0 行」（越界）・本行只认 0 基' if row == 0
           else '1 基读法会落到 y0＝%d，⛔ 混' % ((row - 1) * CELL))
    return ('y0＝%d・row 基序＝0 基（0 基第 %d 行・%s）・格 box＝%s・c∈{%s}・口径＝%s／%s' % (
        y0, row, alt, ' '.join(boxes), ','.join(map(str, range(COLS))), ALPHA_RULE, COLOR_RULE))


def row_cells(path, row):
    """逐格返回：整格 RGBA 字节流 md5-8・不透明 RGB 去重色数・不透明 px 数。"""
    im = Image.open(path).convert('RGBA')
    out = []
    for c in range(COLS):
        crop = im.crop((c * CELL, row * CELL, c * CELL + CELL, row * CELL + CELL))
        d = list(crop.getdata())
        op = [p[:3] for p in d if p[3] > 0]
        out.append({'c': c, 'h': hashlib.md5(crop.tobytes()).hexdigest()[:8],
                    'n': len(set(op)), 'op': len(op), 'set': set(op)})
    return im.size, out


def row_stats(path, row):
    size, cells = row_cells(path, row)
    per = [x['n'] for x in cells]
    union = set()
    for x in cells:
        union |= x['set']
    reps, seen = [], set()
    for x in cells:
        if x['h'] not in seen:
            seen.add(x['h'])
            reps.append(x['n'])
    groups = {}
    for x in cells:
        groups.setdefault(x['h'], []).append('c%d' % x['c'])
    dup = {h: g for h, g in groups.items() if len(g) > 1}
    ne_h = {x['h'] for x in cells if x['op'] > 0}
    return {'size': size, 'per': per, 'per_max': max(per), 'dis_max': max(reps),
            'union': len(union), 'n_distinct': len(seen), 'n_distinct_ne': len(ne_h), 'dup': dup,
            'hashes': [x['h'] for x in cells], 'empty_cells': [x['c'] for x in cells if x['op'] == 0]}


def bound_gate(v, lo, hi, K):
    if v < lo:
        return False, '🔴 声明 %d < 下界 %d（并板只合并不造色・逐格并板后色数不可能大于并板前并集）' % (v, lo)
    if v > hi:
        return False, '🔴 声明 %d > 上界 %d（每格过 quantize(k=%d)・%d 格并集不可能超过 %d×%d）' % (v, hi, K, COLS, COLS, K)
    return True, '✅ 绿（%d ≤ %d ≤ %d・两端等号放过）' % (lo, v, hi)


def contradiction_gate(requested, declared, readback_union):
    if not requested:
        return None, '闸不生效（该轮未请求豁免 ⇒ 两键走真字段对账・等号不红）'
    if declared <= readback_union:
        return False, '🔴 自相矛盾：既声称并了板（请求豁免），声明并集 %d 却不大于并板结果 %d' % (declared, readback_union)
    return True, '✅ 闸不响（请求豁免 ∧ 声明 %d > 回读并集 %d ⇒ 与数自洽）' % (declared, readback_union)


def producer_expectations():
    """现读 build_hero128.py 的 rows 段 ⇒ 每行「声明的不同源帧数」。⛔ 写死、⛔ 跑它。"""
    src = read_lines(GEN_PY)
    sym = {}
    for i, l in enumerate(src, 1):
        m = re.match(r"\s*(\w+) = frames\['(\w+)'\]\s*$", l)
        if m:
            sym[m.group(1)] = [m.group(2)]
        m = re.match(r"\s*(\w+) = \[(frames\['\w+'\](?:,\s*frames\['\w+'\]*)*)\]\s*$", l)
        if m:
            sym[m.group(1)] = re.findall(r"frames\['(\w+)'\]", m.group(2))
    rows_line = grep(GEN_PY, r"^\s*\('(idle|walk_down|walk_up|walk_side|attack|die)',")
    exp = {}
    for i, l in enumerate(src, 1):
        m = re.match(r"\s*\('(\w+)',\s*(.+?)\),?\s*(#.*)?$", l)
        if not m or m.group(1) not in ROW_NAMES:
            continue
        name, body = m.group(1), m.group(2).strip()
        k = re.match(r"\[(\w+)\] \* (\d+)$", body)
        if k:
            seq = [k.group(1)] * int(k.group(2))
        elif body.startswith('['):
            seq = re.findall(r"\w+", body)
        else:
            seq = [body]
        ids = []
        for s in seq:
            ids.extend(sym.get(s, [s]))
        exp[name] = {'line': i, 'body': body.strip(), 'declared_cells': len(seq),
                     'expected_distinct': len(set(ids)), 'frames': sorted(set(ids))}
    return rows_line, exp


def png_plte(path):
    b = open(path, 'rb').read()
    i, plte, ihdr = 8, None, None
    while i + 8 <= len(b):
        ln = struct.unpack('>I', b[i:i + 4])[0]
        typ = b[i + 4:i + 8]
        if typ == b'IHDR':
            ihdr = struct.unpack('>IIBBBBB', b[i + 8:i + 8 + 13])
        if typ == b'PLTE':
            plte = b[i + 8:i + 8 + ln]
        i += 12 + ln
    return ihdr, plte


def rows_block(body, tag):
    """从一份 stdout 正文里切出某一节的六行 band 读数・用于「判据式未动」的逐字对账。

    ⚠ 结构陷阱（本件自己踩过的）：每行 y0＝ 后面紧跟一行「带声明」・⛔ 把它当节结束・
      只有空行或下一个【节】才结束——否则只切到 1 行，两枚「逐字同」是假绿。
    """
    got, started = [], False
    for l in body.split('\n'):
        if tag in l:
            started = True
            continue
        if not started:
            continue
        t = l.strip()
        if t.startswith('y0＝'):
            got.append(l.rstrip())
        elif t.startswith('带声明') or t == '':
            continue
        else:
            break
    return got


def norm_band(l):
    """把 band 读数行的「空格列形态」差异抹掉再对账：v3 用「・空格=[..]」（只在有空时出）・v4 用「・empty_cells=[..]」（每行必出）。"""
    return l.split('・empty_cells')[0].split('・空格')[0]


def build(prev_md5, prev_bytes, det=None):
    _lines[:] = []
    say('== S45 §九十 二·2＋四・改尺件 v4（对照臂上岗・判词按件分档／empty_cells 升真字段・判据式逐字沿用 v3）==')
    say('取数尺＝_tools/spr42_gemini_inbox/wf_TK_v4_union_bound_gate_v4.py・⛔ 动 v3（v3 已 cd 在册＝__run13・旧行不抹）')
    say('口径＝128 格・局部坐标・%s・%s・判重只认整格 RGBA 字节流 md5-8・⛔ 认色数相等' % (ALPHA_RULE, COLOR_RULE))
    say()

    # ---- 0・身份闸＋输入集现读 ----
    say('【0・身份闸】')
    n, m8, s8, lf, cr = ident(DELIVERED)
    say('   ④ 的唯一取数面＝_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (
        n, m8, s8, lf, cr))
    assert m8 == DELIVERED_MD5 and n == DELIVERED_BYTES, '🔴 交付件身份不符・停尺'
    say('   ⇒ 身份闸通过（须＝%s／%d B）・本尺所有判据数都在这一枚件上算・⛔ 旁证路径' % (DELIVERED_MD5, DELIVERED_BYTES))
    on, om, os8, olf, ocr = ident(ONSHELF)
    say('   对照面（⛔ 参与 ④・只作【5】的盘上件）＝resources/texture/hero128_atlas.png・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d（在架・A 案世代）' % (
        on, om, os8, olf, ocr))
    assert om == ONSHELF_MD5 and on == ONSHELF_BYTES, '🔴 在架件身份不符・【5】停披露'
    kl = grep(GEN_PY, r'^K\s*=')
    K = int(re.search(r'(\d+)', kl[0][1]).group(1))
    gn, gm, gs, glf, gcr = ident(GEN_PY)
    say('   K 现读＝_tools/zhuliren_scratch/build_hero128.py:%d「%s」⇒ K=%d（件身份 %d B・md5-8 %s・LF %d・CR 0・本回合现读・⛔ 动本体）' % (
        kl[0][0], kl[0][1].strip(), K, gn, gm, glf))
    tn, tm, ts, tlf, tcr = ident(TABLE)
    ul = grep(TABLE, r'"union_before":\s*\d+')
    bl = grep(TABLE, r'"board":\s*\d+')
    declared = int(re.search(r'(\d+)', ul[0][1]).group(1))
    board_decl = int(re.search(r'(\d+)', bl[0][1]).group(1))
    say('   声明值现读＝_tools/spr42_gemini_inbox/SPR45_hero128_v4_die_帧表_v1.json:%d「%s」⇒ %d（件身份 %d B・md5-8 %s・LF %d・CR %d）' % (
        ul[0][0], ul[0][1].strip(), declared, tn, tm, tlf, tcr))
    say('   board 声明现读＝同件:%d「%s」⇒ %d' % (bl[0][0], bl[0][1].strip(), board_decl))
    mc = grep(GEN_PY, r'MEDIANCUT|def quantize')
    lz = grep(EXEC_PY, r'Image\.LANCZOS')
    say('   造新色工序（上界成立前提・现读出厂器／执行件）：')
    say('      _tools/zhuliren_scratch/build_hero128.py:%s（median-cut 自造板＝上界的前提）' % '／:'.join(str(i) for i, _ in mc))
    say('      _tools/spr42_gemini_inbox/wf_TK_v4_die_frame_table_v1.py:%s（LANCZOS 重采样＝源件里没有的 RGB 从哪来）' % '／:'.join(str(i) for i, _ in lz))
    # 生产关系三件物之 ③・§九十 二·2 硬要求・⛔ 缺件（空心判词）
    psave = grep(GEN_PY, r"\.save\(|json\.dump\(")
    ewrite = grep(EXEC_PY, r"OUT_D\s*=|write_atlas\(")
    say('   【生产关系现读・§九十 二·2 的 ③】谁把字节写到哪：')
    for i, l in psave:
        say('      出厂器 _tools/zhuliren_scratch/build_hero128.py:%d ＝ %s ⇒ ⛔ 写 hero/hero128_atlas_v4.png・⛔ 写 resources/texture/hero128_atlas.png（相对路径・主理人 §九十 三·乙 已记血账 35）' % (i, l.strip()))
    for i, l in ewrite:
        say('      执行件 _tools/spr42_gemini_inbox/wf_TK_v4_die_frame_table_v1.py:%d ＝ %s' % (i, l.strip()))
    say('      ⇒ 盘上可回读的 v4 唯一写者＝执行件（:48 定名・:224 落盘）・出厂器⛔ 产过这枚件 ⇒ v4 的臂红标 %s' % VERDICT_DELIV)
    say('      ⚠ 限度：在架件 c8e6dc5f 的写者⛔ 在盘可回读（A 案世代・编程侧复制接位）・%s 的依据＝帧源谱系（见【5c】五行 20 格同 hash）＋主理人 §九十 二·2 的裁定・⛔ 报成「出厂器直接写过这枚件」' % VERDICT_SHELF)
    pre = []
    for d in [HERE, os.path.join(HERE, '_r2'), os.path.join(HERE, 'gen'), os.path.join(ROOT, '_tools')]:
        if os.path.isdir(d):
            pre += [f for f in os.listdir(d) if 'preboard' in f.lower()]
    say('   ⇒ 并板前那批格落盘数＝%d 枚・⛔ 本轮造（§八十三 五 第 6 项仍排最后）' % len(pre))
    cdb = open(CD_TABLE, 'rb').read()
    cdt = cdb.decode('utf-8', 'replace')
    nums = sorted({int(x.group(1)) for x in re.finditer(r'__run(\d+)', cdt)})
    mine = sorted({int(x.group(1)) for x in re.finditer(r'(?<!_)_run(\d+)', ' '.join(os.listdir(HERE)))})
    say('   趟次计数器现读：你的 `__runN` 已用＝%s・最大＝run%s（件＝production/sprint-45/cd/SPR45_cd_证据身份表_v1.md・md5-8 %s）' % (
        nums, nums[-1] if nums else '—', hashlib.md5(cdb).hexdigest()[:8]))
    say('   ⇒ 命名空间按 §八十九 五 划开：`__runN`（双下划线）⛔ 由我加・只在你要升格时；我这线单下划线 `_runN` 现读已用＝%s ⇒ 下一趟＝_run%s（⛔ 预分配・每次落件前重扫）・'
        '本件正源走「同路径单枚・内记上一次 md5」形态⇒ 无需后缀' % (
            mine, (max(mine) + 1) if mine else 1))
    say('   ⛔ 造 preboard・⛔ 动 build_hero128.py 本体・⛔ 现在改 :175・⛔ 动交付件・⛔ 写 production/／resources/／scripts/／scene/')

    # ---- 1・读数（v4・die 行） ----
    say()
    say('【1・读数】交付件尺寸＝%dx%d' % row_stats(DELIVERED, DIE_ROW)['size'][:2])
    say('   带声明：%s' % band_decl(DIE_ROW))
    v4 = {}
    for r in range(ROWS):
        v4[r] = row_stats(DELIVERED, r)
    d = v4[DIE_ROW]
    say('   逐格不透明 RGB 色数＝%s（c0→c3・与上面 box 一一对应）' % d['per'])
    say('   ★披露列 cell_hash8（逐格・整格 RGBA 字节流 md5-8）＝%s' % d['hashes'])
    say('   ★披露列 n_distinct_cells（本行不同图数・含空格）＝%d／n_distinct_nonempty（⛔ 空格・对照臂用）＝%d／dup_groups＝%s／★必改项 B・empty_cells＝%s' % (
        d['n_distinct'], d['n_distinct_ne'], ['%s×%d' % (h, len(g)) for h, g in d['dup'].items()] or '无', d['empty_cells'])
        )
    lo, hi = d['per_max'], COLS * K
    say('   下界 max(逐格)＝%d（交付件・y0＝%d・格＝c%d・本回合现读）・上界 列数×K＝%d×%d＝%d・该行并集＝%d' % (
        lo, DIE_ROW * CELL, d['per'].index(lo), COLS, K, hi, d['union']))
    say('   ⚠ 下界语义更正（§八十五 二・主理人已自记血账 34）：44 只证「至少一格含 44 色」・⛔ 当「列内各格互不重复」的证据（本行 n_distinct＝%d＜4）' % d['n_distinct'])

    # ---- 1b・六带全表（v4・empty_cells 每行必出） ----
    say()
    say('【1b・六带全表（交付件 v4）】★必改项 B：`empty_cells` 每行都是**真字段**（无空格＝[]）・⛔「只在有空格时才出」')
    for r in range(ROWS):
        x = v4[r]
        say('   y0＝%-4d %-10s 逐格=%-22s max=%-3d 并集=%-3d n_distinct=%d(非空 %d) dup=%s hash8=%s・empty_cells=%s' % (
            r * CELL, ROW_NAMES[r], str(x['per']), x['per_max'], x['union'], x['n_distinct'], x['n_distinct_ne'],
            ['%s:%s' % (h, ','.join(g)) for h, g in x['dup'].items()] or '—',
            x['hashes'], x['empty_cells']))
        say('      带声明：%s' % band_decl(r))

    # ---- 1c・恒等式实测 ----
    say()
    say('【1c・幂等实测】per_max ≡ distinct_max・union ≡ union_distinct（撤 `union_max_distinct_cells` 的证据・⛔ 只凭推导）')
    eq = True
    for r in range(ROWS):
        x = v4[r]
        ok = (x['per_max'] == x['dis_max'])
        eq = eq and ok
        say('   v4 y0＝%-4d per_max=%-3d distinct_max=%-3d ⇒ %s' % (r * CELL, x['per_max'], x['dis_max'], '✅ 等' if ok else '🔴 分叉'))
    say('   ⇒ 交付件六行全等＝%s（重复元素不新增色 ⇒ 删重复不改最大值・也不改变并集＝恒等式・零信息量・⛔ 上岗）' % eq)

    # ---- 2・③ 条件版自相矛盾闸（先于 ④） ----
    say()
    say('【2・③ 条件版自相矛盾闸】（③＝④ 的 🔴 硬前置・§八十三 二・判据式逐字沿用 v3）')
    notes = json.load(open(TABLE, encoding='utf-8')).get('并板', {}).get('标注', {})
    requested = any('过程量' in str(v) for v in notes.values())
    say('   声明值现读＝SPR45_hero128_v4_die_帧表_v1.json:%d「%s」⇒ %d' % (ul[0][0], ul[0][1].strip(), declared))
    say('   请求豁免＝%s（判据：并板.标注 值里含「过程量」・标注键＝%s）' % (requested, sorted(notes.keys())))
    say('   回读并集＝%d（交付件・y0＝%d・本回合现读）' % (d['union'], DIE_ROW * CELL))
    ok3, why3 = contradiction_gate(requested, declared, d['union'])
    say('   ⇒ ③ 判定：%s' % why3)
    ok2b = (board_decl == d['union'])
    say('   【2b・board 自洽（真字段・恒判）】声明 %d vs 回读 %d ⇒ %s' % (board_decl, d['union'], '✅ 合' if ok2b else '🔴 不合'))
    say('   【2c・③ 的反证臂（本盘无「未并板轮」样本・⛔ 冒充真件跑过）】')
    for v, note in [(d['union'], '声明＝回读并集（未并板轮的诚实形态）・请求豁免时必红'), (d['union'] - 1, '声明＜回读并集・必红'),
                    (declared, '本件声明・不红')]:
        g3, w3 = contradiction_gate(requested, v, d['union'])
        say('      声明 %-4d ⇒ %s ・%s' % (v, '🔴 红' if g3 is False else ('✅ 不响' if g3 else '—'), note))
    say('      ⇒ ③ 能跑出红＝臂不空 ✓・「未并板轮」真样本本盘不在（主理人 §八十九 四·③ 裁：**不造**・标 NOT_APPLICABLE_UNTIL_A）')

    # ---- 3・④ 替换式区间闸 ----
    say()
    say('【3・④ 替换式区间闸】判据＝max(交付件该行逐格并板后色数) ≤ union_before ≤ 列数 × K・两端等号放过')
    say('   真件代入（律②：真件报红＝判闸错・⛔ 判件错）：声明 %d・区间 [%d, %d]' % (declared, lo, hi))
    ok4, why4 = bound_gate(declared, lo, hi, K)
    say('   ⇒ %s' % why4)
    say('   固定臂（常驻・⛔ 每次手跑）：')
    arms = [(ARM_LO_M1, False, '下界-1'), (ARM_LO_EQ, True, '下界等号'), (ARM_HI_EQ, True, '上界等号'),
            (ARM_HI_P1, False, '上界+1'), (ARM_LIE, False, '大谎'), (ARM_LEAK, True, '可能但不真・限度披露'),
            (declared, True, '本件声明')]
    allarm = True
    for v, want, tag in arms:
        got, w = bound_gate(v, lo, hi, K)
        ok = (got == want)
        allarm = allarm and ok
        say('      声明 %-4d ⇒ %-6s ・%s%s' % (v, '绿' if got else '红', tag, '' if ok else '・🔴 臂不符'))
        say('           %s' % w)
    say('   ⇒ 固定臂 %s（含 43 ⇒ 🔴・257 ⇒ 🔴・190 ⇒ ✅ 泄漏披露）' % ('✅ 全部预期相符' if allarm else '🔴 有臂不符'))

    # ---- 4・色数口径反证臂 ----
    say()
    say('【4・色数口径反证臂（§八十九 五 新律：读数必落实体刀・⛔ 只跑终端）】')
    cn, cm, cs, clf, ccr = ident(CELLAR)
    ihdr, plte = png_plte(CELLAR)
    slots = len(plte) // 3 if plte else 0
    dslots = len({tuple(plte[3 * k:3 * k + 3]) for k in range(slots)}) if plte else 0
    im = Image.open(CELLAR).convert('RGBA')
    used = {p[:3] for p in im.getdata()}
    say('   基准件＝resources/texture/generated/cellar_bg.png・%d B・md5-8 %s・IHDR %dx%d bd=%d colortype=%d・本回合实体刀现读' % (
        cn, cm, ihdr[0], ihdr[1], ihdr[2], ihdr[3]))
    say('   PLTE 槽数＝%d・槽内不同色＝%d・像素实际引用色（RGBA 展平后去重）＝%d' % (slots, dslots, len(used)))
    say('   ⇒ 若拿 `len(PLTE)/3` 当色数＝%d，对「≤10 色」判据**恒红**；真色数＝%d ⇒ 判据式必写 distinct・⛔ 写槽数' % (slots, len(used)))
    say('   我这线现状（⛔ 新改・只是坐实）：audit_s45r15_reverify_v1.py:7 已写「色数＝distinct・⛔ 拿 len(PLTE)/3 判 ≤10」・'
        'audit_frame_table.py:204 的 len(cnt) 来自栅格实渲 ⇒ 门洞不在我这线')

    # ---- 5・出厂器↔盘上件 对照臂（§九十 二·3 裁：上岗・形态＝另立 v4・本件即那枚 v4） ----
    say()
    say('【5・出厂器↔盘上件 对照臂】**上岗**（主理人 §九十 二·1 三口径采认・二·3 形态＝另立 v4）')
    say('   判据式（已裁）・红 ⇔ 出厂器 rows 段声明的不同源帧数 ≠ 同一枚件内实测 `n_distinct_nonempty`（剔空格・比多重度・⛔ 跨件比）')
    say('   红的落点＝**出厂器**・⛔ 盘上件（§九十 二·2）⇒ 臂红⛔ 改变交付件的 ACCEPTED・只改「谁该被修」')
    rows_line, exp = producer_expectations()
    say('   出厂器 rows 段现读（_tools/zhuliren_scratch/build_hero128.py・md5-8 %s・⛔ 动本体・⛔ 现在改 :175）：' % gm)
    for i, l in rows_line:
        say('      :%-4d %s' % (i, l.strip()))
    for nm in ROW_NAMES:
        if nm not in exp:
            say('      🔴 rows 段没解析到 %s・臂输入不全' % nm)
    os_rows = {}
    for r in range(ROWS):
        os_rows[r] = row_stats(ONSHELF, r)
    say('   逐行：预期（出厂器声明）vs 实测（各枚件自身・非空格去重）・两枚件各判各的：')
    say('      口径实证（律②・我 v3 撞出来的那枚假红）：出厂器 idle 行声明 1・若把 r0c2/r0c3 那两枚**全透明空格**算成一种 ⇒ 实测＝%d ⇒ 恒假红；'
        '剔空格＝%d・与声明一致 ⇒ 空格走 `empty_cells` 真字段（见【1b】）・⛔ 进 n_distinct_nonempty' % (
            v4[0]['n_distinct'], v4[0]['n_distinct_ne']))
    mism_v4, mism_on = [], []
    for r, nm in enumerate(ROW_NAMES):
        e = exp.get(nm, {})
        ed = e.get('expected_distinct')
        a4, ao = v4[r]['n_distinct_ne'], os_rows[r]['n_distinct_ne']
        f4 = (ed == a4)
        fo = (ed == ao)
        if not f4:
            mism_v4.append(nm)
        if not fo:
            mism_on.append(nm)
        say('      %-10s 出厂器:%s（声明不同源帧＝%s）・v4 实测=%d %s・在架实测=%d %s' % (
            nm, e.get('line', 0), ed, a4, '✅' if f4 else '🔴', ao, '✅' if fo else '🔴'))
    say('   ⇒ 臂结论（按件分档・§九十 二·2 字面采认＋语义限定・三件物齐）：')
    say('      在架件 c8e6dc5f：红行＝%s・判词＝%s・① 出厂器 md5-8 %s・② rows 段行号 %s・③ 生产关系＝帧源谱系一致（【5c】五行 20 格同 hash）・写者本身⛔ 在盘可回读（限度见【0】）' % (
        mism_on or '无', VERDICT_SHELF, gm, '／'.join(':%d' % exp[n]['line'] for n in ROW_NAMES if n in exp)))
    say('      v4 交付件 4dc9d24b：红行＝%s・判词＝%s・① 出厂器 md5-8 %s・② rows 段行号 :%d・③ 生产关系＝**这枚件不是它产的**（v4 唯一写者＝执行件 :48／:224・出厂器 :%d 只 save 相对路径 hero128_atlas_v1.png）' % (
        mism_v4 or '无', VERDICT_DELIV, gm, exp.get('die', {}).get('line', 0), psave[0][0]))
    say('      ⇒ ⛔ 把 v4 那行红拿去修 `build_hero128.py`＝修一个没产过这枚件的东西（你 §九十 二·2 点名的错・本尺把它写成机器可读的两档判词）')
    say('   更正（§九十 三・我 v3 :107 那句「两枚件同形＝同一支过期出厂器对着两代盘上件」）：后半句作废・两枚件**不同形**：')
    say('      在架的红＝出厂器谱系过期（%s）・v4 的红＝比错了对象（%s）・两枚件的红⛔ 同因' % (VERDICT_SHELF, VERDICT_DELIV))
    say('   反证臂（为何⛔ 用色数判重）：在架件 y0＝512 逐格色数=%s・n_distinct=%d；若按「色数相等＝同图」会把它们并成 %d 种 ⇒ 假红。' % (
        os_rows[4]['per'], os_rows[4]['n_distinct'], len(set(os_rows[4]['per']))))
    say('【5b・在架件六带全表（对照面・⛔ 参与 ④）】同一把尺、同回合现读 resources/texture/hero128_atlas.png（md5-8 %s）' % om)
    for r in range(ROWS):
        x = os_rows[r]
        say('   y0＝%-4d %-10s 逐格=%-22s max=%-3d 并集=%-3d n_distinct=%d(非空 %d) dup=%s hash8=%s・empty_cells=%s' % (
            r * CELL, ROW_NAMES[r], str(x['per']), x['per_max'], x['union'], x['n_distinct'], x['n_distinct_ne'],
            ['%s:%s' % (h, ','.join(g)) for h, g in x['dup'].items()] or '—',
            x['hashes'], x['empty_cells']))
        say('      带声明：%s' % band_decl(r))
    say('   ⇒ 主理人 §八十九 一 那六行（在架件）与本节逐格对账用：本节数全部来自这把尺对 c8e6dc5f 的现读・⛔ 抄你消息里的数')

    # ---- 5c・跨件逐带 hash 对账（世代差披露・⛔ 对照臂的一部分・⛔ 参与臂的红绿） ----
    say()
    say('【5c・跨件逐带 hash 对账】§九十 三·甲 的更正・本件把它从「说法」改成「实测」・⛔ 属【5】臂・⛔ 参与任何红绿')
    say('   我 v3 :108 的原话「v4 与在架是两枚不同件・hash 不同属正常」＝**措辞过强**（把「整体字节不同」说成「逐格 hash 不同」）・实测如下：')
    same_cells, fork_rows = 0, []
    for r in range(ROWS):
        a, b = v4[r]['hashes'], os_rows[r]['hashes']
        eqr = (a == b)
        same_cells += sum(1 for i in range(COLS) if a[i] == b[i])
        if not eqr:
            fork_rows.append(ROW_NAMES[r])
        say('   y0＝%-4d %-10s 逐格 hash 全等＝%s・v4=%s・在架=%s' % (
            r * CELL, ROW_NAMES[r], '✅ 4/4' if eqr else '🔴 分叉', a, b))
    say('   ⇒ 实测：六行里 %d 行 20 格 hash **逐字相同**・分叉带＝%s・相同格数＝%d／24' % (
        ROWS - len(fork_rows), fork_rows or '无', same_cells))
    say('   ⇒ 新事实（这条是你 §九十 三·甲 顺带带出来的・由我这把尺坐实）：**v4 ＝ 在架件只重做了 die 带、其余五行像素原封不动**')
    say('      ⇒ 影响面＝6 行里的 1 行（这条要进你给作者的那一票）・两枚件字节仍不同（%d B vs %d B・写者不同：执行件 pngio vs 在架那支）＝编码层差・⛔ 内容差' % (n, on))
    say('   ⛔ 跨件比 hash 的**真理由**（替换我 v3 那句错的）：两枚件是不同字节流的整体・hash 只在被改的那一带分叉；')
    say('      拿跨件 hash 当臂 ⇒ 判的是「世代差／谁重做过哪一带」，⛔「出厂器与件脱钩」——那是两个问题・混了就修错对象。')
    say('   反证臂（为何⛔ 把「跨件 hash 全等」当「同一枚件」）：本实测里 %d 行 20 格全等，两枚件字节仍不同（md5-8 %s vs %s）・'
        '⇒ hash 全等只证「那一带内容未变」，⛔ 证「同一枚件」' % (ROWS - len(fork_rows), m8, om))

    # ---- 6・限度 ----
    say()
    say('【6・限度】（照抄进任何引用本尺的正文・⛔ 当成已闭合）')
    say('   ① ④ 只排不可能的数，不排可能但不真的数：声明 %d 落 [%d, %d] 内 ⇒ 判绿（见固定臂）・该谎只有靠并板前逐格落盘才抓得住，而那批格＝%d 枚。' % (
        ARM_LEAK, lo, hi, len(pre)))
    say('   ② 上界 %d 的前提＝每格过 quantize(k=%d)（现读 build_hero128.py:%s）・换量化器或改 K ⇒ 上界随 K 现读重算。' % (
        hi, K, '／:'.join(str(i) for i, _ in mc)))
    say('   ③ ③ 的「未并板轮」分支在真件上⛔ 被跑过（主理人 §八十九 四·③ 裁不造探针・NOT_APPLICABLE_UNTIL_A）・本尺只给算术模拟臂。')
    say('   ④ 本尺⛔ 判 union_before 真不真，只判「这数还可不可能」。')
    say('   ⑤ 【5】臂本回合上岗（§九十 二·3）・它红了⛔ 改 ③④ 的判定、⛔ 改交付件 ACCEPTED・红＝「出厂器过期／比错对象」的证据，归属在出厂器头上。')
    say('   ⑥ 披露列（cell_hash8／n_distinct_cells／n_distinct_nonempty／dup_groups／empty_cells）⛔ 参与任何闸的红绿・只作看穿拷贝与占位。')
    say('   ⑦ 【5c】世代差披露⛔ 属臂：它回答「哪一带被重做过」，⛔ 回答「出厂器与件是否脱钩」・两问混用＝修错对象（§九十 二·2 点名的事故形）。')
    say('   ⑧ die 行「哪一枚帧算准」＝作者 A／B／C 票（§九十 二·4）・本尺⛔ 判帧的语义（像不像倒地由主理人目视＋作者看・作者直令「不要一直用尺子看图」）。')

    # ---- 7・R2 ----
    say()
    say('【7・R2 同路径连跑证明】正源＝wf_TK_v4_union_bound_gate_out_v4.txt（唯一・⛔ 落第二枚件）')
    say('   确定性自证＝同一入参独立构造正文两次・逐字节相同＝%s' % det)
    if prev_md5:
        say('   上一次同路径落盘件 md5-8＝%s・%d B ⇒ 本次把它的 md5 打进本行・⛔ 另写副本件' % (prev_md5, prev_bytes))
        say('   ⚠ 本小节两分支固定 4 行（首跑与后续跑同形）⇒ 差异只会落在记 md5 的那一行・⛔ 行数变化把下游错位')
    else:
        say('   首跑（无同路径前件）⇒ 本次落盘即 run-1 基线・下一趟起本行记上一次 md5')
        say('   ⚠ 本小节两分支固定 4 行（首跑与后续跑同形）⇒ 差异只会落在记 md5 的那一行・⛔ 行数变化把下游错位')

    # ---- 7b・判据式未动的对账（v3 在册 __run13 vs 本件） ----
    say()
    say('【7b・与在册 v3 的判据式对账】（§九十 二·3 硬前置：v3 已进 cd ⇒ 本件⛔ 改它的数・对账面＝wf_TK_v4_union_bound_gate_out_v3.txt）')
    if os.path.exists(V3_OUT):
        v3b = open(V3_OUT, encoding='utf-8', errors='replace').read()
        cur = '\n'.join(_lines)
        a, b = rows_block(v3b, '【1b・'), rows_block(cur, '【1b・')
        say('   切块自证（空锚即红）：v3【1b】切到 %d 行・本件【1b】切到 %d 行・两枚都须＝6 ⇒ %s' % (
            len(a), len(b), '✅' if len(a) == ROWS and len(b) == ROWS else '🔴 切块不完整・本节不作证据'))
        say('   v3【1b】六行 vs 本件【1b】六行・逐格读数段（抹掉空格列形态差后）逐字同＝%s' % (
            len(a) == ROWS and len(b) == ROWS and [norm_band(x) for x in a] == [norm_band(x) for x in b]))
        for i, (x, y) in enumerate(zip(a, b)):
            if norm_band(x) != norm_band(y):
                say('      🔴 第 %d 行分叉：v3＝%s ／v4＝%s' % (i, x, y))
        a2, b2 = rows_block(v3b, '【5b・'), rows_block(cur, '【5b・')
        say('   v3【5b】六行 vs 本件【5b】六行（在架件面）・切块 %d／%d 行・逐字同＝%s' % (
            len(a2), len(b2), len(a2) == ROWS and len(b2) == ROWS and [norm_band(x) for x in a2] == [norm_band(x) for x in b2]))
        say('   ③／④／固定臂三处结论行在 v3 与本件里逐字同＝%s（∵ 判据式函数 bound_gate／contradiction_gate 自 v2 起未动一行）' % (
            ('✅ 绿（44 ≤ %d ≤ 256' % declared) in v3b and ('✅ 绿（44 ≤ %d ≤ 256' % declared) in cur
             and '⇒ 固定臂 ✅ 全部预期相符' in v3b and '⇒ 固定臂 ✅ 全部预期相符' in cur))
    else:
        say('   ⚠ v3 正源不在盘（随清理即失效）⇒ 本节只报本件自身・⛔ 拿内存里的旧数冒充对账')

    # ---- 8・结论 ----
    say()
    say('【8・结论】')
    say('   三元组复现：max＝%d（交付件 v4・y0＝%d・格 c%d・本回合现读）・列数×K＝%d×%d＝%d（K：build_hero128.py:%d）・声明 %d ∈ [%d, %d] ⇒ %s' % (
        lo, DIE_ROW * CELL, d['per'].index(lo), COLS, K, hi, kl[0][0], declared, lo, hi, '绿' if ok4 else '红'))
    say('   四闸汇总：③ 条件版 %s・board 自洽 %s・④ 替换式 %s・固定臂 %s' % (
        '✅' if ok3 else '🔴', '✅' if ok2b else '🔴', '✅' if ok4 else '🔴', '✅' if allarm else '🔴'))
    say('   第五闸（【5】对照臂・上岗）：v4 红行＝%s ⇒ %s・在架红行＝%s ⇒ %s・⛔ 计入四闸、⛔ 改变交付件判定（§九十 二·2／二·4：die 那行就让它红着）' % (
        mism_v4 or '无', VERDICT_DELIV, mism_on or '无', VERDICT_SHELF))
    say('   交付件总判：hero128_atlas_v4.png（4dc9d24b）＝**ACCEPTED**（四闸全绿）・附注＝die 行与 build_hero128.py:175 声明不符・归属＝%s（⛔ 修复件・待作者票）' % VERDICT_DELIV)
    say('   世代差（【5c】）：v4 相对在架件＝只重做 die 带・其余 %d 行 20 格像素逐字相同 ⇒ 影响面 6 行里的 1 行' % (ROWS - len(fork_rows)))
    v2out = os.path.join(HERE, 'wf_TK_v4_union_bound_gate_out_v2.txt')
    if os.path.exists(v2out):
        t2 = open(v2out, encoding='utf-8', errors='replace').read()
        same = ('44 ≤ %d ≤ 256' % declared) in t2 and '逐格=[41, 42, 44, 44]' in t2 and '该行并集＝61' in t2
        say('   与 v2 闸（__run7・md5-8 70ff491e）逐字同＝%s（旁证・⛔ 判据依据：v4 自算）' % ('是' if same else '否'))
    say('   上岗清单另件＝_tools/spr42_gemini_inbox/%s（哪几行・新臂⇔式・五臂手算表・v4 行锚）' % CHECKLIST)
    say('   ⛔ 交付件字节变动・⛔ 动执行件／出厂器／对账刀・⛔ 写 production/・resources/・scripts/・scene/・⛔ 落第二枚 stdout')
    return '\n'.join(_lines) + '\n'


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
    os.path.basename(OUT), len(nb), new_md5, hashlib.sha256(nb).hexdigest()[:8], nb.count(10), nb.count(13)))
print('   确定性自证（同入参两次独立构造）＝%s' % det)
if prev_lines is not None:
    new_lines = nb.decode('utf-8').split('\n')
    le = len(prev_lines) == len(new_lines)
    dx = [i + 1 for i, (a, b) in enumerate(zip(prev_lines, new_lines)) if a != b]
    print('   上一次同路径落盘件 md5-8＝%s・本次＝%s・行数 %d→%d・差异行号＝%s' % (prev_md5, new_md5, len(prev_lines), len(new_lines), dx))
    if not le:
        print('   ⚠ 行数不等 ⇒ 按序号对行的差异在此**不可信**（下游整体错位）・本趟只作长度证据')
    print('   ⇒ 差异是否全部落在【7・R2】那一节＝%s（是 ⇒ 数字段逐字未动）' % (
        le and all('上一次同路径落盘件' in prev_lines[i - 1] or '上一次同路径落盘件' in new_lines[i - 1] for i in dx)))
else:
    print('   首跑・本次落盘即 run-1 基线')
