# SPR99・主理人令・票3 player.gd 播 hurt／dash（新帧真用上）・编程侧 v1（主理人・12-25）

- 令源＝SPR99 票2/票3 裁定（案 A：idle 4／walk 6@18／hurt 4@12／dash 4@16）＋票6 终版图集已入册（`SPR99_主理人核验_票6判收_终版图集v3_v1.md`）。
- **排程**：票2（图集接线）判收并刷冻之后接本票；⛔ 并趟。
- 现读基：`scripts/player.gd` 80c90eeb（`_update_anim` :766 起／`take_damage` :3109／`_dash_t` :94／`_swing_open` :901）；图集 v3 的 hurt r6／dash r7（4 帧 @12.0／@16.0・不循环）。
- 目的：作者原话「主角没有动作帧或者说很少」——图集已有 hurt/dash 帧，**本票让它们在实机里真播**。

## 改 `scripts/player.gd`（只动动画呈现层）

1. 新状态：`var _hurt_t := 0.0`（受击动帧计时）；常数 `HURT_ANIM_SEC := 4.0 / 12.0`（＝hurt 4 帧 @12fps 的时长）。
2. `take_damage()`：**掉血成功**的路径（`hp = maxi(hp - dmg, 0)` 之后・与 `_knock` 同段）置 `_hurt_t = HURT_ANIM_SEC`。
   - ⛔ 在 `shield_charges > 0`（护盾抵挡·未掉血）分支置；⛔ 在 `_immortal`／`_invuln_t > 0` 提前 return 处置。
   - `hp <= 0` → `_die()` 照旧（die 动画优先，见下优先级）。
3. `_update_anim(delta)`：
   - 递减：`_hurt_t = maxf(0.0, _hurt_t - Game.FIXED_DT)`（E6：⛔ raw delta）。
   - 优先级（自上而下）：`die` 正在播 → 不动｜`_swing_open()` 或 attack 正在播 → **attack 照旧保住（⛔ 被 hurt/dash 切走＝STANCE `_sp_leaks` 会咬）**｜`_dash_t > 0.0` → 播 `_hero_anim("dash")`（起播一次 `frame=0`，⛔ 每帧重起）｜`_hurt_t > 0.0` → 播 `_hero_anim("hurt")`（同上）｜否则照旧 walk/idle。
   - ⚠ 既有「`elif not begins_with idle and not begins_with attack`」那一支会把 hurt/dash 静止态立刻切回 idle ⇒ 须让它对 hurt/dash 让路（hurt/dash 分支在前 or 条件扩）。
   - ⚠ 占位回退（无图集→20 槽无 hurt/dash）：`has_animation(...)` 守卫，拿不到就跳过（退化为现行为，⛔ 报错崩）。
4. ⛔ 改数值／机制／rng／输入／`_swing_open`／`_stance_open`；⛔ 改步行周期（`_walk_cycle_len` 自动跟 6/18）。

## 验

- ENVBASE：E1 `a67ff557` 不漂（动画层不进 rng；踩 ⑥甲 贴边红按 prefix 等＋层数差 1 报主窗）・problems=0・done 11 段。
- 自证行（新族，⛔ 动既有形制）：`[SMOKE-ANIM-PLAY] fam=hurt n=…`／`fam=dash n=…`（本趟真播次数）；若 ENVBASE 烟测里 hurt／dash 一次都不触发，照实报并另给一条 headless 小探针（如 `SMOKE_ANIM_PROBE=1`：直接调 `take_damage(1,…)` 与置 `_dash_t` 一拍，验 `sprite.animation` 变成 `hurt_*`／`dash_*`、且 attack 在播时不被切走）。
- ⛔ 改判据凑绿；STANCE／AUDIO 等连带红报主窗裁。
- 交：`player.gd` 新面号＋简报（票3）→ 主窗判收 → 冻结表；⛔ commit／push／刷冻。额度⑲：起窗次数上限＝0（全 headless）；返工额度＝2。
