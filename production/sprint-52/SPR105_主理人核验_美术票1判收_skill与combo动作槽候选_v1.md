# SPR105・主理人核验・美术票1 判收：7 家 `skill`＋`combo` 动作槽候选 14/14 PASS（准落盘终版 md5 表）v1（主理人・01-01）

- 关联令面：`production/sprint-52/SPR105_主理人令_美术票1_七家skill与combo动作槽候选_美术侧_v1.md`（美术审查窗 `8f74513a`）。
- 关联简报：`production/sprint-52/SPR105_简报_美术票1_skill与combo动作槽候选_美术侧_v1.md`（其 §二 demon/dragon 4 行与 §三 demon/dragon 3 张板面号已被本判收件**取代**，一切以本件 §一/§二 表为落盘准据）。
- **总判：PASS（14/14 准落盘）**。判收内容仅为候选本身质量与可复现性；**本票判收时 `resources/` 与 39 冻结 `.gd` 的 png 数/内容仍 0 改动**，正式复制进 `resources/texture/monsters/` 与重导 `.import` 由主窗统一派编程侧在 S105 票2 落盘执行。

## §〇 判收过程与微修代行说明（诚实账・可追溯）

1. **首轮交付**：美术窗交 14 枚候选到 `_tools/spr105_art/cand/`，自述 0 枪、0 引擎、0 Qoder ImageGen、未碰 `resources/`。主窗独立 Python 复算：14 枚尺寸全 256×64、RGBA、无 tRNS（自解 PNG chunk 验证）、α 仅 `{0,255}`、**各自基帧 `<tex>.png` 调色板外颜色全 0**、14 枚 md5-8 与简报首轮表全等、IoU 均值全符。
2. **首轮退回 4 枚的单一原因**：`skeleton_king / knight / zombie / vampire / shadow` 共 **10 枚首轮即判 PASS 并锁 md5**。`demon / dragon` 4 枚动作本身干净，但为凑令面「四边净距 ≥2px」被脚本硬裁了静态基帧外缘列（`TRIM={'demon':(0,60),'dragon':(2,61)}`，demon 删 17px、dragon 删 8px）。而实测现盘 `idle` 第 0 格与 `attack` 第 3 格均**逐像素等于未裁基帧**（`demon` 基帧 `xmax=62`、`dragon` 基帧 `xmin=1, xmax=62`），裁剪导致候选末格与 `idle` 首格产生 17/8 像素翼尖 XOR 跳变，实机切槽时翼尖会闪缩 1–2 列。属主理人令面措辞诱发，责任在主窗口径写严过头。
3. **平台空转与主窗代行微修**：主窗向 `8f74513a` 发 4 枚微修令，第一次回执 `queued`/`opening` 后未起模型回合即转 `cold`（仅 3 个空 hook、`queuedTurnCount=0`）；第二次重投后 7 分钟以上标 `running`/`streaming` 但助手消息 `text=""`、`tools=[]`、`_tools/spr105_art/` 所有文件 mtime 停在首轮未动，平台 `stop_chat_session` 返回 `status="interrupted"`（实证确有活动回合挂死）。为避免无故停摆，主窗在 `stop_chat_session` 确认中断后**亲自代行纯本地参数重建**：
   - 复用美术窗原 `build_spr105.py`（只读导入不改源文件）原 `CFG` 参数、原 `effective_parts`/`compose` 刚体派生逻辑，**唯一改动＝`TRIM={}` 去掉整列硬裁**（写独立脚本 `_tools/spr105_art/scripts/rebuild_4_nocrop_s105.py`）。
   - 在独立临时目录 `tmp/nocrop_r2/r2a` 与 `r2b` **双跑全量构建**：14/14 文件双跑 md5 逐字节全等（R2 复现通过）；并验证去裁后重算的**其余 10 枚与微修前 `cand/` md5 全等**（证明未污染锁定件）后，才只把 4 枚新 png 与 `out/metrics.json` 拷入 `cand/`，并单独重生成 `board_demon.png`、`board_dragon.png`、`board_seq_demon.png` 三张板（其余 6 张板文件未重写且 md5 未变）。
   - 连通口径统一为 **8-邻域**（美术像素斜角相接属正常连接；4-邻域会把斜接翼缘/袍角误算成孤立块）。

## §一 14 枚准落盘终版机检与 md5 全表（主窗独立复算）

