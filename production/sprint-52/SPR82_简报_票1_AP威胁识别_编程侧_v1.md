# SPR82・简报・票1・AP 威胁识别（只读定位）・编程侧・v1（执行窗 d132347b・12-23）

令面＝`production/sprint-52/SPR81_主理人裁定_票1判收与AP威胁识别_v1.md`（c87febd1）・HEAD=4771fcd・冻结表＝四十三取 4180d2c6（39 表行）。
本票定性＝**零改动定位票**：按令先只读定位 `threats` 取数 ⇒ 落裁定件 **B 支**（threats 另有口径・⛔ 漏计），故 **⛔ 动 `scripts/` 一行・⛔ 改数值・⛔ 自宣通过・⛔ 自起票**；只回报「AP 为何不再输出伤害」＋同 seed 同面复测两趟。

## 一・结论先给裁：`threats` 不是漏计，是三件事叠出来的读数差

| # | 事实 | 出处（现读磁盘） |
|---|---|---|
| 1 | `n_threat` 只数**150px 内**且 `not e.dead` 的敌人 | `scripts/player.gd:2900-2910`（`if ed < 150.0:` :2908・`if not is_instance_valid(e) or e.dead:` :2904） |
| 2 | stall 行的 `alive=` 另有口径：group 内 `is_instance_valid` 且 `not is_queued_for_deletion()` 即计数——**无半径、不看 `dead`** | `scripts/game_main.gd:902-907`（打印实参在 :888） |
| 3 | `[SMOKE-AP]` 是**变态沿打印**，只有 eco 换了才落一行 ⇒ 行内 `threats=` 是那一拍的**快照**，不是当前值 | `scripts/player.gd:2951-2957`（`if _ap_eco == s: return` :2955） |

⇒ 「elite `alive=1` 而 `threats=0`」＝两套口径 + 一个过期快照，**不是同一个计数算错**。⛔ 改 autopilot 计数（改了也不会多打出一发伤害，见 §二）。

## 二・更要紧的一条：本窗此前的说法要改口

### 2.1 AP 并没有"停止攻击"，精英血一直在掉

`[SMOKE-STALL]`（8 秒无一杀才 dump・game_main:731-740）里 ogre 血量按拍单调下降。**四趟同面同 seed**（r1/r2＝SPR81 判收面在册・r3/r4＝本票重放・起表/末表腿内现算）：

| 趟 | dump 枚数（去重后） | 首拍 (t, hp) | 末拍 (t, hp, 距玩家) | **实测掉血速率** | 精英池 81 打完需 |
|---|---|---|---|---|---|
| SPR81 r1 | 20（19） | 34.2・47.4 | 178.6・**4.4**・13.6px | **0.298 hp/s** | ≈272 s |
| SPR81 r2 | 20（20） | 29.6・68.0 | 178.0・**26.7**・13.6px | **0.278 hp/s** | ≈291 s |
| 本票 r3 | 31（31） | 30.1・55.6 | 270.7・**0.2**・294.7px | **0.230 hp/s** | ≈352 s |
| 本票 r4 | 12（12） | 30.0・65.0 | 113.1・**35.1**・14.3px | **0.360 hp/s** | ≈225 s |

（`[SMOKE-E]` 首枚四趟皆 **hp=81**・data.gd:69 基 52×精英系数・⛔ 本窗不推系数，只报实测。）
⇒ **卡关性质＝"打不动"，不是"打不到"**：一枚 f1 精英要 225～352 秒连续交战才掉得完。**r3 实测把这条走通了**——t=270.7 时 ogre 只剩 **0.2 hp**，随后清房推进到 `(2,1)` **boss 房**（t=275.3 `kills=18 enemies=3`），最终 t=282.4 死于 boss（`death_ctx kind=boss alive=1 pos=(199.0, 311.0)`・STALL 拍 boss hp=372・距玩家 **2.2px**），全程 kills=23／t=282.4。**所以 甲-3 之后 f1 精英是可战胜的，代价是 4 分钟一枚。**

