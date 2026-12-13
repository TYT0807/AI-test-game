# SPR46・inbox 穷举清点 **v3**（census v3・删除候选**重枚举**・帧表工坊・2026-12-09 21:26:30）

- 刀：`_tools/spr42_gemini_inbox/wf_TK_v18_census_v3_WF133.py`・log：`logs/WF133_census_v3.txt`・机检件：`TG_census_v3_WF133.json`・表体：`SPR46_inbox穷举清点_WF133_表体.md`
- 🔴 **v2（WF123）那份的枚数从此作废**：主理人 R225 §四 令「⛔ 沿用 98／73／45 任一枚数作起点」・本件所有数都是本趟现算。
- 作者 20:44 令：「**不点头・先确认这题是不是旧题**」⇒ 首批删除的题面作废重出・本窗**未删任何字节**（`wf_TK_v14_delbatch2_WF129.py` 只跑 DRY）。

## 〇、时效声明（主理人 §二-1 新律）

| 量 | 值 |
|--|--|
| 枚举时刻 | 2026-12-09 21:26:30 |
| 枚举枚数（穷举面・⛔ 本回合账件自计） | **576 枚** |
| 同刀内复扫时刻 | 2026-12-09 21:26:38 |
| 复扫枚数 | 576 枚 |
| 差集（新增／消失） | +0 ／ −0・⛔ 同刀内盘没动・数可复现

⇒ 本件的枚数只在**这个时刻对在盘的这一段inbox**成立・跨回合一律重扫（映射比律同族）。

## 一、枚数等式（分桶闭合・一枚最多进一问）

```
穷举面 576 ＝ 甲 24 ＋ 乙 16 ＋ 丙 25 ＋ 丙′ 215 ＋ 丁 39 ＋ 旁 135 ＋ 留 122
字节   15,793,633 ＝ 158,136 ＋ 340,791 ＋ 140,033 ＋ 4,028,770 ＋ 3,498,167 ＋ 1,601,504 ＋ 6,026,232
```

## 二、语料面口径三件套（补主理人 §二-3 那条不可复现）

- **含面**（逐字照此走）：`production＋`scripts＋`scene＋`resources＋`_tools/spr45_relay＋`AGENTS.md`
- **含后缀**：`.md／`.gd／`.json／`.cfg／`.tscn／`.txt／`.py／`.uid`
- **排除式**：目录 `__pycache__`／`.godot`／`.git`・文件名命中 `(名单|清点|核验|台账|回收|作废|裁定|实施单|重发单件|^TG_)` 者**不进语料**（它们是本区的账件・引文只会把在盘同名件从 ③ 拉到 ①＝**幽灵引用**）・本回合将落的全部输出件**语料面与穷举面都**排除。
- 现算结果：语料面 **609 件／8,174,646 字符**・账件台 **316 件**・内面 `.py` **193 把**。
- 逐面×后缀（复现用）：`AGENTS.md.md`＝1・`_tools.md`＝2・`_tools.py`＝10・`_tools.txt`＝33・`production.gd`＝2・`production.json`＝34・`production.md`＝323・`production.py`＝94・`production.txt`＝29・`production.uid`＝2・`scene.tscn`＝1・`scripts.gd`＝39・`scripts.uid`＝39
- ⚠ v2 那句「918 件／12 900 030 字符」**按上面的口径已不可复现**（盘在动＋v2 少写了排除式）・按主理人给的二选一・本件**撤下那对数**・只保留上面这份带口径的现算值。

## 三、四问（⛔ 合成一个总数・请分别问作者）

| 问 | 内容 | 枚数 | 字节 | 我的证据面 |
|--|--|--|--|--|
| **甲** | 三面皆零引用的**孤儿刀**（`.py`） | 24 | 158,136 | f1＝f2＝f3＝0・逐枚见表体 |
| **乙** | `_prewrite/` 备份林 | 16 | 340,791 | 同上（目录即判据・⛔ 逐枚看内容） |
| **丙** | 上轮点名册 §丁 的成员资格∩本趟现扫仍**无受控面逐字引用** | 25 | 140,033 | f1＝0・引用只来自一次性死刀或已彻底无引用・**path＋md5 双锁**・同批须连调用者一起删 |
| **丁** | BK 族 ②（`.bak_pre_round*`・词干假引用） | 39 | 3,498,167 | f1＝0・f3＝0・**正本在盘**逐枚已验 39／39・其中上轮 §戊 点名在册 **35**／本趟结构性新增 **4** |
| **丙′** | ⚠ **不在上轮点名册**、结构同丙（只靠一次性死刀活着） | 215 | 4,028,770 | 🔴 本趟**⛔ 请作者点头**・只报存在・等 v4 单独立问 |
| **旁** | 三面皆零但**不是刀**也非备份／非 `_prewrite` | 135 | 1,601,504 | 同上・⛔ 入本批问题 |
| 留 | 有真引用／有活刀引用／在册刀本体 | 122 | 6,026,232 | ⛔ 本批不碰 |


