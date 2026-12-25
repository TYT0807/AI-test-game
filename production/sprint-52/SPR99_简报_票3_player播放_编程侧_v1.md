# SPR99 简报・票3 编程侧 v1（`player.gd`・hurt／dash 播放接线・自证行＋小探针）

- 令面＝`production/sprint-52/SPR99_主理人令_票3_player_hurt_dash播放_编程侧_v1.md`（面 `ba0f576c`）・§改 1–4 ＋ §验
- 主窗补裁（S99H 两红读法）・①＝`r4stance` E1 走 **⑥甲 尺性红**（prefix 逐字节等・多走一层）照记不判真红；②＝**段枚预期是腿侧错**（STANCE 的 `done` 在行中⇒collector 不取）・修腿 ⛔ 改交付面／⛔ 改判据凑绿・⛔ 改 STANCE 输出形制（在册腿在吃）
- 本窗＝编程侧・全 headless（额度⑲＝0）・⛔ commit／push／刷冻（交主窗）・返工额度＝2

## §0 一句话

图集 v3 的 hurt（行 6）／dash（行 7）两族在 `player.gd` 里**真接上了播**：新增 `_hurt_t`（`HURT_ANIM_SEC`＝4/12）只在 **`take_damage()` 掉血成功那一支**置位，`_update_anim()` 里按 **die ＞ 挥刀／attack 在播 ＞ dash ＞ hurt ＞ walk／idle** 的优先级起播，`frame = 0` 只落在**切换沿**，递减一律走 `Game.FIXED_DT`（E6），walk／idle 两支各挂一腿 `not prio_held` 让路，缺族走 `has_animation()` 静默退化。ENVBASE 烟测里这两族**一次都不触发**（`game_main.gd:409` 把冒烟默认 `_immortal=true`），故按令面同款分支另给 `SMOKE_ANIM_PROBE=1` 小探针（P0–P5・declared=9）自证真播＋attack 不被切走＋占位回退不崩；STANCE 在册尺 `leaks=0` 与 `checked=7 declared=7` 未破，步行周期仍是 `0.3333s/20f`。验收腿 S99H 五趟**全绿・硬红枚=0**（E1 `a67ff557` 不漂・problems=0・done 11 段与票2 同面号），且 dash 在**活体烟测**里真播过（r1／r5f8 各 1 次）＝不只是探针造出来的。

## §1 改了什么（面账・代码脏件恰 1 枚・一趟 md5 取齐＝`logs/s99h_pins.txt`）

| 件 | 前 | 后 | 行 | 说明 |
|---|---|---|---|---|
| `scripts/player.gd` | `80c90eeb`（令面现读基＝HEAD `267cee3`・3,510 行） | **`8a93d525`** | 3,683（**+173 行**＝+175／−2・7 个 hunk） | 全部改动：`_hurt_t`／`HURT_ANIM_SEC`／优先级块／让路腿／`[SMOKE-ANIM-PLAY]` 自证行／`SMOKE_ANIM_PROBE` 小探针 |

- `git diff --unified=0 HEAD -- scripts/player.gd` 现读（7 hunk・⛔ 插行式大漂移＝只有一处同行替换）：
  `@@ -95,0 +96,6 @@`（声明）・`@@ -327,0 +334,2 @@`（`_ready` 钩子）・`@@ -805,0 +814 @@`（递减）・`@@ -814 +823,26 @@`（优先级块・净 +25）・`@@ -824 +858 @@`（`elif` 让路腿＝**同行替换**）・`@@ -3138,0 +3173 @@`（置位）・`@@ -3510,0 +3546,138 @@`（探针）
