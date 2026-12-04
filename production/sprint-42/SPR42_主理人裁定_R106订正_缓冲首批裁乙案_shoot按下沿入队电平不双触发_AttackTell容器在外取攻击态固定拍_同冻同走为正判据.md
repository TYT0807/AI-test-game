# SPR42 主理人裁定 R106-订正 · 输入缓冲首批射程裁乙案（shoot 按下沿入队）＋ AttackTell 时钟契约「同冻同走」

> 本件＝R106 撞号裁定件（`SPR42_主理人裁定_R106撞号与复核四件总裁_…md`，md5 前 10 `d671133f0a`，下称**前件**）的**续订正段**，作者 2026-11-26 直令把两条硬约束转来主理人修订后再出实施单。
> **本件占 R106 订正位**（append-only：⛔ 回改前件 §B-2／§B-3 正文、⛔ 回改合订件与窄口径件一字；覆盖关系由本件承载）。
> **本趟现读时次＝2026-11-26（本件落盘前）**。全部行号＝本趟 `grep -n`／`Read`／`md5sum` 现场坐实，⛔ 转述编程侧自报数；施工方落刀前仍须现场复坐实，复坐实不到即回呈。
> 零生产码：⛔ `scripts/*.gd` 改动、⛔ commit、⛔ push、⛔ 起 Godot、⛔ 刷冻结表。
> 题面直答：**第 1 条裁乙**（近战／开火的 `just_pressed` 按下沿进深度 1 队列，连续开火保留电平路径不双触发）；**第 2 条采「容器在外、推进从攻击状态取固定拍」**（提示时钟 ≡ 攻击者前摇时钟，验收真身＝同冻同走）。

## §A 本趟现读事实（裁乙的可行性前提，逐条坐实）

| # | 命题 | 本趟实测（锚句为准，行号只当线索） | 结论 |
|---|---|---|---|
| A-1 | `shoot` 今天有按下沿消费者吗 | `player.gd:670` 现读 `want_shoot = Input.is_action_pressed("shoot")`，且该支排在 `elif not control_locked:`（`:666`）内＝**非 autopilot 才读键盘**；全仓 `Input.is_action*` 恰 6 读点（现算 `grep -rn "Input.is_action" scripts/` 行数 == 6），无第二处消费 `shoot` 沿 | ✅ 按下沿今天无人消费——乙案是**新增自由度**，不是搬家 |
| A-2 | UI 面的 `reload` 会不会被串扰 | `upgrade_panel.gd:242` 走 `event.is_action_pressed("reload")`（事件形），`menu.gd:629` `_input`、`hud.gd:900` `is_action_pressed("pause")`、`shop_stand.gd:70` `buy`——UI 族全部吃 `InputEvent` 回调，不吃轮询 | ✅ 缓冲名单与 UI 键天然两轨；裁语 B-1③ 仍禁 `reload` 入轮询名单 |
| A-3 | 冒烟态消费面 | `game_main.gd:160` 冒烟 `Engine.time_scale=2.0`；`player.gd:656—664` autopilot 支自己置 `want_shoot=true`，`:670` 键盘支只在非 autopilot 走；门控探针全程 `SMOKE=1`＋autopilot/无输入态 ⇒ 新增 `Input.is_action_just_pressed("shoot")` 轮询在门控态恒假 | ✅ 行为步零变化（churn/E1 静态可推，V-B11 兜底） |
| A-4 | 补投入口的 rng 面貌 | `_fire()`（`:698`）首行过载守卫→`_start_reload()`→`return` 三元组之后才有 `Game.rng.randf_range`（`:717` 分支内）与 `Game.rng.randf()`（`:719` 每发恒 1）；`_swing()`（`:740`）同样守卫在先、`:754` 每次有效执行恒 1 抽（HP-2 注释段逐字在盘）；`swap_weapon()`（`:305`）与 `activate_skill()`（`:318`）全函数零 `Game.rng` | ✅ 「恒 1 次 ⇄ 有效执行」的账在动作层，不在输入层 ⇒ 补投走原入口即可保 HP-2 |
| A-5 | hitstop 的时钟与载体 | `game_state.gd:22` `FIXED_DT := 1.0/60.0`；`:58` `hitstop_t`；递减 `:123—124` 在 `Game._process`（`:113`，首行 `if not playing: return`）；`game_main.gd:304` `_process` 第一行调 `_tick_hitstop()`，函数体 `:368—377`：首行 `if _smoke or entities == null: return`，`Game.hitstop_t > 0.0` ⇒ `entities.process_mode = DISABLED` | ✅ 三时钟（hitstop drain／子树冻结／玩家行为步）在真机同 tick 对齐；冒烟态只有 Game drain 活着——这是 §C 造错臂能显形的全部原因 |
| A-6 | 号段前置闸现读 | `_tools/spr41_r105/` 现读 `max(sNNN)=s368`（s360—s368 九号俱在，s368 closeout 证件×3 已落盘） | 🔴 **＜375 ⇒ 前件 §B-4 的现读闸未开**，本车订正段 s 号继续押后（见 §F-0） |
| A-7 | 既有观测计数器 | `player.gd:111—112` `static var melee_swings/melee_rng_draws`；`:115` `bullets_swept`；`:120—122` `parry_count/block_count/shield_absorbed_dmg`；`_settle_block`（`:908—919`）内 `block_count += 1` 无条件执行、`if after > 0:` 才 `take_damage` | ✅ 新计数照此范式挂 static var，登记三件套有先例可循 |
| A-8 | 两件 md5 复核 | 合订件＝`d6128e4e9736579bca11d99a133a5813`（507 行）、前件＝`d671133f0a23763477f95c9a1d7ae8d7`（88 行）、窄口径件＝`afb8bd6c802ebe0c3b6ebec617b17622`（374 行）——与前件 §A-1 申报逐字等，两件之间无第三方改动 | ✅ 引用面稳定 |

