# SPR58・提案・walk 槽入 D10 ROW v2（勘误完整版）（帧表窗・12-20・S58 票1・只读提案・候裁）

- 令源＝主窗 S58 票1；依据＝池清账表 `e15b9585`＋S53 简报正位 `826033d4`。⚠ 落点：本窗卡 ⛔ 写 production/・候誊 `production/sprint-52/SPR58_提案_walk槽入D10_帧表窗_v1.md`。⚠ **勘误声明**：v1 `7205aa24` 已被唤巡轮核验件 `2f6b9264` 引指四处缺口⇒⛔ 回改 v1・本件＝完整替代版・v1 留 scratch 作出处；缺口四条皆经本窗现读复核坐实。

## 一・现读口径（12-20 二现读・勘误后）

- fill v1 `1945494e` :52-53＝`ROW={idle:0,run:1,hurt:2,die:3}` 四键（:61 `choices=sorted(ROW)`⇒不入 ROW 则 CLI 直接拒收・唤巡复验 ✓）；check v2.1 `8898ca6a`＝EXPECT 七动作 row_id 0-6（**7＝下一空位 ✓**）／BAND idle(judge,0.55) run(judge,0.61)／JUDGE_SET idle={ogre,minotaur} run={ogre,beholder}／RECOMMEND idle 8.0 run 12.0／几何硬编码＝IHDR 门只认 64×64（:150）＋对齐锚 (32,32)（:97,:137）。
- 🔧 行号勘误：`assets.gd` 现读＝`MONSTER_WALK_FPS` 定义 **:115**・walk 段 **:245**（loop true）——v1 引 :116/:241 已漂（该件被在飞施工窗改动・行号乃易腐引用・以现读为准）。⚠ **:257 idle 段同用该常量**⇒walk fps 若欲独立调＝编程侧拆常量・本提案不动它。

## 二・方案（候裁・⛔ 本窗不落改尺）

1. 槽名 `walk`・row_id=**7**・loop=**True**（assets.gd:245）・`RECOMMEND walk=8.0`（＝MONSTER_WALK_FPS 现值・⚠ 该常量与 idle 共享）・`FPS_ALLOW walk={8.0}`；帧采样 512×64 八格同 idle 形。
2. 阈值两案：**A 照用 idle 0.55**——⚠ 预读 faerie 0.4537／slime 0.3181 低于线⇒A 成立前提＝JUDGE_SET 配空集；**B 另锚 0.30**（低于 slime 现 min・只抓结构性塌陷；逐家另锚不荐）。
3. JUDGE_SET walk：**荐先空集（观察期零假红）**→积累后升级；或即指 {ogre,minotaur}（预读两家 PASS）；BAND walk＝('judge', 裁线) 同 idle 形制；三动作槽（已在册 4-6）不在本票射程。**新候裁项（唤巡窗发现・本窗复核坐实）**：knight_walk q3==q7 **逐字节同面**（`ce2ce8c8`／760 B・八格实为七画面・重复格至今无闸・pairs idx1/idx5 皆 0.9549 同源）⇒walk 入册时是否随行加「逐格字节去重闸」候裁。

## 三・预读（数字不变・cells 未重切・idle 载体披露同 S53・⛔ 判收）

| 家 | strip 面 | min | mean | boil% | 载体 mode |
|---|---|---:|---:|---:|---|
| beholder | `ff1c405c` | 0.784 | 0.8531 | 17.6 | report |
| faerie | `1088dd32` | **0.4537** | 0.6144 | 34.8 | report・warn<0.55 |
| knight | `403bf658` | 0.9533 | 0.9646 | 2.4 | report・⚠ q3==q7 重复帧 |
| minotaur | `31af282c` | 0.6264 | 0.7452 | 27.7 | judge・PASS |
| ogre | `d97dd507` | 0.6105 | 0.7270 | 35.0 | judge・PASS |
| slime | `44ff2a41` | **0.3181** | 0.5779 | **66.5** | report・warn<0.55 |

- reds 全空・板键锁档全 OK（8-10 色）。交叉验证：beholder 与 S53 `9e275c7c` 逐对全等＝T034 重锚纯平移⇒D10 恒等 ✓。slime boil 66.5%＞35% 沸腾线＝凝胶态既有形态如实报；ogre 35.0 恰在线上非＞。**抽样口径**：旧代 12 枚 walk（128×32 四格 icons 带）＝现尺 ⛔ 不可测（:150 IHDR 门＋:137 锚硬编码）⇒现行 D10 射程＝64 代八格仅此六家；纳旧代需 32 代变体尺（成本↑・不荐）。

## 四・代价／风险（勘误后・比 v1 重）

- 🔧 改尺＝**两处件**：fill（ROW/LOOP 各加一键）＋check（EXPECT/BAND/JUDGE_SET/FPS_ALLOW/RECOMMEND 各加一键）・且两尺本不同形（fill 只能出 4 动・check 已期望 7 动）⇒形制统一另题・不在本票。**副本成本**：check v2_1 `8898ca6a` 全仓现读＝`check_frame_table_cells*` 共 **16 文件**（其中 v2_1 同面 **14 份**＋v1/v2 各 1）⇒替换真实成本＝同步 14 份同面或立单一真源（唤巡报「15 份／成本 16」・本窗现读口径如实并列・不强行归一）。🔴 动尺＝改门控断言⇒唯主窗／Lead 可动（本窗 ⛔）；游戏侧零影响（assets.gd 直切 strip 不读帧表）；冻结表 39 项不含 `_tools` 尺⇒无需重取；旧表无 walk 块⇒`--anim walk` 对旧表报 RED（预期行为）。

## 五・候裁

①办不办 ②阈值 A／B ③JUDGE_SET 空集起步或即指 ④旧代 12 枚纳否（不荐） ⑤重复帧闸随票否（新） ⑥何时办。

## 六・面账

- 本件＝v2 勘误・v1 `7205aa24`（已被 `2f6b9264` 引・⛔ 回改）・刀 `s58_walk_d10_preread.py` `5f45a254`・聚合 `f5885d99`・表/机检/prov 十八件（面号见交卷电・cells 未动）。原料只读：walk 18 枚・两尺件・池清账表 `e15b9585`・唤巡核验件 `2f6b9264`（只读引）。
