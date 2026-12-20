# SPR57・实施单・清账小票与腿件模板（编程侧）・v1（主理人・12-20）

- 依据：S53 G 通规 G1–G9「模板实物另票候令」；S54 裁语「spawned 4→20 照记不修・改读净缩放列候选」＋「两镜像列候选」（`SPR54_简报_ACT腿补测_编程侧_v2.md` 问二・问三）。
- 🔴 生效条件（⑭ 成对）：本单随电（T046）直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。
- 现读基线：HEAD `16af859`・冻结表二十一取 `bc153cf8`（39/39）。

## 一・三件（同窗一单・互不相交）

### ① G 通规模板实物（`_tools/_template/leg_common.sh`）
把 G1–G9 通规的腿件公共骨架物化成一个可复制模板＋一页用法（`_tools/_template/README.md`，三步上手）：
- guard（起腿前 `tasklist` godot 匹配＝0・rc=0）／APPDATA・LOCALAPPDATA 沙箱目录／TAG ABORT-if-exists（⛔ 覆写旧 log）／rc 捕获／driver・guard・log 命名约定；
- FAMS_DET（确定性族）／FAMS_RUN（通用跑迹族・只报不判）分桶位；G9 引擎退出账只报不判句；`leg_line_cmp` 调用位；面号钉区（开工前现读）。
- 模板带 `--self-test`（dry-run・⛔ 起引擎）：自检 rc=0；**负控**＝故意改一处钉值 ⇒ 自检必红。
- ⛔ 动任何在册腿件（leg_bossgram／leg_t041／leg_t045 等）；只新建 `_tools/` 下件（gitignored）。

### ② `spawned` 日志门改读净缩放（`scripts/game_main.gd`）
- 现读 `:6780` `slug.scale.x > 1.4` → **`slug.display_world_scale() > 1.4`**；同条 `scale=%.2f` 打印值改 `slug.display_world_scale()`（＝改前语义的净显示缩放）。
- 期望：`[SMOKE] spawned` 行数回改前档（4 行量级，非 20）；⛔ 动任何在册断言（validate 内 grep spawned 零命中）。

### ③ `ally.gd` 接触门改半径和（与 S54 Z3 同哲学）
- `scripts/ally.gd:57` `dist < 14.0` → **`dist < 7.0 + 目标世界受击半径`**：target 有 `hit_radius_world()` 用之（slug 族），否则回退 14.0。其余不动（CONTACT_DMG 2.0／_hit_cd 0.6／speed 85）。
- **裁**：`slug.gd` `:509` 停走门 `dist < 14.0` **不改**（运动手感参数・Z3 只裁伤害门）；`slug.gd` `:901` 冲锋胶囊 `width*0.5 + 7.0` **不改**（玩家 r7.0 写死照旧）。

## 二・禁项

⛔ 动 `player.gd`／`boss.gd` 22.0／`ARENA_BREAKS`／`FLOOR_THEMES`／`bullet.gd`／`assets.gd`／`resources/`；⛔ 新 rng 源；⛔ 改在册断言；⛔ commit／push／刷冻结表（我判收后二十二取）。

## 三・期望与交件

- 标准 ENVBASE 1 腿：E1 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・done 11 段全绿（BOSSGRAM 18/18・HITCIRCLE 6/6・ATTACH png=99・DIE 19/19）。
- 若改动引起既有探针差异 ⇒ **停报我**（⛔ 自改断言）。
- 交件带实测数（`[SMOKE] spawned` 行数・模板 self-test 输出＋负控・`git diff --stat`・新面号）。
