# SPR44・出厂色板唯一表 **v1（草案・正本待主理人签）**

- 取数时刻＝**12-07 17:10:05（本地）＝2026-12-07T09:10:05Z（UTC）**
- 生成刀体＝`_tools/spr44_scene/emit_unique_palette_v1.py`（**⛔ 手抄值**・每个十六进制都由本脚本现读盘上出处）・身份＝`9466eb0e`／18868 B／LF 319
- 依据＝主理人 **裁-8**（`SPR44_主理人核验_Aprime收口与churn尺失效.md` §十四〔五〕）・**不做合并版・择血统**
- 本件性质＝**草案**・⛔ 生效・⛔ 据本件重画任何图・⛔ 取 §13.x 号・⛔ 碰台账
- v1 已被 v2 取代・现件＝`_tools/spr42_gemini_inbox/SPR44_出厂色板唯一表_v2.md`・全 32 位 `17a1d2a5086b9cccd884269c88f1c0f4`・取数 18:28:22

## 〇・两栏制（一句话）

| 族 | 允许集 | 真相源（盘上出处）・取数时刻 12-07 17:10:05 |
|---|---|---|
| **A・角色／道具精灵** | P1 家族 **10** 名不透明 ＋ 1 枚全透明 `CLR(0,0,0,0)`（`_tools/spr25_art_gen.py:31`）・**≤10 色／硬边／四角透明** 三闸只作用本族 | `_tools/spr25_art_gen.py:32-41` 逐行现读（见 §一） |
| **B・场景／背景** | `project_baseline_v3.json`.`slots` **65** 槽（64 池＋1 破例）・⛔ ≤10 闸・⛔ 四角闸（主理人裁定 2／3） | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json` 逐槽现读（见 §二） |
| **其余** | **全部 RETIRED**（逐个点名・附出处・附现网在用张数） | 见 §三 |

## 一・A 族允许集（10 名・逐值带行号）

| 色名 | 值 | 盘上出处 | 在 65 槽基线内？ | 现网在用张数 |
|---|---|---|---|---|
| `BONE` | **`#DCD5C4`** | `_tools/spr25_art_gen.py:36` | **否** | 10 |
| `BROWN` | **`#4A4038`** | `_tools/spr25_art_gen.py:34` | **否** | 21 |
| `COPPER` | **`#96744C`** | `_tools/spr25_art_gen.py:41` | **否** | 6 |
| `CYAN` | **`#5F8C86`** | `_tools/spr25_art_gen.py:40` | **否** | 6 |
| `GREY` | **`#2B2B33`** | `_tools/spr25_art_gen.py:33` | **否** | 14 |
| `INK` | **`#1A1A1F`** | `_tools/spr25_art_gen.py:32` | **否** | 23 |
| `LIT` | **`#E8B260`** | `_tools/spr25_art_gen.py:39` | **否** | 5 |
| `RUST` | **`#C2723A`** | `_tools/spr25_art_gen.py:37` | **否** | 7 |
| `RUST_DIM` | **`#926440`** | `_tools/spr25_art_gen.py:38` | **否** | 4 |
| `STONE` | **`#6E6960`** | `_tools/spr25_art_gen.py:35` | **否** | 2 |
| `CLR`（全透明） | `rgba(0,0,0,0)` | `_tools/spr25_art_gen.py:31` | — 不参与 a==255 口径 | — |

⚠ **A 族的 10 个值・一个都不在 65 槽基线里**（逐值实测＝BONE ✗・BROWN ✗・COPPER ✗・CYAN ✗・GREY ✗・INK ✗・LIT ✗・RUST ✗・RUST_DIM ✗・STONE ✗）⇒ 两族是真分裂・⛔ 谁「兼两栏」。

## 二・B 族允许集（65 槽・逐槽带行号）

