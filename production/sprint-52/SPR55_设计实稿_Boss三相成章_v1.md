# SPR55・设计实稿・Boss 三相成章（三只 Boss 各一套三阶段招式剧本）・v1（主理人・12-20）

- 依据：作者判尺「《战魂铭人》阿修罗三阶段 BOSS 那种程度的高质量」＋编程侧现读 `production/sprint-52/SPR54_现读_Boss三阶段现状_编程侧_v1.md`（`908d2375`）。
- 只以作者口述的高质量为标尺、按我们自己的上界立判据：⛔ 解包／⛔ 素材／⛔ 命名／⛔ 机制级比对。
- 一句话：**现状＝「一只半」；本稿把三只都做成「一只」——同一台 authored 相位机，装三套各不相同的三相剧本。**

## 一・现状（引 `908d2375`・现读）

- 只有棱镜守望者走 authored 相位机（`boss.gd:172` `if codex_id == "prism_warden":`）：一阶 3 招／144 拍 → 二阶 4 招（扇・盾反弧・领地・断环）／108 拍 → 三阶 3 招含 combo 三段＋旋转环／84 拍。
- 熔潮主宰（`boss2.gd` 39 行）与玄渊之主（`boss3.gd` 43 行）＝`_tick_combat` 追击＋每 `skill_interval` 一发 `_pulse_theme` 环＋22px 接触伤 ⇒ **一二三相只有换色、换间隔、环境产物不同，零阶段专属招式**；且阈值即切、可被一发大伤跳相。
- 三只共用同一张 `boss_prism_core`／`boss_prism_shard` 贴图；血条名恒为默认「巨岩虫之王」、入场横幅恒「Boss 房 —— 巨岩虫之王！」；HUD 无相位分段、`shift_stage` 无消费者（grep 0）；`_reinforced` 声明后零读写；ENVBASE 未开 `SMOKE_BOSS` ⇒ Boss 相位行为面**零在册机检**。

## 二・设计主张（五条・玩家可感知面）

1. **相各有名、相各有招、相各有新**：每只 Boss 一 / 二 / 三阶各有一句相名与固定招式序列；**每一阶至少带来一样上阶没见过的东西**（新 class／新形状／新节奏）——「新」是给玩家的质变，不是数值加码。
2. **转段是仪式，不是换色**：三只统一走 SHIFT 54 拍（停招 → 清弹 → 预告下一相首招）＋跨相钳制（一发大伤不跳相）＋阈值等收尾。棱镜守望者现有这套，另外两只照搬。
3. **场地随相走**：既有 `ARENA_BREAKS` 六件（每只两阈值各一件墙／地大事）照旧挂相位入口、照旧不够叠拍——本稿不加件不改件。
4. **可读面三件套**：血条 66%／33% 两道刻线；转段播报（Boss 名＋相名）；Boss 名正确（血条名／入场横幅／击溃横幅按实际 Boss 名，⛔ 恒「巨岩虫之王」）。
5. **增援吃阶段**：每相入场增援一次（`_reinforced` 由死变量转真闸），配队按 Boss×相固定（取在册 `Data.SQUADS`，不新造编队、不新增 rng 源）。

## 三・三相剧本（三只）

**attack class 语义（既有机器，本稿不新造 class）**：`direct` 直射一发・`fan` 扇面三发（`arc` 定张角）・`ring` 八向环弹・`dash` 冲锋条（`range`×`width`）・`parry_strike` 可盾反弧（`arc`×`range`，盾反成功＝`stagger` 露核）・`theme_ring` 断环（`radius`＋`gap_deg`，可带 `rotation_speed_frames` 旋转）・`field` 领地（`arc 360`、`theme_pulse: true` ⇒ 触发该相主题的 `_pulse_theme`）・`combo` 三连（恰 3 段，段 class ∈ {dash, parry_strike, theme_ring}，全躲／全反 ⇒ 露核）。