### 2.2 死因是"被贴身＝一击致死"，不是血线慢慢漏光

`[SMOKE-P]` 探针（2.0 秒一拍）里玩家 hp 的**全部取值**：r1＝{3}・r2＝{3}・r3＝{3,1}・r4＝{3}——四趟到死前都没出现"3→2"这类渐变；且 **r1／r2／r4 的死亡与 STALL 拍上 ogre 贴脸是同一拍**（r1 t=178.6・dist 13.6・`DONE t=178.6`；r4 t=113.1・dist 14.3・`DONE t=113.1`）。对得上数值面：ogre `dmg: 4`（data.gd:69）vs `BASE_MAX_HP := 3`（player.gd:23）⇒ **一发不减免的伤害就超过整个血池**，这场仗不是消耗战，是"一次都不能被摸到"。（减免入口确在：`_invuln_t`／`shield_charges`／盾反／自动格挡・player.gd:3001-3034，r3 的 hp=1 说明吃过一次带减免的打，但四趟都没有"逐拍掉血"的轨迹。）

### 2.3 输出为什么这么低——断供链（每环皆有文件:行・皆现读）

1. **AP 一直想打**：`autopilot` 支有目标即 `want_shoot = true` 并带预判提前量，`_nearest_enemy()` **无射程上限**（`var best_d := 1e9`）——player.gd:1034-1046・:2845-2854。
2. **开火被蓝卡死**：`_fire()` 在 `if mana < cost: return` 早退（裁-106 删弹匣后蓝是唯一限制）——player.gd:1108-1120（B-01 口径）。zhushan `ling_cost: 1`・`dmg: 1.0`・`interval: 0.30`（weapons.gd:46-54）⇒ 蓝=0 时一发都出不去。
3. **只有技能窗免费**：`if skill_active(): cost = 0.0`（裁-169）——:1117-1118；AP 自动开窗 `if autopilot and skill_cd <= 0.0 and _nearest_enemy() != null:`——:673-674。
4. **窗窄 CD 长**：`SKILL_CD := 22.0`／`SKILL_DUR := 6.0`——:21-22・置值 :421-422・递减 :3172-3173 ⇒ **免费开火占空比 = 6/22 ≈ 27.3%**，余下 72.7% 蓝门全闭。四趟上升沿（开窗）枚数：r1 **7**／r2 **7**／r3 **12**／r4 **4**。
5. **蓝无自然回复**：player.gd:356 原注释「⛔ 无自然回复：本函数只由灵光拾取 / BOSS 击杀回满 / 完美格挡(切片二) 调用」；回复口 `add_mana`（:357-358）由 pickup.gd:155 `LING_GAIN * mult`（SPR80 甲档 = 12.0）驱动，`reset_mana_full`（:362-365）只进层时来一次 ⇒ **+12 只买 12 发（3.6 秒连发）**。
6. **正面甲税**：`slug.gd:1230-1236`——`armor > 0.0 and from_dir.dot(_face) < -0.35` 才乘 `(1-armor)`；ogre `armor: 0.85`（data.gd:68）⇒ 正面命中只吃 **×0.15**（1.0 → 0.15/发）；乙2（player.gd:2928-2942）正是为绕开这条税而生的绕背轨道。

### 2.4 `mana=0` 是"光不够"还是"没光"——四趟对照把这条说清了

