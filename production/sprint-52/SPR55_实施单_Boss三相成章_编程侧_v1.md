# SPR55・实施单・Boss 三相成章（编程侧）・v1（主理人・12-20）

- 设计＝`SPR55_设计实稿_Boss三相成章_v1.md`；口径＝`SPR55_验证口径_Boss三相成章_v1.md`；现状＝`SPR54_现读_Boss三阶段现状_编程侧_v1.md`（`908d2375`）。
- 🔴 生效条件（⑭ 成对）：本单随电（outbox T036）直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**；回归腿＝标准 ENVBASE 1 腿（新段 `[SMOKE-BOSSGRAM]` 随 ENVBASE 跑，⛔ 另起环境变量）。

## 一・改点总览（四文件）

| 文件 | 现面 | 改 |
|---|---|---|
| `scripts/data.gd` | `ac37e52d` | 新增 28 行招式＋两套 grammar＋`BOSS_PHASE_GRAMMARS`＋warden 增 `phase_name`/`reinforce` |
| `scripts/boss.gd` | `cac2c26b` | 拆 `codex_id == "prism_warden"` 分岔闸 → class／grammar 驱动；三只统一 SHIFT／钳制／露核／增援；弹幕色取相位 tint；`theme_pulse` 字段；发 `boss_phase_changed` |
| `scripts/game_state.gd` | 现读 | 新信号 `boss_phase_changed(boss_name: String, phase_k: int, phase_name: String)` |
| `scripts/hud.gd`＋`scripts/game_main.gd` | `fbebe1d2`（改前・盘上/十七取；v1 误记 `e2cf2958`・12-20 更正）／`5bb7cc96` | 血条名／相位标签／66・33 刻线／转段播报；Boss 房入场横幅＋击溃横幅按实际 Boss 名 |
| `scripts/validate.gd` | `b4ab12b3` | `ATTACK_IDS` 扩 22 个顶层 id；`ATTACK_ZERO_DAMAGE_IDS` 加 `t2_grip_field`；`ATTACK_OPTIONAL_FIELDS` 加 `theme_pulse`（并校验仅 field 行可用）；新段 `[SMOKE-BOSSGRAM]`＋`_BG_DECLARED` |

⛔ 动：`player.gd`（r7.0）／`boss.gd:218` 接触门 `22.0`／`ARENA_BREAKS` 六件（`:5282-5289`）／`FLOOR_THEMES`／`bullet.gd`／`assets.gd`／`resources/`（本单零素材）／冻结表／E1 基线。

## 二・data.gd

1. **28 行招式**：照设计实稿 §3.4 表逐字段落 `Data.ATTACKS`（22 顶层＋6 combo 段嵌在 `p3_boil_combo`／`t3_edge_combo` 的 `segments` 内）。顶层 id 清单：
   `p1_tide_fan` `p1_surge` `p1_tide_ring` `p2_flame_fan` `p2_scald_arc` `p2_surge` `p2_tide_ring_b` `p2_scald_field` `p3_boil_fan` `p3_boil_combo` `p3_boil_ring` `t1_gaze_bolt` `t1_void_ring` `t1_sink_dash` `t2_dual_fan` `t2_abyss_arc` `t2_abyss_ring` `t2_grip_field` `t2_void_ring_b` `t3_abyss_ring` `t3_edge_combo` `t3_void_ring`
   （段 id：`p3_boil_combo_a/b/c`、`t3_edge_combo_a/b/c`）。
   ⚠ 段内**不得**带 `gap_deg`／`rotation_speed_frames`（validate 段口径 `allow_optional=false`）；两个 combo 本体 `damage = 5`（段和 1+2+2／2+1+2）。