- **行号漂移映射表**（别的在册件里引到 `player.gd:NNNN` 的指针按此换算・旧→新）：

  | 旧行区 | 偏移 | 实测样例 |
  |---|---|---|
  | ≤95 | +0 | `var _dash_t` 旧 :94 ⇒ 新 :94 |
  | 96–327 | +6 | 令面引「`take_damage` 前」诸点 |
  | 328–805 | +8 | `_hero_anim` 旧 :736 ⇒ 新 **:744** |
  | 806–813 | +9 | — |
  | 815–823 | +34 | 块内注释区 |
  | 825–3138 | +34 | `_walk_cycle_len` 旧 :834 ⇒ **:868**・`_swing_open` 旧 :900 ⇒ **:934**・`take_damage` 旧 :3109 ⇒ **:3143** |
  | 3139–3510 | +35 | 文件末旧 :3510 ⇒ 新 :3545 |

- ⛔ 未碰（起程钉逐枚现读等）：`scripts/assets.gd` `c22a45c3`（票2 交付面）、`scripts/game_main.gd` `387ec15d`（票2 交付面）、`resources/texture/hero128_atlas.png` `2d96e35f` ＋ 边车 `457f3272`、`.ctex` `1f92286b`（本票不该触发重导）、在册尺件 `leg_common_v2.sh` `ffdc99fc`／`guard_instance.sh` `51cb89e3`、ENVBASE。
- **在册活件里的 `player.gd:NNNN` 指针**（`grep -raoE 'player\.gd:[0-9]+(-[0-9]+)?' scripts/` 现读＝**27 处・跨 8 枚件**・全是注释・无一把行号当运行时取数 ⇒ 换算靠上表・⛔ 本票动这些件）：`assets.gd` 2（:834→**868**・:507→515 见 §7.8）・`game_main.gd` 13（:181→187・:305→311・:360→368・:373→381・:746→754×2・:753-761→761-769・:1039-1040→1073-1074・:2825/2826/2828/2834/2864/2913→+34）・`validate.gd` 6・`slug.gd` 2・`hud.gd`／`pickup.gd`／`weapons.gd`／`player.gd` 自引各 1。
- 脏件清单（`git status --porcelain` 现读・HEAD=`267cee3`）＝**恰 1 枚 M ＋ 本简报 1 枚 ??**：`scripts/player.gd` M／`production/sprint-52/SPR99_简报_票3_player播放_编程侧_v1.md` ??。`_tools/` 全在 `.gitignore:6` 内＝腿件与日志不入 git 账・面号走冻结表。⇒ 本票交件代码面只动一枚，冻结表只该漂一行。
- 回退路径＝`_tools/spr99/backup/player.gd.HEAD-80c90eeb`（现读 `80c90eeb`・182,535B・3,510 行・纯 LF・在盘；由 `git show HEAD:scripts/player.gd` 取得＝与令面现读基逐字节等）。

## §2 状态位与常数（`player.gd:96–101`）

```gdscript
const HURT_ANIM_SEC := 4.0 / 12.0	# ＝hurt 4 格 @12fps 的时长＝0.3333s（与 walk 同周期）
var _hurt_t := 0.0
var _anim_play_probe := OS.get_environment("SMOKE") != ""	# 只为自证行存在・⛔ 参与任何判据
var _anim_play_n := {"hurt": 0, "dash": 0}	# 本局「真播次数」账（只在切换沿 +1）・⛔ 参与任何判据
```

- 时长写死＝**照令面 `4.0 / 12.0`**，与 `assets.gd:469` 的 `HERO_ATLAS_ANIMS.hurt = {n:4, fps:12.0}` 同尺；⛔ 从帧表反推、⛔ 吃 `speed_scale`。
- `_hurt_t` 与在册 `_dash_t`（:94）同形制＝同一段递减、同一个 `_update_anim()` 消费口。

## §3 置位点＝只在掉血成功那一支（`player.gd:3173`）

