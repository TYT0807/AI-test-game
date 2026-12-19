# SPR53・实施单・XICON 九枚进仓（icon_<key>.png）（编程侧）・v1（主理人・12-19）

- 依据：S53 XICON 缺口补齐——美术窗 9 枚提案（`_tools/spr53_scene/xicon_scratch/`）＋简报 `SPR52_简报_XICON.icon缺口_v1.md`（`3201a5ba`）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・九枚（逐字节复制・⛔ 重编码）

源＝`_tools/spr53_scene/xicon_scratch/icon_<key>.png` → `resources/texture/generated/icon_<key>.png`：

| key | md5-8 |
|---|---|
| clock | d49fc9be |
| face | cd77b1df |
| dot | f5fc9195 |
| boots | 668f0fe5 |
| ears | e168540f |
| diamond | 7957ab64 |
| cards | 5c523350 |
| bomb | 6027c316 |
| book | 8d3d2eac |

- 9 枚皆 16×16 RGBA 硬边；`--import` 生成 9 枚 `.import` 边车。
- ⛔ 动既有 `icon_*.png` 22 枚／其它 generated 件／`scripts/`／monsters png。

## 二・期望

- 9 枚落盘、逐字节同源；`--import` rc=0、9 枚 `.import` 在盘。
- **`[S47-XICON-FALLBACK]` WARNING 应归零**（原 22 枚）——报实测枚数；其余 WARNING 族照报。
- 标准 ENVBASE 回归 1 腿：E1 指纹 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 checked==declared・ATTACH png=99（monsters 不变）。
- 若出现预期外红（如探针因 generated png 枚数变而红）⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数（改前／改后全仓 png 枚数＋回归 raw log md5）→ 我独验 → 判收 → 我 commit＋push（冻结表不动）。
