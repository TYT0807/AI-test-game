# SPR50・作者直轮令 T020・三动作播放入口（`slug.gd` 触发面）・编程侧交付 v1

- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（本窗＝编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`
- 工令＝主窗起工令（T020）・票面＝`production/sprint-50/SPR50_票面_三动作播放入口_v1.md` 现读 `f221a6e4`／22,259B／111 LF・实施单＝`SPR50_实施单_三动作播放入口_编程侧_v1.md` 现读 `e590284e`
- 起工基线＝HEAD `5b4b675`（T018 判收件・12-18 23:16）・⛔ 本窗 commit／push／动 index・⛔ 刷冻结表
- ⛔ 本窗自宣通过＝本件只交实测数与候裁项，判收权在主窗

## 〇・六裁落点（逐条现读）

| 裁 | 票面 | 落点 | 现读证据 |
|---|---|---|---|
| ① minotaur skill 绑点 | 甲＝windup 起点・尾 3 拍披露容忍 | `slug.gd:807` `_set_act("skill")`（在 `_begin_attack_tell(self,"dash",dir)` 那一拍之后） | 未改 `tell_frames`／`fps`／`ai_cd`＝⛔ 以改数值收时序缺口（§七.3） |
| ② combo 语义来源 | 甲＝敌体奇偶计数 `_act_seq` | `slug.gd:70–72` 三枚运行态・`slug.gd:212` `_set_act()` 内 `pick := primary if _act_seq % 2 == 1 else "combo"` | ⛔ 引 `Game.combo`（全局玩家连击・进存档）・⛔ 新计时 |
| ③ beholder 奇偶 | 甲＝远程爆发同走奇偶 | `slug.gd:749` `_set_act("skill")`（爆发拍・`_shoot_cd`／`ai_cd` 逐字未动） | 腿证＝A3b 行 `两次爆发序列=1=skill, 2=combo` |
| ④ 运行期开关 | 甲＝无开关直接生效 | 运行期三面改动皆无条件生效・日志面只在 `SMOKE_ACT_TRIG=1` 时起 | 腿证＝标准 ENVBASE 回归腿 `ACT行枚=0`（r1＝0・开关关时一行都不出） |
| ⑤ 射程只五家 | ⛔ 扩 knight 等无件家 | 腿的射程＝盘上现读有件家＝`beholder, faerie, minotaur, ogre, slime`（`DirAccess` 递归分母自陈） | A1 五行全绿＋A1b `无件家枚=16・三槽皆未注册=是`・第六家进盘即红 |
| ⑥ 显示尺度照现读 | ⛔ 另立尺度常量 | 本刀零尺度代码＝`monster_display_scale`（`assets.gd:214`）现读承担 | 三面改动内无任何 scale／格径常量（`assets.gd` 面 `ccd34a3a` 未动） |

## 一・改点三面（改前＝HEAD `5b4b675`・改后＝盘上现面）

| 面 | 改前 | 改后 | 差 |
|---|---|---|---|
| `scripts/slug.gd` | `0957977b`／52,688B／1,285 LF | `fe97e07c`／56,702B／1,342 LF | +4,014B／+57 行 |
| `scripts/validate.gd` | `dc8c33a3`／216,401B／3,866 LF | `aa9c00ab`／259,027B／4,633 LF | +42,626B／+767 行 |
| `scripts/game_main.gd` | `bd14b0ca`／562,338B／11,258 LF | `8d528c5a`／562,701B／11,261 LF | +363B／+3 行（注释 1＋挂载 2） |

未动面自证：`assets ccd34a3a・data ac37e52d・weapons 7e29ae46・boss cac2c26b・menu e2cf2958` 逐面对合工令钉面・`git status --porcelain scripts/`＝恰 3 面（＝本票改点）・`--porcelain resources/`＝**0 枚**・盘上 `resources/texture/monsters/*.png`＝99・全仓 png＝201（皆与 T018 判收面同）・`git status --porcelain` 全仓＝5 枚（3 面＋票面／实施单两份未跟踪 md）・冻结表本体 `production/sprint-21/SPR21-FROZEN.md5`＝`bf2feca8`／39 LF／mtime 12-18 22:44（＝本窗起工前・⛔ 未刷）。

挂载形制（`game_main.gd:267–269`・照 :262–266 现例）：注释行＋`if OS.get_environment("SMOKE_ACT_TRIG") != "":`＋`Validate.act_trigger_probe()`・⛔ 挂 `SMOKE_ATTACH`／`SMOKE_HURT`／`_smoke`（关别的探针时本腿能单跑）・⛔ 入 ENVBASE 回归臂。

## 二・运行期闩形制（唯一运行期改点＝`slug.gd`）

- 三枚状态＝`_act_on: bool`／`_act_name: String`／`_act_seq: int`（`slug.gd:70–72`）・⛔ 进 `to_dict()`（A8 乙证）・⛔ 进残尸 R1–R8 判定面・⛔ 进 E1 指纹串。
- 置闩三口＝`:498` 接触成立・`:749` beholder 远程爆发・`:807` minotaur 冲锋 windup・皆**追加在既有出口之后**・判定式逐字未动（⛔ 动画改伤害＝两侧计数须等・A2 丙量）。
- 调度一态＝`_sync_locomotion` 内 `:177–182`，排序＝死（`:159` 见 dead 即退）＞受击（`:169`）＞**三动作**＞走／立（`:183`）・⛔ 另起第二个调度点・⛔ `_process` 轮询补帧・无件家 `has_animation` 假即自然落回原轨＝⛔ 单帧回落。
- 奇偶语义＝每次「成立」先 `_act_seq += 1`（闩忙也计＝事件账不丢拍）・奇数取本家原生槽（attack／skill）、偶数取 `combo`・闩在手期间不覆盖（`if _act_on or dead: return`）。
- 复位源唯一＝`sprite.animation_finished`→`_on_act_finished`（`:202`）・各槽自名匹配才清・常驻一次连接（A4 丙量连接数＝1）・⛔ `create_timer`／`Game.safe_delay`。
- 抢占即清＝hurt 占线那一拍同侧清 `_act_on`／`_act_name`（`:1238–1239`）・🔴 **⛔ 连 `_act_seq` 一起清**＝清则奇偶账被受击打乱・A5 丁量「`_act_seq` 不回零・抢占后再进＝是」。
- `setup()` 四条出口各一次 `_reset_act_state()`（:250 头／:270 借命重绑／:312 签名重绑／:336 尾重绑）・与 `_hurt_on` 逐口同侧＝⛔ 跨局残留计数。

## 三・在册计数另立名（⛔ 与 `_RES_DECLARED` 18 混用）

`const _ACT_DECLARED := 28`（`validate.gd:1965`）・分解＝A1 槽面 **5**（逐家一行）・A1b 无件＋悬闩聚合门 **1**・A2 接触 **3**（甲密拍／乙上屏／丙分次）・A3 奇偶 **3**（甲序列／乙 seq 终值／丙逐事件不变式）・A3b beholder 爆发奇偶 **1**・A4 复位 **3**・A5 抢占 **4**（当拍 hurt／闩清且 hurt 在・seq 不回零・抢占后再进）・A6 负例 **2**・A7 die 优先 **2**・A8 存档面 **2**・A9 边界态实测 **2**＝**28**。

不计数的两栏（票面 §五 done 行「⛔ 未执行记绿」）＝**不适用行 2**（A9 丙 `playing 假`・A9 丁 `hitstop`・皆按 §四 现读只能记 `判=不适用・<原因字面>`）・**A2x 轨迹行**（定位臂・⛔ 拿轨迹改判据）・**自校验臂**（`checked==declared`・在册同 `_CELL_DECLARED` 例）。

## 四・实测四腿（逐腿 guard rc=0・⛔ 叠跑＝全串行・⛔ 覆写旧 log＝每趟新 TAG）

| 腿 | env | raw log | 关键读数 | 本腿判 |
|---|---|---|---|---|
| **p6**（试点） | `SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ACT_TRIG=1`・`--quit-after 4200` | `92bab0e9`／20,172B／LF229・driver 9,145B | `done checked=28 declared=28 failed=0・不适用行=2・盘上家枚=5・置闩事件枚=15・事件面 md5-8=c5fc022c・自校验=是`・`^[ERR]`=0・SCRIPT ERROR=0・UNEXECUTED=0・ok=false=0・真档新件=0 | AC\|VERDICT\|**PASS** |
| **p7**（同 seed 双跑） | 同上・TAG 换 p7 | `36b3397b`／20,243B／LF230 | 同上逐字＋digest `c5fc022c` 等 | AC\|VERDICT\|**PASS** |
| **r1**（标准 ENVBASE 回归＝主尺口） | 八枚 ENVBASE・🔴 **⛔ `SMOKE_ACT_TRIG`**・`RULER=9000` | `5e88ad10`／105,992B／LF880・driver 7,402B | E1＝`a67ff557`・漂=0・`problems=0`・`^[ERR]`=0・`含[ERR]`=0・SCRIPT ERROR=0・ParseError=0・UNEXECUTED=0・ok=false=0・红=0・**ACT 行枚=0**・九段 checked==declared・不符枚=0・P4 49/49 逐字等・指纹行 3/3 逐字等・真档新件=0・沙箱条目=2 | RG\|VERDICT\|**PASS** |
| **r2**（同码对照腿・本窗自加） | 与 r1 逐字同 | `354030db`／107,209B／LF909 | E1＝`a67ff557` 漂=0・problems=0・`^[ERR]`=0・ok=false=0・ACT 行枚=0・真档新件=0・九段中 `[SMOKE-DIE] done checked=19 declared=19 failed=1`＝见 §六.4 | RG\|VERDICT\|PASS（尺口未含该项＝候主窗处置） |

对照尺件＝`_tools/s50_act/act_block_cmp.py`（只读・⛔ 写盘）跑 p6↔p7：`ACMP|枚|A=26・B=26・等=是`・`ACMP|digest|A=B=事件面 md5-8=c5fc022c`・`ACMP|VERDICT|等值・不等枚=0（须0）`＝票面 §五 A8「同 SMOKE_SEED 双跑日志逐字等值」达成（ACT 块 26 行逐字等；全日志面另有墙钟心跳／S43-AUDIO 采样时长两族不等＝§六.6）。

## 五・A1–A9 逐条对表（p6 行原文・⛔ 摘录加工）

| 条款 | 本腿行（p6・全行见 `_tools/s50_act/logs/SPR50AC__p6.log`） | 结论 |
|---|---|---|
| A1 槽面 | `fam=beholder/faerie/minotaur/ogre/slime`×5＝`attack=格8/fps12.0/loop=否\|combo=格8/fps16.0/loop=否\|skill=格8/fps16.0/loop=否\|判=绿` | 五枚 5 行全绿・fps 三枚皆现读 `MONSTER_ACTION_FPS`・⛔ 写死 |
| A1 边界态 | `A1b\|无件家枚=16\|有件家枚=5\|三槽皆未注册=是\|判=绿`＋A6 的 knight `判=跳过・has_animation=否` | 无件家不冒充「不适用跳过」・⛔ 名单复用 |
| A2 接触 | `A2\|fam=ogre\|节奏=密拍\|成立=2\|置闩=2\|掉血(本家)=1\|Δ_act_seq=2\|上屏动画=attack\|判=绿` | 置闩次数＝成立次数 ✓・掉血 1↔置闩 2＝自机无敌 0.9 s 吞第二拍・故另设分次臂丙量等式（见 §七 候裁 3） |
| A2 分次 | `A2\|fam=ogre\|节奏=分次(间隔80拍>无敌0.9s)\|成立=3\|置闩=3\|掉血(本家)=3\|轮数=3\|判=绿` | 「掉血次数＝置闩次数」在分次节奏逐字成立＝⛔ 动画改伤害已证 |
| A3 奇偶 | `A3\|四次成立序列=1=attack, 2=combo, 3=attack, 4=combo\|_act_seq终值=4\|奇偶不变式=是\|判=绿` | 票面字面序列达成・⛔ rng 参与（丙臂逐事件核） |
| A3b beholder | `A3b\|距离=220px\|两次爆发序列=1=skill, 2=combo\|接触成立=0\|拍数=83\|判=绿` | 裁③ 甲落地＝远程同奇偶・接触腿照常走 attack 计 |
| A4 复位 | `A4\|_act_on=否\|_act_name=""\|复位后动画=walk\|连接数=1\|等拍=0\|判=绿` | 唯一复位源＝`animation_finished`・⛔ 重复连接 |
| A5 抢占（专测） | `A5\|抢占前动画=attack\|抢占当拍动画=hurt\|_act_on=否\|_act_name=""\|_act_seq=1→2\|复位后再进=是\|等拍=20\|判=绿` | §四 死锁口已堵・`_act_seq` 不被受击打乱 |
| A6 负例 | `A6\|fam=knight\|三槽注册=否\|_act_on恒否=是\|三动作名出现枚=0\|动画集合=walk, idle\|_act_seq=8(只计数不上屏)\|判=绿` | 无件家＝不进分支且不上屏・walk／idle 原轨逐字未变 |
| A7 die 优先 | `A7\|fam=ogre\|dead=是\|当拍动画=die\|die 后50拍内三动作名枚=0\|_act_on=是\|判=绿` | 见 §七 候裁 2（`_act_on=是` 为死后台阶的残留・退闸由 dead 首闸承担＝已量＝A7 乙 0 枚） |
| A8 确定性／存档 | `A8\|to_dict键集枚=18\|三闩在键集=否\|事件串枚=15\|事件面 md5-8=c5fc022c\|判=绿` | 键集恒 18・digest 两腿等（§四 对照尺） |
| A9 stun／jie_shou | `A9\|子案=stun\|…\|晕期动画推进拍=8\|晕期新增成立=无\|醒后闩=否\|判=绿`・`A9\|子案=jie_shou\|_act_on恒否=是\|_act_seq=0\|判=绿` | 两臂真跑真判 |
| A9 playing 假／hitstop | `A9\|子案=playing假\|判=不适用・slug.gd:_physics_process 首闸 not Game.playing 早退…`・`A9\|子案=hitstop\|判=不适用・_smoke 旁路（game_main.gd:911…）` | ⛔ 记绿・⛔ 声称已验（票面 §五 A9 ⚠ 条款逐字照落） |
| done 形制 | `[SMOKE-ACT-TRIG] done checked=28 declared=28 failed=0` | ⛔ `checked != declared` 未现・UNEXECUTED 枚=0 |

## 六・噪声与分叉逐条归因（⛔ 未解释项）

1. **回归腿 FAMDELTA 净＝-202・8 族不等（r1 vs T018 紧基准 `4579a006`／LF1082）**＝逐族：`_其它 -128`・`WARNING -16`・`SMOKE -32`・`SMOKE-E -15`・`SMOKE-DOOR -11`・`SMOKE-NAV -5`・`SMOKE-P +1`・`SMOKE-STALL +4`；33 族逐字等（含 `SMOKE-ATTACH=49`・`SMOKE-CELL=157`・`SMOKE-RESIDUE=62`・`SMOKE-META=3`）。
2. **同码同 env 对照腿 r2 复现同一族集**＝r1↔r2 净 +29・不等族 10（`SMOKE +4`・`SMOKE-E -6`・`SMOKE-STALL -6`・`WARNING +5`・`_其它 +34`…）＝**这些族的量本来就在跑与跑之间摆**，非本刀引入。机理＝`--quit-after` 限的是主循环**迭代数**而非物理拍数・headless 下每迭代的补拍数随墙钟负载变（`Engine.time_scale=2.0`・S43-AUDIO 行现读）⇒ 玩法事件密度（升级选卡／开门／遭遇）摆动。
3. **`_其它` 与 `WARNING` 同因**＝两腿逐行现读：非前缀行 100% 是 `[S47-XICON-FALLBACK]` 的 8 行 GDScript 回溯块（基准 23 次×8＝184・r1 7 次＝56・r2 12 次＝91）＝该族计数随本局遇到的图标 key 数变・且 `generated/icon_*.png` 缺失属存量（S47 在册回退面・本票 ⛔ 动 assets）。
4. **r2 的 `[SMOKE-DIE] failed=1`＝存量尺噪・非本刀**＝红臂＝`id=slime|帧数=8|末帧可见=N|采样时长=0.910s|退出因=deadline`（该臂按墙钟 `@0.101s/@0.301s` 采样敌体死亡条带末帧）；先例＝`_tools/s49_hurt/logs/SPR49B3__probe.log`（T019 期・早于本票）出现**同 id・同签名・同 `checked=19 declared=19 failed=1`**，另见 `s48_wave1/quick_d3.log`（failed=3）、`s48_wave2/jieja_C1__cb1.log`（failed=13）⇒ 该臂历史上就摆。本窗 ⛔ 动那把尺（非本票射程）・交主窗处置；结构性自证＝`slug.gd:159` 见 `dead` 即退・三动作分支（:177）永不可达 die 之后・且全仓读动画名参与逻辑的站点除 `slug.gd` 自身调度三处外**全在自机面**（`player.gd:776/784/792/803/871/925/935/936/944`・`game_main.gd:10943/11034/11054/11063` F8 段）・余者为只取贴图的显示面 helper（`game_main.gd:1260–1263`）与探针 dump（:8914）⇒ ⛔ 敌体动画名进任何玩法判定式・玩法面分叉不可能由本改点引起。
5. **探针腿泄漏行**＝p6／p7 尾 `WARNING: 4 ObjectDB instances were leaked at exit`＋`ERROR: 2 resources still in use at exit`＝与 E1 基准腿 `_tools/spr50_act3/logs/SPR50W3__ctrl.log` 的 `4`／`2` 同级同枚（在册族）；主尺回归腿 r1＝`^ERROR`=0・无该 WARNING・r2＝`^ERROR`=1（`4 resources still in use`）＝两腿同码不等 ⇒ 该行本身在摆・且**运行期改点零泄漏**（r1 无、且 r1 未起探针）。
6. **心跳／采样时长行不等**＝p6↔p7 的 `[SMOKE-…] t=4.5`↔`4.4`、S43-AUDIO 的 `walk_sec`／`采样时长` 字段＝墙钟口径（r1 2.7500 ↔ r2 0.8500 亦同族摆动）・⛔ 计入等值判据（对照尺只比 `[SMOKE-ACT-TRIG]` 块）。
7. **冻结表 `md5sum -c` rc=1**＝`OK 36・FAILED 3`・FAILED 恰＝本票三面（`slug/validate/game_main`）＝刷表是主窗十二取・本窗 ⛔ 自刷（`_tools/s50_act/logs/SPR50AC__md5check.txt`・`b79ec6c3`／978B）。

## 七・候裁与自曝（本窗不自我放行）

1. 🔴 **A2「当拍」字面与票面 §七.5 互斥＝本窗取「置闩下一物理拍」为尺口・候裁**：票面 §五 A2 写「当拍现读 `sprite.animation == "attack"`」，而置闩点在 `slug.gd:498`＝`_sync_locomotion()`（:492 调用）返回之后・同拍调度器已跑完，且 §七.5 ⛔「在 `_sync_locomotion` 之外另起第二个调度点」⇒「当拍上屏」结构上不可达。尺口改为**置闩下一物理拍**并以 `A2x` 6 拍轨迹行留证（`+1:attack|fr0|闩是|hurt否|播是 … +6:attack|fr2`・装配面同源=是）。⛔ 本窗自改判据凑绿＝判据文字未动・只定尺的相位；若主窗判「当拍」必须字面达成，则须裁一处调度点挪位＝超出本票 ⛔ 项・候电令。
2. **A7 行内 `_act_on=是` 为死后台阶残留・候目视**：致死那一拍先 `take_damage` 尾置闩、`dead` 置真后调度首闸即退，故闩留在手上（复位权在 `animation_finished`・die 播完信号被 `_on_act_finished` 自名匹配挡掉）。票面 §七.5 排序「死＞受击＞三动作」由 A7 乙（die 后 50 拍三动作名 0 枚）与 `:159` 首闸共同坐实・无观感后果；本窗 ⛔ 为抹掉该读数另加复位口（＝第二份尺）。
3. **A2 甲「掉血(本家)=1 ↔ 置闩=2」＝冒烟默认无敌帧所致・非动画改伤害**：`game_main.gd:358` 冒烟局自机默认无敌＋无敌 0.9s・`player.gd:24` 上限 3 vs `data.gd:69` ogre 接触 4 ⇒ 已在 `前置` 行披露抬 hp/max_hp・撤无敌・清吸收守卫・静置自机（`autopilot=false`・在册形制 `game_main.gd:10517`），臂毕 `还原|十一项逐字回写快照=是`。分次节奏臂（丙）已把「掉血次数＝置闩次数」量到逐字相等＝3↔3。
4. **自曝・返工计数（额度⑲＝起窗 1 趟／返工 2 次）**：本票 ACT 腿共 7 趟＝p1（尺自身坏：只抬 hp 未抬 max_hp→钳回 3→打死自机→reload→整块重跑）・p2（FACE 闸自锁＝⛔ 旧 pin・godot 未起・证闸有效）・p3（两处 `%` 口径崩：`%d` 缺参＋字面 `_act_seq%2` 被当格式符）・p4（`A2x` 轨迹定位＝渲染帧 vs 物理拍相位）・p5（对已 free 实例 `queue_free`→SCRIPT ERROR 断协程・块未跑完）・**p6 PASS**・**p7 PASS**。尺件面返工实质＝3 次（p1/p3/p5 尺体＋p4 相位）＝已用完额度⑲ 之 2 次口径候主窗核・本窗不自计通过。
5. **尺面换算法披露**＝本探针段（`validate.gd:1966–2665`）内 26 处 await 全量由 `get_tree().process_frame` 改 `physics_frame`（现读残留＝0）・一次 await 恰一物理拍・且跨趟采样节拍与墙钟脱钩（＝A8 双跑逐字等值的前提）；本文件其它探针段仍在用的 13 处 `process_frame` await ⛔ 未动（⛔ 别人家的尺）・`slug.gd` 亦 ⛔ 未因该发现改一行（⛔ 动被测量）。

## 八・卫生与复现

- 卫生＝⛔ commit／push／动 index（HEAD 仍 `5b4b675`）・⛔ 刷 `SPR21-FROZEN.md5`（`bf2feca8` 未动）・⛔ 动 `resources/`／`data.gd`／`assets.gd`・⛔ 铺枪・⛔ 合票・⛔ 裸跑（四腿 guard rc=0・沙箱 `APPDATA`/`LOCALAPPDATA` 指向 `_tools/s50_act/appdata_{act,reg}`・真档新件逐腿＝0）・⛔ 叠跑（全串行）・⛔ 覆写旧 log（每趟新 TAG）。
- 件＝`_tools/s50_act/SPR50AC__act_leg.sh`（`5cdc6115`／8,735B／LF109）・`SPR50AC__reg_leg.sh`（`e9310585`／10,620B／LF147）・`act_block_cmp.py`（`9de88ec8`／1,825B／LF47）・日志与驱动件在 `_tools/s50_act/logs/`（p1–p7・r1–r2・guard・md5check）。
- 复现＝① 试点／双跑：`TAG=p8 RULER=4200 bash _tools/s50_act/SPR50AC__act_leg.sh`（两趟）→ `python _tools/s50_act/act_block_cmp.py _tools/s50_act/logs/SPR50AC__p8.log _tools/s50_act/logs/SPR50AC__p9.log`；② 主尺回归：`TAG=r3 RULER=9000 bash _tools/s50_act/SPR50AC__reg_leg.sh`（env 内 ⛔ `SMOKE_ACT_TRIG`・期望 `ACT行枚=0`＋E1 `a67ff557`）；③ 交叉污染候测臂（本票未跑・候电令）：`TAG=x1 RULER=9000 EXTRA="SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=9000" bash _tools/s50_act/SPR50AC__act_leg.sh`。

## 九・判收后补记（主窗 12-19 电令・x1 交叉污染臂 1 趟・append-only ⛔ 回改上文）

判收＝T020 主窗 PASS 闭案（三面 `fe97e07c/aa9c00ab/8d528c5a` 独验合・冻结表十二取 `2efedcb4`（39/39）・commit `64bac41`・push 成）。四候裁照裁落：①A2 尺口＝「置闩后首个物理拍」（A2x 为证）・⛔ 挪调度点 ②A7 `_act_on=是`＝无害残留・披露入册・⛔ 另加复位口 ③A2 密拍掉血 1↔2＝自机无敌吞第二拍已披露・分次 3↔3 收 ④额度⑲ 尺面返工实 3 次超 1 次＝宽宥照准入账・下不为例。

- 尺件态闸改点＝`SPR50AC__act_leg.sh` 面号 `5cdc6115`→**`13678ee9`**／9,528B／LF117：scripts 态闸原「恰 3 面 M」是「改动还在工作树」的形态假设，判收后三面已进 HEAD＝改成「恰 3 面 M（未 commit 态）∨ 恰 0 枚＋HEAD=`64bac41`（判收后态）・两态之外一律 ABORT」＝⛔ 减判据（真防护仍是上文 8 面逐名 md5 循环・本腿现读走过判收后态支）。
- 腿＝`TAG=x1 RULER=9000 EXTRA="SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=9000"`（ACT 开关＋死亡腿＋留痕腿同挂）・guard rc=0・真档新件=0・沙箱条目=2・raw log `2b3b8773`／80,973B／LF696・driver `6efef066`／9,988B／LF72・`AC|VERDICT|**PASS**`。
- 交叉污染口＝**未见**：`[SMOKE-ACT-TRIG] done checked=28 declared=28 failed=0・不适用行=2・盘上家枚=5・置闩事件枚=15・事件面 md5-8=`**`c5fc022c`**（与 p6／p7 同 seed 同 env 双跑的 digest **同一枚**＝奇偶事件面在 die／留痕臂并挂下逐字不变）；`[SMOKE-DIE] done checked=19 declared=19 failed=0`・`[SMOKE-GSHADOW] done checked=19 declared=19 failed=0`・`[SMOKE-RESIDUE] done checked=18 declared=18 failed=0 红条=0 自校验=是 留痕=57 rng=12345→12345`・`[SMOKE-START-BUFFER] cfg_restored_bytes=0`・`[SMOKE-S43-AUDIO] checked=9 declared=9 failed=0`・`[SMOKE-S43-BELL] 7/7`・`[SMOKE-HERO-ATLAS] 5/5`＝**done 段枚 8・不符枚 0**・`problems=0`・`^[ERR]`=0・SCRIPT ERROR=0・ParseError=0・UNEXECUTED=0・`ok=false`=0・红=0・E1＝`a67ff557` 漂=0。
- 两口径分清（⛔ 混）：票面 A8 的「双跑逐字等值」＝同 seed **同 env** 双跑（p6↔p7・`ACMP|VERDICT|等值・不等枚=0`）已达成；x1 是**异 env 并挂臂**・对照尺跑 p6↔x1＝26 行中 1 行不等＝`A3b` 的 `拍数=83 → 82`（该字段＝等第二次爆发的物理拍数＝计时量・成因＝`slug.gd:746` `_shoot_cd = Game.rng.randf_range(cd, cd+0.8)` 吃全局 rng 流・die／留痕臂在同 seed 下先消耗了 rng）⇒ 语义面 `两次爆发序列=1=skill, 2=combo`・`接触成立=0`・`判=绿`・事件面 digest 全等＝⛔ 闩被别臂改写・裁② 甲「槽名只由 `_act_seq` 取模」不受 rng 影响已再证。
- 存量红在本腿未现＝x1 全文 `末帧可见=N` **0 枚**（slime 该臂在此臂序下走通）＝与 §六.4 结论一致＝该臂随臂序／墙钟摆・非本票引入・照主窗裁另票处置。
- 噪声＝`^ERROR=1`＝`ERROR: 1 resources still in use at exit`（§六.5 同族・r1 0／r2 1／p6·p7 2・x1 1）；`WARNING=10`＝9 枚 `[S47-XICON-FALLBACK]`（S47 存量回退面・本票 ⛔ 动 assets・每枚带 8 行回溯块）＋1 枚 `WARNING: 2 ObjectDB instances were leaked at exit`（＝§六.5 探针腿同族・x1 枚数 2 < p6／p7 的 4 < E1 基准腿 4）；段枚 8 ⛔ 9＝本臂 env 未挂 `SMOKE_ATTACH`（⛔ 交叉污染候测面混装配探针）・非缺段。
