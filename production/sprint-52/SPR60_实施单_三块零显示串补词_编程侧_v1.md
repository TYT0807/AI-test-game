# SPR60・实施单・三块零显示串补词（编程侧）・v1（主理人・12-20）

- 依据：`SPR60_设计实稿_三块零显示串补词_v1.md`（词表以该件为准）。
- 🔴 生效条件（⑭ 成对）：本单随电（T060）直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。基线：HEAD `aaba9a0`・冻结表二十五取 `658848d2`。

## 一・改点

1. `scripts/data.gd`（`617c071e`）：
   - `ABYSS_TIERS` 十行各加 `"name": "<名>"`（照设计实稿 §一）；
   - `CODEX_BOONS` 四行各加 `"name": "<名>"`（§二）；
   - `ATTACKS` 顶层 44 行各加 `"name": "<名>"`（§三）；⛔ 给 segments 内嵌段加 name（段行走 `allow_optional=false` 校验口径）。
2. `scripts/validate.gd`（`54b7c5cd`）：
   - `ATTACK_OPTIONAL_FIELDS` += `"name"`；
   - 新断言（入 `_check_abyss` 或就近）：`ABYSS_TIERS` 每行 `name` 非空 String；`CODEX_BOONS` 每行 `name` 非空 String；`ATTACKS` 顶层 44 行每行 `name` 非空 String（段不要求）。
3. `scripts/hud.gd`（`b8781dfb`）：`set_abyss_tier` 的 `"深渊 t%d" % t` → `"深渊 t%d・%s" % [t, String(Data.ABYSS_TIERS[t].get("name", ""))]`（t>0 时）。

## 二・禁项

⛔ 动 `menu.gd` boon_seg 文案（`player.gd:3267` 逐字断言「发现度 · X/4 档」）；⛔ 改任何在册断言；⛔ 给 segments 加 name；⛔ 动其它显示串；⛔ 动 player／boss／slug／game_main／bullet／assets／resources；⛔ 新 rng；⛔ commit／push／刷冻结表（我判收后二十六取）。

## 三・期望与交件

- 标准 ENVBASE 1 腿：E1 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・done 11 段全绿；HITCIRCLE 6/6・BOSSGRAM 18/18・ATTACH png=99・DIE 19/19。
- 交件带实测数（新面号・`git diff --stat`・`[SMOKE] validate problems=0` 行・HUD 深渊档标签新形一条可选）。
- 若探针对不上 ⇒ 停报我（⛔ 自改断言）。
