# -*- coding: utf-8 -*-
# s45_r182_wfr5.py —— 帧表工坊 v5 回件的独立复现（只读，不写盘）
import hashlib, os, re, glob

ROOT = 'D:/Create/Game/test-1'
os.chdir(ROOT)


def ident(p):
    if not os.path.exists(p):
        return None
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')


print('[A] \u5b83\u81ea\u62a5\u7684\u4e09\u4ef6\uff0c\u6211\u81ea\u5df1\u73b0\u626b')
claims = [
    ('\u70b9\u5355', 'production/sprint-45/SPR45_\u70b9\u5355\u5e27\u8868\u5de5\u574a_die\u884c\u6574\u884c\u56de\u7089_v1.md', ('6b771ba4', 6956, 82)),
    ('\u53d1\u5355\u4ef6 v1', '_tools/spr42_gemini_inbox/SPR45_\u70b9\u5355\u56de\u4ef6_die\u884c\u56de\u7089_\u53d1\u5355\u4ef6_v1.md', ('31480db7', 20882, 180)),
]
for label, p, c in claims:
    x = ident(p)
    print('    %-9s %s' % (label, '\u26d4 \u4e0d\u5728\u76d8: ' + p if x is None else '%s / %d B / LF %d / CR %d' % x))
    if x:
        print('             \u81ea\u62a5 %s / %d / LF %d \u2192 \u76f8\u7b26=%s' % (c[0], c[1], c[2], x[0] == c[0] and x[1] == c[1] and x[2] == c[2]))
hits = glob.glob('_tools/**/wf_TK_v5*', recursive=True) + glob.glob('production/**/wf_TK_v5*', recursive=True)
print('    wf_TK_v5 \u5200\u641c\u7d22 ->', hits or '\u26d4 \u65e0\u4efb\u4f55\u547d\u4e2d')
for h in hits:
    print('      ', h, ident(h))

print()
print('[B] T10 \u4e0e\u4e24\u7968\u6253\u67b6\u7684**\u539f\u6587**')
p = claims[0][1]
L = open(p, 'rb').read().decode('utf-8').split('\n')
print('    \u70b9\u5355\u603b\u884c', len(L))
for i, l in enumerate(L):
    if re.search(r'(T10|127|x_?0|x_?1|\u5de6\u7f18|\u53f3\u7f18|\u5411\u0057\u5de6|\u5de6\u5012)', l):
        print('    :%d %s' % (i + 1, l[:210]))

print()
print('[C] \u88c1\u5b9a 3\uff08die \u672b\u683c\u5b9a\u683c\u590d\u5236\uff09\u7684\u6b63\u6587\u4e0e\u5b83\u7684\u73b0\u72b6')
DOC = 'production/sprint-45/SPR45_\u88c1\u5b9a_\u751f\u56fe\u4e2d\u8f6c\u7ad9\u51c6\u5165\u4e0e\u9996\u5355_v1.md'
D = open(DOC, 'rb').read().decode('utf-8').split('\n')
for i, l in enumerate(D):
    if re.search(r'(\u88c1\u5b9a\s*3|\u5b9a\u683c\u91cd\u590d|\u5b9a\u683c\u672b|\u9010\u5b57\u8282\u590d\u5236)', l):
        print('    DOC:%d %s' % (i + 1, l[:220]))
print('    --- assets.gd \u91cc\u90a3\u53e5\uff08\u73b0\u8bfb\uff09')
A = open('scripts/assets.gd', 'rb').read().decode('utf-8').split('\n')
for i, l in enumerate(A):
    if '\u5b9a\u683c\u91cd\u590d' in l or 'HERO_ATLAS_SPREAD' in l:
        print('    assets:%d %s' % (i + 1, l[:180]))

print()
print('[D] \u5b83\u8bf4\u7684\u4e24\u679a\u9a8c\u5200\u6837\u4ef6 md5 \u662f\u5426\u5bf9\u5f97\u4e0a\u76d8')
for f, want in [('resources/texture/hero128_atlas.png', 'c8e6dc5f'),
                ('production/sprint-45/cd/hero128_atlas_v4__run1.png', '4dc9d24b')]:
    x = ident(f)
    print('    %-56s %s  \u671f\u671b %s \u2192 %s' % (f, x[0] if x else '\u26d4 \u7f3a', want,
                                              '\u2713' if x and x[0] == want else '\u26d4'))
