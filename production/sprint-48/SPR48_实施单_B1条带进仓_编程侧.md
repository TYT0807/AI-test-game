# SPR48・实施单・B1 条带进仓（六家 12 枚）・编程侧（草稿 v1・候主理人发单）

> 前置＝`production/sprint-48/SPR48_实施单_条带B1_美术窗.md` 交件已过主理人独立判收（12-14・§H234 记数）。本票与 S48 探针趟**并趟执行**：探针先交 P1–P7 命中表（此时六家仍单帧），随后落进仓，再跑一遍探针腿 P2/P3/P4 作进仓后复查——两瞬都要 log，⛔ 只交后瞬。

## 一・进仓清单（12 枚・逐枚对 md5-8 后拷贝）

源＝`_tools/spr47_art/s47_r9_stripsched/out/` → 目标＝`resources/texture/monsters/`：

| 件 | md5-8 | 件 | md5-8 |
|---|---|---|---|
| wraith_walk | 5737d4b6 | wraith_idle | c790076e |
| skeleton_walk | 967d13b8 | skeleton_idle | 3b8a2a6b |
| zombie_walk | fa2bb08a | zombie_idle | ac2dfd60 |
| knight_walk | 12281538 | knight_idle | 294554b8 |
| plant_walk | d53884ab | plant_idle | 41210ab6 |
| shadow_walk | ada2d5cd | shadow_idle | e4b44b8d |

- 拷贝后**逐枚复算 md5 对表**（源⇄目标全等才放行）；⛔ 改名・⛔ 动同名基帧 png・⛔ 动 `hero128_atlas.png`。

## 二・门控（照 SPR48 主票 §三全套）

- `--headless --path . --import` 真跑（新 png+import 落盘）。
- validate `problems=0`・探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0（值形匹配剔自述行）。
- **探针复查腿**：进仓后 P2 应现 walk 条带 **6→8 家**（goblin/imp＋新六家）、P3 idle 同步、P4 孤儿仍 0、P5 表里 wraith/skeleton/zombie/knight/plant/shadow 对应 ENEMIES id 行 walk>1（含六道复用通道：fu_dai→zombie、xiang_hui→skeleton、hui_jin→knight、jing_tong/echo→shadow、jie_shou/tun_sheng→wraith、man_lei→plant）。**逐条命中表两瞬都交**，数值现算⛔ 抄本票。
- E1 指纹 `SMOKE_META_FINGERPRINT=1` 三档不漂移；存盘腿 `--quit-after 3200`；churn 钉 `SMOKE_SEED`。
- 冻结表面：本票⛔ 改 `scripts/*.gd`——若纯进仓趟不动码，FAILED 枚应只来自探针趟本身；逐枚 M 清账照主票口径。

## 三・异常处置

- 进仓后探针 P2/P3/P4 与美术侧交件打架：**以探针实测为准报主理人裁**，⛔ 自改美术件・⛔ 自删件。
- import 报格式拒收：停、交 IHDR 原文报主理人（美术件 bd8/ct6 已过独立核，理论不该发生）。

## 四・禁止

⛔ git 操作候主理人另电（本票只到盘态）⛔ 刷冻结表 ⛔ 把六家之外的件顺手进仓。
