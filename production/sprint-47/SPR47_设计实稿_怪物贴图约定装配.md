# SPR47・设计实稿・怪物贴图约定装配（作者令「现在出」§H217③・本件即正典候选）

- 性质：**既有机制的成文法**。不改任何生产代码・不做任何美术件——它把今天只活在 `assets.gd` 注释里的装配约定升为在册口径，并给 S48 探针出规格（落地属编程侧另票）。
- 取数：本件全部行号与数值＝2026-12-13 22:4x 主理人同趟现读——`assets.gd` 5935d1f8／31 310 B／LF 708・`slug.gd` b1b483b3／48 470 B・`data.gd` ac37e52d／48 586 B／LF 835・`resources/texture/monsters/` 目录全量盘点（逐件 md5）。文件若再动，行号按 45 延伸规矩重锚。

## §1・一句话

怪物动画**没有注册表、没有配置、没有门控**——代码按**文件命名约定**在运行期拼路径探文件（`assets.gd:177-181`），有则多帧、无则**静默单帧**。今天全仓只有 goblin／imp 两家满足约定；其余 19 家在册怪走单帧老行为。这个降级**玩家看不出、机检查不到**，本件把它写成法并补牙。

## §2・约定机制本体（正典＝代码・本件为转写）

| 约定 | 内容 | 盘上真源（现读） |
|---|---|---|
| 基帧 | `monsters/<名>.png`・32×32・名须在 `MONSTER_NAMES`（21 枚） | `:110` `MONSTER_TEX_DIR`・`:164-169` 装载环 |
| 走路条带 | `monsters/<名>_walk.png`・横条・**每格 32 px・8 fps・循环** | `:178` 路径拼接・`:111-112` `MONSTER_WALK_CELL/FPS`・`:198-202` 切格 |
| 站定档 | `monsters/<名>_idle.png`・单帧 32×32 | `:206-208` |
| 死亡帧 | **有 idle 则 die 取 idle 帧**，否则落回基帧 | `:210`＋注原文 `:186`「⛔ die 落回旧单帧＝怪一死就换成另一只」 |
| 停走切档 | 站着播 idle、走动播 walk；**无 idle 档的怪早退＝永远播 walk** | `slug.gd:139-150` `_sync_locomotion()` |

两道**静默回退**（本件的立查对象）：
1. 条带缺位 ⇒ `_monster_attach` 返回 null（`:179-180`）⇒ walk 退化为基帧单帧（`:203-205`）——**无 warning、无 log、无门控**。
2. 基帧缺位 ⇒ `monster(name)` 空 ⇒ 落 `white_tex`（`:193-195`）——32 px 白块。今天 21/21 在册基帧俱在，此路暂不可达，但 ENEMIES 配错 tex 名就会走它。

## §3・在册面（2026-12-13 现读盘点）

- `MONSTER_NAMES` 21 名 ⇄ 盘上基帧 png **21/21 齐**、无盘上多件、无缺件。
- 满足约定（条带全套）者仅 2 家：**goblin・imp**——walk 条带实测 128×32＝4 格（整除 ✓）、idle 32×32 ✓、md5：goblin_walk 5f3b1e2f／goblin_idle fdd5a83f／imp_walk 5215ab00／imp_idle 781fbcb6。goblin 四枚 12-13 由美术 r7 批换版并 ACCEPTED（15 指纹零错批）。
- 其余 **19 家＝单帧**。其中经 ENEMIES 复用面受影响者见 §4。

## §4・表层名与工程键的分层（勿混）

`MONSTER_NAMES`／`_walk`／`_idle` 属**工程命名域**，不是玩家可见名。ENEMIES 现读三条通道：
- **游魂图集通道**（`atlas:"slug"`）：rusher／brute／spitter／bomber／elite／boss／splitter／mini ＝ 8 id，走 `slug_frames()`，**不经本约定**（`:134-135` 早退）。
- **六道位复用通道**：jie_shou／tun_sheng→wraith、xiang_hui→skeleton、**dou_zhai→imp**、hui_jin→knight、jing_tong／echo→shadow、fu_dai→zombie、man_lei→plant ＝ 9 id 挂 8 张 tex。⇒ 约定的条带收益**自动辐射**：dou_zhai 因复用 imp 条带而今天就是多帧；映射到无条带 tex 的 7 id 单帧。
- ⚠ 候查一行：contact／direct／fan 三 id **无 tex 无 atlas** ⇒ 按 `slug.gd:136` 缺省 `"goblin"`，若真过 `_frames_for` 会继承 goblin 全套条带（含 idle 切档）。这三条是敌是标记件，本件不断言——列 S48 探针首项查明调用面。