- 位置：`take_damage()`（:3143 起）里 `hp = maxi(hp - dmg, 0)`（:3165）之后、与 `_knock`（:3172）**同段**，紧跟其后一行。
- 上面每一条**不算受击**的路径都在置位点之前 return，逐条现读坐实：`dead or _invuln_t > 0.0 or control_locked`（:3144）・`_immortal`（:3146）・sigil_ward 抵挡（:3155）・`shield_charges > 0` 护盾抵挡（:3157–3164）⇒ 护盾吃掉的一下**不播 hurt**（令面明禁）・`hp <= 0` 走 `_die()` 照旧（本票不碰死亡支）。

## §4 优先级链（`player.gd:823–859`・自上而下）

| 序 | 条件 | 行为 |
|---|---|---|
| 1 | `sprite.animation.begins_with("die")` | **不动**（⛔ 受击／冲刺盖掉死亡） |
| 2 | `_swing_open()` 为真 或 `attack` 正在播（`begins_with("attack") and is_playing()`） | **attack 照旧保住**・压根不进 hurt／dash（⇒ STANCE `_sp_leaks` 不咬） |
| 3 | `_dash_t > 0.0` | 播 `_hero_anim("dash")`・**仅切换沿** `frame = 0` |
| 4 | `_hurt_t > 0.0` | 播 `_hero_anim("hurt")`・同上 |
| 5 | 其余 | 照旧 walk／idle |

- 守卫＝`if sprite.sprite_frames != null and sprite.sprite_frames.has_animation(pa)`（:839）⇒ 占位回退（20 槽・没这两族）拿不到就跳过、`prio_held` 保持 false＝**静默退化为现行为**，⛔ 报错崩（§5 P5 实测）。
- 让路腿＝`if moving and not prio_held:`（:848）＋ `elif not prio_held and not …begins_with("idle") and not …begins_with("attack"):`（:858・**同行替换**旧 :824）。少了后一条，hurt／dash 播完停格的下一拍就被切回 idle（令面 ⚠ 那一支）。
- 递减＝`_hurt_t = maxf(0.0, _hurt_t - Game.FIXED_DT)`（:814）。🔴 E6：⛔ 吃 `_update_anim()` 的形参 `delta`——实测喂进来的 `delta`＝1/60×`Engine.time_scale`(2.0)＝0.0333，拿它递减会让动画比 `speed_scale` 走的表慢一倍。
- 起播一次、同族后续拍不重起：`if sprite.animation != pa:` 里才 `play()`＋`frame = 0`（:841–843）；探针 P3 第二拍专测这条（切换沿计数不变＝没冻在第一格）。

## §5 自证行与小探针

**自证行（新族・⛔ 动既有形制）**：每次真起播印一行
`[SMOKE-ANIM-PLAY] fam=hurt n=1 anim=hurt_up t=42.15`／`fam=dash …`（`player.gd:846`）・只在 `SMOKE != ""` 时印・**不参与任何判据**。

**🔴 ENVBASE 里 `fam=` 行枚＝0 是预期**：`game_main.gd:409` ⇒ `player._immortal = OS.get_environment("SMOKE_DEATH") == ""`＝true，`take_damage` 在 :3146 就 return；dash 又要 relic 上身才置 `_dash_t`。`SMOKE_DIE=1` 管的是敌人 die 条，不是主角无敌。照实登记不假装（令面 §验 的第二分支），真播证据走小探针。

**`SMOKE_ANIM_PROBE=1` 小探针（`player.gd:3548–3683`・`declared := 9`）**：`_ready` 门后 `call_deferred`（:334–335）・形制＝现场快照＋出口统一还原（口径同 `game_main.gd:1509`），连 `Game.rng.state` 一起还（`take_damage` 会吃 `Game.sfx`／`Game.shake` 的抽数・⛔ 漂后续层图＝E1 假红）・全程 `velocity = Vector2.ZERO` 保 `_step_t` 步声相位（AUDIO 门在册）・`_stance_probe = false` 免得探针自造的切换态混进 STANCE 账（⛔ 拿它冒充 V-G2）。

