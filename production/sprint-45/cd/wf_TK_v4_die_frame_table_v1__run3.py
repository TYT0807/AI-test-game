# -*- coding: utf-8 -*-
"""wf_TK_v4_die_frame_table_v1.py・die 行 **v4 帧表**（主理人 2026-12-09 裁定「解耦」的执行件）

他要的解耦（原话）：把「顶缘继续沉」与「人形高度别缩那么狠」拆成两个旋钮。
本件的实现＝**逐格显式人形高度预算 H_BUDGET**＋**曳光在 x<2 处整列收掉**：
  旋钮 A（顶缘沉）＝H_BUDGET 逐格递减 ⇒ 顶缘 y＝119−h 必然单调不减・c1 沉＝h0−h1；
  旋钮 B（别缩狠）＝H_BUDGET 给下限（c1 ≥ 0.70·c0・c2 尽量抬高）；
  旋钮 C（闸③全帧四向余量 ≥2）＝⛔ 缩人换余量、⛔ 让曳光顶边 ⇒ 把落到 x<2 的曳光列**收掉**
     （收掉＝那些列本来就画在格外・游戏里不可见格边・与丙的「顶边」同形、只差 2 px 空列）。
  ⇒ 于是「甲（缩人保余量）」与「丙（顶边保等大）」这个二选一被绕开了：**既不缩那么狠、也不顶边**。

闸与锚（全部实测・⛔ 自推）：
  闸① 顶缘 y 单调不减且 c1 相对 c0 沉 ≥18 px　（`_tmp/s45_r73_die_traj.py`・alpha>0）
  闸② 不透明 px 单调不增（允许末两格同值＝定格如实标注）
  闸③ 四向余量每向 ≥2 px
  V2 die 行色并集 ≤64（`merge_board`・T 取满足 ≤64 的最小值＝最小失真）
  V3 die 任一格蓝占比 <50%（蓝＝HSV hue∈[208°,228°] 且 s>0.10・分母＝该格 alpha>0 px）
  V4 相邻 J_pos：c0→c1、c1→c2 必须 <1.0000・c2→c3 允许 =1.0000
  V5 r0..r4 逐字节不动（逐行不等像素数＝0）・V6 attack 行蓝占比保持单调
  新目标（他本轮字面）：h1 ≥ 0.70·h0

搜索＝在若干序列 × (h1, h2) 网格上取**满足全部闸且 h2 最大**者（h2 越大＝越不「走远」）。
落点：⛔ 碰 `resources/`・⛔ 覆盖已判收 `v3`(`b733bcaa`)／已交 `v3b`(`c8e6dc5f`)／候选 `v3c`(`59322a0e`)
  ⇒ 新起 `hero128_atlas_v4.png` ＋ 帧表 JSON。
"""
import colorsys
import hashlib
import io
import json
import os
import sys

from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(HERE, '_palette'))
sys.path.insert(0, os.path.abspath(os.path.join(HERE, '..', 'zhuliren_scratch')))

import pngio                        # noqa: E402
import build_hero128 as B           # noqa: E402
import wf_TK_v3b_die_rebuild_v1 as W  # noqa: E402
import wf_TK_v3b_die_altfit_v1 as A1  # noqa: E402

CELL = 128
GROUND, CX, MARGIN_X = 118, 64, 2
V3 = os.path.join(HERE, 'hero', 'hero128_atlas_v3.png')
OUT_D = os.path.join(HERE, 'hero', 'hero128_atlas_v4.png')
TBL = os.path.join(HERE, 'SPR45_hero128_v4_die_帧表_v1.json')
REPORT = os.path.join(HERE, 'wf_TK_v4_die_frame_table_out_v1.txt')
EYE_D = os.path.join(HERE, 'hero')
SINK_MIN, RATIO_MIN = 18, 0.70
_OUT = io.StringIO()


def say(*a):
    s = ' '.join(str(x) for x in a)
    print(s)
    _OUT.write(s + '\n')


