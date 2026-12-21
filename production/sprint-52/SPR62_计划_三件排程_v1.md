# SPR62・计划・三件排程（作者令・荐序）・v1（主理人・12-21）

依据：作者「S62 按这个荐序安排下去吧」。S61 未完（T063″ 在跑）——本计划各票**排 T063″ 判收之后**起工，可并行起窗。

## 票1（编程侧・首件）・引擎 ERROR／WARNING 分类白名单（闸缝）

- 背景：`_tools/_template/leg_common.sh:127-135` 零族三枚只数 `^\[ERR\]`／`ok=false`／`^\[WARNING\]`（**游戏侧方括号族**）——对 Godot 引擎打印（`SCRIPT ERROR:`／`ERROR:`／`WARNING:`・无方括号）是盲的（S61 T063′：`live2.log` 引擎 `^ERROR`=9 而三族全绿）。
- 不能直接加 `^ERROR=0`：多趟腿的负测自证会 `push_error("ERROR: [validate] …")`／`ERROR: [bossgram] …`＝有意红证；且 G9 退出账（ObjectDB leaked／resources still in use）只报不判。
- 改：模板 `_tools/_template/leg_common.sh` 增「引擎族」计数（只报）＋**分类白名单**：已知自证前缀（`ERROR: [validate]`／`ERROR: [bossgram]`／G9 退出账二式）→ 白名单；**白名单外**的 `^ERROR:`／`^SCRIPT ERROR` 才计入「引擎族红」。
- 验收：负控（塞一条未知 `ERROR: foo` 必被抓）；以 S61 历史 log（live2 等）为夹具（source_node 8 枚修后应归 0——`boss.gd 02348e26` 已修）；模板 README 补一句；⛔ 动在册腿件（只改模板＋新腿）。
- 不触冻结（仅 `_tools/`）。

## 票2（蒸馏窗・只读提案）・Q4 纹样最小可测定义

- 背景：`SPR47_目视基准裁定` D9「点缀色 ≤2 族＋每单位 ≥1 细节纹样」；`SPR61_票面_质量对照审未量面现读` 判「量纲未定义（几 px 起算／描边接缝算不算／分母按格还是整条）」→ 需先立定义。
- 令：落 `production/sprint-52/SPR62_票面_Q4纹样定义提案_蒸馏窗_v1.md`（≤40 行・只读）：给 2–3 个「最小可测定义」候选（可量口径・含阈值候裁）＋在册素材可否试量（只报数）＋推荐；⛔ 自裁。

## 票3（编程侧・后置）・S60 补词接 UI

- 把 S60 落的 `ATTACKS` 44 招名／`CODEX_BOONS` 4 增益名接进可见面（图鉴页或预告提示；⛔ 动 `menu.gd` boon_seg 被 `player.gd:3267` 锁字的那句）——待票1 判收后另议细节。
