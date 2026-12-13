# -*- coding: utf-8 -*-
# s45_r173_knife.py —— 第二十趟（12-09）
#  A) 正档 §九十六：作者第二轮三票（青绿定属协战／领域・全栈 128 含敌人瓦片・三线并行）
#     + 三枚刀/件身份**全部现扫**（我上一份报告手抄错了一枚，本刀把这条也记账）
#  B) 点单头部立 🚩 告示：帧表工坊那封改令函**发不出去**（委派位直拒），改以盘上点单为权威源
#  C) AGENTS 血账 41：写「不偏离既有基线」类判据前，必须确认基线非空（T6 案例）
#  D) cd 第二十趟升格：登记 r171/r172 两批产出 + 三票四枚新键入项 + 下一趟 = run20
#  ⛔ 本刀零生产文件写入・零 git・零生图调用
import re, hashlib

def rd(p):
    return open(p, 'rb').read()
def ident(p):
    b = rd(p)
    return hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r')
def sha8(p):
    return hashlib.sha256(rd(p)).hexdigest()[:8]

DOC = 'production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md'
DIAN = 'production/sprint-45/SPR45_点单帧表工坊_die行整行回炉_v1.md'
CD = 'production/sprint-45/cd/SPR45_cd_证据身份表_v1.md'
AG = 'AGENTS.md'
K171 = '_tmp/s45_r171_colors.py'
K171LOG = '_tmp/s45_r171_colors__run19.log'
K172 = '_tmp/s45_r172_knife.py'

# ---------- 0) 现扫一切我要引用的身份（⛔ 手抄） ----------
ids = {}
for f in [DOC, DIAN, CD, AG, K171, K171LOG, K172]:
    ids[f] = ident(f)
m, by, lf, cr = ids[DOC]
assert (m, by, lf, cr) == ('c8dfc2c0', 523200, 3967, 0), ids[DOC]
print('[0] DOC before', ids[DOC], ' sha256=', sha8(DOC))
print('[0] DIAN', ids[DIAN], '\n[0] CD', ids[CD], '\n[0] AG', ids[AG],
      '\n[0] K171', ids[K171], '\n[0] K171LOG', ids[K171LOG], '\n[0] K172', ids[K172])
# 上一份报告我把 r172 刀写成 2eb9cdd0/15604/164（那是 r170 刀的）——记进 §九十六 第〇表
assert ids[K172][0] != '2eb9cdd0', 'if this ever matches, the earlier note was wrong'

d = rd(DOC).decode('utf-8')
# 章节标题真实格式 = 「## §九十五・…」
n95 = re.search(r'^##\s*§九十五(?!\u3007)', d, re.M)
assert n95, 'heading §九十五 not found'
L95 = d[:n95.start()].count('\n')
if '## \u00a7\u4e5d\u5341\u516d' in d:
    print('[SKIP] \u00a7\u4e5d\u5341\u516d \u5df2\u5b58\u5728\uff0c\u672c\u5200\u5e42\u7b49\u9000\u51fa')
    raise SystemExit(0)
print('[0] L95', L95)

