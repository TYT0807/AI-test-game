# SPR47_编程侧交回_裁ZQ豁免四条与emit干跑清单・v2（S47 新序列・接 `SPR47_编程侧交回_DE判据体接线与rc语义_v1.md`）

**出件**：编程侧（S47）・**本次执行者＝编程侧（路由 `d132347b-8276-5eb9-a379-7e9edf5ddb80`）**（裁-R 抬头字段）
**写权区**＝`_tools/sp46_quality/` 与 `production/sprint-47/`（＋§三-③ 授权的三枚接线文件・本件只动 `_tools/spr44_scene/emit_unique_palette_v2.py` 的一处**加打印**）
**本件寻址**（裁-ZJ）・路径＋md5：`production/sprint-47/SPR47_编程侧交回_裁ZQ豁免四条与emit干跑清单_v2.md`・现扫身份见日志 `ZQ|MINT` 行（写盘后现扫）・⛔ 以署名窗名寻址
**扫描时刻**＝2026-12-10T17:13:03+0800・**刀**＝`_tools/sp46_quality/r285_zq_exemption_v1.py`・**日志序列名**＝`r285_zq_exemption_v1__run4.log`
**依据**（裁-ZD・每条带盘上出处）・§37.7 裁-ZQ 四条硬条件、§37.6 交付时刻重扫身份＋SR-16、§三-③ 接线授权、§36.6「基准表本体这一笔先不动」

**史料**（⛔ 覆写已交付件）・同茎前序件 `SPR47_编程侧交回_裁ZQ豁免四条与emit干跑清单_v1…v2` 原样留盘・本件为**同轮补发现的重出**・v1 里未含「emit 跑不完」与「同名双枚唯一表」两节・⛔ 再引 v1 的 §三／§四・编号由交回动作定（裁-R）

## 〇・改动面身份（现扫・按 §37.6 交付时刻重扫，⛔ 沿用上一回合）

| 件 | md5-8／字节／LF／CR |
| --- | --- |
| `_tools/sp46_quality/de_gate_lib.py` | 3e4a593f／14315 B／LF 285／CR 0 |
| `_tools/sp46_quality/r285_zq_exemption_v1.py` | aa59d70b／31256 B／LF 546／CR 0 |
| `_tools/spr44_scene/emit_unique_palette_v2.py` | 0b6b4a0d／31369 B／LF 551／CR 0 |
| `_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json` | cd90b18d／54942 B／LF 2103／CR 0 |
| `resources/texture/hero128_atlas.png`（在架尺） | md5-8 c8e6dc5f／sha256-8 24186d32／49317 B／mtime 2026-12-09T09:12:07+0800 |

emit 本轮差分＝**纯加打印**（新增 `DE-EXEMPT-SET` 汇总行＋逐枚 `·` 明细行＋`struct_ok` 不闭合时 `DE-GATE-ABORT`・rc 2） ・⛔ 改既有判定与 rc 分档・负控落点见 §二

## 一・裁-ZQ①＋②・豁免集现读逐枚原文与枚数断言（在架实况）

| 面 | 现扫 |
| --- | --- |
| 豁免集（在架实况） | 声明字段 2 枚／吃豁免 1 枚／豁免作废 0 枚／`len()` 断言＝通过 |
| 逐枚原文 | 出处字段 `source_png`・路径 `resources/texture/hero128_atlas.png`・声明 md5-8 `c8e6dc5f` ⇄ 盘上 `c8e6dc5f`・豁免＝吃到・身份相符・盘上 md5-8＝声明值＝c8e6dc5f |
| 逐枚原文 | 出处字段 `in_service.in_service_png`・路径 `resources/texture/hero128_atlas.png`・声明 md5-8 `c8e6dc5f` ⇄ 盘上 `c8e6dc5f`・豁免＝吃到・身份相符・盘上 md5-8＝声明值＝c8e6dc5f |
| 裁-ZQ④ | 豁免件**量了不拦**・单列成栏・⛔ 进 rc・⛔ 与「登记一致」混谈（emit 的 `DE-EXEMPT` 行与此同源） |

## 二・裁-ZQ③・两条负控（缺一即不交）

| 负控 | 做法（沙箱副本・⛔ 动正典） | 现扫结果 | 断言 |
| --- | --- | --- | --- |
| ① 删 `hero_atlas_role` | `_tools/sp46_quality/_r285_neg/neg1_no_hero_atlas_role.json` | 豁免集枚数 0・态＝未登记・verdict＝RED | ✅ |
| ② `source_png` 指向真新件 | `_tools/sp46_quality/_r285_neg/neg2_source_png_to_new_asset.json`・新件＝沙箱合成件 `_tools/sp46_quality/_r285_neg/new_asset_probe.png` | 豁免作废 1 枚・新件态＝未登记・verdict＝RED | ✅ |
| ③（我加码・非你点单）两路字段＋md5 钉全伪造 | `_tools/sp46_quality/_r285_neg/neg3_forged_identity.json` | 豁免层被洗白（认下 1 枚）⇒ 但 `freshness()` 塌＝ok False・原因＝尺子过期・先重锚再谈合规・整件 md5 相同但逐格哈希对不上（24 格）：r0c0／r0c1／r0c2／r0c3／r1c0／r1c1／r1c2／r1c3 | ✅ |

