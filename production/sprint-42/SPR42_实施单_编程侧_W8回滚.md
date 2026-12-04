# SPR42 · 实施单（编程侧）· W8 接线回滚（止损单）

作者 2026-12-02 裁定：**立刻回滚**——现网游戏里跑的是被打回的那张脸。
本单**只做回滚**，⛔ 任何造型/色板/帧表改动（那些是我这边的重做件，另立单）。

---

## 1. 改哪两处（行号已现场 `sed` 坐实，逐字照抄）

| # | 文件:行 | 现文（逐字） | 改成（逐字） |
|---|---|---|---|
| 1 | `scripts/player.gd:230` | `	sprite.sprite_frames = Assets.w8_frames()` | `	sprite.sprite_frames = Assets.w_frames()` |
| 2 | `scripts/player.gd:496` | `	var next_frames := Assets.w8_frames(life_borrow_stage)` | `	var next_frames := Assets.w_frames(life_borrow_stage)` |

🔴 **前置与约束**
- ⛔ 动其它任何文件。特别是：
  - ⛔ 删 `scripts/assets.gd:16` 的 `const T_W8 := preload("res://resources/texture/W8.png")`
  - ⛔ 删 `scripts/assets.gd:276` 的 `func w8_frames(stage := "youth") -> SpriteFrames:` 及其行表常量 `W8_ROW_* / W8_PAGE_*`
  - 理由：重做件要沿用同一套 4 列 × 20 行行表口径，接线依据必须留着。回滚后 `w8_frames` 成为**已登记死码**，
    这是有意状态，⛔ 当缺陷报，⛔ 顺手清理。
- ⛔ 改 `resources/texture/W8.png`（现网 `md5 fe13d9145895297fd907001807a49b6c`，本单前后都必须逐字不变）。
- 第 2 处带 `life_borrow_stage` 参数：`w_frames(stage)` 是旧三档正典（`shardbearer` / `_middle` / `_old` 三页），
  回滚后**借命三档外观自动恢复**——这是回滚的附带收益，⛔ 为此加任何新代码。

## 2. 必须跑的门控（逐条给实测数，⛔ 自报「应该没问题」）

```
SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 \
  "D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" \
  --headless --path D:/Create/Game/test-1 res://scene/game.tscn --quit-after 3200
```

| 门 | 判据 | 本单特别关注 |
|---|---|---|
| validate | `problems=0` | — |
| 每个探针 | `done checked=N declared=N` 且 `checked>0` | ⚠ 若有探针专门断言 W8 动画名/行号，回滚后它可能 `checked=0` 或直接红——**如实报，⛔ 自行改断言** |
| `[ERR]` | `= 0` | ⚠ 特别注意 `assets.gd:294` 那句 `push_error("W8 取格越界…")`：回滚后不该再被触发 |
| `ok=false` | `= 0` | — |
| E1 指纹 | 逐字不漂移 | 指纹若含贴图路径/动画集来源，**变了就报新串**，⛔ 刷新基线 |
| churn | 只比断言行，且 **`SMOKE_SEED` 必钉** | 不钉会产生上百行假差异（已踩过的坑） |

## 3. 冻结表（这条是我的活，不是你的）

`player.gd` 是 34 个冻结件之一，本单落地后它的 md5 **必变**：

- 落地前基准（我这边实测）：`player.gd md5 = 9ccdc5c3af99847db5596c7d045cf657`
- 你要做的：**在自报里给出落地后的新 md5**，并确认另外 33 件逐字未动。
- ⛔ 你自己刷 `production/sprint-21/SPR21-FROZEN.md5`——冻结表只在收官时由我手工刷。

## 4. 证据要求（两条，缺一条我就判未落地）

1. **实机截图**：回滚后主角必须是旧页那张脸。
   ⚠ 菜单是 `CanvasLayer layer=200`，盖在圣所面板上——截图/交互前必须先 `menu.start_game()`，否则拍到的是菜单。
   窗 1280×720，stretch `canvas_items`；截图落 `D:/Create/Game/_tools/`（gitignored），文件名带 `s42_rollback`。
   ⚠ 现存的 `dungeon_shot_0..8.png` 是 12-02 **20:14** 拍的，早于 T1 落地（21:07–21:10），它们拍的是旧页——
   **⛔ 拿它们当本单证据**，那等于什么都没验。
2. **门控日志**：上面六门的原始行（含 `checked=N declared=N`、`[ERR]` 计数、E1 指纹串），落 `_tools/sp_logs/`。

## 5. 禁止事项

- ⛔ `git commit` / `git push` / 改 git config。
- ⛔ 改任何断言、门控脚本、冻结表来「让它过」。机检缺陷照实报给我，我裁是改口径、改断言还是改实现。
- ⛔ 顺手做别的（色板、新造型、反光、老化）——那些全部挂起等重做件。
- ⛔ 用 `-s` SceneTree 直接驱动去验接线（编译期早于 autoload，裸 `Game`/`Data` 不编译；要 `root.get_node("Game")`）。

## 6. 自报格式（照这个填，我要能独立复现）

```
两处 diff（逐字）：
落地后 md5：player.gd = ____；其余 33 件 = 未动 / 列出动了的
六门实测数：validate problems=__ ｜ 探针 done checked=__ declared=__ ｜ [ERR]=__ ｜ ok=false=__ ｜ E1 指纹=____ ｜ churn 断言行差异=__
截图路径：____（并写明 menu.start_game() 已调）
遇到的非预期红/死码告警：____（⛔ 自行处置）
```