### 3.1 棱镜守望者（`prism_warden`）——原样不动，只补名与增援

| 相 | 相名 | 序列（3／4／3） | 间隔 | declaration | reinforce | 质变点（既有） |
|---|---|---|---|---|---|---|
| 一 | 立规 | `w1_bolt`・`w1_measure`・`w1_rule_pulse` | 144 | `w1_measure` | `shield_summon` | 基准：直射＋冲锋＋断环 r112 |
| 二 | 鉴照 | `w2_fan`・`w2_mirror_arc`・`w2_rule_pulse_a`・`w2_rule_pulse_b` | 108 | `w2_mirror_arc` | `sniper_defuser` | 新增 `fan`／`parry_strike`（盾反窗）／`field`；断环 r144 |
| 三 | 裁断 | `w3_ring`・`w3_verdict`・`w3_rule_pulse` | 84 | `w3_verdict` | `echo_pack` | 新增 `ring`／`combo` 三段；旋转断环 r160 |

⛔ 改任何既有数值（序列／间隔／declaration／签名／shift 54）——**零回归**。

### 3.2 熔潮主宰（`pyrothalassian`）——「潮」：扇面起手、断环渐合、三叠沸腾

| 相 | 相名 | 序列 | 间隔 | declaration | reinforce | 质变点 |
|---|---|---|---|---|---|---|
| 一 | 初潮 | `p1_tide_fan`・`p1_surge`・`p1_tide_ring` | 150 | `p1_surge` | `tide` | 基准三招：扇 70° 起手／冲 240×30／断环 r112 缺口 120°（宽门易认） |
| 二 | 熔蚀 | `p2_flame_fan`・`p2_scald_arc`・`p2_surge`・`p2_tide_ring_b`・`p2_scald_field` | 114 | `p2_scald_arc` | `alchemy` | **新**：盾反弧 140°（`parry_strike`，`stagger` 露核）／领地 `theme_pulse`／扇涨到 90°／断环 r152 缺口 90°／冲 280×34 |
| 三 | 沸海 | `p3_boil_fan`・`p3_boil_combo`・`p3_boil_ring` | 84 | `p3_boil_combo` | `hunt` | **新**：combo 三叠（冲 180×30 → 盾反弧 130° → 断环 r176）／旋转断环 r176 缺口 60°／扇涨到 110° |

### 3.3 玄渊之主（`third_boss`）——「渊」：环弹锁位、盾弧合围、三试定临

| 相 | 相名 | 序列 | 间隔 | declaration | reinforce | 质变点 |
|---|---|---|---|---|---|---|
| 一 | 渊息 | `t1_gaze_bolt`・`t1_void_ring`・`t1_sink_dash` | 150 | `t1_sink_dash` | `hunt` | 基准三招：直射 360／八向环弹（`ring`）／冲 240×26 |
| 二 | 渊合 | `t2_dual_fan`・`t2_abyss_arc`・`t2_abyss_ring`・`t2_grip_field`・`t2_void_ring_b` | 114 | `t2_abyss_arc` | `echo_pack` | **新**：扇 80°／盾反弧 120°（并作声明招）／领地 `theme_pulse`／断环 r150 缺口 80° |
| 三 | 渊临 | `t3_abyss_ring`・`t3_edge_combo`・`t3_void_ring` | 84 | `t3_edge_combo` | `sniper_defuser` | **新**：combo 三试（盾反弧 120° → 冲 176×28 → 断环 r170）／旋转断环 r170 缺口 60° |

**三只一阶的起手 class 各不相同**（守望者 直射＋冲＋断环／熔潮 扇＋冲＋断环／玄渊 直射＋环弹＋冲）⇒ 玩家遇第二只时认得出的不是名字而是「起手形状」。

### 3.4 新增招式行（28 行＝22 顶层＋6 段）

