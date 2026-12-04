# R114 s456 s455 回归锁

> 本车用独立沙盘反证 s455 的首条匹配、checker 表格牙口与保护面；不修改真实作者票或任何受保护文件。

## 当前门

- 结论：GREEN
- first_match：OK
- checker_teeth：OK
- protected：OK
- fixtures／rejects：8/8／12/12
- negative_arms：9/9
- regressions：4/4

## worker 首条反证

- 真实 mutation_arms 正向：12/12 接受
- 真实 mutation_arms 仅第二条命中：0/12 接受
- finally 还原：OK

## 真实保护面基准

- files=482 agents=True import=135 uid=39
- 独立枚举与安全车快照：MATCH

## 九个负臂

| 负臂 | 结论 |
|---|---|
| worker-first-match | NEGATIVE-OK |
| checker-wrong-actual | NEGATIVE-OK |
| checker-wrong-expected | NEGATIVE-OK |
| checker-red-conclusion | NEGATIVE-OK |
| checker-duplicate-arm | NEGATIVE-OK |
| checker-missing-arm | NEGATIVE-OK |
| protect-agents | NEGATIVE-OK |
| protect-import | NEGATIVE-OK |
| protect-uid | NEGATIVE-OK |

## checker 五牙

| 反证 | 结论 |
|---|---|
| checker-wrong-actual | REJECT-OK |
| checker-wrong-expected | REJECT-OK |
| checker-red-conclusion | REJECT-OK |
| checker-duplicate-arm | REJECT-OK |
| checker-missing-arm | REJECT-OK |

## 保护面三族

| 族 | 新增／修改／删除均命中 |
|---|---|
| protect-agents | DETECT-OK |
| protect-import | DETECT-OK |
| protect-uid | DETECT-OK |

## 回归

- s455 worker：fixtures=8/8 rejects=12/12
- s452：`S452-VALIDATION-STATIC MATCH`
- s453：`S453-GATE-STATIC MATCH`
- s454：`S454-CLOSEOUT-STATIC MATCH`
- s455：`S455-SELECTION-INTAKE-STATIC MATCH`

## 边界

- 未修改真实作者选择票，未代选或推断作者意图。
- 未复制、导入或接入候选，未注册 SFX、未切片 VFX、未连接时间线。
- 未改 scripts/scene/resources/project.godot/README/冻结表/AGENTS/矩阵/契约/s443—s455 报告。
- 未运行 Godot、未起链、未联网、未 commit/push、未刷新冻结表。
- 过程披露：首次 apply 曾因把当前 s456 产物计入 s455 保护面得到 483 并自动回滚；已修正为对账排除 s455/s456 两份报告产物，只比较受保护输入。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
