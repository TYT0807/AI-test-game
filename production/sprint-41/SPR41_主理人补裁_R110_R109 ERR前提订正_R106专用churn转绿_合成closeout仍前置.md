# SPR41 主理人补裁 R110 — R109 ERR 前提订正、R106 专用 churn 转绿与合成 closeout 前置

> 性质：终局补裁。R110 由本窗现读 `production/sprint-41/` 最大轮次 R109 加 1 派生。
> 采集时次：2026-11-26 23:06:56（本机 +0800）；工作目录 `D:/Create/Game/test-1`。
> 本件只写 `production/sprint-41/` 文档；不写 `.gd`、不改受保护 s20 尺、不起 Godot、不 commit/push、不刷冻结表。
> R109 原文不回改；本件对其错误前提与程序前置作当代覆盖。

## §A 三问总裁

### A. R109 A-②-4：订正后仍判通过

**通过。** 同码比较成立，但 R109 的“基线 0／current 0”特定退化形不成立。下列文本自本件起替代 R109 A-②-4 的该半句，并覆盖 R109 §A 中“baseline 与嵌套面全部 `.log` `[ERR]`=0”的旧读数：

> **ERR 订正文本（R110 定版）**：R106 专用 churn 的 canonical 十面中，baseline 与 current 各含 1 条同码 `[ERR] meta: 武器 wd_cinnifuse 声明了行为位却全为零（行为位＝哑位）`，两侧 ERR 多重集逐字相等，`ok=false` 两侧均为 0。第四条判据为“无非基线新增 ERR”，判 PASS；不得写成“基线=0／current=0”。本容忍只适用于 R106 专用 churn 的同码比较，不放宽核心运行门的 `[ERR]=0`。

### B. 是否必须等 s392：接受本补裁代替，R106 专用 churn 第 6 条转 GREEN

**接受补裁代替，仅限本代。** 本件即 R106 专用 churn 当代结论证件，canonical＝`_tools/spr41_r106/runtime/churn_current/20261126T141556Z/`。s392 首趟不再是翻绿前置；s392 当前无刀体、无证件，未占号，不得补造或把本件改名伪造成 s392 证件。

R109 A-③ 的“维持第 6 条 RED 直至新刀 s392 闭合”自本件起覆盖为：

> **churn 转绿文本（R110 定版）**：维持第 6 条 RED 直至 R110 独立复算补裁落盘；本件落盘后，R106 专用 churn 第 6 条判 GREEN。结论绑定 canonical `20261126T141556Z` 与其 35 件生产树快照；生产码、canonical、比较口径或 E1 正典任一变化，本结论自动失效，须另起一代。

受保护尺 `D:/Create/Game/test-1/_tools/spr40_b/s20_churn_whitelist_verify.py` 保持原形，其旧 `VERDICT=MISMATCH` 留盘作历史见证；不得修改它以凑绿，也不得把旧 MISMATCH 继续当作 R106 专用 churn 的当代结论。

### C. 合成 closeout：仍必需；未在盘，不得谈晋升

**仍必需。** 本窗现读 `D:/Create/Game/test-1/_tools/spr41_r106/_build/freeze_promotion_plan.json`：

- `status=PLANNED_NOT_EXECUTED`；
- `combined_closeout` 当前指向 `_tools/spr41_r106/runtime/r106_final_closeout3.txt`，不是呈请所述的 `r106_final_closeout1.txt`；`closeout1` 与 `closeout3` 均不在盘；
- 盘上只有 `r106_final_closeout_preflight1.txt`／`preflight2.txt`；preflight2 末行为 `R106-RUNTIME-CLOSEOUT INCOMPLETE trip=2 checked=24 declared=24 issues=1`，唯一红格为 `CHECK churn-green FAILED`，指向旧 s20 audit。

churn 转绿后仍须合成 final combined closeout 为 DONE，才能谈晋升；本件不替代该合成件，更不执行晋升。

## §B 独立复算证据

### B-1 canonical 与生产树绑定

- current：`D:/Create/Game/test-1/_tools/spr41_r106/runtime/churn_current/20261126T141556Z/`。
- baseline：`D:/Create/Game/test-1/_tools/spr41_r106/runtime/churn_baseline/`。
- 完整性件：`D:/Create/Game/test-1/_tools/spr41_r106/runtime/churn_compare/20261126T141556Z/current_integrity.txt:1` 逐字为 `CURRENT-INTEGRITY=COMPLETE faces=10/10`；十份 stdout 均非空、十份 stderr 均在盘，current 无 invalid 腿。
- baseline 完整性件同目录 `baseline_integrity.txt` 末行为 `INTEGRITY=COMPLETE`；其两对 seed12345-invalid 日志保留作失败见证，correct-seed 重跑后的十个正式 face 才进入比较。
- current `suite.summary.txt` 十个 face/seed 行齐全，`production_scripts_unchanged=true`、`godot_residual=false`。
- 同目录 `production_scripts.before.md5` 与 `production_scripts.after.md5` 字节相等；本窗再按 after 快照现算盘上 35 件 `.gd`，缺登 0、多登 0、md5 不符 0。
- 本窗 `git log -1`＝`9e301efa17a6cdb0e7c832b0d7b688a605ff3486`；`scripts/` 为 8 M＋1 未追踪。故本结论是**工作树快照代**的 churn 结论，不表述成“相对已提交代码回归”。

