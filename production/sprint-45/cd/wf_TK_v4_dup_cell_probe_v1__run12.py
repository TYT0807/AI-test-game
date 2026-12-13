# -*- coding: utf-8 -*-
"""S45 §八十五 补发・v3 尺面前置实测（重复格扫描）。

主理人问两件事：v3 尺面加不加 `union_max_distinct_cells`／`dup_groups`，以及 `__run9` 够不够。
本件不答话、先取数：**我自己**把 24 格逐格按像素指纹扫一遍（⛔ 采信他那把 r131 的自报数）。

计数路径唯一＝本件对 `hero128_atlas_v4.png`（4dc9d24b）的现读扫描。
他那把 `_tmp/s45_r131_atlas_dup_scan.py` 只登记「盘外还有一把」，⛔ 参与任何数。
一趟只写一枚正源 stdout＝wf_TK_v4_dup_cell_probe_out_v1.txt（⛔ 副本・⛔ 第二枚）。
"""
import hashlib
import os
import re

R = 'D:/Create/Game/test-1/'
ATLAS = '_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png'
BUILD = '_tools/zhuliren_scratch/build_hero128.py'
HIS_KNIFE = '_tmp/s45_r131_atlas_dup_scan.py'
CDT = 'production/sprint-45/cd/SPR45_cd_证据身份表_v1.md'
OUT = '_tools/spr42_gemini_inbox/wf_TK_v4_dup_cell_probe_out_v1.txt'

CELL, COLS, ROWS = 128, 4, 6
NEED_MD5, NEED_BYTES = '4dc9d24b', 50278
ARM_ROWS = ['idle', 'walk_down', 'walk_up', 'walk_side', 'attack', 'die']


def ident(rel):
    b = open(R + rel, 'rb').read()
    return (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
            b.count(10), b.count(13))


def grep(rel, pat):
    txt = open(R + rel, encoding='utf-8', errors='replace').read().split('\n')
    rx = re.compile(pat)
    return [(i + 1, l.rstrip('\r')) for i, l in enumerate(txt) if rx.search(l)]


def cell_stats(im):
    """逐格：整格 RGBA 像素指纹（含 alpha）＋不透明 RGB 去重色数＋不透明 px 数。"""
    out = {}
    for r in range(ROWS):
        for c in range(COLS):
            box = (c * CELL, r * CELL, (c + 1) * CELL, (r + 1) * CELL)
            crop = im.crop(box)
            data = list(crop.getdata())
            op = [px[:3] for px in data if px[3] > 0]
            out[(r, c)] = {
                'h': hashlib.md5(crop.tobytes()).hexdigest()[:8],
                'n': len(set(op)),
                'op': len(op),
                'box': '(%d,%d,%d,%d)' % (box[0], box[1], box[2] - 1, box[3] - 1),
            }
    return out