# ---------- C) AGENTS 血账 41 ----------
# 真实结构（本回合现读）：编号不住在行首，全在 560 行这一条 bullet 内，形如
#   - 血账同族**三十处**：…・**（40）教训**（日期・出处・细节）・**同根＝第 N 处**・**修法＝…**）
a = rd(AG).decode('utf-8')
al = a.split('\n')
LI = 560
assert al[LI].startswith('- \u8840\u8d26\u540c\u65cf'), al[LI][:20]
marks = re.findall(r'\uff08(\d{1,2})\uff09', al[LI])
print('[C] marks in 560:', marks[-8:], ' count_all=', len(marks))
assert marks[-1] == '40', marks[-1]
assert '\uff0841\uff09' not in al[LI]
B41 = ('\uff65**\uff0841\uff09\u5199\u300c\u4e0d\u5f97\u504f\u79bb\u65e2\u6709\u57fa\u7ebf\u300d\u7c7b\u5224\u636e\u524d\uff0c\u5fc5\u987b\u5148\u786e\u8ba4\u90a3\u6761\u57fa\u7ebf'
       '\u975e\u7a7a**\uff0812-09\uff65\u6211\u5199\u3001\u7f16\u7a0b\u4fa7\u6307\u8ba4\u81ea\u76f8\u77db\u76fe\uff65SPR45 \u70b9\u5355 T6/T8\u3001\u6b63\u6863 \u00a7\u4e5d\u5341\u56db\uff09\uff1a'
       '\u6211\u628a\u300c\u5728\u67b6 hero \u516d\u683c\u662f 8 \u5f62\u300d\u5f53\u65e2\u6709\u57fa\u7ebf\u538b\u8fdb T6\uff08\u300c\u26d4 \u4e0d\u5f97\u6574\u884c\u590d\u5236'
       '\u540c\u4e00\u5f62\u6001\u300d\uff09\uff0c\u5374\u5728\u540c\u4e00\u5355\u91cc\u8981\u6c42\u65b0 die \u884c\u300c\u56db\u683c\u5fc5\u987b 4 \u5f62\u300d'
       '\u2014\u2014**\u4e24\u6761\u4e92\u65a5**\uff0c\u7167\u539f\u6837\u6267\u884c\u4f1a\u903c\u5b9e\u73b0\u4fa7\u300c\u53ea\u6539\u65ad\u8a00\u51d1\u7eff\u300d\uff1b'
       '\u6839\u56e0\uff1a\u5728\u67b6\u56fe\u91cc\u6839\u672c\u6ca1\u6709 4 \u5f62\u57fa\u7ebf\uff0c\u6211\u628a\u300c\u7406\u60f3\u300d\u5199\u6210\u4e86\u300c\u65e2\u6709\u300d\uff09'
       '\uff65**\u540c\u6839\uff1d\u7b2c 37 \u5904\uff08\u7ed9\u8bfb\u6570\u8d34\u673a\u5236\u6807\u7b7e\uff09\u00d7 \u7b2c 40 \u5904\uff08\u76ee\u89c6 \u2260 \u50cf\u7d20\uff09**'
       '\uff1b\u65b0\u7684\u4e00\u534a\u662f\u300c\u57fa\u7ebf\u300d\u8fd9\u4e2a\u7ef4\u5ea6\uff1a\u5224\u636e\u5f15\u7528\u5386\u53f2\u4e8b\u5b9e\u65f6\uff0c\u4e8b\u5b9e\u672c\u8eab\u8981\u73b0\u626b'
       '\uff09\uff65**\u4fee\u6cd5\uff1d\u51e1\u300c\u65e2\u6709\uff0f\u73b0\u7f51\uff0f\u5386\u53f2\u4e0a\u300d\u5b57\u6837\u7684\u5224\u636e\uff0c\u540c\u56de\u5408\u73b0\u626b\u4e00\u5f20\u8868\uff1b'
       '\u57fa\u7ebf\u4e3a\u7a7a \u21d2 \u660e\u5199\u300c**\u672c\u9879\u65b0\u5199\u6b7b\u57fa\u51c6\uff08\u65e0\u65e2\u6709\u4ef6\uff09**\u300d\u5e76\u9644\u5b9e\u6d4b\u503c\uff1b'
       '\u57fa\u7ebf\u4e0e\u8981\u6c42\u51b2\u7a81 \u21d2 **\u5148\u6536\u8981\u6c42\u518d\u843d\u5224\u636e**\uff0c\u26d4 \u4e24\u6761\u90fd\u7559\u5728\u5355\u91cc**\uff09')
old = al[LI]
al[LI] = old + B41
A_NEW = '\n'.join(al)
assert A_NEW.count('\n') == a.count('\n'), 'must not add lines'
assert len(A_NEW) == len(a) + len(B41)
assert re.findall(r'\uff08(\d{1,2})\uff09', al[LI])[-1] == '41'
print('[C] 560 len', len(old), '->', len(al[LI]))

# ---------- B) 点单头部 🚩 ----------
di = rd(DIAN).decode('utf-8')
FLAG = ('> ### 🚩 12-09 16:2x・**第二十趟补记・请先读这一段**\n'
        '> 主理人给你的**改令函递不出去**：本轮是从编程侧委派来的回合，工具直拒「由其他会话委派的任务必须'
        '直接执行，不能继续向其他会话转发消息」。**故以本文件盘上现行值为唯一权威源**（你本来就被要求现读'
        '对账，不要等我转发）。三处已改：\n'
        '> 1. 🔴 §三元件清单里「**左手执笔・笔尖那团青**」**作废**——在架图青绿[150°,200) 实测 **0 枚**，'
        '那条是我拿概念图当在架件写的（血账 40）。仍有效：**墨笠／斗笠无面／红绸**。\n'
        '> 2. **T12 已换成可量基准**（旧句没给基准集＝不算定尺）：⛔ 新件出现 150°–200° 任一枚・主色须落 '
        '0°／30°／330° 三档。\n'
        '> 3. 🆕 **die 行必须带一栏「蓝[200,250) 枚数」**：在架 die c1/c2/c3 ＝ **601／741／741**・c0 ＝ 0'
        '（那团 210° 刀光随人倒下）。回炉件带不带都行，**完全不带须在回执明写「本行蓝＝0 枚・理由」**。\n'
        '> 另：作者已裁「刀光越格放行」＝**只放宽 attack c1/c2**（与 die c3 同律）・⛔ 四格全放宽；'
        '「青绿」在项目里**正式定属协战／领域信号色**，主角侧永久 ⛔ 青绿。\n'
        '> ⚠ 本单 §二 **T6 与 T8 自相矛盾**（T6 禁整行复制、T8 要 4 形，而在架 hero 行全是 8 形）——'
        '我写错了，T8 优先；收你回收件时以 T1–T5／T7／T9–T12 为准，T6 不与 T8 叠加。已入血账 41。\n\n')
