# SPR100・简报・票2 受击／冲刺抢占挥击窗（player.gd）＋smoke 物理拍现读・v1（编程侧・12-25）

- 令源＝`SPR100_主理人令_票2_受击冲刺不被挥击窗吞与smoke物理拍_编程侧_v1.md`（30 行・只读引用）。
- **一句话**：**腿一已落地并 headless 实证**——实战局（`campaign_real`）里受击真播 **20 枚・20/20 带 `swing=true`**（＝抢占发生在挥击窗开着的那一拍），修前同 env 只有 **4 枚・无一枚在窗内**（首枚 t=43.40）；`VERDICT=绿・硬红枚=0`・交件面＝**`player.gd=e8c9fb01`**。**腿二令面前提不成立**——现读＝`_smoke_campaign_controller()` 的**唯一**调用点已在物理拍（`game_main.gd:739`∈[`_physics_process`:705, `_process`:742]），本票 ⛔ 动 `game_main.gd`（⛔ 造一个"改了但没用"的交付），真病因在 idle 墙上的**产品态**耦合＋**headless 同码同 env 双跑本身就不重复**（§四）。**裁⑳ 引用落空**——`release_t`／`_start_transition` 全仓（含 `_backup`）**0 枚**・`dungeon.gd` 只有 267 行／3 个函数・⛔ 无中生有落地一条不存在的行（证据与真实锁机制见 §五）。
- 额度⑲＝起窗上限 0：本票**全 headless・起窗 0 枚**（六趟＋三趟对拍俱是）。返工额度用 **1／2**（§三乙・闸放错位的自纠）。

## 一・腿一 实现（`player.gd`・8a93d525 → e8c9fb01・单件・49 增 11 删）

| 落点 | 行（现读面） | 内容 | 令面对应 |
|---|---|---|---|
| 优先级块重写 | :842-867 | **die ＞ dash ＞ hurt ＞ attack ＞ walk／idle**：`_dash_t>0`→dash 槽・elif `_hurt_t>0`→hurt 槽・`has_animation` 守卫照旧・`frame=0` 只在**切换沿**（`if sprite.animation != pa`） | 「die 正在播 → 不动・`_dash_t>0` → dash 槽・elif `_hurt_t>0` → hurt 槽」 |
| 旧门拆除 | 原 :831-846 | 真凶那条 `if not swing and not ...die... and not (attack and is_playing())` ⛔ 回潮＝反案锚（§二 静态锚 3 枚反案之一） | 「可在挥击窗内抢占 attack（仿 die 打断的合法性）」 |
| 回槽欠账 | :104・:854・:864-867 | `_anim_prio_resume`：只在**从在挥的 attack 上切走**时置位（`or` 粘连・hurt→dash 链仍欠一次）・让位那一拍窗还开着（`swing`）且当前不是 attack 才回 attack 槽**重播一次**（⛔ 每拍重播＝一刀无限重挥・⛔ 重启手上这一刀） | 「hurt／dash 播完仍 `_swing_open()` → 回 attack 槽（重播一次）」 |
| 让路腿 | :872・:880 | walk 支 `if moving and not prio_held:`・idle 支 `elif not prio_held and not ...idle... and not ...attack...:`——**逐字节照旧**・只多挂一个 `prio_held` | 「`_swing_open()` 对移动／idle 的『按住』一字不动」 |
| STANCE 新账 | :250-251・:1027-1033 | `_sp_leaks_hurt`／`_sp_leaks_dash` 独立账・口径逐字仿 die 款（各记各的・`_sp_pending` 当场结算＝一次抢占一条账）・**⛔ 计入 `_sp_leaks`**（`_sp_leaks += 1` 仍恰 1 枚） | 「新增独立计数…⛔ 计入 `_sp_leaks`（leaks=0 不许破）」 |
| 账行 | :1106 | `[SMOKE-STANCE] … 死亡打断=%d hurt_preempt=%d dash_preempt=%d 闩锁未结算=%d done checked=%d declared=%d`——判定锚走 **ASCII**（house G6）、位置排在 `死亡打断` 之后・`blocks(idle/walk)=…/… released=` 邻接**未被插断**（在册 s99h 锚不破） | 「印进 `[SMOKE-STANCE]` 行」 |
| P4 反案 | :3663 注释・:3673-3676 | 原「attack 不被 hurt 切走」反过来＝`begins_with("hurt_") and _anim_prio_resume`・`declared` 仍 **9**・其余 P0–P5 照旧 | 「P4 原断言按新裁定**反过来**」 |
| 探针快照补一口 | :3610・:3637 附近 | `s_resume := _anim_prio_resume` 快照＋`velocity` 还原处一并还原＝探针自己造的欠账 ⛔ 漏进实战局 | （令面未点名・探针卫生必需） |
| ⚠ 自证行加字段 | :861 | `[SMOKE-ANIM-PLAY] fam=%s n=%d anim=%s t=%.2f **swing=%s**`——本拍 `_swing_open()`（:823 现算）的现读值。**这是令面外新增的一枚证据字段**・理由＝§三乙・只在 `SMOKE` 门控的自证行上・⛔ 参与任何判据 | 为「窗内」这条令面用语提供正身 |

