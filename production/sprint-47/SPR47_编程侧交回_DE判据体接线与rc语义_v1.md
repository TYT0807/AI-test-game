# SPR47_编程侧交回_DE判据体接线与rc语义・v1（S47 新序列・⛔ 续 DE 门交回件的 v 号）

**出件**：编程侧（S47）・**本次执行者＝编程侧（路由 `d132347b-8276-5eb9-a379-7e9edf5ddb80`）**
**扫描时刻**＝2026-12-10T16:53:56+0800・**写权区**＝`_tools/sp46_quality/` 与 `production/sprint-47/`（＋裁-GG 指名的基线落点・见 §五 待裁-1）
**本件**＝`production/sprint-47/SPR47_编程侧交回_DE判据体接线与rc语义_v1.md`（本件 md5／字节／LF／CR 由 §〇 现扫行给出・寻址口径按裁-ZJ＝路径＋md5・⛔ 署名窗名）
**依据（每条带盘上出处・裁-ZD）**：§35.3 裁-ZE・§35.4 裁-ZD・§35.5 裁-ZF・§29.2 裁-GG・§29.7 裁-LL・§三十一 裁-XY／裁-XZ・§29.8 豁免件身份・`SPR47_映射表_三层桥_中文槽名与英文渲染器槽_v1.md` 前置件

## 〇・改动面身份与差分现扫（写盘后・按裁-ZJ 只报路径＋md5／字节／LF／CR）

| 件 | md5-8 | 字节 | LF | CR |
| --- | --- | --- | --- | --- |
| `_tools/check_after_write.py` | `ae4e3f5a` | 46991 | 703 | 0 |
| `_tools/sp46_quality/de_gate_lib.py` | `bf83c748` | 10936 | 233 | 0 |
| `_tools/spr44_scene/emit_unique_palette_v2.py` | `83d9dc4f` | 29761 | 532 | 0 |
| `_tools/spr25_art_gen.py` | `e0b0a767` | 23080 | 558 | 0 |
| `_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json` | `cd90b18d` | 54942 | 2103 | 0 |
| `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json` | `24020744` | 42739 | 1905 | 1905 |
| **差分** `check_after_write.py` | +112／−4 行・删非空 **4** 条 | — | — | 非纯增量（裁-ZF 授权） |
| **差分** `emit_unique_palette_v2.py` | +93／−0 行・删非空 **0** 条 | — | — | 纯增量 |
| **差分** `spr25_art_gen.py` | +42／−0 行・删非空 **0** 条 | — | — | 纯增量 |

## 一・裁-GG＋裁-LL（已落・另见 `r283_baseline_v4__run3.log`）

- 新基线＝`_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json`・**另立并存**・v3 一字节未动（写前写后同身份）。`slots` 逐枚比对 v3 **全同**＝65 枚・⇒ 重锚 ≠ 扩表。
- `in_service` 块：`in_service_png`＝`resources/texture/hero128_atlas.png`・`in_service_md5` 前 8＝`c8e6dc5f`・24 格逐格 sha256（512×768 ÷ 128 ⇒ 4 列 × 6 行）。
- 门侧自检现读：`DE-FRESH` ⇒ ok＝**True**・reason＝「尺子对在架件・整件 md5 与 24 格逐格哈希全同」。负控两条见 run3 日志（假 md5 ⇒ 尺子过期；只改 `r3c1` 格哈希 ⇒ 整件 md5 相同仍能定位到格）。
- 登记源改**现读**（`source_md5_canon()`＝`c8e6dc5f`／`resources/texture/hero128_atlas.png`）・v2 时代旧钉 `55965307` 降为史料常量・⛔ 再当判据。

## 二・裁-XZ・0 不透明像素 ⇒ `NOT-MEASURABLE`

| 件／案 | 窗 | 不透明 px | 不透明色种 | verdict |
| --- | --- | --- | --- | --- |
| monsters/shadow.png（现网空集件） | 20x8 | 0 | 0 | **NOT-MEASURABLE** |
| 浮游炮.png（负控输入对象） | 384x32 | 460 | 6 | **RED** |
| 瓦片.png | 64x64 | 3072 | 19 | **RED** |
| hero128_atlas.png（在架） | 512x768 | 58936 | 292 | **RED** |
| 自检件 st_pass_in_slots.png | 4x1 | 4 | 4 | **PASS** |
| 自检件 st_red_d1.png | 2x1 | 2 | 2 | **RED** |
| 自检件 st_red_legacy_colors.png | 16x16 | 102 | 3 | **RED** |
| 合成全透明件（裁-XZ 直接靶） | 8x8 | 0 | 0 | **NOT-MEASURABLE** |

- 原话口径＝「没有色 ≠ 色合规」・现网实例 `monsters/shadow.png` 由 **PASS 改判 NOT-MEASURABLE**・计 violations・⛔ 判绿。

