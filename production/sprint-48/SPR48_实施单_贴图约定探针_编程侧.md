# SPR48・实施单・怪物贴图约定探针・编程侧（v1）

> 正典前置＝`production/sprint-47/SPR47_设计实稿_怪物贴图约定装配.md` §6（断言面 P1–P7・口径归该件・本票只管落地）。作者 12-14 令「别停」＝本票即刻排程。

## 一・硬前置（🔴）

1. **只读探针**：⛔ 改 `_monster_attach`／`monster_frames`／`_frames_for` 任何语义・⛔ 新增 rng 消费・⛔ 新增持久状态——本票落地面＝validate 侧新函数＋`game_main._ready` 一个 env 门控调用点。
2. **新开关名 `SMOKE_ATTACH=1`**（上岗前全仓 grep 自证不与在册 `SMOKE_*` 撞名，撞即报我改名候裁）。
3. **oracle 卫生（§H155 尾案＋33 教训沿用）**：断言一律打在**可观测输出**（`monsters` 装载面／png IHDR／返回值），⛔ 把 `assets.gd:177-181` 拼接逻辑原文复制进探针——复制即假绿形。
4. 改 `scripts/validate.gd`／`game_main.gd` ⇒ 冻结表 7b3403c0 面会出现新 FAILED 枚＝**批内常态**，⛔ 你刷表（收官我刷）；交件报逐枚 M 清单。

## 二・断言清单（头形 `[SMOKE-ATTACH]`・done checked=N declared=N 自证）

| # | 断言（可证伪形） | 基准现值（12-13 设计实稿盘） |
|---|---|---|
| P1 | `MONSTER_NAMES` 21 枚每名 `monsters[n] != null` | 21/21 |
| P2 | 盘上每张 `*_walk.png`：名∈名单・宽 % 32 == 0・格数 ≥ 2 | goblin／imp 各 4 格（128×32） |
| P3 | 盘上每张 `*_idle.png`：同名基帧在册 | 2/2 |
| P4 | 孤儿反查：条带／idle 件必有同名基帧・每基帧 png ∈ `MONSTER_NAMES`（⛔ 用含「_」过滤的枚举——skeleton_king 假阴性案沿用） | 0 孤儿 |
| P5 | 逐 ENEMIES id 走 `_frames_for` 打印 `(id, tex, walk帧数, 有无idle, die源==idle?)`；**dou_zhai 行须 walk>1**；数值现算 ⛔ 抄常数 | 现算 |
| P6 | `white_tex` 兜底命中计数＝只打印不裁决 | 观测腿 |
| P7 | contact／direct／fan 是否实际过 `_frames_for`（设计实稿 §4 候查项裁决输入） | 待跑 |

## 三・门控套件（每腿 log 落 `_tools/s47_closeout/logs/` 或 S48 专目录・六字段指纹）

- validate `problems=0`・每探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0（**计数用值形匹配、剔除自述行＝53 号口径**）。
- E1 指纹 `SMOKE_META_FINGERPRINT=1` 三档不漂移・存盘腿 `SMOKE_SAVE=1` 必带 `--quit-after 3200`・churn 必钉 `SMOKE_SEED`。
- 探针趟另交：P1–P7 逐条命中表・P7 结论一行（这三条是敌是标记件——交我裁归属）。

## 四・顺带一枚（同批小票）

`production/sprint-47/SPR47_AGENTS订正草稿_v1.md`（现 ?? 面）与下趟台账同批**点名 add**（⛔ -A）；顺带终 push 补腿——我侧 23:5x ls-remote 仍复位＝环境态，你趟握手原文即证源，lease 现锚以你 `ls-remote` 实读为准，被拒即停报我。

## 五・禁止汇总

⛔ 动美术件・⛔ 动 AGENTS 内容・⛔ 自刷冻结表・⛔ 为凑绿改断言・⛔ 把 P7 私自定性（报我裁）。交件同页附「本趟 scripts M 逐枚一句话清账」。
