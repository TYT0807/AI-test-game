import io
import json
import ast
import collections

AUD = '_tools/spr42_gemini_inbox/audit_frame_table.py'
BASE = '_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json'
TAB = '_tools/spr47_art/trials_s47_v2/tables/'

src = io.open(AUD, encoding='utf-8').read()
tree = ast.parse(src)
NAMED = PRIMS = MAX_COLORS = None
FLOOR = None
for node in tree.body:
    if isinstance(node, ast.Assign):
        for tg in node.targets:
            if isinstance(tg, ast.Name):
                if tg.id == 'NAMED':
                    NAMED = {k: tuple(v) for k, v in ast.literal_eval(node.value).items()}
                elif tg.id == 'PRIMS':
                    PRIMS = {k: tuple(v) for k, v in ast.literal_eval(node.value).items()}
                elif tg.id == 'MAX_COLORS':
                    MAX_COLORS = ast.literal_eval(node.value)
                elif tg.id == 'FLOOR':
                    FLOOR = ast.literal_eval(node.value)
print('== 旧尺字面（ast 从盘上现读）・%s ==' % AUD)
print('   NAMED %d 枚=%s' % (len(NAMED), ' '.join('%s%s' % (k, '' if k == 'CLR' else str(NAMED[k][:3])) for k in NAMED)))
print('   PRIMS %s' % PRIMS)
print('   MAX_COLORS=%s ・FLOOR=%s' % (MAX_COLORS, FLOOR))
for ln in src.split('\n'):
    if "op.get('t')" in ln or 'PRIMS[t]' in ln or 'COLOR_NAMES' in ln:
        print('   字面: %s' % ln.strip()[:120])

B = json.load(io.open(BASE, encoding='utf-8'))
slots = B['slots']
print('\n== 层③ 65 槽表色名字符集 ==')
ascii_only = [s['name'] for s in slots if all(ord(c) < 128 for c in s['name'])]
has_ascii = [s['name'] for s in slots if any(ord(c) < 128 and c.isalnum() for c in s['name'])]
print('   槽数=%d ・纯 ascii 槽名=%d %s ・名内含 ascii 字母数字的=%d %s'
      % (len(slots), len(ascii_only), ascii_only, len(has_ascii), has_ascii))
print('   MAX_COLORS(旧尺)=%d ・65 槽表实槽=%d ・差=%d'
      % (MAX_COLORS, len(slots), len(slots) - MAX_COLORS))


def d(a, c):
    return sum((x - y) ** 2 for x, y in zip(a[:3], c)) ** 0.5


print('\n== 层③ 英文契约名 -> 65 槽表最近邻（欧氏 RGB）==')
worst = 0.0
exact = 0
for en, rgb in sorted(NAMED.items()):
    if en == 'CLR':
        continue
    best = min(slots, key=lambda s: d(rgb, s['rgb']))
    dd = d(rgb, best['rgb'])
    if list(rgb[:3]) == list(best['rgb']):
        exact += 1
    worst = max(worst, dd)
    print('   %-9s %3d,%3d,%3d -> %-6s %s %3d,%3d,%3d  d=%5.1f %s'
          % (en, rgb[0], rgb[1], rgb[2], best['name'], best['hex'],
             best['rgb'][0], best['rgb'][1], best['rgb'][2], dd,
             '逐字命中' if list(rgb[:3]) == list(best['rgb']) else ''))
print('   逐字命中合计=%d/%d ・最大偏离=%.1f' % (exact, len(NAMED) - 1, worst))


print('\n== 层①② 本批六表字面 ==')
topkeys = None
opcount = collections.Counter()
used = collections.Counter()
for k in ['bell_a2', 'bell_v2', 'tile_v2_a', 'tile_v2_b', 'tile_v2_c', 'tile_v2_d']:
    dd2 = json.load(io.open(TAB + 'GEN_%s.json' % k, encoding='utf-8'))
    if topkeys is None:
        topkeys = list(dd2.keys())
    for o in dd2['ops']:
        opcount[o['op']] += 1
        if 'c' in o:
            used[o['c']] += 1
print('   顶层键=%s ・有 frames 包装=%s' % (topkeys, 'frames' in topkeys))
print('   图元分布=%s 合计=%d' % (dict(opcount), sum(opcount.values())))
extra = set()
for k in ['bell_a2', 'bell_v2', 'tile_v2_a', 'tile_v2_b', 'tile_v2_c', 'tile_v2_d']:
    dd2 = json.load(io.open(TAB + 'GEN_%s.json' % k, encoding='utf-8'))
    for o in dd2['ops']:
        t = o['op']
        extra |= (set(o.keys()) - {'op'}) - set(PRIMS[t])
print('   超出 PRIMS 声明的多余键=%s' % (sorted(extra) if extra else '无'))
names = sorted(used)
inset = set(s['name'] for s in slots)
print('   本批调用色名 %d 枚・全部在 65 槽表内=%s' % (len(names), all(n in inset for n in names)))
print('   清单=%s' % ' '.join(names))
print('   与旧尺 COLOR_NAMES(%d 枚) 的交集=%s'
      % (len(set(NAMED) - {'CLR'}), sorted(set(names) & (set(NAMED) - {'CLR'}))))