## 三・裁-XY＋§29.8・rc 只由 new_assets 驱动（ast 抽出干跑・⛔ 真跑 emit）

- 干跑面＝域内 **113** 张・登记台账 **112** 行・new_assets 判红 **0**・`legacy_observed` **111**・基线豁免点名 **1**。
- `legacy_observed` 按 verdict 分账＝NOT-MEASURABLE=1／RED=110・全部只登记不判红・⛔ 为过门批量塞进色板表。
- §29.8 落法：豁免集＝**现读** `baseline.hero_atlas_role`（`is_D_E_ruler: false` 且 `status` 含「登记豁免」）＋`source_png`／`in_service_png`・命中即态＝`基线豁免（正本・⛔ 充当尺）`・单列一栏・⛔ 与「登记一致」混谈・⛔ 进 rc。
- 若此刻真跑 emit 的判定：rc＝**0**（new_assets 无红 ⇒ 会放行写盘）・⛔ 真跑理由见 §五 待裁-2。

## 四・裁-ZF・CAW 二进制守卫与 rc 分档（真跑负控）

- `PNG-NOFLAG`：rc＝**2**・DE 行＝0・非文本点名行＝2・崩栈＝False・末行＝`CHECK-UNCLASSIFIED（裁-ZF）・无判据命中的真红・但非文本件 1 枚的文本面从未比对（见 NONTEXT-SCOPE）・⇒ 整趟⛔ 读成绿也⛔ 读成红・rc=2 rc=2・cwd=D:\Create\Game\test-1・BAK根=D:\Create\Game\test-1\_t`
- `PNG-GATE`：rc＝**2**・DE 行＝3・非文本点名行＝2・崩栈＝False・末行＝`CHECK-UNCLASSIFIED（裁-ZF）・无判据命中的真红・但非文本件 1 枚的文本面从未比对（见 NONTEXT-SCOPE）・⇒ 整趟⛔ 读成绿也⛔ 读成红・rc=2 rc=2・cwd=D:\Create\Game\test-1・BAK根=D:\Create\Game\test-1\_t`
- `MIXED-RED`：rc＝**1**・DE 行＝3・非文本点名行＝2・崩栈＝False・末行＝`CHECK-RED files=2（实比对=1・域外=0・无 BAK=0・非文本=1）issues=1 rc=1・cwd=D:\Create\Game\test-1・BAK根=D:\Create\Game\test-1\_tools\sp46_quality\_prewrite_r284\caw_b`
- `TEXT-GREEN`：rc＝**0**・DE 行＝2・非文本点名行＝0・崩栈＝False・末行＝`CHECK-GREEN files=1（实比对=1・域外=0・无 BAK=0・非文本=0）touched=42 rc=0・cwd=D:\Create\Game\test-1・BAK根=D:\Create\Game\test-1\_tools\sp46_quality\_prewrite_r284\c`
- `TEXT-NOGATE`：rc＝**0**・DE 行＝0・非文本点名行＝0・崩栈＝False・末行＝`CHECK-GREEN files=1（实比对=1・域外=0・无 BAK=0・非文本=0）touched=42 rc=0・cwd=D:\Create\Game\test-1・BAK根=D:\Create\Game\test-1\_tools\sp46_quality\_prewrite_r284\c`

- DE 段在 `.png` 输入下的**可观测输出行原话**（主理人要能在日志里 grep 到）：

```
DE-FRESH 基线＝_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json・有 in_service 块＝True・`in_service_md5`＝c8e6dc5f ⇄ 盘上 md5-8＝c8e6dc5f・逐格哈希声明 24／现算 24／对不上 0・⇒ 尺子对在架件・整件 md5 与 24 格逐格哈希全同
DE-GATE resources/texture/浮游炮.png・md5-8 3a0d293a・窗 384x32・不透明 px 460／色种 6・对表不中 6・verdict RED・登记态 未登记
DE-GATE 汇总・入尺 png=1・量完=1・PASS=0・RED=1・NOT-MEASURABLE=0（裁-XZ・0 不透明像素≠合规）・尺子在架＝True・本件 rc 不受影响（只印不拦）・判据体＝_tools/sp46_quality/de_gate_lib.py・真拦在产线写盘前（emit_unique_palette_v2 已接）
```

## 五・rc 语义变更清单（裁-ZF⑤／裁-XY 之后随件交）