## §B 裁定一：输入缓冲首批射程＝**乙案**

### B-0 裁语（终局口径）

> **首批队列名单从「四路 just_pressed ＋ melee_heavy 按下沿」扩为「五路按下沿 ＋ melee_heavy 按下沿」：`bomb`／`skill`／`swap`／`relic_*`×4／`shoot` 的 `just_pressed` 沿 + `melee_heavy` 的按下沿入深度 1 覆盖式队列；`shoot` 的连续按住仍走 `:670` 电平路径，永不入队。** 缓冲仍然只搬运输入、不放行动作（窄口径件 §2.3 消费语义一字不动）；`shoot` 沿的投递形＝在 `_update_aim_and_fire` 内 OR 进 `want_shoot` 一次，**不绕过任何闸**。

- 与前件 §B-2 的关系：前件把甲/乙升作者判断栏 W-1；**作者本轮直令＝裁决到手，选乙**。前件 §B-2 首批名单款与 §B-2 附带联动（BUFFER 反向刀「只在甲案下合法」句）由本件覆盖，处置形见 B-4。
- 为什么乙案安全（三条论证）：
  1. **凭空多发之防**＝结构性而非补丁性：沿只 OR 进 `want_shoot`，而打不打由 `_fire_cd<=0 and _reload_t<=0 and _swap_t<=0`（`:673`）与过载闸（`_fire():699`／`_swing():741`）当场判——「凭空多一发」需要绕闸才会发生，乙案不绕。
  2. **同拍双计之防**＝沿用窄口径件 §2.3「同拍存活即弃」：投递那一拍引擎自己的 `just_pressed` 仍为真 ⇒ 丢弃条目不补投；对 `shoot` 这条具体化为「补投只在**解冻首拍**生效」（V-B9）。
  3. **E1/churn 之防**＝门控态永不冻结（A-3/A-5）⇒ 队列恒空 ⇒ 恒不补投 ⇒ 行为步逐字不变；`[SMOKE-META] fingerprint` 的 `rooms=/kinds=` 逐字不动。

### B-1 首批动作白名单（精确到现有 action id；`ACTION_DEFS` 现读 19 枚，⛔ 加新 action）

| 队列项 | 采样形 | 投递形（消费侧） | 备注 |
|---|---|---|---|
| `bomb` | `just_pressed` | 置补投标记 ⇒ `_update_bomb_input`（`:948`）非 autopilot 支内把 `want_bomb` 与该标记做逻辑或，target 快照见 B-3 | 原有口径不变 |
| `skill` | `just_pressed` | `_update_skill_input`（`:970`）内 `if 引擎沿 or 补投: activate_skill()` | `activate_skill` 自带 `skill_cd>0 or dead` 早退（`:319`），补投撞冷却＝静默不落＝不放行 |
| `swap` | `just_pressed` | 同函数第二读点（`:975`）同形 OR | `swap_weapon` 自带 `_swap_t>0` 早退（`:306`） |
| `relic_shield` / `relic_dash` / `relic_volley` / `relic_toxic` | `just_pressed(ka)`（`:991`，ka 由 `Data.ACTIVE_RELICS[*].key_action` 派生，⛔ 硬编码键名） | `_update_relic_input`（`:986`）循环内 OR；`_activate_relic` 返回值 `{"blocked": true}` 语义一字不改 | 遗物自身冷却照旧拦（窄口径件 §2.4） |
| `shoot` | **仅按下沿** `just_pressed("shoot")` | `_update_aim_and_fire` 非 autopilot 支：`want_shoot = 电平 or 本拍补投沿`（恰一次判定机会） | 🔴 电平量本身永不入队；🔴 autopilot 支一字不动（A-3）；🔴 ⛔ 把 `reload` 加进轮询名单（它会与 `upgrade_panel.gd:242` 的事件形消费者抢同一键，A-2） |
| `melee_heavy` | 按下沿（+`released_in_freeze` 附加位） | `_tick_timers` 重击簇（`:2452—2462`）：补投只让 `_heavy_hold_t` 从 0 起累计，⛔ 代跳 0.30s 阈值、⛔ 折算冻结拍 | 窄口径件 §2.6 三裁定原样有效 |
| 移动／`pause`／`buy`／`card_*`／`reload`／UI 族 | ⛔ 不入队 | — | 连续态或另一管辖面（窄口径件 §2.2） |

