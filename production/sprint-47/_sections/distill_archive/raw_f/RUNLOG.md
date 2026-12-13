# S47・票F 解剖总动员 RUNLOG

> 纪律承票B~E：纯标准库・只读源件・零执行（不 import 包内字节、不跑游戏码）・
> ⛔ 对方像素入工程交付面（色板只落聚合数）・⛔ 台词整句复制（名录/计数/结构可）・⛔ 引擎・⛔ git。
> 产物只落 `Temp/s47_distill_win/anatomy/`・判收后由主理人搬入工程 `distill_archive`。

## 0 源锚（本票起变更）

| 项 | 值 |
|---|---|
| 路径 | `D:/Create/Game/_distill_raw/202612041634122_com.chillyroom.zhmr.aligames.apk` |
| 字节 | 1,090,405,026 |
| md5 全值 | `b312b34d7bb1c1922b92e164e4ddbffc`（`--full` 全量核过）・sha256(首 8MiB+尾 8MiB)-16 `16d2667847c5949f` |
| 快核 | 日常跑 `an_source.check()`＝size + 首尾摘要 + 继承 `anchor.json` 的 md5・⛔ 写 `_distill_raw` |
| 一致性 | 新源与票B／票E 用的旧源同 md5・故历史台账全部沿用、无需重跑 |

`D:/Games/...` 旧路径已由 `an_source.apply()` 在内存里覆盖・`phase3_extract.py` 正典文件未改。

## 1 流水线

| 步 | 脚本 | 产物 | 实测 |
|---|---|---|---|
| 源锚核 | `an_source.py` | `anchor.json` | 全量 md5 一次・秒级快核 |
| 元数据面 | `an_f2_units.py` | `f2_units.jsonl`／`f2_units.md`／`f2_skin_groups.json` | ~4s・533 册 |
| 像素面 | `an_f2_palette.py` | `f2_palette.jsonl` | 505s・541 页・0 失败 |
| 总索引 | `an_index.py` | `anatomy_index.md` | 现算计数与指纹 |

像素面复用票B 自写 ASTC 解码（`b5_astcdec`）与票B T6 同标尺 `d12()`・口径与票B／T6 可直接对比。

## 2 F2 判定要点（全部现算于盘）

1. **动作骨架是稀缺资源**：533 册里 491 有动作（92.1%）・clip 4773・clip 名＋帧数全序列一致的换皮 **69 组／230 册**（46.8% 的动画册在同骨架上换皮）・词根集一致更宽口径 74 组／366 册。
2. **帧数量级档**：每 clip 帧数 p10=4／p50=8／p90=14／max=96・档分布＝微≤3 8.5%／短4-6 33.1%／**中7-12 42.2%**／长13-24 15.0%／极长25+ 1.3%。→ 帧表 spec v2 的默认档取「中 7–12」。
3. **必备集与死亡分段**：`idle`(475)／`run`(422)／`beHit`(405)／`defaultDeath`(358) 覆盖 ≥50% 动画册・`combo` 218 册・`cutDeath` 109 册且 **hero 派系为 0**（`cutDeath` 只出现在怪物／宠物侧＝斩击两段死亡是怪物待遇）。位移/闪避类词根（backJump 51／backAvoid 48／frontAvoid 48／forwardJump 44／backRoll 34／forwardRoll 34）几乎全在 hero——怪物不做闪避・靠受击与死亡分段。这条直接支撑我方「怪不做闪避」。
4. **轴心与像素密度统一**：`m_PixelsToUnits` 100.0×462（仅 1 册 75.0・28 册无可解 Sprite）・众数 pivot y=0.0（脚底锚）・帧宽 p50=42／帧高 p50=47・页 p50=480×640・紧凑排布不成格阵（票E 已证）。
5. **风格差异不在独占美术**：跨派系同页名复用 6 组（`moye` 直接吃 `forest`／`grandknight`／`firedance` 的页）・色板指纹全等 15 组・同 clip 全帧同尺寸占比中位 0%。→ 批 11「怪物各有自己的风格」的可蒸馏抓手是 **色板族＋帧数档＋装扮词素** 三件，而不是每怪新画。
6. **全局色相偏暖**：红 26.5% 一家独大・余族 5–8%・暖冷比中位 1.45・中性 20.7%・明度双峰（暗档 9%/15% 与最亮档 18%）。逐派系主色族差异明显（`bat` 红 54%、`magic` 红 31%／青 13%、`firedance` 绿≈红）。
7. **装扮词素可复用**：`christmas`×11 基、`gianthead`×6 基、`exorcist`/`blackhat`/`groot`/`officer`/`sailor`/`timewalker`/`detective`/`movie`/`police` 均 ≥3 基——对方用「同一套主题皮肤横切多角色」而非逐角色设计。