**没动清单（⛔ 红线自查・全部现读钉在尺件里）**：`_swing_open()`（:956-959）・`_stance_open()`／`_stance_t` 置位口径（:966）一字未动・`const _STANCE_DECLARED := 7`（:268）・`var declared := 9`・walk／idle 按住腿逐字节等・⛔ 数值／机制／rng／输入／无敌帧／击退／伤害结算（尺件锚：`frame=0 枚=4`＝HEAD 2＋切换沿 1＋回槽 1・`_hurt_t` 倒计时仍 `Game.FIXED_DT`・raw-delta 枚=**0**）・`git status` 脏件枚=1 且非 `player.gd` 的 M 枚=**0**・HEAD 起程＝收口＝`e51b02e`（⚠ 令面写的现读基 `a3b7140` 是 18:39 那枚・主窗 19:06 把本令自己提交了成 `e51b02e`＝本票真正的基・非我动过・`git log` 可复验）・⛔ commit／push／刷冻。

## 二・S100B 六趟验收（`_tools/spr100/run_s100b.sh`・面 **d2bd1490**・`VERDICT=绿・硬红枚=0`）

尺件锚＝**正 20／反 3**・不符 0；`lg_sandbox` 已过（⛔ 裸跑）・实例闸六次全 PASS・跑中／跑后 godot 进程枚=0。

| 趟 | env 增项 | E1 指纹 | problems／三族 | 段枚 | 本票相关读数 |
|---|---|---|---|---|---|
| r1 | ENVBASE | `a67ff557`＝基准 | 0・0/0/0 | 11 | ANIM-PLAY fam 行 13（dash=13・全 `swing=true`） |
| r2 | ENVBASE（同码复跑） | `a67ff557` | 0・0/0/0 | 11・与 r1 done 段集合相同=yes | ANIM-PLAY fam 行 **0** ⇒ 同码同 env 两趟动画事件数不同・见 §四丙 |
| r3probe | +`SMOKE_ANIM_PROBE` | `a67ff557` | 0・0/0/0 | 12（新开段＝`[SMOKE-ANIM-PLAY] done checked=9 declared=9`） | **`failed=0`**・hurt=2（其中 `swing=true` 1 枚＝P4 那一枚）・dash=10 |
| r4stance | +`SMOKE_STANCE` | `a67ff557` | 0・0/0/0 | 11（⛔ 新增段） | `leaks=0`・`checked=7 declared=7`・新字段行在册・`blocks(idle/walk)` 本趟 **23/17**（正身趟 r6real＝23/13・对拍趟 c3＝24/13・见 §四丙） |
| r5f8 | +`SMOKE_FACING8` | `a67ff557` | 0・0/0/0 | 12（新开段＝FACING8 21/21） | 承票3 等式不漂 |
| r6real | ENVREAL（`campaign_real`）＋STANCE | 登记不判（换 env 族）・**尺性红趟数=0** | 0・0/0/0 | 5（登记） | **正身趟**・见 §三 |

净零＝`工程面 added=0`・`.ctex=1f92286b`（须 `1f92286b`・等）・边车 `457f3272`（须 `457f3272`・等）・收口面 `player.gd=e8c9fb01`／`game_main.gd=387ec15d` 复验 OK・散图 0。