### B-2 队列深度与缓冲窗时长（数值口径）

- **深度＝1，新键覆盖旧键**（维持窄口径件 §2.5，本次不扩）。
- **条目 TTL＝8 拍（≈133ms @60fps）**。依据：①顿帧档实测最大＝重击 6 拍（`game_state.gd:54—57` 常量 4/6/3/5），+2 拍覆盖「解冻首拍被 `control_locked` 类闸挡掉后的下一拍重试窗口」这一形状；②人手在 133ms 内的第二次离散意图按「新键覆盖旧键」处理属设计接受（窄口径件 §2.5 代价披露继承）；③单位一律拍数，秒只供阅读（合订件 :48 原文）。
- **采样有效域＝`hitstop_t > 0` 的拍**（`Game.playing` 为总前提，见 B-3 reset 条）。理由：未冻结拍引擎自己会读到沿，旁录只会制造「引擎已消费却仍有条目」的第二种同拍形——把采样限定在冻结拍，同拍去重规则（V-B2）只剩一种输入形状，机检面干净。
- 🔴 以上三枚数值属作者保留域②，本件给**推荐值＋理由**并标 **✅ 可回滚**（TTL／有效域各是一行常数；深度是枚举形）；作者改口时替换常数即可，⛔ 编程侧停等——按推荐档开工。

### B-3 语义细则（含「不双触发」判据写法所需的全部机制定义）

1. **条目结构**：`{action: String, aim_snapshot: Vector2, target_snapshot: Vector2, released_in_freeze: bool, ttl_left: int}`，住 `Game` autoload；采样写在 `Game._process` 内、**排在 `hitstop_t` 递减之前**（窄口径件 §2.3 次序裁定继承：先记沿再 drain，否则冻结末拍的按键被自己减掉）。
2. **`aim/target` 快照**：`shoot`／`bomb` 的条目额外存采样拍的瞄准向量与鼠标世界坐标（真机上冻结期鼠标仍可动——鼠标活在 OS 事件里，不在 `entities` 子树里）。消费时用快照而非「解冻拍重新取鼠标」，保证「我按的时候瞄的是哪儿」。冒烟态合成注入时快照由探针给定（路径 (c) 形态不变）。
3. **消费点**：player `_physics_process` 内、`dead` 早退（`:339—342`）之后、`_tick_timers(delta)`（`:344`）之前——窄口径件 §6.4 第 5 条 P9 `find()` 偏移序三条硬前置原样有效（⛔ 插进四个输入更新彼此之间）。
4. **同拍存活即弃**（V-B2）：消费那一拍若引擎自身 `Input.is_action_just_pressed(entry.action)` 亦为真 ⇒ 条目当场丢弃、不补投。对 `shoot` 的具体化（V-B9）：补投沿只在**解冻首拍**参与 `want_shoot` 判定；首拍被任一闸挡住 ⇒ 条目作废，⛔ 跨拍重试（重试＝凭空提前进入下一发节奏，违「缓冲不放行」）。
5. **不双触发的完整表述**（给 V-B10 用）：一次「按住→（冻结中松开）」序列，总开火次数 == 电平路径独立跑一遍的次数；实现上＝冻结拍 player 从不采样，故沿只可能来自缓冲一条路；未冻结拍沿与条目同拍出现即弃。
6. **各闸态度**（窄口径件 §2.4 表整体继承，点名 `shoot` 一行）：`_fire_cd/_reload_t/_swap_t` 照旧拦、`bombs>0` 照旧拦、`control_locked` 清空队列并出声计数、`relic_suppress_t` 保留到抑制结束、遗物冷却 blocked 语义不动。
7. **reset 契约**：`Game.reset()`（`game_state.gd:132`）清缓冲条目与全部缓冲计数基线——顺手收掉 R100 §J-③／窄口径件在册的那笔「`hitstop_t` 未进 reset ⇒ 新局带 ≤6 拍残留冻」的债（同批、同函数、纯插入）。
8. **rng 死线落点**（🔴 硬前置）：补投**只准走原入口**（`_update_aim_and_fire` → `_fire()`／`_swing()` 分派、`_activate_relic`、`swap_weapon`、`activate_skill`、重击结算行），⛔ 另立第二入口、⛔ 在缓冲层直接调动作。由此 HP-2 自动保住：每次有效开火/挥击恒 1 次 `Game.rng.randf()`（`_fire():719` 每发恒 1 的账不因补投改变抽取位置；`_swing():754` 同理），消耗量与命中数、暴击结果、空与否无关。反向刀 K-B4/K-B3 各咬一头。
9. **计时死线**：采样节拍＝`Game._process` 每拍一次（与 `hitstop_t` 同载体同节拍，零新增计时器）；TTL 递减用整型拍数（`_parry_frames_left` 范式），⛔ raw `delta`、⛔ `create_timer`、⛔ `Engine.time_scale`。
10. **bullet.setup 参位死线**：本机制零弹体改动——`bullet.gd:25—28` 现读 17 个行为参位（pos/dir/speed/dmg/friendly/tint/scale_f/pierce/explosive/life/bounce/frost/crit/crit_boom/homing/arc/cluster），⛔ 加第 18 位；非直线弹体形态（激光/回旋/投斧）将来另立脚本，与本件无关。