## 2b F5 特效体系判定要点（全部现算于盘・台账 `f5_vfx.md`）

1. **入口**：特效族＝9 组 **3943 册／353.4 MB**（占 7056 册的 55.9%）・主体是 `graphiceffectgroup`×2814／
   `skillreleasegroup`×569／`graphiceffecttextureseparatelygroup`×252／`charactereffectgroup`×156／
   `buffprefabgroup`×148・另 4 组各 1 册（`an_f5_groups.py`）。
2. **挂载＝运行时贴・不是长在身上**：特效册→`spriteassetgroup`（角色动作册）的依赖边精确 **0 条**
   （分母＝3943 册・未截断计数）・跨册只借共享池（→`materialsgroup`×4177／特效贴图池×2623／`(flat)`×1631）・
   `SpriteFrameAnim` 的 PPtr `m_FileID` **313／313 全为 0**＝同册内 GameObject→Renderer→MonoBehaviour 链・
   命名强档只有 **50 个 owner／1486 册**（hero×46、moye×4）・`graphicEffectName` 是 int・非 0 取值只有
   **42 个／43 物件**（2472 物件）＝查表 id 稀疏。
3. **承载形态＝序列帧＋粒子双轨**：`Sprite` 121110／`ParticleSystem` 13405 vs `Mesh` 104／`MeshFilter` 160・
   册级覆盖（分母 3943）：有粒子 3082（78.2%）・有 Sprite 1305（33.1%）・有驱动 MonoBehaviour 2742（69.5%）・
   「有驱动但本册无粒子无 Sprite」168 册。驱动类按册：`GraphicEffect`×2415／`LevelRootScaleTool`×803／
   `SpriteFrameAnim`×210／`RandomPickGameObject`×150／`GrabOpaqueTexture`×121。
4. **帧数档并入票E 同口径**：`SpriteAnimPackage` 物件 491 == 票E packages・Σ clip 4773 == 票E clips・
   按 unit 名 join **491／491 逐条数一致（100%）**＝两条独立路线同数・票E 的 4773 站得住。
   特效侧 `spriteArray` 帧数 p10/p50/p90/max＝1／6／14／57・五档＝微 19.8%／短 31.0%／中 35.8%／
   长 6.7%／极长 6.7%・≥unit clip 中位（8）占 47.6%。
5. **单位侧脚本家族极窄**：unit 家族 114 物件只有 491 个・铺在 **1 个**脚本类（`SpriteAnimPackage`）上；
   特效侧 5487 物件铺在 **841** 个脚本类上——特效是重逻辑面・角色是轻数据面。
6. **变体是批量换皮**：后缀榜 `christmas`×159／`springfestival`×41／`batch`×69・与 F2 §2.7 装扮词素同源；
   特效本体名（root）唯一 2910 个・只属 1 owner 的 1832 个・被 ≥2 owner 共用 169 个（`cut`／`slashlight`／
   `trail`／`qiefan` 等）＝共用杠杆小・主角差异化在目录档专属册。

## 3 口径洞（如实报）

