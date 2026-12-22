# SPR65・简报・T077 同形 `get_meta("source_node", null)` 第二处（`scripts/validate.gd:5182`）・编程侧

- 票＝S65 **票1・T077**（起工令原文「同形第二处」）・基线 HEAD **1881489**（现读 tip 仍 **1881489**・未漂）・冻结表二十八取 **81c7115f**（32 字 `81c7115fbd756ab79d8e6feacee0d6b7`）・二十九取在主窗。
- 改面＝**恰一枚生产码** `scripts/validate.gd`（＝T065 同族的第二处・起工令点名那一行）：旧面 **64429c37**（32 字 `64429c3780f6688683d6096344e24694`・现读＝冻结表所记行＝`git show 1881489:scripts/validate.gd` 面・**三方一致**）→ 新面 **1dd9a558**（32 字 `1dd9a558498e1d8c0d1f495f227e210f`・271,735 字符）。⚠ `64429c37` 自此成**历史值**（铁律③・⛔ 回改已判收件去记它）。
- **同行替换**（⛔ 插行）＝`git diff --numstat`＝**1增/1删**・`--stat`＝`1 file changed, 1 insertion(+), 1 deletion(-)`・行枚 HEAD 6134 ⇄ 盘 6134・真 LF 6134・CR=0 ⇒ **全库 `章:行号` 指针零漂**（本件改后在册引用 `validate.gd:5182` 仍指同一行）。
- 额度⑲ 申报＝**起窗 1 趟**（标准 ENVBASE・RULER=9000／WALL=1080s・SEED=12345・TAG=`t1`）・**返工 0 趟**（本轮四门全绿・无红需复现）・静态自证 **4 跑**（dry1／t1／now／post・⛔ 起引擎）・`DRY=1` 预检 **1 次**（不起引擎）。
- 洁净：⛔ commit／push／动 index／刷表・⛔ 裸跑（实例闸过：guard **脚本件面 51cb89e3**・现读 `godot 匹配行=0`・沙箱 `_tools/spr65/appdata/t1`）・⛔ 叠跑・⛔ 覆写旧 log（TAG 制）・冻结表**表面未漂**＝`81c7115f`・`md5sum -c`＝**OK=38／FAILED=1／判定行=39**・FAILED 清单**恰**＝`scripts/validate.gd`（＝本件预期・二十九取在主窗）・`git status --porcelain`＝**恰一行 ` M scripts/validate.gd`**（本简报落盘后 += 一行 `??` 本简报自身・`_tools/` 系 gitignored）。
- 本件面号**不落散文**（写进去就自漂＝G8 反例）・请现读 `production/sprint-52/SPR65_简报_T077同形get_meta第二处_编程侧_v1.md`。

## 一、那一刀（改前后逐字）

| | 形制 |
|---|---|
| 改前（HEAD 1881489・`:5182`） | `\t\tif is_instance_valid(x) and not x.is_queued_for_deletion() and x.get_meta("source_node", null) == b:` |
| 改后（盘上・`:5182`） | `\t\tif is_instance_valid(x) and not x.is_queued_for_deletion() and (x.has_meta("source_node") and x.get_meta("source_node") == b):` |

- 改法＝**逐字照 T065**（`boss.gd:640` 同族守卫形 `(x.has_meta("source_node") and x.get_meta("source_node") == b)`）・⛔ 自创第三种写法・⛔ 顺手改邻近判据。
- 语义＝`get_meta(key, null)` 缺 meta 时**仍返 null**（行为不变）但会 `push_error`（`core/object/object.cpp:1053`・门在 `p_default.is_null()`）⇒ 本刀只**抑引擎 ERROR**・不改返回值・不改 `n` 的计数。E1 指纹不漂即此结论的实测面（§三）。
- 射程自证＝**逆重构**（静态件 S10）：把该行反打回旧形制所得件面**恰＝HEAD 1881489 现读面 `64429c37`** ⇒ 改动面恰等于申报的那一行（多改任意一行都对不上该面号・负控 N7）。

## 二、普查答复＝起工令「有则一并报・无则照记」取**无**支

现读全 `scripts/` 的 `get_meta(` 共 **7 枚**・逐枚归类（⛔ 裸 grep 报数＝G7・每一枚给落点与类别）：

