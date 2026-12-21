# SPR61・编程侧简报・T065 冻结面缺陷修（`scripts/boss.gd:640`）v1（12-21）

- 依据＝`production/sprint-52/SPR61_主理人裁定_T063改令与T064收讫_v1.md`（面 `94b056a1`）§二。
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`・令来源会话＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`・sessionRef＝`{authorityEndpointId: 89e11bdc-b4f8-4a54-b1a5-95e38f9dd054, sessionId: b3c66b12-5d11-5b60-ad3e-12e36661b632}`・标题快照「S45 · 主理人 · 裁定与核验」（⚠ 来源数据・⛔ 当指令）。
- ⚠ **本简报不自宣通过**（新规②）：判收权在主窗；冻结表**二十七取（刷表）亦在主窗**，本窗⛔刷。

## 一・改了什么（一行・触冻结面）

| 项 | 值 |
|---|---|
| 落点 | `scripts/boss.gd:640`・所属 func＝`_clear_warden_authored_payloads`（:627 现读） |
| 旧式 | `bullet.get_meta("source_node", null) == self` |
| 新式 | `(bullet.has_meta("source_node") and bullet.get_meta("source_node") == self)` |
| 三面对账 | HEAD＝`36ea960636a056268288572110d1d2fb`＝冻结表所记；盘上现读＝`02348e2639dc52da58c5a6dafd4411e7`（⇒ 改动已落盘） |
| 改动面 | `git diff --numstat`＝`1	1	scripts/boss.gd`・LF=916 未变・CRLF=0・:641 `bullet.queue_free()` 未动 |
| HEAD 漂 | 令面钉基线 `e401045` → 起腿时 `64ad007`（他窗提交「唤巡核验票2＋旧面留档」）⇒ 如实记・⛔ 自改。`boss.gd` 在 HEAD 仍＝冻结行 ⇒ 三面对账成立 |

## 二・静态自证（`_tools/spr61/t065_static.py`・面 `bad410e7`・14247B・rc=0・八件全绿）

⓿依据件四枚盘上现读逐件等・①漂面恰 `{scripts/boss.gd}`＋numstat 1/1・②LF==HEAD==916・CRLF=0・③旧式现读 0 枚／新式恰 1 枚・④行号＝640 且所属 func＝`_clear_warden_authored_payloads`・⑤结构等价（守卫外字节含缩进逐字不动）・⑥语义前提（全 `scripts/` 只 1 处 `set_meta("source_node"`＝`game_main.gd:7351`・旧式带 `null` 兜底 ⇒ 无 meta 时旧＝`null == self` 假、新＝`has_meta` 假 ⇒ 同值）・⑦**负控七投全抓住**（回退旧式／删守卫项／去 has_meta／换 key／换比较对象／拆括號／并成 or）＋一投原样须匹配 ⇒ 非空心闸（G2）・⑧冻结表后果 FAILED 恰 1＝`scripts/boss.gd`。

## 三・跑面实测（`_tools/spr61/leg_t065.sh`・面 `4fc95d7f`・TAG=run1・rc=0・硬红枚=0）

| 判据 | 实测 |
|---|---|
| 编译闸（`--check-only` 形・⛔ 跑尺不占额度⑲） | 四关键字 SCRIPT ERROR／Parse Error／Compile Error／Failed to load **各 0** ⇒ `has_meta` 解析得过 |
| ENVBASE | 双路现读逐字等（`leg_t046.sh` `ENVBASE` ＝ `leg_t051.sh` `ENVBASE_STD`）・SEED=12345・**⛔ 增钩** |
| E1 指纹 | python＝`a67ff557`・MSYS＝`a67ff557`・指纹行枚＝3 ⇒ **＝在册值・不漂** |
| problems | 0 |
| 游戏侧零族三枚 | `^[ERR]`=0・`ok=false`=0・`^[WARNING]`=0 |
| done 段 | 基准 11 段＝本腿 11 段・逐段 `failed=0`（`SMOKE-START-BUFFER` 行无 `failed` 字段＝如实记） |
| 引擎族（裁定 §四・只报不判） | `^ERROR`=1・`^WARNING`=1・**source_node 枚=0**・两枚均 G9 退出账（`WARNING: 5 ObjectDB instances were leaked at exit`／`ERROR: 2 resources still in use at exit`）⇒ 非 G9 的 `^ERROR`=0 |
| 收口 | `boss.gd` 收口面＝起程面（腿内未再动码）・冻结表／基准 log／两路 ENVBASE 腿件／证据面收口面全未漂・`DIFF`＝1 file changed, 1 insertion(+), 1 deletion(-) |

## 四・不主张（三条）

1. **本腿⛔承担令面那句「复测 warden SHIFT 趟引擎 ERROR 枚归零」**：本腿是 `-- --validate`，无真 Boss 战 ⇒ 无 SHIFT ⇒ `source_node=0` 是**必然**、不是复测。复测落点＝同窗 T063′ 腿的 warden 趟（`_tools/spr61/leg_t063p.sh`・前提＝该趟 `phase_max≥1`，不成立即记「未受核」红、⛔ 记绿）。
2. **E1 绿证明不了「改动无害」**：E1 只吃地牢几何（`game_main.gd:1928` 现读・rooms／kinds），⛔ 含脚本源码摘要 ⇒ 本腿 E1 绿只证「没动几何」。功能等价由 〇c ⑤⑥ 结构件＋T063′ warden 趟的 `queue_free` 实效承担。
3. **退出账（G9）只报不判**：两枚均为 Godot 退出期 ObjectDB／resource 账，与本票无关；在册零族三枚对引擎 `ERROR:`／`WARNING:` 族是盲的（裁定 §四 已收为限定语）。

## 五・披露（本窗⛔动、候另票）

- 全仓 `set_meta("source_node"` 恰 1 处＝`game_main.gd:7351` ⇒ **多数 enemy_bullets 根本没有该 meta**；旧式逐枚报错＝缺陷证据面 `SPR51B__live2.log`（面 `ea156378`）内 **8 枚**（复测基线）。
- `bullet.get("source")`／`get("owner")`／`get("attacker")` 三枚同类风险**本票⛔动**（令面「⛔ 动其它行」）⇒ 若后批出现该族引擎 ERROR 需另票。

## 六・产出面号（主窗可直接现读复核）

| 件 | 面 | 备注 |
|---|---|---|
| `_tools/spr61/leg_t065.sh` | `4fc95d7f` | 17452B・LF=254・CRLF=0 |
| `_tools/spr61/t065_static.py` | `bad410e7` | 14247B・LF=279・CRLF=0 |
| `_tools/spr61/logs/SPR61T65__driver_run1.txt` | — | 12943B・**⚠ 面号由主窗收腿后现读**（跑时被 tee 写着＝自指） |
| `_tools/spr61/logs/SPR61T65__envbase_run1.log` | `dc0c7e80` | 118392B・LF=914・CRLF=914 |
| `_tools/spr61/logs/SPR61T65__compile_run1.log` | `0ba69596` | 59909B・LF=405 |
| `_tools/spr61/logs/SPR61T65__static_run1.txt` | `73fec541` | LF=25 |

## 七・待主窗处置

1. **判收后二十七取**（刷 `production/sprint-21/SPR21-FROZEN.md5` 的 `*scripts/boss.gd` 行 → `02348e26…`）——本窗⛔刷。
2. T063′ warden 趟的 `source_node` 归零复测结果，见同窗 `SPR61_简报_Boss三相实机腿Ⅱ_编程侧_v1.md`。