- 59 个 Sprite type-tree walk 失败（6 bundle）・未计入帧统计（承票E）。
- 460 个 Sprite 的贴图在 `unit_` 之外 bundle・页归属不可解（1.2% 帧）。
- 42 个 `unit_` 册无动作（机器件/场景件/纯 `.psd`／`.png`／`defaultdeatheffect.prefab`）・其 clip 面为空是事实。
- 色板族＝stride=4 抽样（每行每 4 列取一・仅 alpha≥128 计族）・可见 RGB 计数偏小・只作横向比较。
- F2 只覆盖 `unit` 家族 533 册・另有 `hero`×86／`boss`×45／`player`×36 等 bundle 未定性（待 F1）。
- clip 时序字段仍不可读（无 AnimationClip・`StringSpriteAnimUnit` 只有 name＋sprite 向量）・帧率＝代码侧，⛔ 猜数。
- **【F5 补充】**特效侧**有**帧率字段：`SpriteFrameAnim.speed` 现读 p10/p50/p90/max＝12.0／12.0／17.0／36.0
  ・众数 12.0×232（`f5_mono_census.json`・`an_f5_frames.py`）・但 unit 侧仍无・⛔ 拿 12fps 代角色。
  `f4`/`f8`（TypeTree 自报浮点）在 28974 个数值读数里出现 **0 次**・本包叶类型名全是 CommonString 索引・
  故 int／float 只能按位形态判（规则唯一落在 `an_f5_mono.view()`）。
- **【F5 方法教训】**§5.1 那条「特效走 mesh＋材质＋shader」是从**地址扩展名计数**推**承载形态**・
  属于跨证据层跳跃・已被 class 计数推翻。以后此类推断一律标「待 class 面验证」・不得当结论写。

## 4 六字段指纹

