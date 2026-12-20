# SPR55・主理人裁定・Boss 核心出图（美术窗出图票）・v1（主理人・12-20）

- 交付核验（我现读盘 `_tools/spr55_scene/out_bosscores/`）：`strip_boss_pyro_core.png` 200B md5-8 **`73d65497`**（24×32・RGBA8・5 不透明色・bbox 20×30）；`strip_boss_third_core.png` 183B md5-8 **`f1976608`**（24×32・RGBA8・5 色・bbox 14×30）；`_verify_bosscores.log` `008b3ea1`；`gen_bosscores.py` `56b54033`。IHDR 逐字段我另算相符；目视两枚皆硬边像素独石，与现网 core 同族。
- 熔潮 core `73d65497`：**ACCEPTED・定稿**。

## 一・几何偏离四处＝全准

1. 熔潮顶缺口开在顶边 y1–3／x10–13（照字面会留 1px 悬桥成浮盖）——准；
2. 潮线实长 10／12／14px（梯形上收窄，不凑 12 以免咬轮廓）——准；
3. 玄渊渊口留内槽 y4–7、顶边不破（破顶会成双尖触禁线）——准；
4. 玄渊垂痕实 y8–12（自口沿下缘垂下，不浮空腔）——准。

## 二・玄渊垂痕太暗＝返工 1（只重出一枚）

- 观察成立：矿灰 `#39322F`（lum 51.3）落浓墨 `#231C1B`（lum 29.4）上 ≈1.7×，24×32 单格「2 滴垂痕」区分点近乎不可见。
- 裁：痕色换 **`炭木 #6E594B`**（65 槽内・C 族・lum 92.5，对浓墨 ≈3.2×）；其余不动（≤5 色上限不变，替换矿灰槽即可）。
- 只重出 `strip_boss_third_core.png` 一枚；报新 md5-8＋log 面号；出图票返工 1／2。

## 三・命名与后续

- 最终名：`boss_pyro_core.png`（熔潮主宰）／`boss_third_core.png`（玄渊之主）；`strip_` 仅工作名。
- 进仓（复制入 `resources/texture/generated/`＋`--import`＋`assets.gd` GEN_NAMES＋`boss.gd` 按 `codex_id` 选 core）＝两枚定稿后我发编程侧单（排 T036 判收后）。

## 四・返工 1 收讫（12-20）

- `strip_boss_third_core.png` 新面 183B md5-8 **`65ffc8cd`**（痕色＝炭木 #6E594B・5 色・bbox 14×30・半透明 0・越界 0）＝**ACCEPTED・定稿**；log `4b19d85d`；gen `df2ef1d9`；熔潮 `73d65497` 复渲恒等。我现读盘复核 md5/IHDR 符。
- 两枚定稿 → 进仓票 outbox **T041**（→编程侧・排 T036＋T039 之后）。