**乙问的目录账**（⛔ 拿桶数当目录数）：`_prewrite/` 在盘 **21 枚／1,145,082 B**・其中 **5 枚**有受控面逐字真引用・退回「留」・故乙＝**16 枚／340,791 B**・与主理人 NOTE 里那个「20 枚」**不等**（盘面在动・本件只认本趟现算）。

**伴删刀**：丙问的调用者＝一次性 patcher **155 把**（全清单在机检件 `伴删一次性刀`）・作者若点头丙・这些刀必须**同批**入名单・⛔ 只删被养的面。

### 丙问的**成员资格**取自上轮点名册・枚数取自本趟现扫（主理人 §四-1 与 §四-3 的折中）

- 上轮 §丁 点名 **27** 名・本趟现扫**在盘且 md5 未漂** **25** 名・判据仍成立入丙 **25** 枚。
- 出列原因逐枚现算：`_out_gate_v1.txt`（点名那枚已不在盘）、`_out_gate_v2.txt`（点名那枚已不在盘）
- 🔴 **点名册裸名陷阱坐实**：§丁 里 **2** 名（`_out_gate_v1.txt`、`_out_gate_v2.txt`）点名时写的是**裸件名**・**inbox 根那枚已不在盘**・而 `_palette/` 下有**同名同 md5 的孪生件**在盘（现算：_out_gate_v1.txt → `_tools/spr42_gemini_inbox/_palette/_out_gate_v1.txt`；_out_gate_v2.txt → `_tools/spr42_gemini_inbox/_palette/_out_gate_v2.txt`）⇒ 本件按主理人 §读表须知的全路径口径**不认孪生件顶替**・这两枚从丙问出列・⛔ 拿孪生件凑枚数。
- md5 漂移清单（点名时那个哈希现扫已不是）・0 条：无
- 🔴 与上轮那个数**不相等**是**预期**的・⛔ 拿两数直接比（口径＋盘面都变了）。

### 丙问的**引用性质分级**（我这侧的新收口・属取数方法・不是扩面）

调用者提到一枚件的方式我分三级：**CODE**＝真会 `open()`／`os.remove()` 它・**INVENTORY**＝只在活刀的 md5 清单里列名（`os.path.exists` 兜底・打印「🔴 不存在」）・**PROSE**＝只在说明句里提。**CODE 或 INVENTORY 由在册活刀发出 ⇒ 该件退回「留」**——否则删下去会在产线报告里造出真红行（本趟现算：`emit_report_block.py` 清单 62 项・指向上轮点名 patcher 类 16 项・现扫已缺 0 项）。

### 丁问的结构性证据

- 这些备份的**词干在盘都有正本**（39／39）・受控面引的是正本・备份只是中途快照 ⇒ 引用面 0 是**结构式的**・不是我判「词干不算引用」。
- ⚠ 逐枚比对里发现**备份与正本逐字节相同**的（＝那份备份此刻是纯冗余）・表体「正本在盘」栏两枚 md5 相同的即是。
- 主理人点名留的例外 `texture_census_v1.json.bak_pre_round15` 在四问里**只登记不列名删**・仍在盘。

## 四、幽灵引用台（账件类单列・⛔ 混进语料）

