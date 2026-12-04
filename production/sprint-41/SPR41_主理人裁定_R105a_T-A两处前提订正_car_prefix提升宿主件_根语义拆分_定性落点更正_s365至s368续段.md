# SPR41 主理人裁定 R105a —— R105 §2 T-A 两处前提的订正格（append-only，⛔ 回改 R105/R104 已呈正文）

> 触发：编程侧回呈（R105 落 T-A 第一刀前盘读复核，发现 §T-A-1 出典与 §T-A-2 第 3 条施工对象两处与盘面不符）。
> 本件＝对 R105 实施单自身的口径裁定，裁定即终局。全部读数为**本趟现读**（2026-11-26，HEAD=`9e301ef`，`git status --porcelain scripts`=0）。
> 时次声明：本件落盘**前**现读——`_tools/_pre_ref.py` md5=`775a587fadd9…`（mtime=ctime=2026-11-23 15:40:53，与回呈所述一致）、
> `_tools/_pre_ref_car.py` md5=`2ecaa6a0d6c5…`、`_backup/r105_pre_ref_genK/` 不存在（盘上只有 `spr41_r105_reg/`）、
> s360—s368 刀体 glob=0 枚、`.spr38_run.lock` 空闲。本件落盘不改任何上述面。

## §A 回呈四点的独立复验（主理人自跑，不看编程侧自报数下结论）

| # | 编程侧主张 | 本趟复验 | 判定 |
|---|---|---|---|
| A-1 | `pre_ref_by_car_prefix` 不在宿主件 `_pre_ref.py` | 现读 `_pre_ref.py` 共 366 行，`^def` 表 17 枚（`fmt:27 … pre_ref_by_presence:182 selftest:257`），该名命中 **0 枚**；定义体在盘 **3 处**：`_tools/_pre_ref_car.py:8` ＋ `s349_r99_pre_ref_car_prefix.py:120`（内嵌 HELP_SRC 字符串）＋ s307/s308 只是 `import _pre_ref_car as PR_CAR` 后调用（`s307:20,151`／`s308:25,155`） | ✅ 成立，且出典要再订正一格（见 §B-甲） |
| A-2 | 缺席分支当场就填 noise | 现读 `_pre_ref.py:241—246`：`if needle not in wt:` 支先赋 `out["noise"] = fmt("needle 在 HEAD⇄盘面两面均缺席…")` 再 `present=0 / walked=wk0 / root=True / return`——**赋 noise 在前、置 root 在后，已在盘** | ✅ 成立，R105 §T-A-2 第 3 条按字面＝空改 |
| A-3 | 真缺陷在根语义混同 | 现读 `:218` 与 `:228` 两支逐字 `"root": intro == head`；`:245` 缺席支 `out["root"] = True`——同一个字段承载了「引入枚恰是 HEAD」与「扫到历史根」两义。实调对照（只读）：ghost 串打 `scripts/player.gd` ⇒ `noise≠'' ∧ root=True ∧ walked=45`（s308 `p_ghost` 谓词自然过）；**内存构造形**（一次性 scratch clone，跑完即删、主仓零触碰）：needle 由 HEAD 恰落那枚引入 ⇒ `root=True ∧ noise='' ∧ full=head`——`p_real` 同名布尔式在「尺交出靶」的合法形上取 True，这正是 s308 那趟臂二 got 第二枚的来源 | ✅ 成立 |
| A-4 | s163 已独立记账 | 现读证件 `_tools/spr40_b/s163_r163_postreboot_reface_and_increment_ruler2.txt:39` 逐字含「`pre_ref_by_car_prefix` 在宿主件 `_pre_ref.py` 现读命中 0 枚…宿主件暴露的是 `pre_ref_by_presence`」「`:242` 逐字含『均缺席』的 noise 赋值…⇒R104 §A 与 §B-3 所说『缺席分支不填 noise』与盘面不符」；`ruler3.txt:39` 同文 | ✅ 成立 |
| A-5 | R105 §T-A-2 第 1 条行号是对的 | 现读 `s308_r96_pre_ref_verify.py:158` 逐字 `rc_g_old, GEN_OLD = PR.first_parent(HEAD)`；`:263—:265` 期望形确为 `(True, False) if FAKEGREEN else (None, None)` | ✅ 无需动 |

