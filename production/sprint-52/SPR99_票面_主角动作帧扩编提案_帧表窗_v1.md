# SPR99・票面・主角动作帧扩编提案 v1（帧表窗・12-24・只读评估・候裁）

- 令源＝主窗 SPR99 票3 起工令（作者 12-24 反馈「主角没有动作帧或者说很少」）。本窗卡 ⛔ 写 production/ ⇒ 本件落 scratch・候誊 `production/sprint-52/SPR99_票面_主角动作帧扩编提案_帧表窗_v1.md`（S58 同构）。⛔ resources／scripts／冻结表／git 写。
- **现读基准更正**：主窗引「22 帧」＝格数（本窗逐格普查非全透 22 格 ✓ 符）；**唯一帧＝20**（idle 实唯 1 枚×2・die c2≡c3 定格重复）。⚠ `hero128_atlas_v2.json`（`2009270a`）描述的是 **S44 旧代图集**（源 `559653079b…`／46,914B・其 r1／r2／r5 为同帧复制）⇒ ⛔ 当现盘。现盘＝S47-R5 版 **`ce6f7409`**／85,459B／512×768・git tracked 且干净（assets.gd :439「不在 git」注＝旧账已腐）。

## 一・现流程与形制（可行性判定＝**可行・照既有链**）

1. 出身＝**生成式判收件＋拼装**：S47-R5＝`_tools/s47_r5/paste_atlas_r5.py` 把 18 枚已判收源格逐枚贴入（⛔ 缩放 ⛔ 改色）・源格＝spr47_art 中转批次 ⇒ 扩编照同链：中转出格→逐格判收→拼装→普查账。
2. 接线＝assets.gd :445-493（`HERO_ATLAS_ROW`：idle→r0・walk down/up→r1/r2・斜向三向**借 r3**・attack→r4・die→r5；`HERO_ATLAS_SPREAD_ROWS` :463＝[1,2,3,4,5]）＋`hero_frames()` :556-588（5 朝向×4 族＝20 槽・idle 2 列其余 4 列・fps idle 3.0／walk 12.0／attack 12.0／die 6.0）。
3. 步声耦合＝game_main.gd :561-593 SMOKE-S43-AUDIO（`_step_walk_ticks`／`_step_plays`→Hz）；walk 周期＝4 格/12.0fps＝**0.333 s** ⇒ 改帧数须保周期不变（6 格⇒18.0fps），否则步声闸红。
4. 帧表形制＝`hero128_atlas_vN.json`（cell/columns/rows/anims region＋逐格 region_md5＋source 块）・主角线 ⛔ 用怪物 ops 表。
5. 目视两句（`ce6f7409`・2× 本窗亲眼）：画风走偏＝**否**；同一造物＝**是**（墨笠＋红绸＋米白袍＋刀入鞘＋笔尖青焰 CYAN 高亮一致；r4 挥击青焰弧、r5 蓝痕倒地＝正典母题）。

## 二・扩编案（候裁两案）

**案 A（荐）＝6 列×8 行＝768×1024・纯扩展零动既有 22 格像素**（右添 2 列・下添 2 行）：

| row | 族 | 帧 | fps | loop | 备注 |
|---|---|---|---|---|---|
| r0 | idle | **4** | 3.0 | true | 填 c2/c3（现全透）＋新 c4/c5・呼吸 bob±1 |
| r1 | walk_down | **6** | **18.0** | true | 周期 0.333 s 不变＝步声节拍保 |
| r2 | walk_up | **6** | 18.0 | true | 背面纪律：⛔ 正面元件・曳绸向后为体 |
| r3 | walk_side | **6** | 18.0 | true | 斜向续借 r3（代价照旧＝3/4 视图像纯侧） |
| r4 | attack | 4 | 12.0 | false | 不动 |
| r5 | die | 4 | 6.0 | false | c2≡c3 定格保留或重出＝候裁 |
| r6 | **hurt（新）** | 4 | 12.0 | false | 踉跄半步后仰＋红绸甩前・⛔ 血・⛔ 灯 |
| r7 | **dash（新）** | 4 | 16.0 | false | 前倾突进＋`erase` 拖影＝母题「越被记住越缺损」 |

- hurt／dash **荐补**：游戏机制已在（`hurt_player`・`relic_dash` KEY_Z＝assets.gd:710）而零动画＝「帧少」体感根源之一。
- **案 B（最小改动）**＝维持 512 宽：仅 idle 补 4（填全透格）＋添 hurt/dash 两行＝512×1024・walk 仍 4 格；代价＝walk≥6 不达・作者体感仅部分缓解。
- 身份锚＝v1 正本 `a046a231`（⛔ 动）＋hero_d2 编辑锚＋rows34 对照件；新格判收＝目视两句＋逐格普查＋色数档（S58 票3 colorhist 射程：w%64==0 且 w≥256 ⇒ 768×1024 在射程内）。

## 三・要动的文件面（实施票射程・⛔ 本票零执行）

1. resources：`ce6f7409` 先备份 `_tools/s99_hero_frames/hero128_atlas_PRE_ce6f7409.png` → 同路径覆新图集（.import 由 `--import` 自动）・走作者进仓另句。
2. assets.gd：`HERO_ATLAS_ROW` 加 hurt/dash 键＋`SPREAD_ROWS`+[6,7]＋`HERO_FAMS` 4→6 族（20→30 槽）・`hero_frames()` cols/fps 分支；⚠ 32px 占位页 `HERO_ROWS`＝20 与 30 槽契约冲突＝编程侧处置候裁（⛔ 碰 `_hero_placeholder_tex` 家规在案）。
3. game_main.gd：hurt/dash 播放触发＝编程侧另票。
4. validate：S3 真/静槽档换（现读注释＝真 15／静 5）・S43-AUDIO Hz 门重标・普查探针。
5. 帧表 json：`hero128_atlas_v3.json` 照 v2.json 形制＋逐格普查账（本窗落）。

## 四・候裁

①案 A／B ②die c3 定格重出否 ③斜向续借 r3 或补真斜 walk（+2 行）④占位页 30 槽处置 ⑤hurt/dash 帧数 fps（4@12.0／4@16.0＝本窗荐非裁）⑥主角格判收闸＝目视＋普查＋色数，⛔ 挪怪物 D10 ops 尺（候追认）。

## 五・面账

- 本件面＝随回电附。普查件 `census_ce6f7409.json`・目视件 `view_hero128_atlas_x2.png`（面同附）。
- 只读引：`hero128_atlas_v2.json` `2009270a`・SPR45 v5 单 `0bd9acc6`（59 行）・assets.gd 现面 `7b4a2c42`・atlas `ce6f7409`・paste 刀 `_tools/s47_r5/paste_atlas_r5.py`。