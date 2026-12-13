# F5 特效体系台账（战魂铭人・现算于盘・四条硬要求全覆盖）

> 出品件：本窗口 `an_f5_groups.py` `an_f5_scan.py` `an_f5_tex.py` `an_f5_class.py` `an_f5_mono.py` `an_f5_deps.py` `an_f5_pix.py` `an_f5_graph.py` `an_f5_owner.py` `an_f5_frames.py`・机读面 `f5_vfx.json`・数字全部从上述件重算・无一处手填。
> 源锚：`assets/aa/Android/` 7056 册（地址面 `f1_addresses.jsonl` 16390 条）・特效族定义＝组名含 `effect`／`vfx`／`buff`／`skill`／`bullet`／`melleffect`／`curse`／`battletext`／`particlesprite`／`spritecutout` 或地址落在 9 个特效组内・共 3943 册／353.4 MB。

## ① 入口台账（组名 × 册数）・要求①

全 39 组／7056 册里・特效相关 9 组 3943 册（占册数 55.9%・占全 APK 内 aa bundle 体积见下）：

| group | 册 | MB | 归类 |
|---|---|---|---|
| `graphiceffectgroup` | 2814 | 277.8 | 特效主体 |
| `skillreleasegroup` | 569 | 40.0 | 特效主体 |
| `graphiceffecttextureseparatelygroup` | 252 | 28.1 | 特效主体 |
| `charactereffectgroup` | 156 | 2.8 | 特效主体 |
| `buffprefabgroup` | 148 | 4.6 | 特效主体 |
| `battletexteffectgroup` | 1 | 0.1 | 特效主体 |
| `commoneffectspritesgroup` | 1 | 0.1 | 特效主体 |
| `curseprefabgroup` | 1 | 0.0 | 特效主体 |
| `meleffectprefabgroup` | 1 | 0.0 | 特效主体 |
| `materialsgroup` | 847 | 18.2 | 特效供给（材质／网格／着色器／贴图池／角色图集） |
| `meshgroup` | 799 | 3.4 | 特效供给（材质／网格／着色器／贴图池／角色图集） |
| `spriteassetgroup` | 617 | 74.8 | 特效供给（材质／网格／着色器／贴图池／角色图集） |
| `shadergroup` | 56 | 1.1 | 特效供给（材质／网格／着色器／贴图池／角色图集） |
| `unitspritesgroup` | 15 | 1.8 | 特效供给（材质／网格／着色器／贴图池／角色图集） |
| `colorrampgroup` | 1 | 0.1 | 特效供给（材质／网格／着色器／贴图池／角色图集） |

非特效侧最大组（对照用）：`materialsgroup`×847、`meshgroup`×799、`spriteassetgroup`×617、`roominscene`×210、`uiprefabgroup`×148、`separateprefabgroup`×102、`bgmgroup`×77、`scriptableobjectgroup`×71

## ② 特效怎么挂到角色上・要求②

**四条独立证据链・结论一致：特效不是长在角色身上的，是运行时按名字／按 id 贴上去的。**

1. **包内声明的依赖（硬证据・`f5_graph.md` §1–§2）**：特效册的 class 142 物件里・`graphiceffectgroup` 平均 3.01 条依赖・指向的全是**共享资源池**：
   - → `materialsgroup` ×3245
   - → `graphiceffecttextureseparatelygroup` ×2031
   - → `(flat)` ×1206
   - → `commonmaterialsgroup` ×686
   - → `meshgroup` ×579
   - → `shadergroup` ×427
   - → `colorrampgroup` ×135
   - → `commoneffectspritesgroup` ×117
2. **从不反向依赖角色动画册**：`spriteassetgroup`（票E 的 491 个 `unit_*` 动作册・该组共 617 册）・在特效组的依赖面里精确边数 **0 条**（分母＝已扫到 class 142 依赖面的特效册 3943 册）・全 APK 被依赖榜（16 个组有入度）里无此项・只有 `unitspritesgroup`（15 册 F2 图集页）被特效册引用 15 次（分组：`skillreleasegroup`×8、`graphiceffectgroup`×5、`buffprefabgroup`×2）。
   反向（此榜＝矩阵 Top 14・可能漏小项・故只作正向证据）：角色册确实会吃特效侧资源・unit-family → `graphiceffecttextureseparatelygroup`×36、`materialsgroup`×29、`unitspritesgroup`×15、`shadergroup`×11、`(flat)`×3、`commoneffectspritesgroup`×1