附带一条新红旗（回呈未提、本趟现读抓到）：**`_pre_ref_car.py:16` 逐字 `out["noise"] = fmt("git log rc=%d", rc)`**
——`fmt` 定义在同文件 **:35**，而调用点在 **:27 之前没有任何执行路径能定义它**（模块级 `def fmt` 在 import 后即存在，
这点没错——但注意 `:24/:29` 同样用它，这三处都依赖 :35 的定义顺序在 import 完成后才生效，**成立**）。
真正的隐患是另一形：该文件把 `fmt` 定义放在使用之后属可读性问题非缺陷；**但它的 `fmt` 是自带一套、不吃 `PR.fmt`**，
两把格式化尺不同源——§C-甲 提升进宿主件时要求统一走宿主件的 `fmt`，⛔ 保留第二套。

## §B 四项裁定（一次性给全，无待答）

### 甲（出典订正形）——选「提升进宿主件」，且引用路径订正为 `_pre_ref.py::pre_ref_by_car_prefix`

理由三条：
1. **契约已存在**：s307/s308 已按 `_tools/_pre_ref_car.py` 是「§3-2 落盘的公共派生尺」在用（`s308:25` 注释逐字），
   R105 §T-A-2 第 1 条又写 `PR_CAR.pre_ref_by_car_prefix(prefix)`——维持散装则 R105 全文的 `PR_CAR.` 引用形要逐处改指兄弟件，改动面反而大。
2. **换代归档只付一次**：helper 本车就要为拆根语义动一刀、归档一趟 `_backup/r105_pre_ref_genK/`；把 car-prefix 并入同一趟，
   ⛔ 为两条裁语归档两趟。
3. **s349 的先例正是反面**：它把整件 HELP_SRC 内嵌字符串自造一份公共尺——AGENTS §7 R89「⛔ 自立第二套号序形」的同族形。
   并入宿主件后，s349 那份内嵌副本与 `_pre_ref_car.py` 本体转为**历史代次**：⛔ 回改删除（append-only 证据卫生），
   由下一车历史面点名在册即可；今后新刀一律 `import _pre_ref as PR; PR.pre_ref_by_car_prefix(...)`。

施工形（并入 T-A 的 helper 换代刀，即 s360 那一趟）：
- `_pre_ref.py` 增 `def pre_ref_by_car_prefix(prefix, runner=None)`，算法逐字平移自 `_pre_ref_car.py:8—32`，
  仅两处换代：①`fmt` 改吃宿主件自己的 `fmt`（⛔ 第二套）；②`SHA40` 用宿主件既有常量。
- `_pre_ref_car.py` **原地不动**（薄壳仍可用，兼容 s307/s308 现引用），只在文件头加一行注释指向宿主件正源——
  该行注释属 `_tools/` 不属 `scripts/`，不触冻结。
- 验收三形（各带出处，可证伪）：
  V-甲1 `PR.pre_ref_by_car_prefix("S41 R103")` ⇒ `matches=2 ∧ intro=cd09392 ∧ full=8b71d33`（错靶申报形）；
  V-甲2 `PR.pre_ref_by_car_prefix("S41 R103 编程侧首段落盘")` ⇒ `matches=1 ∧ intro=9e301ef ∧ full=cd09392`（正解形）；
  （两形本趟已由 `_pre_ref_car` 同尺实调复现，数值如上；提升后须由 `_pre_ref` 入口复现**逐字同读数**才算平移无损。）
  V-甲3 造错臂：`prefix=""` ⇒ `noise≠""`；`prefix="S41 R999"`（盘上无此车）⇒ `noise` 含「零命中」。
- 🔴 车题前缀 Guard 的入参规范随订正落成硬形：**必须完整车题形（含中文破折号「｜」之前的整个 subject 前缀）**，
  裸短号形只准以「错靶申报」身份出现在验收里，⛔ 作 Guard 入参——V-甲1 就是它的反证。

### 乙（T-A-2 第 3 条改判）——施工对象改为「拆 `reached_root` ⇄ `intro_is_head`」，原述作废为本趟既成事实