⛔ 把负控读成「在架基线有病」：三枚副本全住我的沙箱・`_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json` 与 `in_service` 块一字节未动（写前写后同身份・见日志 `ZQ|BASELINE-UNTouched` 行）。

## 三・裁-ZQ 补条・emit 真跑的 dry-run 清单（会写哪些路径／几个／各多少字节）

emit 当模块装进本进程・**只把 `OUT_MD`／`OUT_DIR` 两个常量改指我的沙箱**・真调 `main()`・判定链走真代码、落盘落沙箱・返回码＝**未返回（崩栈）**。清单：

| 面 | 真落点（若你认令） | 本轮渲染实测 | 与在架件的关系 |
| --- | --- | --- | --- |
| 唯一表 v2（覆写已交付件） | `_tools/spr42_gemini_inbox/SPR44_出厂色板唯一表_v2.md` | 本轮没渲染出来（rc＝None・⛔ 把「没跑到」当「不写」） | — |
| 机读台账 | `_tools/spr44_scene/out/lineage_v2.tsv` | 6ce8adb8／17846 B／LF 114／CR 0 | 在架旧值＝971e3735／17494 B／LF 113／CR 0 |
| 机读台账 | `_tools/spr44_scene/out/lineage_v2.json` | 1efa325c／41311 B／LF 1923／CR 0 | 在架旧值＝1095fa2e／40745 B／LF 1906／CR 0 |

🔴 **真调当场崩栈**＝`FileNotFoundError: [Errno 2] No such file or directory: 'D:\\Create\\Game\\test-1\\production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md'`・崩点在两处写盘**之后**（句子锚＝`PL = A.load_palettes()`・按 裁-WW 附则 ⛔ 行号锚）・⇒ **今天真跑根本到不了唯一表 v2 那一写**。

DE 段原话（stdout 里可 grep）・**三行齐全**：

```
DE-FRESH 基线＝_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json・有 in_service 块＝True・`in_service_md5`＝c8e6dc5f ⇄ 盘上 md5-8＝c8e6dc5f・逐格哈希声明 24 格／现算 24 格／对不上 0 格・⇒ 尺子对在架件・整件 md5 与 24 格逐格哈希全同
DE-EXEMPT resources/texture/hero128_atlas.png・态＝基线豁免（正本・⛔ 充当尺）・窗 512x768・色种 292・对表不中 228・verdict RED・⛔ 进 rc・依据＝§29.8 基线自述「正本 + 登记豁免」・⛔ 白名单（现读）
DE-EXEMPT-SET 基线＝_tools/spr42_gemini_inbox/_palette/project_baseline_v4.json・声明字段 2 枚／吃豁免 1 枚／豁免作废 0 枚／点名 1 行・枚数断言＝通过・依据＝§37.7「豁免集只允许等于『声明自己是尺的那几枚』・多一枚即红」＋「豁免不得洗白任意文件」
DE-LEGACY 存量件越界／量不出＝111 件・记 `legacy_observed`（非规范）・⛔ 进 rc・⛔ 为过门批量塞进色板表（裁-XY）・点名＝resources/texture/generated/boss_prism_core.png[RED]／resources/texture/generated/boss_prism_death_shard.png[RED]／resources/texture/generated/boss_prism_shard.png[RED]／resources/texture/generated/chest_closed.png[RED]／resources/texture/generated/chest_open.png[RED]／resources/texture/generated/door_closed.png[RED]／resources/texture/generated/door_open.png[RED]／resources/texture/generated/icon_affix_armor.png[RED]
DE-GATE-OK new_assets 态判红＝0・登记台账 112 行・存量记账 111 行・⇒ 放行写盘```

后置断言（中止类动作必做）：正典 `OUT_MD` 写前写后 md5-8／字节／mtime 全同・`_tools/spr44_scene/out/` 条目数不变・⇒ **本刀对 `resources/**` 写次数＝0・对唯一表 v2 写次数＝0**

## 四・emit 今天跑不完（依赖缺件）・我上一轮两句前提在此作废

emit 的取数件之一不在盘上・本刀真调 `main()` 因此崩栈。逐条盘上证据：