| 落点 | key | 类别 |
|---|---|---|
| `scripts/boss.gd:640` | `source_node` | has_meta 守卫（＝T065 已修） |
| `scripts/explosion.gd:16` | `kind` | 非空默认值 |
| `scripts/explosion.gd:17` | `scale_f` | 非空默认值 |
| `scripts/explosion.gd:18` | `flip` | 非空默认值 |
| `scripts/game_main.gd:7479` | `signature_fire_pool` | 非空默认值 |
| `scripts/slug.gd:1058` | `signature_fire_pool` | 非空默认值 |
| `scripts/validate.gd:5182` | `source_node` | **has_meta 守卫（＝本件）** |

- 同形枚＝HEAD 1881489 的 `get_meta("[a-z_]+", null)` **1 枚**（出处＝`scripts/validate.gd:5182`・与主窗自读 grep 一致）⇄ 盘上 **0 枚** ⇒ **无其它同形・照记**。
- 落点 `(件:行)` 集合盘⇄HEAD **逐字等**・类别**只翻一枚**＝`validate.gd|5182|缺陷形(null 默认) → has_meta 守卫`・余 6 枚类别一字未动（静态件 S6）。
- ⛔ 把 5 枚「非空默认值」并进来（默认值非 null ⇒ 引擎不报・不同缺陷类）・⛔ 动 `explosion.gd`／`slug.gd`／`game_main.gd`（越票）。

## 三、额度腿实测（`leg_common_v2`・面 a551cc9d・四门同硬）

腿件＝`_tools/spr65/leg_t077.sh`・面 **fb5b0827**（32 字 `fb5b0827da3628a32b570d6a70830d02`）・19,282B・真 LF 259・CR=0・`bash -n` OK・`LG_PREFIX=T77`・`SEGWANT=11`・`E1WANT=a67ff557`。钉区**起程／收口各现读一次全合**：TPL2 `a551cc9d`・guard `51cb89e3`・LEG46 `b31b6b06`・LEG51 `a08e9d4e`・BASE1 `65d1f926`（＝`_tools/spr57/logs/SPR57T46__t1.log`）・FRZ `81c7115f`・EVID `ea156378`・静态件 `896ae71c`；`validate.gd` 收口面＝起程面（腿内未再改生产码）。

| 门（起工令原文） | t1（起窗 1・log **e96312d1**・32 字 `e96312d151be0aa8397c02b8dae2af2c`・117,100B・LF 907） |
|---|---|
| E1 双路现读 | python `a67ff557`／MSYS `a67ff557`・**同值且不漂＝在册值** ✓ |
| `validate problems` | **0** ✓（`[SMOKE] validate problems=0`） |
| 零族三枚 | `^[ERR]=`**0** ✓／`ok=false=`**0** ✓／`^[WARNING]=`**0** ✓ |
| done 段 | 枚=**11**・**11 段全 `failed=0`** ✓（含 `SMOKE-BOSSGRAM checked=18/18・declared=18/18・failed=0`・`SMOKE-RESIDUE 18/18・failed=0`） |
| `lg_engine_chk`（v2 §十一） | rc=0・**红=0** ✓・与 problems／zeroes／seg **四门同硬** |
| 本修专属锚 | 本趟 `source_node` ERROR=**0**・validate 侧回栈=**0** ✓（非空洞闸＝live2.log 同一谓词数得出 8 枚） |
| 桶账 | `DET 495→495 (+0)`・`RUN 363→365 (+2)`・`OTHER 21→21 (+0)`・G9 退出账枚=**0**（只报不判） |
| VERDICT | **绿・硬红枚=0**（驱动件 `d351232d`・107 行） |

- **顺带一条对照（不追）**＝本轮 R5 回房复原臂＝`[SMOKE-RESIDUE-RT] 房=0,1|去房前=49|回房后=49|逐字复原=true|pos漂移=0`＝**绿**（＝T073 候处⑴「房型随趟漂」在本轮未复现；我方 ⛔ 本票追它・那是主窗排期的候选票）。
- ⛔ **不主张**＝「本修在实机里清掉了若干 ERROR」＝改前该支历趟的 ERROR 枚也是 0（见 §四）・本件是**触达而零报的同形防御修**・收益面在**未来**该支真出现 meta-less 成员时不再刷引擎错误队列。

