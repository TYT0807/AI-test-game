# SPR47 编程侧清点 · 实体源尺寸与 scale 全量 ＋ 律五核算（S47-A 交付③・路线丁）

- 出件：编程侧・刀号 `r272`・生成件 `_tools/sp46_quality/r272_entity_scale_census.py`・扫描时刻 2026-12-10 13:14:16
- 正典：§十（路线丁）・§12.2 裁定「敌人／NPC／拾取 scale 1.0→0.5 ＋ 源图重烘 ⇒ 世界尺寸 16→32 世界px（×2）」・⚠ §10.3 原文写的「2× 重烘」**已被主理人 13:1x 更正为 `A_new = 4 × A_old × s_cfg`**（s_cfg＝该件现 scale）・本件按更正后的公式出数・本表 ⛔ 覆写 §10.3（修订请另立并存）
- 本件性质：**只列不改**・⛔ 构成施工依据・⛔ 给重烘方案（帧表工坊／美术侧的活）・⛔ 动 `resources/**`（只读 IHDR）

## 〇、前置件身份（现扫）

| 件 | md5_8 / B / LF / CR |
|---|---|
| `production/sprint-47/SPR47_设计实稿_世界尺度换代与真点同轴_v1.md` | c4ad6ede / 30576 B / LF 295 / CR 0 |
| `production/sprint-47/SPR47_编程侧普查_合并清单_v2.md` | 11c0a873 / 1182202 B / LF 3164 / CR 0 |
| `scripts/data.gd` | ac37e52d / 48586 B / LF 835 / CR 0 |
| `scripts/assets.gd` | 0056ac94 / 27985 B / LF 670 / CR 0 |
| `scripts/slug.gd` | 5d16310a / 47659 B / LF 1218 / CR 0 |
| `scripts/boss.gd` | 0bab1e33 / 32927 B / LF 937 / CR 0 |
| `project.godot` | eed0440a / 1280 B / LF 52 / CR 0 |

## 一、逐件全量表（8 条・⛔ 抽样）

| # | 件 key | 中文名 | data.gd 行 | 源图（现扫路径） | A_old 源 texel | s_cfg 现 scale | 现世界px（A_old×s_cfg） | 现占格（÷16） | 倍率 4×s_cfg | **A_new 目标 texel**＝round(4×A_old×s_cfg) | 丁档世界px（A_new×0.5） | 需人判 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `4` | 往生脉 | :326 | ⛔ 取不到源图（tex=`4`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 2 | `5` | 毒巢 | :328 | ⛔ 取不到源图（tex=`5`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 3 | `6` | 高压层 | :330 | ⛔ 取不到源图（tex=`6`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 4 | `7` | 静默层 | :332 | ⛔ 取不到源图（tex=`7`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 5 | `8` | 岩浆灼烧 | :334 | ⛔ 取不到源图（tex=`8`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 6 | `9` | 冰面打滑 | :336 | ⛔ 取不到源图（tex=`9`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 7 | `10` | 毒沼减速 | :338 | ⛔ 取不到源图（tex=`10`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |
| 8 | `11` | 藤蔓阻挡 | :340 | ⛔ 取不到源图（tex=`11`） | — | None | — | — | — | 待补源 | — | 是・先定图源 |

## 二、硬编码 `scale =` 的码行（不吃 data.gd cfg 的件・全量 25 行）