## 三・正身：受击**确实**在挥击窗内抢走了 attack

| 口径 | 修前（`s100a_pre_c.log`・同 env 族・面 8a93d525） | 修后（`s100b_r6real.log`・面 e8c9fb01） |
|---|---|---|
| hurt 真播枚 | **4** | **20** |
| 其中 `swing=true` | 该字段本票新加＝无可读（旧序 4 枚全是**窗关**时才播得出来） | **20／20** |
| 首枚 hurt | t=43.40（该局掉血在 t=10.6／43.7） | **t=15.37**（掉血 t=15.0・＝掉血后 0.37s 内就上屏） |
| dash 真播枚 | — | 13・同样 13/13 `swing=true` |
| 终局 | 撞到物理预算 t=50 收车 | `DONE died floor=4 kills=10 t=20.6` |
| 挥击窗守卫 | `leaks=0` | **`leaks=0`**・`checked=7 declared=7`・`[ERR] stance=0` |

**读法**：修前那 4 枚是「窗恰好关掉」的漏口，修后 20 枚枚枚落在窗开着的那一拍＝抢占路径被走穿且**只有**这条路能产出 `swing=true` 的 hurt 行；同时 `leaks=0` 与 `blocks(idle/walk)` 未破＝「切走」那条守卫没被顺手拆掉（两件事、两个方向）。

### §三乙・⚠ 一处**判据改口**（返工 1・请主窗判）

令面写的是「headless 证『挥击窗内 hurt 可播』：`SMOKE_STANCE=1` 趟（或 `SMOKE_ANIM_PROBE`）里 `_sp_leaks_hurt ≥1`、`animation=hurt_*`」。**首跑按此钉闸 ⇒ 红 1 枚**（`r6real hurt_preempt=0`），现读病因不在产品，在那条判据**结构上取不到值**：

1. `_sp_*` 只在 `_sp_pending` 闩锁开的短窗里记账（`_probe_stance_shot()`・player.gd:973-983 置位・`_sample_stance` :1004-1047 采样）；
2. 探针**覆盖够就收口**：本局 `samples=124`・**收口于 t=2.5**（`ST|r6real 采样窗账＝探针收口于 t=2.5`），而实战局的 hurt／dash 首枚在 **t=15.37／13.07 档**；
3. ⇒ 窗后的掉血天生不进 `_sp_leaks_hurt`・`campaign_real` 里 `hurt_preempt` 恒 0；要让它非 0 只能改 STANCE 探针的收口口径，而那正是令面 `checked=7 declared=7 ⛔ 变`＋「⛔ 改其它 smoke 逻辑」明禁的。

处置（走令面自己留的『或 `SMOKE_ANIM_PROBE`／按新探针口径自报』这条路）：正身改钉 **`[SMOKE-ANIM-PLAY] fam=hurt … anim=hurt_* … swing=true` 枚>=1**（现值 20）＋ r3probe **P4 `failed=0`**；`hurt_preempt`／`dash_preempt` 降为**登记**并把「探针收口时刻 t vs hurt 首枚 t」一并印在 `ST|` 行，让主窗自判采样窗覆盖。尺件里同步：静态锚 19→**20**（加 `anim=%s t=%.2f swing=%s`）・首跑红那趟已归档（`s100b_*.prev-20261225-193138`）。

## 四・腿二（真窗非确定性）——令面前提不成立・真病因另有四条

### 甲・现读：控制器**已经**在物理拍

`_tools/spr100/logs/s100b_ctrl.txt` 原文：

```
S100B|CTRL|_smoke_campaign_controller 调点枚=1（须1）・调点行=739・_physics_process 行=705・_process 行=742 ⇒ drive=physics
S100B|CHK|腿二・控制器挂物理拍（令面前提须 physics 才算成立）・got=physics・want=physics・OK
```