### B-2 第一条：断言字段掩码后零漂移

取法：十面剔除 `[S41-W1]` 观测行；保留 `done checked=`／`validate problems=` 等断言行；按 R109 抖动键 `shots/window/moving_window/blocks/released/ticks/dt/ms/frame/len` 掩值，保留键名与断言字段；先后比较有序序列与多重集。

| face | baseline/current 行数 | 有序序列相等 | 多重集相等 | 断言差 |
|---|---:|---|---|---:|
| base | 2/2 | True | True | 0 |
| melee | 3/3 | True | True | 0 |
| stance | 3/3 | True | True | 0 |
| apply | 3/3 | True | True | 0 |
| rng | 2/2 | True | True | 0 |
| sc | 3/3 | True | True | 0 |
| pw | 2/2 | True | True | 0 |
| fp12345 | 2/2 | True | True | 0 |
| fp777 | 2/2 | True | True | 0 |
| fp42 | 2/2 | True | True | 0 |

十面 `sequence equal=True`、`multiset equal=True`、`assertion_delta=0`。

### B-3 第二条：W1 唯一值集合不新增、不置换

| face | baseline/current 次数 | 新增 `(kind,interval)` | 丢失 `(kind,interval)` |
|---|---:|---|---|
| melee | 169/174 | 无 | 无 |
| apply | 16/16 | 无 | 无 |
| rng | 9/9 | 无 | 无 |
| 其余七面 | 0/0 | 无 | 无 |

总次数 194→199，唯一增量是 melee 的 +5 次；次数只披露，不入判据。已知值集无置换。

### B-4 第三条：E1 两问都答

- 种子生效：current summary 与日志均为 `fp12345=12345`、`fp777=777`、`fp42=42`；baseline 同。
- 漂移问：current 三档指纹与 baseline 逐字等，并分别与 `D:/Create/Game/test-1/_tools/spr40_base_r17/fp12345.full_selftest.txt`、`fp777.full_selftest.txt`、`fp42.full_selftest.txt` 首行逐字等。
- 种子问：三档指纹互不相同，`distinct=3`。

### B-5 第四条：ERR 同码多重集

十面 baseline/current 的 ERR 多重集均为同一条 `wd_cinnifuse` 哑位声明，计数均为 1，比较为 True。`ok=false` 两侧均为 0。完整订正文本见 §A-A。

### B-6 内存反证（只构造，不落盘）

| 反证臂 | 构造 | 结果 |
|---|---|---|
| 断言字段 | melee `checked=94` 改 `checked=93` | 掩码后差由 0 变 2，判红 |
| W1 新增 | 加入未知 `(unknown,9.999)` | 新增集非空，判红 |
| W1 置换 | 删去已知 `(shieldbash,0.105)` | 丢失集非空，判红 |
| E1 | 改坏 fp777 指纹一格 | 与正典不等，判红 |
| ERR | 复制同码 ERR 一次 | 多重集不等，判红 |

正反条件齐全；无常量自比较臂。

## §C 合成 closeout 的最小闭合条件

1. 在盘上生成 plan 当前指向的 `D:/Create/Game/test-1/_tools/spr41_r106/runtime/r106_final_closeout3.txt`；若另起编号，须同步现读 plan，不得引用不存在件。
2. 终态必须是 `R106-RUNTIME-CLOSEOUT DONE`，`checked=declared`、`issues=0`；preflight 的 INCOMPLETE 不得当 DONE。
3. churn 格必须引用本件及 canonical `20261126T141556Z`，不得继续把旧 s20 `VERDICT=MISMATCH` 当输入；旧 audit 保留作历史。
4. core executed subset、V-R106-13、V-R106-14、M-B、E1 provenance 各格仍须引用盘上证据并复核 hash；本窗已现读 plan 的 runtime summary、isolation、provenance、static closeout 路径均在盘，isolation 末行为 `done checked=14 declared=14 failed=0`，provenance 首字段为 `status=CONFIRMED`，但**这些不替代 final 合成件**。
5. 合成 DONE 只是晋升必要前置。`freeze_promotion_plan.json` 保持 `PLANNED_NOT_EXECUTED`；四处真源、归档、promote 与冻结表在本窗一律不动。实际晋升仍走作者放行后的主理人收官流程。

## §D 效力边界

- 本裁只销 **R106 专用 churn 第 6 条**，不销整个 R106 runtime，不解除 C 切片生产码停等，不外推到后续生产树。
- 本件不要求为 churn 再跑 Godot；若合成时发现生产码或证据 hash 已漂，立即停止合成并另起一代，不得沿用本 GREEN。
- 本窗未改 `scripts/*.gd`、未改 `D:/Create/Game/test-1/_tools/spr40_b/s20_churn_whitelist_verify.py`、未 commit/push、未刷 `production/sprint-21/SPR21-FROZEN.md5`。