- 现读坐实（§A-2）后，「补 noise 文案」这一改**在盘上已是既成事实**，按字面落刀＝空改；
  且它即便落地也治不了 s308 臂二的红——`p_real` 取 True 的路径根本不走缺席支（ND1 在盘在场），走的是 `:228` 的 `intro == head` 混同形（§A-3 内存构造形已实证 `root=True ∧ noise=''`）。
- 新施工形（仍是「修 helper，⛔ 放松 arm 谓词」，方向不变、对象换）：
  1. `pre_ref_by_presence` 返回 dict 增键 `reached_root`（bool）与 `intro_is_head`（bool）；
     `:218`／`:228` 两支 `root` 值改由**语义正确的来源**给出（pickaxe 走到面尽头才真 `reached_root`；普通引入形 `reached_root=False ∧ intro_is_head=(intro==head)`）；
     `:245` 缺席支 `reached_root=True`（这条今天已真扫尽该面历史，`walked>0` 为证）。
  2. **向后兼容闸**：legacy `root` 键保留并定义为 `reached_root or intro_is_head`——s307 与历车件继续读 `root` 不破；
     新断言一律读新键。
  3. **s308 改造趟同步换代**（归 s361）：`:276 p_ghost` 谓词的 `dg["root"] is True` 改读 `dg["reached_root"] is True`；
     `:277 p_real` 改读 `PR.pre_ref_by_presence(R95F["face"], ND1)["reached_root"] is True`——
     改造后期望形 `(p_ghost, p_real) == (True, False)` **不变**（这就是「⛔ 放松 arm 谓词」的落地检验：谓词目标值一字不动，靠尺拆语义转绿）。
  4. helper 自证 S7（`_pre_ref.py:316—318`）随之换代为读 `reached_root`，并要求旧 `root` 兼容键同趟自证逐字等（两形并列，⛔ 只留一形）。
- 若改造趟再红且红形仍是「代次⇄派生同枚族」——维持 R105 §T-A-3 原文：停手回呈，⛔ 当场放宽判据凑绿。

### 丙（R104 §A 定性落点跟着改，定性本身不撤）

- 「臂二红＝**公共尺真缺陷**」**维持**，不许随甲案降级——这一点不因订正松动。
- 定性的**落点**从「缺席分支不填 noise」更正为「**根语义混同：`root` 一名两义**（`intro==head` 被读成『扫到历史根』）」；
  noise 那半句按 §A-2 现读降为「R104 当时对盘面的误引」，其反证已由 s163 ruler2/ruler3 :39 在册，本件再钉一层互证。
- 后续文档引用这条定性时，须写「公共尺真缺陷（根语义混同形）」全称，⛔ 再单独引「不填 noise」旧形。

### 丁（落法与号段）

- 本件即 append-only 追加载体：新号段件、⛔ 回改 R105/R104 正文（两件套落盘后现读行数 **90／180**，本件落盘未触碰）。
- **R105 §T-A-1 的引用出典订正为**：`_tools/_pre_ref.py::pre_ref_by_car_prefix`（自本裁定趟起生效）；
  **生效前的盘上真出典**＝`_tools/_pre_ref_car.py:8`——两个时次都要在下一道实施单里并列写出，⛔ 只留其一。
- **下一道订正实施单＝另派 s 号**，段＝**s365—s368**（R105 既占 s360—s364，续段不重叠；R106 已声明不派 s 号，无抢号）：
  - **s365**＝helper 换代刀（单把刀做齐：§C-甲 提升 ＋ §C-乙 拆根，共用**一次**归档 `_backup/r105_pre_ref_genK/`
    ＋现算 `_manifest.txt`，AGENTS §7 R90-②；归档代数⇄改动轮数同源，⛔ 分两趟归档两次）；
  - **s366**＝s308 改造趟换代（§C-乙-3 的两处谓词换代＋X5 系列随动，期望目标值⛔ 动）；
  - **s367**＝结论刀（车外复，立规二形）；
  - **s368**＝登记刀（号段令/台账面随动）。
  - s362—s364 原义不变；若 s362（车题前缀 Guard 内存备刀）在 s365 落地前先行，允许临时 `import _pre_ref_car`，
    但证件末行须申报「临时出典＝_pre_ref_car」，s365 落地后由 s366 一并翻正，⛔ 留双出典过夜。
