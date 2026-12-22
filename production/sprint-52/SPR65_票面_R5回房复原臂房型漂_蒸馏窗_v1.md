# SPR65・票2・R5 回房复原臂「房型随趟漂」根因现读 v1（蒸馏窗・只读・只报不判）

现读基＝HEAD `0f89b5d`・扫描瞬间（本面落盘前）`git status --porcelain` 空＝非本窗 0 枚・本件落盘后另计 1 枚・⛔ 动 `scripts/`／`resources/`／冻结表／BOARD／v7／`.import`・⛔ commit／push・⛔ 起引擎・⛔ 判收・⛔ 自裁改・额度⑲ 起窗 1／返工 0（限 2）
依据＝本令（主窗・S65 票2・只读 T078）＋判收面 `production/sprint-52/SPR64_主理人核验_T073判收_v1.md:14`（§二 归因采信＝R5 输入随趟漂・§三 裁⑴ `production/sprint-52/SPR64_主理人核验_T073判收_v1.md:22`＝另立候选票・⛔ 本单追）。承前＝t1 日志 `_tools/spr64/logs/SPR64T73__t1.log:676`（面 `e73a4d93`／920 行）・t2 `_tools/spr64/logs/SPR64T73__t2.log:667`（面 `23adb1a8`／930 行）＝本刀现读 md5 钉路径・⛔ 转录电文面号。

## 一・R5 臂取数面（行号俱本刀现读）
| 处 | 取数（现读行） | 口径 |
|---|---|---|
| 房 a | `scripts/validate.gd:4766` | 进腿瞬间的 `dungeon.current`（`scripts/game_main.gd:4870` 由 `_enter_room` 首行写）＝自动驾驶此刻站在哪房 |
| 去房前 | `scripts/validate.gd:4767`・`scripts/validate.gd:4774` | 只数 `coord==a` **且** `enter` 非空（＝已入画过）的记录 |
| 他房 other | `scripts/validate.gd:4775`・`scripts/validate.gd:4784` | `rooms` 里首个 != a 的键（字典插入序） |
| 去／回 | `scripts/validate.gd:4784`・`scripts/validate.gd:4788` | 两次 `_enter_room`・各后等 24 拍（`scripts/validate.gd:4785`）・回房那次在 `scripts/validate.gd:3756` |
| 回房后 | `scripts/validate.gd:4795`・`scripts/validate.gd:4796` | `layer.get_children()` **全部**子节点・⛔ coord 过滤・⛔ enter 过滤 |
| 判 | `scripts/validate.gd:4807`・`scripts/validate.gd:4798`・`scripts/validate.gd:4808`・`scripts/validate.gd:4811` | 两侧枚数相等且 drift==0・drift 只查 before→after 单向 |

## 二・根因（三条・都在臂的口径与窗内活性・⛔ 生产语义有错）
⑴ 🔴 两侧口径不对称＝去房前要「已入画」・回房后要「全部节点」；而生产侧 `_residue_rebuild`（`scripts/game_main.gd:6995`・`scripts/game_main.gd:4889`）回房时把该房**全部**记录一律补铺（`scripts/game_main.gd:7004`・`scripts/game_main.gd:7003`・⛔ enter 过滤）・且去房那次 rebuild 先把 `_residue_pending` 整队清空只记 `queue_drop`（`scripts/game_main.gd:6998`・`scripts/game_main.gd:6999`）・被清出的记录 `enter` 停在空（创建处 `scripts/game_main.gd:6947`・`scripts/game_main.gd:6909`）・直到下次回到它自己的房才被补铺。⇒ 凡「死在本房而尚未入画」的记录・回房后必多一具。
⑵ 🔴 窗内游戏仍活＝留痕腿全程不关自动驾驶（`scripts/player.gd:116` 默认 false・`scripts/validate.gd:2181` 属别腿・本腿行域 `scripts/validate.gd:3703`→`scripts/validate.gd:4815` 内 `autopilot` 命中 **0**／全文 7 枚）；`_autopilot_move`（`scripts/player.gd:2856`）一拍敏感面＝清场闸 `scripts/player.gd:2858`・贴身 `scripts/player.gd:2867` 与 `scripts/player.gd:2869` → `scripts/player.gd:2871`・游荡向吃 `scripts/player.gd:2880`。⇒ `dungeon.current` 由它决定＝房随趟漂（t1 0,2／t2 0,1）。
⑶ 🔴 回房后那侧 ⛔ coord 过滤＝`scripts/game_main.gd:5129` 经 `scripts/game_main.gd:5142` 异步换房（`scripts/game_main.gd:5269`・`scripts/game_main.gd:5273` 0.22 s 缓入后回调 `_enter_room`）・若那一过门落在第二个 24 拍窗内・回房后数的是**别房**节点而 RT 仍印 `房=a`。

