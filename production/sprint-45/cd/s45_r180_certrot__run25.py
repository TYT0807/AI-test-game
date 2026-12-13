# -*- coding: utf-8 -*-
# s45_r180_certrot.py —— 生产代码注释里引用的单据名与 md5-8 证书号，是否已腐烂（run25，只读）
import os, re, hashlib

def m8(p):
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8]

# 1) 建全仓索引（⛔ _backup／.godot）
idx = {}
for root, d, fs in os.walk('.'):
    dd = [x for x in d if x not in ('_backup', '.godot', '__pycache__', '.git')]
    for x in fs:
        if x.endswith(('.md', '.py', '.log', '.png', '.gd', '.html', '.json')):
            idx.setdefault(x, []).append(os.path.join(root, x)[2:].replace(os.sep, '/'))

NAME = re.compile(r'[A-Za-z0-9_\u4e00-\u9fff\-\.]+\.(?:md|py|log|png|html|json)')
HEX8 = re.compile(r'\b[0-9a-f]{8}\b')

rows = []
for f in sorted(os.listdir('scripts')):
    if not f.endswith('.gd'):
        continue
    lines = open('scripts/' + f, 'rb').read().decode('utf-8', 'replace').split('\n')
    for i, l in enumerate(lines):
        if not l.strip().startswith('#'):
            continue
        # 同名常跨行，取本行＋下一行当窗口
        win = l + ' ' + (lines[i + 1] if i + 1 < len(lines) else '')
        for nm in NAME.findall(l):
            cands = idx.get(nm, [])
            if not cands:
                rows.append(('DANGLING', f, i + 1, nm, '', ''))
                continue
            real = m8(cands[0])
            # 该行或下一行里与这个名字最近的 8 位号
            hx = HEX8.findall(win)
            cited = ''
            for h in hx:
                if h != real and h not in ('00000000',):
                    cited = h
                    break
            if len(hx) == 0:
                rows.append(('NOCERT', f, i + 1, nm, real, ''))
            elif real in hx:
                rows.append(('OK', f, i + 1, nm, real, ''))
            else:
                rows.append(('ROT', f, i + 1, nm, real, cited))

kinds = {}
for r in rows:
    kinds[r[0]] = kinds.get(r[0], 0) + 1
print('== \u5168\u4ed3 .gd \u6ce8\u91ca\u5f15\u7528\u7684\u6587\u4ef6\u540d\uff1a\u5b58\u5728\u6027 + \u8bc1\u4e66\u53f7\u662f\u5426\u8150\u70c2 ==')
for k in ('ROT', 'DANGLING', 'NOCERT', 'OK'):
    print('   %-9s %d' % (k, kinds.get(k, 0)))
print('')
for tag in ('ROT', 'DANGLING'):
    print('-- %s --' % tag)
    for r in rows:
        if r[0] == tag:
            print('   %-9s:%-5s %s  \u73b0\u5b9e=%s  \u6ce8\u91ca\u5199=%s' % (r[1], r[2], r[3][:52], r[4], r[5]))
print('')
print('-- \u5df2\u5750\u5b9e\u65e0\u8150\u70c3\uff08OK\uff09\u9010\u6761 --')
for r in rows:
    if r[0] == 'OK':
        print('   %-9s:%-5s %s = %s' % (r[1], r[2], r[3][:52], r[4]))
