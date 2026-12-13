# 动作组织参照台账（S47・票E）

> 证据源＝《战魂铭人》APK 内 `unit_*` bundle 的 Sprite(213)／Texture2D(28)／SpriteAtlas(687078895)／MonoBehaviour(114=`SpriteAnimPackage`) 序列化对象。
> **全部为元数据与计数・零像素入表**；只读 APK・零执行・纯标准库自写 TypeTree 读取器（`b5m_typetree.py`・逐对象 `consumed==byte_size` 对账）。
> 本票把票B 的 Q5（sactx 页 6~40 帧）换成**精确值**：Unity 直接给出每帧 rect/offset/pivot 与 clip 的帧引用序列，无需按格阵推测。

## ⓪ 口径与覆盖率

- bundle **533**・Texture2D **541**（=票B 的 541 板）・Sprite 对象 **39666**・动作册 `SpriteAnimPackage` **491**・clip **4773**。
- 帧→图集页归属：文件内 PPtr **38472**＋贴图名回退 **734**＝**98.8%**；不可归属 **460**（其贴图在 `unit_` 之外的 bundle・见口径洞）。
- 有帧的图集页 **527**／541（其余 14 页 0 Sprite＝sactx 特效整页×7／其它整页×5／mask/blur×2・非逐帧动作页）・例子：`sactx-0-256x256-ASTC 4x4-unit_ger_doctorMachines-00a5e71d`、`unit_hero_ixchel_mask`、`unit_hero_ruthven_blur`、`youziExosuitWeaponOverHeat`、`youziExosuitWeaponOverHeat`、`unit_hero_youzi_exosuit_overheat_swimsuits`。
- 59 个 Sprite 对象 type-tree walk 失败（6 个 bundle・`IndexError`）・未计入。

## ① 帧数台账

- 每图集页帧数：min=1／p10=15／**中位=70**／p75=98／p90=132／max=240。
- **每 clip 帧数（＝我方帧表线要的"一个动作几帧"）**：min=1／p10=4／**中位=8**／p75=10／p90=14／max=96。
- 单册 clip 数：min=1／中位=8／p90=16／max=30（有册的 bundle=491／533）。
- 页填充率（Σ帧面积／页面积）：中位=49.6%／p90=69.5%；同宽帧占比（众数宽／帧数）：中位=0.143／p10=0.076；同尺寸（宽＋高）帧占比：中位=0.06 ⇒ **一页里几乎不存在统一帧尺寸**。
- **格阵不成立**：页内互异 x 数中位=57、互异 y 数中位=17、互异 (x,y) 位置数中位=70，而帧数中位=70 ⇒ 紧打包（tight pack）・非等距网格；票面"按格阵均分推"会被否证，本台账改用 Sprite.m_Rect 精确值。

前 20 页（帧数降序）：