## §5・玩家可感知／不可感知

- **感知得到**：goblin、imp（及 dou_zhai）有 4 帧走路循环＋站定 idle＋死亡定格取站姿；其余怪只有单帧＋代码 bob。
- **感知不到＝风险面**：若哪次改版把 `<名>_walk.png` 改名、删除或漏拷，游戏**照跑、帧表照绿**，画面从多帧退回单帧——玩家只会觉得"这只怪最近不太动了"，机检零信号。这正是本约定与 43 族注三咬合处：`:178` 是运行期字符串拼接，**字面 grep `"goblin_walk.png"` 全仓 0 命中**（本批已实测），字面证据法在这条路径上失明——"引用 0"⛔ 推"未使用"。

## §6・S48 探针规格（口径归本件・实现归编程侧另票）

头形 `[SMOKE-ATTACH]`・挂 `game_main._ready`・env 门控（新开关名候编程侧定，⛔ 撞在册名）・**只读盘点、零新 rng、零新状态**・`done checked=N declared=N` 自证。断言清单（全部可证伪）：

| # | 断言 | 基准现值（本件盘） |
|---|---|---|
| P1 | `MONSTER_NAMES` 每名 `monsters[n] != null` | 21/21 |
| P2 | 盘上每张 `*_walk.png`：名 ∈ MONSTER_NAMES 且宽 % `MONSTER_WALK_CELL` == 0 且格数 ≥ 2 | goblin／imp＝4 格 |
| P3 | 盘上每张 `*_idle.png`：同名基帧在册 | 2/2 |
| P4 | 孤儿反查：`_tools` 外每枚条带／idle 件必有同名基帧；每枚基帧 png 在 `MONSTER_NAMES` | 0 孤儿 |
| P5 | 运行期实测：对每个 ENEMIES id 走 `_frames_for`，报 (id, tex, walk帧数, 有无idle, die源==idle?)；dou_zhai 行必须 walk>1 | 现算、⛔ 抄常数 |
| P6 | white_tex 兜底命中计数（观测腿・只打印不裁决） | 0 |
| P7 | contact／direct／fan 是否实际过 `_frames_for`（查明 §4 候查项） | 待跑 |

oracle 卫生（§H155 尾案教训沿用）：门槛串**只许一处**——探针⛔ 复制生产判定逻辑原文，按**可观测输出**断言；同串多份必致假绿。

## §7・本件裁定的口径（主理人权内・⛔ 候作者）

1. **条带规格升标准**：新怪动画件一律＝ 32 px 格横条／8 fps 循环／idle 单帧／die 自动=idle／10 色索引・硬边・透明底——与 `spr25_art_gen.py` 图集口径同源，一套尺两处分用。
   - **硬边定义订正（§H234 裁①・12-14 生效）**：「硬边」＝**条带 alpha 档 ⊆ 该怪基帧自有 alpha 档、且全条带 ≤2 档**——⛔ 新增基帧没有的半透明档（卡羽化／抗锯齿），**非**「alpha∈{0,255}」二元制（旧 goblin/imp 先例读法作废；shadow 基帧 α90 案为判别例）。基帧自档随盘现读，⛔ 抄档。
2. **约定即正典**：给怪加动画的唯一入口＝按 §2 命名落 png，⛔ 另开注册表、⛔ 改 `:177-181` 拼接语义。
3. **19 家补条带与否**＝美术窗口排期事，S48 命中表是其输入；作者只在成片上看画面。
4. 本件入生产域改动＝**零**（纯文档）；S48 落地票另发，落前面 §5 的静默降级面记**已知未防护**，⛔ 有人拿"没出事"当"有牙"。