机检判据（14/14 全过）：
- 尺寸 `256×64`、RGBA、bit depth 8 / color type 6、无 tRNS；α 集合恰为 `{0, 255}`；`cand/` 恰这 14 枚 png、无 `.import` 无杂件。
- 基帧调色板外颜色 = **0**（14×4 格全 0，RGB 仅取自各自基帧 NEAREST 刚体采样）；8-邻域连通分量 `comps` 每格 = **1**（≥3px 孤立飞片 0、1–2px 飞点亦 0）；桥接 **0px**（全程无桥接）。
- **最外圈画布边线像素 = 0**（`x=0`、`x=63`、`y=0`、`y=63` 上 α=255 像素数 4 格全 0，表中「最外圈」列即合计 0；最小四边净距见「最小净距 px」列 ≥1 不碰边）。`y_bot` 四格恒 61（与基帧差 0，≤2）。
- `skill`↔`idle` 同格 IoU 均值全 ≤0.95（0.6987–0.8979），看得出前摇蓄势而非 idle 复制；`combo`↔`attack` 同格 IoU 均值全落在 0.65–0.92（0.7443–0.8915），且 14 枚均不与现盘 `attack`/`idle` 逐字节复制。
- **末格接缝硬指标（14/14）**：`skill` 第 4 格与 `combo` 第 4 格均**与各自未裁基帧逐像素全等**（XOR=0，`f4_full_eq_base=True`），而基帧 == 现盘 `idle[0]` == `attack[3]`（两家均实测核实，其余 5 家末格同样回中性基帧；现盘 `idle[0]`/`attack[3]` 与基帧关系抽查一致，全 14 枚末格 `y_bot=61` 且机检通过），衔接自然。
- 武器/全部件旋转角上限：CFG 所有部件角度绝对值 max **12°**（`rebuild_4_nocrop_s105.py` 输出 `amax=12.0` 逐家确认）。

| 文件名（`_tools/spr105_art/cand/…`） | md5-8（落盘核对值） | 字节 | 8邻域 comps 4格 | ≥3px飞片 | 最外圈像素 | 最小净距 px | y_bot 4格 | 基帧外色 | skill↔idle IoU | combo↔attack IoU | 版本来源 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `skeleton_king_skill.png` | `8a03a4bd` | 6968 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.8846 | 0.8931 | 锁原样 |
| `skeleton_king_combo.png` | `0a603560` | 5551 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.8711 | 0.8915 | 锁原样 |
| `demon_skill.png` | `3a5f4fde` | 6767 | [1,1,1,1] | 0 | 0 | 1 | [61,61,61,61] | 0 | 0.7801 | 0.8217 | 去裁新值（准落盘） |
| `demon_combo.png` | `26b3cd74` | 6482 | [1,1,1,1] | 0 | 0 | 1 | [61,61,61,61] | 0 | 0.7893 | 0.8229 | 去裁新值（准落盘） |
| `dragon_skill.png` | `4dd713c7` | 5406 | [1,1,1,1] | 0 | 0 | 1 | [61,61,61,61] | 0 | 0.8173 | 0.8425 | 去裁新值（准落盘） |
| `dragon_combo.png` | `932db866` | 5396 | [1,1,1,1] | 0 | 0 | 1 | [61,61,61,61] | 0 | 0.8130 | 0.8440 | 去裁新值（准落盘） |
| `knight_skill.png` | `4cd84c4f` | 4524 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.8432 | 0.8802 | 锁原样 |
| `knight_combo.png` | `4f32fc56` | 4057 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.8381 | 0.8812 | 锁原样 |
| `zombie_skill.png` | `291305d0` | 3654 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.7959 | 0.8149 | 锁原样 |
| `zombie_combo.png` | `6be6684e` | 3766 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.8233 | 0.8494 | 锁原样 |
| `vampire_skill.png` | `c4accc27` | 3378 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.8979 | 0.8969 | 锁原样 |
| `vampire_combo.png` | `a6c7d8c4` | 3479 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.9080 | 0.8822 | 锁原样 |
| `shadow_skill.png` | `fd271dfa` | 3245 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.6987 | 0.7443 | 锁原样 |
| `shadow_combo.png` | `58234cc9` | 3228 | [1,1,1,1] | 0 | 0 | 2 | [61,61,61,61] | 0 | 0.7069 | 0.7568 | 锁原样 |

## §二 目视板判收表（主理人规矩①：9 张全部亲自 Read 目视）

