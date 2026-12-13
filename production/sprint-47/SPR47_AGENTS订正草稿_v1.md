# SPR47・AGENTS 订正草稿 v1（作者执笔件・主理人只备弹药）

- 权属：`AGENTS.md` 作者件——本草稿**不由任何窗代落笔**，只把「原句逐字 → 新句」备好；作者愿意时逐组替换，或整件弃用都不欠账。
- 取数：全部「原文」＝主理人 2026-12-13 23:2x 现读 `AGENTS.md`（0e3af174／213 799 B／LF 694／CR 0・mtime 12-10 15:42:48 未动）逐字摘录；行号只作定位辅助，**落笔时以句匹配**（45 延伸规矩）。
- 弹药面：新值全部来自已入库正典——冻结表新面 7b3403c0（§H227）・远端 tip 34d8bb4（§H228 亲证）・v7 色基现读（54 619 B／5f848acb／69 槽／CYAN 在・LIT／COPPER 不在键面・mtime 12-13 21:47）。

## 组一・§2 冻结权威行（磁盘行 72・三处替换）

**1a.** 原句片段：
`**现读非空行 39・\`3ce6d326\`／2 084 B／LF 39／CR 0**，文件级字节快照；本行所有数字取数时刻 2026-12-10T15:42:48+08:00`
→ 替换为：
`**现读非空行 39・\`7b3403c0\`／2 084 B／LF 39／CR 0**，文件级字节快照；本行所有数字取数时刻 2026-12-13T23:27+08:00（S47 收官重取）`

**1b.** 原句片段：
`✅ **已于 S44 收官由主理人重取为 39 枚有效**`
→ 替换为：
`✅ **已于 S44 收官由主理人重取为 39 枚有效・S47 收官（12-13）再重取：改 9 行／30 行未变・刷后自校 39/39・预刷备份 \`_tools/spr47_closeout/backup/\`**`

**1c.** 原句片段（自「`md5sum -c` 现读＝」至「§四）。」整段）：
`\`md5sum -c\` 现读＝**OK 35／FAILED 4／MISS 0**・FAILED 四项＝\`scripts/assets.gd\`／\`scripts/game_main.gd\`／\`scripts/player.gd\`／\`scripts/validate.gd\`＝**已知漂移・待主理人收官重 pin**（四项盘⇄表值见 \`production/sprint-47/SPR47_编程侧交回_xicon告警与门控捕获_v1.md\` §四）。`
→ 替换为：
`\`md5sum -c\` 现读＝**OK 39／FAILED 0／MISS 0**・rc 0（S47 收官重取即闭合；旧「已知漂移四项」＋ game_state／hud／menu／slug／turret 共 **9 枚**已随 12-13 新 pin 收编・逐枚对名见台账 §H227）。`

（同段行尾「24 OK / 10 FAILED＝34 行表时代读数・已过期」的自注仍成立，不动。）

## 组二・色基准三处（v3/65 → v7/69・磁盘行 344／376／495）

**2a.** 行 344 原句片段：
`🔴 **12-06 裁-192 起基准表已扩为 65 槽**（正本 \`_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json\`，`
→ 替换为：
`🔴 **12-06 裁-192 起基准表扩为 65 槽（v3）・12-13 起正本再扩为 69 槽**（正本 \`_tools/spr42_gemini_inbox/_palette/project_baseline_v7.json\`・54 619 B・md5-8 \`5f848acb\`，`

**2b.** 行 376（CENSUS-A 行）原句片段：
`比对 \`project_baseline_v3.json\` 的 **65 槽**`
→ 替换为：
`比对 \`project_baseline_v7.json\` 的 **69 槽**`
同段 ⚠ 句另加一条注（接在「无判别力」句后）：
`⚠ 12-13 起补：v7＝从现役正本归纳的基线，「65 槽与现库纹理逐值零交集」是 **v3 时代结论**・判别力已反向——CENSUS-A 对 v7 须重跑一遍才有新读数，⛔ 沿用旧零交集句当现状。`

**2c.** 行 495 表行：
`| 色基准 | \`_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json\` | 42 739 B @12-06 16:40・**65 槽**；唯一高亮＝\`CYAN\` 笔尖青焰（\`LIT\`／\`COPPER\` 已退场） |`
→ 替换为：
`| 色基准 | \`_tools/spr42_gemini_inbox/_palette/project_baseline_v7.json\`（v3 退居 lineage） | 54 619 B・md5-8 \`5f848acb\` @12-13 21:47・**69 槽**；唯一高亮＝\`CYAN\` 笔尖青焰（v7 键面现读已不含 \`LIT\`／\`COPPER\`） |`

## 组三・批史一行（可选・作者自愿才加）

§2 现状段首行（磁盘行 17 一带的批次进度句若存在）或本文件批次记录处，可加：
`S45–S47 已于 12-13 收官：三 commit（2ec5a8e C1 47 枚／daf6a16 C2 891 枚／5213b9f C3 AGENTS 快照）＋收官枚 34d8bb4＝远端 main 现 tip（主理人 ls-remote 亲证）・工作树净・冻结 39/39。`
⛔ 该枚的 C3 语义照旧：AGENTS **内容**不因任何 commit 而变——本草稿所有改动只由作者执笔。

## 落笔规程

1. 逐组替换前对 `AGENTS.md` 现读一次（本草稿摘录时刻 12-13 23:2x・若彼时句已被你改动作废该组即可）。
2. 替换后可跑 `md5sum -c production/sprint-21/SPR21-FROZEN.md5`（预期 39/39・rc 0）作自证——AGENTS.md 不在冻结 39 枚内，改它不动冻结表。
3. 改后 `git add AGENTS.md && git commit`（编程侧执行 push 照既有规程：HTTP/1.1・postBuffer・lease 现锚）。