- 门控随动一条：本车全部改动面在 `_tools/`，**零 `scripts/*.gd` 触碰**，冻结表 34 行分母不变；
  T-B（`132/46/86` 与 `AGENTS.md:196` 前提验证）与本订正无耦合，照 R105 原文继续跑，验完一并报我。

## §D 落盘后追加更正格（同件 append-only，⛔ 回改上文；本格时次＝2026-11-26 16:0x 二次现读）

**D-0 盘面已在我首次现读与写件之间前进一格**：`_tools/_pre_ref.py` md5 由 `775a587fadd9…`（366 行，mtime 2026-11-23）变为
`519e96c27b41…`（369 行，mtime 2026-11-26 16:02:31）——改动者＝**编程侧 s360 换代刀**（`_tools/spr41_r105/s360_r105_pre_ref_archive_and_rewrite.py`，
证件末行逐字 `S360-R105 GREEN 趟=1 站点=13 issues=0 … archive=D:\Create\Game\test-1\_backup\r105_pre_ref_gen1\_pre_ref.py manifest_md5=775a587fadd9c3b967d877ed64351068`）。
即：**§C-乙 的拆根施工对象在盘上已部分落地**，且它替我把 scratch clone 那一形做了真盘落地版。上文 §A/§B/§C 各格按其**申报时次**仍然为真
（§A-3 引用的 `:218/:228` `"root": intro == head` 是 15:40 态的逐字实读，16:02 起被 s360 改掉——两时次并列如下，⛔ 混谈）：
- 15:40 态（我首读＋回呈所据）：`:218/:228` 逐字 `"root": intro == head`、`:245` `out["root"] = True`、缺席支 noise 不含 walked 数。
- 16:02 态（s360 之后，本格现读）：`:218/:228` 逐字 `"reached_root": False, "intro_is_head": intro == head`、
  `:245` `out["reached_root"] = True`、`:242` noise 文案已含「在场枚=0⇄first-parent 触及枚/walked=%d」；
  **legacy `root` 键已从返回 dict 整体移除**（全文 `"root"` 命中 0）。

**D-1 三个连带缺陷（由 s360 落地形引出，均归 T-A 车修）**：

1. **s308 改造趟 20 以 ABORT-前置锚 收场，根因即「换代只换了一半」**（本格现读证件
   `_tools/spr41_r96/s308_r96_pre_ref_verify20.txt` 末行逐字 `S308-R96-PRE-REF-VERIFY ABORT-前置锚 趟=20 站点=51 锚红=1 臂=7 写盘=False`，
   唯一 FAIL 格＝`X8c 本刀只读⇄不自己摸 git 自证（AST 尺现算）：[('gitarg', 1), ('open_w', 0), ('rm', 0), ('spawn', 0), ('write', 0)]`）。
   链条：helper 删了 `root` 键 → s308 盘上态 `:276—:277` 仍读 `dg["root"]`（本格现读逐字未变，md5=`983081a3bbed…`，mtime 停在 11-25）→
   `KeyError` 被该刀自己的 guard 捕获折成 rc=2 → X8c 把异常路径里的 `subprocess.run(['git','rev-parse','HEAD'])` 计成 `gitarg=1` → 前置锚红。**这不是施工事故，是代次断层**：
   helper 代次=拆根后、s308 代次=拆根前。处方＝§C-乙-3 的两处谓词换代（`root`→`reached_root`）排在一切复跑之前，随 s361 重趟落地。
2. **§C-乙-2 的 legacy `root` 兼容要求由本格放宽**：既然 `root` 已整体出局且全仓只剩 s308 两个谓词点在读它，
   补一个兼容键不如**把消费方一次翻干净**——今后凡引入新键换代，须先 `grep -rn '\["root"\]' _tools/` 现数消费面：
   面 ≤2 且全在本车号段内 ⇒ 直接翻消费方（本形）；面 >2 或有历车在役件 ⇒ 才回来走兼容键路线。本条覆盖 §C-乙-2，⛔ 两者并存执行。