| 文件 | 六字段 |
|---|---|
| `an_source.py` | 2465B・md5-8=0b38d96e・sha256-8=c61c968a・LF=61・TAB=0・CR=0 |
| `anchor.json` | 227B・md5-8=b964aa79・sha256-8=b9439e78・LF=6・TAB=0・CR=0 |
| `an_f2_palette.py` | 3740B・md5-8=cae4be13・sha256-8=49b4b378・LF=103・TAB=0・CR=0 |
| `f2_palette.jsonl` | 293287B・md5-8=59140d39・sha256-8=1e937827・LF=541・TAB=0・CR=0 |
| `an_f2_units.py` | 27255B・md5-8=38bd50ac・sha256-8=775fb37e・LF=503・TAB=0・CR=0 |
| `f2_units.jsonl` | 686124B・md5-8=59d817dc・sha256-8=8606f848・LF=533・TAB=0・CR=0 |
| `f2_units.md` | 15903B・md5-8=b7ddd059・sha256-8=b83bc551・LF=134・TAB=0・CR=0 |
| `f2_skin_groups.json` | 30266B・md5-8=9b70c1e5・sha256-8=032fa6f4・LF=1459・TAB=0・CR=0 |
| `an_index.py` | 8861B・md5-8=beab93ac・sha256-8=617421c5・LF=197・TAB=0・CR=0 |
| `anatomy_index.md` | 6048B・md5-8=dba9f656・sha256-8=861a4c45・LF=118・TAB=0・CR=0 |
| `an_addr.py` | 2070B・md5-8=e28c6987・sha256-8=763b5d62・LF=50・TAB=0・CR=0 |
| `f1_addresses.jsonl` | 4210279B・md5-8=3a20525f・sha256-8=b789e9f3・LF=16390・TAB=0・CR=0 |
| `f1_resource_types.json` | 10760B・md5-8=114868d2・sha256-8=1d8e0cd5・LF=314・TAB=0・CR=0 |
| `an_f5_groups.py` | 3867B・md5-8=c805b6d7・sha256-8=c069af1c・LF=79・TAB=0・CR=0 |
| `an_f5_scan.py` | 7874B・md5-8=7dae8ba1・sha256-8=c41fad62・LF=208・TAB=0・CR=0 |
| `an_f5_tex.py` | 5489B・md5-8=38aad023・sha256-8=cf0a464a・LF=142・TAB=0・CR=0 |
| `an_f5_class.py` | 7551B・md5-8=d43f5abf・sha256-8=a84c5b6b・LF=153・TAB=0・CR=0 |
| `an_f5_mono.py` | 14050B・md5-8=968c1235・sha256-8=e8dba72a・LF=329・TAB=0・CR=0 |
| `an_f5_deps.py` | 8120B・md5-8=9d2d184f・sha256-8=08a1a272・LF=202・TAB=0・CR=0 |
| `an_f5_pix.py` | 11137B・md5-8=c86cf90b・sha256-8=546a1aa7・LF=217・TAB=0・CR=0 |
| `an_f5_graph.py` | 8828B・md5-8=cca9c9bc・sha256-8=58824dc1・LF=189・TAB=0・CR=0 |
| `an_f5_owner.py` | 12544B・md5-8=3f9a2e26・sha256-8=632a8d65・LF=254・TAB=0・CR=0 |
| `an_f5_frames.py` | 13538B・md5-8=ac70de95・sha256-8=d94a44f9・LF=262・TAB=0・CR=0 |
| `an_f5_vfx.py` | 29037B・md5-8=c7f4af7b・sha256-8=7292d153・LF=439・TAB=0・CR=0 |
| `f5_groups.jsonl` | 5796B・md5-8=9a3f8807・sha256-8=b48dd3da・LF=39・TAB=0・CR=0 |
| `f5_addr.jsonl` | 1444597B・md5-8=9151f7bb・sha256-8=98aeb415・LF=3943・TAB=0・CR=0 |
| `f5_scan.jsonl` | 1624777B・md5-8=eb48f3c8・sha256-8=c9a67c17・LF=3943・TAB=0・CR=0 |
| `f5_class_census.json` | 22639B・md5-8=aafaa15d・sha256-8=f0e2f7bc・LF=1754・TAB=0・CR=0 |
| `f5_class_matrix.json` | 21597B・md5-8=b036ebd2・sha256-8=d35f00c5・LF=1326・TAB=0・CR=0 |
| `f5_class_matrix.md` | 6999B・md5-8=d58e657f・sha256-8=8f5a7f31・LF=85・TAB=0・CR=0 |
| `f5_fx_tex.jsonl` | 436345B・md5-8=be06db83・sha256-8=decb7b09・LF=1782・TAB=0・CR=0 |
| `f5_unit_tex.jsonl` | 82952B・md5-8=43080538・sha256-8=5c5f9340・LF=541・TAB=0・CR=0 |
| `f5_fx_pix.jsonl` | 166345B・md5-8=59e9ef10・sha256-8=4c4f1f4e・LF=268・TAB=0・CR=0 |
| `f5_pix.json` | 3405B・md5-8=b6d2904a・sha256-8=9dcfdbde・LF=278・TAB=0・CR=0 |
| `f5_pix.md` | 2276B・md5-8=e931734a・sha256-8=49dae40e・LF=42・TAB=0・CR=0 |
| `f5_deps.jsonl` | 2995891B・md5-8=72cfaeab・sha256-8=3eb76218・LF=4476・TAB=0・CR=0 |
| `f5_cabindex.jsonl` | 2020675B・md5-8=a6543603・sha256-8=df2f7167・LF=7056・TAB=0・CR=0 |
| `f5_dep_graph.json` | 3289B・md5-8=8a4d8648・sha256-8=53239659・LF=159・TAB=0・CR=0 |
| `f5_graph.json` | 9636B・md5-8=bc118e1f・sha256-8=04d3408d・LF=432・TAB=0・CR=0 |
| `f5_graph.md` | 5073B・md5-8=40a1d570・sha256-8=b6e58f7b・LF=53・TAB=0・CR=0 |
| `f5_mono.jsonl` | 3390331B・md5-8=bba5d10f・sha256-8=00092273・LF=4588・TAB=0・CR=0 |
| `f5_mono_census.json` | 110595B・md5-8=1e546003・sha256-8=7eb89746・LF=6998・TAB=0・CR=0 |
| `f5_owner.json` | 25663B・md5-8=79094c27・sha256-8=363dc9d3・LF=2604・TAB=0・CR=0 |
| `f5_owner.md` | 13281B・md5-8=8f4569c1・sha256-8=813a9dfe・LF=100・TAB=0・CR=0 |
| `f5_frames.json` | 5470B・md5-8=76fd6604・sha256-8=82f66186・LF=458・TAB=0・CR=0 |
| `f5_frames.md` | 3260B・md5-8=a35cbd0e・sha256-8=ac24332e・LF=58・TAB=0・CR=0 |
| `f5_vfx.json` | 140130B・md5-8=223c5208・sha256-8=e5a32b99・LF=9164・TAB=0・CR=0 |
| `f5_vfx.md` | 14065B・md5-8=e8ea64d3・sha256-8=468e81f8・LF=138・TAB=0・CR=0 |

