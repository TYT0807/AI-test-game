# SPR54・碰撞体与受击面・现读短报（编程侧・v1）

- 令＝主窗 12-19「作者点名碰撞框・只读现读・≤40 行・⛔ 动 scripts／resources・回电带面号」・额度⑲＝起窗 1／返工 2・**实耗 0 趟**（⛔ 起引擎）・收口现读＝`git status --porcelain` 0・冻结表 `c0b0aa1d`／39 OK／FAILED 0・HEAD `ede4330`
- 🔴 指针漂移＝令中 `player.gd:255-257` 现盘＝**254-257**（`circle.radius = 7.0` 在 255）・本件行号皆 `grep -n`／Read 现读盘号・全仓形状构造 **14 处**（圆 9／矩 5・在 13 个文件）＋距离型常数若干
- **一句话现状**＝碰撞形状只管**挡行**与**子弹碰**两件事；接触／冲锋／近战／扫射／炸弹／毒云／环盾的受击判定一律读**节点中心距**＋各自常数・⛔ 有一处读形状半径 ⇒ **改 `radius` ≠ 改受击面**（§二）

## 一・全部碰撞／受击形状现读
| 类别 | file:line・形状・layer/mask・注释里的「⛔ 动」 |
|---|---|
| 玩家体 | player.gd:254-257 circle **r7.0** @(0,4)・L2／M`1\|4\|64`・**:262**「碰撞圆 radius 7 @(0,4)**⛔ 动**」 |
| 敌三档 | slug.gd:116-117 **r9.0**・L4／M`1\|4`（group `enemies`）・**:1213**「受击压扁写在 sprite 级・**⛔ 动 collision_shape**」／faceless.gd:28-29 **r18.0**・L4／M`1\|4`／boss.gd:120-121 **r16.0**・L4／M`1`（boss2／boss3 覆写体 ⛔ 新建形状） |
| 友军・弹体 | ally.gd:22-23 **r7.0**・L0／M4（:20「推挤但不被敌方弹／接触逻辑命中」）／bullet.gd:68-70 **r3.0**（Area2D）・我方 L8／M`1\|4\|64`・敌弹 L16／M`1\|2`＋group `enemy_bullets` |
| 拾取・交互 | pickup.gd:94-96 **r8.0**（Area2D）・L32／M2・**:20**「⛔ 不读 `_player.magnet_radius`」＋:106「灵光自带 48px 吸附」／shop_stand.gd:25-27 与 answer_director.gd:46-48 **r26.0**（后者 @(0,8)）・door.gd:18-20 rect **40×34**（皆 Area2D・L0／M2） |
| 阻挡体 | crate.gd:17-18 rect **26×12** L64・prop.gd:33-34 **26×22** L`1\|64\|0`・secret_wall.gd:16-17 **46×30** L64・door.gd:31-33 blocker **44×36** L1 |
| 距离型（无形状） | toxic_cloud.gd:5 `radius := 42.0`（game_main.gd:7383 覆写 **52.0**＝签名火池）・环盾 **64.0**（player.gd:1616／:1623）・吸附 `magnet_radius 60.0`（player.gd:111）／`LING_MAGNET 48`（pickup.gd:113）・`explode(pos, radius, …)`（game_main.gd:7215） |

## 二・这些形状被哪些判定读
1. **真读形状的只有两条**＝① 挡行：player M 含 1／4／64（`move_and_slide`）・敌 mask ⛔ 含 2 ⇒ **敌可压进玩家形状内**（boss 只 M1）；② 子弹命中＝bullet r3 `body_entered`（bullet.gd:78／:96）→ 我方弹吃 group `enemies` 形状（受击面 r3+r9＝**12**／+r18＝**21**／+r16＝**19**）、敌弹吃 player（r3+r7＝**10**）。
2. **接触伤害＝中心距**：slug.gd:495 `dist < 14.0`（:468 同阈用于停速）・ally.gd:57 `< 14.0`・boss.gd:218／:652 `< 22.0` ⇒ 对半径和 7+9＝**16**／7+16＝**23** ⇒ **判定落在形状已叠 2px／1px 之后**（只报数・⛔ 本窗定性为 bug）。
3. **近战／扫射／盾**＝player.gd:1200-1240（gate＝**:1228** `to_e.length() > reach`・reach／arc_deg 取自武器 def :1200-1201）・扫射复用同一 `reach`（:1247-1273）・盾反与自动硬格＝`_shield_reach()`＝这面盾的 reach（:1306-1310／:1336／:1356／:1387）。
4. **冲锋胶囊把玩家半径写死**＝slug.gd:860 `capsule_radius = row["width"]*0.5 + **7.0**`（全仓唯一一处形状数值外溢）・签名招 reach＝`row["range"]` 或 `row["radius"]+8.0`（:972-974）。
5. **炸弹／毒云／环盾／杂项＝中心距**：game_main.gd:7222-7238 `d < radius+10`（敌）／`+8`（玩家）／`+6`（箱）／`+14`（暗墙）・toxic_cloud.gd:70／:78 `< radius`・player.gd:1623 `< 64.0`・拆弹 `< 18.0`（slug.gd:482）・推箱 `< 16.0`（prop.gd:52）・**剑阵类无实体**（game_main.gd:7344-7377 的 `radius` 只画线・零判定）。