2. **两套 grammar**（字段形状同 `WARDEN_PHASE_GRAMMAR`，额外 `phase_name`／`reinforce`）：
   - `PYROTHALASSIAN_PHASE_GRAMMAR`：ACTIVE「初潮」`["p1_tide_fan","p1_surge","p1_tide_ring"]`・150・decl `p1_surge`・reinforce `["tide"]`；PHASE_2「熔蚀」`["p2_flame_fan","p2_scald_arc","p2_surge","p2_tide_ring_b","p2_scald_field"]`・114・decl `p2_scald_arc`・`["alchemy"]`；PHASE_3「沸海」`["p3_boil_fan","p3_boil_combo","p3_boil_ring"]`・84・decl `p3_boil_combo`・`["hunt"]`。
   - `THIRD_BOSS_PHASE_GRAMMAR`：ACTIVE「渊息」`["t1_gaze_bolt","t1_void_ring","t1_sink_dash"]`・150・decl `t1_sink_dash`・`["hunt"]`；PHASE_2「渊合」`["t2_dual_fan","t2_abyss_arc","t2_abyss_ring","t2_grip_field","t2_void_ring_b"]`・114・decl `t2_abyss_arc`・`["echo_pack"]`；PHASE_3「渊临」`["t3_abyss_ring","t3_edge_combo","t3_void_ring"]`・84・decl `t3_edge_combo`・`["sniper_defuser"]`。
   - `WARDEN_PHASE_GRAMMAR`：**只许增键** `phase_name`（立规／鉴照／裁断）与 `reinforce`（`["shield_summon"]`／`["sniper_defuser"]`／`["echo_pack"]`）；既有键值逐字不动。
   - 新索引 `BOSS_PHASE_GRAMMARS := {"prism_warden": WARDEN_PHASE_GRAMMAR, "pyrothalassian": PYROTHALASSIAN_PHASE_GRAMMAR, "third_boss": THIRD_BOSS_PHASE_GRAMMAR}`（或等义函数，一处取数）。
3. `p2_scald_field`／`t2_grip_field` 带 `"theme_pulse": true`（仅 `field` 行）。

## 三・boss.gd（拆闸・逐处现读）

1. **`_tick`**：删 `if codex_id == "prism_warden":` 分岔（`:172`）→ 三只都走 authored `match st`（INTRO／SHIFT_1・SHIFT_2／ACTIVE・PHASE_2・PHASE_3→`_tick_warden(dt)`／DYING）。generic 支（`_tick_combat` 调用链、阈值即切 `:193-196`）停用（函数可删；留则标死代码并在交件列明）。
2. **按 `class` 派发，不认 id**：
   - `_warden_on_active_start`（`:275-285`）：`match current_attack_id` → 按 `row["class"]`：`direct`→`_warden_spawn_bolt(row, 1)`；`fan`→`_warden_spawn_fan(row)`；`ring`→`_warden_spawn_ring(row)`；`dash`/`parry_strike`/`theme_ring`→ pass（active tick 处理）；`field`→`_warden_space_state = "rule_lines_changed"` 且 `if bool(row.get("theme_pulse", false)): _pulse_theme(String(_phase_rules[idx]), idx)`（`idx` 取当前相 0/1/2）；`combo` 在其前已 return。
   - `_warden_on_active_tick`（`:288-305`）：按 `row["class"]`：`dash`→dash tick；`parry_strike`→fan tick；`theme_ring`→ring tick（combo 内段同表）。
   - `_start_warden_attack`（`:447`）：`if attack_id == "w3_verdict"` → `if Data.ATTACKS[attack_id].has("segments")`；记 `_warden_combo_parent_id := attack_id`。
   - `_start_combo_segment`（`:470`）、`_warden_current_row`（`:491`）：父行取 `Data.ATTACKS[_warden_combo_parent_id]`（⛔ 再写死 `"w3_verdict"`）。
   - `_tick_shift`（`:538`）：`if declaration_id == "w3_verdict"` → `if preview_row.has("segments"): preview_row = preview_row["segments"][0]`。
   - `_start_next_warden_attack`／`_complete_warden_action`／`_queue_warden_declaration`／`_enter_phase`／`stage_rule_signature`：`Data.WARDEN_PHASE_GRAMMAR` → 统一取 `Data.BOSS_PHASE_GRAMMARS[codex_id]`（下称 `_grammar()`）。