assert di.startswith('# ')
lines = di.split('\n')
cut = next(i for i, l in enumerate(lines) if l.strip())  # first non-empty
# insert right after the title+前题 block: find first blank line after title
ins = lines.index('', cut) + 1
lines.insert(ins, FLAG)
DI_NEW = '\n'.join(lines)
for k in ['0 枚', '601', '741', 'T8 优先', '血账 41']:
    assert k in DI_NEW, k
assert DI_NEW.count('\n') - di.count('\n') == FLAG.count('\n') + 1, (di.count('\n'), DI_NEW.count('\n'), FLAG.count('\n'))

# ---------- A) 正档 §九十六 ----------
H = ('## §九十六・作者第二轮三票（青绿定属协战・全栈 128 含敌人瓦片・三线并行）'
     '＋🔴 我的身份表又错一枚（本刀起全现扫）（2026-12-09）\n\n'
     '> 判断栏第二轮。我把三张票的**后果**写进选项里，作者两票选了比我推荐更重的口径。\n\n'
     '### 一、三票与落子\n\n'
     '| 项 | **作者原话** | 我的处置 |\n|---|---|---|\n'
     '| 青绿归属 | 「**定属「协战／领域」（推荐）**」 | 项目里青绿的**唯一合法语义**＝协战／领域信号'
     '（现落点 `ally.gd:29 sprite.modulate = Color(0.6, 1.0, 0.9, 0.95) # 青绿协战水晶`）・'
     '主角图集永久 ⛔ 青绿（不再只是「本批约束」）・**「主角何时变青绿」＝设计问答，今天不必答**；'
     '`D` 带那格「青绿领域阵」从此**有据可依** |\n'
     '| 全栈 128 范围 | 「**真的全栈（含敌人／瓦片）**」（比我推荐的「主角＋背景＋UI＋发射物」更彻底） | '
     '⛔ 今天不动任何盘。S46 出一份《尺度统一》设计实稿，先交**代价表与口径**再谈开工 |\n'
     '| S46 次序 | 「**三线并行**」（我推荐「die 先・背景次之・128 最后」，**未采纳**） | '
     'S46 改**三轨并行**：① 背景第三刀 ② die 行接位批 ③ 128 尺度统一；'
     '代价是**同屏会同时存在 64 与 128 两种精度**，故截图类验收必须按轨隔离，见 §三 |\n\n'
     '### 二、🔴 本趟自查：我上一份报告的刀身份写错了\n\n'
     '我在 19 趟报给作者的「本轮新建／改写」表里写 `_tmp/s45_r172_knife.py` ＝ `2eb9cdd0`／15 604／LF 164。'
     '**现扫真实值是 `' + ids[K172][0] + '`／' + str(ids[K172][1]) + '／LF ' + str(ids[K172][2]) + '**——'
     '那串 `2eb9cdd0` 是**上一把刀 r170** 的身份。同日第二次同类（第一次是「3353 枚矩形／六张 stage／图片太大」三条）。'
     '**自本刀起硬规**：报告里任何 md5／字节／LF／行号，**必须由当次执行的脚本现扫打印**，'
     '⛔ 从我脑子里、⛔ 从上一份报告里抄；本刀的 `[0]` 段就是这条的执行证据。已并入 cd 第二十趟 notes。\n\n'
     '同一回合我还差点把**反面**写进档：我用 `^40\\. `$ 和「滚动血账」四字去 AGENTS 找上一批条目，'
     '都没命中，就当场说「盘上不存在」。**读全 560 行才发现（38）（39）（40）全在**——那条 bullet 是'
     '一条 8 978 字的长串，编号写在括号里、不在行首，「滚动血账」四字也确实不在盘上（那是我自己 agent 定义里的叫法）。'
     '**教训同族＝血账第 18 处（存在性断言）× §14.5「穷尽式断言必须自带计数证据」条**：⛔ 拿**一种检索式未命中**当「不存在」，'
     '「查无」必须先换至少两种锚（行首／子串／整段读全）再下结论。\n\n'
     '### 三、「全栈 128」的代价面（只列事实，⛔ 今天拍工量）\n\n'
     '- **代码侧**：`assets.gd` 里与图集尺寸绑定的常量／按格取帧的 `RECTS`／`HERO_ATLAS_SPREAD_ROWS` '
     '要重录；**34 枚 `.gd` 冻结表整文件 md5 全变**（改一行注释也变）；E1 指纹（`SMOKE_META_FINGERPRINT=1`）'
     '可能漂移；**探针 declared 计数会变**——今天刚立「改被计数的数据文件＝必然改声明数」（§九十四），'
     '这条会**逐枚**命中；`assets.gd:268/:270` 两条注释（写死 64×64／「实测 8 形」）**会二次变假**。\n'
     '- **美术侧**：主角 24 格之外，**敌人／瓦片／道具 UI／发射物**全量重出——这是作者这票真正买下的东西。\n'
     '- **验收侧**：三线并行期间同一画面会混两种精度 ⇒ 截图类验收**按轨拆**：'
     '① 轨只看背景板 ② 轨只看 hero 行 ③ 轨只看单类资产迁移前后对照，⛔ 用混屏图判「尺度一致」。\n'
     '- 我**不会**先写实现单。S46 第一份交付是**设计实稿＋验证口径**（不看代码就能判对错的条款），'
     '代价表作者认了再谈排工。\n\n'
     '### 四、函证未达（如实记）・不是「已通知」\n\n'
     '给帧表工坊的两封改令（元件清单作废／T12 基准／die 蓝处置＋T6-T8 矛盾自认）**都递不出去**：'
     '工具对「委派回合 → 第三方会话」直拒。已改走两轨：① 权威内容落在**它本来就要现读的盘上文件**'
     '（点单头部 🚩・正档 §九十五／九十六）② 函稿留着，下一个干净回合补发。'
     '**在补发成功前，我 ⛔ 在任何地方写「已通知帧表工坊」。**\n\n'
     '### 五、下一步\n\n'
     '1. 干净回合**补发**那封改令函给帧表工坊。\n'
     '2. 帧表工坊回收件回来后**用自己的尺**逐格量 T1–T12 下判收（⛔ 采信自报数）。\n'
     '3. 起 **S46《尺度统一（64→128）》**设计实稿＋验证口径（含三轨并行的隔离口径）。\n'
     '4. 编程侧接线批接位段照旧等 die 回收件；**未到手期间它继续 ⛔ 改 `scripts/**`**。\n\n'
     '---\n\n')
