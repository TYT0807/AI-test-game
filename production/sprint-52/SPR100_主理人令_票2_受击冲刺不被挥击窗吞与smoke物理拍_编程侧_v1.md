# SPR100・主理人令・票2 手感修复（受击／冲刺不被挥击窗吞）＋smoke 控制器物理拍・编程侧 v1（主理人・12-25）

- 令源＝票1 判收（部分 PASS）＋§七 裁 1／3（`SPR100_主理人核验_票1部分判收_真窗实拍与§7裁_v1.md`）。
- 现读基：HEAD `a3b7140`；`player.gd` 8a93d525／`game_main.gd` 387ec15d／`assets.gd` c22a45c3；冻结表五十五取 `439b9735`。⛔ commit／push／刷冻。额度⑲：起窗次数上限＝0（全 headless）；返工额度＝2。

## 腿一・`player.gd`：hurt／dash 可在挥击窗内抢占 attack（真伤修复）

- 现读（票1 §五）：真窗一趟 hp 3→2→1 而 `[SMOKE-ANIM-PLAY]` 0 行——掉血已置 `_hurt_t`，但 `_update_anim` 的优先级块被 `not swing and not die and not (attack and is_playing())` 挡住（player.gd:831-846）⇒ 挥击窗开着时 hurt／dash 永不播（SMOKE 下 `fire_rate_mult=3.0` 几乎常开）。
- **设计裁定：优先级改 die ＞ dash ＞ hurt ＞ attack ＞ walk／idle**——`_hurt_t > 0`／`_dash_t > 0` 时可在挥击窗内抢占 attack 动画（仿 die 打断的合法性）：
  - die 正在播 → 不动（照旧）；
  - `_dash_t > 0` → dash 槽；elif `_hurt_t > 0` → hurt 槽（切换沿才 `frame=0`；`has_animation` 守卫照旧）；
  - 否则 attack／walk／idle 照旧（`_swing_open()` 对移动／idle 的「按住」一字不动）；
  - hurt／dash 播完仍 `_swing_open()` → 回 attack 槽（重播一次）；否则照旧。
  - `_stance_t`／`_stance_open()`／`_swing_open()` 语义 ⛔ 动。
- ⚠ STANCE 探针（`_sample_stance`）：把 hurt／dash 打断记为**合法打断**（仿 `_sp_leaks_dead`）——新增独立计数 `_sp_leaks_hurt`／`_sp_leaks_dash` 并印进 `[SMOKE-STANCE]` 行；**⛔ 计入 `_sp_leaks`**（leaks=0 不许破）；`_sp_pending` 同 die 款结算（不把后续帧算 leak）。checked=7 declared=7 ⛔ 变。
- ⚠ `SMOKE_ANIM_PROBE` 的 P4 原断言「attack 不被 hurt 切走」按新裁定**反过来**：hurt 可切 attack（改成 `animation.begins_with("hurt_")`）；其余 P0–P5 与 declared=9 照旧。
- ⛔ 改数值／机制／rng／输入／无敌帧／击退／伤害结算。

## 腿二・`game_main.gd`：smoke 控制器改吃物理拍（真窗非确定性）

- 现读：`_smoke_campaign_controller()` 的 `_smoke_controller_wait -= 1`（:868-869）由 `_process`（idle 帧）驱动 ⇒ 真窗（idle:phys≈0.98）与 headless（≈2.28）不同轨 ⇒ 同 seed 同 env 真窗两趟 kills 22 vs 11、死亡 t 28.0 vs 21.3。
- 改：等待拍改吃物理拍（`Engine.get_physics_frames()` 或 `Game.FIXED_DT` 累计；⛔ raw delta）；⛔ 改其它 smoke 逻辑／数值／seed。

## 验与交

- 改后：ENVBASE E1 `a67ff557` 不漂（⑥甲 尺性红按 prefix 等＋层数差 1 报主窗）；problems=0；done 11 段；S99H 五趟（`[SMOKE-STANCE]` 带新字段・leaks=0・ANIM-PLAY 9/9 或按新探针口径自报）。
- headless 证「挥击窗内 hurt 可播」：`SMOKE_STANCE=1` 趟（或 SMOKE_ANIM_PROBE）里 `_sp_leaks_hurt ≥1`、`animation=hurt_*`。
- 交：`player.gd`／`game_main.gd` 新面号＋简报（票2）→ 主窗判收 → 冻结表；⛔ commit／push／刷冻。
- 之后票3＝真窗重拍 hurt／dash 画面证（另令）。
