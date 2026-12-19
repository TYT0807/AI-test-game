# SPR55・验证口径・Boss 三相成章（不看代码实现也能判对错）・v1（主理人・12-20）

- 配套：`SPR55_设计实稿_Boss三相成章_v1.md`／`SPR55_实施单_Boss三相成章_编程侧_v1.md`。
- 门控腿＝validate 新立段 **`[SMOKE-BOSSGRAM]`**（另立计数 `_BG_DECLARED`・⛔ 并入在册九段・无开关：标准 ENVBASE 即跑）。本口径的每条判据都有对应的日志字段与期望值；日志字段名＝验收面（⑱）。
- 期望值来源＝设计实稿 §三 表（下文逐字给出，可独立复算）。

## 一・静态闸（语法与数据闭包）

| # | 判据 | 可观测判据（日志字段） | 基准值 |
|---|---|---|---|
| V1 | 三套语法在册 | `BOSS` 行字段 `id`/`seq`/`interval`/`decl`/`shift`/`thr`/`reinforce`（日志以 `\|` 分隔） | warden `3/4/3` `144/108/84` `w1_measure/w2_mirror_arc/w3_verdict`；pyro `3/5/3` `150/114/84` `p1_surge/p2_scald_arc/p3_boil_combo`；third `3/5/3` `150/114/84` `t1_sink_dash/t2_abyss_arc/t3_edge_combo`；三只 `shift=54` `thr=0.66/0.33` |
| V2 | 招式闭包 | `BOSS` 行字段 `unknown`／`segbad` | grammar 引用的每个 attack id ∈ `Data.ATTACKS` ∧ ∈ validate `ATTACK_IDS`；每个 `combo` 行 segments 恰 3 段、段 class ∈ {dash, parry_strike, theme_ring}、段内无 `gap_deg`/`rotation_speed_frames`、段伤害和 == 本体 `damage`（两个 combo 本体皆 5＝1+2+2／2+1+2）；`guard != auto` 行 `tell_frames ≥ 21`；`ATTACK_ZERO_DAMAGE_IDS` 含 `t2_grip_field`；`theme_pulse` 只许出现在 `class=="field"` 行 |
| V3 | 真质变（逐 Boss） | `BOSS` 行字段 `newc`（形如 `P2:<csv>,P3:<csv>`） | warden：P2=`fan,parry_strike,field`・P3=`ring,combo,rotation`；pyro：P2=`parry_strike,field`・P3=`combo,rotation`；third：P2=`fan,parry_strike,field,theme_ring`・P3=`combo,rotation`。**「新」＝该相序列里出现而此前各相序列里没出现过的 `class`；`rotation`＝该相有 `rotation_speed_frames>0` 的顶层行而此前无**。逐只 P2、P3 的新集合皆非空＝绿；任一空＝红 |
| V4 | 守望者零回归 | `WARDEN_EQ=1` | warden grammar 的 `sequence`（三串逐项）／`ordinary_interval_frames`（144/108/84）／`declaration`／`shift_frames`（54）／`declaration_preview_frames`（6）／`phase_thresholds`（0.66/0.33）／三组 `space_signature`＋`state_signature` 与改前 `Data.WARDEN_PHASE_GRAMMAR` 逐字等（只许**增** `phase_name`／`reinforce` 键） |
| V5 | 一阶起手各异 | `BOSS` 行字段 `p1classes`（csv） | warden `dash,direct,theme_ring`；pyro `dash,fan,theme_ring`；third `dash,direct,ring`（三集合两两不等） |

## 二・动态闸（三只都真走 authored 相位机）

对每只 Boss 用新实例（`setup(floor)`，三只取各自主场层：warden 19／pyro 16／third 23；或等价固定层）在探针根里手动拨 `_tick(Game.FIXED_DT)`（⛔ 等真帧），日志行 `CHAIN|id=<id>|st=<逗号串>|shift_frames=<n>/<n>|clamp=<n>|giant_hp=<ratio>|attacks=<id;id;…>|emit=<k:k:k>|判=OK|FAIL`：