| 贴图名 | 页尺寸 | 帧数 | 帧宽域 | 帧高域 | 同宽占比 | 填充% | 帧号密铺 |
|---|---|---|---|---|---|---|---|
| `unit_cn_chen` | 340x1872 | 240 | 22.0–82.0 | 19.0–59.0 | 0.125 | 62.2 | 是 |
| `unit_jpn_geisha` | 1884x1488 | 197 | 42.0–183.0 | 78.0–113.0 | 0.117 | 51.2 | 否 |
| `unit_hero_bunny` | 800x2000 | 189 | 25.0–172.0 | 10.0–143.0 | 0.053 | 36.8 | 是 |
| `unit_hero_bunny_christmas` | 800x2000 | 189 | 25.0–172.0 | 10.0–143.0 | 0.053 | 36.8 | 是 |
| `unit_hero_bunny_nun` | 800x2000 | 183 | 27.0–159.0 | 10.0–133.0 | 0.049 | 37.6 | 是 |
| `unit_hero_seebee_omega` | 648x2228 | 181 | 25.0–171.0 | 17.0–81.0 | 0.055 | 32.9 | 是 |
| `unit_rl_heartlessKnight_alt` | 1731x1725 | 180 | 63.0–210.0 | 45.0–138.0 | 0.05 | 43.2 | 是 |
| `unit_jpn_tengo1` | 620x2848 | 178 | 32.0–116.0 | 19.0–150.0 | 0.079 | 62.1 | 是 |
| `unit_west_morgan` | 528x2192 | 177 | 27.0–178.0 | 24.0–162.0 | 0.073 | 62.2 | 是 |
| `unit_moye_tengu` | 620x2848 | 169 | 32.0–116.0 | 19.0–150.0 | 0.077 | 58.9 | 否 |
| `unit_hero_lionKnight` | 1272x1180 | 164 | 22.0–166.0 | 37.0–106.0 | 0.049 | 45.7 | 是 |
| `unit_hero_lionKnight_blacksteel` | 1272x1180 | 164 | 22.0–166.0 | 37.0–106.0 | 0.049 | 45.7 | 是 |
| `unit_hero_adira_wolf` | 2004x1916 | 160 | 44.0–215.0 | 37.0–126.0 | 0.05 | 31.1 | 否 |
| `unit_asura_xiuluodao_max` | 1436x1292 | 157 | 1.0–167.0 | 1.0–148.0 | 0.108 | 66.8 | 是 |
| `unit_hero_lionKnight_dragon` | 1476x1400 | 155 | 38.0–173.0 | 41.0–103.0 | 0.058 | 35.9 | 是 |
| `unit_hero_olivia_christmas` | 458x1148 | 152 | 22.0–71.0 | 16.0–107.0 | 0.296 | 49.6 | 是 |
| `unit_rl_birdKnight` | 1400x2000 | 152 | 43.0–158.0 | 41.0–179.0 | 0.066 | 24.6 | 是 |
| `unit_asura_rendao` | 912x800 | 151 | 1.0–128.0 | 1.0–92.0 | 0.086 | 50.0 | 是 |
| `unit_hero_vesper` | 1172x1100 | 150 | 34.0–140.0 | 39.0–103.0 | 0.053 | 42.0 | 是 |
| `unit_hero_vesper_christmas` | 1200x1144 | 150 | 40.0–140.0 | 41.0–103.0 | 0.06 | 43.2 | 是 |

## ② 动作命名法

**帧侧规律**：Sprite 名 = `<图集页名/源名>_<帧号>`，命中 **39661/39666（100.0%）**；其中前缀与该帧所属贴图名（或 sactx 源名）严格相符 **36639（92.4%）**。页内帧号从 0 起连续密铺的页 **503/527（95.4%）**。
- 帧号**不表达动作**（`unit_arab_fat_23` 无 `idle` 语义）・只表达图集内的打包顺序；动作语义全在 clip 名。

**clip 侧规律**：clip 名 = 动作词根＋可选尾号（`beHit0`/`combo1`/`skill2`）；尾号＝同动作的第 N 段（方向/变体），不是帧号。
- 帧引用数组顺序＝播放顺序：**4418/4430（99.7%）** 的 clip 帧号严格升序；**4416/4430（99.7%）** 帧号无空洞 ⇒ clip 是图集帧的一段**连续切片**。
- clip 之间几乎不共享帧：同册内两 clip 帧集有交集的对 **272/26809（1.0%）** ⇒ 每段动作独占自己的帧。

动作词根（去尾号）众数前 30：

| 词根 | clip 数 | 词根 | clip 数 | 词根 | clip 数 |
|---|---|---|---|---|---|
| beHit | 696 | idle | 485 | combo | 435 |
| run | 425 | defaultDeath | 360 | attack | 167 |
| skill | 154 | cutDeath | 109 | Skill | 65 |
| backJump | 51 | backAvoid | 48 | frontAvoid | 48 |
| forwardJump | 46 | backToIdle | 43 | backRoll | 34 |
| forwardRoll | 34 | shoot | 29 | frontKick | 28 |
| comboAttack | 24 | born | 23 | comboSheath | 20 |
| forwardDodge | 18 | backwardDodge | 18 | heavyCombo | 18 |
| releaseSkill | 18 | rotate | 17 | leicha | 16 |
| dashAttack | 15 | specialAttack | 15 | oneSlash | 15 |