| 段 | 判据 |
|---|---|
| P0 | 在册图集 `sprite_frames` 真有 `hurt_*`／`dash_*`（否则后面全是空心绿） |
| P1 | `_immortal=false` ＋ `take_damage(1,…)` ⇒ `_hurt_t > 0` 且一拍后 `animation.begins_with("hurt_")` |
| P2 | 再一拍（静止态）仍 hurt ⇒ 令面 ⚠ 那支没把它吞回 idle |
| P3 | `_dash_t=0.2` 与 `_hurt_t` 同帧都在 ⇒ **dash 赢**；第二拍切换沿计数不动 ⇒ ⛔ 每帧重起 |
| P4 | `_stance_t=0.2` ＋ `sprite.play(attack)` ＋ `_hurt_t` 置满 ⇒ 仍是 `attack_`（⛔ 被 hurt／dash 切走） |
| P5 | `s_frames.duplicate(true)` 剥掉全部 `hurt*`／`dash*`（实测 `cut=10`）⇒ 落回 `idle_`、计数器不动＝缺族时静默退化不崩 |

出口统一还原 16 样（含 `sprite.sprite_frames`／`Game.rng.state`／`hp`／`_invuln_t`…），并印
`[SMOKE-ANIM-PLAY] done checked=9 declared=9 failed=0 hurt_n=… dash_n=… cut=…`（行首形制⇒SEG collector 计得到一个段）。

## §6 S99H＝票3 验收腿（五趟・全 headless）

腿件＝`_tools/spr99/run_s99h.sh`（面 `08125f19`）・回执＝`logs/s99h_driver.txt`（面 `3678d9a7`・`S99H|VERDICT|绿・硬红枚=0`）・起程钉＝`logs/s99h_pins.txt`（面 `fba3d8c7`）・跑动时段 **15:10:05–15:15:55**

| 闸 | r1 | r2 | r3probe（＋`SMOKE_ANIM_PROBE`） | r4stance（＋`SMOKE_STANCE`） | r5f8（＋`SMOKE_FACING8`） |
|---|---|---|---|---|---|
| 引擎 rc／log 面 | 0／`234be8fc`（125,871B） | 0／`0215d3f7`（124,647B） | 0／`da3606d1`（126,398B） | 0／`080bb1bf`（126,472B） | 0／`a942ea47`（123,604B） |
| E1（`lg_fp9`） | **`a67ff557`** ✓ | **`a67ff557`** ✓ | **`a67ff557`** ✓ | **`a67ff557`** ✓ | **`a67ff557`** ✓ |
| validate problems | 0 ✓ | 0 ✓ | 0 ✓ | 0 ✓ | 0 ✓ |
| `^[ERR]`／`ok=false`／`^[WARNING]` | 0／0／0 ✓ | 0／0／0 ✓ | 0／0／0 ✓ | 0／0／0 ✓ | 0／0／0 ✓ |
| HERO-ATLAS done（承票2） | `checked=5 declared=5 failed=0 real=30 static=0 degenerate=0 static_names=`（空）・等式枚 1 ✓ | 同 ✓ | 同 ✓ | 同 ✓ | 同 ✓ |
| **本票正身** `[SMOKE-ANIM-PLAY] fam=` 行 | **枚 1・hurt=0／dash=1（活体真播＝`anim=dash_up t=105.13`）** | 枚 0（预期・无敌） | **枚 2・hurt=1／dash=1** | 枚 0（预期・无敌） | 枚 1・hurt=0／dash=1（`anim=dash_upright t=9.60`） |
| `[SMOKE-ANIM-PLAY] done` 等式 | 门未开・只登记 | 只登记 | **`checked=9 declared=9 failed=0 hurt_n=1 dash_n=1 cut=10`** ✓・`[ERR] anim-play`=0 ✓ | 只登记 | 只登记 |
| STANCE 在册尺 | — | — | — | `leaks=0` 枚1 ✓・`checked=7 declared=7` 枚1 ✓・`[ERR] stance`=0 ✓・`blocks(idle/walk)=39/32 released=16` ✓ | — |
| FACING8（承票2） | — | — | — | — | `done checked=21 declared=21 failed=0 a2_changes=0` ✓・`[ERR] facing8`=0 ✓ |
| 音频门 | `sfx_keys=22` 枚1 ✓・`cycle=0.3333s/20f` ✓ | ✓ | ✓ | ✓ | ✓ |
| done 段枚 | **11** | **11** | **12**（＝11＋ANIM-PLAY） | **11**（§7.3） | **12**（＝11＋FACING8） |