即 `_smoke_controller_wait -= 1`（:868-869）所在的 `_smoke_campaign_controller()` 全文**只有一处调用**（:739），且该行落在 `_physics_process`（:705）体内、在 `_process`（:742）**之前**＝已吃物理拍。令面「由 `_process`（idle 帧）驱动 ⇒ 改吃物理拍」这条**无需改也无法改**；`game_main.gd` 面 **387ec15d 未动**（跑前后双钉・`CTRL|件=cc0ffc06` 只读）。⚠ 该误判最早出自**票1 §五丙我自己写的同一条**・主窗照抄进令面・责任在我（已在正典登记・见 §六）。

### 乙・idle 墙上真正吃节拍的产品态（改仿真态四条＋其余 idle 拍全登记・均 ⛔ 本票越权改）

| # | 落点 | 现读 | 为什么改结局 |
|---|---|---|---|
| 1 | `prop.gd:46-54` | `func _process(delta)`・`_hit_cd = maxf(0.0, _hit_cd - delta)`（raw delta）・`_hit_cd = 1.2`・`p.take_damage(1, …)` | **尖刺掉血冷却按 idle 墙扣**＝同一物理拍序列里挨不挨这一下随节拍变・直接改 hp／死亡时刻 |
| 2 | `toxic_cloud.gd:46-51` | `func _process(delta)`・`var step := Game.FIXED_DT if (side == "friendly" or fixed_step) else delta` | **敌云 DOT** 走 raw delta（Sprint 10 豁免在册）・友方已收物理拍 |
| 3 | `game_main.gd:5462-5471`＋调用点 :5292／:5329 | `_fade_to()`＝`player.control_locked = true`・`create_tween()` 0.22s＋0.22s（**tween 走 idle 墙**）・回调里才解锁 | 进房／换层的**锁操作时长以真实秒计**＝折算成物理拍随墙噪漂（与 §五 是同一件事的两面） |
| 4 | `game_main.gd:820-824` | `_process` 里 `_smoke_shop_tick()`／`_smoke_secret_tick()`／`_smoke_stall_t += delta` | 冒烟侧购买／炸墙**首个 idle 拍**即触发＝与物理拍解耦・早一拍晚一拍改的是局内状态 |

穷举自证（⛔ 漏项）：全 `scripts/*.gd` 里 `func _process` 共 **7 枚**＝上表 4 枚改仿真态的＋3 枚登记不改的——`hud.gd:1061` 与 `game_state.gd:157` 形参写 `_delta`（**不读墙钟**・后者按下沿以 `Engine.get_physics_frames()` 幂等记账＝**"逻辑搬物理拍、采样留在 idle"的在册先例**・可直接抄给 §五(a) 与 腿二去向(b)）・`merchant.gd:30` `_t += delta` 只做 `sin` 上下浮动、`dev_overlay.gd:41` 被 `if not open: return` 挡在冒烟外＝**表现层・不改 hp**。另：`enemy`／`bullet`／`boss`／`slug` 均为 `_physics_process`（无 `enemy.gd` 此件）。
⚠ 还有第 5 处 idle 依赖是**动画层**的：`player.gd:824` 的 `not sprite.is_playing()`（`blocks_idle` 计数挂它）＝`AnimatedSprite2d` 的推进吃 idle 墙・故「窗什么时候算挥完」本身带墙噪——⛔ 改 hp・但**票3 的画面对齐必踩**（见 §四丙末行的实测差一枚）。
`game_main.gd` 内 `_smoke_frame`（idle 计数）引用枚=**47**＝idle 墙在册面积・非穷举。

### 丙・时钟账＋跨趟分叉实测（结论：非确定性不是真窗独有）

三趟预算收据（同 seed 12345）：

| 趟 | 形态 | `idle_frame／physics_frame` | ratio | game_time |
|---|---|---|---|---|
| `s100a_real_a` | 真窗 | 2054／2100 | **0.978** | 27.967 |
| `s100a_real_b` | 真窗 | 2099／2100 | **1.000** | 21.267 |
| `s100a_pre_c` | headless | 3420／1500 | **2.280** | 50.000 |

⚠ 关键：**真窗两趟 ratio 几乎相同（0.978 vs 1.000）结局却差一倍**（kills 22 vs 11）——就算令面②说的"控制器挂在 idle 帧"成立、把它钉到物理拍，也解释不了这组数。

