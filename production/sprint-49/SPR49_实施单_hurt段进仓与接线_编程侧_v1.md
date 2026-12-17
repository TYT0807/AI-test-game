# SPR49・实施单・hurt 段进仓与接线（编程侧）・v1（主理人・12-17 §H427）

- 依据＝设计实稿 `production/sprint-49/SPR49_设计实稿_受击反应接线_hurt槽_v1.md`（**面 `9d411e7d`**・七条机制条款）・素材 canon＝`_tools/perfectpixel_eval/out_w4/<fam>/_strip_hurt.png`（5 家・256×64・4 格・我刀量尺寸＋md5 见 §一）・帧表窗《hurt 段引擎参数表》在产（到件为参・有出入＝停报我）。
- 🔴 **生效条件（⑭ 成对）**：本票面随电直达即具生效条件・**⛔ 未获电令不得动工**（令＝下一封电，电里点票面现读）。
- 额度⑲分写：起窗 **1**／返工 **2**。改前 pre 备份照㊓（`tmp/SPR49_pre_*.bak`）。

## 一・素材进仓（5 枚・逐字节复制・⛔ re-encode）

| 家 | 落盘名 | md5-8 | 尺寸 |
|---|---|---|---|
| beholder | `beholder_hurt.png` | `6f993d92` | 256×64 |
| faerie | `faerie_hurt.png` | `e2683e0d` | 256×64 |
| minotaur | `minotaur_hurt.png` | `1b852846` | 256×64 |
| ogre | `ogre_hurt.png` | `bf22b691` | 256×64 |
| slime | `slime_hurt.png` | `d173dc36` | 256×64 |

- 落 `resources/texture/monsters/<fam>_hurt.png`；`--import` 腿落 5 枚 .import。**png 78→83・边车 78→83**・remains 3 不动・⛔ 给无件家造 hurt（knight hurt 美术窗在产・另批）。
- 🔴 落仓硬序：**①三脚本改齐（§二/§三/§四）→ ②五枚 png → ③`--import` → ④双腿全套件**・⛔ 倒序。

## 二・assets.gd・`monster_frames()` die 段尾后（:242-253 之后・`_cache[key] = f` 之前）

- `var hurt_strip: Texture2D = _monster_attach(name, "hurt")`；`hcell := strip_cell(hurt_strip)`；`hurt_strip != null and hcell > 0` ⇒ 照 die 段 :243-248 同法装 rect → `_add_anim(f, hurt_strip, "hurt", hrects, float(hrects.size()) * MONSTER_DIE_CELLS_PER_SECOND, false)`（非循环・fps＝格数×3・⛔ 新常量）。
- `hurt_strip != null` 而形制不合 ⇒ `push_warning`（照 :250 同形）且不注册。
- `hurt_strip == null` ⇒ **不注册 hurt 槽**（`has_animation("hurt")==false`・⛔ 单帧回落——设计稿 §二.5 已自纠改口）。
- ⛔ 动 walk／idle／die 三支逐字・⛔ 动 `_cache` 键形。

## 三・slug.gd（三处・⛔ 其余逐字）

1. 新模块 var（`_knock` 族同区）：`var _hurt_on := false`。
2. `take_damage` 尾（现读 `if hp <= 0.0: _die()` 之前）加触发——四条件同真：`hp > 0.0`・`variant != "boss"`・`not _hurt_on`・`sf.has_animation("hurt")`（sf＝`sprite.sprite_frames`）。置 `_hurt_on = true`；时长现读＝`float(sf.get_frame_count("hurt")) / sf.get_animation_speed("hurt")`（speed≤0 或帧数≤1 ⇒ 不触发）；`get_tree().create_timer(hdur, false, true).timeout.connect(...)` 回调只置 `_hurt_on = false`（照 S41 闪白 0.08s 回调同参数形・⛔ 回调内碰 sprite 状态）。
3. `_sync_locomotion`（现读 :154-162）`var target :=` 之前加：
   ```
   if _hurt_on and sf.has_animation("hurt"):
       if sprite.animation != "hurt":
           sprite.play("hurt")
       return
   ```
   （`dead` 早退原行＝die 永不被覆盖；重入不重启由 `not _hurt_on` 守；到期后 `sprite.animation=="hurt"≠idle/walk` 自然回原轨。）
- ⛔ 动 shield 早退支・⛔ 动 `_die()`／die 播放入口・⛔ 新 rng／存档字段。

## 四・validate.gd・新臂 `SMOKE_HURT`＋ATTACH 后缀归类

- 新 env `SMOKE_HURT=1`（挂 `game_main._ready` 同族・独立开关；本批只挂 probe 腿）。
- 新臂：分母＝盘上递归现读 `*_hurt.png`（⛔ 写死家数/家名）；逐家查＝`Assets.monster_frames(fam)`：`has_animation("hurt")` 真・`get_frame_count("hurt") == 格数`（格数＝`strip_cell` 现读该家 hurt 件给）・`get_animation_speed("hurt") == 帧数 × Assets.MONSTER_DIE_CELLS_PER_SECOND`・`get_animation_loop("hurt") == false`。无件家逐家查 `has_animation("hurt")==false`。
- done 行形制照在册：`[SMOKE-HURT] done checked=N declared=N failed=0`（checked==declared・分母现读）。
- ATTACH 腿 P4 后缀归类纳 `_hurt.png`：`png=83`・hurt 类=5・`orphans=0` 须持・`_AT_DECLARED` 照既有惯例随动。
- ⛔ 动任何既有断言语义（R2／R7／DIE／GSHADOW／GREY2／SCALE 各面逐字不动）。

## 五・期望（双腿・SMOKE_SEED=12345・9000 尺・probe 腿加 SMOKE_HURT=1）

- 两腿 `^[ERR]=0`・`problems=0`；probe 有 `[SMOKE-HURT] done checked=declared failed=0`（ctrl 无）。
- 不变面（须逐字同批3）：R2 18/18・RESIDUE 17/17 failed=0・DIE/GSHADOW 19/19・GREY2 9/9・SCALE 6・REMAIN 面（判红=0・只报=15・豁免家=3）・E1 指纹两侧恒 `f8f948ff`。
- 变面（白名单）：ATTACH png 78→**83**（及 hurt 类计数行）・新增 SMOKE-HURT 段行。
- churn 对照基准＝**批3 双腿** `SPR48B3__{ctrl,probe}.log`；⛔ 未解释项。

## 六・收口

- 交件带 session 全串＋实测数（两腿逐项）→ 我独验 → 判收 ⇒ 我刷冻结表（validate/assets/slug 三面预期漂）＋README＋push。⛔ 你动冻结表／git／`data.gd`。
