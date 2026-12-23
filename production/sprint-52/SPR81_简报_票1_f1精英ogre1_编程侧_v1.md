# SPR81・简报・票1・f1 精英房 ogre×2→×1・编程侧・v1（执行窗 d132347b・12-23）

令面＝`production/sprint-52/SPR80_主理人裁定_票1判收与f1精英ogre1_v1.md`（05e7744a）・HEAD=7123219・冻结表＝四十二取 9f606cef（39 表行）。
本票只按令施工：甲-3 落 `_roll_variant` 枚数一处＋`player.gd:11` 注释随改；复测同 seed 两趟；⛔ 自起票・⛔ 自宣通过（判收权在主窗）。

## 一・改动面（落点行号＝现读磁盘・＋3／−3・两件行数零漂移）

| 件 | 行 | 改前 | 改后 | 票前→票后 |
|---|---|---|---|---|
| `scripts/game_main.gd` | :4702 | `## 返回 [敌人 id, 词缀 id]` | 同句尾补「（SPR81 甲-3・裁定件 05e7744a：f==1 精英房头 **一枚** ogre・原为头两枚・其它层照旧）」 | 97cb5e92 → **80a29a5c** |
| `scripts/game_main.gd` | :4706 | `if kind == "elite" and _room_spawned <= 1:` | `if kind == "elite" and _room_spawned <= (0 if Game.floor_num == 1 else 1):` | 同上 |
| `scripts/player.gd` | :11 | `…灵光回复是 5.6（8×0.7）。` | `…灵光回复是 8.4（SPR80 +12 × SPR44 0.7）。` | 4adc9d84 → **6fa2dd6a** |

行数零漂移：game_main 12509 行・player 3421 行（改前后皆然）；`git diff --stat`＝2 件 3 增 3 删。

**落点选择的道理**：甲-3 说的「f1 精英房表定 ogre×2」在盘上不是一张表，而是 `_roll_variant`（game_main:4703）对精英房头两枚生成位（`_room_spawned` = 0 与 1）都查 `Data.elite_for_floor` ⇒ f1 得 ogre×2；全仓唯一调用点＝game_main:4651。把上界在 f==1 收到 0，就只让第 0 枚走精英名查表，其它层维持头两枚。这样改：⛔ 碰 `data.gd` 任何表、⛔ 碰 `dungeon.gd` 生成、⛔ 碰 ogre 属性（含 `armor: 0.85`・data.gd:68 区）、⛔ 碰通用精英预算系数、⛔ 碰 SPR77 甲-2 f1 封顶。

**射程自证（门控腿逐件钉＋收口复现读双证・皆零动）**：data=d082a8c9・dungeon=96d44e6b・pickup=e219c89e・weapons=eec5ee8d・validate=37adbbb6・game_state=43c7b65a・hud=c6bfc5fb・menu=017ce106。
**令面红线现读枚数（须各恰 1＝没被顺手改掉）**：`(1.6 if kind == "elite" else 1.0)`=1（通用精英预算系数）・`mini(_room_budget, 8)`=1（SPR77 甲-2 f1 封顶）・`_room_budget = int((5 + Game.floor_num * 3)`=1（预算基式）・`Data.elite_for_floor(Game.floor_num)`=1（只改枚数不改查表）。

## 二・门控腿 g1（`_tools/spr81/leg_t81_gate.sh` 099f6568・log 67a9b835・硬红=0）

