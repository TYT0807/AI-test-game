# SPR50・实施单・三动作接线（attack/combo/skill 槽）v1（主理人・12-18 §H510）

- 依据＝§H509（素材已进仓・png 87）＋§H509 裁乙。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・⛔ 未获电令不得动工。额度：起窗 1／返工 2。
- 硬序：①validate 乙案 →②assets 槽 →③双腿。

## 一・validate.gd（乙案・解 P4b 红）
- `:1510-1514`/`:1566` 后缀分类加 `_attack`/`_combo`/`_skill` 三类（使三件不进 `base_pngs`）；P4b 红转 0；P4 计数面（png=87）随读报。
- ⛔ 动其它断言；⛔ 动 P4b 的判据式本身。

## 二・assets.gd（monster_frames 新槽・照 hurt 段同形）
- 对每 `<fam>`：`_monster_attach(name,"attack")` 等三件 – 有则 `strip_cell` 切格（512×64→8 格）→ `_add_anim(f, strip, slot, rects, fps, false)`。
- fps/loop 照终面表：combo 16.0／attack 12.0／skill 16.0・loop=false。**无件家＝不注册该槽**（同 hurt 现例）。
- 64 格代：显示尺度走既有 `monster_display_scale(cfg_scale, cell)`（⛔ 写死 0.5）。
- ⛔ 动 walk/idle/die/hurt 四支逐字。

## 三・期望（双腿・同 env 族）
- 两腿 `[ERR]=0`・problems=0（P4b 红 0）・ATTACH png=87・E1 指纹不漂。
- 新槽面：ogre 三槽存在（帧数 8・fps 16/12/16・loop false）；无件家三槽不存在。
- 若见其它红：停报我（⛔ 自改断言）。churn 对照 SPR49B2R 系基准＋白名单归因（节补）。
- ⛔ 动 resources。

## 四・留待下票
- 播放入口（slug.gd 触发面：何时播 attack/combo/skill）＝设计票另出；本票只落「槽＋门」。
