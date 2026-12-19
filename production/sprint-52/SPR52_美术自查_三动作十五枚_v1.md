# SPR52 美术自查・三动作十五枚（D7 前置・设计侧）

- 授权：主窗令【三动作素材目视复核・D7 前置自查】（额度⑲：起窗 1 趟／返工 2 次）
- 日期：2026-12-18・执行：美术窗（帧表工坊）
- 范围：`resources/texture/monsters/<fam>_{attack,combo,skill}.png` 十五枚・512×64・⛔ 本窗未动 resources／scripts
- 板图：`_tools/spr52_scene/_s52_board_{ogre,minotaur,slime,beholder,faerie}.png`（2× NEAREST・逐家三行 attack/combo/skill）

## 一・十五枚条带面号（md5-8／sha256-8）

| 家 | attack | combo | skill |
|---|---|---|---|
| ogre | a91343fe／de032a9a | 2362dd87／5403f269 | 3dd89d18／23f4a045 |
| minotaur | 1a0f5066／4b490fef | f269e06f／657a530f | 09822a51／a7fad0e4 |
| slime | 7ec2fce8／a8066087 | e70d15ab／e93673ee | 5e5507ca／12a9e321 |
| beholder | a8de924c／91413e10 | 5b44eaa2／fd00ff24 | 62dd8385／43a95cc1 |
| faerie | 58c57442／40f5912f | a7355b5d／9afb8256 | d1f8b834／424481c8 |

板图面号：ogre b4c05545／92481b4a・minotaur 036caebc／1227177d・slime 8caf656b／7ddd5178・beholder 62499de1／e1779bca・faerie 977990e5／50ef9d76

## 二・逐家目视两句（残痕互斥可读？造型一致？无粉染/断层/裂格？）

- **ogre**：attack/combo 同造物（盔暗甲红腰板・残痕互斥：前突拳 vs 双段挥臂），造型一致；**skill 行第 5–8 格亮品红碎斑场＝粉染异常**（机检严格粉探针 135 px 坐实），且 skill 行胸甲为奶白大矩形、与 attack/combo 暗甲红腰带不同装＝造型一致观察项。
- **minotaur**：三行残痕互斥可读（attack 冲撞・combo 旋臂・skill 奔突），但**三行配色/角形显著不一致**（attack 深灰甲小角・combo 红棕巨角・skill 棕身大骨角）＝造型一致性问题，疑有意形态递进或各家各画，候裁；combo 行粉点最多（机检 268 px）。
- **slime**：三家全净——同暗青 blob＋红横带，残痕互斥可读（attack 前突翼・combo 弹跳倾摆・skill 旋扫尾），造型一致，无粉染无断层无裂格。
- **beholder**：attack/combo 净（灰骨环红眼・残痕互斥：环缩突 vs 环段旋摆），造型一致；**skill 行骨环带粉紫调＋眼部粉光环＝观察项**（机检严格粉探针 0 px・疑有意技能光效或浅色残留・候裁）。
- **faerie**：三家全净——同笠＋粉翼（本体身份色・主窗 T102 先例已准）＋红绸，残痕互斥可读（attack 收翼绸鞭・combo 展翼绸扫・skill 拖绸疾飞），造型一致；机检粉计数（43/78/59）为本体粉翼之严格探针假阳性，非残留。

## 三・异常清单（本窗不自裁红・全数呈报候裁）

1. 【粉染】ogre_skill 第 5–8 格亮品红碎斑场（机检 135 px・目视坐实）——ogre 非本窗 T104–T110 链件，候主窗/作者裁。
2. 【造型一致】minotaur 三行配色/角形不一致（深灰甲／红棕／棕身巨骨角）——候裁。
3. 【造型一致】ogre_skill 胸甲奶白大矩形 vs attack/combo 暗甲红腰带——候裁。
4. 【观察项】beholder_skill 骨环粉紫调＋眼部粉光环（机检严格粉 0 px）——候裁（疑有意光效或浅色残留）。
5. 【边缘墨披露类】触缘 px：ogre_skill c6=2 c7=1・minotaur attack c2=5 c3=7 / combo c4=11 c5=8 / skill c2=5 c5=6・slime attack c2=1 c3=1 c7=1 / combo c1=1 c2=1・beholder_skill c3=4 c4=4・faerie_skill c1=1——均 1–11 px，参 T100/T107/T110 披露容忍先例，候确认。
6. 断层/裂格：五家均未目视发现（格界干净・剪影无断裂）。

## 四・机检旁证（per-cell opaque／严格粉 px／触缘 px）

```
ogre_attack:    [1444,1240,1393,1191,1289,1295,1389,1376] mag=61  edge=[0]*8
ogre_combo:     [1699,1534,1603,1582,1584,1576,1585,1542] mag=120 edge=[0]*8
ogre_skill:     [1568,1354,1324,1222,1316,1297,1208,1442] mag=135 edge=[0,0,0,0,0,2,1,0]
minotaur_attack:[1488,1432,1250,1097,1221,1308,1347,1502] mag=124 edge=[0,0,5,7,0,0,0,0]
minotaur_combo: [1269,1240,1305,1267,1387,1359,1334,1419] mag=268 edge=[0,0,0,0,11,8,0,0]
minotaur_skill: [1322,1116,947,1111,1259,1134,1389,1307] mag=0   edge=[0,0,5,0,0,6,0,0]
slime_attack:   [554,589,630,878,944,778,684,695] mag=0 edge=[0,0,1,1,0,0,0,1]
slime_combo:    [768,787,696,702,769,736,629,755] mag=0 edge=[0,1,1,0,0,0,0,0]
slime_skill:    [519,585,619,633,661,541,485,533] mag=0 edge=[0]*8
beholder_attack:[1003,867,888,1057,1090,1029,1004,1014] mag=0 edge=[0]*8
beholder_combo: [995,988,1046,943,999,1139,991,1007] mag=0 edge=[0]*8
beholder_skill: [1005,942,1063,1370,1349,1108,1020,977] mag=0 edge=[0,0,0,4,4,0,0,0]
faerie_attack:  [615,496,503,424,538,593,596,562] mag=43  edge=[0]*8
faerie_combo:   [622,906,802,795,663,801,752,744] mag=78  edge=[0]*8
faerie_skill:   [519,572,563,465,437,517,548,510] mag=59  edge=[0,1,0,0,0,0,0,0]
```

注：粉探针＝严格阈（r>170&b>170&g<120&|r-b|<60 ∪ r≥40&b≥40&g<0.35·min(r,b)）；faerie 计数为本体粉翼假阳性（主窗 T102 先例已准），非残留。beholder_skill 粉调未触严格阈（机检 0），故列观察项而非粉染判红。

## 五・候裁项汇总

粉染 1（ogre_skill）・造型一致 2（minotaur 三行／ogre skill 胸甲）・观察项 1（beholder_skill 粉调）・边缘墨披露 6 件。本窗⛔自裁红，全数呈报主窗/作者。D7 目视门在作者手上，本件为设计侧前置自查。