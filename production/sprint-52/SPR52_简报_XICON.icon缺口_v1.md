# SPR52 简报・XICON 缺口补齐（9 枚 icon_* 提案）

- 授权：主窗令【S53・XICON 缺口补齐】・额度⑲起窗 1／返工 2
- 日期：2026-12-19・执行：美术窗（帧表工坊）・⛔ 动 resources／scripts

## 一・现状

`assets.gd:604 xicon()` 对 9 个 key 落回旧图集（WARNING `[S47-XICON-FALLBACK]`）：
**boots／diamond／face／book／ears／clock／cards／dot／bomb**

既有 `resources/texture/generated/icon_*.png` 共 22 枚（16×16 RGBA），色板 26 色（全量提取自现盘）。旧图集 `道具ui.png` 中对应 9 格为 fallback 源（部分 alpha=229・色数高达 18）。

## 二・出图口径

| 项 | 值 |
|---|---|
| 尺寸 | 16×16 |
| 模式 | RGBA・alpha 只允许 0 或 255（硬边・⛔ 抗锯齿） |
| 色板 | **严格沿用既有 22 枚的 26 色**（⛔ 新造色） |
| 色数/枚 | 2–6（既有枚典型 2–4） |
| 不透明 px/枚 | 49–149（既有枚典型 74–152） |
| 生成脚本 | `_tools/spr53_scene/xicon_scratch/gen_xicons.py` |

## 三・九枚面号（md5-8／sha256-8・皆在 `_tools/spr53_scene/xicon_scratch/`）

| key | 字节 | md5-8 | sha256-8 | opaque px | 色数 | 主色 |
|---|---|---|---|---|---|---|
| clock | 195 | `d49fc9be` | `bebee793` | 149 | 3 | WHITE+BLACK+GOLD |
| face | 173 | `cd77b1df` | `8d73349a` | 121 | 2 | BONE+BLACK |
| dot | 145 | `f5fc9195` | `c9ba5786` | 49 | 3 | ORANGE+BLACK+WHITE |
| boots | 147 | `668f0fe5` | `c4f0c7fb` | 88 | 4 | BROWN+DBROWN+LBROWN+BLACK |
| ears | 153 | `e168540f` | `49b80f60` | 63 | 3 | PURPLE+LPURP+BLACK |
| diamond | 192 | `7957ab64` | `a6ef9112` | 85 | 4 | CYAN+LCYAN+WHITE+BLACK |
| cards | 185 | `5c523350` | `85febb67` | 120 | 4 | WHITE+LGRAY+RED+BLACK |
| bomb | 179 | `6027c316` | `b37108a9` | 86 | 6 | GRAY+LGRAY+BROWN+ORANGE+GOLD+BLACK |
| book | 164 | `8d3d2eac` | `b6271a54` | 120 | 5 | DRED+BONE+LGRAY+GOLD+BLACK |

目视对照板（上＝9 新枚・下＝3 既有枚参考）＝`_tools/spr53_scene/xicon_scratch/_xicon_compare_board.png` 6,256B `c9c16f31`／`cac1e03d`。

## 四・机检

- 尺寸／模式：9/9 全 16×16 RGBA ✓
- alpha：9/9 只含 {0, 255}（硬边）✓
- 色板：9/9 全部色值 ∈ 既有 26 色集合（⛔ 新造色）✓
- 不透明 px：49–149（落在既有枚 74–152 区间附近・dot 偏小属语义使然）

## 五・语义说明（照旧图集 ICON_RECTS 对应格推断）

| key | 语义 | 图形 |
|---|---|---|
| clock | 时钟 | 白底圆＋黑框＋金心＋指针 |
| face | 面容 | 骨白椭圆＋黑眼＋黑嘴＋黑发 |
| dot | 点/粒子 | 橙色实心圆＋黑框＋白高光 |
| boots | 靴子 | 双棕靴＋深棕底＋浅棕高光 |
| ears | 耳/耳机 | 紫双耳罩＋黑头带＋浅紫内衬 |
| diamond | 钻石 | 青菱形＋浅青切面＋白星＋黑框 |
| cards | 卡牌 | 双叠牌（灰背＋白面）＋红菱标记 |
| bomb | 炸弹 | 灰球体＋黑框＋棕引线＋橙金火花 |
| book | 书 | 暗红封面＋骨白页＋灰页线＋金书脊标记 |

## 六・边界与候裁

- ⛔ 本窗未动 resources／scripts・未 commit／push・未起引擎。
- 9 枚皆在 `_tools/spr53_scene/xicon_scratch/` scratch 区・候主窗裁后落 resources 或留待进仓票。
- .import 文件未生成（需 Godot 导入或裁后另票）。
- bomb 色数 6 略高于既有典型（2–4），因引线＋火花需多色；若候嫌可简化。