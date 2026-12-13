# SPR45 实施单・编程侧・hero128 接线 **v4**（止血单・**hero128 接线线唯一在册施工单**）

发单人＝主理人・日期＝2026-12-09
唯一权威依据＝`SPR45_主理人核验_hero128接线v3落地.md`（我本轮独立跑出的数与 API 坐实）
**本单自含**：§一·五 已把 20 槽映射契约整表搬进来，⛔ 再去别处找上一代单（上一代施工单里那套 `AtlasTexture.offset` 位移机制**不存在于 4.7.2**、由我作废并按 §14.3 清除）。

---

## 〇、一句话与硬前置

🔴 **一句话**：`AtlasTexture` 在 Godot 4.7.2 没有 `offset`（属性只有 `atlas/region/margin/filter_clip`），`assets.gd:300` 每次调用都在第一帧抛错并中断 ⇒ **20 条动画 0 帧、主角运行时没有画面**。本单把它拆掉、退回**纯 region 接线**，今天回绿。

🔴 **硬前置（P-0）**：动手前先跑一次下面这条，确认你看到的红与我一致——

```
SMOKE=1 SMOKE_SEED=12345 SMOKE_FACING8=1 \
  "D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" \
  --headless --path D:/Create/Game/test-1 --quit-after 1200
```

期望逐字：`[SMOKE-HERO-ATLAS] done checked=5 declared=5 failed=3 real=0 shift_fill=0 same_pair_red=0`・`SCRIPT ERROR` 计数 **20**・`validate problems=0`。对不上就**停手报我**，⛔ 直接开工。

---

## 一、盘上事实（我 12-09 现读・⛔ 拄我号也要现读）

| 件 | 身份 |
|---|---|
| `scripts/assets.gd` | `fe50d5af`／27 150 B／LF 668／CR 0 |
| `scripts/game_main.gd` | `77f672f6`／544 222 B／LF 10 754／CR 10 754 |
| `scripts/player.gd` | `961f30a8`／169 918 B／LF 3 314／CR 0 |
| `resources/texture/hero128_atlas.png` | `55965307`／46 914 B（逐字节＝`production/sprint-44/hero/hero128_atlas_v2.png`）・**本单不许动字节** |

冻结表口径：`assets.gd` 现值 vs `SPR21-FROZEN.md5:3` 的 `8192729d…` ⇒ 已 FAILED，属授权内改动，**照实记、⛔ 刷表**。

### 一·五、20 槽映射契约（本单**自含**・⛔ 再去别处找 v3）

`HERO_ATLAS_ROW`（`assets.gd:253-258`）**保持不动**、逐字如下；本单唯一变化是**取消 offset**，映射与帧数一个字节不改。

| 族 | 朝向 | 图集行 | 取格 | 帧数 | fps | looped | 分级 |
|---|---|---|---|---|---|---|---|
| idle | 全 5 朝向共用 | r0 | **恒 c0**（两帧同格） | 2 | 3.0 | true | 静帧 |
| walk | down | r1 | 恒 c0 | 4 | 12.0 | true | 静帧 |
| walk | up | r2 | 恒 c0 | 4 | 12.0 | true | 静帧 |
| walk | downright／right／upright | **r3** | **c0→c3 逐格** | 4 | 12.0 | true | 真逐帧 |
| attack | 全 5 朝向共用 | r4 | **c0→c3 逐格** | 4 | 12.0 | **false** | 真逐帧 |
| die | 全 5 朝向共用 | r5 | 恒 c0（四帧同格） | 4 | 6.0 | **false** | 静帧 |

- 帧数合计＝5×(2+4+4+4)＝**70**（S2 的锚）・槽数＝4 族 × 5 朝向＝**20**（⛔ 出现 `left/downleft/upleft` 槽名——左侧靠 `player.gd:765` 的 `flip_h` 复用右槽）。
- 真逐帧 **8** 条＝`walk_downright` `walk_right` `walk_upright` ＋ `attack_*` 5 条；静帧 **12** 条＝`idle_*` 5 ＋ `walk_down` ＋ `walk_up` ＋ `die_*` 5。⇒ 这两个数就是 S3/S4 的锚。
- 斜向借 r3 的代价**明写**：3/4 视角看着像纯侧身＝素材现状（作者 12-08 已按「全接、静帧如实标注」裁过）。

---

## 二、`scripts/assets.gd`（五处・全部给句子锚，行号仅作导航）