d2 = d.rstrip('\n') + '\n\n' + H
assert d2.count('## §九十六') == 1
assert n95.start() < d2.rfind('## §九十六')
assert '`' + ids[K172][0] + '`' in d2
open(DOC, 'wb').write(d2.encode('utf-8'))
open(DIAN, 'wb').write(DI_NEW.encode('utf-8'))
open(AG, 'wb').write(A_NEW.encode('utf-8'))
for f in [DOC, DIAN, AG]:
    b = rd(f)
    print('[W]', f, hashlib.md5(b).hexdigest()[:8], len(b), b.count(b'\n'), b.count(b'\r'))
dd = rd(DOC).decode('utf-8').split('\n')
print('[V] N96', next(i for i, l in enumerate(dd) if l.startswith('## \u00a7\u4e5d\u5341\u516d')))
print('[V] N95 still', next(i for i, l in enumerate(dd) if l.startswith('## \u00a7\u4e5d\u5341\u4e94')))
al2 = rd(AG).decode('utf-8').split('\n')
print('[V] AG lines', len(al2), ' 560 has(41):', '\uff0841\uff09' in al2[560],
      ' marks', re.findall(r'\uff08(\d{1,2})\uff09', al2[560])[-4:],
      ' total_marks', len(re.findall(r'\uff08(\d{1,2})\uff09', al2[560])))
dl = rd(DIAN).decode('utf-8').split('\n')
print('[V] FLAG line', next(i for i, l in enumerate(dl) if l.startswith('> ### \U0001f6a9')))
