# SPR47 编程侧交回・D-E 色板准入门 v6

- 出件：编程侧・刀体 `_tools/sp46_quality/r276_de_gate.py`・扫描时刻 2026-12-10 15:22:53・⛔ 改外观／⛔ 改色板表／⛔ 碰 `resources/**`
- **一句话**：门已落成可执行体（rc≠0 才算过）・量具三枚自证一绿两红；但你举的实例 `icon_guard.png` 经现扫属**存量登记豁免**、不在 new_assets 管辖内，且今日门内候选＝**0 件（门空转）**・⛔ 把本轮 rc=0 读成「generated/** 全绿」・边界基准待你裁（§四）

| 正典件 | 现扫身份 | 断言 |
|---|---|---|
| 基准表 `project_baseline_v3.json` | 24020744/42739B/LF1905/CR1905 | slot_count＝65・gate.D_E 三键齐 |
| 源图集 `production/sprint-44/hero/hero128_atlas_v2.png` | 55965307/46914B | 与表内 source_md5 55965307 一致 ⇒ 表仍在执行 |
| 登记台账 `SPR44_出厂色板唯一表_v2.md` | 2898fb9a/28161B/LF242/CR0 | TSV 行 112 张・本域族分布见 §二 |
| 普查件 `texture_census_v1.json` | 43dd5fc8/853292B/LF44433/CR44433 | 取数时刻 2026-12-06 20:36:08・只作对照・⛔ 当登记 |

## 一、门是什么（口径写全）・以及此前为什么没有门

- 判据＝**不透明色集合（口径 A・a==255）严格 ⊆ 基准表 65 槽**・逐值精确比对・⛔ 用 le4/le8/le16 容差半径当准入（那是 census 的读数，不是闸）；
- 空集不算过：进集像素＝0 时另发 `EMPTY` 行・⛔ 计入绿（承「A≥128 像素数＝0 但 alpha 最大 90」那条阴性教训）；
- 管辖域内逐张按登记态分三档报：登记一致／登记后漂移／未登记・每档各计数・⛔ 合并成一个数・⛔ 拿普查的族标签当本门读数；
- 此前状态：`gate.D_E` 只活在 `project_baseline_v3.json` 的**描述文本**里（现扫计数见日志 CANON-GAP 行：D_E 80 行／subset_of_table 17 行／被断言消费 0 行）・唯一表 v2 的族列是人读标签・规则 2「色集 ⊆ 65 槽」没有 rc・⇒ 本件补执行体・⛔ 改判定规则本身。
- ⚠ `subset` 一词两义・⛔ 混读：`_tools/spr42_r114/s449_build_subset_gate.py _tools/spr42_r114/s449_subset_gate_car.py` 是**文件清单子集**闸（候选文件是否 ⊆ 导入契约・rejects＝subset-unknown／duplicate／out-of-range）・已活但管不着色板・与 `subset_of_table`（色集义）无关。

## 二、管辖域现扫（generated/** 共 83 张）

| 态 | 张数 | 门是否管辖 |
|---|---|---|
| 登记一致（md5-8 与唯一表 v2 逐字同） | 83 | ⛔ 不管・裁-197 登记豁免・⛔ 要求收敛 |
| 登记后漂移（同路径 md5 变了） | 0 | ✅ 按新产出走门 |
| 未登记（唯一表 v2 无此行） | 0 | ✅ 按新产出走门 |

- 族分布（登记侧账）・⛔ 与本门红绿混读：本域 83 张＝LEGACY 57／UNPROVEN 26・TSV 全域 112 张（另 29 张在 `resources/` 其它目录）・求和相符＝True；
- LEGACY 依唯一表 v2 §一 判定规则 3「不进两栏闸」・UNPROVEN 依规则 4＝缺 E1 锚点（⛔ 目录名／文件名／mtime 当血统）。
- 普查后重产件（裁-205 取数之后盘上换过内容、本刀重量的件）：resources/texture/generated/cellar_bg.png（普查 2280 B 测得 58 不中・现盘 7347 B 测得 0 不中・⇒ 普查后重产・非量具失配）・⇒ 这类件是门唯一量得到的落点・重登记由 `emit_unique_palette_v2.py` 负责・本刀 ⛔ 写表。

## 三、门有效性自证（三枚合成件・只落 `_tools/sp46_quality/de_gate_selftest/`・⛔ 入 resources）

| 合成件 | 构造 | 门的判定 | 证明的是 |
|---|---|---|---|
| `st_pass_in_slots.png` | 4 个纯 65 槽色值（#4D3D35 #922A2A #D4B79B #9F2F2E） | PASS | 门不把合规件判红（非恒红） |
| `st_red_d1.png` | 槽位 #4D3D35 单通道 +1＝#4E3D35（d=1.0） | RED | 门是**严格** ⊆・容差不放行（非恒绿的宽松版） |
| `st_red_legacy_colors.png` | 逐字节复制 `icon_guard.png` | RED・不中 3 色 | 你举的实例色集确实不 ⊆ 65 槽（§四） |

- 不中明细（第三枚・逐色带最近槽与距离）：#6EA0DC 60px→最近 #3F5B8E(刀光) d=114.3／#1A1A20 32px→最近 #1B1617(暗墨) d=9.9／#E6E6EB 10px→最近 #E1C4A8(老木) d=75.3；
- ⚠ 三枚都是**量具自检**・不进任何断言・不进 rc。

## 四、待裁（⛔ 我自裁）・你举的实例与边界基准

1. **实例不符**：`icon_guard.png` 现扫 cc412fd4/160B・mtime 2026-11-05 13:43:04・唯一表 v2 已登记（族 LEGACY・登记 md5 与盘上逐字同）・依 gate.D_E 原文属 `existing_assets`＝「逐色登记进表・不反过来要求它向表收敛」⇒ 它**不是**「属 new_assets 管辖却没走门」・而是「已走登记豁免」。原行全文：`resources/texture/generated/icon_guard.png	cc412fd4	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z`；
2. **门空转**：今日门内候选＝0 件（未登记 0／漂移 0）・rc=0 的含义是「自唯一表 v2 取数后没有新落盘、也没改过盘的 generated 件」・⛔ 读成「83 张色板合规」——本刀现扫口径 A 下有对表不中色值的＝**82/83 张**・全绿只有 1 张（cellar_bg.png）・本域族分布＝LEGACY=57／UNPROVEN=26（LEGACY 依规则 3 不进两栏闸）・⇒ 豁免是记账、不是合格・门今天没量到东西不是因为没东西可量。
3. **边界基准三选一**：甲「不在 census 行内」＝0 件・乙「mtime 晚于普查取数」＝1 件・丙「不在唯一表 v2 md5 行内（本刀默认）＝0 件・我按丙落是因为裁-197 的措辞是「登记进表」而非「进普查」；
4. **接线位置**：门体在 `_tools/sp46_quality/r276_de_gate.py`・`gate_one(path)` 可直接 import；生产侧接点＝`_tools/spr25_art_gen.py` 的 `verify()`（现扫 `def verify` 在 `:399`）・`_tools/spr44_scene/emit_unique_palette_v2.py` 的重登记录・以及 `check_after_write.py` 改动范围门・**都在我的写权区外**（本批写权＝`_tools/sp46_quality/` ＋ `production/sprint-47/`）・⇒ 接线这几行请你或授权我落，⛔ 我自行越区。

## 五、出口自检三行

1. 交付齐：可执行门（rc 语义）・管辖域三态表・门有效性自证三枚・实例现扫・边界基准并列与待裁・本三行；
2. 边界守住：⛔ 改 `resources/**`（合成件只落 `de_gate_selftest/`）・⛔ 改 `project_baseline_v3.json`／唯一表／census・⛔ 拆色板表重建（源图集 md5 与表内登记逐字一致＝表在执行）・⛔ commit／push・⛔ 刷 `SPR21-FROZEN.md5`；
3. 口径如实：本轮 rc＝0・含义＝门内候选 0 件其中红 0 件・⛔ 把空转读成全绿・⛔ 把 LEGACY 的已知不中色读成新红。