### B-4 与前件口径的衔接（append-only 处置）

- 前件 §B-2 的「首批名单不变（甲）」与其 W-1 选项形：作者已裁乙，前件正文**不改**；后续实施单与文档引用**只引本件 §B**，⛔ 再拿前件 §B-2 当现行口径。
- BUFFER 反向刀联动反转（前件 §B-2 附带条预告过这一手）：现行合法刀形＝**「把 `shoot` 的电平路径也接上补投沿（即去掉『仅解冻首拍』限制／把电平量整个入队）⇒ V-B9/V-B10 必红」**；前件登记的旧刀形「把 shoot 入队」在乙案下不再是反例（它已是实现），⛔ 沿用。
- 合订件 §0 的玩家可感知描述补一句（随实施单 append 格落，⛔ 单独动合订件正文）：「顿帧内完成的近战轻按／开火按下沿不再丢失；连续按住仍走电平路径」。
- 窄口径件 §2.2 表中 `shoot` 那行「⛔ 不入队」降为历史输入口径（其 :3 那句与本件并存不冲突，append-only）。

### B-5 「连续开火不被缓冲吞掉／不双触发」的判据写法（可直接落成断言的形状）

| 编号 | 断言（measured ⇄ expect） | 分类 | 说明 |
|---|---|---|---|
| V-B9 | 合成场景：`_fire_cd=0`、非 autopilot，冻结拍投 `shoot` 沿 ⇒ 解冻首拍开火次数 +1；把同一沿同时喂引擎与条目 ⇒ 开火次数仍 +1（即弃生效） | 验效果型 | 不双触发的正面牙 |
| V-B10 | 冻结 4 拍＋解冻后持续按住 30 拍 ⇒ 总开火次数 == 对照组（无缓冲、同键序、电平路径独立跑）±0；且 `Game.rng.state` 轨迹差 == 每次开火恒 1 抽 × 次数 | 验效果型 | 不被吞⇄不多发，两面同判 |
| V-B11 | 冒烟常规整局：`buffer_injected==buffer_consumed==0`、队列峰值 ==0、`[SMOKE-META] fingerprint rooms=/kinds=` 与 `SPR32_验证口径.md` §5.4 各自行逐字等、三 seed 互不相同 | 前提守卫型（注明性质） | E1/churn 不漂的依据，不是功能证据 |
| V-B12 | 冻结拍投 `shoot` 沿但解冻首拍 `_fire_cd>0` ⇒ 条目作废、开火次数增量 ==0 | 验效果型 | 「不放行」对 shoot 的专门形 |

## §C 裁定二：AttackTell 时钟归属＝**容器在外合法，推进只从攻击状态取固定拍；验收真身＝同冻同走**

### C-0 裁语（终局口径）

