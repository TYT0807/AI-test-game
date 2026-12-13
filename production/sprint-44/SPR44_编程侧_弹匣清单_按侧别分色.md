# SPR44 切片一 · 弹匣清单 · 按侧别分色（裁-141 / 裁-146 / 裁-148）

出单：编程侧　　日期：2026-12-05　　批次：S44
依据：`SPR44_裁定_裁141至150_切片一阻塞项.md` §十一-1
生成器：`production/sprint-44/tools/spr44_mag_recolor.py`（只读，可重跑）

## 〇、侧别汇总

| 侧别 | 行数 | 出现次数 | 处置 |
|---|---|---|---|
| **弹幕侧** | 33 | 60 | 删（弹匣退役） |
| **近战侧** | 83 | 116 | ✅ 保留（⛔ 裁-141：一行不许动） |
| **共用** | 45 | 61 | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| **灾祸侧** | 54 | 73 | 随 裁-112 改绑 / 裁-148 删除 |
| **遗物侧** | 8 | 9 | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| **非弹匣** | 17 | 20 | ⛔ 不动 |
| **❓需裁定** | 3 | 5 | 🔴 裁定互相冲突，等主理人裁 |
| **合计** | **243** | **344** | |

⚠️ `❓需裁定` 一栏**不许留空**：凡未映射的行一律落这里，⛔ 不猜。

## 一、🔴 裁定之间的四处硬冲突（本清单无法自洽，须先裁）

### 冲突 1　裁-141 保 `mag_cap_of()` ⟷ 裁-148 删 `mag_cap_mult`

裁-141：`mag_cap_of()` **保留但收窄为近战专用**。
裁-148：`mag_cap_mult` **删除**。

但 `player.gd:301-302` 实读：

```gdscript
func mag_cap_of(id: String) -> int:
	return maxi(1, int((int(WeaponsClass.DEFS[id]["mag"]) + mag_bonus) * mag_cap_mult))
```

🔴 `mag_cap_of()` **逐字读 `mag_cap_mult`**。删掉该字段，`mag_cap_of()` 无法编译/运行，
而它正是 裁-141 要保留的函数。**两条裁定不能同时成立。**

### 冲突 2　裁-141 保 `give_weapon()`/`mag_cap_for()` ⟷ 裁-146② 删 24 把弹幕 DEFS 的 `mag`

裁-146②：24 把弹幕武器的 DEFS **无** `mag`/`reload` 字段。

但 `player.gd:337-338` 实读：

```gdscript
func mag_cap_for(id: String) -> int:
	return int(WeaponsClass.DEFS[id]["mag"]) + mag_bonus
```

而 `give_weapon()`（`player.gd:314-334`）对**任何**武器都无条件调它：
`slot_mags[id] = mag_cap_for(id)`（`:321` / `:325` / `:331` 三处）。
`player.gd:316` 的注释自己写着「未知 id 会在 mag_cap_for 直接崩」。

🔴 24 把弹幕 DEFS 一旦删掉 `mag`，**捡起任何一把弹幕武器都会 KeyError 崩**。
裁-146② 与 裁-141 的「保留 `give_weapon` / `mag_cap_for`」不能同时成立。

**冲突 2 的已知受害行（不止 `give_weapon`）**：

| 位置 | 原文 | 后果 |
|---|---|---|
| `player.gd:321/325/331` | `slot_mags[id] = mag_cap_for(id)` | 捡任何弹幕武器即崩 |
| `game_main.gd:1495` | `pl.slot_mags["liechi"] = pl.mag_cap_for("liechi")` | `_smoke_trace_rank_probe` 崩 |
| `game_main.gd:4196` | `player.slot_mags["liechi"] = player.mag_cap_for("liechi")` | `_apply_sigil_contract` 崩 |

⚠️ 这两处 `liechi`（裂髓杵）是**弹幕**武器，探针却直接给它灌配额——
说明「弹幕侧不再读弹匣」这件事**不只是删 `_fire()` 里的判定**，探针与印记契约也要一起改。

### 冲突 3　裁-141 ⛔ 不许动 C3 ⟷ 裁-148 删 `mag_cap_mult`

裁-141：⛔ 不许动近战探针 C1/C2/C2b/C2c/**C3**/S5。

但 C3（`game_main.gd:7176-7180`）实读：

```gdscript
pl.mag_cap_mult = 0.5
_ml_assert(pl.mag_cap_of("ml_cleaver") == 2, "C3 scarce_ammo 下阔刃配额 floor(4×0.5)",
	pl.mag_cap_of("ml_cleaver"), 2)
pl.mag_cap_mult = 1.0
```

🔴 C3 **逐字读写 `mag_cap_mult`**，且断言名就叫「C3 scarce_ammo 下阔刃配额」。
裁-148 删该字段 ⇒ C3 必断 ⇒ 与 裁-141 的「⛔ 不许动 C3」直接冲突。

### 冲突 4　裁-148 的「会断两处断言」严重少算

裁-148 写：删 `mag_cap_mult`「会断两处断言，须同步改：`game_main.gd:2626`、`:3052`」。

实测 `mag_cap_mult` 全仓分布：

| 文件 | 出现次数 |
|---|---|
| `game_main.gd` | **51** |
| `player.gd` | **13** |
| `data.gd` | **1** |
| **合计** | **65** |

🔴 不是 2 处，是 **65 处**（其中 `game_main.gd` 43 行）。
另 `_calamity_ammo_mult_applied` 另有 **10** 处、`scarce_ammo` **45** 处（`game_main.gd` 44 + `player.gd` 1），
都不在裁-148 的「两处」里。**改绑灾祸的连带面被大幅低估。**

