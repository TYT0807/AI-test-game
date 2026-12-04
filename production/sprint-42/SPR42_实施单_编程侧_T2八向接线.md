# SPR42 · 实施单（编程侧）· T2 八向朝向接线（甲案）

出具：主理人 · 2026-12-02
**作者已裁：甲案 · 接满 8 向**（同日的乙/丙案作废）。本单据此展开，⛔ 重开方向级讨论。
前置：`SPR42_实施单_编程侧_W8八向图集落地.md` 的 **T1 先落地并全门控绿**，才准开本单。

---

## 0. 🔴 硬前置（不满足就别动手）

1. **T1 已验收**：`resources/texture/W8.png` 在盘、A1–A5 全过（含 A1 后半「回读像素 == `OUT_W8_atlas.png`」——
   T1 阶段它挂 **UNEXECUTED**，⛔ 拿它当已过）、我的 `w8_assemble.py::verify()` 与你的解码器**两条路径都跑过**、
   门控套件与 E1 对照绿。
2. **名集必须单源**：八向接线后玩家页有两套（W8 新页、`shardbearer*_middle/_old` 旧页）。
   T1 用的回落 `w8_frames(stage!="youth") → w_frames(stage)` 在 T2 **不再安全**：旧页没有 `idle_downright` 这名字
   ⇒ `player.gd:503 next_frames.has_animation(keep_animation)` 变假 ⇒ 掉进 `:507 sprite.animation = "idle"`，
   而 20 名方案下**根本没有 `idle`** ⇒ 玩家 sprite 无帧可画。
   ✅ **裁定：给 `w_frames()` 补登同一批名（纯别名，⛔ 新画）**
   - 名集恒为 **20 个**（5 个 row-key × 4 式），新旧两页**同名同数**；
   - 旧页别名：`walk_*right/*left` 三套斜向 → `SHARDBEARER_ROW_SIDE`；`walk_down*` → `ROW_WALK_DOWN`；`walk_up*` → `ROW_WALK_UP`；
     `idle_*/attack_*/die_*` 五名 → 旧页各自唯一那行（`ROW_IDLE` / `ROW_ATTACK` / `ROW_DIE`）；
   - 🔴 只允许**新增** `_add_anim` 别名行，⛔ 改 `assets.gd:244-249` 那 6 行的现有取格与参数（动了就是把 G-OLD 拖进本批）。
   - 已知代价（写进注释）：借命 `middle/old` 两档**没有真斜向素材**，斜向走位显示正交帧——这是有意的降级，⛔ 当 bug 修。
   - ✅ **作者同日已裁「先降级，下批再补」**（2026-12-02）：本方案即本批定稿，⛔ 在本批偷偷补 `middle/old` 八向素材、
     ⛔ 拿换色派生页顶替（我实测过：纯换色的老化幅度只有作者原页的 **1/15**，平均 `|ΔRGB|` 6.9 vs 101.2，已否）。
     下批为 `W8_middle` / `W8_old` 各补 20 行帧表，另立单——那 40 行不归你今晚排。
3. ⛔ 覆盖 `shardbearer*.png` 三张（G-OLD 基线，`s511_art_baseline.json::alpha_strict_exceptions` 在册）。
4. 冻结基准仍按 **批初现算值**：`assets.gd a47794b7a85f…` / `player.gd b23a177a9226…`（⛔ 拿 sprint-21 表值当本批判据，⛔ 自行刷表）。
5. `git M(scripts/)` / 冻结漂移面 / `??` 未跟踪面 **三张脸分开报数**，⛔ 互推。

---

## 1. facing 值域与量化器（改 `player.gd`，逐条可验）

- 值域扩为 **8 个字符串**：`down / downright / right / upright / up / upleft / left / downleft`。
  `:165-166` 的 `_facing` / `_last_facing` 初值 `"down"` ⛔ 改。
- 量化器**只准一种写法**（可证伪优先于聪明）：
  ```gdscript
  const FACING8 := ["right","downright","down","downleft","left","upleft","up","upright"]
  func _dir_to_facing(v: Vector2) -> String:
      if v == Vector2.ZERO: return "down"            # 与 :611-613 现解逐字同（我实算：走 else 分支）
      return FACING8[posmod(roundi(rad_to_deg(v.angle()) / 45.0), 8)]
  ```
  - 带边界钉死：`roundi` 半程**远离零** ⇒ 恰 22.5° 归入**顺时针下一档**。⛔ 换 `int()`／`floor`／`ceil`（会挪边界）。
  - 键盘同按两键得到**精确 45°**，落带心 ⇒ 对角输入不抖。⛔ 为「手感」再加 ± 角度偏置。
  - ⛔ 用 `atan2` 另立一套、⛔ 用 if-else 阈值链（不可逐条断言）。