> **提示容器可以住在 `telegraphs` 独立层（entities 之外），这不是违例；违例只有一种——提示拥有自己的时钟。** 推进权归攻击者：每个 tell 实例持 `tell_left_frames: int`，其**唯一递减点**是与 `_tick_hitstop()` 同拍、紧随其后的 game_main 常驻推进簇（钉在 `game_main.gd:304` 那行之后、`_tick_room` 之前），每拍 `-= 1`；`windup_left` 同簇同拍递减。**两侧都⛔ `create_timer`、⛔ raw `delta`、⛔ 独立 `time_scale` 系数**——提示时钟 ≡ 攻击者前摇时钟，是同一条减法链上的两个字段，不是同步的两台钟。

- 与前件 §B-3 的关系：前件已裁「同冻同走为验收真身、容器位置是实现自由、:369/:434 两格作废替换」，并给出推荐实现形（挂在 `_process`、排在 `_tick_hitstop` 之后）。本件把它落成可验收的正/反判据，并把作者新口径「推进只从攻击状态取固定拍」写进契约——**攻击状态（`tell_left_frames`/`windup_left`）就是时钟本体**，容器只是画法。
- WP1（合订件 :367「不得挂进 entities」）措辞降级：那仍是**实现倾向**（防止有人图省事挂 `entities` 然后被 `_tick_hitstop` 关掉导致真机提示卡死），⛔ 再当硬约束；真正的硬约束是本件 C-1 的契约。

### C-1 正判据（PASS 侧必须全绿）

- **P-1 同冻同走**（前件 §B-3 验收真身原文继承，编号转正）：同一次 `SMOKE_R106_TELL` 隔离趟内构造 `hitstop_t>0`，断言被冻的 N 拍里——`tell_left_frames` 与 `windup_left` **均不下降**；解冻后第一拍两者**同减 1**；N 拍全程差值 `|tell_left_frames - windup_left|` 恒定。
- **P-2 提示先于命中（拍数账）**：每个特殊攻击首个伤害拍 ≥ 该攻击注册表的 `windup_frames`（合订件 V-R106-03 继承）；且 tell 起始拍 == windup 起始拍（同拍置位，⛔ 提示比前摇早/晚半拍这种「各自起表」的形状）。
- **P-3 零独立计时源**：静态面 grep `attack_tell.gd` 与新推进簇内 `create_timer|Engine\.time_scale|\bdelta\b` == 0；动态面前后 `Game.rng.seed/state` 逐字不动（`fx_rng` 允许动，呈现层合法面）。
- **P-4 冒烟常态**：常规七件套趟（不强制冻结）tell 推进照常跑（`Game._process`/`game_main._process` 不受 `_smoke` 旁路影响），五形状机检基准（≥21 拍 fully-visible 等合订件 §2.1/§2.4）逐条落地。

### C-2 反判据（变异刀，变不红即 INCOMPLETE）

**关键机关**：`_tick_hitstop` 首行 `if _smoke …: return`（A-5），所以**冒烟态子树永不冻结，而 tell 推进簇照活**——「把 N 拍强喂给攻击 AI」这类造错在常规冒烟趟里就能显形，不需要独占窗。K-T1/K-T2 走常规趟，K-T3 走隔离趟。

- **K-T1（提示钟快了）**：临时把某 tell 实例的每拍递减改成 `-2`（等价：给它偷装一台快钟）⇒ **P-1 的恒定差值断言必红**、V-R106-03 的「首个伤害拍 ≥ tell_frames」在缩窗方向必红。还原复跑 GREEN。
- **K-T2（提示钟慢了／晚出场）**：临时把某 tell 的置位推迟 3 拍（模拟「提示比前摇晚出现 N 帧」抓法）⇒ 提示在场拍数 < windup 在场拍数，**P-1 差值断言红**；若实现改用墙钟追认（`time` 系），则 P-3 静态 grep 红。两形并判才算抓到。
- **K-T3（独立计时源）**：临时把 tell 推进从常驻簇搬进 `Tween.create_timer`/`await get_tree().create_timer(...)` 一支 ⇒ P-3 红（静态）＋ P-1 红（隔离趟内 timer 走真实秒、子树冻时提示独走）。⚠️ 已知边界：冒烟态 `time_scale=2.0` 会把 timer 放大成可见漂移，**真机（1.0）下 timer 与拍钟的偏差要靠隔离冻结趟抓**——本刀在隔离趟跑，跑完立即还原复跑全套门（K-HIT 同款纪律，单独一趟、单独证件）。
- **K-T4（容器误挂 entities）**：临时把 tell 节点 `add_child` 进 `entities` ⇒ 隔离冻结趟里提示停摆而 windup 也停（同冻≠违规），但**解冻续走后若有人给 tell 补了 catch-up 逻辑**（一次性追帧）会被 P-1 差值恒定抓住。此刀只作观察形，⛔ 当硬红——容器位置依 C-0 是实现自由。