## 三・t1 那枚「多一具」的硬证（现读 `_tools/spr64/logs/SPR64T73__t1.log:676`・本节裸 `:N` 皆该文件磁盘行号）
- 回房门行 :674 之前・`房=0,2` 的留痕行恰 **5** 枚（beholder／slime／faerie／knight／wolf）＝去房前 5；其后到 RT 行 :676 之间只有 **1** 枚＝`goblin`・首印即 `即时`（:675）⇒ 回房后 6。两数之差＝那枚「本房记录而尚未入画」者・且 `即时` 只由 rebuild 产出（全文件命中 1・本刀现读断言）。
- 窗内自动驾驶确在跑＝:673 `[SMOKE-NAV]`（在去房与他房之间）；他房 0,0 门行 3 枚（:668–:670）＝`_enter_room(other)`・回房 0,2 门行 :674。探针杀 side＝R1／R7 两臂在 `scripts/validate.gd:3746`／`scripts/validate.gd:3747` 已收（`scripts/validate.gd:3755` 起于其后）・全日志 NOGHOST 行 38 枚・R5 窗内 **0** 枚 ⇒ 本枚非探针杀。
- 旁证＝KEEP 行 :708：记录数 64・入画枚数 62・未回房 2・队列清空 7（64−2＝62 现读闭合）・⇒ 清队补铺这条路本趟真走过 7 回。
- t2 对照＝`_tools/spr64/logs/SPR64T73__t2.log:667`：房 0,1・去房前 49・回房后 49・复原 true・漂移 0；其回房门行 :665 与 RT 行 :667 之间 `房=0,1` 留痕行 **0** 枚 ⇒ 窗内恰无「本房未入画」记录＝绿。两趟同 seed（t1 :280／t2 :280 俱 `seed=12345`）而房不同（0,2／0,1）⇒ 漂源＝帧时机非种子。

## 四・修法候选与代价（⛔ 本窗自裁）
| 候 | 改法 | 触面 | 代价 |
|---|---|---|---|
| ① 稳口径 | 去房前那侧去掉「`enter` 非空」过滤＝与回房后／rebuild 同口径（数 `coord==a` 全部记录） | `scripts/validate.gd:4774` 一行・在册判据行 | 低・但 R5 从此对「从未入画的记录」不再敏感＝那份敏感性在册已由 R8③ 承当（`scripts/validate.gd:3819`・`scripts/validate.gd:3832`） |
| ② 稳房 | R5 窗内关自动驾驶或冻 `_process` | 触本腿腿序＋`scripts/player.gd:2856` | 高・会改 R1／R7 自动铺杀与 R6 换层的既有行为面（跨臂污染）・且属 `scripts/` 面 |
| ③ 稳快照 | 回房后那侧加 `coord==a` 过滤＋回房后复读 `dungeon.current` 自证未走 | `scripts/validate.gd:4796` 一带 | 低中・只堵⑶ 那条・堵不住⑴ |
| ④ 照记 | 不改判据・在素材账／简报照记「R5 随趟红绿不可复现」 | 零代码 | 零・但额度腿每趟都要人工解释（t1 红 t2 绿） |
- ⛔ 生产侧改法（如 rebuild 只补铺「尚未入画」者）＝改在册留痕语义（`scripts/game_main.gd:6994`・记录常在・节点随房）・且 `enter` 会被覆盖成「即时」（`scripts/game_main.gd:6990`・`scripts/game_main.gd:6976`）⇒ 候裁・本窗不提。

## 五・边界・写盘
- 本件只读勘察・⛔ 动 `scripts/`／`resources/`／冻结表・⛔ 起引擎／跑腿（未实测）・行号与面值俱本刀现读（⛔ 转录）・面值随盘漂・复跑若变即说明盘已动。
- 不可观测项＝日志不印记录创建帧 ⇒「那枚 goblin 究竟哪一帧死的・被哪次 rebuild 清出队列」盘上无直接证据・本件只钉到「回房时被补铺」这一步（`即时`・硬证）；巡检那条另两印＝「失效帧」／「兜底」（`scripts/game_main.gd:6972`）・兜底上界 `scripts/game_main.gd:81`・巡检挂 `scripts/game_main.gd:677`（`scripts/game_main.gd:6954`）。
- 非本窗改动现读＝零（`git status --porcelain` 现读除本件外无另窗件）・本窗未碰。
- 写盘＝本件＋`_tools/spr65/` 本窗两件（`t078_r5_root_cause.py`＋`t078_run_log.txt`）・同目录 `t077_static.py` 系另窗件・本窗未碰・`_tools/` 系 gitignored（`.gitignore:6`）⇒ 只读性以本条写点清单自证・⛔ 拿 `git status` 当 `_tools/` 的证据・额度⑲ 返工计 0／限 2。
