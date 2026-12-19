# SPR54・简报 v2・T035・ACT 腿补测（问一 准起）・编程侧 v2（12-20）

- 承接＝`SPR54_简报_碰撞框与世界尺度对齐_编程侧_v1.md`（`7b813397`・**已由主窗判收 PASS 闭案**・入库 `1876c7c`・冻结表十八取 `d55c99ce`）・⛔ 回改 v1（铁律③ append-only）・本件另立 v2。
- 令＝主窗 12-20 电五问裁・问一＝**准起 ACT 腿 1 趟（返工 1）＝验证 scale 接线改动未影响三动作**・问二～问五 照记（见 §四）。
- 🔴 本件＝交件候验・判收权在主窗・⛔ 本窗自宣通过・⛔ 改任何码・⛔ 刷表／commit／push／动 index。

## 一・结论摘要（问一 的正面答案）

| 项 | 实测 | 出处 |
|---|---|---|
| ACT 段在册三元组 | `[SMOKE-ACT-TRIG] done checked=31 declared=31 failed=0 自校验=是`・逐字命中=1 | driver `HC54A|ACT` |
| 臂面 | `判=红`=0・`红=非零`=0・UNEXECUTED=0・`^[ERR]`=0・`ok=false`=0・`problems=0`（恰 1 行）・`SCRIPT ERROR`／`Parse Error`／`Compile Error`／`Identifier not found` 皆 0 | driver `HC54A|METRIC|`／`COUNTER` |
| **逐字段对照控制腿** | ACT 族 29 行＝**26 行逐字全等**・3 行不等（共 4 个字段）・行身份增减 key 种=0・两腿 key 种皆 22 | `logs/SPR54ACT__actdiff_a1.txt`（`AD54|`） |
| A8 事件面 | 置闩事件枚 17==17・digest `90a45362`==`90a45362`（差枚 0） | driver `HC54A|A8分账` |
| A10 在册判据件 | `a10_judge.py`（`460c2e12`）rc=0・三行齐・不合枚=0・甲 受击占线拍=0・乙 ts=1.0 模型 30.00／实测 29／尾 +2.00 拍 | `logs/SPR54ACT__a10judge_a1.txt` |
| 相位不变量 | 丙 相位账两遍全等=是・windup 两遍 27/27・active 起点两遍 27/27・time_scale 链 2.0→1.0→2.0 逐字回原值・窗口拍数 2.0 遍=40／1.0 遍=42（==控制） | 同上 |
| 三动作槽面 | 家集 5 家・三槽件枚 15・A1 五行・A1b 无件家 16／有件家 5・皆逐字==控制（⛔ 素材面未被本票动＝`assets.gd 46c0f1c2` 未漂） | driver `HC54A|ACT|` 全列 |
| Z5 新段交叉复算 | 对**本腿 log** 跑 `hc_gate.py`＝`VERDICT|绿・硬门枚=14・红枚=0・覆盖=37`（比值全族 0.5625・隔空 0・视觉高 32.0×cfg・接线 self==cfg∧sprite==系数） | `logs/SPR54ACT__hcgate_a1.txt` |
| E1 | 本腿 `6d800c27`==控制 a1 腿 `6d800c27`（ACT env 自有面）・≠主尺口 `a67ff557`（env 差异＝⛔ SMOKE_DIE／RESIDUE／ATTACH 未开・母本在册已记・只报） | driver `HC54A|METRIC|` |
| 沙箱 | 真档新于起程枚=0・沙箱条目=2・guard rc=0（面 `92cf6e6c`）・tasklist godot 匹配枚=0・rc=0・耗时 72s | driver `GUARD|真档|收口` |

## 二・改点披露（相对母本 `SPR53MN__act_leg.sh`・`e0a73f23`・只读未动）

1. FACE 前移＝slug `fe97e07c`→`5e7e1c69`・validate `00bfbcfd`→`b4ab12b3`（余八枚逐面现读合：game_main `5bb7cc96`／assets `46c0f1c2`／data `ac37e52d`／weapons `7e29ae46`／boss `cac2c26b`／menu `e2cf2958`／player `163a94d5`／project.godot `eed0440a`）。
2. 态闸改紧＝母本「scripts 恰 1／冻结 FAILED 恰 1」→ 本件「scripts 恰 **0** ∧ resources 恰 0 ∧ 冻结 `d55c99ce`／OK 恰 39／FAILED 恰 0」（＝T035 已判收入库・本腿纯验・⛔ 改码・盘面再漂即别窗动过＝停报）。实测起程与收口两侧皆合。
3. 新增 §七（Z5 段在 ACT env 下离线复算）・§八（`act_diff.py` 逐字段对照＝问一 的正面尺）・§九 撤母本的「新增签名」式比对。
4. 多重集硬对照撤＝控制腿 slug／validate 两面与本腿不同 ⇒ 按在册「三面已漂 ⇒ ⛔ 整件逐行硬门・只报不判」（同母本 §七）＝真硬门仍是已判收的 h1 主尺腿。

## 三・差项归因（3 行 4 字段・⛔ 未解释项留白）