1. **删崩源**。锚＝`a.offset = Vector2.ZERO if spread else Vector2(offs[col])`（现约 `:300`）。整行删除。
2. **删随之无用的局部量**。锚＝`var offs: Array = HERO_ATLAS_OFF[fam]`（现约 `:293`）。整行删除（留着会吃 UNUSED_VARIABLE 噪声）。
3. **删位移表本体**。锚＝`const HERO_ATLAS_OFF := {` 起、到该块闭合 `}`（现约 `:263-268`），连同其上两行注释（现约 `:261-262`・含「⛔ 我自调（要改先报主理人）」那句）一并删除。**删除＝我裁**，不是你的擅自。
4. **改写注释为真话**。锚＝`## ⇒ 静帧行**不补帧**、靠 \`AtlasTexture.offset\`（同 region・不同 offset）表达呼吸／浮动／下沉；`（现约 `:246-247`）。改成两句：
   - 第一句：`AtlasTexture` 无 `offset`（4.7.2 属性＝atlas/region/margin/filter_clip）・**图集侧不存在逐帧位移机制**；
   - 第二句：静帧行（r0/r1/r2/r5）**如实静止**、靠 S3 点名登记，⛔ 拿位移假装动画；将来若有位移，只可能来自**图集格内烘好的像素**（拼装侧・v5 钩子），不来自代码。
5. **保留**现约 `:248` 那句 ⛔ 清单（`⛔ 生成位移过的像素副本・⛔ 碰 HERO_CELL／_hero_placeholder_tex()／_hero_disp()`），一字不改。

🔴 `_hero_atlas_frames()` 的最终形状＝**只赋 `a.atlas` 与 `a.region`**，其余不碰。`spread` 语义（r3/r4 逐格 c0..c3・其余行恒 c0）**不变**。

---

## 三、`scripts/player.gd`（一处・只改注释）

锚＝`# 帧自身的呼吸／浮动／下沉走 \`AtlasTexture.offset\`（assets.gd・⛔ 复制像素），与本锚点不冲突。`（现约 `:263`）⇒ 改成：`# 图集侧无逐帧位移机制（4.7.2 的 AtlasTexture 没有 offset）・静帧行如实静止（SPR45 v4）。`

🔴 **⛔ 碰这三行**：`sprite.centered = false`・`sprite.offset = Vector2(-64, -118)`・`sprite.scale = Vector2(_hero_scale(), _hero_scale())`。
（说明：`Sprite2D.offset` **确实存在**——我坐实过 `SPRITE2D_has_offset = true`；错的是把它当成 `AtlasTexture` 的属性。脚底锚点 `(-64,-118)` 与图集归一化口径吻合，别顺手"清理"。）

---

## 四、`scripts/game_main.gd`・`_smoke_hero_atlas_probe()`（探针口径重定义・我裁）

### 4-0 先修「静默无覆盖」

锚＝`if _smoke and OS.get_environment("SMOKE_FACING8") != "":` 之下的两行调用（现约 `:315-317`）。
⇒ **`_smoke_hero_atlas_probe()` 挪到 `if _smoke:` 主支无条件调用**；`_smoke_facing8_probe()` 留在 `SMOKE_FACING8` 分支不动。
理由：不设 `SMOKE_FACING8` 时图集探针**一条都不跑也不报错**＝与 S2 想防的「静默拿绿」同族的「静默无覆盖」。这条改完必须能用「不带 `SMOKE_FACING8` 的跑法仍打出 `[SMOKE-HERO-ATLAS]` 行」自证。

### 4-1 S1／S2 不动

S1＝在册＋512×768；S2＝`n_frame == 70 and n_128 == 70 and Assets._cache.has("hero_ph")`。

### 4-2 S3 重写＝**两类分级**（⛔ 再出现 `offset` 字样）

- 对 20 槽逐条动画：相邻帧对里**只要有一对 `region` 不同** ⇒ 该槽计入 `n_real`；**全部相邻对 `region` 相同** ⇒ 计入 `n_static` 并把槽名进 `static_names`。
- 判据：`n_real == 8 and n_static == 12 and n_real + n_static == 20`。
- 输出必须**逐字点名** 12 条静帧槽名（排序后 join）——这是「如实标注」的落盘形态，⛔ 只报一个数。
- 期望在册（我按 `HERO_ATLAS_ROW` 现算的，⛔ 你自调）：
  - `n_real` 8 条＝`walk_downright` `walk_right` `walk_upright`（借 r3）＋ `attack_down` `attack_downright` `attack_right` `attack_upright` `attack_up`（r4）
  - `n_static` 12 条＝`idle_*` 5 ＋ `walk_down` ＋ `walk_up` ＋ `die_*` 5

### 4-3 S4 重写＝**退化判红**（名单制・不用启发式）

