# 战魂铭人解剖总索引（S47・票F）

> 源锚＝`D:/Create/Game/_distill_raw/202612041634122_com.chillyroom.zhmr.aligames.apk`・md5 全值 `b312b34d7bb1c1922b92e164e4ddbffc`・1,090,405,026 B・只读・⛔ 写该目录。
> 纪律承票B~E：纯标准库・只读源件・零执行・⛔ 对方像素入工程交付面（色板只留聚合数）・⛔ 台词整句复制（名录/计数/结构可）・⛔ 引擎・⛔ git。
> 优先级顺序＝F2→F5→F3→F1→F6→F4→F7→F8（作者面令）・分节回件、验一节推一节。

## 一眼看清

| 节 | 子系统 | 状态 | 关键计数（现算） | 台账 |
|---|---|---|---|---|
| F2 | 角色/怪物全量档案 | **已交** | unit 册 533（动画 491）・clip 4773・Sprite 帧 39666・色板件 541/541 | `f2_units.md` |
| F5 | VFX/特效体系 | **已交** | 特效 3943 册／9 组／353.4 MB・挂载→角色动作册依赖边 0 条・册级覆盖：有粒子 3082／有驱动 2742（69.5%）・无粒子无 Sprite 但有驱动 168 册・帧数对账 pkg 491==491・clip 4773==4773・join 491/491 一致・特效帧 p50=6／max=57・speed p50=12.0 | `f5_vfx.md` |
| F3 | 数值配置面 | 待推（名录态） | — | `—` |
| F1 | 包结构全普查 | 骨架已落・台账待推 | 地址骨架已落盘：catalog 地址 16390 条＝bundle 7056＋资产地址 9334・`m_resourceTypes` 78 类・bundle 分 26 组（正式台账待推） | `—` |
| F6 | 音频全集（票D 延伸） | 待推（名录态） | — | `—` |
| F4 | UI/UX 骨架 | 待推（名录态） | — | `—` |
| F7 | 场景/关卡结构 | 待推（名录态） | — | `—` |
| F8 | 系统字典 | 待推（名录态） | — | `—` |

已交付的前置（本票之外）・同纪律：

| 件 | 内容 | 路径 |
|---|---|---|
| 票B | 541 张内联贴图全解码上板＋目视门禁＋T6 同口径对照 | `../blade5/b5_visual_report.md` |
| 票C | 批 1 技能改造 8 件（全局 98 件合） | `../skill_audit/` |
| 票D | 音频 WAV 头台账（名录态） | `../audio/` |
| 票E | 动作组织参照台账（帧数/命名法/剪影/时序） | `../blade5_motion/motion_ledger.md` |

## 源包结构速览（现算于盘・只列目录项）

- 包内条目 **18154**・其中 Addressables bundle **7056**（合计 750 MB）・其余 11098 件（`.resource`＝FMOD 采样库・`.bytes`＝AOT 元数据 DLL・`.json`＝catalog）。
- bundle 家族（文件名首段）Top：unit×533/66MB、scenestuff×441/2MB、menustuff×285/1MB、hero×86/4MB、boss×45/39MB、scenestuffpackagegroup×38/20MB、bunny×37/1MB、player×36/1MB、roomgenerationconfig×35/7MB、textureutility×32/0MB、gangdan×30/2MB、seebee×30/3MB
- 各节对口家族：F2＝`unit`×533（另 `hero`×86／`boss`×45／`player`×36 待 F1 定性）・F5＝`graphiceffect`／`charactereffect`／`skillrelease`／`buffprefab`・F3＝`scriptableobject`／`roomgenerationconfig`・F4＝`uiprefab`／`uisprites`・F6＝`.resource`(FSB5)×3848／`bgm`・F7＝`roominscene`／`scenegroup`／`pubroom`。
- 寻址层＝`assets/aa/catalog.json`（Addressables 1.x・catalog 14.4MB）・`m_InternalIds` **16390** 条资产地址・`m_resourceTypes` 78 类・`m_KeyDataString`/`m_BucketDataString`/`m_EntryDataString` 三段为打包二进制・键→标签映射待专轮解。

## 各节明细与指纹

### F2・角色/怪物全量档案

- 台账小节：2.1 总览／2.2 动作覆盖矩阵（派系 × 词根・单元＝含该词根的册数）／2.3 轴心／尺寸惯例／2.4 换皮组（动作骨架复用）／2.5 附属特效面（三条客观线索・不含名字猜测）／2.6 色板族（自写 ASTC 解码・T6 同口径・聚合数）／2.7 逐怪风格档案（派系级汇总・逐册见 `f2_units.jsonl`）／2.8 换皮变体特征词频（按骨架实测・非命名猜测）／2.9 口径洞

| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f2_units.md` | 15903B | b7ddd059 | b83bc551 | 134 | 0 | 0 | — |
| `f2_units.jsonl` | 686124B | 59d817dc | 8606f848 | 533 | 0 | 0 | 533 |
| `f2_palette.jsonl` | 293287B | 59140d39 | 1e937827 | 541 | 0 | 0 | 541 |
| `f2_skin_groups.json` | 30266B | 9b70c1e5 | 032fa6f4 | 1459 | 0 | 0 | — |
| `an_f2_units.py` | 27255B | 38bd50ac | 775fb37e | 503 | 0 | 0 | — |
| `an_f2_palette.py` | 3740B | cae4be13 | 49b4b378 | 103 | 0 | 0 | — |

### F5・VFX/特效体系

- 台账小节：① 入口台账（组名 × 册数）・要求①／② 特效怎么挂到角色上・要求②／③ 哪一类承载特效・形态配比・要求③／④ 帧数档并入票E clips 同口径・要求④／附 A 参数面（class 114 字段・`f5_mono_census.json`）／附 B 贴图面（`f5_pix.md`・与 F2 同函数）／附 C 变体词素与复用杠杆（`f5_owner.md`）／附 D 口径洞（如实报）

| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f5_vfx.md` | 14065B | e8ea64d3 | 468e81f8 | 138 | 0 | 0 | — |
| `f5_vfx.json` | 140130B | 223c5208 | e5a32b99 | 9164 | 0 | 0 | — |
| `f5_frames.md` | 3260B | a35cbd0e | ac24332e | 58 | 0 | 0 | — |
| `f5_frames.json` | 5470B | 76fd6604 | 82f66186 | 458 | 0 | 0 | — |
| `f5_owner.md` | 13281B | 8f4569c1 | 813a9dfe | 100 | 0 | 0 | — |
| `f5_owner.json` | 25663B | 79094c27 | 363dc9d3 | 2604 | 0 | 0 | — |
| `f5_graph.md` | 5073B | 40a1d570 | b6e58f7b | 53 | 0 | 0 | — |
| `f5_graph.json` | 9636B | bc118e1f | 04d3408d | 432 | 0 | 0 | — |
| `f5_class_matrix.md` | 6999B | d58e657f | 8f5a7f31 | 85 | 0 | 0 | — |
| `f5_class_matrix.json` | 21597B | b036ebd2 | d35f00c5 | 1326 | 0 | 0 | — |
| `f5_pix.md` | 2276B | e931734a | 49dae40e | 42 | 0 | 0 | — |
| `f5_pix.json` | 3405B | b6d2904a | 9dcfdbde | 278 | 0 | 0 | — |
| `an_f5_groups.py` | 3867B | c805b6d7 | c069af1c | 79 | 0 | 0 | — |
| `an_f5_scan.py` | 7874B | 7dae8ba1 | c41fad62 | 208 | 0 | 0 | — |
| `an_f5_tex.py` | 5489B | 38aad023 | cf0a464a | 142 | 0 | 0 | — |
| `an_f5_class.py` | 7551B | d43f5abf | a84c5b6b | 153 | 0 | 0 | — |
| `an_f5_mono.py` | 14050B | 968c1235 | e8dba72a | 329 | 0 | 0 | — |
| `an_f5_deps.py` | 8120B | 9d2d184f | 08a1a272 | 202 | 0 | 0 | — |
| `an_f5_pix.py` | 11137B | c86cf90b | 546a1aa7 | 217 | 0 | 0 | — |
| `an_f5_graph.py` | 8828B | cca9c9bc | 58824dc1 | 189 | 0 | 0 | — |
| `an_f5_owner.py` | 12544B | 3f9a2e26 | 632a8d65 | 254 | 0 | 0 | — |
| `an_f5_frames.py` | 13538B | ac70de95 | d94a44f9 | 262 | 0 | 0 | — |
| `an_f5_vfx.py` | 29037B | c7f4af7b | 7292d153 | 439 | 0 | 0 | — |

### F3・数值配置面


| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f3_config.md` | — | — | — | — | — | — | 未产出 |

- 本节未开工・不猜数填坑。

### F1・包结构全普查


| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f1_pkgmap.md` | — | — | — | — | — | — | 未产出 |
| `an_addr.py` | 2070B | e28c6987 | 763b5d62 | 50 | 0 | 0 | — |
| `f1_addresses.jsonl` | 4210279B | 3a20525f | b789e9f3 | 16390 | 0 | 0 | 16390 |
| `f1_resource_types.json` | 10760B | 114868d2 | 1d8e0cd5 | 314 | 0 | 0 | — |

### F6・音频全集（票D 延伸）


| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f6_audio.md` | — | — | — | — | — | — | 未产出 |

- 本节未开工・不猜数填坑。

### F4・UI/UX 骨架


| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f4_ui.md` | — | — | — | — | — | — | 未产出 |

- 本节未开工・不猜数填坑。

### F7・场景/关卡结构


| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f7_scene.md` | — | — | — | — | — | — | 未产出 |

- 本节未开工・不猜数填坑。

### F8・系统字典


| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |
|---|---|---|---|---|---|---|---|
| `f8_dict.md` | — | — | — | — | — | — | 未产出 |

- 本节未开工・不猜数填坑。

---

生成＝`an_index.py`（本件）・计数与指纹全部现算于盘・刷新时刻=2026-12-13 18:02:32。