3. **`_enter_phase(k)`**（`:657`）：删掉 `if codex_id != "prism_warden":` 的 generic 早返块（`:662-678`）→ 三只共走 authored 路径（SHIFT 54 拍、清 payload、声明预告、`_call_reinforcement(k)`、`boss_phase_changed` 发射、`SMOKE_BOSS` 打印保留）。`_ready` 末尾（`setup` 后）发一次 `Game.boss_phase_changed.emit(boss_name, 0, String(_grammar()["phases"]["ACTIVE"]["phase_name"]))`；`_enter_phase(k)` 只在 **k≥1** 再发 `boss_phase_changed(boss_name, k, phase_name)` ⇒ 每场恰 3 次（k=0,1,2）。
4. **`take_damage`**（`:838`）：删两处 `codex_id == "prism_warden"` 条件 ⇒ 跨相钳制（`old_hp > 0.66*max and hp <= 0.33*max ⇒ hp = 0.33*max + 1.0`）与破防计数（`BREAK_THRESHOLD 3` ⇒ 露核）三只同。
5. **`apply_parry_punish`**（`:872`）：删 `if codex_id != "prism_warden": return` ⇒ 三只都吃盾反罚（`punish_state == "stagger"` ⇒ 露核）。
6. **`_track_warden_payload`**（`:617`）：删 `codex_id == "prism_warden"` 条件（三只都要清场追踪）。
7. **弹幕色**：`_warden_spawn_bolt`／`_warden_spawn_fan`／`_warden_spawn_ring` 的写死 `Color(0.8, 0.45, 1.0)` → 当前相 `_phase_tints[相索引]`（相索引＝`_warden_phase_index`）。
8. **`_call_reinforcement(k)`**（`:723`）：先查 `_reinforced[k]`，true 即返；false ⇒ 置 true；编队＝`_grammar()["phases"][相键]["reinforce"]` 里的 squad id 逐个取 `Data.SQUADS[sid]`（`_floor_num < min_floor` 则跳过该支）；成员落点仍走 `Game.rng.randf()` 既有路径；⛔ 再走权重随机抽（原 `eligible/total/randi_range` 抽签对三只皆停用）。

## 四・UI（game_state.gd／hud.gd／game_main.gd）

1. `game_state.gd`：加 `signal boss_phase_changed(boss_name: String, phase_k: int, phase_name: String)`（`boss_hp_changed` 签名⛔ 动）。
2. `hud.gd`：`boss_name` Label 提为成员并命名节点 `BossNameLabel`；新增相位标签 `BossPhaseLabel`（血条下）；血条容器内两道刻线节点 `BossTick66`／`BossTick33`（位置＝满宽 66%／33%，随 `_boss_bar` 宽度变化时同步，误差 ≤1px）。
   - `boss_hp_changed`：`_boss_box` 由隐→显（`not _boss_box.visible and hp > 0.0`）时把 `BossNameLabel` 复位「巨岩虫之王」；其余照旧。
   - `boss_phase_changed`：`BossNameLabel.text = boss_name`；`BossPhaseLabel` 显示 `第k相・相名`（k=0 一相／1 二相／2 三相）；k≥1 时 `banner("%s ・ %s相「%s」" % [boss_name, 中文相序, phase_name])` 或等价 toast（文本须含 boss_name 与 phase_name）。
3. `game_main.gd`：
   - `:4996` `hud.banner("Boss 房 —— 巨岩虫之王！")` → 按实际生成分支取 Boss 名（third→玄渊之主／sovereign→熔潮主宰／warden→棱镜守望者／campaign F7→无面神官·半残／else 巨岩虫之王），文本形如 `Boss 房 —— <名>！`。
   - `:4721` 击溃横幅 `Data.enemy(Data.boss_for_floor(Game.floor_num)).get("name","Boss")` → 取实际 Boss 名（在册 `boss` 组节点的 `boss_name` 或 HUD 最近 `boss_phase_changed` 名；两者择一，交件写明）。

## 五・validate.gd