**headless 侧同样不重复**（本票新读数・S100B r1↔r2＝同码同 env 同 CLI 双跑）：t=4.5 那一行 r1 `kills=14`／r2 `kills=15`・t=9.6 r1 `kills=35 enemies=2`／r2 t=8.6 `kills=34 enemies=3`・ANIM-PLAY fam 行 13 vs **0**・ratio 2.113 vs 2.257——而 E1 指纹两趟都＝`a67ff557`・done 段集合相同＝**在册 E1／段枚这把尺看不见这类分叉**（候裁：给 ENVBASE 双跑加一条物理拍门控的 hp／kills 序列登记）。

`_tools/spr100/run_s100c.sh`（**v2**・本件自钉＝**`4972fe8d`**・v1 面 `b9409bfb` 已作废・对拍口径放错的自纠见 §四丙末）・TAG=S100C＝**换钟不换码**三趟对拍・`VERDICT=绿・硬红枚=0`（driver `19:38:59` 起程）：

| 趟 | CLI | ratio | hp 序列（物理拍门控・每 2.0 仿真秒一枚） | 窗内抢 hurt／dash | `DONE` |
|---|---|---|---|---|---|
| c1 | 常规 headless | **2.306** | 3,3,3,3,3,3,**2**,2,2,2,1,1（12 枚） | 23／13 | died floor=4 **kills=24 t=26.5** |
| c2 | ＋`--fixed-fps 60 --delta-smoothing disable` | **0.969** | 3,3,3,3,3,3,3,3,3,3,**2**,2（12 枚） | 8／13 | died floor=4 **kills=27 t=27.2** |
| c3 | 常规 headless（＝c1 复跑） | **2.377** | 3,3,3,3,3,3,3,**2**,2（9 枚） | 20／13 | died floor=4 **kills=10 t=20.6** |

对拍结论（只报不判・硬闸只钉「别空心」＝取样门现读 1/1/1・hp 序列枚>0・BUDGET 双收据・rc=0・实例闸・跑前后件面等）：

- **c1 ↔ c3（同码・同 env・同 CLI・同钟）＝no**：首个不同物理采样位 **7**（该位 `hp=2` vs `hp=3`）・末值 `hp=1` vs `hp=2`・kills 24 vs 10・死亡 t 26.5 vs 20.6。
- **c1 ↔ c2（换钟）＝no**：同样首位 7 分叉・kills 24 vs 27。
- ⇒ **分叉不由换钟引起・同钟两趟已经分叉**：campaign_real 的结局（第一次掉血的时刻＝t≈12.4／15.4／21.9 三趟三个样）随**墙况**漂，不是随"是否真窗"漂。⛔ 拿任何单趟 headless 的 kills／死亡时刻当基准（**票1 那条「真窗 kills 22 vs 11」的对照同理作废为"证据"、只作现象登记**）・⛔ 拿本腿冒充"已定位到具体那条 idle 耦合"。
- ⚠ 反证自证（不是"探针没跑"）：**c3 与 S100B 的 `r6real` 结局类字段全等**（hp 9 枚逐枚俱等 `3×7,2,2`・kills=10・t=20.6・`leaks=0`・`released=8`・窗内抢 hurt／dash＝20／13・hurt 首枚 t=15.37・`checked=7 declared=7`）・**唯一差的一枚**是 `blocks(idle/walk)`＝**23/13 vs 24/13**：该计数落在 `player.gd:824` 的 `not sprite.is_playing()` 分支上＝**动画推进本身吃 idle 墙**・属墙噪派生量而非仿真分叉（＝两趟同钟近墙况时仿真侧确实同轨・差的只剩 idle 侧抖动）。分叉是**间歇性**的（这正是"随机数没变、结局却变"的形制・rng 侧已排除：同 seed 下 c1／c3 hp 序列前六位俱等）。
- 机理候选（最贴数据的一条）：`prop.gd:49 _hit_cd = maxf(0.0, _hit_cd - delta)`＝尖刺挨一下后的 1.2s 冷却按 **idle 墙**扣・冷却折成物理拍随 ratio（0.969～2.377）变 ±2 倍 ⇒「下一次接触时冷却是否还在」变 ⇒ 首掉血时刻变。与 §四丙表头三趟的 hurt 首枚差（12.4／21.9／15.4）同量级。⛔ 本票 ⛔ 动该件（属数值／伤害结算红线）・候主窗另立票。