顶层行字段＝`ATTACK_FIELDS` 十五项全齐；`theme_pulse` 为新增可选字段（仅 `field` 行可用）；combo 段照 `_attack_row_problems(..., allow_optional=false)` 口径（**段内不得带 `gap_deg`／`rotation_speed_frames`**，断环段吃默认缺口 90°）； combo 本体 `damage` ＝三段伤害和。

| id | class | shape | guard | tell/act/rec | range | width | arc | radius | dmg | kb | once | punish | 可选 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| p1_tide_fan | fan | fan | auto | 20/1/1 | 280 | 2 | 70 | 0 | 1 | 0 | false | "" | |
| p1_surge | dash | line | none | 50/20/42 | 240 | 30 | 0 | 0 | 2 | 10 | true | recovery | |
| p1_tide_ring | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 112 | 2 | 0 | true | "" | gap_deg 120 |
| p2_flame_fan | fan | fan | auto | 20/1/1 | 280 | 2 | 90 | 0 | 1 | 0 | false | "" | |
| p2_scald_arc | parry_strike | fan | parry | 36/6/48 | 100 | 2 | 140 | 0 | 2 | 0 | true | stagger | |
| p2_surge | dash | line | none | 46/18/42 | 280 | 34 | 0 | 0 | 2 | 12 | true | recovery | |
| p2_tide_ring_b | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 152 | 2 | 0 | true | "" | gap_deg 90 |
| p2_scald_field | field | fan | none | 60/12/36 | 150 | 2 | 360 | 0 | 0 | 0 | true | "" | theme_pulse true |
| p3_boil_fan | fan | fan | auto | 18/1/1 | 300 | 2 | 110 | 0 | 1 | 0 | false | "" | |
| p3_boil_combo | combo | none | none | 48/18/24 | 0 | 0 | 0 | 0 | 5 | 0 | true | recovery | segments×3 |
| ↳ p3_boil_combo_a | dash | line | none | 48/18/24 | 180 | 30 | 0 | 0 | 1 | 0 | true | recovery | |
| ↳ p3_boil_combo_b | parry_strike | fan | parry | 36/6/24 | 96 | 2 | 130 | 0 | 2 | 0 | true | stagger | |
| ↳ p3_boil_combo_c | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 176 | 2 | 0 | true | "" | |
| p3_boil_ring | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 176 | 2 | 0 | true | "" | gap_deg 60・rotation 120 |
| t1_gaze_bolt | direct | line | auto | 12/1/1 | 360 | 2 | 0 | 0 | 1 | 0 | false | "" | |
| t1_void_ring | ring | none | auto | 26/1/1 | 0 | 0 | 0 | 0 | 1 | 0 | false | "" | |
| t1_sink_dash | dash | line | none | 48/18/42 | 240 | 26 | 0 | 0 | 2 | 10 | true | recovery | |
| t2_dual_fan | fan | fan | auto | 18/1/1 | 300 | 2 | 80 | 0 | 1 | 0 | false | "" | |
| t2_abyss_arc | parry_strike | fan | parry | 36/6/48 | 96 | 2 | 120 | 0 | 2 | 0 | true | stagger | |
| t2_abyss_ring | ring | none | auto | 24/1/1 | 0 | 0 | 0 | 0 | 1 | 0 | false | "" | |
| t2_grip_field | field | fan | none | 60/12/36 | 150 | 2 | 360 | 0 | 0 | 0 | true | "" | theme_pulse true |
| t2_void_ring_b | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 150 | 2 | 0 | true | "" | gap_deg 80 |
| t3_abyss_ring | ring | none | auto | 20/1/1 | 0 | 0 | 0 | 0 | 1 | 0 | false | "" | |
| t3_edge_combo | combo | none | none | 48/18/24 | 0 | 0 | 0 | 0 | 5 | 0 | true | recovery | segments×3 |
| ↳ t3_edge_combo_a | parry_strike | fan | parry | 36/6/24 | 96 | 2 | 120 | 0 | 2 | 0 | true | stagger | |
| ↳ t3_edge_combo_b | dash | line | none | 48/18/24 | 176 | 28 | 0 | 0 | 1 | 0 | true | recovery | |
| ↳ t3_edge_combo_c | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 170 | 2 | 0 | true | "" | |
| t3_void_ring | theme_ring | broken_ring | none | 60/12/36 | 0 | 2 | 0 | 170 | 2 | 0 | true | "" | gap_deg 60・rotation 120 |

