# -*- coding: utf-8 -*-
# s45_r174_scale.py —— §九十六 追加「八・盘上尺度真相」（12-09 第二十趟续）
# 本回合我现扫出来的东西，比我给编程侧那张盘点单更硬，先落盘再递。
import hashlib, struct, os, collections

DOC = 'production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md'
AG = 'AGENTS.md'
FRZ = 'production/sprint-21/SPR21-FROZEN.md5'

def ident(p):
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')

# ---- 现扫三组事实（⛔ 手抄） ----
def wh(p):
    b = open(p, 'rb').read(26)
    return struct.unpack('>II', b[16:24]) if b[:8] == b'\x89PNG\r\n\x1a\n' else None

tot = 0; buck = collections.Counter(); sizes = collections.Counter(); big = []
for r, ds, fs in os.walk('resources'):
    rr = r.replace('\\', '/')
    if '/.godot' in rr: continue
    for f in fs:
        if not f.lower().endswith('.png'): continue
        p = rr + '/' + f; d = wh(p)
        if not d: continue
        tot += 1
        buck['generated/' if 'generated' in p else ('monsters/' if 'monsters' in p else ('texture\u6839' if p.count('/') == 2 else '\u5176\u5b83'))] += 1
        sizes[d] += 1
        if d[0] >= 64 and p != 'resources/texture/icon.png': big.append((d, p))
assert tot == 113, tot
assert dict(buck) == {'texture\u6839': 9, 'generated/': 83, 'monsters/': 21}, dict(buck)
top = sorted(sizes.items(), key=lambda kv: -kv[1])[:6]
print('[S] total', tot, dict(buck))
print('[S] top sizes', [(f'{w}x{h}', n) for (w, h), n in top])
print('[S] ge64', len(big))

rec = {}
for l in open(FRZ, encoding='utf-8'):
    l = l.strip()
    if l.endswith('.gd'):
        h, p = l.split(); rec[p.lstrip('*')] = h[:8]
bad = []
for p, h in rec.items():
    b = open(p, 'rb').read()
    if hashlib.md5(b).hexdigest()[:8] != h: bad.append((p, h, hashlib.md5(b).hexdigest()[:8], len(b)))
print('[S] frozen', len(rec), 'mismatch', len(bad), bad)
ok = len(rec) - len(bad)
# game_main.gd 的 CRLF
gm = open('scripts/game_main.gd', 'rb').read()
print('[S] game_main CR', gm.count(b'\r'), 'LF', gm.count(b'\n'))
assert gm.count(b'\r') == gm.count(b'\n') == 10756

# 关键常量逐字现读
import re
consts = []
for pat, f in [(r'^const TILE := .*$', 'scripts/game_main.gd'), (r'^const ZOOM := .*$', 'scripts/game_main.gd'),
               (r'^const S_CELL := .*$', 'scripts/assets.gd'), (r'^const HERO_CELL := .*$', 'scripts/assets.gd'),
               (r'^const HERO_ATLAS_CELL := .*$', 'scripts/assets.gd')]:
    t = open(f, encoding='utf-8').read().split('\n')
    hit = [l for l in t if re.match(pat, l)]
    assert len(hit) == 1, (pat, hit)
    consts.append((f, hit[0].strip()))
    print('[S]', f, hit[0].strip())
pt = open('scripts/player.gd', encoding='utf-8').read().split('\n')
hs = [i for i, l in enumerate(pt) if 'SMOKE_HERO_SCALE' in l and '\u7f3a\u7701' in l]
print('[S] player scale note line', [l.strip()[:60] for l in hs and [pt[hs[0]]]])
ag = open(AG, encoding='utf-8').read().split('\n')
a370 = [l for l in ag if '\u7cbe\u7075\u683c\u5bbd 32px' in l]
assert len(a370) == 1
print('[S] AG370', a370[0][:80])