- **E1 不漂**：本腿指纹 `a67ff557`＝须值（⛔ 动生成）。
- **为什么本改法不动生成流**：门控腿 env 里无 `SMOKE_CAMPAIGN*`，全程不进房——本腿 `[SMOKE-SQUAD]` 枚=0 自证（房未进 ⇒ rng 流未前移），而 `_roll_variant` 只在进房生成时被调；故 E1 指纹面必然逐字不变。
- `problems=0`・`^[ERR]／ok=false／^[WARNING]` 三族恰 0・引擎族红=0。
- done 段枚=11（承 SPR65 基准 37e76da9）：HITCIRCLE 6/6・BOSSGRAM 18/18・CELL 8/8・ATTACH 11/11・S43-BELL 7/7・HERO-ATLAS 5/5・START-BUFFER 15/15・DIE 19/19・GSHADOW 19/19・S43-AUDIO 9/9・RESIDUE 18/18（failed 皆 0／该字段缺者照记）。
- 环境口径双读等值（`SMOKE=1 SMOKE_SEED=12345 …`・SEED 钉枚=1・CAMPAIGN 字样=0）。
- 资产闸：`资产登记闸：盘上 99 ＝ ①GEN_NAMES 93 ＋ ②字面加载点 2 ＋ ③豁免 4 ＋ 真漏网 0・恒等=OK・源码 91 份・表内但盘上无 0`；`bg入库闸：盘上枚 19＝表枚 19＝declared 19・恒等=OK・表内缺盘=（无）・盘上未登记=（无）・来源空标=0`。
- 承面（SPR80 灵光档没被本票碰）：pickup `LING_GAIN := 12.0`=1・game_main 采 A 行=5・`mana, 55.6`=0・`player.mana, 58.0`=0。
- 乙2/乙4/乙5 承面在盘：yi5_forced=6（≥4）・bypass 字面=1・forced 字面=1・pred1 跳精英=1・yi5_wall=4（≥3）；player 侧 `o2_ar > 0.5`=1・`nade forced`=1（＝面漂而执行面零动的双证）。
- **冻结表现读**：表行=39・`md5sum -c` OK=37（＝39−2 现取）・FAILED 恰 2 且名字集合＝改动面 `{scripts/game_main.gd, scripts/player.gd}`＝主窗刷冻前应然。
- 收口：`git status`=`[ M scripts/game_main.gd~ M scripts/player.gd~]`・逐件面号与起程逐字等・毕 godot 进程=0。

## 三・LING 承面回归腿 l1（`_tools/spr81/leg_t81_ling.sh` d2772bcc・log c30a83e8・硬红=0）

单立一腿的理由：本票动了 game_main（LING 套件的门与判据都在该件），须自证「SPR80 的牙没被 S81 碰坏」。env＝`SMOKE=1 SMOKE_SEED=12345 SMOKE_LING=1` 恰三枚（MELEE=0＝互斥闸・CAMPAIGN=0）。

- `[SMOKE-LING] done checked=21 declared=21` 恰一枚・四门零・引擎族红=0。
- 新字面各恰 1：`#07 A-04 拾取灵光 +12`＋`true / 62.0`・`#08 B-04 95+12 封顶 100`・`#11 A-07 灾祸生效回蓝 8.4`＋`0.7 / 58.4`。
- 旧字面各恰 0：`A-04 拾取灵光 +8`・`95+8`・`55.6`・`true / 58.0`。
- 盘上断言：甲-3 新式=1・旧式残留=0・player 新注释=1（＝本票改动与 SPR80 承面同盘共存）。

## 四・同 seed 复测两趟（`_tools/spr81/leg_t81_real.sh` 919cedb4・env 三枚自证・四门零・VERDICT 皆绿）

链＝`_tools/spr81/chain_s81.sh`（4b09c9a6）・`chain_main.out`（7d442d42）・`begin=15:49:28／end=15:55:52・RC_ALL=0（四环皆绿）`——**首链即绿・本轮无红腿**（红账见 §六）。