| # | 槽值 | 盘上出处（行号） | 在 A 族？ | 现网在用张数 |
|---|---|---|---|---|
| 1 | **`#000002`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:804` | 否 | 0 |
| 2 | **`#020104`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1392` | 否 | 0 |
| 3 | **`#030306`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:594` | 否 | 0 |
| 4 | **`#050507`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1140` | 否 | 0 |
| 5 | **`#080407`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1350` | 否 | 0 |
| 6 | **`#090709`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:657` | 否 | 0 |
| 7 | **`#0B080A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:195` | 否 | 0 |
| 8 | **`#100A0C`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:951` | 否 | 0 |
| 9 | **`#110C0E`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:636` | 否 | 1 |
| 10 | **`#131011`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1245` | 否 | 1 |
| 11 | **`#171112`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:258` | 否 | 0 |
| 12 | **`#1B1617`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:615` | 否 | 1 |
| 13 | **`#1D1112`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1119` | 否 | 0 |
| 14 | **`#221817`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:237` | 否 | 0 |
| 15 | **`#231C1B`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:279` | 否 | 0 |
| 16 | **`#262020`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:363` | 否 | 1 |
| 17 | **`#2D2422`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:174` | 否 | 0 |
| 18 | **`#2E1F1E`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1182` | 否 | 0 |
| 19 | **`#2F2826`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1161` | 否 | 1 |
| 20 | **`#311415`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:783` | 否 | 0 |
| 21 | **`#332A28`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:384` | 否 | 0 |
| 22 | **`#382F2C`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:405` | 否 | 0 |
| 23 | **`#39322F`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:930` | 否 | 0 |
| 24 | **`#3E2925`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1203` | 否 | 0 |
| 25 | **`#3E322D`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1266` | 否 | 1 |
| 26 | **`#3F5B8E`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1413` | 否 | 0 |
| 27 | **`#423733`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:342` | 否 | 0 |
| 28 | **`#47151A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1287` | 否 | 0 |
| 29 | **`#48322A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:552` | 否 | 0 |
| 30 | **`#4A1E1E`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:489` | 否 | 0 |
| 31 | **`#4D3D35`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:69` | 否 | 0 |
| 32 | **`#4E3931`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:867` | 否 | 0 |
| 33 | **`#51423A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:153` | 否 | 0 |
| 34 | **`#602022`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:909` | 否 | 0 |
| 35 | **`#604035`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1077` | 否 | 1 |
| 36 | **`#62362F`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1035` | 否 | 0 |
| 37 | **`#632928`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:699` | 否 | 0 |
| 38 | **`#63483A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:825` | 否 | 0 |
| 39 | **`#644F41`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:846` | 否 | 0 |
| 40 | **`#6E594B`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:468` | 否 | 0 |
| 41 | **`#722325`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:993` | 否 | 0 |
| 42 | **`#762A29`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:300` | 否 | 0 |
| 43 | **`#7A4C3D`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:531` | 否 | 1 |
| 44 | **`#815C47`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1056` | 否 | 0 |
| 45 | **`#842728`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:741` | 否 | 0 |
| 46 | **`#843330`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1371` | 否 | 0 |
| 47 | **`#856550`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:447` | 否 | 0 |
| 48 | **`#862C2C`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:321` | 否 | 0 |
| 49 | **`#8C715C`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:678` | 否 | 1 |
| 50 | **`#922A2A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:90` | 否 | 0 |
| 51 | **`#9E745A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:573` | 否 | 0 |
| 52 | **`#9F2B2A`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1224` | 否 | 0 |
| 53 | **`#9F2F2E`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:132` | 否 | 0 |
| 54 | **`#9F7A5E`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:510` | 否 | 0 |
| 55 | **`#A23834`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1329` | 否 | 0 |
| 56 | **`#A56752`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1308` | 否 | 0 |
| 57 | **`#A58266`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:720` | 否 | 0 |
| 58 | **`#A68B73`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1098` | 否 | 0 |
| 59 | **`#A97D60`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:216` | 否 | 0 |
| 60 | **`#BC8A6D`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:888` | 否 | 0 |
| 61 | **`#BE967B`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:426` | 否 | 0 |
| 62 | **`#C1A68B`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:1014` | 否 | 0 |
| 63 | **`#D0AD92`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:762` | 否 | 1 |
| 64 | **`#D4B79B`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:111` | 否 | 0 |
| 65 | **`#E1C4A8`** | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:972` | 否 | 1 |

## 三・RETIRED 逐个点名（其余全部退场）