## 二、逐行分色明细


### `assets.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 16 | 2 | **非弹匣** | `<顶层>` | 逻辑 | `"reload": preload("res://resources/audio/sfx_reload.wav"),` | ⛔ 不动 |
| 27 | 1 | **非弹匣** | `<顶层>` | 逻辑 | `"boss_skill": preload("res://resources/audio/sfx_reload.wav"),` | ⛔ 不动 |
| 31 | 1 | **非弹匣** | `<顶层>` | 注释 | `# [S41-R99-S] melee_sw/melee_hit/melee_heavy＝别名复用既有 wav（音频导演先例），播放只经 Game.sfx(name, fx_rng 抖程, vol)；空挥路径零音效（mag()<=0 分支不播）；引用先于注册＝静默失败隐患族，V-C3 闸＝三键在 Assets.SFX.keys() 现读集合内。` | ⛔ 不动 |
| 113 | 1 | **遗物侧** | `<顶层>` | 逻辑 | `"relic_mag", "relic_eye", "relic_radar", "relic_drone", "relic_heart",` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| 367 | 1 | **非弹匣** | `_add_anim` | 逻辑 | `"reload": {"name": "整备", "keys": [KEY_R], "mouse": [], "kb": true, "mb": true},` | ⛔ 不动 |

### `bomb.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 34 | 1 | **非弹匣** | `defuse` | 逻辑 | `Game.sfx("reload", 0.65, -10.0)` | ⛔ 不动 |

### `data.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 593 | 1 | **灾祸侧** | `<顶层>` | 注释 | `## 禁用 diamond_mult/mag_cap_mult/calamity_speed_mult 等全局倍率载体` | 随 裁-112 改绑 / 裁-148 删除 |
| 689 | 1 | **遗物侧** | `<顶层>` | 逻辑 | `"relics/mag": "深膛。少整备一回，多活一秒。",` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |

### `game_main.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 179 | 1 | **灾祸侧** | `<顶层>` | 逻辑 | `var _calamity_saved_mag_cap_mult := 1.0` | 随 裁-112 改绑 / 裁-148 删除 |
| 1495 | 1 | **弹幕侧** | `_smoke_trace_rank_probe` | 逻辑 | `pl.slot_mags["liechi"] = pl.mag_cap_for("liechi")` | 删（弹匣退役） |
| 2031 | 2 | **灾祸侧** | `_apply_calamity` | 逻辑 | `_calamity_saved_mag_cap_mult = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2062 | 1 | **灾祸侧** | `_apply_calamity` | 逻辑 | `player.mag_cap_mult = 0.7` | 随 裁-112 改绑 / 裁-148 删除 |
| 2064 | 1 | **灾祸侧** | `_apply_calamity` | 逻辑 | `player.mag_cap_mult = 0.65` | 随 裁-112 改绑 / 裁-148 删除 |
| 2066 | 1 | **灾祸侧** | `_apply_calamity` | 逻辑 | `player.mag_cap_mult = 0.5` | 随 裁-112 改绑 / 裁-148 删除 |
| 2068 | 1 | **灾祸侧** | `_apply_calamity` | 逻辑 | `_calamity_ammo_mult_applied = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2069 | 3 | **灾祸侧** | `_apply_calamity` | 逻辑 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 随 裁-112 改绑 / 裁-148 删除 |
| 2085 | 2 | **灾祸侧** | `_clear_calamity_effects` | 逻辑 | `player.mag_cap_mult = _calamity_saved_mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2086 | 3 | **灾祸侧** | `_clear_calamity_effects` | 逻辑 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 随 裁-112 改绑 / 裁-148 删除 |
| 2096 | 1 | **灾祸侧** | `_clear_calamity_effects` | 逻辑 | `_calamity_saved_mag_cap_mult = 1.0` | 随 裁-112 改绑 / 裁-148 删除 |
| 2156 | 1 | **灾祸侧** | `_ct_reset_channels` | 逻辑 | `player.mag_cap_mult = 1.0` | 随 裁-112 改绑 / 裁-148 删除 |
| 2165 | 1 | **灾祸侧** | `_ct_channel` | 逻辑 | `"scarce_ammo": return player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2246 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var save_mc: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2327 | 3 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 1.0), "④换层时序 ammo: mag_cap 还原", player.mag_cap_mult, 1.0)` | 随 裁-112 改绑 / 裁-148 删除 |
| 2379 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var idem_am: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2385 | 2 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(is_equal_approx(player.mag_cap_mult, idem_am), "④幂等 ammo: 清后再施加同值", player.mag_cap_mult, idem_am)` | 随 裁-112 改绑 / 裁-148 删除 |
| 2456 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `player.mag_cap_mult = 1.7` | 随 裁-112 改绑 / 裁-148 删除 |
| 2459 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(is_equal_approx(diamond_mult, 1.5) and is_equal_approx(player.mag_cap_mult, 1.7),` | 随 裁-112 改绑 / 裁-148 删除 |
| 2460 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `"⑤2 空灾祸 clear 不碰倍率", "%s/%s" % [diamond_mult, player.mag_cap_mult], "1.5/1.7")` | 随 裁-112 改绑 / 裁-148 删除 |
| 2467 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var v_magma: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2474 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var v_ice: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2626 | 4 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(n8 == "弹药荒（弹匣 -30%）" and is_equal_approx(player.mag_cap_mult, 0.7), "⑦ammo 实值", "%s mag=%s" % [n8, player.mag_cap_mult], "-30% mag=0.7")` | 随 裁-112 改绑 / 裁-148 删除 |
| 2648 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var ammo_apply: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2651 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var ammo_t1: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2654 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var ammo_t2: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2662 | 2 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 0.3), "③B f5×ammo 段3 下限钳制", player.mag_cap_mult, 0.3)` | 随 裁-112 改绑 / 裁-148 删除 |
| 2666 | 2 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 1.0), "③B f5×ammo 段4 换层还原=saved", player.mag_cap_mult, 1.0)` | 随 裁-112 改绑 / 裁-148 删除 |
| 2671 | 2 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(is_equal_approx(player.mag_cap_mult, 0.5), "③B f5×ammo 段5 再施加=初值", player.mag_cap_mult, 0.5)` | 随 裁-112 改绑 / 裁-148 删除 |
| 2888 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `var g_mc0: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2899 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_ct_assert(player.max_hp == g_hp0 and is_equal_approx(player.mag_cap_mult, g_mc0) and is_equal_approx(diamond_mult, g_dm0) and is_equal_approx(Game.calamity_speed_mult, g_cs0),` | 随 裁-112 改绑 / 裁-148 删除 |
| 2901 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `"(hp=%s, mc=%s, dm=%s, cs=%s)" % [player.max_hp, player.mag_cap_mult, diamond_mult, Game.calamity_speed_mult],` | 随 裁-112 改绑 / 裁-148 删除 |
| 2959 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `player.mag_cap_mult = save_mc` | 随 裁-112 改绑 / 裁-148 删除 |
| 2968 | 1 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `_calamity_saved_mag_cap_mult = 1.0` | 随 裁-112 改绑 / 裁-148 删除 |
| 2970 | 3 | **灾祸侧** | `_smoke_cal_theme_probe` | 逻辑 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 随 裁-112 改绑 / 裁-148 删除 |
| 2984 | 1 | **灾祸侧** | `_smoke_cal_theme_s31_probe` | 逻辑 | `var sv_mc: float = player.mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 3025 | 1 | **灾祸侧** | `_smoke_cal_theme_s31_probe` | 逻辑 | `player.mag_cap_mult = 0.9` | 随 裁-112 改绑 / 裁-148 删除 |
| 3047 | 1 | **灾祸侧** | `_smoke_cal_theme_s31_probe` | 逻辑 | `"A2t ammo 真实 tick 至0.3 仍报-50%", "name=%s \| sign=%s \| mc=%s" % [a2tn, a2ts, str(player.mag_cap_mult)], "含-50% 不含-70%")` | 随 裁-112 改绑 / 裁-148 删除 |
| 3111 | 1 | **灾祸侧** | `_smoke_cal_theme_s31_probe` | 逻辑 | `player.mag_cap_mult = sv_mc` | 随 裁-112 改绑 / 裁-148 删除 |
| 4043 | 1 | **近战侧** | `_meta_apply_test` | 注释 | `# 守恒：count 取 mag-1，⛔ 让整弹打完踩进过载分支（那是 V-C1 的口径，见 _melee_probe_swing ③）` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 4044 | 1 | **近战侧** | `_meta_apply_test` | 逻辑 | `var cnt := maxi(1, int(d.get("mag", 1)) - 1)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 4057 | 1 | **近战侧** | `_meta_apply_test` | 逻辑 | `print("[SMOKE-META-EXTRA] melee-swing id=%s kind=%s count=%d swings=%d draws=%d mag_left=%d state_ok=%s" % [` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 4059 | 1 | **近战侧** | `_meta_apply_test` | 逻辑 | `int(r.get("mag_left", -1)), str(r.get("state_ok", false))])` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 4196 | 1 | **弹幕侧** | `_apply_sigil_contract` | 逻辑 | `player.slot_mags["liechi"] = player.mag_cap_for("liechi")` | 删（弹匣退役） |
| 4246 | 1 | **灾祸侧** | `_theme_damage_tick` | 逻辑 | `var mc_new := maxf(0.3, snappedf(player.mag_cap_mult - 0.1, 0.001))` | 随 裁-112 改绑 / 裁-148 删除 |
| 4247 | 1 | **灾祸侧** | `_theme_damage_tick` | 逻辑 | `if not is_equal_approx(mc_new, player.mag_cap_mult):` | 随 裁-112 改绑 / 裁-148 删除 |
| 4248 | 1 | **灾祸侧** | `_theme_damage_tick` | 逻辑 | `player.mag_cap_mult = mc_new` | 随 裁-112 改绑 / 裁-148 删除 |
| 4249 | 3 | **灾祸侧** | `_theme_damage_tick` | 逻辑 | `player.mag_changed.emit(player.mag(), player.mag_cap())` | 随 裁-112 改绑 / 裁-148 删除 |
| 5567 | 1 | **非弹匣** | `_burn_incense` | 逻辑 | `Game.sfx("reload", 0.85, -4.0)` | ⛔ 不动 |
| 6493 | 1 | **非弹匣** | `to_main_menu` | 逻辑 | `get_tree().reload_current_scene()` | ⛔ 不动 |
| 6510 | 1 | **非弹匣** | `_on_player_died` | 逻辑 | `Game.safe_delay(1.0, self, false, func() -> void: Game.reset(); get_tree().reload_current_scene())` | ⛔ 不动 |
| 6567 | 1 | **遗物侧** | `_smoke_rngcount_probe` | 注释 | `#    full 档按最坏值压上近战可能读到的三个解锁位（crit_chance / crit_boom / mag_bonus）。` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| 6586 | 1 | **近战侧** | `_melee_tier_probe` | 逻辑 | `var s_bonus := int(pl.mag_bonus)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6590 | 1 | **近战侧** | `_melee_tier_probe` | 逻辑 | `pl.mag_bonus = 3` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6594 | 1 | **近战侧** | `_melee_tier_probe` | 逻辑 | `pl.mag_bonus = s_bonus` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6606 | 1 | **近战侧** | `_melee_tier_probe` | 注释 | `##    ③弹匣给 count+1：⛔ 让循环里出现 `_start_reload()` 那条零抽取分支（V-C1 的口径），` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6621 | 2 | **近战侧** | `_melee_probe_swing` | 逻辑 | `var s_reload := float(pl._reload_t)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6635 | 1 | **近战侧** | `_melee_probe_swing` | 逻辑 | `pl._reload_t = 0.0` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6643 | 1 | **近战侧** | `_melee_probe_swing` | 逻辑 | `var mag_left := int(pl.slot_mags.get(id, -1))` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6655 | 1 | **近战侧** | `_melee_probe_swing` | 注释 | `# give_weapon 写进来的探针键：⛔ 留在表里＝下一局 mag() 读到上一把探针的余弹` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6657 | 2 | **近战侧** | `_melee_probe_swing` | 逻辑 | `pl._reload_t = s_reload` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6665 | 3 | **近战侧** | `_melee_probe_swing` | 逻辑 | `pl.mag_changed.emit(pl.mag(), pl.mag_cap())` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6667 | 2 | **近战侧** | `_melee_probe_swing` | 逻辑 | `"state_ok": state_ok, "mag_left": mag_left, "enemies": n_before}` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6688 | 2 | **近战侧** | `_melee_probe_swing` | 注释 | `# V-A3 基准值（口径表逐字）：[dmg, reach, arc_deg, interval, mag, reload]` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6747 | 1 | **近战侧** | `_ml_place_at` | 注释 | `## 装备：直接写三样（slots / slot / slot_mags）。⛔ 用 give_weapon——它会把 `_reload_t` 归零、` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6749 | 1 | **近战侧** | `_ml_equip` | 逻辑 | `func _ml_equip(id: String, mag_left: int) -> void:` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6757 | 1 | **近战侧** | `_ml_equip` | 逻辑 | `pl.slot_mags[id] = mag_left` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6758 | 1 | **近战侧** | `_ml_equip` | 逻辑 | `pl._reload_t = 0.0` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6762 | 2 | **近战侧** | `_ml_equip` | 注释 | `# 🔴 三个「会改基准值的基准值」在这里钉死：`mag_cap_of` 折 `mag_bonus`（V-C3 的 floor(4×0.5)=2` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6765 | 1 | **近战侧** | `_ml_equip` | 逻辑 | `pl.mag_bonus = 0` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6766 | 1 | **近战侧** | `_ml_equip` | 逻辑 | `pl.mag_cap_mult = 1.0` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6785 | 2 | **近战侧** | `_ml_stats` | 逻辑 | `"cap_mult": float(pl.mag_cap_mult), "mbonus": int(pl.mag_bonus),` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6802 | 1 | **近战侧** | `_ml_restore_stats` | 逻辑 | `pl.mag_cap_mult = float(s["cap_mult"])` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6803 | 1 | **近战侧** | `_ml_restore_stats` | 逻辑 | `pl.mag_bonus = int(s["mbonus"])` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6810 | 1 | **近战侧** | `_ml_shot` | 逻辑 | `func _ml_shot(id: String, spots: Array, face := "right", variant := "goblin", mag_left := 99,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6817 | 1 | **近战侧** | `_ml_shot` | 逻辑 | `_ml_equip(id, mag_left)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6887 | 1 | **近战侧** | `_ml_relic_state` | 注释 | `##    ⚠️ 本函数会 await，只能在异步段调；`_ml_equip` 已把 `crit_boom/skill/mag` 钉死 ⇒ 挥击不会` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6936 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `float(d["interval"]), float(d["mag"]), float(d["reload"])]` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 6945 | 2 | **近战侧** | `_smoke_melee_probe` | 注释 | `# 它只由静态门 `_check_weapon_kinds()` 守形式不变量（reach>0／arc_deg∈(0,180]／interval>0／mag≥1／reload>0／无规格外字段）。` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7076 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `# E5＋E1 的 200 次输入（含过载期无效输入）：mag=4 ⇒ 4 次有效 + 196 次无效` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7088 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `for i in 4:  # 🔴 次数由探针自钉（= 上面的 mag 配额 4，与 #47 的 expect 同源）；⛔ 取 d_sw2＝拿实现的自报数当独立复算，刀9 那种"连挥击计数一起不涨"的实现会让神谕退化成同源自比较（实测漏抓）` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7165 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `var reload_seen := float(pl._reload_t)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7166 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(_ml_close(reload_seen, 0.9), "C1 第 4 发打完进入 0.9s 过载", pl._reload_t, 0.9)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7169 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `var mag_after := int(pl.mag())` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7170 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `var t_after := float(pl._reload_t)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7172 | 4 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(int(pl.mag()) == mag_after, "C1 过载期间再输入仍无效（配额不动）", pl.mag(), mag_after)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7173 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(_ml_close(float(pl._reload_t), t_after), "C1 过载期间再输入不许重置计时", pl._reload_t, t_after)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7176 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `pl.mag_cap_mult = 0.5` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7177 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(pl.mag_cap_of("ml_cleaver") == 2, "C3 scarce_ammo 下阔刃配额 floor(4×0.5)",` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7178 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `pl.mag_cap_of("ml_cleaver"), 2)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7179 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `pl.mag_cap_mult = 1.0` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7180 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(pl.mag_cap_of("ml_cleaver") == 4, "C3 系数恢复后配额回 4", pl.mag_cap_of("ml_cleaver"), 4)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7199 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(float(pl._reload_t) > 0.0, "C2 过载已开启（await 前置）", pl._reload_t > 0.0, true)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7201 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `while pl._reload_t > 0.0 and waited < 240:` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7204 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(pl.mag() == pl.mag_cap_of("ml_cleaver"), "C2 过载结束自动复位配额（无需额外操作）",` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7205 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `pl.mag(), pl.mag_cap_of("ml_cleaver"))` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7209 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `# 🔴 这正是 `_start_reload()` 从"回调里取 cur_weapon()"改成"开始时钉 wid"的原因：` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7215 | 2 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(float(pl._reload_t) > 0.0, "C2b 切枪前过载已开启", pl._reload_t > 0.0, true)` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7217 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(String(pl.cur_weapon()) == "sp_thorn" and _ml_close(float(pl._reload_t), 0.0),` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7218 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `"C2b 过载中切枪：切枪语义优先（_reload_t 归零、当前槽变 thorn）",` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7219 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `"%s/%.2f" % [pl.cur_weapon(), pl._reload_t], "sp_thorn/0.00")` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7224 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(int(pl.slot_mags["ml_cleaver"]) == pl.mag_cap_of("ml_cleaver"),` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7228 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `# C2c（主理人核验 §八）：过载中**捡武器**。`give_weapon()` 把 `_reload_t` 清成 0 只是"看起来取消了换弹"，` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7229 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `# 它在飞的 `safe_delay` 回调取消不了 ⇒ 旧武器照样被灌满（玩家白得一次复位）。修法＝`_reload_gen` 代数令牌。` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7232 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(int(pl.slot_mags["ml_cleaver"]) == 0 and float(pl._reload_t) > 0.0,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7234 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `"%s/%s" % [pl.slot_mags["ml_cleaver"], pl._reload_t > 0.0], "0/true")` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7235 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `pl.give_weapon("sp_thorn")			# 清 _reload_t ＋ 令牌 +1 ⇒ 旧回调必须自己认账失效` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7237 | 1 | **近战侧** | `_smoke_melee_probe` | 注释 | `while waited5 < 120:				# 远超 reload 0.9s（约 54 帧）：给了旧回调充分的落地机会` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7242 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `_ml_assert(int(pl.slot_mags["sp_thorn"]) == pl.mag_cap_for("sp_thorn"),` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7244 | 1 | **近战侧** | `_smoke_melee_probe` | 逻辑 | `pl.slot_mags["sp_thorn"], pl.mag_cap_for("sp_thorn"))` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7554 | 3 | **近战侧** | `_smoke_sweep_probe` | 逻辑 | `_sw_assert(float(pl._reload_t) > 0.0, "S5 过载早退确实走进 _start_reload()", pl._reload_t, ">0")` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 7742 | 2 | **❓需裁定** | `_smoke_parry_probe` | 逻辑 | `var s_reload := float(pl._reload_t)` | 🔴 裁定互相冲突，等主理人裁 |
| 8219 | 1 | **❓需裁定** | `_smoke_parry_probe` | 注释 | `pl.slot_mags.erase(wid)	# ⛔ 把探针装备键留在表里＝下一局 mag() 读到探针余弹` | 🔴 裁定互相冲突，等主理人裁 |
| 8220 | 2 | **❓需裁定** | `_smoke_parry_probe` | 逻辑 | `pl._reload_t = s_reload` | 🔴 裁定互相冲突，等主理人裁 |
| 8282 | 1 | **非弹匣** | `restart` | 逻辑 | `get_tree().reload_current_scene()` | ⛔ 不动 |

### `game_state.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 6 | 1 | **共用** | `<顶层>` | 逻辑 | `signal mag_changed(n: int, cap: int)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 937 | 1 | **非弹匣** | `main_ok` | 注释 | `## 场景树级定时器跨 reload 仍会触发；凡回调触及场景节点的延迟调用一律走此入口，` | ⛔ 不动 |

### `hud.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 808 | 1 | **非弹匣** | `_build_hint_text` | 逻辑 | `"%s 换弹" % Assets.action_label("reload"),` | ⛔ 不动 |

### `pickup.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 127 | 1 | **非弹匣** | `_apply` | 逻辑 | `Game.sfx("reload", 1.4, -6.0)` | ⛔ 不动 |

### `player.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 9 | 1 | **共用** | `<顶层>` | 逻辑 | `signal mag_changed(n: int, cap: int)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 40 | 1 | **遗物侧** | `<顶层>` | 逻辑 | `var mag_bonus := 0          # 遗物加长弹匣` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| 73 | 1 | **灾祸侧** | `<顶层>` | 逻辑 | `var mag_cap_mult := 1.0        # 灾祸·弹药荒：弹匣容量系数（0.5，换层恢复）` | 随 裁-112 改绑 / 裁-148 删除 |
| 105 | 1 | **共用** | `<顶层>` | 逻辑 | `var _reload_t := 0.0` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 107 | 2 | **共用** | `<顶层>` | 注释 | `## 回调只在 `gen == _reload_gen` 时落账，否则认账失效——`_reload_t = 0.0` 清不掉已注册的 safe_delay。` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 108 | 1 | **近战侧** | `<顶层>` | 逻辑 | `var _reload_gen := 0` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 247 | 3 | **共用** | `_ready` | 逻辑 | `mag_changed.emit(mag(), mag_cap())` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 293 | 1 | **共用** | `mag_cap` | 逻辑 | `func mag_cap() -> int:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 294 | 1 | **共用** | `mag_cap` | 逻辑 | `return mag_cap_of(cur_weapon())` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 297 | 1 | **共用** | `mag_cap` | 注释 | `## 配额上限按**指定武器 id** 算（灾祸 `mag_cap_mult` 一并折进去，V-C3 要求近战同样被压）。` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 298 | 1 | **共用** | `mag_cap` | 注释 | `## 🔴 与下面 `mag_cap_for()` 的区别是有意保留的：那条是捡起时的初始值（不折灾祸系数，` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 299 | 1 | **共用** | `mag_cap` | 注释 | `##    本批不改它——改了会挪动 reload 触发时机，进而挪动 autopilot 的抽取次数），` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 301 | 1 | **共用** | `mag_cap_of` | 逻辑 | `func mag_cap_of(id: String) -> int:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 302 | 3 | **共用** | `mag_cap_of` | 逻辑 | `return maxi(1, int((int(WeaponsClass.DEFS[id]["mag"]) + mag_bonus) * mag_cap_mult))` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 305 | 1 | **共用** | `mag` | 逻辑 | `func mag() -> int:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 306 | 1 | **共用** | `mag` | 逻辑 | `return int(slot_mags.get(cur_weapon(), mag_cap()))` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 309 | 1 | **共用** | `refresh_mag_cap` | 逻辑 | `func refresh_mag_cap() -> void:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 310 | 2 | **共用** | `refresh_mag_cap` | 逻辑 | `slot_mags[cur_weapon()] = mini(int(slot_mags.get(cur_weapon(), mag_cap())), mag_cap())` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 311 | 3 | **共用** | `refresh_mag_cap` | 逻辑 | `mag_changed.emit(mag(), mag_cap())` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 316 | 1 | **共用** | `give_weapon` | 注释 | `# 未知 id 会在 mag_cap_for 直接崩，点名并回退` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 321 | 1 | **共用** | `give_weapon` | 逻辑 | `slot_mags[id] = mag_cap_for(id)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 325 | 1 | **共用** | `give_weapon` | 逻辑 | `slot_mags[id] = mag_cap_for(id)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 331 | 1 | **共用** | `give_weapon` | 逻辑 | `slot_mags[id] = mag_cap_for(id)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 332 | 1 | **共用** | `give_weapon` | 逻辑 | `_reload_t = 0.0` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 333 | 1 | **共用** | `give_weapon` | 逻辑 | `_reload_gen += 1` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 337 | 1 | **共用** | `mag_cap_for` | 逻辑 | `func mag_cap_for(id: String) -> int:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 338 | 2 | **共用** | `mag_cap_for` | 逻辑 | `return int(WeaponsClass.DEFS[id]["mag"]) + mag_bonus` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 345 | 1 | **非弹匣** | `swap_weapon` | 逻辑 | `_reload_t = 0.0` | ⛔ 不动 |
| 347 | 1 | **非弹匣** | `swap_weapon` | 逻辑 | `Game.sfx("reload", 1.3, -8.0)` | ⛔ 不动 |
| 349 | 3 | **非弹匣** | `swap_weapon` | 逻辑 | `mag_changed.emit(mag(), mag_cap())` | ⛔ 不动 |
| 380 | 1 | **共用** | `_consume_r106_input_buffer` | 逻辑 | `and (_fire_cd > 0.0 or _reload_t > 0.0 or _swap_t > 0.0):` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 539 | 2 | **共用** | `_physics_process` | 逻辑 | `print("[SMOKE-P] hp=%d mag=%d weapon=%s skill=%.1f" % [hp, mag(), cur_weapon(), skill_cd])` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 585 | 1 | **共用** | `_physics_process` | 逻辑 | `var target_vel := input_vec * BASE_SPEED * speed_mult * terrain_speed_mult * _boss_slow_mult * _reload_slow()` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 616 | 1 | **共用** | `_reload_slow` | 逻辑 | `func _reload_slow() -> float:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 617 | 1 | **共用** | `_reload_slow` | 逻辑 | `return 0.6 if _reload_t > 0.0 else 1.0` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 930 | 1 | **共用** | `_update_aim_and_fire` | 逻辑 | `if want_shoot and _fire_cd <= 0.0 and _reload_t <= 0.0 and _swap_t <= 0.0:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 957 | 2 | **弹幕侧** | `_phase_boom_check` | 逻辑 | `var used := int(d["mag"]) - int(slot_mags.get(cur_weapon(), int(d["mag"])))` | 删（弹匣退役） |
| 972 | 1 | **弹幕侧** | `_fire` | 逻辑 | `if not skill_active() and mag() <= 0:` | 删（弹匣退役） |
| 973 | 1 | **弹幕侧** | `_fire` | 逻辑 | `_start_reload()` | 删（弹匣退役） |
| 976 | 1 | **弹幕侧** | `_fire` | 逻辑 | `slot_mags[cur_weapon()] = mag() - 1` | 删（弹匣退役） |
| 977 | 3 | **弹幕侧** | `_fire` | 逻辑 | `mag_changed.emit(mag(), mag_cap())` | 删（弹匣退役） |
| 1015 | 1 | **弹幕侧** | `_fire` | 逻辑 | `if not skill_active() and mag() <= 0:` | 删（弹匣退役） |
| 1016 | 1 | **弹幕侧** | `_fire` | 逻辑 | `_start_reload()` | 删（弹匣退役） |
| 1026 | 1 | **近战侧** | `_swing` | 逻辑 | `if not skill_active() and mag() <= 0:` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 1028 | 1 | **近战侧** | `_swing` | 逻辑 | `_start_reload()` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 1053 | 1 | **近战侧** | `_swing` | 逻辑 | `slot_mags[cur_weapon()] = mag() - 1` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 1054 | 3 | **近战侧** | `_swing` | 逻辑 | `mag_changed.emit(mag(), mag_cap())` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 1138 | 1 | **近战侧** | `_swing` | 逻辑 | `if not skill_active() and mag() <= 0:` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 1139 | 1 | **近战侧** | `_swing` | 逻辑 | `_start_reload()` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 1316 | 1 | **共用** | `_start_reload` | 逻辑 | `func _start_reload() -> void:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1317 | 3 | **共用** | `_start_reload` | 逻辑 | `if _reload_t > 0.0 or mag() >= mag_cap():` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1321 | 1 | **共用** | `_start_reload` | 注释 | `#    ——近战尤其致命：mag 归零＝永远卡在过载，第一次挥击都交不出去。` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1324 | 1 | **共用** | `_start_reload` | 逻辑 | `_reload_gen += 1` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1325 | 1 | **共用** | `_start_reload` | 逻辑 | `var gen := _reload_gen` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1326 | 2 | **共用** | `_start_reload` | 逻辑 | `_reload_t = float(cur_def()["reload"])` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1327 | 1 | **共用** | `_start_reload` | 逻辑 | `Game.sfx("reload", 1.0, -3.0)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1328 | 1 | **共用** | `_start_reload` | 逻辑 | `Game.safe_delay(_reload_t, self, false, func() -> void:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1329 | 1 | **共用** | `_start_reload` | 逻辑 | `if dead or gen != _reload_gen:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1330 | 1 | **共用** | `_start_reload` | 注释 | `# 代数令牌：`give_weapon()` 清 `_reload_t` 取消不了已在飞的 safe_delay 回调，` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1333 | 1 | **共用** | `_start_reload` | 逻辑 | `slot_mags[wid] = mag_cap_of(wid)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1334 | 3 | **共用** | `_start_reload` | 逻辑 | `mag_changed.emit(mag(), mag_cap()))` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 1612 | 1 | **灾祸侧** | `_suffix_probe` | 注释 | `## mag_cap_mult / frail 削减与还原），非标志位；结束恢复印记存档现场。` | 随 裁-112 改绑 / 裁-148 删除 |
| 1670 | 1 | **灾祸侧** | `_sigil_coverage_probe` | 逻辑 | `var mc0: float = mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 1672 | 1 | **灾祸侧** | `_sigil_coverage_probe` | 逻辑 | `mag_cap_mult = 1.7             # 模拟任意在局倍率` | 随 裁-112 改绑 / 裁-148 删除 |
| 1674 | 1 | **灾祸侧** | `_sigil_coverage_probe` | 逻辑 | `Dev.check(Game.main.diamond_mult == 1.5 and mag_cap_mult == 1.7, "sigil_cov",` | 随 裁-112 改绑 / 裁-148 删除 |
| 1675 | 1 | **灾祸侧** | `_sigil_coverage_probe` | 逻辑 | `"层流程①: 无灾祸 clear 不动倍率 dm=%s mc=%s" % [Game.main.diamond_mult, mag_cap_mult])` | 随 裁-112 改绑 / 裁-148 删除 |
| 1688 | 1 | **灾祸侧** | `_sigil_coverage_probe` | 逻辑 | `mag_cap_mult = mc0` | 随 裁-112 改绑 / 裁-148 删除 |
| 1799 | 1 | **灾祸侧** | `_shrine_probe` | 逻辑 | `mag_cap_mult = 1.0` | 随 裁-112 改绑 / 裁-148 删除 |
| 1806 | 1 | **灾祸侧** | `_shrine_probe` | 逻辑 | `Dev.check(max_hp == 6 and is_equal_approx(mag_cap_mult, 1.0) \` | 随 裁-112 改绑 / 裁-148 删除 |
| 2131 | 1 | **灾祸侧** | `_codex_boon_probe` | 逻辑 | `var mc0: float = mag_cap_mult` | 随 裁-112 改绑 / 裁-148 删除 |
| 2147 | 1 | **灾祸侧** | `_codex_boon_probe` | 逻辑 | `Dev.check(is_equal_approx(gm.diamond_mult, dm0) and is_equal_approx(mag_cap_mult, mc0)` | 随 裁-112 改绑 / 裁-148 删除 |
| 2903 | 2 | **共用** | `_tick_timers` | 逻辑 | `_reload_t = maxf(0.0, _reload_t - delta)` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |
| 2921 | 1 | **共用** | `_tick_timers` | 逻辑 | `if charged and _fire_cd <= 0.0 and _reload_t <= 0.0 and _swap_t <= 0.0:` | ✅ 保留但收窄为近战专用（弹幕路径不得再调用） |

### `relics.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 14 | 2 | **遗物侧** | `<顶层>` | 逻辑 | `{"id": "mag", "name": "深膛", "desc": "所有武器器膛 +4", "icon": "relic_mag"},` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| 81 | 1 | **遗物侧** | `apply` | 逻辑 | `"mag":` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| 82 | 1 | **遗物侧** | `apply` | 逻辑 | `player.mag_bonus += 4` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |
| 83 | 1 | **遗物侧** | `apply` | 逻辑 | `player.refresh_mag_cap()` | 随 裁-148（mag_bonus 保留但仅近战；显示名留切片四） |

### `slug.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 699 | 1 | **非弹匣** | `_tick_r106_dash` | 逻辑 | `Game.sfx("reload", 0.8, -6.0)` | ⛔ 不动 |

### `upgrade_panel.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 242 | 1 | **非弹匣** | `_unhandled_input` | 逻辑 | `if event.is_action_pressed("reload"):` | ⛔ 不动 |

### `validate.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 594 | 1 | **近战侧** | `_check_weapon_kinds` | 逻辑 | `if int(d.get("mag", 0)) < 1:` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 595 | 1 | **近战侧** | `_check_weapon_kinds` | 逻辑 | `problems.append("非弹幕 %s 的 mag=%d 须 >=1：配额 0＝永远在过载，第一次挥击就交不出去" % [` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 596 | 1 | **近战侧** | `_check_weapon_kinds` | 逻辑 | `String(wid), int(d.get("mag", 0))])` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 597 | 1 | **近战侧** | `_check_weapon_kinds` | 逻辑 | `if float(d.get("reload", 0.0)) <= 0.0:` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 598 | 1 | **近战侧** | `_check_weapon_kinds` | 逻辑 | `problems.append("非弹幕 %s 的 reload=%f 须 >0：0 复位＝架式配额没有代价，「不能无限连挥」的设计落空" % [` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 599 | 1 | **近战侧** | `_check_weapon_kinds` | 逻辑 | `String(wid), float(d.get("reload", 0.0))])` | ✅ 保留（⛔ 裁-141：一行不许动） |

### `weapons.gd`

| 行号 | 次数 | **侧别** | 所在函数 | 逻辑/注释 | 原文 | 处置 |
|---|---|---|---|---|---|---|
| 13 | 2 | **近战侧** | `<顶层>` | 逻辑 | `const MELEE_FIELDS := ["dmg", "interval", "reach", "arc_deg", "mag", "reload"]` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 35 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 250.0, "mag": 8, "reload": 0.9, "pierce": 0,` | 删（弹匣退役） |
| 43 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 225.0, "mag": 4, "reload": 1.1, "pierce": 0,` | 删（弹匣退役） |
| 51 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 430.0, "mag": 3, "reload": 1.3, "pierce": 3,` | 删（弹匣退役） |
| 59 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 180.0, "mag": 3, "reload": 1.4, "pierce": 0,` | 删（弹匣退役） |
| 68 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 300.0, "mag": 14, "reload": 1.0, "pierce": 0,` | 删（弹匣退役） |
| 77 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 260.0, "mag": 10, "reload": 1.2, "pierce": 0,` | 删（弹匣退役） |
| 86 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 180.0, "mag": 3, "reload": 1.4, "pierce": 0,` | 删（弹匣退役） |
| 102 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 400.0, "mag": 4, "reload": 1.50, "pierce": 4,` | 删（弹匣退役） |
| 110 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 300.0, "mag": 6, "reload": 1.20, "pierce": 0,` | 删（弹匣退役） |
| 119 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 190.0, "mag": 3, "reload": 1.60, "pierce": 0,` | 删（弹匣退役） |
| 127 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 240.0, "mag": 6, "reload": 1.30, "pierce": 0,` | 删（弹匣退役） |
| 135 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 320.0, "mag": 10, "reload": 1.00, "pierce": 0,` | 删（弹匣退役） |
| 143 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 280.0, "mag": 16, "reload": 1.50, "pierce": 0,` | 删（弹匣退役） |
| 151 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 210.0, "mag": 4, "reload": 1.50, "pierce": 0,` | 删（弹匣退役） |
| 159 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 300.0, "mag": 2, "reload": 1.70, "pierce": 0,` | 删（弹匣退役） |
| 167 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 190.0, "mag": 3, "reload": 1.40, "pierce": 0,` | 删（弹匣退役） |
| 176 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 260.0, "mag": 8, "reload": 1.10, "pierce": 0,` | 删（弹匣退役） |
| 184 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 360.0, "mag": 4, "reload": 1.60, "pierce": 1,` | 删（弹匣退役） |
| 192 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 260.0, "mag": 6, "reload": 1.40, "pierce": 0,` | 删（弹匣退役） |
| 200 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 180.0, "mag": 8, "reload": 1.20, "pierce": 0,` | 删（弹匣退役） |
| 208 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 420.0, "mag": 5, "reload": 1.30, "pierce": 2,` | 删（弹匣退役） |
| 219 | 2 | **近战侧** | `is_melee_kind` | 注释 | `# ⚠️ 实稿只钉了 reach/arc_deg/interval/mag/reload 与盾的 dmg，**没钉三把近战的 dmg**：` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 226 | 2 | **近战侧** | `is_melee_kind` | 逻辑 | `"mag": 4, "reload": 0.9,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 233 | 2 | **近战侧** | `is_melee_kind` | 逻辑 | `"mag": 7, "reload": 0.8,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 240 | 2 | **近战侧** | `is_melee_kind` | 逻辑 | `"mag": 3, "reload": 1.1,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 247 | 2 | **近战侧** | `is_melee_kind` | 逻辑 | `"mag": 3, "reload": 1.3,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 256 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 150.0, "mag": 2, "reload": 1.6, "pierce": 0,` | 删（弹匣退役） |
| 264 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 210.0, "mag": 6, "reload": 1.2, "pierce": 0,` | 删（弹匣退役） |
| 274 | 2 | **近战侧** | `is_melee_kind` | 逻辑 | `"mag": 4, "reload": 0.95,` | ✅ 保留（⛔ 裁-141：一行不许动） |
| 282 | 2 | **弹幕侧** | `is_melee_kind` | 逻辑 | `"speed": 190.0, "mag": 5, "reload": 1.15, "pierce": 0,` | 删（弹匣退役） |