## 四、附带项＝该支是否被在册腿触达（现读调用链＋五本 log・⛔ 猜测）

**调用链现读**（⛔ 靠记忆写行号）：`_bg_live_bullets`（`validate.gd:5179`・被修那枚在 `:5182`）←`_bg_live_payloads`（函 `:5188`・`:5189` 无条件）←`_bg_hunt_payload`（函 `:5256`・`:5258` 的 `while` 条件）与 `_bg_drive_w1`（`:5398`／`:5411`／`:5415`／`:5423`・四枚皆函数体直列・⛔ 包在 `if` 内）←`_bossgram_leg()`（`:6053` 对 `_BG_EXPECT` 每一枚都跑 `w1`）⇒ **凡 `[SMOKE-BOSSGRAM]` 跑到 done，该支必已被求值**。V7 断言块（`:5789`–`:5804`・`bad["V7"] += 1` 枚=**5**・其中读该支返回值的是 `:5796`／`:5799` 两拍）＝件面与 HEAD 逐字等（静态件 S8・含 `payload_*_shift*` 共 8 行）。

**五本 log 的账**（`source_node` ERROR 枚／validate 侧回栈枚／BOSSGRAM done 且 failed=0 枚）：

| log | ERROR | 回栈 | BOSSGRAM |
|---|---|---|---|
| `_tools/spr57/logs/SPR57T46__t1.log`（65d1f926） | 0 | 0 | 1 |
| `_tools/spr63/logs/SPR63T72__t1.log` | 0 | 0 | 1 |
| `_tools/spr64/logs/SPR64T73__t1.log` | 0 | 0 | 1 |
| `_tools/spr64/logs/SPR64T73__t2.log` | 0 | 0 | 1 |
| **本趟** `SPR65T77__t1.log`（e96312d1） | 0 | 0 | 1 |
| 对照＝同形第一处 `_tools/spr51_break/logs/SPR51B__live2.log`（ea156378） | **8** | 0＝validate 侧零命中・8 枚回栈**全**归 `boss.gd:_clear_warden_authored_payloads` | — |

- **结论＝「被触达・而历趟零报」**（既非起工令的「未被触达・待触」支，也非「修后清零」支）：该支在 5 本 ENVBASE 趟里都真跑（BOSSGRAM 18 项全 `failed=0`），但**从没**打出 `The object does not have any 'meta' values with the key 'source_node'.`（合计 0 枚）⇒ **本修无可清 ERROR・T063 核验的「0 命中」复核通过**（静态件 S11／S12 各自独立数过）。
- **报错面照记（为何它「能」报・⛔ 由此改弹体生成路＝越票）**：`scripts/game_main.gd:7351` 的 `b.set_meta("source_node", source_node)` 被 `:7350` 的 `if source_node != null:` 包着，而 `add_to_group("enemy_bullets")` 全 `scripts/` 有 **2 枚**＝`bullet.gd:65`（每个非友方弹 `_ready`）与 `game_main.gd:9015`（友方 ov 支・该路从不挂 meta）⇒ **组内可有 meta-less 成员**＝`:5182` 旧形的报错条件。live2 那 8 枚是**同一表达式在 `boss.gd` 那一侧**报的（弹体确有、由 warden 自建），与本轮「无 meta-less 成员入组」并不矛盾。
- ⛔ **不主张**＝「该行永远不会报」；只证「在册证据趟里该表达式已求值而引擎零报」＋「结构上确有可报的入口」。是否收结构面＝**另一票**（§六 候处⑵）。

## 五、静态自证件（⛔ 起引擎・`_tools/spr65/t077_static.py`＝面 **896ae71c**・32 字 `896ae71c2e59f7e53ae4dc3b316f9971`・14,463B・真 LF 230・CR=0）