| # | 判据 | 期望值 |
|---|---|---|
| V6 | 起始相位 | 拨 `ceil(INTRO_DUR/FIXED_DT)` 拍后 `st==ACTIVE`，`phase_t` 起算；`emit` 首个为 `0` |
| V7 | SHIFT 走满 54 拍 | 跨阈值后进入 `SHIFT_1`：`shift_frames` 实测 **54/54**（两次换相各一次）；SHIFT 期间清空该 Boss 既有 payload（`enemy_bullets` 中 source==self 枚＝0）；SHIFT 结束 `st==PHASE_2`，再 `PHASE_3` |
| V8 | 跨相钳制 | 在 ACTIVE 一次 `take_damage` 打到 `≤0.33*max`：`giant_hp == 0.33*max_hp + 1.0`（=0.3300…比率 +1 绝对量），`st` 落 `SHIFT_1`（**⛔ 直进 PHASE_3**） |
| V9 | 阈值等收尾 | 在特殊招 WINDUP/ACTIVE 中跨 66%：`pending_phase==1`，招走完 RECOVERY 才 `_enter_phase(1)`；非特殊招 ⇒ 立刻截到 RECOVERY 再进（照守望者现行语义，三只同） |
| V10 | 逐相招式真出 | `attacks` 串：ACTIVE 期至少见 `sequence` 三招各 1 次；PHASE_2 至少见其序列每招 1 次；PHASE_3 至少见其序列每招 1 次（按 `current_attack_id` 去重计，出招顺序＝`declaration` 起头后按 `sequence` 轮转） |
| V11 | 三只同一台机 | 三只 `CHAIN` 行 `判=OK`；`st` 串均含 `ACTIVE,SHIFT_1,PHASE_2,SHIFT_2,PHASE_3`；脚本里 `codex_id == "prism_warden"` 的**行为分岔**不再存在（`grep -n 'codex_id == "prism_warden"' scripts/boss.gd` 命中 0，或仅剩注释） |

## 三・可读面闸（HUD／播报／名）

| # | 判据 | 期望值 |
|---|---|---|
| V12 | 相位信号 | `Game.boss_phase_changed(boss_name: String, phase_k: int, phase_name: String)` 新信号；每场 **3 次**：k＝`0,1,2`；`boss_name` 逐只＝`棱镜守望者`／`熔潮主宰`／`玄渊之主`；`phase_name`＝设计表相名（立规/鉴照/裁断・初潮/熔蚀/沸海・渊息/渊合/渊临）；k=0 不迟于 ACTIVE 入场（≤ INTRO_DUR），k=1/2 在 `_enter_phase(k)` 当场 |
| V13 | 血条名 | HUD 血条名标签（探针按节点名 `BossNameLabel` 取）：三只 Boss 均显示自身 `boss_name`；普通 `variant=="boss"` 怪入场仍显示「巨岩虫之王」（⛔ 被上一场 Boss 残留污染） |
| V14 | 血条分段 | 血条容器内存在两道刻线节点 `BossTick66`／`BossTick33`：位置＝满宽的 66%／33%（误差 ≤1px），可见 |
| V15 | 播报 | 转段（k=1/2）后 1 秒内 `hud.banner`／`toast` 文本含 `boss_name` 与 `phase_name`；Boss 房入场横幅文本含实际 `boss_name`（⛔ 恒「巨岩虫之王」）；击溃横幅文本含实际 `boss_name` |

## 四・增援与边界态

| # | 判据 | 期望值 |
|---|---|---|
| V16 | 增援吃阶段 | 每相入场 `_call_reinforcement(k)` 取 grammar `reinforce[k]` 编队（`shield_summon/sniper_defuser/echo_pack`｜`tide/alchemy/hunt`｜`hunt/echo_pack/sniper_defuser`，皆 ∈ `Data.SQUADS` 且 `min_floor ≤ 该 Boss 层`）；`_reinforced[k]` 由 false 翻 true；同相重复进 `_enter_phase(k)` **⛔ 再发**（日志 `reinforce_once=1`） |
| V17 | 边界态 | ① INTRO／DYING 免伤照旧；② 在 SHIFT 中打到 hp≤0 ⇒ 照旧 `_die()`（不新加 SHIFT 无敌——守望者现行语义零改）；③ `hp≤0` 在 PHASE_3 ⇒ `DYING` 1.2s＋碎裂 6 枚照旧；④ 三只 `apply_parry_punish` 生效（`parry_strike` 盾反成功 ⇒ 露核 60 拍）；⑤ 破防计数（`BREAK_THRESHOLD 3` ⇒ 露核）三只同 |
| V18 | 机检臂自洽 | final 行逐字：`[SMOKE-BOSSGRAM] done checked=<N> declared=<N> failed=0 自校验=绿`；`_BG_DECLARED` 另立名（⛔ 与 `_RES_DECLARED`／`_ACT_DECLARED`／`_CELL_DECLARED`／`_HC_DECLARED` 混用）；`^[ERR]`=0；`ok=false`=0 |

## 五・回归闸（标准 ENVBASE・一字不改）

- E1 指纹 `a67ff557` 不漂；`problems=0`；`^[ERR]`=0；`ok=false`=0；九段 `checked==declared`；ATTACH png=99 ids=37；DIE 19/19；`[SMOKE-HITCIRCLE] done checked=6 declared=6 failed=0`。
- 若 E1 漂或既有探针因 Boss 改动对不上 ⇒ **停报我**（除本单授权的新臂与 ATTACK 闭集扩项外 ⛔ 自改断言）。