- done 段集合互比＝`s99h_done_r1.txt`＝`s99h_done_r2.txt`（逐字节等・面 **`a9ec0ce8`**＝**与票2 S99G 那轮同一个面号**⇒ 播放层接线一段没多没少）；r3probe 面 `5898c535`＝11 段＋`[SMOKE-ANIM-PLAY] done checked=9 declared=9`。
- 段名集对在册基准（`_tools/spr98/logs/s98a_envbase.log`）＝11 枚・缺=空・新=空（⛔ 拿「E1 绿」当全绿）。
- **⑥甲 严格版本轮未触发**：五趟 E1 全等 `a67ff557`・`E1-甲|本轮尺性红趟数=0`＝前一轮 `r4stance` 那次的「多走一层」本轮没复现，且 §6b 的 A/B 已证它与 `player.gd` 的面无关（HEAD 面同门两跑也没复现）＝属裁⑥乙的 tick-budget 根修（票4）。分支本身已升级并可判：比基准**全部**指纹行（不是只看前 3 行）・层数差须**恰 1**・追加行 floor 须＝基准末层+1，任一不成立即判**真红**停手。
- 起程钉 7 枚全等（一趟 md5・跑前跑后 `cmp` 等＝实测面≡交付面）：`player.gd=8a93d525`／`assets.gd=c22a45c3`／`game_main.gd=387ec15d`／`hero128_atlas.png=2d96e35f`／`.png.import=457f3272`／`leg_common_v2.sh=ffdc99fc`／`guard_instance.sh=51cb89e3`；另钉 `.ctex=1f92286b`（本票没触发重导）。
- 静态闸：10 枚 ASCII 锚不符=0・计数闸 5 枚全等（`_hurt_t = HURT_ANIM_SEC` 枚=4＝正文 1＋探针 3・其中带注枚=1、`frame = 0` 枚=3＝HEAD 2＋切换沿 1、raw-delta 递减枚=0、`git status` 非 `player.gd` 的 M 枚=0＝**本票只动一枚**）。
- 实例闸五趟 rc=0（`godot 匹配行=0`・⛔ 叠跑）・每趟前后 `godot-exact-ps` 均 0（跑完即退）。
- 净零：新落盘图 added=0・`s99h_face.txt`＝`s99h_face_after.txt`（面 `f39249c0`）・边车 `457f3272` 与 `.ctex 1f92286b` 跑动中未漂・收口 `player.gd` 复验 `8a93d525` ✓。
- **⛔ 本腿不含真窗证据**：画面是否真吃到 hurt／dash 两行、受击手感属真窗票；本腿只证引擎侧 `animation` 名与切换沿。

## §6b S99HAB＝A/B 诊断腿（只诊断・非验收）

用途：证「`SMOKE_STANCE` 门后 E1 多走一层」与 `player.gd` 的面**无关**。腿件＝`_tools/spr99/run_s99h_ab.sh`（面 `8879cd77`）・回执＝`logs/s99h_ab_driver.txt`（`VERDICT|绿・硬红枚=0`）

