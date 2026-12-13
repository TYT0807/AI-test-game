# SPR44 切片一 · 硬前置① · 弹匣（mag / reload）逐处清单

出单：编程侧　　日期：2026-12-05　　批次：S44
生成器：`production/sprint-44/tools/spr44_mag_inventory.py`（只读，可重跑复现）
对应：`SPR44_实施单_编程侧_切片一_蓝条骨架与弹匣退役.md` §一 硬前置①

## 〇、扫描口径（🔴 与实施单 §一 的 grep 不一致，见 §四）

```
(?<![A-Za-z0-9])mag(?![A-Za-z0-9]) | (?<![A-Za-z0-9])reload(?![A-Za-z0-9])
```

- `mag` / `reload` 作为标识符的一段，`_` 视为分隔符 → 命中 `mag_cap_mult` / `_reload_t` / `mag_bonus` / `_reload_gen`。
- 后面紧跟字母则不命中 → `magma` / `magnet` / `magnetic` / `magazine` 全部排除。
- ⛔ **不用 `\b`**：`\b` 把 `_` 当词字符，会漏掉约 2/3 的功能性命中（实测见 §四）。

## 一、总量

- 命中 **行**：`243`
- 命中 **出现次数**：`344`
- 命中 **文件**：`13`

### 按文件

| 文件 | 行数 | 出现次数 |
|---|---|---|
| `game_main.gd` | 115 | 160 |
| `player.gd` | 73 | 96 |
| `weapons.gd` | 31 | 62 |
| `assets.gd` | 5 | 6 |
| `validate.gd` | 6 | 6 |
| `relics.gd` | 4 | 5 |
| `data.gd` | 2 | 2 |
| `game_state.gd` | 2 | 2 |
| `bomb.gd` | 1 | 1 |
| `hud.gd` | 1 | 1 |
| `pickup.gd` | 1 | 1 |
| `slug.gd` | 1 | 1 |
| `upgrade_panel.gd` | 1 | 1 |

### 按类别

| 代号 | 类别 | 行数 | 出现次数 | 是逻辑还是注释/文案 | 处置 |
|---|---|---|---|---|---|
| `A1` | 武器表 DEFS 的 mag/reload 字段 | 29 | 58 | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| `A2` | 弹匣派生逻辑 / 探针断言 | 158 | 222 | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| `B0` | 近战必填字段表 MELEE_FIELDS | 1 | 2 | 逻辑 | 🔴 需裁定：mag/reload 是近战架式配额必填项 |
| `C1` | 注释 | 25 | 30 | 注释 | 随所属逻辑同步改写或删 |
| `C2` | 行尾注释（token 只在注释里） | 4 | 4 | 注释 | 随所属逻辑同步改写或删 |
| `D1` | SFX 调用 reload 键 | 6 | 6 | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |
| `E1` | 输入动作 reload 的消费点（升级卡重抽） | 1 | 1 | 逻辑 | 🔴 需裁定：非换弹用途，删动作会断重抽 |
| `E2` | HUD 底部提示行把 reload 动作标成「换弹」 | 1 | 1 | 文案 | 🔴 需裁定：动作显示名是「整备」且唯一消费者是重抽，此处「换弹」是误标 |
| `F1` | 假阳性·Godot 场景重载 API | 3 | 3 | 逻辑(非弹匣) | ⛔ 不动 |
| `G1` | 遗物「深膛」relic mag 生效逻辑 / 贴图键 | 4 | 4 | 逻辑 | 🔴 需裁定：改写为蓝条词条或删除 |
| `G2` | 遗物「深膛」图鉴文案 | 1 | 1 | 文案 | 🔴 需裁定：改写为蓝条词条或删除 |
| `G3` | 遗物「深膛」定义（含 name/desc 文案） | 1 | 2 | 逻辑+文案 | 🔴 需裁定：改写为蓝条词条或删除 |
| `H1` | validate 静态门（近战 mag>=1 / reload>0） | 6 | 6 | 逻辑(断言) | 🔴 需裁定：随近战口径 |
| `I1` | SFX 注册键 reload | 1 | 2 | 逻辑 | 🔴 需裁定：被 4 个非换弹调用方复用 |
| `I2` | boss_skill 别名复用 sfx_reload.wav | 1 | 1 | 逻辑 | 🔴 需裁定：删 wav 会连带断 boss_skill |
| `I3` | 输入动作 reload（KEY_R·显示名「整备」） | 1 | 1 | 逻辑 | 🔴 需裁定：唯一消费者是升级卡重抽 |

### 按「逻辑 / 注释 / 文案」汇总（实施单 §四-2 要求）

