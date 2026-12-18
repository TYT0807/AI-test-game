# SPR49・实施单・批3 重拉全套进仓＋idle 切格修正（编程侧）・v1（主理人・12-17 §H454・§H458 终面重写）

- 依据＝§H443–§H453 判收的重拉全套 **20 条**（5 家 × hurt／idle／run→walk／die）＋我亲读 `assets.gd:239-241` 发现的 **idle 槽未切格** 疑点。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**（令＝下一封电）。
- 额度⑲分写：起窗 **1**／返工 **2**。

## 一・素材替换（20 枚・逐字节复制・⛔ re-encode）

| 家 | hurt ←（256×64・4格） | idle ←（512×64・8格） | walk ← run（512×64・8格） | die ←（512×64・8格） |
|---|---|---|---|---|
| beholder | `9622f219` | `47345bd1` | `dcd37a99` | `ee230f94` |
| faerie | `e25b47d5` | `903fa7ce` | `74de46d4` | `1bd1bfc0` |
| minotaur | `8f65e434` | `19b8bdec` | `defa382c` | `a10c63ff` |
| ogre | `51a35300` | `fac990fc` | `d77005c0` | `cdc84191` |
| slime | `bc542215` | `76c3aca5` | `a7b572eb` | `d3d6fb50` |

- 源＝`_tools/spr49_art/ai_relift/out_*/` 下条带（**用 md5 逐枚锚定找件**·⛔ 靠目录名猜）；**锚定非 `_r2` 主目录件**（逐字节同的镜像对・⛔ 取到 `_r2` 目录被当事故）；目标＝同名覆盖 `resources/texture/monsters/<fam>_{hurt,idle,walk,die}.png`。
- ⚠ **run→walk**：AI 线 `_strip_run` 映射到活盘 `<fam>_walk.png`（在册：out_w4 的 run＝活盘 walk md5 同）。
- png 数 **84 不变**（替换）・边车 84 不变（`--import` 刷新）・remains 3 不动・⛔ 动 knight 五枚（`knight_hurt` 0007d22e 照旧）／⛔ 动其它家。
- 改前先备旧 20 张（㊓）。

## 二・代码修正（idle 切格）＋门断言

- 现读 `assets.gd:239-241`：`if idle != null: f.add_animation("idle"); f.add_frame("idle", idle)`＝**整张图 1 帧**。32 代老件 idle 单格无碍；AI 线 5 家（及 knight）idle 条带 4/8 格 ⇒ 运行期 `play("idle")` 会整条一帧显示。
- **请先现读确认**：若另有路径已切格 ⇒ 停报我；若无 ⇒ 照 walk 段同法修：
  `var icell := strip_cell(idle)`；`idle != null and icell > 0` ⇒ rects 逐格 → `_add_anim(f, idle, "idle", rects, MONSTER_WALK_FPS, true)`（fps 8.0 在册・loop true）；否则（单格件）＝保持现形 `add_animation("idle")＋add_frame("idle", idle)`。⛔ 动 walk/die/hurt 三支。
- 门侧新断言（挂 SMOKE-HURT 或 ATTACH 臂・现读计数报我）：有 idle 条带家（`strip_cell>0`）须 `get_frame_count("idle")==格数` ＋ `get_animation_speed("idle")==MONSTER_WALK_FPS` ＋ `loop==true`；单格 idle 家 `frame_count==1`。

## 三・期望（双腿・SMOKE_SEED=12345・9000 尺・SMOKE_HURT=1 probe）

- 两腿 `[ERR]=0`・`problems=0`；不变面：SMOKE-HURT 45/45（分母 6・无件家 15）・ATTACH png=84・R2 18/18・GREY2 9/9・DIE/GSHADOW declared=19・E1 指纹 `f8f948ff`。
- 变面（白名单·按现读报）：五家 die 帧数 4→8・fps 12→24；五家 idle/walk 帧数 4→8；CELL／DUP 行随条带换版；灰版末帧随 die 末格；新 idle 帧数断言行。
- 若出现预期外红（如残尸/灰版断言随 die 末格变）⇒ **停报我**・⛔ 自改预期凑绿。
- 硬序：①代码（idle 切格＋断言）→②20 枚替换→③`--import`→④双腿全套件。churn 对照＝**SPR49B2R 双腿**（e14332f0 面）。

## 四・收口

- 交件带 session 全串＋实测数（双面：替换前/后）→ 我独验 → 判收 ⇒ 我刷冻结表（预期 validate/assets 漂）＋README＋push。⛔ 你动冻结表／git／data.gd。