乙1 灵光闸（:2918 `if not skill_active() and mana < 2.0 * cost:`）**只在场上真有光时**才打印 `eco=grab`（:2919-2922）。四趟 `grab` 枚数：r1 **4**（末次 t=34.3）／r2 **4**（末次 t=37.1）／r3 **10**（尾段 t=274.8/279.4/281.1 仍在抢，且 `eco=fight mana=12` 说明吃到了）／r4 **5**（末次 t=?）。
⇒ r1/r2 的"自 t≈39/40 起 `mana` 每拍 0、再没回过"＝**该段场上没光可吃**，不是有光不捡；r3 拿到 10 枚光就撑到了 boss 房。**这条直接说明：把 AP 的"识别/走位"修好并不能凭空造出蓝**——蓝的供给是掉落驱动的（本窗 ⛔ 用"日志里没有"断言"场上没有"：`ling` 字面在四份 real 日志里都恰 1 枚且是无关的 S43-AUDIO 行）。

### 2.5 变态周期与代码模型逐拍吻合（"我只读、没瞎猜"的自证）

r1 断供段 eco 严格 `flank ↔ away` 交替・**周期恰 22.0 s**＝`SKILL_CD`：`away@38.5 flank@40.7 away@52.8 flank@62.7 away@74.8 flank@84.7 away@96.8 flank@106.7 away@118.8 flank@128.7 away@140.8 flank@150.7 away@162.8 flank@172.7`。按 :2918/:2923/:2937 的分支顺序推：开窗沿 t0 → 6 秒内 `skill_active()` 为真跳过蓝门 ⇒ 落 flank；t0+6 起 `skill_cd=16>6` ⇒ `away`；t0+16 起 `skill_cd≤6` 使 away 支不成立 ⇒ 回 `flank`；t0+22 再开窗（eco 未变故不打印）。**预测打印间隔 12 s／10 s，实测 12.1／9.9**（r2 同形）。旁证：r1 `[SMOKE-P]` 88 拍里 `skill<6` 恰 24 拍＝27.3%，与 6/22 同值。

## 三・威胁读数 vs 实际距离——150px 口径的正向自证

把每次 `[SMOKE-STALL]` 拍上 player↔ogre 的真实距离算出来（头行 `player=(…)` + 同块 `ogre … pos=(…)`）：

| 趟 | 末 6 拍距离(px) | 20~31 拍里 <150px 的拍数 | 结论 |
|---|---|---|---|
| r1 | 663.1 → 529.0 → 369.9 → 222.4 → **13.6 → 13.6** | 3／19 | 绝大多数拍上精英本来就在 150px 外 ⇒ `n_threat=0` **按定义正确** |
| r2 | … → 222.4 → 102.8 → **13.6** | 5／20 | 同 |
| r3 | 484.4 → 256.6 → 478.7 → 208.2 → 294.7（→ boss 2.2） | 4／31 | 同 |
| r4 | 489.1 → 291.3 → 70.9 → **14.3** | 3／12 | 同 |

r1 全部 57 枚 eco 行的 `threats` 分布：`idle` 全 0（9 枚・定义正确：`_ap_eco_note("idle", ZERO, 0)` :2894）・`away` 全 0（7）・`fight` 0×13／2×5・`flank` 0×13／1×3／2×3・`grab` 0×1／1×2／2×1；**所有 `threats>0` 的行都落在 t≤32.1 的多敌未断供段**。r3 尾段反而常见 `threats=2`（grab/away/fight 三枚皆 2・t=274.8~279.4・boss 房 `enemies=3`）。
⇒ 贴脸那几拍之所以看不到新读数，是 **:2955 的边沿打印没被触发**（eco 没换），不是判据漏了它。

## 四・站位被顶死的结构后果（给裁量，本窗不动手）

