# R114 s452 静态验证口径与实施单

> 本文件只定义静态验证口径与条件化实施顺序，不依赖作者选包，不执行候选接入，也不代表任何生产授权。

## 不变量

- 矩阵：34 = 13 候选 + 14 预览 + 7 证据；候选 SHA-256 13/13。
- 契约状态：就绪 5 / 阻断 7 / 待裁 1；作者票 39/39 未选。
- 闭包：空/单选/全13 = 0/3/17；全13 = 13 候选计划落点 + 4 携带附件。
- 候选专属生产调用 0/13；建议生产落点存在 0/13。

## 静态验证口径

| 验证面 | 方法 | 通过判据 | 当前证据 |
|---|---|---|---|
| 零复制 | 扫描 s452_*.py 的 copy/copytree/copyfile；缺件/坏哈希只用合成字节夹具 | 无复制调用；夹具不来自真实候选包 | OK |
| 矩阵与哈希 | 逐行复算 13 候选 SHA-256、PENDING、目标缺席 | 13/13 一致；0 调用/0 落点 | OK |
| 子集闭包 | 合成空/单选/全13，按矩阵依赖去重 | 0/3/17；全13 13+4 | PLAN-OK |
| 拒绝臂 | 未知/重复/越界/撞名/缺件/坏哈希/落点逃逸/依赖逃逸 | 8/8 强制拒绝 | REJECT-OK |
| crit 分支 | 静态锚定 slug.take_damage 的 crit 形参与伤害数字入口 | true/false 两侧都有可执行验收 | slug.gd:1047,1083 |
| 来源 | 区分闭包携带、工具生成前置、外部切片来源 | timelines/NOTICE/三JSON 各有归属 | 见来源表 |
| 保护面 | 写前写后快照含 README、票、矩阵、契约、冻结表 | changed=[] 且 readme_unchanged=True | 以本车证书为准 |

## crit 真假验收（未来条件化施工）

| 输入 | 静态锚点 | 期望 | 回滚 |
|---|---|---|---|
| crit=true | `scripts/slug.gd:1047` take_damage 形参；`scripts/slug.gd:1083` 伤害数字入口 | 仅真实暴击受击触发 V02；普通受击不触发；不重复伤害数字/火花 | 恢复 slug.gd 与候选 VFX 接线 |
| crit=false | 同一入口的 false 分支 | 完全不触发 V02；保留现有伤害数字与火花路径 | 同上 |

## 生成前置与外部来源（不计入 13+4 闭包）

| 来源 | 类别 | 用途／验收 |
|---|---|---|
| `production/sprint-42/r114_showcase/timeline/timelines.txt` | 工具生成前置 | validator 从 recipes 生成；verify 必需；不是候选也不是矩阵依赖 |
| `production/sprint-42/r114_showcase/vfx/PIXELFX_NOTICE.md` | 随 VFX 携带 | 与 MIT LICENSE 同步携带 |
| `tools/vfx_lab/assets/effects/ui/coin-collect/hard/coin-collect.json` | 切片来源 | V01 帧矩形与 33ms 时长 |
| `tools/vfx_lab/assets/effects/impacts/crit-hit/hard/crit-hit.json` | 切片来源 | V02 帧矩形与 33ms 时长 |
| `tools/vfx_lab/assets/effects/melee/heavy-cleave/hard/heavy-cleave.json` | 切片来源 | V03 帧矩形与 33ms 时长 |

## 条件化实施顺序（不执行）

0. 外部门槛：作者选择与另行施工授权；本文件不代选、不替代授权。
1. 冻结当前树字节快照，确认 README/票/矩阵/契约/冻结表与 Godot=0。
2. 若获授权，先处理已有同类事件槽的音频 A01/A02/A05/A06/A08；逐项注册/重定向并复听导入后 WAV。
3. 再处理阻断音频 A04/A07：先补 Assets.SFX 键与真实调用点，再接候选。
4. A03 始终保持待裁；只有主理人裁后另开施工单。
5. VFX V01—V03：先备 NOTICE/JSON 与 SpriteFrames 加载器，再按拾取、crit=true、K3 重斩入口接线。
6. timeline T01/T02：先由 validator 生成 timelines.txt，再裁 ID/字段映射与 verify；不把生成前置冒充闭包依赖。
7. 每项完成后跑 E1/churn/全门禁；任一漂移即按对应回滚条恢复。
8. 全部完成后重验 13 SHA、5/7/1、39 未选、0 意外调用、冻结表与保护面。