| 色名 | 值 | 出处（口径・文件:行） | 现网在用张数 | 在用件（前 4 个）・⛔ 本件不修 |
|---|---|---|---|---|
| `ASH` | **`#3A3F48`** | P6 `_tools/spr26_art_gen.py:35` | 2 | resources/texture/wraithswarm.png・resources/texture/浮游炮.png |
| `BONE` | **`#C6C5BC`** | P6 `_tools/spr26_art_gen.py:37` | 1 | resources/texture/wraithswarm.png |
| `BONE` | **`#CAB097`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1844` | 0 |  |
| `BONE_HI` | **`#DDCAB2`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1845` | 0 |  |
| `BROWN` | **`#564D41`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1840` | 0 |  |
| `CLAY` | **`#A97D60`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:50` | 0 |  |
| `COOL` | **`#96BEC4`** | P6 `_tools/spr26_art_gen.py:40` | 1 | resources/texture/浮游炮.png |
| `CREAM` | **`#EAE4D2`** | P7 `_tools/zhuliren_scratch/hero48.py:22` | 0 |  |
| `CREAM_D` | **`#BEB6A4`** | P7 `_tools/zhuliren_scratch/hero48.py:23` | 0 |  |
| `DARK` | **`#2E2A32`** | P7 `_tools/zhuliren_scratch/hero48.py:24` | 0 |  |
| `DARK_D` | **`#1C1A20`** | P7 `_tools/zhuliren_scratch/hero48.py:25` | 0 |  |
| `INK` | **`#181B22`** | P6 `_tools/spr26_art_gen.py:34` | 2 | resources/texture/jie_shou_overlay.png・resources/texture/浮游炮.png |
| `KHAKI` | **`#90725E`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1892` | 0 |  |
| `MIST` | **`#747C84`** | P6 `_tools/spr26_art_gen.py:36` | 3 | resources/texture/jie_shou_overlay.png・resources/texture/wraithswarm.png・resources/texture/浮游炮.png |
| `OBSIDIAN` | **`#0B080A`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:39` | 0 |  |
| `RED` | **`#923130`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1842` | 0 |  |
| `RED` | **`#C63430`** | P7 `_tools/zhuliren_scratch/hero48.py:20` | 0 |  |
| `RED_D` | **`#902428`** | P7 `_tools/zhuliren_scratch/hero48.py:21` | 0 |  |
| `RED_DIM` | **`#5F2122`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1843` | 0 |  |
| `ROBE` | **`#D4B79B`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:43` | 0 |  |
| `ROBE_LIT` | **`#E1C4A8`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:46` | 1 | resources/texture/generated/cellar_bg.png |
| `RUST` | **`#7A604C`** | P6 `_tools/spr26_art_gen.py:41` | 1 | resources/texture/浮游炮.png |
| `RUST_D` | **`#56483C`** | P6 `_tools/spr26_art_gen.py:42` | 1 | resources/texture/浮游炮.png |
| `SKIN` | **`#CEA886`** | P7 `_tools/zhuliren_scratch/hero48.py:26` | 0 |  |
| `SLASH` | **`#405E92`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:54` | 0 |  |
| `STEEL` | **`#B2B8C2`** | P7 `_tools/zhuliren_scratch/hero48.py:30` | 0 |  |
| `STEEL_D` | **`#767C88`** | P7 `_tools/zhuliren_scratch/hero48.py:31` | 0 |  |
| `STONE` | **`#7C5B4A`** | P5 `production/sprint-42/SPR42_美术合规与原创规格_W8生图反哺管线.md:1841` | 0 |  |
| `STRAW` | **`#D6B67C`** | P7 `_tools/zhuliren_scratch/hero48.py:17` | 0 |  |
| `STRAW_D` | **`#AA8A5A`** | P7 `_tools/zhuliren_scratch/hero48.py:18` | 0 |  |
| `STRAW_DD` | **`#604E38`** | P7 `_tools/zhuliren_scratch/hero48.py:19` | 0 |  |
| `TEAL` | **`#68E2C4`** | P7 `_tools/zhuliren_scratch/hero48.py:27` | 0 |  |
| `TEAL_D` | **`#369884`** | P7 `_tools/zhuliren_scratch/hero48.py:28` | 0 |  |
| `VERMILION` | **`#922A2A`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:29` | 0 |  |
| `VERMILION_DIM` | **`#602022`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:35` | 0 |  |
| `VERMILION_LIT` | **`#9F2F2E`** | P4 `_tools/spr42_gemini_inbox/_palette/faqi_palette_v1.json:32` | 0 |  |
| `WOOD` | **`#805C3A`** | P7 `_tools/zhuliren_scratch/hero48.py:29` | 0 |  |

### 3.1 各口径相对 A 族的嵌套关系（「含嵌套子集」的实据）

| 口径 | 具名数 | 值全等在 A 族的名字 | ⛔ 在 A 族（⇒ 进 §三 退场） |
|---|---|---|---|
| P3 | 8 | 8：`BONE`,`BROWN`,`CYAN`,`GREY`,`INK`,`RUST`,`RUST_DIM`,`STONE` | 0：— |
| P4 | 16 | 8：`BONE`,`BROWN`,`CYAN`,`GREY`,`INK`,`RUST`,`RUST_DIM`,`STONE` | 8：`CLAY`,`OBSIDIAN`,`ROBE`,`ROBE_LIT`,`SLASH`,`VERMILION`,`VERMILION_DIM`,`VERMILION_LIT` |
| P5 | 10 | 3：`CYAN`,`GREY`,`INK` | 7：`BONE`,`BONE_HI`,`BROWN`,`KHAKI`,`RED`,`RED_DIM`,`STONE` |
| P6 | 7 | 0：— | 7：`ASH`,`BONE`,`COOL`,`INK`,`MIST`,`RUST`,`RUST_D` |
| P7 | 15 | 0：— | 15：`CREAM`,`CREAM_D`,`DARK`,`DARK_D`,`RED`,`RED_D`,`SKIN`,`STEEL`,`STEEL_D`,`STRAW`,`STRAW_D`,`STRAW_DD`,`TEAL`,`TEAL_D`,`WOOD` |