- AP 站位带：`d<100 逃 / 100≤d<150 定 / d≥150 半速逼近`（player.gd:2946），**无"贴墙时改横向绕行"支**。实测 r1/r2 玩家被钉在房间右边线（`(681,203)`／`(681,421)`），ogre 走到 13.6px。
- 唯一场边逃生阀 `_ap_edge_dash` 要求 `n_threat >= 2`（:2963-2966），**甲-3 之后 f1 精英房头一枚 ogre＋清场到 `enemies=1`** ⇒ 该门结构上永不满足；而空间前置条件其实已成立：`ARENA_W=44`・`TILE=16` ⇒ 右边线 704px（game_main.gd:59-61），x=681 已进 :2968-2970 的 60px 边带，**只差 `n_threat>=2` 这道计数门**（乙2 支路 :2941・乙3 fight 支路 :2949 同卡此门）。
- §二.2 说清后果：一击即死（dmg 4 > hp 3）⇒ **一次贴脸就结束整趟**，逃生阀失效不是"少个花活"，是直接死因链上的一环。
- 待裁候选（⛔ 本窗一律不动手）：① 边沿突进门槛改成与只数无关的判据（"有目标且贴边"一类・AP 侧一行・⛔ 数值）；② 若要 `threats` 与 `alive=` 对齐，须连带评估 ① 被同时激活的副作用；③ 真要压交战时长只能动 DPM／蓝经济（窗宽比、`ling_cost`、正面甲税、灵光投放密度），那是数值档，⛔ 出本票红线。

## 五・同 seed 同面复测两趟（本票在册件）

腿＝`_tools/spr82/leg_t82_real.sh`（面号 §八）・链＝`_tools/spr82/chain_s82.sh`・env 三枚 `SMOKE=1 SMOKE_SEED=12345 SMOKE_CAMPAIGN_REAL=1`（与 SPR81 r1/r2 逐字同口径・腿内自证枚数＝恰 3）。**两趟皆绿（硬红枚=0）**・链 `begin=16:13:00／end=16:17:02・RC_ALL=0`。

| 项 | **r3**（log 21d7551b） | **r4**（log cbfd3dc7） | 承面对照 SPR81 r1／r2 |
|---|---|---|---|
| `DONE` | `died floor=1 kills=23 t=282.4` | `died floor=1 kills=15 t=113.1` | `kills=15 t=178.6`／`kills=15 t=178.0` |
| 最远层／终局 | 1・`died`=1・`passed`=0・`death_ctx kind=boss` | 1・`died`=1・`passed`=0・`death_ctx kind=elite` | 同・皆 `kind=elite` |
| ogre 峰值（census／STALL） | **1／1** | **1／1** | 1／1・1／1 |
| AP 行枚・mana 账 | 80・ntot=74 n0=26 **first0=39.0** lastnz=281.1 | 48・ntot=44 n0=7 **first0=44.5** lastnz=40.8 | 61・ntot=57 n0=13 first0=40.7／54・ntot=52 n0=14 first0=38.8 |
| 探针・开窗沿・hp 档 | P=140 edges=**12** hps={1,3} | P=55 edges=**4** hps={3} | P=88 edges=7 hps={3}／同 |
| eco 分布（r3） | grab 10／away 13／flank 23／fight 18／idle 10・`threats=0` 拍=60 | grab 5／away 3／flank 13／fight 14／idle 9・`threats=0` 拍=37 | — |
| ogre 停滞 | ndump=31 last=**0.2** hold=3 holdhp=20.8 | ndump=12 last=**35.1** hold=4 holdhp=35.1 | 20/4.4/3・20/26.7/3 |
| `enemies` 峰值 | 3 | 4 | 4／3 |
| 四门・引擎族 | `problems=0`・`^[ERR]／ok=false／^[WARNING]`=0/0/0・引擎族红=0 | 同 | 同 |
| ZL 残卷闸 | 行枚=0・盘上枚=0（未通关趟须 0） | 同 | — |
| G9 退出账 | 枚=0（只报不判） | 枚=0 | — |

**复测要说的事（照实）**：结构不变量四趟全同（`floor=1`・`died`・`passed=0`・ogre 峰值 1・DONE 恰 1 枚・四门零）；但**过程量分歧极大**（t=113.1～282.4・kills=15～23・开窗沿 4～12・grab 4～10）——同 seed 同面仍如此，因为 `Game.time` 吃真实 delta。所以：**"每趟都死在 f1 精英房"这个说法本窗撤回**，准确说法是"四趟都停在第 1 层，其中一趟打赢精英推进到 boss 房再死"；而**没变的是掉血速率 0.23～0.36 hp/s 与 27.3% 占空比**——这两项才是系统性的。

