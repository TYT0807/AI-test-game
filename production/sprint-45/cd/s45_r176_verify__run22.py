# -*- coding: utf-8 -*-
# s45_r176_verify.py —— 第二十二趟・独立核验（12-09）
# 对象＝编程侧 K5′ 回件的六条断言（⛔ 采信自报数・全部我自己现读）
# 只读刀：零写盘（除本 log）
import re, os, hashlib, struct, subprocess

def ident(p):
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')

def T(p):
    return open(p, encoding='utf-8', errors='replace').read()

def hits(p, pat, flags=0):
    return [(i + 1, l.strip()) for i, l in enumerate(T(p).split('\n')) if re.search(pat, l, flags)]

GM, PL, AS, WD = 'scripts/game_main.gd', 'scripts/player.gd', 'scripts/assets.gd', 'scripts/weapons.gd'
ALL = [os.path.join('scripts', f) for f in sorted(os.listdir('scripts')) if f.endswith('.gd')]

print('=== V1 敌族群有没有「倍数口」（region / scale） ===')
af = hits(GM, r'add_frame\(') + hits(AS, r'add_frame\(')
print('[V1] add_frame 命中', len(af), af[:4])
for f in ALL:
    s = hits(f, r'sprite\.scale|\.scale = Vector2|set_scale\(')
    if s and ('monster' in f or 'enemy' in f or 'ally' in f or 'game_main' in f or 'weapons' in f):
        print('[V1]', f, len(s), s[:3])
reg = {f: len(hits(f, r'\.region\s*=|AtlasTexture')) for f in ALL if hits(f, r'\.region\s*=|AtlasTexture')}
print('[V1] 用 region/AtlasTexture 的件', reg)

print('\n=== V2 瓦片：TileSet 是否代码构建 + TILE + 碰撞 ±8 ===')
seg = T(GM).split('\n')
for a in (5185, 5215):
    pass
for i in range(5185, 5215):
    if i < len(seg) and seg[i].strip():
        print('  %5d %s' % (i + 1, seg[i][:88]))
print('[V2] tile_size / texture_region_size / ±8 计数：',
      len(hits(GM, r'tile_size')), len(hits(GM, r'texture_region_size')), len(hits(GM, r'VECTOR2I?\(8, 8\)|Vector2\(-8|\u00b18')))

print('\n=== V3 发射物 region 与 scale ===')
for f in [WD, 'scripts/bullet.gd', AS, GM]:
    if not os.path.exists(f): continue
    r = hits(f, r'Rect2\(34,\s*2,\s*12,\s*18\)|scale = 0\.9|0\.9$')
    print('[V3]', f, r[:4])

print('\n=== V4 UI 是否 CanvasLayer（不吃 zoom） ===')
for f in ALL:
    c = hits(f, r'CanvasLayer|layer = \d')
    if c: print('[V4]', f, len(c), c[:2])

print('\n=== V5 全部 39 枚冻结件 + 全仓 scripts 的 CRLF 真相 ===')
crlf = []
for f in ALL:
    b = open(f, 'rb').read()
    cr, lf = b.count(b'\r'), b.count(b'\n')
    if cr: crlf.append((f, cr, lf, cr == lf))
print('[V5] scripts/*.gd 总数', len(ALL), '带 CR 的件', len(crlf))
for x in crlf: print('   ', x)
print('[V5] weapons.gd', ident(WD))

print('\n=== V6 project icon 与 icon.png 引用面 ===')
pj = T('project.godot')
print('[V6] project.godot 里 icon 行', [l.strip() for l in pj.split('\n') if 'icon' in l.lower()])
stemcnt = []
SC = [os.path.join('scene', x) for x in os.listdir('scene') if x.endswith('.tscn')]
for f in ALL + SC:
    if 'icon' in T(f).lower(): stemcnt.append(f)
print('[V6] 文本里出现 icon 的件', stemcnt[:6], '共', len(stemcnt))

print('\n=== V7 计数两种口径并报（血账 39 双向律） ===')
def count(pat, files):
    lines = sum(len(hits(f, pat)) for f in files)
    occ = sum(len(re.findall(pat, T(f))) for f in files)
    return lines, occ
for pat in [r'\bTILE\b', r'\bZOOM\b', r'HERO_ATLAS_CELL|S_CELL|HERO_CELL']:
    print('[V7] %-28s \u547d\u4e2d\u884c %2d / \u51fa\u73b0\u6b21 %2d' % (pat, count(pat, ALL)[0], count(pat, ALL)[1]))
print('[V7] game_main \u5185 TILE: \u884c %d / \u6b21 %d' % count(r'\bTILE\b', [GM]))

print('\n=== V8 \u5b83\u81ea\u62a5\u7684 8 \u4ef6\u4ea7\u7269\u662f\u5426\u771f\u5728\u76d8 ===')
D = '_tools/s45v6_scale128'
if os.path.isdir(D):
    fs = sorted(os.listdir(D))
    print('[V8] %s \u5171 %d \u4ef6' % (D, len(fs)))
    for f in fs:
        print('   ', ident(os.path.join(D, f)), f)
    py = [f for f in fs if f.endswith('.py')]; lg = [f for f in fs if f.endswith('.log')]
    print('[V8] py/log \u662f\u5426\u6210\u5bf9: py=%d log=%d' % (len(py), len(lg)))
    for f in py:
        stem = f[:-3]
        mate = [x for x in lg if x.startswith(stem)]
        if not mate: print('   \u26a0 \u65e0\u914d\u5bf9 log:', f)
else:
    print('[V8] \U0001f534 \u76ee\u5f55\u4e0d\u5b58\u5728', D)

print('\n=== V9 \u5b83\u7ed9\u7684\u884c\u53f7\u662f\u5426\u5750\u5f97\u4f4f\uff08\u884c\u53f7\u8150\u70c2\u5f8b\uff09 ===')
print('[V9] assets.gd HERO_ATLAS_CELL \u884c', [i for i, l in enumerate(T(AS).split('\n')) if 'HERO_ATLAS_CELL := ' in l])
print('[V9] player.gd SMOKE_HERO_SCALE / _hero_scale \u884c',
      [i for i, l in enumerate(T(PL).split('\n')) if 'SMOKE_HERO_SCALE' in l or 'func _hero_scale' in l])
print('[V9] player.gd 265 \u9644\u8fd1:', repr(T(PL).split('\n')[264][:70]))