| 趟 | 面 | E1 | 指纹层枚 | STANCE |
|---|---|---|---|---|
| A | `8a93d525`（票3 现面） | **`a67ff557`** ✓ | 3（＝基准） | `leaks=0` 枚1・`checked=7 declared=7` 枚1・`shots=17` |
| B | `80c90eeb`（HEAD・票3 起程前） | **`a67ff557`** ✓ | 3 | 同上 |
| C | `80c90eeb`（同码第二跑） | **`a67ff557`** ✓ | 3 | 同上 |

- 门＝`ENVBASE + SMOKE_STANCE=1`（与前一轮踩红的 `r4stance` 同码同门）⇒ **现面与 HEAD 面三趟全绿**＝那一层的漂移不是票3 引入的，属主窗裁⑥乙的 tick-budget 根修范围（ENVBASE 挂 `SMOKE_TICK_BUDGET`・⛔ 本票动）。
- 换面纪律＝`backup/` 两枚先验面（`8a93d525`／`80c90eeb` 各现读等）→ 每趟起程 `lg_face` 复验 → 收口必回 `8a93d525`（`FACE-TRACE` 行＋起终各现读一次）・assets／game_main／边车全程未漂・`git status` 仍只 1 枚 M。
- 首起一趟（15:04）在 trip A 的**实例闸**前 HALT（rc=5・⛔ 未进引擎）＝与本窗另一条腿叠跑，闸真拦住了＝`guard_instance.sh` 起作用；该趟无证据产出，重起（15:06）才是上表。归档件＝`logs/s99h_ab_*`（`lg_pre_archive` 记 `moved=0・absent=8`＝首趟没落盘可覆写的件）。

## §7 如实披露（⛔ 藏）