| 性质 | 行数 | 出现次数 |
|---|---|---|
| 逻辑 | 173 | 239 |
| 逻辑(数据) | 29 | 58 |
| 注释 | 29 | 34 |
| 逻辑(断言) | 6 | 6 |
| 逻辑(非弹匣) | 3 | 3 |
| 文案 | 2 | 2 |
| 逻辑+文案 | 1 | 2 |
| **合计** | **243** | **344** |

⚠️ 其中 `F1`（`reload_current_scene`，Godot 场景重载 API）3 行 / 3 次
属**非弹匣逻辑**，⛔ 不动；故「弹匣相关逻辑」= 逻辑合计 − `F1`。

## 二、逐处明细


### `assets.gd` —— 5 行 / 6 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 16 | 2 | `I1` SFX 注册键 reload | `"reload": preload("res://resources/audio/sfx_reload.wav"),` | 逻辑 | 🔴 需裁定：被 4 个非换弹调用方复用 |
| 27 | 1 | `I2` boss_skill 别名复用 sfx_reload.wav | `"boss_skill": preload("res://resources/audio/sfx_reload.wav"),` | 逻辑 | 🔴 需裁定：删 wav 会连带断 boss_skill |
| 31 | 1 | `C1` 整行注释 | `# [S41-R99-S] melee_sw/melee_hit/melee_heavy＝别名复用既有 wav（音频导演先例），播放只经 Game.sfx(name, fx_rng 抖程, vol)；空挥路径零音效（mag()<=0 分支不播）；引用先于注册＝静默失败隐患族，V-C3 闸＝三键在 Assets.SFX.keys() 现读集合内。` | 注释 | 随所属逻辑同步改写或删 |
| 113 | 1 | `G1` 遗物「深膛」relic mag 生效逻辑 / 贴图键 | `"relic_mag", "relic_eye", "relic_radar", "relic_drone", "relic_heart",` | 逻辑 | 🔴 需裁定：改写为蓝条词条或删除 |
| 367 | 1 | `I3` 输入动作 reload（KEY_R·显示名「整备」） | `"reload": {"name": "整备", "keys": [KEY_R], "mouse": [], "kb": true, "mb": true},` | 逻辑 | 🔴 需裁定：唯一消费者是升级卡重抽 |

### `bomb.gd` —— 1 行 / 1 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 34 | 1 | `D1` SFX 调用 reload 键 | `Game.sfx("reload", 0.65, -10.0)` | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |

### `data.gd` —— 2 行 / 2 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 593 | 1 | `C1` 整行注释 | `## 禁用 diamond_mult/mag_cap_mult/calamity_speed_mult 等全局倍率载体` | 注释 | 随所属逻辑同步改写或删 |
| 689 | 1 | `G2` 遗物「深膛」图鉴文案 | `"relics/mag": "深膛。少整备一回，多活一秒。",` | 文案 | 🔴 需裁定：改写为蓝条词条或删除 |