- **零向量兜底不许挪**：`:857-858`、`:865-866` 的 `if _aim == Vector2.ZERO: _aim = Vector2.DOWN` 是既有语义，
  ⛔ 改这两处；`Vector2.DOWN.angle() = 90° → "down"`，与现网同解——这条我已算过，你⛔ 再「顺手优化」。
- 停步仍用 `_aim`（`:624` 那行结构 ⛔ 动）：作者裁甲案**已包含**「停步朝准星会落到斜向」这一观感变更，⛔ 再当待裁。

## 2. 动画名与 flip_h

- 名集 **20 个**＝ `{idle,walk,attack,die} × {down,downright,right,upright,up}`。
  🔴 ⛔ 出现 `idle_left` / `walk_downleft` / `die_upleft` 之类**第 21 个名**——left 系三向**只由 `flip_h` 表达**。
  机检：`Assets` 侧登记名数 `== 20`，且名单里 `*_left` 系为 0 条（写成一条新断言，见 §4-③）。
- 两张常量表（放在 `player.gd`，命名自定但要一眼看出用途）：
  `_FACING_ROW: {8→5}`（`left→right`、`downleft→downright`、`upleft→upright`，其余自映射）
  `_FACING_FLIP: {left,downleft,upleft → true，其余 false}`
- `:648-652` 整段 match 换成：
  ```gdscript
  var anim := "walk_" + _FACING_ROW[_facing]
  sprite.flip_h = bool(_FACING_FLIP.get(_facing, false))
  ```
  🔴 语义变更点（必须落进验收，别当等价改写）：现网 flip 条件是 `_facing == "side" and velocity.x < 0.0`——
  只在**移动中**翻。八向接线后 flip 必须**跟 facing 走**（停步朝准星朝左也要翻），
  ⇒ 若仍留 `velocity.x < 0` 这个合取，会出现「背朝左但画成正视」的错像。这条是本单最容易漏的一处。
- `_update_anim` 的转向加速 `:625-630`（`_turn_t = 0.16` / `speed_scale = 2.0`）参数 ⛔ 改，
  但**触发次数必然变多**（8 档比 4 档更容易跨档）——不是错，但必须报数，见 §4-②。

## 3. 🔴 pose 名解析：14 处字面量必须一次改净（门完整性问题，⛔ 挑着改）

新增两枚私有助手（各一处实现，⛔ 抄两份）：
```gdscript
func _anim(pose: String) -> String: return pose + "_" + _FACING_ROW.get(_facing, "down")
func _is_pose(p: String) -> bool:   return String(sprite.animation).split("_")[0] == p
```
（`walk_downright`.split("_")[0] == "walk"；`idle`/`attack`/`die` 若还残留裸名也自映射正确。）

需要改的**全部**现网点位（行号今天 `grep -n` 坐实，你落地前**必须现场重 grep**，⛔ 信我这几个数字）：

| 类 | 行号 | 改法 |
|---|---|---|
| 比较 | `:641` `:653` `:661`(两处) `:689` `:742`(两处) `:752` `:753` | `sprite.animation == "attack"` → `_is_pose("attack")`；`!= ` 同理 |
| 播放 | `:231` `:507` `:646` `:662` | `"idle"` → `_anim("idle")` |
| 播放 | `:919` `:996` | `sprite.play(_anim("attack"))` ＋ **置锁名**（下条） |
| 播放 | `:2776` | `sprite.play(_anim("die"))` |
| 帧表读 | `:672` `:674` `:675` `:679` `:681` `:720` `:721` `:722` | 读**锁名**，⛔ 每帧现算（下条） |

**起手锁名（🔴 必须做，否则窗口时序被走位污染）**
```gdscript
var _attack_anim_lock := ""     # play("attack_*") 那一拍钉死，窗口收尾清空
```
- `_stance_open()` 前（即 `:919`/`:996`）置 `_attack_anim_lock = _anim("attack")`；
- `_attack_anim_len()` / `_attack_last_cell()` / `_probe_stance_shot()` / `_swing_open()` 一律读 `_attack_anim_lock`（空则回退 `_anim("attack")`）；
- 理由：刀还在挥、走位改了 facing ⇒ 若现算，`get_frame_count()` 取到的是**另一行**，窗口长度与「最后一格」跟着漂，
  R3／B2a 那套时序判据就不再判它想判的东西。