- `p2_scald_field`／`t2_grip_field` 为 0 伤 ⇒ 入 `ATTACK_ZERO_DAMAGE_IDS`；`theme_pulse: true` 行放行且**仅 field 行**可用。
- ⚠ 段内 `gap_deg` 不可用（validate 现行口径）：combo 断环段吃默认 90° 缺口；旋转断环只在顶层行。

## 四・表层与机制层的分界

- **表层（可改）**：相名（立规/鉴照/裁断・初潮/熔蚀/沸海・渊息/渊合/渊临）、播报文案、血条刻线样式、增援配队选择。相名与文案**待正典贴合审计票回来后复核**（若与小说正典撞车，我改表层，不改机制）。
- **机制层（断言期望・改即破闸）**：三套 grammar 的 sequence／interval／declaration／thresholds 0.66・0.33／shift 54；`_BG_DECLARED`。

## 五・与既有正典的关系

- `FLOOR_THEMES` 三阶段主题纯函数（floor mod 8）照旧：相位 tint 仍驱动碎片色、弹幕色；`_pulse_theme` 仍是主题签名的唯一实现（本稿把它从「generic 支的定时器」提为「field 行的 `theme_pulse` 标志」——由剧本触发，语义更清楚）。
- `ARENA_BREAKS` 六件照旧（`:5282-5289`、挂 `_enter_phase` 唯一入口、不叠拍）。
- S54 碰撞框照旧：Boss 世界 r16×2＝32；接触门 `boss.gd:218` `22.0` 照旧。
- 玩家侧零改动（`player.gd` ⛔ 动）・`bullet.gd` 照旧・⛔ 新存档字段・⛔ 新素材（本单）・⛔ 新 rng 源（增援位置仍走既有 `Game.rng`）。

## 六・不做的事

- ⛔ 新 attack class（`theme_pulse` 是可选字段，不是 class）。
- ⛔ 三只之外的新 Boss／Faceless 改造（Faceless 不在本骨架，另票）。
- ⛔ 把 `skill_interval`／`speed`／血量基数改掉（`boss.gd` 的 `speed 42`、`boss2/boss3` 的 `skill_interval` 保留为字段，generic 支停用后不再驱动招式）。
- ⛔ 逐 Boss 新贴图（另票：美术窗《Boss 外观差异》——`boss_prism_core/shard` 现三只共用，列为下批候选）。

## 七・代价与风险

1. `boss.gd` 要把 `codex_id == "prism_warden"` 的分岔闸拆成 class／grammar 驱动（约 10 处硬编码 id 与 combo 父 id 改为按 `class`／`has("segments")`／grammar 取数）——改动面集中在一文件。
2. E1 基线：ENVBASE 不开 `SMOKE_BOSS`，按理应不漂；任一基线漂 ⇒ 停报我（⛔ 自认）。
3. 增援配队改固定后，Boss 战内 rng 消耗与往不同（少一次权重抽取）——只影响 Boss 战，不入 E1；如实披露。
4. 新增 28 行招式要过 `_attack_row_problems` 全量闭集校验（`ATTACK_IDS`／`ATTACK_ZERO_DAMAGE_IDS`／`ATTACK_OPTIONAL_FIELDS` 是**独立来源的期望闭集**，要同步扩充）。

## 八・待裁／待核

- 相名与播报文案＝待正典审计回来复核（表层，不阻动工）。
- 美术：三只共用 core/shard 贴图 ⇒ 下批《Boss 外观差异》候选（本单不做）。