**⚠ S100C v1→v2 自纠（不是判收件・登记给主窗防复用）**：v1 也报过 `VERDICT=绿`，但它拿 `[SMOKE] t=` 轨迹逐字节对拍＝**空心锚**——现读 `game_main.gd:766` 的打印门 `if _smoke_frame % 150 == 0:`・而 `_smoke_frame` 在 `_process`（:742-745）自增＝**这行本身就挂 idle 墙**・换钟后采样点必不同（实测 c1 22 枚／c2 9 枚＝3377／1439 idle ÷ 150）⇒ v1 报的「首处不同行=1」是取样节拍差、⛔ 读成"仿真轨迹分叉"。v2 改吃**物理拍门控**三族（`[SMOKE-P] hp=`＝player.gd:628-633 的 `_dbg_t >= 2.0`・每 2.0 仿真秒一枚・与 idle 墙无关・`[SMOKE-ANIM-PLAY] … t=`＝`Game.time`・`[SMOKE-STANCE]` 物理帧账）＋加 c3 同钟复跑区分「换钟改结局」与「campaign_real 本就不重复」，并把三个门控钉成正面尺（`1/1/1`・读到即红）。⛔ 引用 v1 任何跨钟结论；v1 日志已归档为 `s100c_*.log.prev-*`。

**腿二去向（候裁・本票一律没动）**：(a) 把 §四乙四条按各自红线拆开立项（`prop.gd` 冷却吃 `FIXED_DT`＝**改伤害节奏**・需数值裁定；`toxic_cloud` 敌云撤销 Sprint 10 豁免；`_fade_to` 锁与交叉淡出改吃物理拍＝与 §五 同一刀；`_smoke_shop_tick`／`_smoke_secret_tick` 首个 idle 拍触发改物理拍）；(b) 或接受「真窗／headless 结局类指标不可比」为正典・把画面证类验收改为**事件驱动**（盯 `[SMOKE-ANIM-PLAY]` 帧号而非全局 t）；(c) ⛔ 把「控制器改吃物理拍」这条从令面上原样销掉——它已经在物理拍・写成"已修"＝假交付。

## 五・裁⑳（dungeon 房锁死修）——引用落空・⛔ 无中生有・请改裁

裁定给的修法＝「在 `_start_transition()` 里加 `release_t = maxf(release_t, 0.34)`・我读了 `dungeon.gd:350-357`：`release_t = 距离/180`」。现读四条证据：

| # | 断言 | 现读 |
|---|---|---|
| 1 | `dungeon.gd:350-357` | `scripts/dungeon.gd` 全文 **267 行**・`func` 只有 3 个（`has_room`:13／`room`:17／`neighbors`:21）・文件里没有 `release_t`・没有过场逻辑 |
| 2 | `release_t` 这个变量 | **全仓 0 枚**（`grep -rn` 覆盖 `scripts/*.gd` ＋ `_backup/**` 全部 `dungeon.gd` 副本・`find *.gd` 全量 xargs 复测俱 0）・`production/**` 里唯一命中是 sprint-47 一个逆向资产清单 jsonl 的 prefab 文件名（与本仓无关） |
| 3 | `_start_transition()` | **全仓 0 枚**。真实入口叫 `_enter_room(next, dir)`・过场函数是 `game_main.gd:5462 _fade_to()`（调用点 :5292 进房／:5329 换层） |
| 4 | `release_t = 距离/180` | `scripts/` 里没有任何 `180` 除式・`dungeon.gd`／`door.gd` 里 grep `180` 空・**锁定时长不是距离派生量** |

⇒ 照字面「只改这一行加 floor」无法执行（无此行可加）・⛔ 我不会在别的文件里造一个 `release_t` 来交差（那叫改玩法）。**症状是真的**、机制我这边现读如下（同一处两看）：