3. **组件在预制体内自洽**：`SpriteFrameAnim.targetSpriteRender` 的 PPtr `m_FileID` 全为 0（同文件内引用・313／313 个）・`spriteArray` 同理・所以挂载是**同册内的 GameObject→Renderer→MonoBehaviour 链**・跨册只借材质／贴图／网格。
4. **命名归属（`f5_owner.md`）・两档强度分开看**：强档＝父目录名整段等于某个 unit base・1486 册／**50 个 owner**（hero×46、moye×4）・Top＝`hero_adira`×102、`hero_seebee`×80、`hero_hayfa`×71、`hero_feiyu`×68、`hero_alessia`×66；弱档＝目录不是 unit 名・只靠文件名里出现 unit 末段词・再 1391 册・合起来 215 个 owner／覆盖 72.9% 的特效册（含装扮变体册）・**零专属特效的 unit base 仍有 298 个**（全 513 个 base）。

**给我方的做法**：特效＝自包含预制体＋共享材质池＋运行时按 `graphicEffectName` 这类 int 标识查表（`GraphicEffect` 上该字段**非 0 的取值只 42 个／涉及 43 个物件**・全组物件 2472・其余为 0 即走默认）・⛔ 不要把特效塞进角色预制体。

## ③ 哪一类承载特效・形态配比・要求③