## 六・牙的设计（零改动票的牙在"面不许漂"与"口径不许漂"两处）

- **零改动自证（〇a）**：`git status --porcelain` 现读空・`scripts/game_main.gd`=80a29a5c／`scripts/player.gd`=6fa2dd6a（与裁定件登记逐字等）・在册十件面逐枚钉・冻结表四十三取现跑 `md5sum -c`：**表行=39・OK=39・FAILED=0**（r3/r4 两腿皆如此＝四十三取已含 SPR81 两件，本票零动）。
- **口径断言（〇b・防"我读的是另一份码"）**：`if ed < 150.0:`=1・`n_threat += 1`=1・`if not is_instance_valid(e) or e.dead:`=2・`var best_d := 1e9`=1・`func _smoke_alive_enemies() -> int:`=1・`if is_instance_valid(e) and not e.is_queued_for_deletion():`=1——漂即硬红停判。
- **数值面断言（〇c・防"顺手改了数值"）**：`if mana < cost:`=1・`const SKILL_CD := 22.0`=1・`const SKILL_DUR := 6.0`=1・`want_shoot = true`≥1・`"ling_cost": 1,`=1・`"dmg": 1.0, "interval": 0.30`=1・ogre `armor` 行=1・AP 自动开窗行=1。
- **承面棘（〇d）**：甲-3 新式=1・旧式残留=0・`LING_GAIN := 12.0`=1・采 A 行=5。
- **ogre 枚数棘＝三段夹具**：票前 `SPR80T1__real_r11c.log`（77f5ead7）须 **2/2**・判收面 SPR81 r1（d9e0e27a）须 **1/1**・本趟须 ≤1；**实测 2/2・1/1・1/1**（r3/r4 各自现读），夹具对不上＝腿内硬停。
- **门控／LING 腿为何不跑**：`scripts/` 面逐字未动 ⇒ g1（67a9b835）／l1（c30a83e8）账直接沿用 SPR81 判收面；腿内 `T82R|SEG` 行显式声明 ⛔ `lg_seg_chk`，并由 〇a 现读复证面号。
- **对账行现算**：SPR81 r1/r2 的 DONE／mana 账／停滞账由腿内 python 现读现算打印，⛔ 手抄（新例㉒・G8）。
- **⛔ 覆写旧 log**：TAG 制（r3/r4），腿内 `lg_tag_abort` 见同名即停。

## 七・红账／事故附录（照记）

1. **首链起跑线红（b5tuun6l0・exit 1）**：根因＝启动命令把 stdout 重定向到 `_tools/spr82/logs/chain_main.out`，而 `logs/` 目录尚不存在——**bash 的重定向先于脚本内的 `mkdir -p`**，整条命令在起跑前即失败，`chain_s82.sh` 首行未执行。后果面：⛔ 无 log・⛔ 无 TAG 占用・⛔ 无红腿记录（不是腿判红）。处置＝建目录后原面重发 r3/r4，腿件链件一字未改。入库教训：**串链腿的日志目录须在启动命令里先建**（`mkdir -p … && …`）。
2. **本窗一处过早推断被自己的数据推翻（据此撤回）**：初判「连续 3 拍零伤害＝约 24 秒 AP 完全停火」。逐拍对 `t=` 后发现 SPR81 r1 **末两拍同为 t=178.6**（死亡帧把同一 dump 打了两遍），且整段伤害是持续在落的；去重后四趟速率 0.23～0.36 hp/s。据此本简报把结论从"AP 停止输出伤害"改写为 §二 的"输出速率追不上精英血池 + 一击致死"。腿内 `ogre_hold` 的 `hold` 值**未做 `t` 去重**（r3 hold=3・r4 hold=4 仍可能含重复拍），故本件只当**线索**、⛔ 当判据；若要转正成机检须先给 `ogre_hold` 加去重，另立票。
3. **`mag=0` 是探针噪声，⛔ 当断供证据**：`[SMOKE-P] hp=3 mag=0 weapon=zhushan` 里 `mag()` 对非近战武器**恒返 0**（player.gd:341-344・SPR44 裁-165 收窄为近战架式配额），zhushan `kind: "projectile"`（weapons.gd:48）⇒ 与蓝门无关。
4. **非确定性口径升级（承 SPR81 §六-4）**：本票两趟把散度实测放大了两个量级（t 113.1 vs 282.4），故复测腿只断结构不变量（层／ogre 峰值／DONE 枚／四门／引擎族／ZL），⛔ 断言精确 `t`、精确 kills、精确行数。凡引用过程量处，本简报都标了趟号与 log 面。
5. **`r3` 早停耗时 144 s／`r4` 62 s・`rc=1` 为名杀产物**（早停触发词 `[SMOKE-CAMPAIGN-REAL] DONE`・腿内已声明 ⛔ 判崩）・毕 godot 进程=0（两腿皆现读）。