- `game_main.gd:5463-5464` `_fade_to()` 置 `_transitioning = true` ＋ `player.control_locked = true`・:5468-5470 tween 回调里才解；**两拍各 0.22s 真实秒**（`create_tween()` 走 idle 墙）＝锁操作 ≈0.44s 真实秒・与房间大小**无关**（不存在"短边相邻房 30px→0.167s"这条公式）；
- 被锁期间输入**被吞而不是排队**：`player.gd:673-674` `if control_locked: input_vec = Vector2.ZERO`・`player.gd:472-479` ＋ `game_state.gd:306-315` 的 R106 输入缓冲在 `control_locked` 时**丢弃沿**并计 `buffer_dropped_control_locked`（`game_state.gd:377` 有 `=1` 的判据）——「反复按方向键一直进不去」的体感正是这两条叠出来的；
- 另一条门在 `door.gd:6 var locked := true`／`:54 if _hold or locked ...`・清房才 `set_locked(false)`（`game_main.gd:4904`／:5051-5095）＝**设计如此**、⛔ 当 bug 修。

**候改裁口径（择一再下票）**：(a) 若真要「进房后至少留 X 秒可操作」＝给 `_fade_to` 的解锁加**下限**（等价于裁定想的 floor・但落点在 tween 时长而非 `release_t`・且它同时是 §四乙#3 的 idle 墙耦合点）・(b) 若真问题是「锁期间按键被吞」＝把 R106 缓冲在 `control_locked` 下改为**排队而非丢弃**（动输入逻辑・令面明禁）・(c) 若真问题是「小房间穿门觉得没进去」＝查 `door.gd:_hold` 与 :5280 的 `_transitioning` 早退是否连击・⛔ 与 0.34 这个数字无关。请主窗指明是哪一条（症状描述像 (b)＋(a) 复合）。

## 六・交件与待主窗裁清单

**交件面（票2）**：`scripts/player.gd` = **`e8c9fb01`**（唯一脏件・49 增 11 删）・`scripts/game_main.gd` = **`387ec15d`（零改动・腿二前提不成立）・`assets.gd` `c22a45c3`・`hero128_atlas.png` `2d96e35f`・边车 `457f3272`・`.ctex` `1f92286b` 俱未动**。尺件：`_tools/spr100/run_s100b.sh` = **`d2bd1490`**（六趟・正 20／反 3）、`_tools/spr100/run_s100c.sh` = **`4972fe8d`（v2**・三趟对拍・v1 `b9409bfb` 作废）、日志 `_tools/spr100/logs/s100b_driver.txt`／`s100c_driver.txt`（首跑红那趟归档在 `*.prev-20261225-193138`）。⛔ commit／push／刷冻・冻结表面账交主窗・五十五取仍 `439b9735` 未复测（只读引用）。

待裁／请判的事项（本票一律 ⛔ 自宣通过）：

1. **腿一 判收**（含 §一 表格里那枚令面外新增的 `swing=` 自证字段）。
2. **§三乙 判据改口**：`_sp_leaks_hurt ≥1` 在 `campaign_real` 结构上取不到值（探针收口于 t=2.5・掉血在 t≈13～24）・正身改钉 `swing=true` 枚——认可否・要不要顺手把「STANCE 探针只在收口前记账」写进正典（防下一票又拿它当覆盖）。
3. **腿二 令面撤换**：`_smoke_controller_wait` 已在物理拍・§四甲 现读为据（`s100b_ctrl.txt`）・候 (a)(b)(c) 三条去向（§四丙末）。
4. **正典新事实登记**：同码同 env 同 CLI 的 headless `campaign_real` 两趟即可分叉（c1↔c3 首个不同位=7・kills 24 vs 10）・而 E1 指纹与 done 段集合**看不见**这种分叉 ⇒ S99 系 headless 证据只对「探针等式／problems／段枚」有效・对「结局类数值（kills／死亡 t）」无效。票1 §五丙我自己写错的「控制器吃 idle 帧」一并更正。
5. **裁⑳ 改裁**：§五 (a)/(b)/(c) 择一・引用（`dungeon.gd:350-357`／`release_t`）请回原处核对是否读的是别的项目或旧件。
6. 票3（真窗重拍 hurt／dash 画面证）等本票判收后再令・⚠ 其 env 侧须先解决 §四丙（真窗单趟结局不可当基准）。