- 词根总数 **483**；全名众数前 20：`idle`×472、`run`×419、`beHit0`×405、`defaultDeath`×358、`combo0`×181、`beHit1`×169、`beHit2`×121、`cutDeath`×109、`combo1`×107、`attack`×73、`combo2`×61、`skill1`×51、`backJump`×49、`backAvoid`×48、`frontAvoid`×48、`skill2`×42、`forwardJump`×42、`backRoll`×34、`forwardRoll`×34、`skill3`×33
- **一册覆盖多少种动作**：min=1／中位=7／p90=12／max=28（册数=491）。
- **过半数册子共有的动作词根（＝动作最小必备集）**4 个：`beHit`、`defaultDeath`、`idle`、`run`
- 第二梯队（覆盖 25%–50% 册）前 12：`combo`×218

## ③ 剪影一致性（同 clip 逐帧紧框离散度）

- 可测 clip（≥2 帧且帧引用可解）：**4439/4773**。
- 帧宽极差 w_rng：p10=1.0／中位=11.0／p90=50.0；帧高极差 h_rng：p10=1.0／中位=5.0／p90=33.0（单位＝px・0＝整段同尺寸）。
- **整段同尺寸 clip 仅 2.1%** ⇒ 对方走的是"紧框＋逐帧 offset 定位"，不是"统一画布"。
- 帧间 offset 位移中位数（相邻两帧锚点移动 px）：p10=0.5／中位=2.0／p90=7.517／max=54.26（ptu=100.0 ⇒ 1px=0.01 Unity unit）。
- 轴心 y 极差 off_y_rng：p10=0.5／中位=2.5／p90=19.0；轴心 x 极差：p10=1.0／中位=6.0／p90=31.0。

按动作词根分桶（clip 数前 22・**这张表直接喂帧表线**）：

| 动作 | clip 数 | 帧数 p50 | p90 | max | w_rng p50 | h_rng p50 | 帧间位移 p50 | 同尺寸占比 |
|---|---|---|---|---|---|---|---|---|
| `beHit` | 645 | 4 | 4 | 7 | 3.0 | 3.0 | 1.118 | 1.6% |
| `idle` | 449 | 8 | 12 | 32 | 2.0 | 2.0 | 0.5 | 4.0% |
| `combo` | 420 | 7 | 17 | 37 | 29.0 | 9.0 | 3.606 | 0.0% |
| `run` | 412 | 9 | 12 | 32 | 5.0 | 3.0 | 1.0 | 1.0% |
| `defaultDeath` | 340 | 11 | 16 | 58 | 24.0 | 30.0 | 2.693 | 2.1% |
| `attack` | 164 | 9 | 17 | 51 | 46.0 | 13.0 | 4.528 | 0.0% |
| `skill` | 150 | 14 | 21 | 38 | 45.0 | 22.0 | 4.0 | 0.0% |
| `cutDeath` | 107 | 13 | 19 | 22 | 23.0 | 37.0 | 2.121 | 0.0% |
| `Skill` | 55 | 8 | 10 | 12 | 15.0 | 9.0 | 2.236 | 0.0% |
| `backJump` | 46 | 5 | 6 | 12 | 3.0 | 3.0 | 1.5 | 0.0% |
| `backAvoid` | 45 | 4 | 6 | 6 | 4.0 | 3.0 | 2.693 | 4.4% |
| `frontAvoid` | 45 | 4 | 5 | 5 | 6.0 | 3.0 | 5.5 | 4.4% |
| `forwardJump` | 44 | 4 | 12 | 12 | 12.0 | 7.0 | 2.828 | 0.0% |
| `backRoll` | 34 | 8 | 8 | 8 | 11.0 | 11.0 | 4.031 | 0.0% |
| `forwardRoll` | 34 | 9 | 9 | 9 | 15.0 | 16.0 | 4.0 | 0.0% |
| `shoot` | 29 | 10 | 11 | 21 | 7.0 | 3.0 | 2.0 | 0.0% |
| `frontKick` | 28 | 8 | 8 | 8 | 19.0 | 7.0 | 3.041 | 0.0% |
| `comboAttack` | 22 | 6 | 8 | 11 | 44.0 | 10.0 | 12.01 | 0.0% |
| `comboSheath` | 20 | 3 | 4 | 4 | 12.0 | 5.0 | 7.018 | 0.0% |
| `born` | 19 | 6 | 36 | 36 | 10.0 | 25.0 | 2.0 | 0.0% |
| `releaseSkill` | 18 | 11 | 11 | 21 | 20.0 | 6.0 | 2.55 | 0.0% |
| `forwardDodge` | 17 | 4 | 4 | 4 | 7.0 | 2.0 | 0.5 | 0.0% |