| 件／面 | 旧值域 | 新值域 | 触发条件 |
| --- | --- | --- | --- |
| `_tools/check_after_write.py` | 0／1／2（2＝无 BAK・裁-F-π①） | 0／1／2・**2 扩义＝UNCLASSIFIED**（含非文本件没跑成的整趟） | 真红⇒1・非文本⇒2（无真红时）・两者并存⇒**1 优先**且 NONTEXT-SCOPE 仍点名 |
| `_tools/spr44_scene/emit_unique_palette_v2.py` | 0／3（裁-Q 拒写）／4（判据体 import 不上） | **0／2／3／4**・新增 **2＝尺子过期（裁-LL ABORT）** | 尺子过期⇒2（写盘前两处拦截）・new_assets 判红⇒3・import 不上⇒4・全绿⇒0 |
| `_tools/sp46_quality/de_gate_lib.py`（判据体）・`gate_one` | PASS／RED | PASS／RED／**NOT-MEASURABLE**（裁-XZ） | 不透明像素＝0 ⇒ NOT-MEASURABLE・caller 一律计入 violations |
| 同上・`state_of` | 三态（登记一致／登记后漂移／未登记） | **四态**・新增 `基线豁免（正本・⛔ 充当尺）`（§29.8） | 基线 `hero_atlas_role.is_D_E_ruler=false` 且 status 含「登记豁免」时命中 |

## 六・待裁（我把刀跑完・不自裁）

- **待裁-1**：新基线落点 `_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json` **没有任何一条裁定写明路径**・我按盘上两条现读证据落在此处：① §26.5 原句「**接线：授权编程侧落这三行**（写权临时扩到列明文件，⛔ 顺带改同文件其它内容）」——三枚文件里没有本路径；② v3 正本本就住同目录（§26 开头原句「`_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json`（42 739 B）・`slot_count` **65**」）。⇒ **如实报此处越界一次**・要我把 v4 挪去 `_tools/sp46_quality/` 还是认定「与 v3 同盘同住」合法・请点名。
- **待裁-2**：本轮 ⛔ **真跑** `emit_unique_palette_v2.py`——v4 一落、`DE-FRESH` 转绿、干跑显示 new_assets 无红 ⇒ 真跑就会写唯一表（＝覆写已交付件＋刷掉 inbox 取数时刻）。要我出真跑证据，请点名「授权覆写唯一表」或授权我把 emit 拷进沙箱（拷 `resources/**`＝5.64 MiB・`production` 锚点面另议）。
- **待裁-3**：CAW 抬头那句「⛔ 改任何判据与 rc 语义」与裁-ZF 的 rc 分档**正面冲突**。我**没动那句抬头**（⛔ 自改正典断言）・只在自家注释里记了冲突。是否由你把口径改成「⛔ 改判据・rc 分档按裁-ZF」？
- **待裁-4**：裁-ZF 之后 `CHECK-RED`／`CHECK-GREEN` 末行的括号里追加了「非文本＝N」一枚字段（只在末行追加・合本件抬头口径）・但下游若有按 `files=（…）` 字面匹配的脚本会漂。要不要我出一份受影响清单？（本轮 5 跑末行均带该字段・见 §四）
- **待裁-5**：`check_after_write.py` 的 DE 段位置我**挪早**了（旧版排在「无 BAK ⇒ exit(2)」之后＝png 输入下根本跑不到）・这是我自己加的块、但**改了输出顺序**。若别处的对撞脚本按顺序读，请以本件为准。
- **待裁-6**：唯一表 v2 抬头仍钉着旧尺 `f2e57dfd`／37 423 B／LF 566・现扫 CAW＝`ae4e3f5a`；这条**表体陈旧钉**要不要我改（改表＝动已交付件）・还是由你走重出令。
- **待裁-7**：§29.2 附带的命名口径（「v3 系往后的图集落架件文件名须带世代号，或落架时同步写一份 `LINEAGE.txt`」）落点在 `resources/**`・我对该区只读・⛔ 改名。全盘现扫同名件 11 枚（含三枚叫 `hero128_atlas.png` 而内容是 v2），已写进 v4 的 `naming_defect_裁-GG`。
- **史料**：`r281_de_gate_v2.py` 的 §五-4「真拦的合理位置在 `main` 写盘前・那是改语义」句・以及 DE 门交回件 v8 里所有按旧数（三态／rc 值域／`f46bd6bb` 判据体钉）写的句子，**本轮改动后已陈旧**・⛔ 我回改历史交付件（原样入册）・新序 v1 起以本件为准。

## 七・复核命令原文

```
grep -rn '真拦在唯一表 v2 复跑前' _tools/sp46_quality
grep -n 'opaque_px"] == 0' _tools/sp46_quality/de_gate_lib.py
grep -n 'legacy_observed' _tools/spr44_scene/emit_unique_palette_v2.py
grep -n 'UNCLASSIFIED-NONTEXT' _tools/check_after_write.py
PYTHONDONTWRITEBYTECODE=1 python _tools/sp46_quality/r283_baseline_v4.py
PYTHONDONTWRITEBYTECODE=1 python _tools/sp46_quality/r284_wiring_verify_v1.py
```