（`f2_palette.log`＝像素面进度日志・CR=10 为 print 回显、非台账。`f5_*.log`／`f5_probe.txt` 同类＝进度回显，不入台账。）

## 5 下一步（待作者验 F2 后推）

- ~~**F5 特效体系**~~ **已交（2026-12-13）・台账 `f5_vfx.md`・判定要点见 §2b・旧推断更正见 §5.1 第 2 条**。
  入口已探明＝`graphiceffectgroup`×2814／`charactereffectgroup`×156／`skillreleasegroup`×569／`buffprefabgroup`×148／`graphiceffecttextureseparatelygroup`×252・与 unit 图集做形态差异量化。
- **F3 数值配置（下一节）**：`scriptableobjectgroup`×71 ＋ `roomgenerationconfig`×35 ＋
  `Assets/ConfigData/*.xlsx` **60 张** ＋ 86 个 `*Config.asset`・纯标准库解 zip+XML・⛔ 台词整句复制。
- **F4**：`uiprefabgroup`×148 ＋ `uispritesgroup`×6；**F6**：3848 个 FSB5 `.resource`（票D 的 76 条要落到件级）；**F7**：`roominscene`×210／`scenegroup`×9／`pubroomgroup`×18；**F1**：`assets/aa/catalog.json` 16390 条地址＋7056 bundle 全清单。
- catalog 的 `m_KeyDataString`／`m_BucketDataString`／`m_EntryDataString` 三段已确认为打包二进制（键数 30596・条目 16558・条目区长度与 16558×24＋偏移表吻合）・**键→标签/依赖映射待专轮解**・未解前不据此出结论。

## 5.1 地址面已探明（F1 打底・现算于盘・`f1_resource_types.json` 落盘）

`assets/aa/catalog.json` 的 `m_InternalIds` **16390** 条＝全量地址清单・按扩展名：
`.bundle` 7056／`.prefab` 5706／`.asset` 1488／`.mat` 1079／`.png` 629／`.spriteatlas` 107／
`.wav` 75／`.psd` 61／**`.xlsx` 60**／`.shader` 49／`.mesh` 47／`.unity` 9／`.shadergraph` 7／
`.fontsettings` 6／`.controller` 3／`.anim` 3／`.ttf` 2／`.mixer` 1／`.fbx` 1／`.ogg` 1。
地址目录 Top：`Assets/NeedDynamicLoadResources` 7102／`Assets/Mesh` 799／`Assets/Sprites` 780／
`Assets/Materials` 431／`Assets/ConfigData` 107／`Assets/_ParticleTextureResources` 18。

三条改变打法的发现（待相应节正式立账）：

1. **F3 有正典数值表可读**：`Assets/ConfigData/*.xlsx` **60 张**（＝TextAsset 装的 xlsx・xlsx 本身是 zip+XML・纯标准库可解）：
   `item.xlsx`／`ItemAffixConfig`／`ItemSurvivalConfig`／`HeroSkinConfig`／`HeroSkinPowerConfig`／
   `DifficultyAffixConfig`／`HiddenBossDrop`／`BossLockHealthMsg`／`AdventureLevelRewardConfig`／
   `EventRoomConfig`／`GameModeConfig`／`ExclusiveSixRealmBallConfig`／`ExclusiveSixRealmAffixConfig`／
   `ExclusiveSixRealmCreationConfig`／`ChessConfig`／`Bartend*`… 名录已落 `f1_addresses.jsonl`（16390 行・`an_addr.py` 现算）。
   另有 **86 个 `*Config.asset`**（逐英雄 ScriptableObject：`AdelineConfig`／`HilldingConfig`／
   `AsuraXiuluodaoConfig`／`RottenLand*Config`…）・`m_resourceTypes` 共 78 类已 dump 到
   `f1_resource_types.json`（含 `RoomGenerationConfig`＝F7・`SpriteAnimPackage`/`SpritePackage`/
   `AnimationCurvePackage`/`PrefabPackage`/`AnchorPackage`＝F2/帧表・`ItemPackList`/`RandomRelicsItemConfig`/
   `MythicInRunUpgradeGlobalConfig`＝F3・`StoryBook`＝文案・⛔ 整句复制）。