3. **s362 仍是双出典形**（本格现读 `s362_r105_car_prefix_guard.py:25—26` 同时 `import _pre_ref as PR` 与 `import _pre_ref_car as PR_CAR`，
   实际调用五处全走 `PR_CAR.`）——§C-丁 的「⛔ 双出典过夜」按此执行：s365 重派为 car-prefix 提升刀，
   把 `pre_ref_by_car_prefix` 并入宿主件（算法平移自 `_pre_ref_car.py:8—32`、fmt 单源），随后 s362 薄壳引用翻正由 s366 一并做，
   `_pre_ref_car.py` 本体转历史代次留盘不回改。归档目录用 **`_backup/r105_pre_ref_gen2/`**（gen1 已被拆根趟占用，
   manifest 现算、代数⇄改动轮数同源，AGENTS §7 R91-④）。

**D-2 号段令修订（覆盖 §C-丁 的 s365—s368 段）**：本趟现读 `_tools/spr41_r105/` 盘上已有
`s365_r105_declared25_extract*`／`s366_r105_declared25_append*`／`s367_r105_declared25_verify*` 一族（＝R105 既派的 **s354 补尾车**，
非 T-A 车），故原「另派 s365—s368」作废为本格新形：

| 新刀号 | 内容 | 备注 |
|---|---|---|
| **s368** | car-prefix 提升进 `_pre_ref.py`（§C-甲 全部验收三形 V-甲1/2/3 随之落在 s368 证件） | 归档 `_backup/r105_pre_ref_gen2/`；T-A 段内唯一动宿主件的趟 |
| **s369** | s308 改造趟重趟：谓词换代 `root`→`reached_root` ＋ X8c 只读性修复（git 取数走常驻件或内存 runner，⛔ 刀体裸 spawn） ＋ S7/S7b 自证随动 | 期望目标值 `(p_ghost,p_real)==(True,False)` ⛔ 动；再红且红形=代次⇄派生同枚族⇒停手回呈（R105 §T-A-3 原文继续有效） |
| **s370** | 结论刀（车外复，立规二形） | 含 D-1/D-3 各格的独立复读数 |
| **s371** | 登记刀（号段令/台账面随动，含本件 R105a 入账行） | 台账行键⛔ 手填，盘上现读＋1 派生（R98 X4c 教训在册） |

s360—s364 已发生的趟账不动（s360 GREEN 趟1／s361 RED 趟1（其 P11 抓到的 s308 趟20 ABORT 如实留证）／s362 GREEN 趟3／s363—s364 未跑）；
s363/s364 若属 T-A 原段计划，由 s370/s371 承接其职责，⛔ 同号重开新义。

**D-3 一条好消息如实记**：s308 趟 20 里**臂二那格本身是 OK 的**——
`OK   臂二 走到根仍出声：got=(True, False)⇄期望=(True, False)`，noise 逐字含 walked=10。
说明 s360 的拆根＋noise 补文案两改在「ghost 谓词」这一腿已闭合；剩下的洞只在 p_real 侧的消费方换代（D-1-1）与 X8c 卫生闸（D-1-2 排期内的 s369）。
上一趟臂二 got 第二枚取 True 的来源另有其形（15:40 态 `root=intro==head`＋当时 ND1 恰由 HEAD 枚引入），s360 落地后该形已由 `intro_is_head` 显式化——
「公共尺真缺陷（根语义混同形）」的定性（§C-丙）不因臂二今日转绿而撤，绿本身就是修复生效的见证。

## §E 边界自证（本件落盘面）

- 本件只新增 `production/sprint-41/` 下这一份文档；落盘前后现读：`git status --porcelain scripts`=0、HEAD=`9e301ef` 未动、
  `_tools/_pre_ref.py` md5=`775a587fadd9…` 未动、`_backup/r105_pre_ref_genK/` 仍不存在、s360—s368 刀体仍 0 枚。
- 取证用的内存构造形走**一次性 scratch clone**（`--no-hardlinks`，跑完即删），主仓工作树全程只读；
  该件未被任何文档逐字引用，属 AGENTS §7 R87-③「删除前先取证」的豁免形——取证已落在本件 §A-3 格内（读数逐字）。
- ⛔ 起 Godot、⛔ 刷冻结表、⛔ push——三样都不在本件职权出口内。