**⚠ 本单最危险的一条假绿**：`:742` 若忘改成 `_is_pose`，动画名变 `attack_downright` 后
`sprite.animation != "attack"` **恒真** ⇒ 探针把「正在挥刀」记成「没在挥」，`leaks=0` 会**空转判绿**。
同理 `:689 _swing_open()` 忘改 ⇒ 架式窗口只剩 `_stance_t` 一条腿，B2a「未完不切走」守卫静默失效。

## 4. 新增断言（甲案带来的四类新错，一条都不能少）

- **① 值域闭合**：任意 `v` 采样，`_dir_to_facing(v) ∈ FACING8`，且**八值都至少被取到一次**
  （跑一圈八角输入；只出现 4 值 ⇒ 量化器根本没生效，红）。基准：八角输入各自命中原名，`posmod` 边界 ±22.4°/±22.6° 各测一次。
- **② 同速不抖**：`velocity` 逐帧不变时 `_facing` 连续 ≥2 帧同值（对角临界摆档＝量化器或迟滞有问题）。
  报数：一局内转向次数 `N(T1) → N(T2)`，⛔ 只报「正常」不报数；**翻倍以上**要单独说明并呈请是否加迟滞。
- **③ 名集与镜像**：`Assets` 侧名数 `== 20`、`*_left` 系 `== 0`；且每式五行 row-key 齐（`idle` 缺 `upright` ⇒ 红）。
- **④ 反证（判据真有活干）**：临时把 `_is_pose` 换回 `== "attack"` 跑一次，`[SMOKE-STANCE]` 的计数**必须变化**
  （`_sp_blocks_idle/_sp_blocks_walk/leaks` 任一变动即算反证成立）。⛔ 把临时件提交，跑完还原并把前后原值贴给我。
  另交 `_sp_pose_hit`（`_is_pose("attack")` 为真的采样次数）：一局内挥过刀 ⇒ **必须 > 0**，为 0 即解析全线失效。

## 5. 门控与环境变量

```
SMOKE=1 SMOKE_SEED=12345 <godot> --headless --path . res://scene/game.tscn --quit-after 3200
```
- validate `problems=0`；每探针 `done checked=N declared=N`；`[ERR]`=0；`ok=false`=0。
- **E1 结构性不挪**：`game_main.gd:1583-1598` 指纹面只读 `dungeon.rooms` 的坐标键与 `kind`，⛔ 美术依赖；
  `[SMOKE-V12]`（`:1272`）的靶是 `_ml_place("boss")` 的首领 sprite，也⛔ 玩家页。
  ⇒ 若 T2 后 E1 挪了，**那是别处出错**，停手报我，⛔ 接受新基线。
- churn 只比断言行，`SMOKE_SEED` 必钉；`[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳行不比对。
- 截图验收前先 `menu.start_game()`（菜单 `CanvasLayer layer=200`）；计数⛔ 用 `awk -F:` 配绝对路径。

## 6. 视觉验收（要作者在场，⛔ 你替她判「看着行」）

八向姿态各一张（`down/downright/right/upright/up/upleft/left/downleft`），停步朝准星与移动中各拍一组，
落 `_tools/spr42_measure/`（gitignored）并报路径。**判据要能证伪**：
「斜向与正交一眼分得开」⛔；「八张截图的 bbox 左上角坐标互不相同、且 `down` 与 `up` 的灯芯亮格数分别为 8 与 0」✅
（up／upright 灯芯恒 0 是我钉的背视纪律，⛔ 自改）。

## 7. 禁止事项

- ⛔ 改 `player.gd` 里与本单无关的任何行；⛔ 改断言口径（发现口径漏洞如实报我，由我裁改口径/改断言/改实现）。
- ⛔ 改 `:623` `moving` 阈值、`:625-630` 转向加速参数、`:857/:865` 零向量兜底——这三处是**手感参数面**，本单只接名字与量化。
- ⛔ 为省事把八向压成「四向 + 斜向复用正交名」冒充接满（`FACING8` 缺一值即红，§4-① 会抓到）。
- ⛔ 给 `middle/old` 造新图集、⛔ 拿调色近似顶替三阶段（我实测三页剪影不同，见 T1 单 §1.2）。
- ⛔ `git commit` / `git push` / 刷 `SPR21-FROZEN.md5` / 改 `README.md`（收官归我）。
- ⛔ 用扩散模型出任何精灵帧。

## 8. 交付回报格式（实测数，⛔ 计划数）

§4 四条断言逐条「判据 / 实跑得数 / 结论」；14 处字面量的**现场 grep 原文**（改前+改后各一份）；
`_sp_pose_hit` 与反证前后原值；转向次数 `N(T1)→N(T2)`；
改动文件 + 每文件 `git diff --stat`；三张脸分开报数（`git M` / 冻结漂移 / `??`）；一句话「八向已接满，视觉验收待作者在场」。