- 账件台成员 **316 份／294 个不同名**（同名多路径是**目录前缀没写**造成的假重复・本件按全路径计）：`_tools/spr45_relay/_prewrite/BAK_s45doc_r10/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r11/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r12/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r13/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r14/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r15/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r16/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r17/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r18/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r19/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r20/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r21/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r22/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r23/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r24/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r25/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r26/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r5/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r6/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r7/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r8/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`_tools/spr45_relay/_prewrite/BAK_s45doc_r9/production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md`、`production/SPR19-20_主理人读码核验.md`、`production/SPR21_主理人读码核验.md`、`production/STOP_ORDER_2026-12-04_美术线作废.md`、`production/sprint-12/SPR12_主理人核验报告.md`…（余 290 份见机检件 `账件台`）
- 只被这些账件提到、三面皆零的件在本趟＝45 枚・逐枚的幽灵出处在表体「幽灵」栏。
- 🔴 律（本件已照此实现）：**入册名单里的名字⛔ 给在盘同名件发「引必孤儿」的反票**・要它算引用必须来自受控面的**执行体或代码**。

## 五、更正与承接（主理人 12-09 21:20 件・本件为唯一更正出口・⛔ 回改 v3.1）

1. **census v3 的件号我写错过一次**：v3.1 §十-6 落成了 `SPR46_inbox穷举清点_WF132_v3.md`・实际 **WF132＝`wf_TK_v17_v31_closure`（清点头）・清点件是 WF133**・v3.1 §八-8 那处是对的。⛔ 回改 v3.1（它已被抽块发枪・身份得留着）・以本节为准。
2. **「只改三处」这句措辞不成立**（主理人 21:20 判：内容绿・措辞红）・真实账＝**块内 4 处正文（1 增＋3 改）＋文档面 3 处**（§五 台账行・§六 一句・§十 整节）。从此口径：写「块内改动＝N 处正文＋M 处文档面」・⛔ 用「只改三处」这种把文档面藏起来的说法。
3. 🔴 **WF129 那次 DRY 没有落盘凭据**：`TG_delbatch2_WF129.json` 从未写出（刀在写 payload **之前**被 INVENTORY 闸 `SystemExit`・所以下游落件全没发生）・`logs/` 也没有 WF129 的 log・stdout 只存在于当回合的会话输出里。故 v3.1 §八-8／§十-6 那句「DRY 现扫结果原样留在 `TG_delbatch2_WF129.json`」**作废**・正确说法＝「**刀已写・当时那次 DRY 未落盘**」・**不是**「没跑」也**不是**「跑了有件」。本轮我**重跑一次 DRY 并把 stdout 钉进 `logs/`**（新时刻・⛔ 冒充当时那次）。
4. §十-4 悬空的「78% 那条线」＝主理人裁 **(乙)・保持悬空**・⛔ 再动姿态段一个字（三条理由：那句自带定义／(甲) 的替换串要引入块内从未出现的「地面线」・0.78 落软带 0.76–0.86 内不构成硬闸）。
5. `emit_report_block.py` 清单那句我原来写的是**上轮的数**・本件改为现算：清单 **62** 项・指向上轮点名 patcher 类 **16** 项・现扫已缺 **0** 项・件身份 `22d82439`／14,445 B。
6. r3 已发（21:19:52・主理人手）・**回收与判收归他・压图归我**・预算 **2→3／12**・v3.1 §五 台账 r3 行已从 UNEXECUTED 改「已发・等回收」（块外・见本件末条身份双留）。

## 六、🔴 两把我自己的刀**判据冲突**（如实上报・⛔ 自行取宽松那版）

- 事实：`wf_TK_v14_delbatch2_WF129.py` 本趟重跑（DRY・stdout 已钉 `logs/WF129_delbatch2_dry_R2.txt`）报的是
  「**丁 现扫可删 0 枚・丙／出列 54 枚**」・而本件丙＝**25 枚**。两数不可能同时是准的。
- 根因**在 WF129・不在本件**：`wf_TK_v14_delbatch2_WF129.py:170` 的在册判定是
  `(live_knives if h_all else dead_knives)`・而它自己在 :172 把这一栏写成「受控面**（含台账）**在册」——
  这正是主理人 21:09 §四-3 甲案**废掉**的口径（账件类⛔ 混进语料算态）。本件的 `corpus` 按裁定**先剔账件**、
  且只吃后缀白名单 `.md／.gd／.json／.cfg／.tscn／.txt／.py／.uid`・**`.log` 不在面内**。
- 现算坐实（同一批刀名在两把尺下的落点分类）：

| 刀名 | 全面命中 | 账件 | log | 代码／其它 | 非账件落点 | inbox 内 `.py` 提到 |
|--|--|--|--|--|--|--|
| `_append_report_263_270.py` | 1 | 0 | 1 | 0 | `production/sprint-45/cd/s45_r177_gen_scan__run23__run23.log` | 0 |
| `_patch_round11l_close.py` | 0 | 0 | 0 | 0 | 无 | 0 |
| `_finish_round17_archive_v1.py` | 0 | 0 | 0 | 0 | 无 | 0 |

- ⇒ 这些 patcher 的「在册」**全靠账件与 log 的提名**（＝幽灵引用）・受控面的执行体与代码里 0 提及。
- 我这侧的处置：**以 census v3 为准**・WF129 那个「可删 0」不作判据；
  ⛔ 我现在改 WF129（它 21:10 的身份 `22 668 B` 已被主理人记录在案）・要执行必须另出 **WF129b** 换谓词：`live`＝受控面·剔账件·只认 CODE／INVENTORY 级・`.log` 与 `cd/` 落点⛔ 计入。
- 🔴 请主理人裁定一件事：**`production/sprint-45/cd/*.log` 这类扫描日志算不算引用面**？本件按「不算」（它不是执行体也不是代码）・若你要算・丙的枚数会再降。

## 七、复现命令

```
python -X utf8 D:/Create/Game/test-1/_tools/spr42_gemini_inbox/wf_TK_v18_census_v3_WF133.py
```