| 面 | 现扫（含命令原文） |
| --- | --- |
| 声明的依赖 | `_tools/spr44_scene/art_palette_audit.py` 里 `SRC_S42 = "production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md"`・件身 md5-8 22de30b3／sha256-8 6766764c／21893 B／mtime 2026-12-07T16:40:30+0800 |
| 盘上是否存在 | `find production -iname '*W8生图反哺*'` ⇒ **命中 0 枚**（＝查无）・⛔ 我据此判它「被谁删的」 |
| git 里的删除痕迹 | `git -c core.quotepath=false ls-files -d` ⇒ **已删未提交 13 枚**・全部带 `W8` 字样（明细见日志 `ZQ|DEP-GIT-ROW` 行）・其中含本依赖 |
| 连带面 | 上一轮接线交回件 §三「若此刻真跑 emit・rc＝0」与 §六 待裁-2「真跑就会写唯一表」**两句前提作废**・以本件为准（⛔ 我回改历史交付件・原样入册） |

⛔ 我从 git 恢复这些件（不是我的写权区・也不在你令里）・只报数。

## 五・待裁（我把刀跑完・⛔ 我自裁）

1. **emit 真跑的令我⛔ 接**（§37.7 补条要的清单已交・见 §三）・但**先报一条更正**：上一轮我在 `SPR47_编程侧交回_DE判据体接线与rc语义_v1.md` §三 写的「若此刻真跑 emit 的判定：rc＝0・会放行写盘」和 §六 待裁-2 的前提「真跑就会写唯一表」**都不成立**——本轮真调 `main()` 坐实它在写盘**之后**崩栈（依赖缺件・见 §四），⇒ 今天真跑只会刷掉两枚机读台账、到不了唯一表 v2。**要覆写唯一表就得先修那枚缺的取数件**（在你的写权区里・我 ⛔ 恢复别人的件）。
2. **负控③ 暴露的残余边界・请你判够不够**：把基线的 `source_png`＋`in_service_png`＋两枚 md5 钉**一起**改掉・豁免层（`exempt_report`）认得下来・只有 `freshness()` 靠 24 格逐格哈希把它拦在 ABORT・⇒ 洗白的真实门槛＝「改基线自述」。本批 ⛔ 动基准表本体（§36.6 原话）・所以这层只能靠**基线件自己的身份登记**。要我把 v4 的 md5 也钉进门（盘上 v4 ⇄ 交付件里声明的 md5 不等即 ABORT）请点名・那是**加一道尺子**・不是改口径。
3. **`DE-EXEMPT-SET` 的 rc 归属**：我按「多一枚即红」落成了 rc＝2（UNCLASSIFIED・尺子的病）・⛔ 新码・与裁-ZF 的分档一致；但 §〇 rc 语义变更清单里 emit 的 2 原义＝「尺子过期」・现在 2 扩成「尺子自述不闭合（过期∪豁免集不闭合）」・要不要在正稿里把这句补进 裁-ZF 的清单・请你裁。
4. **同名双枚唯一表・emit 写的不是门读的那枚**（本轮现扫）・`emit_unique_palette_v2.py` 的 `OUT_MD` ＝`_tools/spr42_gemini_inbox/SPR44_出厂色板唯一表_v2.md`・而判据体 `de_gate_lib.REG` ＝`production/sprint-44/SPR44_出厂色板唯一表_v2.md`・两枚逐字节相同＝True・非硬链接・权威本按 `_tools/spr44_scene/logs/_s45r21_sync_v1.py` 那句是**后者**（交付层）・⇒ 真跑 emit 只刷非权威那枚・门读的登记台账**不会跟着新**・裁-Q 的「写入换豁免」通道实际接错了一枚文件・改 `OUT_MD` 或改 `REG` 都算改语义・我 ⛔ 自裁・请你点名改哪一侧（连带 §37.7 那条「先交清单再写」的范围也要重定）。

## 六・复核命令原文

```
grep -n 'exempt_report\|多一枚即红\|struct_ok' _tools/sp46_quality/de_gate_lib.py
grep -n 'DE-EXEMPT-SET' _tools/spr44_scene/emit_unique_palette_v2.py
grep -n '豁免不得洗白任意文件' production/sprint-47/SPR47_设计实稿_世界尺度换代与真点同轴_v1.md
grep -n 'SRC_S42 =' _tools/spr44_scene/art_palette_audit.py
find production -iname '*W8生图反哺*'
git -c core.quotepath=false ls-files -d
ls -l --time-style=full-iso _tools/spr42_gemini_inbox/SPR44_出厂色板唯一表_v2.md _tools/spr44_scene/out/ | head
PYTHONDONTWRITEBYTECODE=1 python _tools/sp46_quality/r285_zq_exemption_v1.py
```