最抖 10 段（w_rng+h_rng 降序）：

| 册 | clip | 帧 | w_rng | h_rng | off_x_rng | off_y_rng | 帧间位移 p50 |
|---|---|---|---|---|---|---|---|
| `unit_asura_yudao` | `skill2` | 18 | 365.0 | 130.0 | 119.5 | 60.0 | 11.045 |
| `unit_forest_mandolinDrop` | `drop` | 15 | 293.0 | 170.0 | 52.5 | 124.0 | 19.026 |
| `unit_asura_yudao` | `skill3` | 18 | 294.0 | 72.0 | 84.0 | 35.0 | 10.512 |
| `unit_forest_mandolin` | `callVines` | 15 | 234.0 | 90.0 | 22.0 | 44.5 | 3.0 |
| `unit_moye_mandolin` | `callVines` | 15 | 234.0 | 90.0 | 22.0 | 44.5 | 3.0 |
| `unit_asura_yudao` | `combo` | 22 | 205.0 | 87.0 | 95.0 | 45.5 | 24.581 |
| `unit_grandknight_axasheir` | `defaultDeath` | 27 | 122.0 | 162.0 | 61.0 | 90.0 | 2.549 |
| `unit_moye_axasheir` | `defaultDeath` | 27 | 122.0 | 162.0 | 61.0 | 90.0 | 2.549 |
| `unit_hero_linxiao_singer` | `skill1` | 17 | 86.0 | 177.0 | 226.0 | 155.5 | 5.5 |
| `unit_Moye` | `defaultDeath` | 18 | 136.0 | 127.0 | 25.0 | 30.5 | 3.354 |

最稳 10 段（帧数≥6 且 w_rng+h_rng 升序）：

