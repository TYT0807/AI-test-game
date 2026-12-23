# SPR71・主理人规格・《美术合规与原创规格》扩散产物版（静态大画幅）v1（主理人・12-23）

- 缘起：唤巡 v42 12-23 报——`resources/texture/bg/` 现读 19 png／19 import 成对，其中生图中转站扩散产物已进仓（title_main＋codex_bg／loadout_bg／shrine_bg／result_bg＋boss_portrait 三枚＝8；另有 shrine_card 三枚同线＝共 11），而《美术合规与原创规格》未立、bg 目录在素材登记闸（只覆盖 `generated/`）之外。本件＝立规。

## 一・适用范围

- `resources/texture/bg/` 下**静态大画幅**（扩散产物：经生图中转站 gpt-image-2 纯文生图，provenance＝扩散 L0）。
- 不适用：32px 精灵/图集/怪物条带（那条线永远走程序化——见 §四）。

## 二・合规禁项（逐枚出图与判收对表）

1. ⛔ 文字／字母／水印／logo；⛔ 徽章制服。
2. ⛔ 写实人脸；⛔ 亚文化/动漫脸；非 Q 版・非二次元・无高光。
3. ⛔ 灯／提灯／矿灯／机器人／火焰／光晕／bloom／结晶尖刺。
4. ⛔ 分格／边框（单幅）。
5. ⛔ 解包或复用他人商业作素材/角色特征（含《战魂铭人》参照系）；⛔ 取《六道卷》未定稿情节；⛔ 挪用别作专有名词。
6. 可用：小说世界观设定（规则、体系、地理、因果）、道具与意象设定、母题与调性、六道分位框架；显示层命名一律走本项目原创口径（《见痕》等）。
7. 风格基线＝水墨纸底旧米纸色・薄墨晕・硬边高对比（锚件 `_tools/spr67_art/P_s67_title_main_v1.txt`）。

## 三・入仓门槛（bg → resources）

- 源件（`_tools/` 下）面号、prompt 件路径、TRIAL 编号、尺寸写进同批简报（RUNLOG）。
- 若需裁切/缩放：步骤可复算（居中裁 2:3→缩等），落盘后自报字节+md5；`--import` 边车同批入库。
- 进 UI：`TextureRect`＋`KEEP_ASPECT_COVERED`＋`mouse_filter=IGNORE`＋半透 alpha ≤0.5（可降不低于 0.3，以正文可读为准）＋**缺件守卫**（load 不到＝不建＋不报 ERROR）。
- 扩散产物若含色键底（如洋红）→ 在进仓腿做色键→alpha＋羽化＋去溢色，机检（四角 α=0／主体 α=255／残留 0／半透 >0 且 ≤5%）随腿自报。
- 目视判收＝主理人 Read 自看（ACCEPT 才进登记）。

## 四・硬边界：⛔ 扩散产物反哺精灵线

- 32px 网格精灵/图集只走程序化（`_tools/spr25_art_gen.py` 口径：纯标准库・≤10 色索引含透明・纯透明底硬边・无抗锯齿无羽化）；扩散产物逐帧抖动进不了网格。
- 若将来要用扩散产物做精灵，须**先立**「出图→压到网格→索引色量化 ≤10 色→透明/硬边清理→`verify()`」全链规格＋另裁，本件不授权。

## 五・附件一：bg 扩散产物清单（12-23 现读 md5）

| 件（resources/texture/bg/） | md5-8 | 来批 |
|---|---|---|
| title_main.png | 50c5a620 | S67 出图／S68 进仓 |
| codex_bg.png | 57c43334 | S70 |
| loadout_bg.png | 95967b0e | S70 |
| shrine_bg.png | ec92ea9c | S71 |
| result_bg.png | 30de81c9 | S71 |
| boss_portrait_prism.png | 22eb5217 | S64 出图／S69 进仓／S70 羽化 |
| boss_portrait_pyro.png | d84052a5 | 同上 |
| boss_portrait_third.png | e6e82457 | 同上 |
| shrine_card_obj.png | ea0770ca | S67 出图／S69 进仓 |
| shrine_card_pow.png | 10fac7c5 | 同上 |
| shrine_card_life.png | f3119bfb | 同上 |

（同目录 `floor_*` 8 枚属 S50 背景 P0 八件进仓，其 provenance 记 S50 批件，不在本表。）

## 六・缺口（照实）

- 素材登记闸目前只覆盖 `generated/` ⇒ bg 目录在闸外。**候选（候另票）**：给 `resources/texture/bg/` 加一张登记表／闸（枚举 19 枚＋来源标记），⛔ 本件私改 validate。