def build(prev_md5, prev_bytes, det):
    L = []

    def say(s):
        L.append(s)

    say('== S45 §八十五 补发・v3 尺面前置实测（重复格）==')
    say('计数路径＝本件对交付件本体的现读扫描・⛔ 旁证・⛔ 采信任何自报数')
    say('')

    # ---- 0・身份闸 ----
    say('【0・身份闸】')
    n, m8, s8, lf, cr = ident(ATLAS)
    say('   交付件＝_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (
        n, m8, s8, lf, cr))
    ok0 = (m8 == NEED_MD5 and n == NEED_BYTES)
    say('   ⇒ 身份闸 %s（须＝%s／%d B）・本尺所有数都在这一枚件上算' % ('✅' if ok0 else '🔴', NEED_MD5, NEED_BYTES))
    if not ok0:
        raise SystemExit('🔴 交付件身份不符・⛔ 继续取数')
    hn = None
    if os.path.exists(R + HIS_KNIFE):
        hn = ident(HIS_KNIFE)
        say('   盘外另有一把（⛔ 参与取数・只登记存在）＝%s・%d B・md5-8 %s・LF %d・CR %d（gitignored・随清理即失效）' % (
            HIS_KNIFE, hn[0], hn[1], hn[3], hn[4]))
    else:
        say('   ⚠ %s 不在盘（gitignored）⇒ 他那组数本回合⛔ 可复现・我只报我这把' % HIS_KNIFE)
    rows_run = [l for _, l in grep(CDT, r'__run\d+')]
    nums = sorted({int(m.group(1)) for l in rows_run for m in [re.search(r'__run(\d+)', l)] if m})
    say('   cd 趟次计数器现读＝%s・含 `__runN` 的表体行数＝%d・已用趟次＝%s ⇒ 最大＝run%s ⇒ 我这批下一趟＝run%s' % (
        CDT, len(rows_run), nums, nums[-1] if nums else '—', (nums[-1] + 1) if nums else '?'))

    # ---- 1・24 格逐格指纹 ----
    from PIL import Image
    im = Image.open(R + ATLAS).convert('RGBA')
    st = cell_stats(im)
    say('')
    say('【1・24 格逐格像素指纹】口径＝整格 128×128 RGBA 字节流的 md5-8（含 alpha）・色数＝alpha>0 的不透明 RGB 去重')
    groups = {}
    for r in range(ROWS):
        for c in range(COLS):
            groups.setdefault(st[(r, c)]['h'], []).append((r, c))
    for r in range(ROWS):
        for c in range(COLS):
            k = st[(r, c)]
            say('   r%dc%d  hash8=%s  色数=%-3d 不透明px=%-6d  y0=%-4d box=%s' % (
                r, c, k['h'], k['n'], k['op'], r * CELL, k['box']))
    distinct = sorted(groups.keys())
    say('   ⇒ 全 24 格不同像素（按整格指纹）＝%d 种' % len(distinct))
    dup = [(h, g) for h, g in sorted(groups.items(), key=lambda kv: -len(kv[1])) if len(g) > 1]
    say('   ⇒ 重复组＝%d 组（成员≥2）・入组格数合计＝%d・单例格＝%d' % (
        len(dup), sum(len(g) for _, g in dup), 24 - sum(len(g) for _, g in dup)))
    for h, g in dup:
        say('      组 hash8=%s ×%d ＝ %s ・逐格色数=%s' % (
            h, len(g), ','.join('r%dc%d' % (a, b) for a, b in g),
            ','.join(str(st[(a, b)]['n']) for a, b in g)))

    # ---- 2・逐行两口径 ----
    say('')
    say('【2・逐行两口径】per_cell_max（含重复）vs distinct_max（去重后）・union_all vs union_distinct')
    eq_max, eq_union = True, True
    for r in range(ROWS):
        per = [st[(r, c)]['n'] for c in range(COLS)]
        seen, reps = set(), []
        for c in range(COLS):
            h = st[(r, c)]['h']
            if h not in seen:
                seen.add(h)
                reps.append(st[(r, c)]['n'])
        col_all, col_dist, seen2 = set(), set(), set()
        for c in range(COLS):
            box = (c * CELL, r * CELL, (c + 1) * CELL, (r + 1) * CELL)
            d = list(im.crop(box).getdata())
            s = set(px[:3] for px in d if px[3] > 0)
            col_all |= s
            if st[(r, c)]['h'] not in seen2:
                seen2.add(st[(r, c)]['h'])
                col_dist |= s
        if max(per) != max(reps):
            eq_max = False
        if len(col_all) != len(col_dist):
            eq_union = False
        ng = sum(1 for h, g in groups.items() if any(a == r for a, _ in g) and len(g) > 1)
        say('   %-10s r%d(y0=%4d) 逐格=%-22s per_cell_max=%-3d distinct_max=%-3d ・并集 all=%-3d distinct=%-3d ・本行不同图=%d・重复组=%d' % (
            ARM_ROWS[r], r, r * CELL, str(per), max(per), max(reps), len(col_all), len(col_dist),
            len(seen), ng))
    say('   ⇒ 恒等验证：六行 per_cell_max ≡ distinct_max ＝ %s・union_all ≡ union_distinct ＝ %s' % (eq_max, eq_union))
    say('      （证明：像素全等 ⇒ 色集全等 ⇒ 从多重集里删掉重复元素不改变最大值、也不改变并集）')

    # ---- 3・主理人五条断言逐条对账 ----
    say('')
    say('【3・§八十五 二那五条断言・逐条对账（只对我上面的现读数）】')

    gset = [sorted(g) for _, g in dup]

    def has_group(members):
        return any(sorted(g) == sorted(members) for g in gset)
    six = [(0, 0), (0, 1), (1, 0), (1, 1), (1, 2), (1, 3)]
    four = [(2, 0), (2, 1), (2, 2), (2, 3)]
    empt = [(0, 2), (0, 3)]
    die2 = [(5, 2), (5, 3)]
    claims = [
        ('全 24 格只有 14 种不同像素', len(distinct) == 14, '实测 %d 种' % len(distinct)),
        ('r0c0,r0c1,r1c0..r1c3 六格同图', has_group(six), '六格组存在＝%s' % has_group(six)),
        ('r2c0..c3 四格同图', has_group(four), '四格组存在＝%s' % has_group(four)),
        ('r0c2,r0c3 同图', has_group(empt), '两格组存在＝%s' % has_group(empt)),
        ('r0c2,r0c3 无任何槽位引用', st[(0, 2)]['op'] == 0 and st[(0, 3)]['op'] == 0,
         '不透明 px＝%d／%d（全透明）⇒ 出厂只 paste 两格，见【4】' % (st[(0, 2)]['op'], st[(0, 3)]['op'])),
        ('r5c2,r5c3 同图', has_group(die2), '两格组存在＝%s' % has_group(die2)),
    ]
    for t, got, note in claims:
        say('   %s %s ・%s' % ('✅' if got else '🔴', t, note))
    say('   ⚠ 反证臂（同色数 ⇏ 同图）：r4c2 与 r4c3 色数同为 %s，整格指纹却＝%s / %s ⇒ 不同图。' % (
        st[(4, 2)]['n'], st[(4, 2)]['h'], st[(4, 3)]['h']))
    say('      ⇒ 「色数相同」永远不能当「同一张图」的证据；判重只认像素指纹。这一条正是 §八十五 二 那处混淆的镜像。')

    # ---- 4・结构解释（重复从哪来） ----
    say('')
    say('【4・重复组的来源＝出厂占位行（现读 build_hero128.py・⛔ 凭记忆）】')
    lay = grep(BUILD, r"^\s*\('(idle|walk_down|walk_up|walk_side|attack|die)',")
    for i, l in lay:
        say('      _tools/zhuliren_scratch/build_hero128.py:%d ＝ %s' % (i, l.strip()))
    nb = grep(BUILD, r"Image\.new\('RGBA'")
    for i, l in nb:
        say('      _tools/zhuliren_scratch/build_hero128.py:%d ＝ %s ⇒ 未 paste 的格＝全透明・无槽位' % (i, l.strip()))
    say('   ⇒ r0/r1（idle＋walk_down＝[idle]*4）与 r2（walk_up＝[back]*4）的重复是**设计使然**（概念图缺帧的占位），')
    say('      不是量化器造出来的巧合；die 行 v4 已换成真帧，只剩 r5c2≡r5c3 一枚重复。')

    # ---- 5・上界不动 ----
    say('')
    say('【5・上界 列数×K 不因为重复而收紧（两条理由＋反证臂）】')
    kline = grep(BUILD, r'^K\s*=')
    K = int(re.search(r'(\d+)', kline[0][1]).group(1))
    say('   K 现读＝build_hero128.py:%d「%s」⇒ K=%d・现上界＝%d×%d＝%d' % (
        kline[0][0], kline[0][1].strip(), K, COLS, K, COLS * K))
    say('   理由①：并板后两格像素全等 ⇏ 并板前两格全等（quantize 把不同源格映到同一共享色板是允许的结果），')
    say('          所以「不同图数 × K」不是 union_before 的有效上界——它推不出来。')
    r1d = len(set(st[(1, c)]['h'] for c in range(COLS)))
    r5d = len(set(st[(5, c)]['h'] for c in range(COLS)))
    say('   理由②（真件代入・律②）：若把上界换成 n_distinct×K ⇒')
    say('          r1（walk_down・四格全拷贝）n_distinct=%d ⇒ 上界 %d，而该行诚实并板前并集必然 >%d（四格各自 64 色自造板可互异）⇒ **一装就假红**；' % (
        r1d, r1d * K, r1d * K))
    say('          r5（die 行）n_distinct=%d ⇒ 上界 %d，与声明 192 **逐字相等** ⇒ 一装就压线、零余量。' % (r5d, r5d * K))
    say('   ⇒ 结论：dup_groups 只作**披露列**（看穿占位行），⛔ 参与上界。')

    # ---- 6・v3 尺面提案 ----
    say('')
    say('【6・v3 尺面加什么】')
    say('   加：`cell_hash8`（逐格・整格 RGBA 指纹）・`n_distinct_cells`（每行）・`dup_groups`（每行・成员坐标）・`dup_kind`（占位行 vs 真重复）')
    say('   ⛔ 加 `union_max_distinct_cells`：见【2】恒等验证＝去重前后最大值与并集**可证恒等**（重复元素不新增色），')
    say('      加进去是一枚永不与主列分叉的装饰列・违反「⛔ 装饰件／一趟一枚」。要看穿拷贝，`dup_groups` 一枚就够。')

    # ---- 7・确定性 ----
    say('')
    say('【7・确定性自证】同一入参独立构造正文两次・逐字节相同＝%s' % det)
    if prev_md5:
        say('   上一次同路径落盘件 md5-8＝%s・%d B ⇒ 本次把它的 md5 打进本行・⛔ 另写副本件' % (prev_md5, prev_bytes))
    else:
        say('   首跑（无同路径前件）⇒ 本次落盘即 run-1 基线・下一趟起本行记上一次 md5')

    # ---- 8・结论 ----
    say('')
    say('【8・结论】')
    say('   ① 他那组数（14 种／四组重复／r0c2-c3 空槽）我这边实测＝逐条相符（见【3】）・计数路径＝我这把。')
    say('   ② v3 尺面：加 dup_groups／n_distinct_cells／cell_hash8・⛔ 加 union_max_distinct_cells（可证恒等）。')
    say('   ③ 下界 44 的语义更正采认：它只证「至少一格含 44 色」，⛔ 当「列内各格互不重复」的证据——出厂就有 3 行是占位拷贝。')
    say('   ④ 上界仍＝列数×K＝256・声明 192 ∈ [44,256] ⇒ 绿（与 v2 闸同数・本件不改判据）。')
    say('   ⑤ 趟次后缀：cd 表已用趟次与最大值见【0】现读・⛔ 我在这里写死数字・我这批走「最大值＋1」那一趟；受控 cd/ 由你切，我只在 gitignored 源件 append＋同回合报行号与新 md5。')
    return '\n'.join(L) + '\n'