| 册 | clip | 帧 | w_rng | h_rng | off_x_rng | off_y_rng | 帧间位移 p50 |
|---|---|---|---|---|---|---|---|
| `unit_arab_shadiao` | `idle` | 7 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_arab_stoneMan` | `laser0` | 10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_arab_stoneMan` | `laser1` | 10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_arab_stoneMan` | `laser2` | 17 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_arab_stoneMan_plus` | `laser0` | 10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_arab_stoneMan_plus` | `laser1` | 10 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_bat_bite_joker` | `defaultDeath` | 6 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_bat_bite_joker` | `run` | 8 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| `unit_cn_feng` | `idle` | 6 | 0.0 | 0.0 | 1.0 | 0.0 | 0.0 |
| `unit_cn_sun` | `idle` | 7 | 0.0 | 0.0 | 0.0 | 0.0 | 0.0 |

## ④ clip 时序字段（结论＝无）

- `StringSpriteAnimUnit` 字段形状（4773 个 unit 全样本・众数）：[['name', 'sprite']] ⇒ 册内单元**只有 名＋帧引用数组**。
- 除 name/sprite 外出现的键：**无**（`b5m_clip_fields.json`）。
- 491 个 MonoBehaviour(114) type 节点／491 个 114 实例里，内联可读字段名命中 fps/frame_rate/rate/time/duration/interval/speed/delay/step/tick 的：**0 个**。
- 每 bundle 的 114 type 节点数分布：**[[0, 42], [1, 491]]**（＝unit 资产里唯一被实例化的 MonoBehaviour 就是 `SpriteAnimPackage`）。
- MonoScript 组合众数：**GameLogic+SpriteAnimPackage×491** ⇒ 包体里还打进了 `GameLogic` 的 MonoScript 元数据・但**没有任何 GameLogic 实例**（上一条 114 实例数=491＝册数）・故其字段不可读、播放速率只可能在 IL2CPP 代码／全局配置侧。
- unit bundle 内 **AnimationClip(class 74) = 0**（票B 前置普查・`b5m_class_summary.json`）。

> **口径洞（如实报）**：本 build 的字段名多为 CommonString 索引（`<cNNN>`）・libunity.so 无连续 CommonString 表・故 ④ 的第 3 条只对"内联名可解"的字段负责；但第 1 条走的是 clip 实例值（`name`/`sprite` 为内联名・可信），且 4773/4773 unit 形状一致 ⇒ **帧率不在资产里**这一结论成立。播放速率只可能在 IL2CPP 代码或全局配置里・本票不解码 dex 代码・不证明其值。

## ⑤ 换皮复用（页几何签名聚类）

- 同（帧数・页尺寸・帧宽高域）粗签名的页聚类 **59 组**、涉及 **126/527 页（23.9%）**。
- **逐帧强证据**（整页 rect+offset 序列完全相同）聚类 **48 组**、涉及 **101/527 页（19.2%）**・最大 5 组：

| 每页帧数 | 相同页数 | 成员贴图名 |
|---|---|---|
| 124 | 3 | `unit_hero_sakari_boss_normal`、`unit_hero_sakari_boss_super1`、`unit_hero_sakari_boss_super2` |
| 17 | 3 | `unit_machine_bunker`、`unit_machine_bunker_sailor`、`unit_machine_bunker_timewalker` |
| 14 | 3 | `unit_machine_aerobat`、`unit_machine_aerobat_sailor`、`unit_machine_aerobat_timewalker` |
| 10 | 3 | `unit_ger_laserUFO`、`unit_ger_laserUFO_plus`、`unit_pet_ufo` |
| 9 | 3 | `unit_tinybot`、`unit_tinybot_sailor`、`unit_tinybot_timewalker` |

- 粗签名最大 6 组：

| 帧数 | 页尺寸 | 成员页数 | 例子 |
|---|---|---|---|
| 115 | 342x928 | 4 | `unit_hero_sakari`、`unit_hero_sakari_blackhat`、`unit_hero_sakari_waiter`、`unit_hero_sakari_zombie` |
| 10 | 288x160 | 4 | `unit_ger_laserUFO`、`unit_ger_laserUFO_plus`、`unit_pet_25Boy`、`unit_pet_ufo` |
| 124 | 396x1084 | 3 | `unit_hero_sakari_boss_normal`、`unit_hero_sakari_boss_super1`、`unit_hero_sakari_boss_super2` |
| 17 | 396x56 | 3 | `unit_machine_bunker`、`unit_machine_bunker_sailor`、`unit_machine_bunker_timewalker` |
| 14 | 280x102 | 3 | `unit_machine_aerobat`、`unit_machine_aerobat_sailor`、`unit_machine_aerobat_timewalker` |
| 9 | 192x64 | 3 | `unit_tinybot`、`unit_tinybot_sailor`、`unit_tinybot_timewalker` |

> ⇒ 换皮（`_christmas`/`_alt`/`_plus`/`_sailor`…）在多数情形下**沿用同一套动作帧布局**（粗签名 23.9% 页；其中 19.2% 页是逐帧 rect+offset 全等）・只换贴图・这是我方皮肤线可照搬的成本模型。

## ⑥ 我方帧表线可消费的规则（纯数字・无对方像素）

1. 图集页尺寸档位＝页宽高分布：p50=480×640、p90=953×1250（明细见 `b5m_page_frames.jsonl`）。
2. 一册动作数 p50=8、一动作帧数 p50=8／p90=14（②③）；动作覆盖清单（词根）见 `b5m_action_stats.json`。
3. 定位方式＝紧框＋逐帧 offset（③・同尺寸仅 2.1%）・ptu 统一 100.0・pivot 见 Sprite.m_Pivot。
4. 帧率是**我方需要自定的自由度**（④对方资产无此字段）・建议按"每动作帧数×位移"标定。

