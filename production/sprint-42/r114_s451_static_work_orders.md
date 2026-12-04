# R114 s451 13 项条件化静态施工单

> 只出条件化计划，不执行施工、不代表作者选择。除 A03 待裁外，每项仅在作者选中且另行授权后开工。

## 总览

- 候选施工单：13；携带附件：4；依赖闭包：17。
- 契约状态：就绪 5 / 阻断 7 / 待裁 1；作者票 39/39 未选。
- 空/单选/全13 闭包：0/3/17；候选计划落点 13，仅携带依赖 4。

## 13 项条件化施工单

| ID | 源文件／计划落点 | 状态 | 缺口 | 条件化文件／函数 | 验收 | 回滚 | 触发 |
|---|---|---|---|---|---|---|---|
| A01 | `audio/boss-start.wav`<br>`resources/audio/boss-start.wav` | **就绪** | Assets.SFX 无候选专属键/重定向 | scripts/assets.gd:17 SFX；scripts/boss.gd:139 入场调用 | 选中后注册/重定向键；入场可播放；E1/churn 不漂 | 恢复 assets.gd/boss.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| A02 | `audio/coin.wav`<br>`resources/audio/coin.wav` | **就绪** | Assets.SFX 无候选专属键/重定向 | scripts/assets.gd:17 SFX；scripts/pickup.gd:110-118 拾取调用 | 选中后注册/重定向键；拾取可播放；E1/churn 不漂 | 恢复 assets.gd/pickup.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| A03 | `audio/door.wav`<br>`resources/audio/door.wav` | **待裁** | 过门是否新增音效槽待主理人裁 | TBD（待裁，不生成施工动作） | 仅列待裁；裁后另行派单 | 不执行 | PENDING RULING |
| A04 | `audio/footstep.wav`<br>`resources/audio/footstep.wav` | **阻断** | 既有 sfx_footstep.wav 无 Assets.SFX 键/调用 | scripts/assets.gd:17 SFX；scripts/player.gd:520 移动物理步 | 选中后注册键并接入步进时钟；不污染 E1 主流 | 恢复 assets.gd/player.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| A05 | `audio/heavy-hit.wav`<br>`resources/audio/heavy-hit.wav` | **就绪** | Assets.SFX 无候选专属重击键 | scripts/assets.gd:17 SFX；scripts/player.gd:881-884 重击音效 | 选中后注册/重定向键；重击可播放；E1/churn 不漂 | 恢复 assets.gd/player.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| A06 | `audio/light-hit.wav`<br>`resources/audio/light-hit.wav` | **就绪** | Assets.SFX 无候选专属受击键 | scripts/assets.gd:17 SFX；scripts/slug.gd:1083-1084 受击调用 | 选中后注册/重定向键；受击可播放；E1/churn 不漂 | 恢复 assets.gd/slug.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| A07 | `audio/perfect-parry.wav`<br>`resources/audio/perfect-parry.wav` | **阻断** | 完美格挡路径只有火花、无音效槽 | scripts/player.gd:1127-1142 完美格挡函数 | 选中后在成功格挡分支播放；保留火花；确定性不变 | 恢复 player.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| A08 | `audio/upgrade.wav`<br>`resources/audio/upgrade.wav` | **就绪** | Assets.SFX 无候选专属升级键 | scripts/assets.gd:17 SFX；scripts/game_main.gd:4950-4954,4973 升级调用 | 选中后注册/重定向键；升级可播放；E1/churn 不漂 | 恢复 assets.gd/game_main.gd；删除新 .wav.import | IF SELECTED + AUTHORIZED |
| T01 | `timeline/recipes.json`<br>`tools/attack_timeline/approved/recipes.json` | **阻断** | 生产 ATTACKS 不消费 recipe；timelines.txt 是生成前置、不在17闭包 | scripts/data.gd:123 ATTACKS；scripts/attack_tell.gd:40-73 begin | 先由 validator 生成 timelines.txt（前置，不计入17闭包）；再裁 ID/字段映射；tell/contact/recovery 与 E1 全绿 | 恢复 ATTACKS/AttackTell；移除 generated timelines/approved 文件 | IF SELECTED + AUTHORIZED |
| T02 | `timeline/report.json`<br>`tools/attack_timeline/approved/report.json` | **阻断** | 工具 verify 还需 timelines.txt；它是生成前置、不计入17闭包 | tools/attack_timeline/timeline_validator.py:92-103 verify | 先用 recipes 生成 timelines.txt（生成前置，不计入17闭包）；verify recipes/timelines/report GREEN；不新增运行时依赖 | 移除 generated timelines/approved 文件；恢复工具输出目录 | IF SELECTED + AUTHORIZED |
| V01 | `vfx/coin-collect.png`<br>`resources/vfx/coin-collect.png` | **阻断** | 候选是精灵表；生产无切片/SpriteFrames 加载器 | scripts/assets.gd 新增 VFX 加载；scripts/pickup.gd:110-118 拾取事件 | 用 ui/coin-collect/hard/coin-collect.json 切 SpriteFrames；拾取单次播放；携带 LICENSE/NOTICE；有回退 | 移除 SpriteFrames/.import；恢复原拾取表现 | IF SELECTED + AUTHORIZED |
| V02 | `vfx/crit-hit.png`<br>`resources/vfx/crit-hit.png` | **阻断** | 候选是精灵表；通用 spark 不区分暴击 | scripts/assets.gd 新增 VFX 加载；scripts/slug.gd:1047 take_damage 与 :1083 crit 伤害入口 | 仅在真实 crit=true 受击分支用 impacts/crit-hit/hard/crit-hit.json 切图；普通受击不触发；携带 LICENSE/NOTICE | 移除 SpriteFrames/.import；恢复原伤害数字与火花路径 | IF SELECTED + AUTHORIZED |
| V03 | `vfx/heavy-cleave.png`<br>`resources/vfx/heavy-cleave.png` | **阻断** | 候选是精灵表；K3 当前用 Line2D | scripts/assets.gd 新增 VFX 加载；scripts/game_main.gd:4776-4809 K3 重斩 | 用 melee/heavy-cleave/hard/heavy-cleave.json 切图增强 Line2D；借刀生命周期不变；携带 LICENSE/NOTICE | 移除 SpriteFrames/.import；恢复 Line2D | IF SELECTED + AUTHORIZED |