### `game_main.gd` —— 115 行 / 160 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 179 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var _calamity_saved_mag_cap_mult := 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1495 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.slot_mags["liechi"] = pl.mag_cap_for("liechi")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2031 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_calamity_saved_mag_cap_mult = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2062 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = 0.7` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2064 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = 0.65` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2066 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = 0.5` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2068 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_calamity_ammo_mult_applied = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2069 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2085 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = _calamity_saved_mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2086 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2096 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_calamity_saved_mag_cap_mult = 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2156 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2165 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"scarce_ammo": return player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2246 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var save_mc: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2327 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 1.0), "④换层时序 ammo: mag_cap 还原", player.mag_cap_mult, 1.0)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2379 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var idem_am: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2385 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(is_equal_approx(player.mag_cap_mult, idem_am), "④幂等 ammo: 清后再施加同值", player.mag_cap_mult, idem_am)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2456 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = 1.7` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2459 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(is_equal_approx(diamond_mult, 1.5) and is_equal_approx(player.mag_cap_mult, 1.7),` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2460 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"⑤2 空灾祸 clear 不碰倍率", "%s/%s" % [diamond_mult, player.mag_cap_mult], "1.5/1.7")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2467 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var v_magma: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2474 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var v_ice: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2626 | 4 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(n8 == "弹药荒（弹匣 -30%）" and is_equal_approx(player.mag_cap_mult, 0.7), "⑦ammo 实值", "%s mag=%s" % [n8, player.mag_cap_mult], "-30% mag=0.7")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2648 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var ammo_apply: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2651 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var ammo_t1: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2654 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var ammo_t2: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2662 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 0.3), "③B f5×ammo 段3 下限钳制", player.mag_cap_mult, 0.3)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2666 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 1.0), "③B f5×ammo 段4 换层还原=saved", player.mag_cap_mult, 1.0)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2671 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 0.5), "③B f5×ammo 段5 再施加=初值", player.mag_cap_mult, 0.5)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2888 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var g_mc0: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2899 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ct_assert(player.max_hp == g_hp0 and is_equal_approx(player.mag_cap_mult, g_mc0) and is_equal_approx(diamond_mult, g_dm0) and is_equal_approx(Game.calamity_speed_mult, g_cs0),` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2901 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"(hp=%s, mc=%s, dm=%s, cs=%s)" % [player.max_hp, player.mag_cap_mult, diamond_mult, Game.calamity_speed_mult],` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2959 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = save_mc` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2968 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_calamity_saved_mag_cap_mult = 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2970 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2984 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var sv_mc: float = player.mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 3025 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = 0.9` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 3047 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"A2t ammo 真实 tick 至0.3 仍报-50%", "name=%s \| sign=%s \| mc=%s" % [a2tn, a2ts, str(player.mag_cap_mult)], "含-50% 不含-70%")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 3111 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = sv_mc` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4043 | 1 | `C1` 整行注释 | `# 守恒：count 取 mag-1，⛔ 让整弹打完踩进过载分支（那是 V-C1 的口径，见 _melee_probe_swing ③）` | 注释 | 随所属逻辑同步改写或删 |
| 4044 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var cnt := maxi(1, int(d.get("mag", 1)) - 1)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4057 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `print("[SMOKE-META-EXTRA] melee-swing id=%s kind=%s count=%d swings=%d draws=%d mag_left=%d state_ok=%s" % [` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4059 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `int(r.get("mag_left", -1)), str(r.get("state_ok", false))])` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4196 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.slot_mags["liechi"] = player.mag_cap_for("liechi")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4246 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var mc_new := maxf(0.3, snappedf(player.mag_cap_mult - 0.1, 0.001))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4247 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if not is_equal_approx(mc_new, player.mag_cap_mult):` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4248 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_cap_mult = mc_new` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 4249 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 5567 | 1 | `D1` SFX 调用 reload 键 | `Game.sfx("reload", 0.85, -4.0)` | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |
| 6493 | 1 | `F1` 假阳性·Godot 场景重载 API | `get_tree().reload_current_scene()` | 逻辑(非弹匣) | ⛔ 不动 |
| 6510 | 1 | `F1` 假阳性·Godot 场景重载 API | `Game.safe_delay(1.0, self, false, func() -> void: Game.reset(); get_tree().reload_current_scene())` | 逻辑(非弹匣) | ⛔ 不动 |
| 6567 | 1 | `C1` 整行注释 | `#    full 档按最坏值压上近战可能读到的三个解锁位（crit_chance / crit_boom / mag_bonus）。` | 注释 | 随所属逻辑同步改写或删 |
| 6586 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var s_bonus := int(pl.mag_bonus)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6590 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_bonus = 3` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6594 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_bonus = s_bonus` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6606 | 1 | `C1` 整行注释 | `##    ③弹匣给 count+1：⛔ 让循环里出现 `_start_reload()` 那条零抽取分支（V-C1 的口径），` | 注释 | 随所属逻辑同步改写或删 |
| 6621 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `var s_reload := float(pl._reload_t)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6635 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl._reload_t = 0.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6643 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var mag_left := int(pl.slot_mags.get(id, -1))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6655 | 1 | `C1` 整行注释 | `# give_weapon 写进来的探针键：⛔ 留在表里＝下一局 mag() 读到上一把探针的余弹` | 注释 | 随所属逻辑同步改写或删 |
| 6657 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `pl._reload_t = s_reload` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6665 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_changed.emit(pl.mag(), pl.mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6667 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `"state_ok": state_ok, "mag_left": mag_left, "enemies": n_before}` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6688 | 2 | `C1` 整行注释 | `# V-A3 基准值（口径表逐字）：[dmg, reach, arc_deg, interval, mag, reload]` | 注释 | 随所属逻辑同步改写或删 |
| 6747 | 1 | `C1` 整行注释 | `## 装备：直接写三样（slots / slot / slot_mags）。⛔ 用 give_weapon——它会把 `_reload_t` 归零、` | 注释 | 随所属逻辑同步改写或删 |
| 6749 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func _ml_equip(id: String, mag_left: int) -> void:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6757 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.slot_mags[id] = mag_left` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6758 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl._reload_t = 0.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6762 | 2 | `C1` 整行注释 | `# 🔴 三个「会改基准值的基准值」在这里钉死：`mag_cap_of` 折 `mag_bonus`（V-C3 的 floor(4×0.5)=2` | 注释 | 随所属逻辑同步改写或删 |
| 6765 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_bonus = 0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6766 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_cap_mult = 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6785 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `"cap_mult": float(pl.mag_cap_mult), "mbonus": int(pl.mag_bonus),` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6802 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_cap_mult = float(s["cap_mult"])` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6803 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_bonus = int(s["mbonus"])` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6810 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func _ml_shot(id: String, spots: Array, face := "right", variant := "goblin", mag_left := 99,` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6817 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_equip(id, mag_left)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6887 | 1 | `C1` 整行注释 | `##    ⚠️ 本函数会 await，只能在异步段调；`_ml_equip` 已把 `crit_boom/skill/mag` 钉死 ⇒ 挥击不会` | 注释 | 随所属逻辑同步改写或删 |
| 6936 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `float(d["interval"]), float(d["mag"]), float(d["reload"])]` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 6945 | 2 | `C1` 整行注释 | `# 它只由静态门 `_check_weapon_kinds()` 守形式不变量（reach>0／arc_deg∈(0,180]／interval>0／mag≥1／reload>0／无规格外字段）。` | 注释 | 随所属逻辑同步改写或删 |
| 7076 | 1 | `C1` 整行注释 | `# E5＋E1 的 200 次输入（含过载期无效输入）：mag=4 ⇒ 4 次有效 + 196 次无效` | 注释 | 随所属逻辑同步改写或删 |
| 7088 | 1 | `C2` 行尾注释（token 只在注释里） | `for i in 4:  # 🔴 次数由探针自钉（= 上面的 mag 配额 4，与 #47 的 expect 同源）；⛔ 取 d_sw2＝拿实现的自报数当独立复算，刀9 那种"连挥击计数一起不涨"的实现会让神谕退化成同源自比较（实测漏抓）` | 注释 | 随所属逻辑同步改写或删 |
| 7165 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `var reload_seen := float(pl._reload_t)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7166 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(_ml_close(reload_seen, 0.9), "C1 第 4 发打完进入 0.9s 过载", pl._reload_t, 0.9)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7169 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `var mag_after := int(pl.mag())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7170 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var t_after := float(pl._reload_t)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7172 | 4 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(int(pl.mag()) == mag_after, "C1 过载期间再输入仍无效（配额不动）", pl.mag(), mag_after)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7173 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(_ml_close(float(pl._reload_t), t_after), "C1 过载期间再输入不许重置计时", pl._reload_t, t_after)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7176 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_cap_mult = 0.5` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7177 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(pl.mag_cap_of("ml_cleaver") == 2, "C3 scarce_ammo 下阔刃配额 floor(4×0.5)",` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7178 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_cap_of("ml_cleaver"), 2)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7179 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag_cap_mult = 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7180 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(pl.mag_cap_of("ml_cleaver") == 4, "C3 系数恢复后配额回 4", pl.mag_cap_of("ml_cleaver"), 4)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7199 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(float(pl._reload_t) > 0.0, "C2 过载已开启（await 前置）", pl._reload_t > 0.0, true)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7201 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `while pl._reload_t > 0.0 and waited < 240:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7204 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(pl.mag() == pl.mag_cap_of("ml_cleaver"), "C2 过载结束自动复位配额（无需额外操作）",` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7205 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.mag(), pl.mag_cap_of("ml_cleaver"))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7209 | 1 | `C1` 整行注释 | `# 🔴 这正是 `_start_reload()` 从"回调里取 cur_weapon()"改成"开始时钉 wid"的原因：` | 注释 | 随所属逻辑同步改写或删 |
| 7215 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(float(pl._reload_t) > 0.0, "C2b 切枪前过载已开启", pl._reload_t > 0.0, true)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7217 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(String(pl.cur_weapon()) == "sp_thorn" and _ml_close(float(pl._reload_t), 0.0),` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7218 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"C2b 过载中切枪：切枪语义优先（_reload_t 归零、当前槽变 thorn）",` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7219 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"%s/%.2f" % [pl.cur_weapon(), pl._reload_t], "sp_thorn/0.00")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7224 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(int(pl.slot_mags["ml_cleaver"]) == pl.mag_cap_of("ml_cleaver"),` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7228 | 1 | `C1` 整行注释 | `# C2c（主理人核验 §八）：过载中**捡武器**。`give_weapon()` 把 `_reload_t` 清成 0 只是"看起来取消了换弹"，` | 注释 | 随所属逻辑同步改写或删 |
| 7229 | 1 | `C1` 整行注释 | `# 它在飞的 `safe_delay` 回调取消不了 ⇒ 旧武器照样被灌满（玩家白得一次复位）。修法＝`_reload_gen` 代数令牌。` | 注释 | 随所属逻辑同步改写或删 |
| 7232 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(int(pl.slot_mags["ml_cleaver"]) == 0 and float(pl._reload_t) > 0.0,` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7234 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"%s/%s" % [pl.slot_mags["ml_cleaver"], pl._reload_t > 0.0], "0/true")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7235 | 1 | `C2` 行尾注释（token 只在注释里） | `pl.give_weapon("sp_thorn")			# 清 _reload_t ＋ 令牌 +1 ⇒ 旧回调必须自己认账失效` | 注释 | 随所属逻辑同步改写或删 |
| 7237 | 1 | `C2` 行尾注释（token 只在注释里） | `while waited5 < 120:				# 远超 reload 0.9s（约 54 帧）：给了旧回调充分的落地机会` | 注释 | 随所属逻辑同步改写或删 |
| 7242 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_ml_assert(int(pl.slot_mags["sp_thorn"]) == pl.mag_cap_for("sp_thorn"),` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7244 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `pl.slot_mags["sp_thorn"], pl.mag_cap_for("sp_thorn"))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7554 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `_sw_assert(float(pl._reload_t) > 0.0, "S5 过载早退确实走进 _start_reload()", pl._reload_t, ">0")` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 7742 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `var s_reload := float(pl._reload_t)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 8219 | 1 | `C2` 行尾注释（token 只在注释里） | `pl.slot_mags.erase(wid)	# ⛔ 把探针装备键留在表里＝下一局 mag() 读到探针余弹` | 注释 | 随所属逻辑同步改写或删 |
| 8220 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `pl._reload_t = s_reload` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 8282 | 1 | `F1` 假阳性·Godot 场景重载 API | `get_tree().reload_current_scene()` | 逻辑(非弹匣) | ⛔ 不动 |

### `game_state.gd` —— 2 行 / 2 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 6 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `signal mag_changed(n: int, cap: int)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 937 | 1 | `C1` 整行注释 | `## 场景树级定时器跨 reload 仍会触发；凡回调触及场景节点的延迟调用一律走此入口，` | 注释 | 随所属逻辑同步改写或删 |

### `hud.gd` —— 1 行 / 1 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 808 | 1 | `E2` HUD 底部提示行把 reload 动作标成「换弹」 | `"%s 换弹" % Assets.action_label("reload"),` | 文案 | 🔴 需裁定：动作显示名是「整备」且唯一消费者是重抽，此处「换弹」是误标 |

### `pickup.gd` —— 1 行 / 1 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 127 | 1 | `D1` SFX 调用 reload 键 | `Game.sfx("reload", 1.4, -6.0)` | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |

### `player.gd` —— 73 行 / 96 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 9 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `signal mag_changed(n: int, cap: int)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 40 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var mag_bonus := 0          # 遗物加长弹匣` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 73 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var mag_cap_mult := 1.0        # 灾祸·弹药荒：弹匣容量系数（0.5，换层恢复）` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 105 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var _reload_t := 0.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 107 | 2 | `C1` 整行注释 | `## 回调只在 `gen == _reload_gen` 时落账，否则认账失效——`_reload_t = 0.0` 清不掉已注册的 safe_delay。` | 注释 | 随所属逻辑同步改写或删 |
| 108 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var _reload_gen := 0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 247 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_changed.emit(mag(), mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 293 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func mag_cap() -> int:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 294 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `return mag_cap_of(cur_weapon())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 297 | 1 | `C1` 整行注释 | `## 配额上限按**指定武器 id** 算（灾祸 `mag_cap_mult` 一并折进去，V-C3 要求近战同样被压）。` | 注释 | 随所属逻辑同步改写或删 |
| 298 | 1 | `C1` 整行注释 | `## 🔴 与下面 `mag_cap_for()` 的区别是有意保留的：那条是捡起时的初始值（不折灾祸系数，` | 注释 | 随所属逻辑同步改写或删 |
| 299 | 1 | `C1` 整行注释 | `##    本批不改它——改了会挪动 reload 触发时机，进而挪动 autopilot 的抽取次数），` | 注释 | 随所属逻辑同步改写或删 |
| 301 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func mag_cap_of(id: String) -> int:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 302 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `return maxi(1, int((int(WeaponsClass.DEFS[id]["mag"]) + mag_bonus) * mag_cap_mult))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 305 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func mag() -> int:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 306 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `return int(slot_mags.get(cur_weapon(), mag_cap()))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 309 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func refresh_mag_cap() -> void:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 310 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[cur_weapon()] = mini(int(slot_mags.get(cur_weapon(), mag_cap())), mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 311 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_changed.emit(mag(), mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 316 | 1 | `C1` 整行注释 | `# 未知 id 会在 mag_cap_for 直接崩，点名并回退` | 注释 | 随所属逻辑同步改写或删 |
| 321 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[id] = mag_cap_for(id)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 325 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[id] = mag_cap_for(id)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 331 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[id] = mag_cap_for(id)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 332 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_reload_t = 0.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 333 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_reload_gen += 1` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 337 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func mag_cap_for(id: String) -> int:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 338 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `return int(WeaponsClass.DEFS[id]["mag"]) + mag_bonus` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 345 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_reload_t = 0.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 347 | 1 | `D1` SFX 调用 reload 键 | `Game.sfx("reload", 1.3, -8.0)` | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |
| 349 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_changed.emit(mag(), mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 380 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `and (_fire_cd > 0.0 or _reload_t > 0.0 or _swap_t > 0.0):` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 539 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `print("[SMOKE-P] hp=%d mag=%d weapon=%s skill=%.1f" % [hp, mag(), cur_weapon(), skill_cd])` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 585 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var target_vel := input_vec * BASE_SPEED * speed_mult * terrain_speed_mult * _boss_slow_mult * _reload_slow()` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 616 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func _reload_slow() -> float:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 617 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `return 0.6 if _reload_t > 0.0 else 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 930 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if want_shoot and _fire_cd <= 0.0 and _reload_t <= 0.0 and _swap_t <= 0.0:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 957 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `var used := int(d["mag"]) - int(slot_mags.get(cur_weapon(), int(d["mag"])))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 972 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if not skill_active() and mag() <= 0:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 973 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_start_reload()` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 976 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[cur_weapon()] = mag() - 1` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 977 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_changed.emit(mag(), mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1015 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if not skill_active() and mag() <= 0:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1016 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_start_reload()` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1026 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if not skill_active() and mag() <= 0:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1028 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_start_reload()` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1053 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[cur_weapon()] = mag() - 1` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1054 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_changed.emit(mag(), mag_cap())` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1138 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if not skill_active() and mag() <= 0:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1139 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_start_reload()` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1316 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `func _start_reload() -> void:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1317 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `if _reload_t > 0.0 or mag() >= mag_cap():` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1321 | 1 | `C1` 整行注释 | `#    ——近战尤其致命：mag 归零＝永远卡在过载，第一次挥击都交不出去。` | 注释 | 随所属逻辑同步改写或删 |
| 1324 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `_reload_gen += 1` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1325 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var gen := _reload_gen` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1326 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_reload_t = float(cur_def()["reload"])` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1327 | 1 | `D1` SFX 调用 reload 键 | `Game.sfx("reload", 1.0, -3.0)` | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |
| 1328 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `Game.safe_delay(_reload_t, self, false, func() -> void:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1329 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if dead or gen != _reload_gen:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1330 | 1 | `C1` 整行注释 | `# 代数令牌：`give_weapon()` 清 `_reload_t` 取消不了已在飞的 safe_delay 回调，` | 注释 | 随所属逻辑同步改写或删 |
| 1333 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `slot_mags[wid] = mag_cap_of(wid)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1334 | 3 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_changed.emit(mag(), mag_cap()))` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1612 | 1 | `C1` 整行注释 | `## mag_cap_mult / frail 削减与还原），非标志位；结束恢复印记存档现场。` | 注释 | 随所属逻辑同步改写或删 |
| 1670 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var mc0: float = mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1672 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_cap_mult = 1.7             # 模拟任意在局倍率` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1674 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `Dev.check(Game.main.diamond_mult == 1.5 and mag_cap_mult == 1.7, "sigil_cov",` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1675 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `"层流程①: 无灾祸 clear 不动倍率 dm=%s mc=%s" % [Game.main.diamond_mult, mag_cap_mult])` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1688 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_cap_mult = mc0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1799 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `mag_cap_mult = 1.0` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 1806 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `Dev.check(max_hp == 6 and is_equal_approx(mag_cap_mult, 1.0) \` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2131 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `var mc0: float = mag_cap_mult` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2147 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `Dev.check(is_equal_approx(gm.diamond_mult, dm0) and is_equal_approx(mag_cap_mult, mc0)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2903 | 2 | `A2` 弹匣派生逻辑 / 探针断言 | `_reload_t = maxf(0.0, _reload_t - delta)` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |
| 2921 | 1 | `A2` 弹匣派生逻辑 / 探针断言 | `if charged and _fire_cd <= 0.0 and _reload_t <= 0.0 and _swap_t <= 0.0:` | 逻辑 | 删（弹匣语义）或随近战裁定保留（架式语义） |

### `relics.gd` —— 4 行 / 5 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 14 | 2 | `G3` 遗物「深膛」定义（含 name/desc 文案） | `{"id": "mag", "name": "深膛", "desc": "所有武器器膛 +4", "icon": "relic_mag"},` | 逻辑+文案 | 🔴 需裁定：改写为蓝条词条或删除 |
| 81 | 1 | `G1` 遗物「深膛」relic mag 生效逻辑 / 贴图键 | `"mag":` | 逻辑 | 🔴 需裁定：改写为蓝条词条或删除 |
| 82 | 1 | `G1` 遗物「深膛」relic mag 生效逻辑 / 贴图键 | `player.mag_bonus += 4` | 逻辑 | 🔴 需裁定：改写为蓝条词条或删除 |
| 83 | 1 | `G1` 遗物「深膛」relic mag 生效逻辑 / 贴图键 | `player.refresh_mag_cap()` | 逻辑 | 🔴 需裁定：改写为蓝条词条或删除 |

### `slug.gd` —— 1 行 / 1 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 699 | 1 | `D1` SFX 调用 reload 键 | `Game.sfx("reload", 0.8, -6.0)` | 逻辑 | 换弹调用删；非换弹调用⛔不动（见阻塞 D） |

### `upgrade_panel.gd` —— 1 行 / 1 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 242 | 1 | `E1` 输入动作 reload 的消费点（升级卡重抽） | `if event.is_action_pressed("reload"):` | 逻辑 | 🔴 需裁定：非换弹用途，删动作会断重抽 |

### `validate.gd` —— 6 行 / 6 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 594 | 1 | `H1` validate 静态门（近战 mag>=1 / reload>0） | `if int(d.get("mag", 0)) < 1:` | 逻辑(断言) | 🔴 需裁定：随近战口径 |
| 595 | 1 | `H1` validate 静态门（近战 mag>=1 / reload>0） | `problems.append("非弹幕 %s 的 mag=%d 须 >=1：配额 0＝永远在过载，第一次挥击就交不出去" % [` | 逻辑(断言) | 🔴 需裁定：随近战口径 |
| 596 | 1 | `H1` validate 静态门（近战 mag>=1 / reload>0） | `String(wid), int(d.get("mag", 0))])` | 逻辑(断言) | 🔴 需裁定：随近战口径 |
| 597 | 1 | `H1` validate 静态门（近战 mag>=1 / reload>0） | `if float(d.get("reload", 0.0)) <= 0.0:` | 逻辑(断言) | 🔴 需裁定：随近战口径 |
| 598 | 1 | `H1` validate 静态门（近战 mag>=1 / reload>0） | `problems.append("非弹幕 %s 的 reload=%f 须 >0：0 复位＝架式配额没有代价，「不能无限连挥」的设计落空" % [` | 逻辑(断言) | 🔴 需裁定：随近战口径 |
| 599 | 1 | `H1` validate 静态门（近战 mag>=1 / reload>0） | `String(wid), float(d.get("reload", 0.0))])` | 逻辑(断言) | 🔴 需裁定：随近战口径 |

### `weapons.gd` —— 31 行 / 62 次

| 行号 | 次数 | 类别 | 原文 | 逻辑/注释 | 处置 |
|---|---|---|---|---|---|
| 13 | 2 | `B0` 近战必填字段表 MELEE_FIELDS | `const MELEE_FIELDS := ["dmg", "interval", "reach", "arc_deg", "mag", "reload"]` | 逻辑 | 🔴 需裁定：mag/reload 是近战架式配额必填项 |
| 35 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 250.0, "mag": 8, "reload": 0.9, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 43 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 225.0, "mag": 4, "reload": 1.1, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 51 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 430.0, "mag": 3, "reload": 1.3, "pierce": 3,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 59 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 180.0, "mag": 3, "reload": 1.4, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 68 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 300.0, "mag": 14, "reload": 1.0, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 77 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 260.0, "mag": 10, "reload": 1.2, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 86 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 180.0, "mag": 3, "reload": 1.4, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 102 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 400.0, "mag": 4, "reload": 1.50, "pierce": 4,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 110 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 300.0, "mag": 6, "reload": 1.20, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 119 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 190.0, "mag": 3, "reload": 1.60, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 127 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 240.0, "mag": 6, "reload": 1.30, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 135 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 320.0, "mag": 10, "reload": 1.00, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 143 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 280.0, "mag": 16, "reload": 1.50, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 151 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 210.0, "mag": 4, "reload": 1.50, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 159 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 300.0, "mag": 2, "reload": 1.70, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 167 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 190.0, "mag": 3, "reload": 1.40, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 176 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 260.0, "mag": 8, "reload": 1.10, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 184 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 360.0, "mag": 4, "reload": 1.60, "pierce": 1,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 192 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 260.0, "mag": 6, "reload": 1.40, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 200 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 180.0, "mag": 8, "reload": 1.20, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 208 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 420.0, "mag": 5, "reload": 1.30, "pierce": 2,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 219 | 2 | `C1` 整行注释 | `# ⚠️ 实稿只钉了 reach/arc_deg/interval/mag/reload 与盾的 dmg，**没钉三把近战的 dmg**：` | 注释 | 随所属逻辑同步改写或删 |
| 226 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"mag": 4, "reload": 0.9,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 233 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"mag": 7, "reload": 0.8,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 240 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"mag": 3, "reload": 1.1,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 247 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"mag": 3, "reload": 1.3,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 256 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 150.0, "mag": 2, "reload": 1.6, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 264 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 210.0, "mag": 6, "reload": 1.2, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 274 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"mag": 4, "reload": 0.95,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |
| 282 | 2 | `A1` 武器表 DEFS 的 mag/reload 字段 | `"speed": 190.0, "mag": 5, "reload": 1.15, "pierce": 0,` | 逻辑(数据) | 🔴 需裁定：弹幕武器删；近战武器属架式配额 |

## 三、🔴 阻塞项（需主理人裁定，编程侧不自行决定）

见随附报告正文 §五。

## 四、🔴 口径差异：实施单 §一 的「186 处」复现不出来

实施单 §一 与裁定 §二 均写「`mag` / `reload` 在 `scripts/` 有 **186 处**命中，分布在 13 个文件」，
并给出逐文件数字。编程侧用三种口径实测，**没有一种得出 186**：

| 口径 | 命令 | 结果 |
|---|---|---|
| ① 实施单逐文件数字（**行数**，`\b`） | `rg -c '\bmag\b\|\breload\b'` | 13 文件 / 94 |
| ② 同一 pattern 的**出现次数** | `rg --count-matches '\bmag\b\|\breload\b'` | 13 文件 / 132 |
| ③ 本清单口径（token 边界，`_` 分隔） | `rg -P --count-matches '(?<![A-Za-z0-9])mag(?![A-Za-z0-9])\|(?<![A-Za-z0-9])reload(?![A-Za-z0-9])'` | 13 文件 / 344 |

**关键结论（推论，单独列，不与实测混写）**：

- 口径①**逐文件数字与实施单完全一致**（13 个文件、每个文件的数字都对得上），
  但这 13 个数字**加起来是 94，不是 186**。
- 口径②（同一 pattern 按出现次数）= 132，也 ≠ 186。
- 口径③（本清单）= 344。
- 也就是说：**「186」这个总数在三种口径下都复现不出来**；
  能复现的只有逐文件那一列，而那一列的和是 94。
- ⚠️ 更要紧的是：口径①用的 `\b` 把 `_` 当词字符，
  于是 `mag_cap_mult` / `_reload_t` / `mag_bonus` / `_reload_gen` / `refresh_mag_cap`
  **全部漏检**——口径①只覆盖 94 行，口径③是 243 行，**漏掉约 2/3 的功能性命中**。
  实施单 §一 提醒「`mag` 是 `damage` / `image` / `mag_cap` 的子串」是对的，
  但 `\b` 走了另一个方向的漏检（漏掉下划线连接的派生标识符）。
- 🔴 因此 **V-10 / A-08「功能性命中 = 0」的口径必须先钉死**是按 ①② 还是 ③ 判，
  否则这条断言的分子分母没有定义。

### 口径③ 的假阳性说明

- `magma` / `magnet` / `magnetic` / `magnet_radius`：token 边界要求后面不是字母，
  故 **0 命中**（`F2` 类实测 0 行）。
- `reload_current_scene`（Godot 场景重载 API）：**3 处**，token 边界会命中，
  归 `F1` 类、⛔ 不动。**A-08 若按口径③判「=0」则永远不可能为 0**，须排除这 3 处。

## 五、中文弹匣连带面（`mag`/`reload` token 之外，实施单 §一 的 grep 扫不到）

弹匣退役的连带面**不止 `mag`/`reload` 两个标识符**。以下中文串同样属弹匣语义，
实施单 §一 的 grep 完全扫不到，须一并纳入范围：

| 词 | 出现次数 | 性质 |
|---|---|---|
| `过载` | 44 | 🔴 **不可一刀切**：至少两种非弹匣语义——①近战架式配额耗尽的「过载」（`_start_reload` / `_reload_t` / `_reload_slow`）②`assets.gd` 技能显示名「技能·过载」。必须分开处置。 |
| `弹匣` | 15 | 弹匣文案/注释，随退役清理 |
| `弹药荒` | 14 | 灾祸显示名，随 裁-112 改「灵光枯竭」 |
| `换弹` | 5 | 换弹文案，V-11/V-12 要求消失 |
| `整备` | 2 | 🔴 是 `reload` 输入动作的**显示名**，但该动作唯一消费者是升级卡重抽（见阻塞 E） |
| `器膛` | 2 | ✅ **裁-183 已从 V-10 判据⑤ 归零名单排除**——`器膛` 是 裁-148 定的**显示名**（遗物「深膛」`relics.gd:14`、Boss 文案 `data.gd:621`），不是退役对象；当初 裁-146⑤ 写名单时 裁-148 还没定名，两条裁定没对账（主理人认账） |

合计 **82 处**，分布：`assets.gd`、`data.gd`、`game_main.gd`、`hud.gd`、`player.gd`、`relics.gd`、`validate.gd`

⚠️ 其中 `过载` 44 处是最大项，且**混着近战架式配额与技能名两种非弹匣语义**，
   ⛔ 不能按「弹匣退役」整体清扫。