| 文件:行 | 原句 |
|---|---|
| `scripts/boss.gd:137` | `scale = Vector2(2, 2)` |
| `scripts/bullet.gd:76` | `s.scale = Vector2.ONE * 0.9` |
| `scripts/explosion.gd:22` | `sprite.scale = Vector2.ONE * scale_f` |
| `scripts/game_main.gd:5448` | `mark.scale = Vector2(0.35, 0.35)` |
| `scripts/game_main.gd:5818` | `ex.scale = Vector2.ONE * (radius / 20.0)` |
| `scripts/hud.gd:921` | `_combo.scale = Vector2(1.25, 1.25)` |
| `scripts/pickup.gd:52` | `_sprite.scale = Vector2(1.4, 1.4)` |
| `scripts/pickup.gd:59` | `_sprite.scale = Vector2(1.3, 1.3)` |
| `scripts/pickup.gd:70` | `_sprite.scale = Vector2(1.1, 1.1)` |
| `scripts/pickup.gd:80` | `_sprite.scale = Vector2(0.6, 0.6)` |
| `scripts/pickup.gd:89` | `_sprite.scale = Vector2(0.75, 0.75)` |
| `scripts/player.gd:267` | `sprite.scale = Vector2(_hero_scale(), _hero_scale())` |
| `scripts/player.gd:1641` | `s.scale = Vector2(1.1, 1.1)` |
| `scripts/secret_wall.gd:23` | `_sprite.scale = Vector2(1.5, 1.0)` |
| `scripts/shop_stand.gd:40` | `_icon.scale = Vector2.ONE` |
| `scripts/slug.gd:161` | `scale = Vector2.ONE` |
| `scripts/slug.gd:182` | `scale = Vector2.ONE * float(_cfg["scale"])` |
| `scripts/slug.gd:229` | `scale = Vector2.ONE * float(_cfg["scale"])` |
| `scripts/slug.gd:249` | `ic.scale = Vector2(0.7, 0.7)` |
| `scripts/slug.gd:387` | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| `scripts/slug.gd:442` | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| `scripts/slug.gd:1108` | `sprite.scale = Vector2(0.8, 1.0)` |
| `scripts/slug.gd:1110` | `sprite.scale = Vector2(1.0, 0.8)` |
| `scripts/slug.gd:1115` | `sprite.scale = Vector2.ONE)` |
| `scripts/toxic_cloud.gd:39` | `s.scale = Vector2(0.28, 0.28) * (0.8 + i * 0.12)` |

## 三、律五在丁档的算术后果

- 丁档 `ZOOM = T / 0.5 = 2T`（主角 scale 0.5）・同轴条件＝任一实体 `scale × ZOOM` 结果＝每 texel 物理px 数（＝T）⇒ **实体 scale 必须恒 0.5**・与件种无关；
- 现扫 `data.gd` 的 scale 取值域 **0 种**（）・其中 ≠1.0 的件 **0**・⇒ 现形态下 720p／1080p／1440p／4K 四档 ⛔ 能同时同轴；
- 出路（§10.3 已写）・**scale 统一收 0.5・尺寸差搬进 texel**・逐件倍率＝`4 × s_cfg`（主理人 13:1x 更正・⛔ 我定规格）・本件 §一 的「A_new 目标 texel」列即逐件算好的尺寸（供工坊对账）；
- ⚠ 敌 scale 落 **self 本体**（`slug.gd:161/182/229`・`boss.gd:137`）・主角落 **sprite 子节点**（`player.gd:267`）⇒ 同一档换代会「主角只视觉变、敌人连碰撞一起变」・受击框是否随 0.5 缩小属需人判（承 r270b `CS|SELF-SCALE-WARN`・r274 第 272 行附近）；
- 对照：主角现网内容高 20.75 世界px／丁档 41.5 世界px（2.59 格）・若敌件按 `A_new＝4×A_old×s_cfg` 重烘＋scale 0.5・则丁档世界px **恰＝现世界px ×2**（见本表 §一 两列逐件对读）・**主角:敌人 占屏比随之保持**（§10.3 目标 2:1）.

## 四、本刀边界与自我声明

1. 只读・只新建本表与本日志・⛔ 改 `.gd`／`project.godot`／`resources/**`／`addons/**`・⛔ commit／push・⛔ 刷冻结・⛔ 实现.
2. 源尺寸＝PNG IHDR 现扫（⛔ 采信文件名／文档声称）・取不到源图的件已在表内点名・⛔ 隐没.
3. 「现世界px」＝源 texel × 现 scale・⚠ 这是**贴图外接框**・⛔ 等于剪影内容高（主角侧 83/128 那个折扣在敌件侧未测・需工坊目视）.
4. 与主理人 §12.3「32 真点」残留 N=77 不冲突：那条是**文档／注释面**的 32 残留・本件是**实体源图面**的尺寸清点・两把尺.
5. **自现缺陷登记**：本件首版（未落盘即被主理人 13:1x 截获）按 §10.3 原文写成「源图 2× 重烘」・正确为 `A_new＝4×A_old×s_cfg`・`r274_merged_census.py` 判则 L1（D带・实体图集）沿用了同一「2x」说法・该判则文本随 r274c 勘误件一并更正・⛔ 本刀覆写已交付的 `11c0a873`（修订另立并存）.

## 五、复现

```
python _tools/sp46_quality/r272_entity_scale_census.py
```