1. **ENVBASE 里 hurt 一次都不触发**（`fam=hurt` 行枚＝0）＝`game_main.gd:409` 把冒烟默认 `_immortal=true`，`take_damage` 在 :3146 就 return，**非本票漏接**；hurt 的正面证据＝r3probe 的 P1（走**真入口** `take_damage(1,…)`・只临时撤无敌、不 mock 置位）。dash 不吃无敌 ⇒ **活体真播已实测到**：本轮 r1 印 `fam=dash n=1 anim=dash_up t=105.13`、r5f8 印 `anim=dash_upright t=9.60`（relic 上身的真玩法路径）・前一轮 `r4stance` 更播了 3 次。
2. **⑥甲 尺性红实录**：前一轮 S99H 的 `r4stance` E1＝`9f929281`（多走一层 floor=3・prefix 全量逐字节等）⇒ 依主窗裁⑥甲判**尺性红・非真红**（证据件已归档＝`logs/s99h_e1_prefix_{base,now}.txt.prev-20261225-151000`）。本轮腿里把它做成**严格版**（比基准**全部**指纹行、层数差**恰 1**、追加行 floor＝基准末层+1；任一不成立＝真红停手），**五趟 E1 全等 `a67ff557`・尺性红趟数＝0**（没踩到）；再加 §6b 的 A/B 三趟（现面 1＋HEAD 面 2・同门同码）全绿 ⇒ 归因＝tick-budget（裁⑥乙根修属票4），与交付面无关。
3. **段枚预期是腿侧错（主窗裁②）**：collector 正则 `^\[SMOKE[A-Z0-9-]*\] done checked=` 只认**行首** `done`，STANCE 的 done 在**行中**（`[SMOKE-STANCE] shots=… done checked=7 declared=7`）⇒ `r4stance` 段枚预期＝**11**（不是 12），其判据由腿内 `ST|` 闸单数（须 1）。⛔ 改 STANCE 输出形制（在册腿在吃）・⛔ 改判据凑绿。
4. **腿件三处自修（起程 HALT／修后重跑・⛔ 未改交付面）**：① 静态锚把 `_hurt_t = HURT_ANIM_SEC` 当须=1，真值 4（正文 1＋探针 P3／P4／P5 各 1）⇒ 拆成 `CNT_SET=4` ＋ 判别锚 `CNT_TDM=1`（带行尾注那一支才是 `take_damage`）；② `r4stance` 段枚预期 12→**11**（主窗裁②＝腿侧预期错）；③ ⑥甲 分支由「只看前 3 行」升级成**严格版**（全量 prefix＋层数差恰 1＋末层+1）。腿面 `51d798bb` → **`08125f19`**（§9）・首起那次在实例闸前 HALT（rc=5・⛔ 未进引擎・无证据落盘）＝与并行的诊断腿叠跑被闸拦住＝闸真起作用。
5. **`--check-only` 不是本票判据**（承票2）：该模式不实例化 autoload，`game_main.gd:231` 会报 `Identifier not found: Game`＝模式限制；真判据走 S99H 引擎趟（problems=0・`^[ERR]`／`ok=false`／`^[WARNING]` 三族归零・`SCRIPT ERROR`＝0）。
6. **⛔ 本腿不含真窗证据**：额度⑲＝0・全 headless，画面是否真吃到 hurt／dash 两行、以及受击手感（震屏／击退与动画同帧感）属真窗票；`[SMOKE-ANIM-PLAY] fam=` 只证**引擎侧 animation 名与切换沿**。
7. **`_hurt_t` 射程＝动画层**：不改无敌帧、不改击退、不改伤害结算（`_invuln_t`／`_knock` 逐字未动）；`dash` 的 `_dash_t` 置位逻辑属在册玩法代码，本票只**读**不写。
8. **存量 stale 指针（非本轮造成）**：`assets.gd:568` 引 `player.gd:507`——HEAD 起 :507 就是 `_on_life_borrow_started` 区的代码，与注释语义不符。本票 ⛔ 动 assets.gd，报主窗裁（改法＝换成引句锚）。
9. **STANCE／AUDIO 连带面**：`_sample_stance()` 的 `blocks(idle/walk)`／`released` 账在 hurt／dash 接入后仍自洽（`leaks=0`）、步行周期等式 `cycle=0.3333s/20f` 与 `sfx_keys=22` 未回潮；真窗步频手感不在本腿射程。
10. **另一处存量 stale 指针（同样非本轮造成）**：`game_main.gd:11871/11873/11854/11855/11858/11889` 那组 A-H1 注释引 `player.gd:2825/2826/2828/2834/2864/2913` 讲「`take_damage` 真入口／护盾整口 return／sigil_ward／打到 0 走 `_die()`／`heal`」，而**票3 起程前**的 `player.gd` 里这些行是「日分享坏档降级／qa 码」探针区（`take_damage` 实在旧 :3109・sigil 支旧 ~:3120）⇒ §1 换算表把它们 +34 也只是机械平移、语义早不靠。⛔ 本票不动别人的件，报主窗裁（改法＝引句优先・同 §7.8）。
11. **`_anim_play_probe` 只在 `SMOKE != ""` 时印行**，不参与任何 `Dev.check` 与段计数；生产（非烟测）跑里它＝false ⇒ 零额外 print、零额外分支开销（除每拍一次 `_hurt_t` 减法）。

## §8 额度自计

- 返工额度＝2（本票内）：已用 **0**（§改 1–4 一次落地・收口前不占返工）；腿件两处起程 HALT＝腿自修，⛔ 计作交件返工。
- 起窗额度⑲＝0 ⇒ 全程 headless・无新 `dungeon_shot*.png`（S99H 净零闸盯）・A/B 诊断腿同门同码。
- 未动 ENVBASE・未动在册尺件／复判件・未动 assets／game_main／图集与边车・未 commit／push／刷冻。

## §9 证据清单（路径・面号现读）

