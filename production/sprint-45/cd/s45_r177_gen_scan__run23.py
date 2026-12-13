# -*- coding: utf-8 -*-
# s45_r177_gen_scan.py —— 谁真的往 resources/ 写图（收编名单的判据，run23 前置只读盘）
import os, re, hashlib

def ident(p):
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n')

DQ = '"'
# \u5224\u636e\uff1a\u6587\u4ef6\u91cc\u51fa\u73b0 resources \u8def\u5f84 + \u5b58\u5728\u4e8c\u8fdb\u5236\u5199 + \u5177\u5907 PNG/\u50cf\u7d20\u7f16\u7801\u8bed\u4e49
RES = re.compile('(resources/|res://resources|resources" )')
WB = re.compile("(,\\s*'[']wb[']|,\\s*" + DQ + 'wb' + DQ + '|\\.save\\(|shutil\\.copy|os\\.replace|makedirs)')
GEN = re.compile('(IHDR|struct\\.pack|zlib\\.compress|palette|PALETTE|set_pixel|Image\\.create|add_frame|AtlasTexture)')
WR = RES

hits = []
for root, d, fs in os.walk('_tools'):
    d[:] = [x for x in d if x not in ('__pycache__', '_prewrite')]
    for x in fs:
        if not x.endswith('.py'):
            continue
        p = os.path.join(root, x).replace('\\', '/')
        t = open(p, 'rb').read().decode('utf-8', 'replace')
        if RES.search(t) and WB.search(t) and GEN.search(t):
            hits.append(p)

print('== A. \u5199 resources/ + \u5e26 PNG \u7f16\u7801\u5668/\u8272\u677f\u8bed\u4e49\u7684\u5377 ==')
for p in sorted(hits):
    m, b, l = ident(p)
    print('  %-66s %s / %6d / LF %4d' % (p, m, b, l))
print('  total = %d' % len(hits))

print('')
print('== B. \u5199 resources/ \u4f46\u4e0d\u5e26\u7f16\u7801\u5668\u8bed\u4e49\uff08\u591a\u4e3a\u590d\u5236/\u843d\u76d8\u5668\uff09==')
sec = []
for root, d, fs in os.walk('_tools'):
    d[:] = [x for x in d if x not in ('__pycache__', '_prewrite')]
    for x in fs:
        if not x.endswith('.py'):
            continue
        p = os.path.join(root, x).replace('\\', '/')
        if p in hits:
            continue
        t = open(p, 'rb').read().decode('utf-8', 'replace')
        if RES.search(t) and WB.search(t) and not GEN.search(t):
            sec.append(p)
for p in sorted(sec):
    m, b, l = ident(p)
    print('  %-66s %s / %6d / LF %4d' % (p, m, b, l))
print('  total = %d' % len(sec))

print('')
print('== C. \u540d\u5355\u5185\u90e8\u7684\u8de8\u5377\u4f9d\u8d56\uff08import \u975e\u6807\u51c6\u5e93\uff09==')
STD = ('os sys re zlib struct hashlib json math random subprocess time shutil base64 urllib socket '
       'typing collections itertools functools pathlib argparse tempfile traceback io binascii copy glob string unicodedata')
for p in sorted(hits):
    t = open(p, 'rb').read().decode('utf-8', 'replace')
    ims = []
    for l in t.split('\n'):
        s = l.strip()
        if re.match(r'^(import|from)\s', s):
            mod = re.split(r'[\s.]+', s)[1] if len(re.split(r'[\s.]+', s)) > 1 else '?'
            if mod not in STD.split():
                ims.append(s[:60])
    if ims:
        print('  ', os.path.basename(p), ims[:4])

print('')
print('== D. AGENTS.md \u91cc\u5bf9 _tools \u751f\u6210\u5668\u7684\u5f15\u7528\u884c ==')
A = open('AGENTS.md', 'rb').read().decode('utf-8', 'replace').split('\n')
n = 0
for i, l in enumerate(A):
    if '_tools/' in l and re.search(r'(gen|build|render|quant|frames|icons|atlases|hero128)', l):
        print('  :%d  %s' % (i + 1, l[:130]))
        n += 1
print('  lines = %d' % n)

print('')
print('== E. \u53d7\u63a7 tools/ \u73b0\u6709\u53d7\u63a7\u6837\u5f0f\uff1a\u6bcf\u4e2a\u5b50\u76ee\u5f55\u91cc git \u770b\u5f97\u89c1\u4ec0\u4e48 ==')
for sd in sorted(os.listdir('tools')):
    if not os.path.isdir('tools/' + sd):
        continue
    fs = [f for f in sorted(os.listdir('tools/' + sd)) if not f.startswith('.')]
    print('  tools/%s/  %d \u9879: %s' % (sd, len(fs), ', '.join(fs[:8])))