## 四・影响面表（按本表重算现网 112 张・**只算不修**）

「变红」＝该件的 `CENSUS_A`（a==255・exact RGB・⛔ 分桶）**不被所属族允许集包住**；「＋三闸」再叠主理人裁定（**A 族**叠 ≤10／硬边／四角・**B 族**按裁-1／2／3 ⛔ 叠这些闸）。

| 归族假设 | 绿 | 红 | 红率 |
|---|---|---|---|
| 全按 **A 族**（P1 家族 10 色）・⛔ 叠闸 | 24 | **87** | 78.4% |
| 全按 **A 族＋三闸**（≤10／硬边／四角透明）・**本表头条数** | 24 | **87** | 78.4% |
| 全按 **B 族**（65 槽）・⛔ 叠闸 | 1 | **110** | 99.1% |
| 允许「归任一族」（A∪B 并集 75 值）・⛔ 叠闸 | 25 | **86** | 77.5% |

- 参评张数＝**111**（另有 **1** 张 `CENSUS_A==0`・其色集为空・⛔ 算进「⊆ 任何表」的绿里蒙数）・名单见 §4.4。
- 🔴 **无论归哪族都红＝86 张**（这批是本表唯一无法靠归族救的存量）・其中只归 A 红而只归 B 绿＝-24 张・只归 B 红而只归 A 绿＝-1 张。
- 逐张明细（族无关的两个红名单）・见 §4.1／§4.2。

### 4.1 归 A 族会红、归 B 族绿（1 张）

- `resources/texture/generated/cellar_bg.png` `c386f9f4` 320x180・CENSUS_A=11

### 4.2 归 B 族会红、归 A 族绿（24 张）