| 项 | r1（log d9e0e27a） | r2（log a13819a8） | 改前对照（SPR80 判收面 r11c 77f5ead7／r12c 1b56c305） |
|---|---|---|---|
| `[SMOKE-E]` census **ogre 峰值** | **1** | **1** | 2／2 |
| `[SMOKE-STALL]` 块内 **ogre 峰值** | **1** | **1** | 2／2 |
| stall 行 `alive=` | 1 | 1 | r12c＝2（r11c 无此拍：该 dump 按整 1×／3× 驻留预算触发・r11c 驻不满就死了；但其 `[SMOKE-STALL]` 8 秒停杀块有 6 枚且 ogre 峰值=2） |
| stall 行全文 | `floor=1 room=(1, 1) kind=elite state=combat alive=1 hp=3/3 t=132.5 stage=1` | 同形・t=131.5 | r12c：同形但 `alive=2`・t=132.7・`hp=3/3` |
| `death_ctx` | `kind=elite alive=1 pos=(681.0, 203.0)` | `kind=elite alive=1 pos=(681.0, 421.0)` | 皆 `kind=elite alive=2` |
| `DONE` | `died floor=1 kills=15 t=178.6` | `died floor=1 kills=15 t=178.0` | r11c `kills=14 t=64.3`／r12c `kills=14 t=289.1` |
| 最远层／终局形态 | 1・`died`=1・`floors=`=0・`passed`=0 | 同 | 同 |
| `enemies=` 峰值 | 4 | 3 | ≤10 在册面未动（>10 才报硬） |
| 精英 ogre hp 轨迹 | 81 → 59 → 47.4 → 42 → 34.5 → … → **4.4**（死时仍未倒） | 81 → … → **26.7** | 头两枚同时在场上分摊火力 |
| `[SMOKE-AP]` 行枚 | 61（nade=1・dash=1・bypass=1・forced=1） | 54（nade=0・dash=0・bypass=1・forced=1） | 同口径・乙5 承面在盘 |

**一处必读语义**：stall 行的 `hp=3/3` 是 `player.hp / player.max_hp`（game_main:886-889 的打印实参），不是敌人血量——改前改后都满血。所以这一档卡关**不是血线不够**，是"打不死"。

两趟同 seed 结论一致：**枚数档确实落地**（场上 ogre 由 2 变 1、r1 把它打到 hp 4.4 才断气、kills 14→15），但**仍然死在第 1 层**——按令如实回报，⛔ 不自扩射程去够通关。

## 五・牙的设计与非空心自证（这条是本票的实质证据，不是形式）

- **前提**：`data.gd:571 const FLOOR_POOLS := {` 的 1 号池条目（:572）＝`1: {"rusher": 6, "goblin": 5, "skeleton": 3, "wolf": 2, "zombie": 1},`——**不含 ogre**（腿内现取该行・含 ogre=0 须 0）。故 f1 场上 ogre 只可能来自精英房头几枚 ⇒ 「census 里 ogre ≤1 枚」＝甲-3 的行为等价命题，不必新加打印、不必动正典。
- **只读现成打印**：`[SMOKE-E] <variant> hp=.. pos=..`（game_main:720-724・`_smoke_frame % 900 == 0`・连续行＝同一次快照）与 `[SMOKE-STALL]　<variant> hp=.. dead=false`（game_main:739-740・块头 `[SMOKE-STALL] player=… room=… state=…` 在 :733）。`ogre_peak()` 按块头断块取峰值。
- **非空心（G2 反空心闸）**：同一算法跑在**改前**在册 log `SPR80T1__real_r11c.log`（77f5ead7）上得 census=2／STALL=2（腿内硬门・须各恰 2，否则停判）——咬得住改前形态才配当改后的闸；另离线对 r12c／r12b 亦皆 2／2。
- **旧字面清零**：`if kind == "elite" and _room_spawned <= 1:` 残留=0（须 0）＝改档真落盘而非只在简报里。
- **⛔ 覆写旧 log**：TAG 制（g1／l1／r1／r2），腿内 `lg_tag_abort` 见同名即停。

## 六・红账／事故附录（照记）

1. **本轮（S81）腿件零红**：首链 RC_ALL=0，无红腿、无停报。**但绿≠没做过工**：三条腿的每个 grep 字面在起跑前都先对盘预飞（NA*=1／NL*=5／NP*=1／POOL1 ogre=0／FZ OK=37・FAILED 名恰两件），`ogre_peak` 先离线跑 r11c／r12c／r12b 验得 2／2——这两步就是把 SPR80 两笔红账的教训前置成工序。
2. **SPR80 遗留账在本票的处置**：① `grep -acf` 把模式当文件名读 ⇒ 假「档不在盘」红（已修 leg_t80_ling 9cd3b7ce／leg_t80_real 115ae9c5，S81 三腿一律 `-acF`／`-ac` 分开写）；② 门控腿断 boot 不可能出现的 SMOKE-LING 字面（S81 门控腿改为 `LLG=0` 互踩警 + 蓝量断言另立 l1 腿）。
3. **写腿过程中的自纠（未污染任何账）**：`ogre_peak` 首版把 STALL 块头行也计入同前缀 ⇒ 跨块累加会得 4 而非 2，离线夹具当场抓住后加 `mode` 断块；门控腿一处收口 echo 括号不配对；NL4 用了非计数 grep——皆在起跑前修毕，无红腿记录。
4. **须向主窗披露的口径后果（非缺陷）**：真实通关趟里，f1 精英房第 2 枚生成位现在走 `Data.roll_enemy` 而非 `Data.elite_for_floor` ⇒ 同一 seed 下**该趟后续层的房型会变**（这是令面「f1 专项」的应然后果，不是漂）。门控腿不进房故 E1 不受影响；复测腿不产指纹，故 r1／r2 的房型不与 SPR80 两趟逐字可比——本简报比的是「场上 ogre 枚数／kills／终局层」这类与房型无关的量。