## 八・交件清单（面号与回电同一次 md5sum 批量现取＝新例㉒）

| 件 | 面号 |
|---|---|
| `scripts/game_main.gd`／`scripts/player.gd`（本票**零改动**） | 80a29a5c／6fa2dd6a |
| `_tools/spr82/leg_t82_real.sh`／`_tools/spr82/chain_s82.sh` | a509e390／7f07412d |
| `logs/SPR82T1__real_r3.log`／`logs/SPR82T1__real_r4.log` | 21d7551b／cbfd3dc7 |
| `logs/chain_main.out`／`logs/chain_real_r3.out`／`logs/chain_real_r4.out` | 5e593b89／f664b40e／11c64cf5 |
| 在册零动面（data／dungeon／pickup／weapons／validate／game_state／hud／menu） | d082a8c9／96d44e6b／e219c89e／eec5ee8d／37adbbb6／43c7b65a／c6bfc5fb／017ce106 |
| 冻结表（四十三取）／裁定件 | 4180d2c6（39 表行・本轮 39/39 OK・FAILED=0）／c87febd1 |
| 承面对照（SPR81 判收面） | real r1 d9e0e27a／r2 a13819a8・gate 67a9b835・ling c30a83e8・简报 ea92b326 |
| 夹具面（票前） | `SPR80T1__real_r11c.log` 77f5ead7 |
| 腿件基座 | `_tools/_template/leg_common_v2.sh` a551cc9d・`_tools/s48_wave2/guard_instance.sh` 51cb89e3 |
| HEAD・工作区 | 4771fcd・两腿收口各现读 `git status --porcelain`＝**空**（`T82R|POST|git status=[]`）；本简报落盘后仅多出 1 条**未跟踪**项＝简报自身，`scripts/` 仍零动 |

本票**改动面＝空**：`scripts/` 十件面与起程逐字等・工作区干净・HEAD 未动。

## 九・下一步（等裁・⛔ 自起票）

1. 请主窗判收本票。零改动票若判收则盘面无须刷冻（四十三取 4180d2c6 仍 39/39 OK）；本窗 ⛔ commit／push。
2. 若方向＝**AP 站位／逃生阀档**：候选见 §四-①（与只数无关的边带判据），另票施工＋同 seed 复测。
3. 若方向＝**交战时长／DPM 档**：§二 给齐全部约束项（81 池・0.23～0.36 hp/s・27.3% 占空比・`ling_cost 1`・正面 ×0.15・+12＝12 发・grab 供给随机），且 §二.1 的 r3 证明**现面已可战胜 f1 精英**——是否继续投入由主窗裁。
4. `ogre_hold` 的 `t` 去重缺陷（§七-2）若要转正成机检，另立票。
