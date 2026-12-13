# -*- coding: utf-8 -*-
# s45_r174b_renum.py —— 同趟自纠：§九十六 小标题断号（五 → 七）改为连续
import hashlib
DOC = 'production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md'
def ident(p):
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')
d = open(DOC, 'rb').read().decode('utf-8')
assert ident(DOC) == ('1219524d', 533361, 4048, 0), ident(DOC)
s = d.index('## \u00a7\u4e5d\u5341\u516d')
seg = d[s:]
a = '### \u4e03\u3001\u672c\u8d9f\u7684\u4e24\u6b21\u5916\u53d1'
b = '### \u516b\u3001\U0001f534 \u672c\u56de\u5408\u73b0\u626b'
assert seg.count(a) == 1 and seg.count(b) == 1
seg2 = seg.replace(a, '### \u516d\u3001\u672c\u8d9f\u7684\u4e24\u6b21\u5916\u53d1', 1).replace(
    b, '### \u4e03\u3001\U0001f534 \u672c\u56de\u5408\u73b0\u626b', 1)
assert len(seg2) == len(seg)
out = d[:s] + seg2
open(DOC, 'wb').write(out.encode('utf-8'))
print('[W] DOC', ident(DOC))
L = out.split('\n'); i0 = next(i for i, l in enumerate(L) if l.startswith('## \u00a7\u4e5d\u5341\u516d'))
print('[V] subs', [(k, [i for i in range(i0, len(L)) if L[i].startswith('### ' + k)]) for k in
      ['\u4e94\u3001', '\u516d\u3001', '\u4e03\u3001', '\u516b\u3001']])
# \u5176\u5b83\u6bb5\u843d\u91cc\u7684\u300c\u00a7\u4e5d\u5341\u516d \u00b7 \u56db\u300d\u5f15\u7528\u4ecd\u6709\u6548\uff1a
print('[V] \u5f15\u7528\u300c\u00a7\u4e5d\u5341\u516d \u00b7 \u56db\u300d', out.count('\u00a7\u4e5d\u5341\u516d \u00b7 \u56db'))