- `resources/texture/generated/wpn_bw_beat.png` `e236757a` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_dial.png` `11c060d5` 16x16・CENSUS_A=6
- `resources/texture/generated/wpn_bw_fang.png` `e4e84ac0` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_hammer.png` `0b4712e4` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_key.png` `063a8536` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_latch.png` `d24719ba` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_ledger.png` `d4a0b521` 16x16・CENSUS_A=5
- `resources/texture/generated/wpn_bw_quiet.png` `5f9d932a` 16x16・CENSUS_A=5
- `resources/texture/generated/wpn_bw_rake.png` `96f80f23` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_ring.png` `be7ce843` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_seam.png` `666768a8` 16x16・CENSUS_A=5
- `resources/texture/generated/wpn_bw_silt.png` `8b9bba8b` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_slack.png` `e1d94513` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_bw_tide.png` `7b78156c` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_fushe.png` `56768808` 32x16・CENSUS_A=5
- `resources/texture/generated/wpn_guanglei.png` `285b6017` 32x16・CENSUS_A=3
- `resources/texture/generated/wpn_liechi.png` `aa534dc9` 32x16・CENSUS_A=5
- `resources/texture/generated/wpn_ml_cleaver.png` `d7aaf2f9` 16x16・CENSUS_A=3
- `resources/texture/generated/wpn_ml_needle.png` `82205762` 16x16・CENSUS_A=3
- `resources/texture/generated/wpn_sh_bulwark.png` `df8f9983` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_sp_thorn.png` `cdb7a9e6` 16x16・CENSUS_A=3
- `resources/texture/generated/wpn_th_kunai.png` `db8061ad` 16x16・CENSUS_A=3
- `resources/texture/generated/wpn_wd_whisper.png` `04fecb04` 16x16・CENSUS_A=4
- `resources/texture/generated/wpn_zhushan.png` `00c5513a` 32x16・CENSUS_A=4

### 4.3 两族都红（86 张）・逐张列多出来/缺少的色值

| 路径 | md5-8 | W×H | CENSUS_A | 相对 A∪B 多出来的色值 |
|---|---|---|---|---|
| `resources/texture/generated/boss_prism_core.png` | `fccb1e55` | 24x32 | 6 | #1A1A20 #1C1A22 #2C2A38 #464258 #9692B0 #D2C8F0 |
| `resources/texture/generated/boss_prism_death_shard.png` | `8fa6523a` | 16x16 | 5 | #1A1A20 #9692BA #AAA6CE #C8C4E2 #D2CEF0 |
| `resources/texture/generated/boss_prism_shard.png` | `b7d94b5e` | 12x12 | 4 | #1A1A20 #A09CC4 #C8C4E2 #E6E2F6 |
| `resources/texture/generated/chest_closed.png` | `32997077` | 20x16 | 6 | #181410 #1A1A20 #463222 #6E5238 #8C6A4A #DEB24C |
| `resources/texture/generated/chest_open.png` | `0d31a7bf` | 20x16 | 6 | #1A1A20 #463222 #6E5238 #8C6A4A #DEB24C #FADC82 |
| `resources/texture/generated/door_closed.png` | `2488f051` | 32x28 | 6 | #1A1A20 #40424A #60646C #8C9098 #C83C32 #FF7864 |
| `resources/texture/generated/door_open.png` | `47db7ccd` | 32x28 | 8 | #1A1A20 #1E2228 #40424A #60646C #6EBE6E #8C9098 #AAFFA0 #DEB24C |
| `resources/texture/generated/icon_affix_armor.png` | `ee30aa7f` | 16x16 | 3 | #1A1A20 #56565E #8C8C94 |
| `resources/texture/generated/icon_affix_boom.png` | `ad0025d9` | 16x16 | 4 | #1A1A20 #C83C32 #DEB24C #E67828 |
| `resources/texture/generated/icon_affix_death.png` | `86d30bea` | 16x16 | 2 | #1A1A20 #D6D0BA |
| `resources/texture/generated/icon_affix_mender.png` | `987a87d5` | 16x16 | 3 | #1A1A20 #6EC878 #BEF5BE |
| `resources/texture/generated/icon_affix_ranged.png` | `647d7176` | 16x16 | 3 | #1A1A20 #DEB24C #E67828 |
| `resources/texture/generated/icon_affix_shield.png` | `8f1ca34d` | 16x16 | 3 | #1A1A20 #6EA0DC #B0E2F4 |
| `resources/texture/generated/icon_affix_swift.png` | `fe4b0a63` | 16x16 | 3 | #1A1A20 #6ED2DC #B0E2F4 |
| `resources/texture/generated/icon_chain.png` | `fcac2433` | 16x16 | 2 | #1A1A20 #6ED2DC |
| `resources/texture/generated/icon_codex.png` | `8eb33820` | 16x16 | 5 | #1A1A20 #443626 #604C34 #6ED2DC #806848 |
| `resources/texture/generated/icon_crit.png` | `39b572ea` | 16x16 | 4 | #1A1A20 #C83C32 #DEB24C #E6E6EB |
| `resources/texture/generated/icon_dice.png` | `8523b6fe` | 16x16 | 2 | #1A1A20 #D6D0BA |
| `resources/texture/generated/icon_guard.png` | `cc412fd4` | 16x16 | 3 | #1A1A20 #6EA0DC #E6E6EB |
| `resources/texture/generated/icon_mod_barren.png` | `73fa7f6f` | 16x16 | 3 | #1A1A20 #56565E #8C8C94 |
| `resources/texture/generated/icon_mod_glass.png` | `01abd335` | 16x16 | 2 | #1A1A20 #6ED2DC |
| `resources/texture/generated/icon_mod_overload.png` | `2ac33c06` | 16x16 | 2 | #1A1A20 #DEB24C |
| `resources/texture/generated/icon_mod_rage.png` | `1685e65e` | 16x16 | 5 | #1A1A20 #8C282C #C83C32 #DEB24C #E67828 |
| `resources/texture/generated/icon_mod_silent.png` | `1cc356fa` | 16x16 | 2 | #1A1A20 #8C8C94 |
| `resources/texture/generated/icon_mod_swarm.png` | `5c78f2ab` | 16x16 | 2 | #1A1A20 #6EBE6E |
| `resources/texture/generated/icon_pierce.png` | `0ec66d04` | 16x16 | 3 | #1A1A20 #8C9098 #E67828 |
| `resources/texture/generated/icon_resonance.png` | `289bdebe` | 16x16 | 5 | #1A1A20 #68469C #A06EDC #CEB0FA #E6E6EB |
| `resources/texture/generated/icon_suffix.png` | `82904f8c` | 16x16 | 4 | #1A1A20 #A06EDC #DCBEFF #E6D2FF |
| `resources/texture/generated/icon_venom.png` | `25f272c0` | 16x16 | 4 | #1A1A20 #8C9098 #92CE60 #C4F08C |
| `resources/texture/generated/merchant_0.png` | `28e394b2` | 32x40 | 7 | #1A1A20 #30251B #604A36 #6E5238 #926E4C #DEB24C #E2C4A0 |
| `resources/texture/generated/merchant_1.png` | `0c03f64b` | 32x40 | 7 | #1A1A20 #1D2940 #3A5280 #6E5238 #926E4C #96C8F0 #E2C4A0 |
| `resources/texture/generated/merchant_2.png` | `2d20de90` | 32x40 | 7 | #1A1A20 #31203B #624076 #6E5238 #926E4C #E2C4A0 #E8B0FF |
| `resources/texture/generated/pedestal.png` | `ad157e0e` | 16x22 | 5 | #1A1A20 #40424A #60646C #8C9098 #DEB24C |
| `resources/texture/generated/prop_barrel.png` | `75cd2770` | 32x32 | 5 | #1A1A20 #40424A #8C282C #B03E36 #FAD678 |
| `resources/texture/generated/prop_barrel_hit.png` | `d49af37f` | 32x32 | 8 | #1A1A20 #40424A #8C282C #C83C32 #FAD678 #FFC878 #FFD278 #FFE696 |
| `resources/texture/generated/prop_pillar.png` | `91525c78` | 32x32 | 5 | #1A1A20 #686458 #6E685C #847E6E #A8A08C |
| `resources/texture/generated/prop_spike.png` | `c5aa0c49` | 32x16 | 3 | #1A1A20 #40424A #8C9098 |
| `resources/texture/generated/prop_totem.png` | `23e185ea` | 32x32 | 7 | #1A1A20 #3C3832 #5C584C #6ED2DC #767060 #9C947E #DEB24C |
| `resources/texture/generated/prop_vine.png` | `f309af65` | 16x16 | 4 | #1A1A20 #469646 #6EBE6E #8CDC82 |
| `resources/texture/generated/relic_bigbullet.png` | `e402ccaf` | 16x16 | 4 | #1A1A20 #C83C32 #E67828 #FAB46E |
| `resources/texture/generated/relic_bounce.png` | `47b2730c` | 16x16 | 3 | #1A1A20 #6ED2DC #E6E6EB |
| `resources/texture/generated/relic_drone.png` | `cb70b987` | 16x16 | 3 | #1A1A20 #8C9098 #E67828 |
| `resources/texture/generated/relic_eye.png` | `c5501826` | 16x16 | 4 | #1A1A20 #5A283C #C83C32 #E6E6EB |
| `resources/texture/generated/relic_fang.png` | `a4cb6074` | 16x16 | 3 | #1A1A20 #C83C32 #F0786E |
| `resources/texture/generated/relic_frost.png` | `71e15258` | 16x16 | 3 | #1A1A20 #6EA0DC #BEE6FF |
| `resources/texture/generated/relic_heart.png` | `b39cb745` | 16x16 | 3 | #1A1A20 #DEB24C #FAE6A0 |
| `resources/texture/generated/relic_mag.png` | `01f00817` | 16x16 | 4 | #1A1A20 #60646C #DEB24C #E67828 |
| `resources/texture/generated/relic_radar.png` | `ea8dd35f` | 16x16 | 3 | #1A1A20 #C83C32 #DEB24C |
| `resources/texture/generated/relic_thorn.png` | `18607aef` | 16x16 | 2 | #1A1A20 #6EBE6E |
| `resources/texture/generated/secret_wall.png` | `ef796222` | 32x32 | 4 | #36322E #48423C #767064 #969080 |
| `resources/texture/generated/stairs.png` | `0381d731` | 32x32 | 7 | #121218 #1A1A20 #40424A #60646C #8C9098 #AAAEB6 #DEB24C |
| `resources/texture/generated/wpn_arc.png` | `b3329bdc` | 16x16 | 3 | #1A1A20 #60646C #6ED2DC |
| `resources/texture/generated/wpn_launcher.png` | `98d26a49` | 32x16 | 5 | #1A1A20 #40424A #60646C #6E5238 #6EBE6E |
| `resources/texture/generated/wpn_railgun.png` | `e6785606` | 32x16 | 6 | #1A1A20 #40424A #60646C #6E5238 #6ED2DC #8C9098 |
| `resources/texture/generated/wpn_rifle.png` | `874a419f` | 32x16 | 6 | #1A1A20 #40424A #60646C #6E5238 #8C9098 #E67828 |
| `resources/texture/generated/wpn_shotgun.png` | `9e22cd0b` | 32x16 | 5 | #1A1A20 #40424A #60646C #6E5238 #8C6A4A |
| `resources/texture/generated/wpn_swarm.png` | `afbba697` | 16x16 | 2 | #1A1A20 #E67828 |
| `resources/texture/generated/虫群2.png` | `70e07de2` | 96x192 | 25 | #1A1A20 #364836 #466C36 #4A7096 #544E4A #566C54 #624292 #68469C #6C9E54 #787068 #78A8D0 #92CE60 … |
| `resources/texture/icon.png` | `5786de5f` | 512x512 | 18 | #211F35 #252034 #26202E #262535 #595562 #A64549 #B4B0B6 #B7B5BF #B8B1B7 #CE3619 #D4D1D2 #E4E5E8 … |
| `resources/texture/jie_shou_overlay.png` | `6c9b98ca` | 32x32 | 5 | #181B22 #525658 #681C1A #747C84 #9E2A24 |
| `resources/texture/monsters/beholder.png` | `4339cf5e` | 32x32 | 8 | #3F2631 #52607C #763B36 #9B4CA3 #C0CBDC #D176D0 #E84537 #FF706D |
| `resources/texture/monsters/demon.png` | `20ffcf24` | 32x32 | 4 | #262B44 #3F2631 #E84537 #FF706D |
| `resources/texture/monsters/dragon.png` | `32a6ae08` | 32x32 | 5 | #0099DB #3F2631 #52607C #75E3FF #C0CBDC |
| `resources/texture/monsters/faerie.png` | `ba04a4dc` | 32x32 | 7 | #25956A #3F2631 #52607C #8B9BB4 #BD6C4A #C0CBDC #F7C282 |
| `resources/texture/monsters/flameskull.png` | `04cd8117` | 32x32 | 7 | #3F2631 #BD6C4A #E84537 #F7C282 #FEAE34 #FEE761 #FFFFFF |
| `resources/texture/monsters/goblin.png` | `2d203821` | 32x32 | 9 | #25956A #3F2631 #52607C #BD6C4A #E19A65 #F7C282 #FEAE34 #FEE761 #FF706D |
| `resources/texture/monsters/imp.png` | `b302d545` | 32x32 | 5 | #262B44 #3F2631 #52607C #E84537 #FF706D |
| `resources/texture/monsters/knight.png` | `4dcfc910` | 32x32 | 7 | #0099DB #3F2631 #52607C #75E3FF #763B36 #8B9BB4 #C0CBDC |
| `resources/texture/monsters/minotaur.png` | `aedc5b92` | 32x32 | 6 | #3F2631 #52607C #BD6C4A #E19A65 #F7C282 #FFFFFF |
| `resources/texture/monsters/mush.png` | `d4e7e554` | 32x32 | 7 | #3F2631 #BD6C4A #C0CBDC #E84537 #F7C282 #FF706D #FFFFFF |
| `resources/texture/monsters/ogre.png` | `d263e51f` | 32x32 | 4 | #3F2631 #BD6C4A #E19A65 #F7C282 |
| `resources/texture/monsters/orc.png` | `4c571a70` | 32x32 | 7 | #25956A #262B44 #3F2631 #43E1B3 #763B36 #9B4CA3 #BD6C4A |
| `resources/texture/monsters/plant.png` | `7f1ae4fc` | 32x32 | 8 | #25956A #3F2631 #43E1B3 #69FFD4 #763B36 #8B9BB4 #BD6C4A #FFFFFF |
| `resources/texture/monsters/skeleton.png` | `11fc8cb1` | 32x32 | 4 | #3F2631 #BD6C4A #F7C282 #FFFFFF |
| `resources/texture/monsters/skeleton_king.png` | `d74138ca` | 32x32 | 6 | #25956A #3F2631 #43E1B3 #52607C #E84537 #FEAE34 |
| `resources/texture/monsters/slime.png` | `8c7f4354` | 32x32 | 4 | #3F2631 #52607C #763B36 #8B9BB4 |
| `resources/texture/monsters/vampire.png` | `45479a3a` | 32x32 | 9 | #262B44 #3F2631 #52607C #763B36 #8B9BB4 #C0CBDC #E84537 #FF706D #FFFFFF |
| `resources/texture/monsters/wolf.png` | `3f631663` | 32x32 | 5 | #3F2631 #52607C #8B9BB4 #C0CBDC #FFFFFF |
| `resources/texture/monsters/wraith.png` | `ab21df0e` | 32x32 | 3 | #3F2631 #52607C #8B9BB4 |
| `resources/texture/monsters/zombie.png` | `a791796d` | 32x32 | 7 | #25956A #262B44 #3F2631 #43E1B3 #763B36 #8B9BB4 #BD6C4A |
| `resources/texture/wraithswarm.png` | `9910b7c6` | 96x192 | 3 | #3A3F48 #747C84 #C6C5BC |
| `resources/texture/动态瓦片.png` | `14ca9c33` | 64x96 | 22 | #1F2123 #292B2E #393B3F #423A2C #433D31 #474139 #494641 #514B3F #564F4C #58524A #585652 #5D574B … |
| `resources/texture/浮游炮.png` | `3a0d293a` | 384x32 | 6 | #181B22 #3A3F48 #56483C #747C84 #7A604C #96BEC4 |
| `resources/texture/爆炸特效.png` | `38eeba29` | 240x48 | 9 | #1C1B25 #531130 #DCDCDC #E95F10 #EBB01D #EF5C0F #F8AA2A #FEFDFE #FFFFFF |
| `resources/texture/瓦片.png` | `fabc85c1` | 64x64 | 19 | #212327 #393B3F #423A2C #474139 #494641 #554E4E #58524A #585652 #635E53 #66696E #67615E #696459 … |
| `resources/texture/道具ui.png` | `5b0c316e` | 64x80 | 26 | #000000 #211F35 #252034 #26202E #262535 #595562 #809B21 #A64549 #B38A3D #B4B0B6 #B7B5BF #B8B1B7 … |

### 4.4 `CENSUS_A==0` 的张（1 枚）・⛔ 计入任何一族的绿

| 路径 | md5-8 | W×H | 半透明像素 | 四角 α | 按裁-1 的读法（⛔ 归族未定） |
|---|---|---|---|---|---|
| `resources/texture/monsters/shadow.png` | `025672bf` | 20x8 | 112 | `0/0/0/0` | **待归族**・判投影／特效层＝EXEMPT・判精灵层＝红（半透明 112 px） |

### 4.5 裁-1（硬边只对 A 族适用）对**本表红数**的实测影响

参评的 111 张里命中半透明 **3** 张（另 **1** 张 `CENSUS_A==0` 见 §4.4・全仓半透明命中＝4 张）・逐张现测：把「硬边」这一罪摘掉后・色集仍包住两栏之一的有 **0** 张。

| 路径 | md5-8 | W×H | 半透明 px | CENSUS_A | ⊆ A? | ⊆ B? | 只 ⊆ P6? |
|---|---|---|---|---|---|---|---|
| `resources/texture/wraithswarm.png` | `9910b7c6` | 96x192 | 490 | 3 | 否 | 否 | **是** |
| `resources/texture/动态瓦片.png` | `14ca9c33` | 64x96 | 376 | 22 | 否 | 否 | 否 |
| `resources/texture/道具ui.png` | `5b0c316e` | 64x80 | 994 | 26 | 否 | 否 | 否 |

⇒ **裁-1 是定性裁・不改本表头条红数**（现测：半透明那批的色集两栏都不包住）・⛔ 有人拿「裁-1 免了硬边」当这批件已合规的依据。

## 五・本件拿不准、留给主理人拍的（⛔ 自拍）

1. **归族规则我没敢定**：现网 112 张里・「哪些文件属 A 族、哪些属 B 族」在本件里**只按两种极端假设并列算**（§4.1／§4.2／§4.3）・⛔ 擅自按文件名／目录分派。要落成正式表需要一张**归族清单**（或一句「按 `resources/texture/generated/` 里的 bg 件＝B 族」这类硬规则）。
2. **P1 家族与 65 槽基线交集实测＝0**（§一 末尾那条）・⇒ A 族任何一张正品在 B 族口径下必红・反之亦然。归族一旦定错・整批正品会集体变红・这是 §四 三个红率的真正敏感点。
3. 近黑槽现读＝65 基线里的 `#000002`・`#020104`・`#030306`・纯 `#000000` 在不在基线内＝**否**・而 A 族的 `INK=#1A1A1F`（`_tools/spr25_art_gen.py:32`）不在基线内・⇒ §三 退场表里 `INK` 的「在用张数」为 **23**・若正式表把 `INK` 判 RETIRED・会一次牵动这些件（⛔ 本件不修）。
4. §三 的 `SLASH` 有两个不同值（P4 `#405E92` vs P2 破例 `#3F5B8E`・裁-264）・**同名不同值・且一个是 A 侧具名一个是 B 侧破例**・归谁我不能定。
5. **P6 血统没进栏**：现测只 ⊆ P6 家族（`_tools/spr26_art_gen.py` 的 7 名具色・已在册）・两栏都不包住的件有 **1** 张（`resources/texture/wraithswarm.png`）・按裁-8 它们必红。若正式表承认 P6 为第三栏（或并入 A 栏）・这批直接转绿——**加不加栏是方向级・⛔ 我自裁**。
