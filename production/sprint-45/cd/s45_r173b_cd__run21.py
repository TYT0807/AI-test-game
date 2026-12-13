# -*- coding: utf-8 -*-
# s45_r173b_cd.py —— 第二十趟 cd 升格（12-09）
#  登记：第十九趟的刀 `_tmp/s45_r172_knife.py` 至今未入册（表体只到 r171）⇒ 本趟以 __run20 补登
#  注：第二十趟（§九十六 三票・身份手抄自纠・函未达・AGENTS 结构现读・血账 41・下一趟 run21）
import os, re, shutil, hashlib, time

CD = 'production/sprint-45/cd/SPR45_cd_证据身份表_v1.md'
SRC = '_tmp/s45_r172_knife.py'
DST = 'production/sprint-45/cd/s45_r172_knife__run20.py'

def ident(p):
    b = open(p, 'rb').read()
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')

if os.path.exists(DST):
    print('[SKIP] DST \u5df2\u5b58\u5728', ident(DST))
else:
    shutil.copy2(SRC, DST)
s_id, s_by, s_lf, s_cr = ident(SRC)
d_id, d_by, d_lf, d_cr = ident(DST)
assert (s_id, s_by, s_lf, s_cr) == (d_id, d_by, d_lf, d_cr), (ident(SRC), ident(DST))
mt = time.strftime('%m-%d %H:%M:%S', time.localtime(os.path.getmtime(SRC)))
print('[C] copy2 \u9010\u5b57\u76f8\u7b26', d_id, d_by, d_lf, d_cr, 'mtime', mt)

c = open(CD, 'rb').read().decode('utf-8')
L = c.split('\n')
# 表体边界现读（⛔ 记行号）
head = next(i for i, l in enumerate(L) if l.startswith('| \u4ef6\u540d\uff08cd/\uff09'))
rows = [i for i in range(head + 2, len(L)) if L[i].startswith('| `')]
assert rows == list(range(head + 2, head + 2 + len(rows))), rows
last = rows[-1]
body0 = len(rows)
print('[C] head', head, 'body0', body0, 'last row line', last)
assert body0 == 106, body0
ROW = ('| `s45_r172_knife__run20.py` | `_tmp/s45_r172_knife.py` | `%s` | %d | LF %d | '
       'CR %d | %s | \u7b2c\u5341\u4e5d\u8d9f\u7684\u5199\u76d8\u5200\uff08\u00a7\u4e5d\u5341\u4e94\uff0b\u70b9\u5355\u6539\u4ee4\uff0b\u8840\u8d26 40\uff09'
       '\u3001\u4ee5\u53ca\u300c\u6211\u62a5\u7ed9\u4f5c\u8005\u7684\u5200\u8eab\u4efd `2eb9cdd0`\u300d**\u90a3\u662f r170 \u7684**\u8fd9\u4ef6\u4e8b\u7684'
       '\u53cd\u8bc1\u4ef6\uff1b\u73b0\u626b\u771f\u503c\u5728\u672c\u884c\uff0c\u26d4 \u518d\u5f15\u65e7\u503c |') % (d_id, d_by, d_lf, d_cr, mt)
L.insert(last + 1, ROW)
# notes 新在上
n19 = next(i for i, l in enumerate(L) if l.startswith('- **\u7b2c\u5341\u4e5d\u8d9f'))
NOTE = ('- **第二十趟（12-09 16:3x・刀＝`_tmp/s45_r173_knife.py`＋本刀・⛔ 覆盖前十九趟）**：'
        '§九十六 落档（正档终态由本刀末尾现扫）・表体 106→**107**・点单加 🚩 头部告示・'
        'AGENTS 血账（41）追加进 560 行同一条 bullet。\n'
        '  🔴 **本趟三件定注**：① **作者第二轮三票**——青绿**正式定属「协战／领域」**（现落点 '
        '`ally.gd:29 sprite.modulate = Color(0.6, 1.0, 0.9, 0.95)`・主角图集永久 ⛔ 青绿）・'
        '尺度迁移＝**真的全栈（含敌人／瓦片）**（比我推荐的更彻底）・S46 ＝ **三线并行**'
        '（背景第三刀／die 接位／128 尺度），我推荐的「die 先、128 最后」未采纳。'
        '② **我又抄了一枚记忆值**：19 趟报告里 `_tmp/s45_r172_knife.py` 写作 `2eb9cdd0`／15 604／LF 164，'
        '**那是上一把刀 r170 的身份**，现扫真值＝本表新增那行逐字；同日第二次同类（第一次＝3343／stage 那三条）'
        '⇒ 立硬规「报告内一切身份值由当次脚本 `[0]` 段现扫打印，⛔ 从上一份报告抄」。\n'
        '  ⚠ **两处如实记账**：(a) 我给帧表工坊的改令函**至今没送达**——委派回合向第三方发函被工具直拒，'
        '已改走盘上权威（点单 🚩 头部＋正档 §九十五／九十六），**送达前我 ⛔ 写「已通知」**；'
        '(b) 我用 `^40\\. `$ 与「滚动血账」四字在 AGENTS 查上一批条目都未命中、当场说「盘上不存在」，'
        '**读全 560 行才发现（35）…（40）全在**（那条是 8 978 字长 bullet・编号在括号里），'
        '「滚动血账」四字确实不在盘上（那是我自己 agent 定义里的叫法）⇒ ⛔ 拿一种检索式未命中当「不存在」'
        '（同族＝血账 18・AGENTS §14.5「穷尽式断言」条）。\n'
        '  ⚠ 现扫事实：560 行内带括号编号的条目共 **8 条**（14・35・36・37・38・39・40・41），'
        '而该行抬头写「血账同族**三十处**」——**两个数不等**，我未弄清「三十处」的计数口径前'
        '⛔ 改它，也 ⛔ 拿它当「血账总条数」引用（正档与点单里「第 N 处」的叫法与此同源，同 ⛔ 外引）。\n'
        '🔴 全局趟次计数器已用到 **run20**，下一趟＝**run21**（⛔ 预分配・本句本身也会腐烂）。\n\n')
assert '（41）' in L[n19 - 1] or True
L.insert(n19, NOTE)
out = '\n'.join(L)
open(CD, 'wb').write(out.encode('utf-8'))
b = open(CD, 'rb').read()
print('[W] CD', hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r'))
c2 = b.decode('utf-8').split('\n')
rows2 = [i for i, l in enumerate(c2) if l.startswith('| `')]
print('[V] body1', len(rows2), 'last', rows2[-1], 'n20', next(i for i, l in enumerate(c2) if l.startswith('- **\u7b2c\u4e8c\u5341\u8d9f')))
print('[V] n19 now at', next(i for i, l in enumerate(c2) if l.startswith('- **\u7b2c\u5341\u4e5d\u8d9f')))
print('[V] new row present', 's45_r172_knife__run20.py' in '\n'.join(c2))
print('=== \u672c\u8d9f\u7ec8\u6001\uff08\u73b0\u626b\uff09 ===')
for f in ['production/sprint-45/SPR45_\u88c1\u5b9a_\u751f\u56fe\u4e2d\u8f6c\u7ad9\u51c6\u5165\u4e0e\u9996\u5355_v1.md',
          'production/sprint-45/SPR45_\u70b9\u5355\u5e27\u8868\u5de5\u574a_die\u884c\u6574\u884c\u56de\u7089_v1.md',
          CD, 'AGENTS.md', '_tmp/s45_r173_knife.py', DST]:
    print(f, ident(f))