1. `ATTACK_IDS`（`:28`）追加 §二 的 22 个顶层 id；`ATTACK_ZERO_DAMAGE_IDS`（`:31`）加 `"t2_grip_field"`；`ATTACK_OPTIONAL_FIELDS`（`:30`）加 `"theme_pulse"`，并加一条校验：`theme_pulse` 必须为 bool 且仅当 `class == "field"` 才许出现。
2. 新段 **`[SMOKE-BOSSGRAM]`**（照 `[SMOKE-HITCIRCLE]` 形制：`_BG_DECLARED` 另立名、`_bg_arm` 记红走 `Dev.err("bossgram", …)`、`done checked=%d declared=%d failed=%d 自校验=…` 行；探针自有离场根、`process_mode DISABLED`、逐只 free、⛔ 吃 rng）。判据逐条照 `SPR55_验证口径_Boss三相成章_v1.md` §一–§四（V1–V18），日志行字段名照口径表（`BOSS|…`／`CHAIN|…`／`done`）。`_BG_DECLARED` 数值你定、报我。

## 六・期望与交件

- 新段 `[SMOKE-BOSSGRAM] done checked==declared failed=0`；`^[ERR]`=0；`ok=false`=0。
- 标准 ENVBASE 1 腿：E1 `a67ff557` 不漂・`problems=0`・九段 checked==declared・ATTACH png=99・DIE 19/19・`[SMOKE-HITCIRCLE]` 6/6。
- 若 E1 漂／既有探针因 Boss 改动对不上 ⇒ **停报我**（除本单授权的 `ATTACK_IDS` 等三闭集扩项与新段外 ⛔ 自改断言）。
- 交件带实测数（新段 done 行原文、ENVBASE 各项、`git diff --stat`）→ 我独验 → 判收 → 我刷冻结表＋commit＋push。⛔ 本窗 commit／push／刷冻结表。

## 七・补条①（应美术窗 12-20 上报・T039）

`boss.gd` 的 `core.modulate` 在四处被写回 `Color.WHITE`：受击 `:860` `Color(2.0,1.6,1.6)` 后 `_tick` 闪回 `:168-169`、露核 `:890` `Color(1.2,1.8,2.2)` 后露核结束 `:159-160` ⇒ 熔潮／玄渊 core 的相位色在受击 0.1s 与露核窗**闪断掉回中性**（只等下次 `_enter_phase` 重打）。

- 改：新增「core 基值」取数——`prism_warden`＝`Color.WHITE`（**守望者 core 视觉不动**）；`pyrothalassian`／`third_boss`＝`_phase_tints[_warden_phase_index]`；上述四处写回 `Color.WHITE` 的改回基值（闪白／露核临时色可保留原样，结束时必须回基值）。
- 验收：日志字段 `core_restore=OK`（受击闪结束／露核结束各一次，`core.modulate == 基值`）；纳入 `[SMOKE-BOSSGRAM]` 或 `SMOKE_BOSS` 打印。
- ⛔ 动 warden core 视觉；⛔ 改 `_phase_tints`。

## 八・补条②（K3《借一刀》冲突・主窗裁(a)；追加返工 1 趟）

`scripts/data.gd` `K3_BORROW_MELEE` 补两行（六字段齐全；reach/arc_deg/dmg 须等于来源行：`p2_scald_arc` 100/140/2、`t2_abyss_arc` 96/120/2）：

- `"p2_scald_arc": {"kind": "melee", "reach": 100, "arc_deg": 140, "dmg": 2.0, "tint": Color(0.5176, 0.1529, 0.1569), "pose": "pyro_sweep"}`（tint＝65 槽 `焰绸 #842728`）
- `"t2_abyss_arc": {"kind": "melee", "reach": 96, "arc_deg": 120, "dmg": 2.0, "tint": Color(0.2471, 0.3569, 0.5569), "pose": "abyss_sweep"}`（tint＝65 槽 `刀光 #3F5B8E`）

`scripts/validate.gd:74` `K3_BORROW_POSES` 扩为 `["warden_sweep", "mirror_sweep", "pyro_sweep", "abyss_sweep"]`（⛔ 删旧项；`_check_k3_borrows` 不变量本体一字不动）。
期望：`problems=0`、`^[ERR]`=0、E1 `a67ff557` 不漂、十一段 done 全绿。追问：⛔ 再动其它断言。