### C-3 Boss 阶段化演出怎么接这个时钟

- `SHIFT_1/SHIFT_2` 的 54 拍演出＝**Boss 自身动作子状态里的整型拍数字段**（`shift_left_frames`），由同一条常驻簇递减；演出各拍段（合订件 §3.6 表 0—12/12—30/30—48/48—54）只做**表现查表**（tint、碎片重排、SFX 起音点），⛔ 各拍段自设 tween 时长当玩法窗。
- declaration 的 tell 在其 windup 起始拍与 `windup_left` 同拍置位（P-2）；`_enter_phase` 移除即时 `_pulse_theme` 后（合订件 §3.1），主题脉冲进序列、按注册表 `tell_frames/active_frames/recovery_frames` 走同一减法链。
- 阶段切换期间 Boss 受击仍会触发 hitstop 置位（近战命中）——这正是 tell 必须与 windup 同冻的原因：否则演出 54 拍会在顿帧里被玩家「白看」几拍又突然跳过。

### C-4 小怪 tell 怎么接这个时钟

- leap／boss 冲锋：现有 tint 停顿（`slug.gd:385—391`、`:420—429`，`_dash_cd <= 0` 起、`< -0.45` 出手）在 R106 里换成动作子状态后，tell 在 windup 首拍置位、`windup_left` 与 `tell_left_frames` 同字段组递减；bomber 引信 33 拍（`_prime_t = 0.55` 换算）同形接线。
- ⚠️ 过渡期陷阱（如实入账）：切片 A/B 落地初期，slug 内部计时仍是 raw `delta`（`_dash_cd -= delta` 等）。**tell 一律吃拍，⛔ 从 delta 秒数反算提示时长**；凡与 tell 共用的窗（windup）必须先迁拍数再接线——先接一个没迁的，P-1 会在真机 1.0⇄冒烟 2.0 两态给出不同差值，那就是漏迁信号（这本身可当巡检形写进口径）。
- 同屏上限 2、排序「已生效＞距离近＞剩余起手短」（合订件 §2.4）由推进簇统一执行，⛔ 各 AI 自画自删。

## §D 红线五条自检行（逐条，本件口径级）

| 红线 | 自检 |
|---|---|
| bullet.setup 参位 | 本件两项机制零弹体改动；`bullet.gd:25—28` 现读 17 位清单已在 A-4/B-3⑩ 点名；实施单 F 段带 grep 位数控件。✅ |
| E1 确定性 | 缓冲：门控态队列恒空⇒行为步逐字不变（B-0③/V-B11）；补投走原入口⇒HP-2 恒 1 抽账不动（B-3⑧）。Tell：推进零 rng、选择走注册表固定序列（P-3/C-3）。✅ |
| FIXED_DT／E6 | 缓冲采样与 TTL＝`Game._process` 每拍＋整型拍数（B-3⑨）；tell 推进＝常驻簇每拍 −1（C-0）；两处 ⛔ raw delta ⛔ create_timer ⛔ Engine.time_scale。✅ |
| ACTION_DEFS | 现读 19 枚（`assets.gd:345—367`），本件名单全部取现有 id，⛔ 第 20 枚；`reload` 明令禁入轮询名单（B-1/A-2）。✅ |
| 冻结面 | 牵动 `game_state.gd/player.gd/game_main.gd/boss.gd/slug.gd/data.gd`＋新文件 `attack_tell.gd`；`assets.gd` 预计零改动（名单全取现有 action id）——改动的 .gd 入 FAILED 由主理人收官刷，编程侧⛔ 自刷。✅ |

## §E 被否决方案与理由