- 判红条件＝**4-2 名单里那 8 条真逐帧槽，任一出现相邻帧 `region` 相同**（真动画退化），或 12 条静帧槽里出现 `region` 不同（映射表被改）。
- ⇒ 静帧行的「相邻同 region」**不再判红**（那是素材现状・由 S3 点名）；v3 里那条「同图同位移＝判红・待主理人裁」随之作废。
- 名单**写死在探针里**（`const`/局部 `Array[String]`），⛔ 用运行时从 `HERO_ATLAS_ROW` 反推——反推会让映射表改动悄悄把红变成绿。

### 4-4 S5 尺自检（活体对照・R-45-65）保留

`idle_down` c0/c1 同 region ＝ true・`walk_right` c0/c1 异 region ＝ true ⇒ **一真一假**。修完 §二 第 1 条它应自然转绿；**若仍红＝尺真失效，立刻停手报我**，⛔ 改这条断言自救。

### 4-5 done 行格式（我裁的变更・churn 白名单里请列上）

```
[SMOKE-HERO-ATLAS] done checked=5 declared=5 failed=%d real=%d static=%d degenerate=%d static_names=%s
```

`_HA_DECLARED` 仍＝5。

---

## 五、必须跑的门控（全部要实测数・⛔ 自推）

| # | 跑法 | 期望 |
|---|---|---|
| G1 | `SMOKE=1 SMOKE_SEED=12345 SMOKE_FACING8=1 --quit-after 1200` | `checked=5 declared=5 failed=0 real=8 static=12 degenerate=0`・`SCRIPT ERROR` **0**・`[ERR]` **0**・`ok=false` **0**・`validate problems=0` |
| G2 | 同上・**不带** `SMOKE_FACING8` | 仍必须出现 `[SMOKE-HERO-ATLAS]` 行（自证 §4-0） |
| G3 | `[SMOKE-FACING8] done checked=21 declared=21 failed=?` | 目标 0；**若非 0，逐条把判据原文报我**，⛔ 归并成一句「接线牵连」 |
| G4 | E1 指纹 `SMOKE_META_FINGERPRINT=1` | 与 S44 基线逐字不漂移 |
| G5 | churn（钉 `SMOKE_SEED=12345`・只比断言行） | 只允许 §4-5 那一行格式变；其余漂移如实报 |
| G6 | 实拍 | 先 `menu.start_game()`（菜单层 `layer=200` 会盖住画面）→ 进地窖一层：主角**静止** 1 张＋**attack 进行中** 1 张；再交一张 idle 两帧并排。⛔ 拿尺子图代替目视 |
| G7 | 机读表 | 20 槽 ×（帧数・每帧 `region`・`fps`・`looped`）逐行落盘，附文件 md5 |

---

## 六、⛔ 不许做

1. ⛔ 用 `AtlasTexture.margin` 或**负 origin 的 region** 冒充位移（引擎接受赋值≠行为可依赖・我坐实过 `NEG_REGION_accepted` 但那是越界采样）。
2. ⛔ 在 `player.gd` 挂 `frame_changed` 去改 `sprite.offset` 造呼吸——那是新增运行时状态与时序，与「零新状态」冲突，未经我裁不得做。
3. ⛔ 往 `resources/` 塞任何位移过的像素副本；本批 `hero128_atlas.png` 字节**一个不动**。
4. ⛔ 改任何断言来适配实现；发现口径漏洞就报我（这轮你已经这么做了，S4 那句「待主理人裁」是正确动作）。
5. ⛔ `git commit`／`git push`／刷 `SPR21-FROZEN.md5`。
6. ⛔ 顺手把 `assets.gd` 里 v3 的映射表、`_hero_disp()`、占位页路径改掉——回退路径要原样活着。

---

## 七、下一刀钩子（v5・**⛔ 本批不做**）

等帧表工坊重拼出 `hero128_atlas_v3.png`（网格 4×6・行序逐字不变）之后：die 换 E1/E3/E4、attack 换 C0/C2/C3/C4、位移**烘进格内**（idle 下 ≤10・walk 上 ≤34・**die 若要下沉则 ≤10 px・我 v3 写的 18 超预算 8 px**・r4 左右余 0 ⇒ ⛔ 横向位移）。届时 S3 锚点改「真 13／静 7」并同步 `_HA_DECLARED` 名单。

✅ 一条已被排除的假缺陷：**朝向**。B/C/E 三带目视复核＝**全部朝右**，与 `player.gd:765` 的 `flip_h` 语义一致 ⇒ ⛔ 镜像重拼、⛔ 改 flip 条件。P-3 结。