物件总量（全 9 组・`f5_class_matrix.md` §2）：`Sprite` **121110**／`ParticleSystem` **13405**／`ParticleSystemRenderer` 13410／`Material` 2750／`Texture2D`(#28 字段签名) 2052／`SpriteRenderer` 1350／`SpriteAtlas` 732／`MonoBehaviour` 5487／`Shader` 362／`Mesh` **104**・`MeshFilter`／`MeshRenderer` 160／164。

册级覆盖（分母＝扫描 3943 册）：有粒子 3082（78.2%）・有 Sprite 物件 1305（33.1%）・有特效驱动 MonoBehaviour（名录见下）2742（69.5%）・两者皆无 500・**有驱动但本册无粒子也无 Sprite** 168 册（纯靠脚本驱动的贴图／网格特效）。

驱动类按册数分布：`GraphicEffect`×2415、`LevelRootScaleTool`×803、`SpriteFrameAnim`×210、`RandomPickGameObject`×150、`GrabOpaqueTexture`×121、`CompositeGraphicEffect`×39、`TransformShadow`×28、`NetworkSprite`×25、`LineRendererGraphicEffect`×17、`ParticleEx_Audio`×17

| group | 册 | 粒子册% | Sprite册% | 材质册% | Shader册% | Mesh 物件 | SpriteAtlas册% |
|---|---|---|---|---|---|---|---|
| `graphiceffectgroup` | 2814 | 91.0 | 28.4 | 54.4 | 5.8 | 93 | 18.9 |
| `skillreleasegroup` | 569 | 67.7 | 36.6 | 65.0 | 12.5 | 11 | 12.1 |
| `graphiceffecttextureseparatelygroup` | 252 | 0.0 | 87.3 | 0.8 | 0.8 | 0 | 43.3 |
| `charactereffectgroup` | 156 | 40.4 | 21.8 | 48.1 | 1.3 | 0 | 0.6 |
| `buffprefabgroup` | 148 | 48.0 | 28.4 | 37.8 | 2.7 | 0 | 5.4 |
| `battletexteffectgroup` | 1 | 100.0 | 0.0 | 100.0 | 100.0 | 0 | 0.0 |
| `commoneffectspritesgroup` | 1 | 0.0 | 100.0 | 0.0 | 0.0 | 0 | 100.0 |
| `curseprefabgroup` | 1 | 0.0 | 0.0 | 0.0 | 0.0 | 0 | 0.0 |
| `meleffectprefabgroup` | 1 | 100.0 | 100.0 | 100.0 | 0.0 | 0 | 0.0 |

**结论（推翻 RUNLOG §5.1 第 2 条旧断言）**：对方特效**主体是序列帧＋粒子双轨**・mesh＋材质＋着色器路线只占极小量（`Mesh` 物件 104 个／`MeshFilter` 160 个 vs `ParticleSystem` 13405 个／`Sprite` 121110 个）・材质与着色器是**共享池**（`spritecutout.mat`×701・`spriteoneone.mat`×588 被这么多特效册依赖）・不是每特效一份。

共享池榜（组级 fan-in）：`materialsgroup`×4177、`graphiceffecttextureseparatelygroup`×2623、`(flat)`×1631、`commonmaterialsgroup`×766、`meshgroup`×655、`shadergroup`×599、`commoneffectspritesgroup`×170、`colorrampgroup`×168
单册榜：`6e011a79bce6288486edf5075f11b578`×1631、`commonmaterialsgroup`×766、`spritecutout.mat`×701、`spriteoneone.mat`×588、`spritecutoutwithambientcolor.mat`×287、`uniteffect`×211

## ④ 帧数档并入票E clips 同口径・要求④

对账：`SpriteAnimPackage` 物件 491 == 票E packages 491・Σ clip 4773 == 票E clips 4773・按 unit 名 join 491 个且逐 unit 条数一致 491（100.0%）・**两条独立路线同数・票E 的 4773 条 clip 站得住**。

档界原样沿用票E §2（微≤3／短4-6／中7-12／长13-24／极长25+）・本件只把特效侧帧数放进去：

| 尺 | n | p10 | p50 | p90 | max |
|---|---|---|---|---|---|
| unit・每动作包 clip 条数（F5 现算） | 491 | 4 | 8 | 16 | 30 |
| unit・每 clip 帧数（票E `n_frames`） | 4773 | 4 | 8 | 14 | 96 |
| **特效・每序列帧组件帧数**（`spriteArray`） | 313 | 1 | 6 | 14 | 57 |
| 特效・`speed`（float・float 判读） | 313 | 12.0 | 12.0 | 17.0 | 36.0 |

| 档 | unit clip 帧数 | 特效帧数 |
|---|---|---|
| 微≤3 | 404（8.5%） | 62（19.8%） |
| 短4-6 | 1579（33.1%） | 97（31.0%） |
| 中7-12 | 2013（42.2%） | 112（35.8%） |
| 长13-24 | 717（15.0%） | 21（6.7%） |
| 极长25+ | 60（1.3%） | 21（6.7%） |

- 特效帧数 ≥ unit clip 中位（8）的占 **47.6%**・特效侧「极长25+」占 6.7%（帧数最长的特效＝`spriteArray` max 57）・是挥砍／位移类长序列。
- **帧率是读出来的**：`speed` 众数 12.0×232、15.0×18、16.0×14、24.0×8、8.0×7・取值档 12.0／12.0／17.0／36.0・`runningType` 分布 0×192、1×97、3×21、2×3（0/1/2/3 四态）・这补上 RUNLOG §3 最后一条「帧率＝代码侧」的空洞（unit 侧仍无帧率字段・特效侧有）。

## 附 A 参数面（class 114 字段・`f5_mono_census.json`）

| 脚本 | 物件 | 一级字段数 | 数组长度档 p50/p90/max | 关键数值档 p10/p50/p90/max |
|---|---|---|---|---|
| `GraphicEffect` | 2472 | 17 | ManualControlPS__len 0/0/5、ManualControlSpriteFrameAnims__len 0/0/4 | SetToLevelScaleOnLeap 0/0/0/1(int)／enableRecordOriginalData 0/0/0/1(int)／graphicEffectName 0/0/0/2638(int) |
| `LevelRootScaleTool` | 859 | 12 | — | changeX 0/0/0/1(int)／changeY 0/1/1/1(int)／changeZ 0/1/1/1(int)／inverse 0/0/0/1(int) |
| `SpriteAnimPackage` | 491 | 5 | _c106__len 8/16/30 | — |
| `SpriteFrameAnim` | 313 | 14 | animCallerTags__len 0/0/0、spriteArray__len 6/14/57 | autoRun 0/1/1/1(int)／runningType 0/0/1/3(int)／speed 12.0/12.0/17.0/36.0(float(bits)) |
| `RandomPickGameObject` | 197 | 7 | objects__len 2/4/8、odds__len 0/0/3 | — |
| `GrabOpaqueTexture` | 130 | 4 | — | — |
| `CompositeGraphicEffect` | 39 | 17 | ManualControlPS__len 0/0/2、ManualControlSpriteFrameAnims__len 0/0/0 | — |
| `TransformShadow` | 28 | 5 | — | — |
| `NetworkSprite` | 25 | 56 | childrens__len 0/1/1、networkSpriteData.SpriteFrames__len 0/0/0、networkSpriteData.sprites__len 0/0/0 | localScaleSensitivity 0.009999999776482582/0.029999999329447746/0.029999999329447746/0.029999999329447746(float(bits))／materialSetUpType 1/1/2/2(int)／moverpctime 0.10000000149011612/0.10000000149011612/0.10000000149011612/0.10000000149011612(float(bits))／netId 0/0/0/0(int) |
| `LineRendererGraphicEffect` | 17 | 17 | ManualControlPS__len 0/0/0、ManualControlSpriteFrameAnims__len 0/0/0 | — |
| `ParticleEx_Audio` | 17 | 9 | — | — |

- 全量 MonoBehaviour：`fx` 114 物件 5487・唯一脚本 841、`unit` 114 物件 491・唯一脚本 1・**unit 家族里只有 `SpriteAnimPackage` 一种脚本（491 物件）**・特效侧 5487 物件铺在 841 个脚本类上（名录在 `f5_mono_census.json` 的 `all_names`）。
- 嵌套结构已展开一层：`GraphicEffect.SpriteFrameAnimFadeTime`（Vector2・int 位形态 1050253722×3／float 位读 0.3×3）・非 0 的物件 **3／2472**・其余走默认 0。

## 附 B 贴图面（`f5_pix.md`・与 F2 同函数）

- 特效族贴图 1782 张・唯一 md5 574（重复 67.8%・一张最多被 55 册共用・跨组共用 67 张）・unit 族 541 张唯一 524（重复 3.1%）・**同 md5 的只有 19 张／12.79 MB**＝特效与角色基本不吃同一批页。
- 尺寸：特效面积 p10/p50/p90/max＝294/21328/1048576／4194304 vs 角色 28560/307200/1048761／4538880・格式＝特效 ASTC4x4×1227、RGBA32×251、ASTC6x6×242 vs 角色 ASTC4x4×480、RGBA32×46、ASTC6x6×14。
- 序列帧单帧边长（整册单页・面积÷Sprite 数开方・只作量级）：1087 册・p10/p50/p90/max＝13.6／61.6／128.5／406.6 px・对照 F2 角色帧宽 p50=42／帧高 p50=47。
- 像素形态（`hue_stats`/`d12` 同函数・现算于 `f5_fx_pix.jsonl`／`f2_palette.jsonl`）：每千抽样像素唯一 RGB p50 特效 61.28 vs 角色 85.73・暖色占有色像素比 p50 0.617 vs 0.597・中性色 39.2% vs 23.6%・明度最亮档 21.8% vs 17.5%。

## 附 C 变体词素与复用杠杆（`f5_owner.md`）

- root 唯一 2910 个・只属 1 个 owner 的 1832 个・被 ≥2 owner 共用 169 个・共用榜：`default`（16 主/16 册）、`cut`（6 主/9 册）、`firejet`（6 主/8 册）、`unit_pet`（6 主/7 册）、`bulletrelease`（5 主/11 册）、`holyenergyhit`（5 主/7 册）、`blinkdust`（5 主/6 册）、`drillingmonkeyrelease`（5 主/6 册）。
- 变体后缀（≥3 次・组内相对基名的口径）：`christmas`×159、`batch`×69、`springfestival`×41、`effect`×41、`zombie`×39、`xiangliu`×36、`queen`×33、`magician`×32、`god`×29、`wolf`×27、`asura`×27、`omega`×27、`fireknight`×24、`ninja`×24、`rabbit`×23、`glacier`×23。
- 主题横切（变体后缀榜里命中节日／装扮词的那几个）：`christmas`×159／`batch`×69／`springfestival`×41＝节日皮肤特效是**批量套皮**而非逐角色设计（与 F2 §2.7 装扮词素结论同源）。

## 附 D 口径洞（如实报）

- TypeTree 叶子类型名在本包全是 CommonString 索引・实测无可解表・故 int／float 只能按位形态判（规则在 `an_f5_mono.view()`・结论落 `f5_mono_census.json` 的 `view`）・TypeTree 自报浮点的标签 `f4`/`f8` 在 **28974 个数值读数**里出现 **0 次**（实测标签集：`v1`×17110、`v4`×11864）・字段名同理：`?` 键（`_cNNN`）＝不可解名・只按位置与值形状记。
- 归属口径＝目录段等于 unit base・放宽为「包含」另可挂 7 个 unit／12 册（未采用）。
- `graphicEffectName` 是 int 而非字符串・其 id→预制体的映射在代码／配置侧・F5 不据此下结论（待 F3 的 `Assets/ConfigData/*.xlsx`）。
- 帧率字段只有特效侧（`SpriteFrameAnim.speed`）・unit 侧仍无・故「角色每帧多少秒」仍不可读・⛔ 用 12fps 代角色。
- 体积 353.4 MB 只是 bundle 压缩后落盘值・运行时显存与解引用后字节见 `f5_pix.md` §5。