| 方案 | 出处 | 否决理由 |
|---|---|---|
| 甲案（shoot 完全不入队） | 前件 §B-2 推荐档 | 作者已裁乙；且杀伤链（顿帧内近战短按/开火沿整段丢）在 R99 顿帧落地后是每天都在漏的真洞，不是理论损失 |
| `shoot` 电平量整个入队 | 窄口径件 §2.2 推演的反面形 | 电平入队＝解冻后凭空连发风险，且「长按」没有「一次」可言——乙案只取按下沿 |
| 补投绕过闸门直接调 `_fire()/\_swing()` | 窄口径件 §2.3 已否，本件重申 | 那是把「冷却中被吃掉的一下」换成「冷却中被强制执行的一下」，违「缓冲不放行」＋动摇 HP-2 断言面 |
| 缓冲深度 >1／排队重试 | 窄口径件 §2.5 已否，本件对 shoot 追加 B-3④ 作废条 | 乱按变连招违调性；跨拍重试＝凭空提前射速 |
| 新增 `SMOKE_HITSTOP=1` 让冒烟真冻 | 窄口径件 §2.7(a) | 饿死盾反/清扫探针 done 计数面＝把假绿换假红；K-HIT 单趟隔离形保留 |
| tell 容器必须挂 entities 外／必须挂进 entities 二择一当硬约束 | 合订件 :369⇄:434 旧冲突对 | 前件 §B-3 已裁「容器是实现自由」；本件 C-0 把硬约束收敛到「不许自带时钟」 |
| tell 用独立计时器＋与攻击窗对表 | 常见实现诱惑 | 两台钟必然在顿帧/time_scale 两态漂移（K-T3 抓的就是它）；作者口径＝推进只从攻击状态取拍 |
| 把 `reload` 纳入轮询缓冲 | 名单顺手扩 | 与 `upgrade_panel.gd:242` 事件形消费者抢键（A-2），且整备是连续态语义 |

## §F 实施单条目（编程侧承接；s 号段见 F-0）

### F-0 号段前置闸（🔴 硬前置，本趟现读）

`_tools/spr41_r105/` 现读 `max(sNNN)=s368` ＜ 375 ⇒ 前件 §B-4 的重派条件**未满足**。处方：
1. 下列条目**内容即刻生效**（写代码前先做 F-0②）；
2. 编程侧落刀前**现读** `_tools/spr41_r105/` 全目录 `max(sNNN)`，确认 ≥ s375 后从 `max+1` 起**连续取号**（G 段若干枚＋H 段若干枚），⛔ 跳段借号、⛔ 在本件预填绝对号；
3. T-B（s365—s368）收口回执仍按前件 §C-5 三格口径走，与本车解耦。

### G 段｜输入缓冲·乙案落地（每条验收断言写死）

| 条目 | 内容 | 验收断言（写死） |
|---|---|---|
| G-1 | `game_state.gd`：缓冲字段（条目 dict + `buffer_injected/buffer_discarded_same_frame/buffer_blocked_by_gates/buffer_dropped_control_locked` 四枚 static 计数）＋ `Game._process` 采样簇（排 `hitstop_t` 递减前）＋ TTL 整型递减 | 编译过＋V-B11 前半（冒烟常态三计数 ==0）；`reset()` 清条目与计数（断言：新局首拍 `has_buffer_entry == false`） |
| G-2 | `player.gd`：`_physics_process` 消费点（dead 后、`_tick_timers` 前）＋五个投递面 OR 形（B-1 表逐行） | V-B1／V-B2／V-B5／V-B6／V-B7 全绿；P9 `find()` 两条不等式仍成立（静态） |
| G-3 | `shoot` 沿专用形：仅解冻首拍参与 `want_shoot` 一次判定＋aim/target 快照 | **V-B9／V-B10／V-B12**（§B-5 表逐字）；autopilot 支 diff ==0 |
| G-4 | `melee_heavy` 按下沿 + `released_in_freeze`；⛔ 代跳阈值 | V-B4（过载补投零抽取零计数）＋ §2.6-2 短按形断言 |
| G-5 | `SMOKE_R106_BUFFER` 探针（路径 (c) 合成注入为主）＋declared 常数同步 | `done checked=N declared=N` 相等；N 由首趟现算，⛔ 抄常数 |
| G-6 | 变异刀四把：K-B1 删同拍即弃→V-B2 红；K-B2 补投直调动作→V-B3/V-B6 红；K-B3 抽取挪到守卫前→V-B4＋HP-2 刀面红；**K-B4（新）把 shoot 电平也接补投沿（撤「仅首拍」限制）→V-B9/V-B10 必红** | 四把各自变红、还原复跑 GREEN；K-B4 替代前件登记的旧「shoot 入队」刀形（B-4） |
| G-7 | K-HIT 隔离趟（窄口径件 §6.5 原形保留）＋本件新增观察：冻结趟里 `buffer_injected>0` 且解冻补投计数与之互等 | 单独一趟、单独证件、跑完即还原复跑全套门；变不红 ⇒ 缓冲档判 INCOMPLETE |
| G-8 | AGENTS §3 churn 白名单追加 `[S41-W1]` 口径一的配套更正：随 DECLARED-25 补尾车同批（前件 D-2/D-3 既定次序），本车⛔ 重复立规 | 白名单件＋证件现读，⛔ 复活 151 |

### H 段｜AttackTell 时钟契约落地（合订件 WP1 的随车订正）