| 件 | 面 | 用途 |
|---|---|---|
| `logs/s99h_pins.txt` | `fba3d8c7` | §1 面账（7 枚钉）・起程即读 |
| `logs/s99h_driver.txt` | `3678d9a7`（9,226B） | S99H 硬闸回执（`S99H|VERDICT|绿・硬红枚=0`・`🔴` 行枚＝0・尺性红趟数＝0） |
| `logs/s99h_r1.log`／`_r2.log`／`_r3probe.log`／`_r4stance.log`／`_r5f8.log` | `234be8fc`（125,871B）／`0215d3f7`（124,647B）／`da3606d1`（126,398B）／`080bb1bf`（126,472B）／`a942ea47`（123,604B） | 五趟引擎原 log（⛔ 剪贴・含 done 行） |
| `logs/s99h_done_r1.txt`＝`_done_r2.txt`／`_done_r3probe.txt` | **`a9ec0ce8`（两趟逐字节等＝与票2 S99G 同面号）**／`5898c535` | §6 段集合互比 |
| `logs/s99h_face.txt`＝`_face_after.txt` | `f39249c0`（两枚等） | 实测面≡交付面 |
| `logs/s99h_deliver_faces.txt` | 15:16:46 一趟取 | 交件面终趟现读（10 枚・含本简报旧面 `6e8dec96`） |
| `logs/s99h_e1_fp_base.txt`／`_fp_now.txt`／`_e1_prefix_base.txt`／`_prefix_now.txt` | — | ⑥甲 严格版取证件（本轮未触发＝分支自检靠 r4stance 前一轮复现过） |
| `logs/s99h_guard_*.txt` | 五趟 rc=0 | 实例闸（⛔ 叠跑） |
| `_tools/spr99/run_s99h.sh` | **`08125f19`** | S99H 验收腿（五趟・跑绿的那份・`bash -n` 过） |
| `_tools/spr99/run_s99h_ab.sh` | `8879cd77` | §6b A/B 诊断腿 |
| `logs/s99h_ab_driver.txt` | 绿・硬红枚=0 | §6b 三趟 E1／层枚／STANCE 闸 |
| `_tools/spr99/backup/player.gd.HEAD-80c90eeb` | `80c90eeb` | 回退路径＋A/B 的 HEAD 装面料 |
| `_tools/spr99/backup/player.gd.face-8a93d525` | `8a93d525` | 票3 现面备份（A/B 收口复原料） |
| 归档（⛔ 未覆写・非本轮证据） | — | `logs/s99h_*.{prev-20261225-145622,prev-20261225-151000}`＝起程 HALT 那次＋主窗读的两红那轮 |

## §10 交件套件（三样・路径）

1. **简报**＝`D:/Create/Game/test-1/production/sprint-52/SPR99_简报_票3_player播放_编程侧_v1.md`（本件・终面由主窗现读；`logs/s99h_deliver_faces.txt` 那趟取面早于 §6/§7/§9 回写＝`6e8dec96`）
2. **面**＝`scripts/player.gd` **`8a93d525`**（3,683 行・191,679B・纯 LF・+175／−2・7 hunk；其余件全部未漂＝`assets.gd c22a45c3`／`game_main.gd 387ec15d`／`hero128_atlas.png 2d96e35f`／边车 `457f3272`／`.ctex 1f92286b`・HEAD 仍 `267cee3`・⛔ commit／push／刷冻）
3. **日志**＝`D:/Create/Game/test-1/_tools/spr99/logs/s99h_driver.txt`（`3678d9a7`・`S99H|VERDICT|绿・硬红枚=0`）＋五趟原 log `s99h_r1.log`／`s99h_r2.log`／`s99h_r3probe.log`／`s99h_r4stance.log`／`s99h_r5f8.log`・附证＝`s99h_ab_driver.txt`（A/B 诊断三趟）

结论＝票3 §改 1–4 全落地＋§验 五趟全绿（E1 不漂・problems=0・done 11 段互比＝与票2 同面号・ANIM-PLAY 9/9/0・STANCE leaks=0・FACING8 21/21）、返工额度 0/2・待主窗判收 → 刷冻结表五十五取（预期只漂 `scripts/player.gd` 一行）。