H = ('\n### \u516b\u3001\U0001f534 \u672c\u56de\u5408\u73b0\u626b\uff1a\u76d8\u4e0a\u5c3a\u5ea6\u7684\u771f\u76f8\uff08\u6bd4\u6211\u7684\u76d8\u70b9\u5355\u66f4\u786c\uff09\n\n'
     '**\u4e00\u53e5\u8bdd\uff1a\u300c\u5168\u6808\u8fc1 128\u300d\u73b0\u5728\u662f\u4e00\u4e2a**\u6ca1\u6709\u6307\u5b9a\u8f74**\u7684\u547d\u4ee4\u3002'
     '\u76d8\u4e0a\u540c\u65f6\u5b58\u5728\u4e09\u8f74\uff0c\u4e09\u8005\u7684\u4ee3\u4ef7\u5dee\u4e24\u4e2a\u6570\u91cf\u7ea7\u3002**\n\n'
     '| \u8f74 | \u73b0\u5728\u591a\u5c11 | \u9010\u5b57\u6765\u6e90 |\n|---|---|---|\n'
     '| **\u903b\u8f91\u683c** | `16` | `' + consts[0][0] + ' \u00b7 ' + consts[0][1] + '` \u30fb `' + consts[1][1] + '` |\n'
     '| **\u65e7\u7cbe\u7075\u6e90\u683c** | `32` | `assets.gd \u00b7 ' + consts[2][1] + '` \u30fb `' + consts[3][1] + '`\uff08\u56de\u9000\u5360\u4f4d\u8def\u5f84\uff09 |\n'
     '| **\u4e3b\u89d2\u56fe\u96c6\u6e90\u683c** | **\u5df2\u7ecf\u662f 128** | `assets.gd \u00b7 ' + consts[4][1] + '` \uff08:300 `region = Rect2(c*CELL, row*CELL, CELL, CELL)`\uff09 |\n\n'
     '- \u5c4f\u4e0a\u5c3a\u5bf8\u94fe\uff1a**\u4e3b\u89d2 = 128 \u00d7 `sprite.scale 0.25` \u00d7 `ZOOM 3.0` = 96 px**\u3002'
     '\u90a3\u4e2a 0.25 \u4e0d\u662f\u5199\u6b7b\u7684\u2014\u2014`player.gd` \u91cc `_hero_scale()` \u8bfb\u73af\u5883\u53d8\u91cf '
     '`SMOKE_HERO_SCALE`\uff0c\u7f3a\u7701 `0.25`\uff0c\u6ce8\u91ca\u9010\u5b57\u81ea\u9646\uff1a\u300c**\u53ea\u591f\u5224\u526a\u5f62\u4e0e\u662f\u5426\u662f\u540c\u4e00\u4e2a\u4eba\uff0c'
     '\u4e0d\u591f\u5224\u753b\u98ce**\u300d\uff0c\u53e6\u4e00\u53d6\u503c `1.0` \u624d\u591f\u770b\u753b\u3002\u21d2 **\u4e3b\u89d2\u4eca\u5929\u5df2\u7ad9\u5728\u300c128 \u6e90\u683c + \u7f29\u5230'
     '\u539f\u6765\u5927\u5c0f\u300d\u8fd9\u6761\u8def\u4e0a**\uff0c\u800c\u4e14\u90a3\u4e2a\u6ce8\u91cc\u5199\u660e **\u26d4 \u5f71\u54cd\u78b0\u649e\uff0f\u76f8\u673a\uff08\u53ea\u52a8 sprite.scale\uff09**\u3002\n'
     '- \u26d4 **AGENTS \u00a710 \u90a3\u884c\u662f\u672a\u5151\u73b0\u7684\u88c1\u5b9a**\uff1a\u76d8\u4e0a\u539f\u6587\u5199\u300c\u7cbe\u7075\u683c\u5bbd 32px \u662f\u5b9a\u4e49 \u2192 '
     '**\u5df2\u88c1\u5347 64px\uff0c\u8d70\u7532\uff08`TILE` 16\u219232 \uff0b `ZOOM` 3.0\u21921.5 \u21d2 \u5c4f\u5e55\u4e00\u4e2a\u50cf\u7d20\u26d4 \u53d8\uff09**\u300d\u2014\u2014'
     '\u73b0\u5b9e\uff1a`TILE := 16` \u672a\u52a8\u3001`ZOOM := 3.0` \u672a\u52a8\u3002**\u90a3\u6761\u300c\u5c4f\u5e55\u4e00\u4e2a\u50cf\u7d20\u26d4 \u53d8\u300d\u7684\u914d\u5bf9\u5f8b'
     '\u662f\u5b9d\u8d35\u7684\uff08\u5b83\u7ed9\u4e86 128 \u7684\u6b63\u786e\u5199\u6cd5\uff1a\u6e90\u683c\u7ffb\u500d\u3001\u663e\u793a\u5c3a\u5bf8\u4e0d\u53d8\uff09\uff0c'
     '\u4f46\u5b83**\u58f0\u79f0\u5df2\u6267\u884c**\u800c\u76d8\u4e0a\u672a\u6267\u884c**\u2014\u2014\u672c\u6863\u4ee5\u540e\u5f15\u5b83\u53ea\u5f15\u5f8b\uff0c\u26d4 \u5f15\u300c\u5df2\u5347 64\u300d\u8fd9\u4e2a\u72b6\u6001**\u3002\n\n'
     '**\u4e8c\u3001\u300c\u5168\u6808\u300d\u7684\u771f\u5b9e\u8d26\uff1a113 \u679a PNG\uff08\u73b0\u626b `resources/**`\uff0c\u4e0d\u542b `.godot`\uff09**\n\n'
     '| \u6765\u6e90 | \u679a\u6570 | \u91cd\u51fa\u6210\u672c |\n|---|---|---|\n'
     '| `resources/texture/generated/` | **83** | **\u4f4e**\u2014\u2014\u7a0b\u5e8f\u5316\u751f\u6210\uff08\u7eaf\u6807\u51c6\u5e93\u7ed8\u5236\u5668\uff09\uff0c'
     '\u591a\u6570\u53ea\u9700\u6539\u500d\u7387\u53c2\u6570\u4e0e\u7f51\u683c\u53c2\u6570 |\n'
     '| `resources/texture/monsters/` | **21** | **\u9ad8**\u2014\u2014\u5386\u53f2\u624b\u5de5\u4ef6\uff08\u4f8b `shadow.png` 20\u00d78\uff09 |\n'
     '| `resources/texture/` \u6839 | **9** | **\u9ad8**\u2014\u2014\u4e2d\u6587\u547d\u540d\u7684\u90a3\u6279\uff1a`瓦片 64\u00d764`／`道具ui 64\u00d780`／'
     '`动态瓦片 64\u00d796`／`浮游炮 384\u00d732`／`爆炸特效 240\u00d748`／`wraithswarm 96\u00d7192` |\n\n'
     '- \u5c3a\u5bf8\u5206\u6863\u524d\u516d\uff1a**16\u00d716 = 56 \u679a**・**32\u00d732 = 27 \u679a**・32\u00d716 = 9・32\u00d740 = 3・'
     '\u2265 64 px \u5bbd\u7684**\u5171 9 \u679a**（除 `icon.png`）・\u771f 128 \u7f51\u683c**\u53ea\u6709 `hero128_atlas.png` 512\u00d7768\uff0824 \u683c @128\uff09**\u3002'
     '\u21d2 \u82e5\u6307**\u6e90\u683c\u8f74**\uff1a\u4e3b\u89d2\u5df2\u5b8c\u6210\uff0c\u5269\u4e0b\u7684\u662f 112 \u679a\uff0883 \u4f4e\u6210\u672c + 29 \u9ad8\u6210\u672c\uff09'
     '+ \u51e0\u5904\u5e38\u91cf\u3002\u82e5\u6307**\u5c4f\u4e0a\u8f74**\uff08\u753b\u9762\u771f\u7684\u53d8\u5927 8 \u500d\uff09\uff0c\u90a3\u662f\u53e6\u4e00\u4e2a\u6e38\u620f\u3002\n\n'
     '**\u4e09\u3001\u4ee3\u7801\u4fa7\u70b8\u70b8\u534a\u5f84\uff08\u73b0\u626b\uff0c\u8fdc\u5c0f\u4e8e\u6050\u672c\uff09**\uff1a`game_main.gd` \u91cc `TILE` \u5f15\u7528 **26 \u5904**\u3001'
     '\u5168\u4ed3 `ZOOM` **6 \u5904**\u3001`HERO_ATLAS_CELL`/`S_CELL`/`HERO_CELL` **16 \u5904**\u3002'
     '\u21d2 \u4ee3\u7801\u4e0d\u662f\u5899\uff0c**\u5899\u662f 29 \u679a\u624b\u5de5\u56fe**\u3002\n\n'
     '**\u56db\u3001\u968f\u624b\u6293\u5230\u7684\u4e24\u6761\u5728\u518c\u4e8b\u5b9e\u4fee\u6b63**\n'
     '- **\u51bb\u7ed3\u8868\u73b0\u8bfb = ' + str(len(rec)) + ' \u679a\uff08\u4e0d\u662f 34\uff09**\uff0c\u4e14 **\u73b0\u5728\u53ea\u6709 ' + str(ok) + ' \u679a\u76f8\u7b26**\uff0c\u4e0d\u76f8\u7b26\u7684\u6b63\u662f S45 \u52a8\u8fc7\u7684\u4e09\u4ef6\uff1a'
       + '\u3001'.join('`%s` \u5728\u518c `%s` \u2192 \u73b0 `%s`' % (p.replace('scripts/', ''), a, b) for p, a, b, _ in bad)
     + '\u3002\u21d2 \u6536\u5b98\u5237\u8868\u65f6\u8fd9\u4e09\u679a\u5fc5\u987b\u91cd\u5f55\uff1b\u800c\u6211 agent \u5b9a\u4e49\uff08`C:/Users/TangUser/.qoder/agents/\u516d\u9053\u5377\u6e38\u620f \u00b7 \u4e3b\u7406\u4eba.md`\uff0c'
       '\u73b0 `' + ident('C:/Users/TangUser/.qoder/agents/\u516d\u9053\u5377\u6e38\u620f \u00b7 \u4e3b\u7406\u4eba.md')[0] + '`\uff09:42 \u90a3\u884c\u300c34 \u4e2a `.gd` \u5168\u51bb\u7ed3\u300d\u662f**\u552f\u4e00\u8fd8\u5728\u4f20 34 \u7684\u5730\u65b9**'
       '\uff08AGENTS \u00a710 \u65e9\u628a\u5b83\u5217\u4e3a\u8fc7\u671f\u53e3\u5f84\uff0c\u662f\u6211\u81ea\u5df1\u6ca1\u8bfb\u81ea\u5df1\u5199\u7684\u8868\uff09\u3002\n'
     '- \u26a0 **`scripts/game_main.gd` \u662f CRLF\uff08CR = LF = 10756\uff09**\uff0c\u800c `assets.gd`/`player.gd` \u662f CR=0\u3002'
     '\u21d2 \u4efb\u4f55\u6279\u91cf\u6539\u5199\u5de5\u5177\u5fc5\u987b**\u9010\u4ef6\u4fdd\u4f4f\u81ea\u8eab\u884c\u5f62\u5236**\uff0c\u4e00\u628a\u5168\u90e8\u5199\u6210 LF \u5c31\u662f\u6574\u4ef6\u53d8\u5316\u3001\u51bb\u7ed3\u5168\u7ea2\u3002'
     '\u5df2\u5199\u8fdb\u76d8\u70b9\u5355\u968f\u4ee4\uff08\u4e0b\u4e00\u5c01\uff09\u3002\n\n'
     '**\u4e94\u3001\u6240\u4ee5 S46 \u7b2c\u4e00\u4ef6\u4e8b\u4e0d\u662f\u5199\u5b9e\u73b0\u5355\uff0c\u662f\u628a\u8f74\u95ee\u6e05\u695a**\uff08\u5df2\u5f00\u5224\u65ad\u680f\uff09\u3002\n\n---\n\n')

d = open(DOC, 'rb').read().decode('utf-8')
assert ident(DOC) == ('caee460a', 529430, 4014, 0), ident(DOC)
assert '### \u516b\u3001\U0001f534 \u672c\u56de\u5408\u73b0\u626b' not in d
out = d.rstrip('\n') + '\n\n' + H
open(DOC, 'wb').write(out.encode('utf-8'))
print('[W] DOC', ident(DOC))
dd = out.split('\n')
for k in ['## \u00a7\u4e5d\u5341\u516d', '### \u4e03\u3001', '### \u516b\u3001']:
    print('[V]', k, next((i for i, l in enumerate(dd) if l.startswith(k)), 'MISSING'))
for probe in ['113', '83', '21', '39 \u679a' if False else '36 \u679a\u76f8\u7b26' if False else str(ok), 'CRLF', 'SMOKE_HERO_SCALE', 'TILE := 16']:
    assert probe in out, probe
print('[V] AGENTS ident', ident(AG), ' FRZ ident', ident(FRZ))