| 条目 | 内容 | 验收断言（写死） |
|---|---|---|
| H-1 | `data.gd` 新增 `ATTACKS` 注册表（字段照合订件 §2.3，`guard_policy` 三值闭集）；validate 枚举闭集检查 | V-S5 形：非法 `guard_policy`/缺时长 ⇒ validate `problems>0`；合法集 `problems=0` |
| H-2 | 新文件 `scripts/attack_tell.gd`：五形状程序化硬边绘制＋`tell_left_frames` 字段；**无自有递减逻辑**（只提供 set/advance(n)/clear 接口，advance 由外部簇调） | 静态 grep：文件内三模式（create_timer、time_scale、带 delta 的 process 签名）命中数 == 0；新 .gd 入冻结候选清单 |
| H-3 | `game_main.gd`：`telegraphs` 容器＋常驻推进簇（`_tick_hitstop()` 之后、`_tick_room` 之前，每拍对全部活跃 tell 与攻击子状态 `-=1`） | **P-1**（隔离趟同冻同走＋差值恒定）；**P-2**（首伤拍 ≥ windup_frames 且 tell/windup 同拍置位） |
| H-4 | boss SHIFT 54 拍接同簇拍数字段（C-3）；`_enter_phase` 摘除即时 `_pulse_theme` | V-R106-02（入场零伤害）＋SHIFT 期间 tell 不偷跑（P-1 在 Boss 趟复测） |
| H-5 | slug leap/boss-dash/bomber 三处 tell 接线（C-4）；共用窗先迁拍数 | V-R106-03/04＋K-T1/K-T2 常规冒烟趟必红、还原 GREEN |
| H-6 | `SMOKE_R106_TELL` 探针矩阵按前件 §B-3 替换 :434 旧第三项：反向刀集＝**K-T1/K-T2/K-T3**（§C-2），⛔ 再用「把提示移进 entities」当必红项 | 探针 declared 同步；K-T3 单独隔离趟留证件、跑完还原复跑全套门 |

## §G 验证口径增补条款（独立核验可复现，⛔ 看代码实现）

1. 本件 §B-5 四靶（V-B9/B10/B11/B12）与 §C-1/§C-2 七形（P-1…P-4、K-T1…K-T3，K-T4 观察形）＝R106 订正段的验收全集；编程侧报告的每条 ✓ 必须附**当趟实测数**（拍数、计数、diff 行数），⛔ 只贴断言名。
2. 复现路径：常规七件套趟验 V-B11/P-3/P-4/H-5；隔离冻结趟验 V-B9/B10/B12 的动态面、P-1、K-T3、G-7；K-HIT 与 K-T3 同趟可合并（都是「强制 hitstop 生效」驱动），但**证件分开命名、还原逐项现算**。
3. 门控环境：`SMOKE=1` 必开；churn 对比钉 `SMOKE_SEED`；E1 用 `SMOKE_META_FINGERPRINT=1` 跑 12345/777/42 三档（两问两答口径照 AGENTS §3 第 5 条）；`SMOKE_SAVE` 相关趟 `--quit-after 3200`。
4. 假绿防线点名三条：①BUFFER/GUARD/TELL 三探针的 oracle 若复制门槛谓词或 `is_sweepable` 七条件＝违 M-5 同源纪律，须截源码段复用；②D3 族冻结串采自 `_calamity==""` 态的历史教训沿用——**shoot 沿入队是新分支，现有 19 条冻结断言无一覆盖，必须新立（G-3/G-6 即是），⛔ 复用旧串冒充覆盖**；③「把 shoot 入队」旧刀形在乙案下恒真（它已是实现），谁再跑那把刀报绿，判刀不合格不判实现。
5. 本件自身卫生：表格单元零 ASCII 竖线嵌行（引用别家表格行均改写为转述，落盘后现扫反斜杠竖线形 == 0）；全文 LF、CR 现量 == 0；行数申报唯一落点在 §H 那一格；字节数与 md5 不在件内申报——终值只由车外只读复核实算登记。

## §H 落盘自证（现算）

- 本件由 Write 工具直出＋若干枚带断言的同行替换刀修订（锚点全文命中==1、只换不删），UTF-8 无 BOM；行数申报唯一落点＝本格，终趟改后现算 == 186；字节数与 md5 **不在件内申报**——自指即作废（AGENTS §7「⛔ 让交付件自证自己的哈希」），终值只由车外只读复核实算登记。- 落盘前后：`git status --porcelain scripts` == 0、HEAD == `9e301ef` 未动、⛔ commit、⛔ push、⛔ 起 Godot、⛔ 碰 AUTORUN、⛔ 刷冻结表、⛔ 动 `D:\大纲` 一字。
- 本件不含任何令牌字面／掩码／长度形。