## 三・改半径会碰什么（待改清单）・是否触冻结面
- **⚠ 触冻结面＝全触**：`SPR21-FROZEN.md5` 39 枚＝`scripts/` 全体在册（本件 13 个带形状的文件尽在其中）⇒ 改一字节＝该枚面漂＝**每条腿的 FACE 闸红 ∧ `md5sum -c` FAILED≥1**・须主窗先裁解冻再重冻（⛔ 本窗刷表）。
- 文案钉＝player.gd:262・slug.gd:1213・pickup.gd:20／:106・bullet.gd:65（四处把数值当在册事实写着）；判定式钉＝**slug.gd:860 那个 `+ 7.0`**（改 player r7 须同步）・slug.gd:1262-1265 四枚自检拿 7.0 当胶囊 fixture（只测函数・不测玩家形状）。
- 探针／断言（间接）＝validate.gd:2352／:2625／:2658 把「**14 接触阈**」写进钉位理由（220px／180px 依赖 >14）⇒ 改接触常数须同步 A2 接触臂（:2129-2235）与 A10；game_main.gd:9486「环盾 64 包住盾 reach」＝P5 几何断言（改 `reach` 才碰）；validate.gd:258-291 判的是 `Data.ATTACKS.radius`（⛔ 与碰撞圆同名不同物）。
- **零直读**＝grep 全 `scripts/*.gd`：把 `shape` 半径读进判定的地方 **0 处** ⇒ 改完**没有机检会变红**・只靠 A2 接触臂与冒烟命中面间接显形（＝需新闸处・⛔ 本窗自建）。

## 四・现读 sprite 世界尺寸（只列数）・对照美术窗件 `d3791ab5`
- 玩家：源格 **128** × `_hero_scale()` 缺省 **0.25**（player.gd:709-714・`SMOKE_HERO_SCALE`）＝整格世界 **32.0**px・`sprite.offset = (-64,-118)`（:265）・现网 runtime 仍 32×32 自绘骨白占位（图集未接线＝美术窗 A11）・参照 `TILE=16`／`ZOOM=3.0`（game_main.gd:61／:67）。
- 敌＝**不变式**：世界格径 = `cell × (cfg_scale × 32/cell)` ≡ **32 × cfg_scale**（assets.gd:217-220・乘算口 slug.gd:282／:331・残肢 game_main.gd:6900）；`cell<=0` 退回 `cfg_scale` ⇒ 世界＝`cell×cfg`＝**翻倍**（显形于 `[SMOKE-RESIDUE-SCALE] 格径=0`）。
- 换代五家（cell 现读 **64**・系数 ×0.5）：beholder 1.28→0.64＝**41.0**・ogre 1.5→0.75＝**48.0**・minotaur 1.45→0.725＝**46.4**・slime 0.95→0.475＝**30.4**・faerie 0.8→0.40＝**25.6**（scale 现读 data.gd:75／:69／:72／:58／:47）；其余家＝goblin 0.95＝30.4・skeleton 1.0＝32.0・elite 1.5＝48.0・atlas 系 `boss` 2.4＝**76.8**・三王 2.0／2.1／2.3＝64.0／67.2／73.6（data.gd:27／:30／:17／:19／:80-:84）。
- 形状⇄画幅落差（只报）：玩家 r7 vs 剪形半宽 **9.1**＝圆比身体窄 2.1px・faerie r9 vs **11.6**＝窄 2.6px・精英带半宽 15-17 vs **敌全体共用 r9**＝大身小框（⛔ 逐家分档＝另票）。

## 五・码面（现读）・划界
- 码面／LF＝player `163a94d5`／3314・slug `fe97e07c`／1342・boss `cac2c26b`／941・faceless `f5a3e74f`／163・bullet `6e0a019d`／247・pickup `a6ec1598`／218・ally `86c9466a`／72・prop `abfb0a9e`／96・crate `38d83769`／59・door `24c4b7e2`／61・secret_wall `38e2ff0b`／36・shop_stand `371f9d33`／93・answer_director `f63cd989`／370・toxic_cloud `79166587`／91・game_main `5bb7cc96`／12224・validate `00bfbcfd`／4792・assets `46c0f1c2`／852・data `ac37e52d`／835（＝冻结表在册值・逐枚合）
- ⛔ 本窗动 scripts／resources・⛔ 刷冻结表・⛔ 起引擎・⛔ commit／push・⛔ 自宣通过（判收权在主窗）・⛔ 把「接触常数 14／22 对齐半径和」当已裁（数值裁定归主窗）・本件新立・append-only 从其诞生起。