## 七・交件清单（面号与回电同一次 md5sum 批量现取＝新例㉒）

| 件 | 面号 |
|---|---|
| `scripts/game_main.gd`（改动） | 80a29a5c（票前 97cb5e92） |
| `scripts/player.gd`（注释随改） | 6fa2dd6a（票前 4adc9d84） |
| `_tools/spr81/leg_t81_gate.sh` | 099f6568 |
| `_tools/spr81/leg_t81_ling.sh` | d2772bcc |
| `_tools/spr81/leg_t81_real.sh` | 919cedb4 |
| `_tools/spr81/chain_s81.sh` | 4b09c9a6 |
| `logs/SPR81T4__gate_g1.log`／`SPR81T2__ling_l1.log` | 67a9b835／c30a83e8 |
| `logs/SPR81T1__real_r1.log`／`SPR81T1__real_r2.log` | d9e0e27a／a13819a8 |
| `logs/chain_main.out` | 7d442d42 |
| 在册零动面（data／dungeon／pickup／weapons／validate／game_state／hud／menu） | d082a8c9／96d44e6b／e219c89e／eec5ee8d／37adbbb6／43c7b65a／c6bfc5fb／017ce106 |
| 冻结表（四十二取）／裁定件 | 9f606cef（39 表行・OK=37・FAILED=本两件）／05e7744a |
| HEAD | 7123219 |

## 八・下一步（等裁・⛔ 自起票）

1. 请主窗判收本票，判收后由主窗刷冻（四十三取）・commit／push（本窗 ⛔ 刷冻・⛔ 提交）。
2. **仍死第 1 层 ⇒ 按令回报再议**。本窗只回报可采信的观测，不裁方向；给裁量的四条现读事实（皆出自 r1／r2 在册 log・非推论）：
   - **枚数档已落地且有效，但它不是瓶颈**：场上 ogre 2→1、kills 14→15、r1 把这枚 ogre 从 hp 81 一路打到 **4.4** 才断气（r2 到 26.7）——离倒只差一点点。
   - **卡关时满血**：stall 拍 `hp=3/3`＝`player.hp/player.max_hp`（game_main:886-889），改前改后都满血。这一档不是扛不住，是**打不死**。
   - **整场精英战蓝条是空的**：AP 探针自 t=40.7（r1）／t=38.8（r2）起到死亡（t≈178）**每一拍都 `mana=0`**（13 拍／14 拍），且 `skill_cd` 在 6.0／16.0 之间空转；同期 `threats=0` 而 `kind=elite alive=1` 在场（r2 仅 t=96.3 有一拍 threats=1），`eco` 就在 flank／away 之间来回。
   - **SPR80 的 +12 在这条路上无从消费**：灵光拾取是房间掉落驱动的，而 f1 这一趟到死 `passed=0`。⚠️ 证据口径要说清——改前改后四趟 real 日志里 `ling` 字面都恰 1 枚且是无关的 S43-AUDIO 行，真实通关趟根本不产灵光拾取打印，所以**本窗不用"日志里没有"去断言"场上没有"**；能落的只有上一条的 `mana=0` 实测。
   若令面继续走数值档（f1 精英预算再降／ogre hp 或 armor 专项），本窗按新令施工；若方向转到威胁识别（`threats` 判据）或灵光投放密度，那是另一件件面，届时另裁。
