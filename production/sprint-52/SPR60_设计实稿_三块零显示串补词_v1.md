# SPR60・设计实稿・三块零显示串补词（深渊十档／图鉴四档／招式名）・v1（主理人・12-20）

- 依据：作者判断栏答复（12-20）——M1 正典实词＝**全不取**；回响分账＝**不改・照记**；**三块零显示串＝全补词（另票）**；D7＝继续挂。本稿即「另票」的设计面出词。
- 原则：**原创命名**（M1 既裁全不取正典词）；不涉情节／台词；克制调性；与现盘显示串零撞名（新增词只进 data `name` 字段＋HUD 深渊档标签一处显示，⛔ 动 menu 文案——`player.gd` S24 断言锁「发现度 · X/4 档」逐字）。

## 一・ABYSS_TIERS 十档名（`"name"` 字段・HUD 显示）

| 档 | 名 | 档 | 名 |
|---|---|---|---|
| t1 | 探渊 | t6 | 缚渊 |
| t2 | 涉渊 | t7 | 沸渊 |
| t3 | 蚀渊 | t8 | 裂渊 |
| t4 | 沉渊 | t9 | 临渊 |
| t5 | 暗渊 | t10 | 渊底 |

- 阶梯：层层下探（探→涉→蚀→沉→暗→缚→沸→裂→临→底）。
- 显示：`hud.gd` `set_abyss_tier` 现 `"深渊 t%d"` → **`"深渊 t%d・%s" % [t, name]`**（t>0 时）。

## 二・CODEX_BOONS 四档名（`"name"` 字段・仅数据层）

| id | 名 | 对应 |
|---|---|---|
| enemies_5 | 识敌 | 见敌五种 → 开局环盾 |
| relics_4 | 拾遗 | 遗物四件 → 残响 +3 |
| themes_3 | 历境 | 经三层主题 → 生命上限 +1 |
| bosses_2 | 破关 | 克两守关者 → 词缀 +1 |

- 显示层⛔ 动（`menu.gd` boon_seg 文本被 `player.gd:3267` 逐字断言；名字先落数据，候后续图鉴页启用）。

## 三・ATTACKS 四十四招名（顶层 44 行 `"name"` 字段・仅数据层）

通用（12）：contact 触碰／direct 直击／fan 扇射／ring 环弹／dash 冲撞／sweep 横扫／parry_strike 反手刃／blast 爆裂／field 领界／echo 回响刃／overhead 坠击／break_point 破绽

棱镜守望者（10）：w1_bolt 量线／w1_measure 度尺冲／w1_rule_pulse 定规环／w2_fan 鉴照扇／w2_mirror_arc 镜弧／w2_rule_pulse_a 鉴界／w2_rule_pulse_b 照环／w3_ring 裁断环弹／w3_verdict 三裁／w3_rule_pulse 旋裁环

熔潮主宰（11）：p1_tide_fan 潮扇／p1_surge 涌浪冲／p1_tide_ring 初潮环／p2_flame_fan 熔扇／p2_scald_arc 烫弧／p2_surge 蚀浪冲／p2_tide_ring_b 熔蚀环／p2_scald_field 熔界／p3_boil_fan 沸扇／p3_boil_combo 三叠沸／p3_boil_ring 沸海环

玄渊之主（11）：t1_gaze_bolt 渊视／t1_void_ring 虚环弹／t1_sink_dash 沉渊冲／t2_dual_fan 合扇／t2_abyss_arc 渊弧／t2_abyss_ring 合环弹／t2_grip_field 握界／t2_void_ring_b 虚环／t3_abyss_ring 临渊环弹／t3_edge_combo 三试临渊／t3_void_ring 虚渊环

- ⛔ 给 combo 内嵌段（segments）起名（段不要求 name；校验走 `allow_optional=false` 口径）。
- 显示层⛔ 动（招式名先入数据；未来可作图鉴/预告提示用）。
