# R114 s450 零复制静态落位计划

> 只用合成空/单选/全13子集计算计划；所有动作均为 PLAN_ONLY 或 CARRY_ONLY，不代表作者选择，不复制或导入候选。

## 计划总览

| 合成子集 | 选中 | 依赖闭包 | 候选计划落点 | 仅携带依赖 | 契约状态（就绪/阻断/待裁） | 结论 |
|---|---|---|---|---|---|---|
| 空集 | 0 | 0 | 0 | 0 | 0/0/0 | PLAN-OK |
| 单选 A01 | 1 | 3 | 1 | 2 | 1/0/0 | PLAN-OK |
| 全 13 | 13 | 17 | 13 | 4 | 5/7/1 | PLAN-OK |

## 空集 落位计划

- 空集：无候选落点、无携带依赖、无生产动作。

## 单选 A01 落位计划

| 源文件 | 角色 | 计划落点 | 契约状态 | 动作 |
|---|---|---|---|---|
| `audio/boss-start.wav` | CANDIDATE | `resources/audio/boss-start.wav` | 就绪 | PLAN_ONLY |
| `audio/manifest.json` | DEPENDENCY | `preview://audio/manifest.json` | CARRY | CARRY_ONLY |
| `audio/report.json` | DEPENDENCY | `preview://audio/report.json` | CARRY | CARRY_ONLY |

## 全 13 落位计划

| 源文件 | 角色 | 计划落点 | 契约状态 | 动作 |
|---|---|---|---|---|
| `audio/boss-start.wav` | CANDIDATE | `resources/audio/boss-start.wav` | 就绪 | PLAN_ONLY |
| `audio/coin.wav` | CANDIDATE | `resources/audio/coin.wav` | 就绪 | PLAN_ONLY |
| `audio/door.wav` | CANDIDATE | `resources/audio/door.wav` | 待裁 | PLAN_ONLY |
| `audio/footstep.wav` | CANDIDATE | `resources/audio/footstep.wav` | 阻断 | PLAN_ONLY |
| `audio/heavy-hit.wav` | CANDIDATE | `resources/audio/heavy-hit.wav` | 就绪 | PLAN_ONLY |
| `audio/light-hit.wav` | CANDIDATE | `resources/audio/light-hit.wav` | 就绪 | PLAN_ONLY |
| `audio/manifest.json` | DEPENDENCY | `preview://audio/manifest.json` | CARRY | CARRY_ONLY |
| `audio/perfect-parry.wav` | CANDIDATE | `resources/audio/perfect-parry.wav` | 阻断 | PLAN_ONLY |
| `audio/report.json` | DEPENDENCY | `preview://audio/report.json` | CARRY | CARRY_ONLY |
| `audio/upgrade.wav` | CANDIDATE | `resources/audio/upgrade.wav` | 就绪 | PLAN_ONLY |
| `manifest.json` | DEPENDENCY | `evidence://manifest.json` | CARRY | CARRY_ONLY |
| `timeline/recipes.json` | CANDIDATE | `tools/attack_timeline/approved/recipes.json` | 阻断 | PLAN_ONLY |
| `timeline/report.json` | CANDIDATE | `tools/attack_timeline/approved/report.json` | 阻断 | PLAN_ONLY |
| `vfx/PIXELFX_LICENSE.txt` | DEPENDENCY | `preview://vfx/PIXELFX_LICENSE.txt` | CARRY | CARRY_ONLY |
| `vfx/coin-collect.png` | CANDIDATE | `resources/vfx/coin-collect.png` | 阻断 | PLAN_ONLY |
| `vfx/crit-hit.png` | CANDIDATE | `resources/vfx/crit-hit.png` | 阻断 | PLAN_ONLY |
| `vfx/heavy-cleave.png` | CANDIDATE | `resources/vfx/heavy-cleave.png` | 阻断 | PLAN_ONLY |

## 拒绝臂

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

## 口径与边界

- 34 = 13 候选 + 14 预览 + 7 证据：OK
- 13 SHA、5/7/1、39 未选、0 调用/0 落点：OK
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`
- 独立零复制扫描：OK（缺件/坏哈希只用纯合成音频夹具）
- 未改生产/票/矩阵/契约/README/冻结表，未代选、未接入、未 commit/push、未起链、未运行 Godot。