## 4 项携带附件

| 源文件 | 用途 | 条件化落位／验收 | 回滚 |
|---|---|---|---|
| `audio/manifest.json` | 音频来源声明 | 随选中音频携带；具体生产落点待裁（计划标记 `preview://audio/manifest.json`） | 移除携带文件，恢复交付包 |
| `audio/report.json` | 音频验收报告 | 随选中音频携带；具体生产落点待裁（计划标记 `preview://audio/report.json`） | 移除携带文件，恢复交付包 |
| `manifest.json` | 34 件包总清单 | 作为 evidence 携带，不进入 res://（计划标记 `evidence://manifest.json`） | 移除 evidence 副本 |
| `vfx/PIXELFX_LICENSE.txt` | Pixelfx MIT 许可证 | 随选中 VFX 携带；NOTICE 同步（计划标记 `preview://vfx/PIXELFX_LICENSE.txt`） | 移除许可证副本，停止 VFX 接入 |

## 生成前置与外部来源（不计入 13+4 闭包）

| 来源 | 类别 | 用途／验收 |
|---|---|---|
| `production/sprint-42/r114_showcase/timeline/timelines.txt` | 工具生成前置 | 由 validator 从 recipes 生成；verify 必需；不是候选也不是矩阵依赖 |
| `production/sprint-42/r114_showcase/vfx/PIXELFX_NOTICE.md` | 随 VFX 携带 | 与 MIT LICENSE 同步携带 |
| `tools/vfx_lab/assets/effects/ui/coin-collect/hard/coin-collect.json` | 切片来源 | V01 SpriteFrames 帧矩形与 33ms 时长来源 |
| `tools/vfx_lab/assets/effects/impacts/crit-hit/hard/crit-hit.json` | 切片来源 | V02 SpriteFrames 帧矩形与 33ms 时长来源 |
| `tools/vfx_lab/assets/effects/melee/heavy-cleave/hard/heavy-cleave.json` | 切片来源 | V03 SpriteFrames 帧矩形与 33ms 时长来源 |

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
- 所有条目仅为 CONDITIONAL_PLAN；A03 只列待裁，无施工动作。
- 未改生产/票/矩阵/契约/README/冻结表，未代选、未复制导入、未 commit/push、未起链、未运行 Godot。