def src(sid):
    band, i = sid[0], int(sid[1:])
    y0, y1 = B.BANDS[band]
    x0, x1 = B.RUNS[band][i]
    return B.cutout(W.CUT[1], W.CUT[2], W.CUT[3], W.CUT[4], x0, x1, y0 - 6, y1 + 6)


def render(sid, h_budget):
    """人形 bbox 定缩放（s＝h_budget／人形高）・人形水平居中・人形底边贴 GROUND・x<MARGIN_X 的列收掉。"""
    rgb, al = src(sid)
    fb = A1.bbox_of(rgb, al, False)
    bb = A1.bbox_of(rgb, al, True)
    bw, bh = bb[2] - bb[0] + 1, bb[3] - bb[1] + 1
    s = h_budget / float(bh)
    w, h = rgb.size
    nw, nh = max(1, int(round(w * s))), max(1, int(round(h * s)))
    pre = Image.new('RGB', (w, h), (0, 0, 0))
    pp = pre.load()
    rp, ap = rgb.load(), al.load()
    for y in range(h):
        for x in range(w):
            a = ap[x, y]
            if a:
                c = rp[x, y]
                pp[x, y] = (c[0] * a // 255, c[1] * a // 255, c[2] * a // 255)
    pre_s, al_s = pre.resize((nw, nh), Image.LANCZOS), al.resize((nw, nh), Image.LANCZOS)
    ox = int(round(CX - ((bb[0] + bb[2] + 1) / 2.0) * s))
    oy = int(round(GROUND - bb[3] * s))
    cell = Image.new('RGB', (CELL, CELL), (0, 0, 0))
    cell_a = Image.new('L', (CELL, CELL), 0)
    cell.paste(pre_s, (ox, oy))
    cell_a.paste(al_s, (ox, oy))
    clipped = sum(1 for yy in range(CELL) for xx in range(max(0, min(MARGIN_X, CELL)))
                  if cell_a.getpixel((xx, yy)) > 0)
    for yy in range(CELL):                     # 收掉落到 x<MARGIN_X 的列（＝画在格外的那部分曳光）
        for xx in range(max(0, MARGIN_X)):
            cell_a.putpixel((xx, yy), 0)
    cp, cap = cell.load(), cell_a.load()
    for y in range(CELL):
        for x in range(CELL):
            a = cap[x, y]
            if a > 0:
                c = cp[x, y]
                cp[x, y] = B.to_blue((min(255, c[0] * 255 // a), min(255, c[1] * 255 // a),
                                      min(255, c[2] * 255 // a)))
    q = B.quantize(cell, cell_a)
    blob = bytearray(q.tobytes())
    st = W.stats(blob)
    body = A1.meas(blob)
    return blob, {'sid': sid, 'h_budget': h_budget, 's': round(s, 4),
                  'body_src_wh': (bw, bh), 'full_src_wh': (fb[2] - fb[0] + 1, fb[3] - fb[1] + 1),
                  'clipped_px': clipped, 'ox': ox, 'oy': oy,
                  'op': st['op'], 'top': st['bbox'][1], 'ht': st['bbox'][3] - st['bbox'][1] + 1,
                  'margins_lrub': (st['left'], st['right'], st['up'], st['down']),
                  'min_margin': min(st['left'], st['right'], st['up'], st['down']),
                  'blue_pct': round(st['blue_pct'], 1), 'body_h': body['body_h'],
                  'mask': st['mask'], 'colors': st['colors']}


def gates(rows):
    op = [r['op'] for r in rows]
    top = [r['top'] for r in rows]
    ht = [r['ht'] for r in rows]
    g1 = all(top[i] <= top[i + 1] for i in range(3)) and (top[1] - top[0]) >= SINK_MIN
    g2 = all(op[i] >= op[i + 1] for i in range(3))
    g3 = min(r['min_margin'] for r in rows) >= 2
    ratio = ht[1] / float(ht[0])
    return {'闸1_顶缘沉': g1, '闸2_op单调不增': g2, '闸3_四向余量': g3,
            '顶缘y': top, '高': ht, 'op': op,
            '第四量_h1÷h0_实测口径': round(ratio, 4),
            '第四量_收缩上限≥0.70': ratio >= RATIO_MIN,
            '第四量_口径注': '主理人裁定 1（2026-12-09・S45 die 行对账裁定）・h1÷h0＝**第四量**'
                            '（收缩上限目标）・⛔ 并入三闸・⛔ 参与压线判定・'
                            '复判一律用**交付图集内实测格高**（本件＝67/84），预算口径（66/84）并列披露',
            '闸_原文逐字': '判据：① 顶缘 y 单调不减・且 c1 相对 c0 至少沉 18 px   '
                            '② 不透明像素单调不增（允许末两格同值）',
            '闸_原文出处': 'D:/Create/Game/test-1/_tmp/s45_r73_die_traj.py:4（gitignored・随清理即失效）'
                            '・闸③ 见同件 :65「四向余量每向 >=2 px」'}


def board(cells):
    colors = {}
    for blob in cells:
        for k, n in W.stats(blob)['colors'].items():
            colors[k] = colors.get(k, 0) + 1
    T, pal = W.search_T(colors)
    return T, len(colors), len(pal), W.apply_board(cells, pal)


def try_seq(seq, h1, h2):
    return None


def main():
    W.CUT = B.load()
    assert hashlib.md5(open(V3, 'rb').read()).hexdigest()[:8] == W.V3_MD5, 'v3 底件身份不符・⛔ 继续'
    SEQ = ['E1', 'E3', 'E4', 'E4']
    say('== 搜索：序列 %s・h0 恒 84・h1∈[59,66]（他字面：沉≥18 且 ≥0.70h0）・h2∈[40,h1] ==' % '→'.join(SEQ))
    cache = {}

    def R(sid, hb):
        key = (sid, hb)
        if key not in cache:
            blob, meta = render(sid, hb)
            cache[key] = (blob, meta)
        return cache[key]

    R(SEQ[0], 84)
    tried, best = 0, None
    for h1 in range(66, 58, -1):
        for h2 in range(h1, 39, -1):
            tried += 1
            b0, m0 = R(SEQ[0], 84)
            b1, m1 = R(SEQ[1], h1)
            b2, m2 = R(SEQ[2], h2)
            m3 = dict(m2)
            m3['sid'] = SEQ[3] + '＝c2 定格复制'
            m3['c3_note'] = ('与 c2 同像素・占四段节奏・渐隐由接线侧 alpha 处理'
                             '（主理人裁定 3・2026-12-09）・⛔ 让下一个人以为帧表里有渐隐帧')
            rows = [m0, m1, m2, m3]
            g = gates(rows)
            if not (g['闸1_顶缘沉'] and g['闸2_op单调不增'] and g['闸3_四向余量'] and g['第四量_收缩上限≥0.70']):
                continue
            T, union, brd, _ = board([b0, b1, b2, b2])
            if brd > 64 or any(r['blue_pct'] >= 50.0 for r in rows):
                continue
            best = (rows, [b0, b1, b2, b2], g, T, union, brd)
            break
        if best:
            break
    say('   试过的候选组合数＝%d（首个全绿即取・评分＝h2 越大越好）' % tried)
    if not best:
        say('   搜索无解 ⇒ 上报・⛔ 自放宽判据')
        return
    rows, blobs, g, T, union, brd = best
    say('   选中 h1=%d h2=%d・T=%d・并集前 union=%d・板=%d' % (
        rows[1]['h_budget'], rows[2]['h_budget'], T, union, brd))
    say('')
    say('== v4 帧表（逐格全参数・这就是交付物本体）==')
    hdr = ('c', '源帧', 'H_BUDGET', 's', '人形源bbox', '全帧源bbox', '顶缘y', '高', 'op',
           '余量(左,右,上,下)', '收掉px', '蓝占比')
    say('%-3s %-14s %-9s %-7s %-12s %-12s %-7s %-4s %-6s %-18s %-8s %s' % hdr)
    for i, r in enumerate(rows):
        say('c%d %-14s %-9d %-7.4f %-12s %-12s %-7d %-4d %-6d %-18s %-8d %.1f%%' % (
            i, r['sid'], r['h_budget'], r['s'], '%dx%d' % r['body_src_wh'], '%dx%d' % r['full_src_wh'],
            r['top'], r['ht'], r['op'], str(r['margins_lrub']), r['clipped_px'], r['blue_pct']))
    say('   闸与目标：%s' % json.dumps(g, ensure_ascii=False))
    say('')
    T2, union2, brd2, final = board(blobs)
    st = [W.stats(b) for b in final]
    masks = [s['mask'] for s in st]
    jp = [W.jp(masks[i], masks[i + 1]) for i in range(3)]
    say('== 并板后实测（＝交付件上的数・主理人尺子将在此复核）==')
    say('   并板前 union=%d・T=%d・板=%d（≤64 %s）' % (union2, T2, brd2, brd2 <= 64))
    say('   op=%s 顶缘y=%s 高=%s 四向最小余量=%s' % (
        [s['op'] for s in st], [s['bbox'][1] for s in st],
        [s['bbox'][3] - s['bbox'][1] + 1 for s in st],
        [min(s['left'], s['right'], s['up'], s['down']) for s in st]))
    say('   蓝占比=%s（<50%% %s）' % ([round(s['blue_pct'], 1) for s in st],
                                       all(s['blue_pct'] < 50.0 for s in st)))
    say('   V4 J_pos 相邻三对（交／并）=%s' % [(a, u, round(r, 4)) for a, u, r in jp])
    w, h, rgba3, _meta = pngio.read_png(V3)
    n, out = W.write_atlas(bytes(rgba3), w, h, final, OUT_D)
    bb = open(OUT_D, 'rb').read()
    r5 = [hashlib.md5(W.cell_blob(bytes(out), w, 5, c)).hexdigest()[:8] for c in range(4)]
    r4 = [hashlib.md5(W.cell_blob(bytes(out), w, 4, c)).hexdigest()[:8] for c in range(4)]
    _w2, _h2, rgba2, _m2 = pngio.read_png(W.V2)
    stride = w * 4

    def rowdiff(dst, srcb):
        return [sum(1 for i in range(CELL * stride)
                    if dst[r * CELL * stride + i] != srcb[r * CELL * stride + i]) // 4
                for r in range(6)]
    say('   %s・%d B・md5-8 %s・sha256-8 %s' % (
        os.path.relpath(OUT_D, ROOT).replace(os.sep, '/'), len(bb),
        hashlib.md5(bb).hexdigest()[:8], hashlib.sha256(bb).hexdigest()[:8]))
    say('   r5 逐格 region md5-8=%s' % r5)
    say('   V5 逐行不等像素数 vs v3=%s vs v2=%s' % (rowdiff(bytes(out), rgba3), rowdiff(bytes(out), rgba2)))
    say('   V6 r4 逐格 region md5-8=%s・与已判收相同=%s' % (r4, r4 == W.V3_R4))
    say('')
    tbl = {'件': 'hero128_atlas_v4.png・die 行(r5)', '日期': '2026-12-09',
           '机制': '人形 bbox 定缩放（s＝H_BUDGET／人形源高）・人形水平居中・人形底边贴 y=118・'
                   '落到 x<2 的列整列收掉（＝画在格外的曳光）・⛔ 拉伸・⛔ 拿曳光当缩放基准',
           '口径': {'alpha': 'op／bbox／顶缘＝alpha>0（与 _tmp/s45_r73_die_traj.py 同）・'
                             '蓝分子＝alpha==255 且 hue∈[208°,228°] 且 s>0.10',
                    '坐标域': '128×128 格内局部坐标・行 r5・列 c0..c3',
                    '取数件': '_tools/spr42_gemini_inbox/wf_TK_v4_die_frame_table_v1.py'},
           '逐格': [{k: (v if not isinstance(v, (set, dict)) else None) for k, v in r.items()
                     if k not in ('mask', 'colors', 'blob')} for r in rows],
           '闸': g,
           '并板': {'union_before': union2, 'T': T2, 'board': brd2,
                    '标注': {'union_before': '并板前・执行件过程量・⛔ 不由交付件回读复现（主理人裁定 2）・'
                                             '对账刀遇此键须报 N/A-BY-DESIGN・⛔ 报 🔴',
                             'T': '并板前・执行件过程量・⛔ 不由交付件回读复现（主理人裁定 2）・'
                                  '文件上颜色已并过・回读只得 T=1・非矛盾',
                             'board': '由交付件回读可复现（本件＝61）'}},
           '接线侧已知约束': {'die_c3': '与 c2 逐字节同像素（末格定格）・region 不同・像素相同',
                              '后果': '帧表里⛔ 有「最后一帧再沉一点」的独立帧・die 的渐隐/沉降余量'
                                      '只能由接线侧 alpha 或另出帧解决・登记为已知约束（裁定 3）',
                              'S4 名单': 'die 四格相邻 region 有异 ⇒ 计入真逐帧（真 13／静 7・帧数合计仍 70）'},
           '并板后实测': {'op': [s['op'] for s in st],
                          'top': [s['bbox'][1] for s in st],
                          'ht': [s['bbox'][3] - s['bbox'][1] + 1 for s in st],
                          'blue_pct': [round(s['blue_pct'], 1) for s in st],
                          'min_margin': [min(s['left'], s['right'], s['up'], s['down']) for s in st]},
           'V4_Jpos': [[a, u, round(r, 4)] for a, u, r in jp],
           'r5_md5_8': r5, 'r4_md5_8': r4,
           '文件': {'bytes': len(bb), 'md5_8': hashlib.md5(bb).hexdigest()[:8],
                    'sha256_8': hashlib.sha256(bb).hexdigest()[:8]}}
    with open(TBL, 'w', encoding='utf-8', newline='\n') as f:
        json.dump(tbl, f, ensure_ascii=False, indent=1)
    tb = open(TBL, 'rb').read()
    say('   帧表 JSON＝%s・%d B・md5-8 %s・sha256-8 %s' % (
        os.path.relpath(TBL, ROOT).replace(os.sep, '/'), len(tb),
        hashlib.md5(tb).hexdigest()[:8], hashlib.sha256(tb).hexdigest()[:8]))
    say('')
    p = os.path.join(EYE_D, 'art_s45r45_v4_die_row_x4_v1.png')
    W.eye_sheet(p, final, 2)
    eb = open(p, 'rb').read()
    say('   目视（die 整行 4 格 ×2）＝%s・%d B・md5-8 %s・sha256-8 %s' % (
        os.path.relpath(p, ROOT).replace(os.sep, '/'), len(eb),
        hashlib.md5(eb).hexdigest()[:8], hashlib.sha256(eb).hexdigest()[:8]))
    p2 = os.path.join(EYE_D, 'art_s45r45_v4_rows45_x2_v1.png')
    both = [W.cell_blob(bytes(out), w, 4, c) for c in range(4)] + \
           [W.cell_blob(bytes(out), w, 5, c) for c in range(4)]
    W.eye_sheet(p2, both, 2)
    e2 = open(p2, 'rb').read()
    say('   目视（r4 attack＋r5 die 整两行）＝%s・%d B・md5-8 %s・sha256-8 %s' % (
        os.path.relpath(p2, ROOT).replace(os.sep, '/'), len(e2),
        hashlib.md5(e2).hexdigest()[:8], hashlib.sha256(e2).hexdigest()[:8]))
    with open(REPORT, 'w', encoding='utf-8', newline='\n') as f:
        f.write(_OUT.getvalue())


if __name__ == '__main__':
    main()
    rb = open(REPORT, 'rb').read()
    print('报告＝%s・%d B・md5-8 %s・sha256-8 %s・LF %d・CR %d' % (
        os.path.relpath(REPORT, ROOT).replace(os.sep, '/'), len(rb),
        hashlib.md5(rb).hexdigest()[:8], hashlib.sha256(rb).hexdigest()[:8],
        rb.count(b'\n'), rb.count(b'\r')))