1. **`A3b|fam=beholder|拍数=83 → 92`**（同其余字段全等：距离 220px・`两次爆发序列=1=skill, 2=combo`・`接触成立=0`・判=绿）。归因＝远程爆发等待吃**全局 rng 位置／世界态**，而本腿世界面已随 Z3 命中时刻串动＝逐段实测（对控制腿）：`[SMOKE]` 88→90 枚・`[SMOKE-STALL]` 36→59・`[SMOKE-E]` 22→35・`[SMOKE-NAV]` 3→4・`[SMOKE-START-BUFFER]` **17/17 逐字同**・`[SMOKE-META]` **2/2 逐字同**。⇒ 探针钉位 220px 远在门外（beholder 新门 18.52・`接触成立=0` 逐字不变）＝非「接触门变宽把远程臂撞了」・亦 ⛔ 动作结构变化（奇偶序列与判据逐字等）。
2. **`A10|子案=乙` 与 `A10|子案=丙` 各一处＝`ts=2.0 对照 实测 14→15`／`尾 -13.00→-12.00 拍`／`闩动画拍两遍 14/29 → 15/29`**（同一量的两行呈现・**两处即全部**：`1.0` 遍=29 逐字等・`windup拍两遍=27/27`・`相位账两遍全等=是`・`窗口拍数 40／42` 逐字等・`time_scale 链` 逐字等）。归因＝该字段是**动画拍（delta 钟）侧**，在册口径明写「动画拍两遍差只报不判・⛔ 拿动画拍相等当不变量＝那是 delta 钟」（validate.gd A10 丙 行内注）・且真局口径 ts=1.0 那一侧逐字未变・跨界**结论**（尾 2.00 拍）方向不变 ⇒ 1 拍粒度落在只报栏・判权在主窗（⛔ 本窗自裁）。
3. 除上述三行外，**其余 26 行（含 A1 槽面 5 行・A1b・前置／还原・A2 两行＋A2x 轨迹串・A3・A3b 之外的全部・A4・A5・A6 两行・A7・A8・事件面・done）逐字全等**＝「scale 接线改动未影响三动作」的正证据不是「臂都绿」而是「探针行逐字没漂」。

## 四・五问照记回执

| 问 | 主窗裁 | 本窗处置 |
|---|---|---|
| 问一 | 准起 ACT 腿 1 趟（返工 1） | **已跑毕**（本件 §一～§三）・额度＝返工 1 已用・剩 1 |
| 问二 | spawned 4→20＝照记不修・「改读净缩放」列候选 | 未动・候选落点＝`game_main.gd:6758`（`slug.scale.x > 1.4`）与 `:6761`（打印值） |
| 问三 | 另两条 14.0／+7.0 镜像列候选 | 未动・候选落点（盘上现读号）＝`ally.gd:57` 友军接触门 `< 14.0`・`slug.gd:509` 冲锋停走门 `dist < 14.0`・`slug.gd:901` 冲锋胶囊 `width*0.5 + 7.0` |
| 问四 | 64 代 0.2812 旧档＝归档照记（历史面・不再有效） | 已照记・⛔ 回改任何旧文・负样件靶值仍在 `selftest/SPR54HC__h1_negprobe.log` |
| 问五 | 刷表时机＝已刷（十八取 `d55c99ce`） | 本腿起程／收口两侧复算＝`d55c99ce`／39 行／OK 39／FAILED 0・⛔ 本窗未碰表 |

## 五・腿侧 VERDICT 红 1 枚的归因（照实・⛔ 自行放行）

`HC54A|VERDICT|红・红项FAIL=1` 的唯一来源＝`^ERROR=1`・逐字＝`ERROR: 1 resources still in use at exit`・同腿另有 `WARNING: 2 ObjectDB instances were leaked at exit`（1 枚）。**已判收的控制 a1 腿（`a987d3b2`）里这两条逐字同现且枚数相同（1／2）**＝引擎退出面的在册旧账・非本票引入。该枚红＝**本件 §九 这条闸比母本紧**（母本按「新增签名=0」判・本件按「枚数=0」判）・⛔ 为放行而回改腿件（改了会与已上盘 driver 的面号不符＝静默改尺）・改以本段文字＋盘上逐字对照留痕。判收时若主窗认这条闸口径该统一，请在通规里定一句。

## 六・产物面（供主窗独验）

| 件 | 面／尺度 |
|---|---|
| 腿件 | `_tools/s54_hitcircle/SPR54HC__act_leg.sh`（`64d7cf1e`／LF189／CRLF0） |
| ACT log | `logs/SPR54ACT__a1.log`（`d6d16147`／39,640B／LF402） |
| driver | `logs/SPR54ACT__a1.driver.txt`（`88861552`／16,305B／99 行・全带 `HC54A|` 前缀・含 ACT 段 29 行逐字全列） |
| 尺件产出 | `logs/SPR54ACT__a10judge_a1.txt`・`logs/SPR54ACT__hcgate_a1.txt`・`logs/SPR54ACT__actdiff_a1.txt`・`logs/SPR54ACT__guard_a1.txt`（`92cf6e6c`） |
| 新尺件 | `act_diff.py`（`e564e81a`／LF106／CRLF0）＝ACT 族逐字段归类器・⛔ 判收只报；起腿前两道自证＝控制 vs 控制（29/29 全等・rc=0）・控制 vs 主尺 log（零命中→ABORT rc=6） |
| 控制基准（只读） | `_tools/s53_minotaur/logs/SPR53MN__a1.log`（`a987d3b2`／LF323）・母本腿件 `e0a73f23` |

## 七・额度⑲ 终账与未做

额度＝起窗 1 趟（h1・已判收）＋返工 1 趟（本 ACT 腿）・另 `--check-only` 1 趟（⛔ 跑尺）・离线复算与负样本 ⛔ 计趟・`--import` 未起・**剩余返工 1**。
本窗停手候令・候主窗对 §三 两处只报差项与 §五 闸口径的裁定。