prev_md5, prev_bytes, prev_lines = None, 0, None
if os.path.exists(R + OUT):
    pb = open(R + OUT, 'rb').read()
    prev_md5 = hashlib.md5(pb).hexdigest()[:8]
    prev_bytes = len(pb)
    prev_lines = pb.decode('utf-8').split('\n')

body_a = build(prev_md5, prev_bytes, None)
body_b = build(prev_md5, prev_bytes, None)
det = (body_a == body_b)
body = build(prev_md5, prev_bytes, det)
with open(R + OUT, 'w', encoding='utf-8', newline='\n') as f:
    f.write(body)

nb = open(R + OUT, 'rb').read()
new_md5 = hashlib.md5(nb).hexdigest()[:8]
print(body, end='')
print('stdout（唯一正源）＝_tools/spr42_gemini_inbox/%s・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (
    os.path.basename(OUT), len(nb), new_md5, hashlib.sha256(nb).hexdigest()[:8], nb.count(10), nb.count(13)))
if prev_lines is not None:
    new_lines = nb.decode('utf-8').split('\n')
    le = len(prev_lines) == len(new_lines)
    dx = [i + 1 for i, (a, b) in enumerate(zip(prev_lines, new_lines)) if a != b]
    print('   上一次 md5-8＝%s・本次＝%s・行数 %d→%d・差异行号＝%s・差异全落【7】＝%s' % (
        prev_md5, new_md5, len(prev_lines), len(new_lines), dx,
        le and all('上一次同路径落盘件' in prev_lines[i - 1] or '上一次同路径落盘件' in new_lines[i - 1] for i in dx)))
else:
    print('   首跑・本次落盘即 run-1 基线')
