# R114 s453 可证伪只读静态门

> 本门只读验证 s452 口径，并用内存正向/反向变异证明判据不是空转；不依赖作者选包，不执行候选接入。

## 当前门

- 结论：GREEN
- 不变量：13+4；空/单选/全13闭包 0/3/17；crit=true/false；5 来源分层。
- 保护面：票/矩阵/契约/README/冻结表由安全车写前写后快照；Godot=0。

## 正向接受臂

| 合成子集 | 期望 | 实际（选中/闭包/哈希） | 结论 |
|---|---|---|---|
| empty | `ACCEPT` | `0/0/0` | ACCEPT-OK |
| single | `ACCEPT` | `1/3/3` | ACCEPT-OK |
| full | `ACCEPT` | `13/17/17` | ACCEPT-OK |

## 子集拒绝臂

| 变异 | 期望拒绝 | 实际首条 | 结论 |
|---|---|---|---|
| unknown | `subset-unknown` | `subset-unknown:audio/unknown.wav` | REJECT-OK |
| duplicate | `subset-duplicate` | `subset-duplicate:audio/coin.wav` | REJECT-OK |
| out-of-range | `subset-out-of-range` | `subset-out-of-range:14` | REJECT-OK |
| collision | `landing-collision` | `landing-collision:audio/boss-start.wav:audio/coin.wav` | REJECT-OK |
| missing | `dependency-missing` | `dependency-missing:audio/report.json` | REJECT-OK |
| bad-hash | `candidate-hash` | `candidate-hash:audio/coin.wav` | REJECT-OK |
| escape | `landing-escape` | `landing-escape:audio/boss-start.wav` | REJECT-OK |
| dependency-escape | `dependency-escape` | `dependency-escape:../../outside.wav` | REJECT-OK |
| carry-missing | `dependency-missing` | `4/4 rejected` | REJECT-OK |

## 反向变异臂

| 变异 | 期望拒绝 | 实际首条 | 结论 |
|---|---|---|---|
| status | `contract-statuses` | `contract-statuses` | REJECT-OK |
| ballot | `ballot` | `ballot` | REJECT-OK |
| source | `source-missing` | `source-missing:production/sprint-42/r114_showcase/vfx/PIXELFX_NOTICE.md` | REJECT-OK |
| crit | `crit-entry` | `crit-entry` | REJECT-OK |
| readme | `readme` | `readme` | REJECT-OK |
| freeze | `freeze` | `freeze` | REJECT-OK |
| production-call | `production-call` | `production-call:audio/coin.wav` | REJECT-OK |
| zero-copy | `zero-copy-static` | `zero-copy-static:s453_static_gate.py` | REJECT-OK |
| target | `target-exists` | `target-exists:audio/boss-start.wav` | REJECT-OK |

## crit 与来源口径

- crit=true：`scripts/slug.gd:1047` 形参与 `scripts/slug.gd:1083` 伤害入口；未来仅暴击受击触发 V02。
- crit=false：同一入口 false 分支不触发 V02，保留现有表现。
- `timelines.txt` 是 validator 生成前置，不计入 13+4 闭包。
- `PIXELFX_NOTICE.md` 随 VFX 携带；三份 JSON 是外部切片来源。

## 边界

- 未改生产/票/矩阵/契约/README/冻结表，未代选、未复制导入、未 commit/push、未起链、未运行 Godot。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