## 13 项验证矩阵

| ID | 源文件 | 状态 | 静态靶点 | 必需验收 |
|---|---|---|---|---|
| A01 | `audio/boss-start.wav` | **就绪** | scripts/assets.gd:17 SFX；scripts/boss.gd:139 入场调用 | 选中后注册/重定向键；入场可播放；E1/churn 不漂 |
| A02 | `audio/coin.wav` | **就绪** | scripts/assets.gd:17 SFX；scripts/pickup.gd:110-118 拾取调用 | 选中后注册/重定向键；拾取可播放；E1/churn 不漂 |
| A03 | `audio/door.wav` | **待裁** | TBD（待裁，不生成施工动作） | 仅列待裁；裁后另行派单 |
| A04 | `audio/footstep.wav` | **阻断** | scripts/assets.gd:17 SFX；scripts/player.gd:520 移动物理步 | 选中后注册键并接入步进时钟；不污染 E1 主流 |
| A05 | `audio/heavy-hit.wav` | **就绪** | scripts/assets.gd:17 SFX；scripts/player.gd:881-884 重击音效 | 选中后注册/重定向键；重击可播放；E1/churn 不漂 |
| A06 | `audio/light-hit.wav` | **就绪** | scripts/assets.gd:17 SFX；scripts/slug.gd:1083-1084 受击调用 | 选中后注册/重定向键；受击可播放；E1/churn 不漂 |
| A07 | `audio/perfect-parry.wav` | **阻断** | scripts/player.gd:1127-1142 完美格挡函数 | 选中后在成功格挡分支播放；保留火花；确定性不变 |
| A08 | `audio/upgrade.wav` | **就绪** | scripts/assets.gd:17 SFX；scripts/game_main.gd:4950-4954,4973 升级调用 | 选中后注册/重定向键；升级可播放；E1/churn 不漂 |
| T01 | `timeline/recipes.json` | **阻断** | scripts/data.gd:123 ATTACKS；scripts/attack_tell.gd:40-73 begin | 先由 validator 生成 timelines.txt（前置，不计入17闭包）；再裁 ID/字段映射；tell/contact/recovery 与 E1 全绿 |
| T02 | `timeline/report.json` | **阻断** | tools/attack_timeline/timeline_validator.py:92-103 verify | 先用 recipes 生成 timelines.txt（生成前置，不计入17闭包）；verify recipes/timelines/report GREEN；不新增运行时依赖 |
| V01 | `vfx/coin-collect.png` | **阻断** | scripts/assets.gd 新增 VFX 加载；scripts/pickup.gd:110-118 拾取事件 | 用 ui/coin-collect/hard/coin-collect.json 切 SpriteFrames；拾取单次播放；携带 LICENSE/NOTICE；有回退 |
| V02 | `vfx/crit-hit.png` | **阻断** | scripts/assets.gd 新增 VFX 加载；scripts/slug.gd:1047 take_damage 与 :1083 crit 伤害入口 | 仅在真实 crit=true 受击分支用 impacts/crit-hit/hard/crit-hit.json 切图；普通受击不触发；携带 LICENSE/NOTICE |
| V03 | `vfx/heavy-cleave.png` | **阻断** | scripts/assets.gd 新增 VFX 加载；scripts/game_main.gd:4776-4809 K3 重斩 | 用 melee/heavy-cleave/hard/heavy-cleave.json 切图增强 Line2D；借刀生命周期不变；携带 LICENSE/NOTICE |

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

## 边界

- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
- 未改生产/票/矩阵/契约/README/冻结表，未代选、未复制导入、未 commit/push、未起链、未运行 Godot。
- 本文件全部为 CONDITIONAL_PLAN；A03 只列待裁。