路径前缀：`_tools/spr105_art/boards/`。

| 板文件 | md5-8 | 字节 | 主窗亲自目视结论 |
|---|---|---|---|
| `board_skeleton_king.png` | `aac3fcd0` | 33526 | 拄剑压身/后引/前刺层次可读，剑连握无长杆，披风袍体整片随动，无飞片无裁边。 |
| `board_demon.png` | `ad073048` | 35695 | 去裁后 SKL4/CMB4 右翼尖完整恢复与 IDLE0 同宽；双翼收放与爪势蓄势可辨、combo 右爪反手与 skill 左爪区分，翼根不脱、无飞点。 |
| `board_dragon.png` | `79a20cf1` | 32175 | 去裁后左右翼尖与 BASE/IDLE0 完整一致；颈头绕颈根小角俯仰始终连体不脱，双翼随动干净，SKL/CMB 叙事清楚。 |
| `board_knight.png` | `12c37707` | 26653 | 盾随上身护胸不劈开，剑绕握持点微转刺击方向清楚，与 attack 线有别，无残刃飞片。 |
| `board_zombie.png` | `cc95ce1f` | 25307 | 含胸沉肩→前抓递出可读，双臂与躯干接缝不断，与现盘 attack 姿态可区分，无裁边。 |
| `board_vampire.png` | `276dc819` | 25208 | 立领披风整片随上身平移**从未劈半旋转**，红内衬左右对称无撕裂；抬爪蓄势与前探层次清楚，无细针横线。 |
| `board_shadow.png` | `b19381aa` | 24137 | 骨白眼缝完整水平不闪，暗影收拢下沉与前扑连贯，暗摆无撕裂，调色板内零新增亮紫。 |
| `board_seq_vampire.png` | `95300e43` | 21795 | `IDLE0→WALK0-2→SKILL1-4→ATTACK1-4→COMBO1-4→IDLE0` 连播接缝顺滑，底锚全程稳，披风无断层。 |
| `board_seq_demon.png` | `8141d7ab` | 29289 | 去裁后 `I0→W→S1..S4→A1..A4→C1..C4→I0` 右翼尖全程无 2px 缩跳，SKL2 翼收爪举→SKL3 前探→SKL4 基帧自然接 ATK1，无接缝跳变。 |

## §三 纪律与边界自证

- 本票候选阶段：`resources/` 下所有文件（含 png 与 `.import`）零改动；`monsters/` 仍 121 枚 png；冻结表仍为六十二取 `a88f882a`（39/39 OK，本票未动任何 `.gd`）。
- 微修代行全程 **0 枪**（未调中转站、`LYZM_KEY` 未注入未打印）、**0 次 Qoder ImageGen**、**0 次启动 Godot 引擎**、0 commit/push；`scripts/` 未由主窗/美术窗改动（工作树里 `scripts/` 的改动均属编程侧并行 S105 票1 在飞工作）。
- 主窗复算入口：
  - 一键重建新 4 枚并验锁定 10 枚未变＋重出 3 板：`python -B -W ignore _tools/spr105_art/scripts/rebuild_4_nocrop_s105.py`；
  - 一键独立硬判据核验（14 枚 md5/调色板/α/tRNS/8邻域/最外圈/末格==基帧/IoU/锁定板）：`python -B -I _tools/spr105_plan/verify_art_ticket1.py`（当前 `FAILS: 0, ALL_PASS: True`）。

## §四 准落盘执行要求（转 S105 票2 编程侧令）

1. 将上表 14 枚按原文件名复制到 `resources/texture/monsters/<同名>.png`（**纯新增 14 枚**，⛔ 覆盖既有 `idle/walk/attack/hurt/die` 或基帧，⛔ 新增 `_remains`）。落盘后 `monsters/` png 数应 **121 → 135**，非 knight `_remains` 仍为 0。
2. 落盘后用 Godot 正常导入生成**恰好 14 个新 `.import` 边车**（保留并提交），既有 `.import` 的 tracked diff 必须为 0（若重导改写旧边车须逐字节还原）。
3. 落盘后再核对 14 枚落盘文件 md5-8 与 §一表 **14/14 全等**，并用引擎断言 `Assets.monster_frames(<tex>)` 七家均注册 `idle/walk/attack/hurt/die/skill/combo` 七槽且 `skill`/`combo` 为 4 格、`loop=false`、fps 与 `Assets.MONSTER_ACTION_FPS` 一致。