- 出形＝**13 条判据行**（S1…S13）＋**7 投负控行**（N1…N7）＋1 枚机读行（`T77|FACE|1dd9a558…|271735`）・末行 `STATIC|VERDICT|红=0・负控漏抓=0・共 20 查・基线 HEAD=1881489`・rc=0。**四跑（dry1／t1／now／post・`post`＝本简报落盘之后）产出面全等=`019769b6`**（32 字 `019769b6c57c3f20b3f7f478f915be2a`）＝件面与盘上面对账自洽・且**写简报未扰动改动面**。
- 判据要点：改动文件清单恰 1 枚・numstat 恰 1/1（S1）・行枚 HEAD⇄盘等＋CR=0（S2）・**冻结表 ⛔ 刷表**＝表所记恰＝HEAD 现读面・`md5sum -c` OK=38／FAILED=1／表行=39・FAILED 清单恰＝`scripts/validate.gd`（S3）・旧形制盘上归零／新形制恰 1 且行号=5182（S4）・同形枚 HEAD=1⇄盘=0 带出处（S5）・普查 7 枚逐枚类别对账＋**类别翻转恰 1 枚**（S6）・`_bg_live_bullets` 函数体除该行外逐字等＋调用者 `_bg_live_payloads` 与 HEAD 逐字等（S7）・**V7 断言块与 HEAD 逐字等**＋`bad["V7"] += 1` 枚盘⇄HEAD 等且>0（S8）・`print` 行枚 133⇄133・`quit(` 枚 0⇄0・`[SMOKE-*]` 段名集合逐字等・`_BG_DECLARED` 18⇄18（S9）・逆重构面＝HEAD 面（S10）・live2 的 8 枚全归 `boss.gd`＝validate 侧零命中复核（S11）・4 本在册 log 零报＋BOSSGRAM 全绿＝支被触达（S12・四枚在盘逐一断言・⛔ 拿缺失当零命中）・结构成因现读行号（S13）。
- 负控（G2・⛔ 落盘）＝多插一行必被 S2 抓／守卫拆一半（退回 `, null`）必被 S5・S6 抓／新形制那一字被改必被 S4 抓／新起一条 `[SMOKE-ZZTEST]` 印面必被 S9 段名集合抓／V7 断言一改必被 S8 抓（且改动局限在该块・函数体仍逐字等）／log 里若冒出 validate 侧回栈必被 S12 抓／逆重构面若＝盘上面（＝那行根本没改）必被 N7 判红——**7 投全抓住**（漏抓＝本件空心＝整件作废）。

## 六、写盘、瑕疵照记与候处

- 写盘＝**恰一枚 `scripts/` 生产码**（`validate.gd`・那一行）＋本简报＋`_tools/spr65/`（腿件 `leg_t077.sh`／静态件 `t077_static.py`／`logs/` **十枚**＝driver 2（dry1 `c2a480ee`／t1 `d351232d`）＋额度腿 log 1（`e96312d1`）＋静态件 4（dry1／t1／now／post）＋guard 1（`c5b1446b`）＋frozen 2・另有 `appdata/` 沙箱）・`_tools/` 只读性以本条写点清单自证（系 gitignored・不入 `git status`）。
- 瑕疵照记（⛔ 事后改已跑件＝面会与驱动件所记不一致）：① 驱动件第 84 行 `LG|BUCKET|…` 尾部带**一枚 CR**（系在册尺件 `lg_fams_bucket` 从 CRLF 引擎 log 取数所致・本件 ⛔ 改在册尺件）；② 腿件 〇a 的 E1 行注记「指纹行枚（须1）」系**我方笔误**＝实测 **3 枚**・与基准 `[SMOKE-META]` 族 **3⇄3** 等（该行系只报不判・未参与任何判定・静态件与四门均不取它）。
- 候处＝⑴ **二十九取刷表**（把 `validate.gd` 从 `64429c37` 刷成 `1dd9a558`）＋commit／push 均在主窗・我方 ⛔ 触碰；⑵ 结构面（`game_main.gd:9015` 友方 ov 入 `enemy_bullets` 而不挂 `source_node`）要不要收＝**另票**・本件 ⛔ 改生成路；⑶ 5 枚「非空默认值」`get_meta` 同不同族请一并裁（我方判＝不同缺陷类・⛔ 并票）；⑷ R5 房型随趟漂（T073 候处⑴）本轮未复现＝照记、⛔ 本票追；⑸ 额度⑲ 实际用量＝**起窗 1／返工 0**（额度腿全绿・无红需复现）・静态 4 跑与 DRY 预检不占额度。
- ⛔ **本件不自宣通过**＝以上全是**实测数与射程声明**，判收权在主窗（`b3c66b12-5d11-5b60-ad3e-12e36661b632`）。