2. **F5 特效不是序列帧为主**：`graphiceffectgroup` 2814／`charactereffectgroup` 156／`skillreleasegroup` 569／
   `buffprefabgroup` 148／`graphiceffecttextureseparatelygroup` 252／`materialsgroup` 847／`meshgroup` 799／
   `.mat` 1079／`.mesh` 47／`.shader` 49 ＋ `_ParticleTextureResources`（`CFX2_T_Glow`／`CFX3_T_HollowCircle`
   等＝第三方粒子贴图集）→ 我方特效走 mesh＋材质＋shader 路线的证据链在 F5 正式建。
   **【F5 已推翻・2026-12-13】**上面这条推断错了：真读 class 计数后・特效 9 组里 `Sprite` 物件 **121110**／
   `ParticleSystem` **13405**，而 `Mesh` 只有 **104**・`MeshFilter` 160・`Shader` 362（`an_f5_class.py`・
   `f5_class_matrix.json`）・`SpriteFrameAnim` 组件 313 个且 `spriteArray` 帧数 p50=6／p90=14／max=57
   （`an_f5_frames.py`）。对方主体＝**序列帧＋粒子双轨**・材质与着色器是**共享池**（`spritecutout.mat`
   被 701 册依赖）而非每特效一份。地址数量只能说明「文件多」・不能说明「承载形态」——教训补进 §3。
3. **F6 音频＝FMOD**：3848 个 `.resource` 头为 `FSB5`（FMOD Sample Bank）・另有 75 条 `.wav` 地址・
   1 个 `.mixer`／1 个 `.ogg`・票D 的「76 条」需按此改口径重数。

## 5.2 寻址方式已证（F1 的地基・本轮只到目录级）

- `m_InternalIds` 里 7056 条 bundle 地址＝`{RuntimePath}/Android/<group>_assets_<源资产路径>/<名>_<32hex>.bundle`・
  与包内实际路径**逐条相等（集合差 0/0）**＝catalog 可直接当索引用・不必猜 bundle↔asset 关系。
- bundle 按 group 目录计数：`graphiceffectgroup` 2814／`materialsgroup` 847／`meshgroup` 799／
  `spriteassetgroup` 617／`skillreleasegroup` 569／`graphiceffecttextureseparatelygroup` 252／
  `roominscene` 210／`charactereffectgroup` 156／`buffprefabgroup` 148／`uiprefabgroup` 148／
  `separateprefabgroup` 102／`bgmgroup` 77／`scriptableobjectgroup` 71／`shadergroup` 56／
  `scenestuffpackagegroup` 38／`scenedestroyprefabgroup` 29／`scenestuffgroup` 26／`pubroomgroup` 18／
  `floormaterialsgroup` 17／`roomdecorationgroup` 15／`unitspritesgroup` 15／`uispritesgroup` 6／
  其余 1 件组×10＋flat×10・共 26 组 7056。
- **F2 的 533 册 `unit_*` 跨 5 个 group**：`spriteassetgroup` 491（＝带动作册主体）・
  `unitspritesgroup` 15（`assets/sprites/unit/...` 图集页）・`graphiceffecttextureseparatelygroup` 13・
  `scenedestroyprefabgroup` 13・`graphiceffectgroup` 1・所以「角色数据」在对方工程里不是一个目录、
  而是按**加载时机**分组・我方寻址方案应照此（按加载时机分包・不按题材分包）。
