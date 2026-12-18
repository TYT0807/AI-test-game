# SPR50・票面・三动作播放入口（`slug.gd` 触发面）设计票 v1（蒸馏子窗・12-18・T019）

- 票种＝**设计票**（供主理人裁方向）・⛔ 施工依据；🔴 生效条件（⑭ 成对）＝票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。令所指短帧＝「何时播 attack／combo／skill」＋「额度⑲：起窗 1 趟／返工 2 次」＋「可证伪验收」（⛔ 整句转录）。
- 上游在册件＝`production/sprint-50/SPR50_实施单_三动作接线_编程侧_v1.md` §四 那句「播放入口（slug.gd 触发面：何时播 attack/combo/skill）＝设计票另出；本票只落「槽＋门」」・`scripts/assets.gd:282` 同义在册注（§H510）。

## §〇・现读基准（本刀现场・⛔ 从电文或旧快照转录）

- 代码九件：`scripts/slug.gd`＝`0957977b`／52,688 B／1,285 LF・`scripts/assets.gd`＝`ccd34a3a`／41,525 B／849 LF・`scripts/data.gd`＝`ac37e52d`／48,586 B／835 LF・`scripts/game_main.gd`＝`bd14b0ca`／562,338 B／11,258 LF・`scripts/validate.gd`＝`dc8c33a3`／216,401 B／3,866 LF・`scripts/game_state.gd`＝`a31dfc30`／60,956 B／1,452 LF・`scripts/player.gd`＝`163a94d5`／169,999 B／3,314 LF・`scripts/boss.gd`＝`cac2c26b`／33,387 B／941 LF・`scripts/explosion.gd`＝`9248ff72`／717 B／25 LF。
- 素材面现读＝`resources/texture/monsters/` png **99** 枚（单帧基件 21・条带件 78）・三动作件＝`_attack.png` 5／`_combo.png` 5／`_skill.png` 5 枚・家集恒＝beholder,faerie,minotaur,ogre,slime・walk／idle／die 各 18 家・hurt 6 家・remains 3 家。
- ⚠ 一处如实报＝留痕层实施单 `2876d771` §一 所记「png 87 枚」系 **ogre 首件判收时面**（git 只读链现读：84→`6dcbe1d`87→90→93→99）・本刀现读 99 枚・差＝后续四家十二枚三动作条带・**一律以本刀现读为准**・⛔ 两号混引。
- 形制现读＝十五枚条带恒 **8 格・格径恒 64 px・条带恒 512×64**（逐枚现读 png IHDR）・fps 单一出处＝`assets.gd:122` 现读解析＝attack 12.0／combo 16.0／skill 16.0・三件皆 `loop=false`（注册式＝`assets.gd:290`）。
- 十五枚逐件面号现读（⛔ 转录别窗快照）＝ogre＝attack `a91343fe`／combo `2362dd87`／skill `3dd89d18`・minotaur＝attack `1a0f5066`／combo `f269e06f`／skill `09822a51`・slime＝attack `7ec2fce8`／combo `e70d15ab`／skill `5e5507ca`・beholder＝attack `a8de924c`／combo `5b44eaa2`／skill `62dd8385`・faerie＝attack `58c57442`／combo `a7355b5d`／skill `d1f8b834`。
- 🔴 他窗落刀谱系如实报＝`scripts/validate.gd` 由 §H528 在册 `8f91886b`／185,566 B 推至本刀现读 `dc8c33a3`／216,401 B／3,866 LF（＋30,835 B）・`_RES_DECLARED` 现读＝**18**（`validate.gd:2551`）＝编程侧留痕层那笔**已落**（§H528 时现读仍 17）・本票 §六 已据此改写・⛔ 再拿 `8f91886b` 或「17」当现读。
- 盘上「攻击成立」出口现读＝`slug.gd` 内 `player.take_damage_from(` 共 4 处・attack id 四枚＝contact :446／dash :814／parry_strike :516／signature 段传 `attack_id` :929（＝本票绑定表只挂既有出口・⛔ 新造伤害时刻）。

## §一・问题＝三槽已注册而运行期无人读（实证）

- 注册面＝`assets.gd:283` 逐家三槽・`assets.gd:290` 落 fps 与 `loop=false`・无件纪律现读两处＝`assets.gd`:267／:278（hurt 段）与 :280（三动作段在册注「无件＝**不注册该槽**（同 hurt 现例）」・段起 :279）。
- 🔴 在册注原文短帧现读＝「播放入口（slug.gd 触发面）＝另票」（`assets.gd:282`）・同段另帧「既有触发面逐字不读这三槽」（同 :282）——本窗只引无全角逗号短帧・⛔ 整句转录。
- 🔴 缺席实证（本刀现读・全仓 `scripts/*.gd` 逐件计数）＝`play("attack")`／`play("combo")`／`play("skill")` 字面命中＝**0 枚**；同法测 `play("hurt")`／`play("walk")`／`play("idle")`／`play("die")` 命中＝7 枚（slug.gd:die×2・slug.gd:hurt×1・slug.gd:walk×4）＝**探针本身会响・零命中是真缺席不是假绿**；另 `slug.gd` 单件现读三枚字面＝0／0／0 处。
- 唯一带 attack 字面的 `play`＝玩家侧 `game_main.gd:11055`（探针面・经 `player.gd:717` 的朝向映射）・与敌人侧无关。
- ⇒ 今日运行期行为零变化＝事实；本票要答的正是「在哪个既有时刻置位・由谁复位・按什么优先级」。

## §二・答问 1＝五家的「攻击」概念与现行行为（全部现读坐实）

| 家 | `data.gd` 行 | `ai` | 数值要点（本刀从 ENEMIES／AI_OVERRIDES 块现读解析） | 盘上既有「攻击成立」时刻（`slug.gd` 行） |
|---|---|---|---|---|
| ogre | :68 | `chase` | hp 52.0／speed 26.0／dmg 4／armor 0.85／scale 1.5／无 `AI_OVERRIDES` 条目／desc「厚甲近战」 | 接触块 :446（条件 :444・cd 0.7 s 复位 :447／:812） |
| minotaur | :71 | `leap` | hp 44.0／speed 32.0／dmg 3／scale 1.45／`ai_cd` 3.0／`ai_dash` 300.0／`ai_dash_time` 0.30／desc「冲锋撞飞」 | 冲锋状态机 :739（另命中 :1212 系探针自读源码切片・非第二实现）（windup :745／active :773／recovery :784・`_dash_cd` :793）＋冲锋命中 :814（`_hit_cd` 同置 :812） |
| slime | :57 | `chase` | hp 7.0／speed 32.0／dmg 1／scale 0.95／`split`／无 `AI_OVERRIDES` 条目／desc「死亡分裂」 | 接触块 :446（`split` mini 死亡另腿与本票无涉） |
| beholder | :74 | `spitter` | hp 36.0／speed 18.0／dmg 2／scale 1.28／`ai_bullet_speed` 115.0／`ai_burst` 4／`ai_cd` 2.4／`ai_range` 340.0／`ai_spread` 0.22／desc「火力压制」 | 远程爆发 :696（`_shoot_cd` 复位 :695／:705）＋接触块 :446 |
| faerie | :46 | `erratic` | hp 3.5／speed 76.0／dmg 1／scale 0.8／`float`／`ai_sway` 2.6／`ai_sway_amp` 0.6 | 接触块 :446（`_ai_erratic` :678 只改位移不改伤害） |

- ⚠ 落点卫生＝五家家名字面在 `data.gd` 全文件命中 ogre×1・minotaur×3・slime×3・beholder×3・faerie×4 枚・块外那些落在刷怪权重表 `const FLOOR_POOLS`（:313）与 `const FLOOR_POOL_FALLBACK`（:356）——**本表只引 `const ENEMIES`（:6–:118）与 `const AI_OVERRIDES`（:481–:505）块内那一枚**・⛔ 混引。

- 调度入口现读＝`slug.gd:396` 按 `Data.ENEMIES` 的 `ai` 键分派・五家分属四支（`_ai_chase` :652／`_ai_erratic` :678／`_ai_spitter` :683／`_ai_leap` :734）。
- **结论（供裁）**＝五家都有「攻击」概念・但形态只有三类：**接触伤害**（ogre／slime／faerie・同一通用块 :446 对所有非 `jie_shou` 非眩晕单位生效）・**冲锋撞飞**（minotaur・`Data.ATTACKS` 的 dash 三拍段 27＋18＋36）・**远程爆发**（beholder・`_fire_burst`）。
- ⛔ 误认之一＝五家皆非 `signature`（现读 `"signature": true` 命中 7 家＝香灰童・斗债鬼・吞声鬼・灰烬匠・镜童・负袋鬼・蔓傀・键＝xiang_hui／dou_zhai／tun_sheng／hui_jin／jing_tong／fu_dai／man_lei・行 88／92／96／100／105／110／114・其 tex 现读＝imp／knight／plant／shadow／skeleton／wraith／zombie 且**无一有三动作件**＝交集 0 枚・与五家名册交集 0 枚）⇒ 盘上唯一完整的「招式 id＋tell＋recovery＋奇偶换招」生命周期在 `slug.gd:871` 一族（`_signature_cycle` 递增 :872・奇偶判 :874・出口 :929）・本票**只借它的形制**（闩＋计数＋tell token）・不移用其判定面。
- ⛔ 误认之二＝盘上「combo」一词已有二义且**都不在敌人侧**：① `game_state.gd:1415`（`register_kill` :1413・玩家击杀连击・`COMBO_WINDOW` 3.0 s・**进存档**＝`:456` 键集内那一枚）；② `boss.gd:72`（BOSS 格挡连段）。⇒ **敌人侧无连击概念**・combo 条带须新立语义＝待裁项②。

## §三・答问 2＝建议最小可用方案（甲案・只改「播哪个动画」）

- 四条硬约束的满足方式＝**⛔ 新计时体系**（时长全交给 `animation_finished`・见 §四）・**⛔ 新 rng**（奇偶计数确定性）・**⛔ 新存档字段**（三枚运行态闩・照 `_hurt_on` 先例 `slug.gd:69` 注释形制）・**⛔ 改伤害／hitbox／数值**（只在既有分支「命中成立」之后追加置闩一行・判定式逐字不动）。
- 绑定表（家 × 槽 → 既有时刻 → 置闩动作）：
  - **attack** ← 接触命中那一拍（`slug.gd:446` 之后）・覆盖 ogre／slime／faerie・minotaur 与 beholder 的接触块同真但优先级低于其专属时刻（§四）。
  - **combo** ← 同一家第 2／4／6 次「攻击成立」（奇偶交替）・形制先例＝`slug.gd:872` 与 :874（盘上唯一「第 N 次换招」写法）・计数＝运行态 `_act_seq`（⛔ 进存档・⛔ 进残尸 R1–R8 判定面・⛔ 进 E1 指纹串）。
  - **skill** ← 施法／起手那一拍＝beholder `_fire_burst` 那一拍（:696）・minotaur dash windup 那一拍（:745）。
- 算术（全现读推导・⛔ 写死秒数）：`Game.FIXED_DT`＝1／60.0 s（`game_state.gd:22`）⇒ 1 拍＝16.667 ms。attack＝8 格 ÷ 12.0 fps＝0.6667 s＝40.0 拍；combo／skill＝8 ÷ 16.0＝0.5000 s＝30.0 拍；hurt＝4 格 ÷ 12.0 fps＝0.3333 s＝20.0 拍（hurt fps＝格数 × `MONSTER_DIE_CELLS_PER_SECOND`＝3.0・`assets.gd:117` 段在册注「总时长恒 1/3 s・与格数无关」）。
- 腿间余量现算＝接触 cd 0.7 s＝42.0 拍 ＞ attack 40.0 拍（余 2.0 拍）⇒ **同一家两次接触之间动画必已播完**・⛔ 另立去重计时；beholder 爆发间隔 2.4–3.2 s＝144–192 拍 ＞ skill 30 拍；minotaur 两轮之间 `_dash_cd`＝3.0 s＝180 拍 ＞ 单轮 81 拍。
- 🔴 本方案唯一时序不闭合处（如实报）＝minotaur skill：windup 27 拍＝0.450 s ＜ skill 30 拍＝0.500 s ⇒ 绑 windup 起点则**尾 3 拍跨进 active 段**（active 仅 18 拍）；recovery 36 拍兜得住整段。处置＝待裁项①（甲／乙／丙）・⛔ 本窗自定・⛔ 以改 `tell_frames` 或改 fps 收口（那两处俱是正典数值面）。
- ⛔ 方案内出现：新 Area2D／新碰撞层／新伤害字段／新 fps 常量／新格数常量／单帧回落／第二份名册／第二份尺。

## §四・答问 3＝优先级・打断・复位（单一调度点）

- 调度点＝`_sync_locomotion()`（`slug.gd:155`）・唯一调用点 :442（现读枚数＝1・每物理拍一次）・该函数上方在册注现读 :161 短帧「调度只在这函数增一态」（同帧另含「⛔ 新计时体系」「⛔ _process 轮询补帧」＝本票照此不另起轮询）。
- 排序（自上而下・早退式）・完全照 hurt 段现例：① `dead`（:156・`_die()` 内 `sprite.play("die")` :1251／:1267）＞ ② `hurt`（:166・无件即 `has_animation` 假自然跳过）＞ ③ **三动作（新增态插在此・排在 hurt 之后、`target` 计算 :172 之前）** ＞ ④ walk／idle（:172 判据逐字不动＝`velocity.length()` vs `LOCOMOTION_STOP_EPS` :15）。
- 可达性现读＝五家 idle 件俱在（§〇）・故 :159 那条「无 idle 即早退」不挡本批；⚠ 反过来说＝**无 idle 件的家三动作永不播**＝A6 边界态（现读 walk 与 idle 家数相等＝18 家・本批无缺口）。
- 置闩面＝§三 三处各一行；复位面＝**唯一源** `sprite.animation_finished`（先例 `explosion.gd:25`・hurt 段在册注现读 :179 短帧「本引擎 AnimatedSprite2D.animation_finished 是 0 参信号」＋:180 短帧「闩永不复位」・同段 :178 那条「非 hurt 的播完信号一律忽略」＝**新回调须各槽自名匹配才清**（`_on_act_finished()` 内以 `sprite.animation` 现读值比对三槽名・⛔ 新常量名册）・连接一次即常驻（:168 的 `is_connected` 形制）・⛔ 回调内写 sprite 状态・⛔ 另立一份尺。
- 🔴 本票必须钉住的死锁点＝**抢占即清闩**：hurt 在动作播放中途占线 ⇒ 该动作永远等不到自己的「播完」信号 ⇒ 若不清动作闩则该家此后只播 hurt 不播动作。处置＝在 hurt 置闩那一拍（`slug.gd:1182`・条件簇 :1176・形制闸 :1180）同侧清 `_act_on`／`_act_name`・⛔ 连 `_act_seq` 一起清（奇偶账要连得住）。此点由 A5 专测。
- ⛔ SceneTree 计时器／`create_timer`／`Game.safe_delay`（`game_state.gd:998`）承载动画窗——成因与 hurt 同一裁＝hitstop 期间 `entities.process_mode` 被翻成 DISABLED（`game_main.gd:915`・载体函数 :910・其头注现读短帧「计时器承载玩法窗」同 :906 在册）・**动画不推进而计时器照走**＝截尾。⚠ 一处必如实报＝`game_main.gd:911` 现读＝`_smoke` 全程旁路 hitstop（`if _smoke or entities == null: return`）・故**探针里根本不会出现冻结窗**＝A9 的 hitstop 子案在 smoke 面只能记 `判=不适用・_smoke 旁路`・⛔ 记绿・⛔ 据此声称已验。
- 其余早退面（现读）・三动作一律不得绕过＝`Game.playing` 假 :334・`variant == "jie_shou"` :351／:1242（前者在物理分派前早退・后者在 `_die()` 内收尾）・`_stun_t > 0.0` :362・`_sync_locomotion` 首行 `sprite == null or dead` :156（俱在 :396 与 :442 一路之前）。
- 玩家侧先例（只作形制参照・⛔ 挪用其数值）＝`player.gd:877` 的架式窗口＝`maxf(_attack_anim_len(), _interval())`（:878・动画长由图集现读 :851）・「未完不切走」判据＝`_stance_t > 0.0` 或 `animation.begins_with("attack") and is_playing()`（:868）⇒ 敌人侧本票**不取**这套窗口计时（hurt 已裁「⛔ 计时器承载」）・只取「按住这件事本身要计数自证」那条纪律（见 A2／A5）。

## §五・可证伪验收条款（新腿 `[SMOKE-ACT-TRIG]`・只读・独立开关 `SMOKE_ACT_TRIG=1`・⛔ 挂 `SMOKE_ATTACH`・挂载形制照 `game_main.gd:266`）

- A1 槽面＝`[SMOKE-ACT-TRIG] fam=X|attack=格8/fps12.0/loop=否|combo=格8/fps16.0/loop=否|skill=格8/fps16.0/loop=否|判=绿`・期望＝五家 5 行全绿・边界态＝无件家该行 `判=跳过・has_animation=否`（⛔ 记 PASS）。
- A2 接触腿＝构造 ogre・`setup`・喂固定拍至命中条件成立（现读条件簇六枚 `slug.gd:444`–:445＝`not _primed`／`_r106_attack_phase == "idle"`／`_hit_cd <= 0.0`／`dmg > 0`／`dist < 14.0`／`not player.dead`）・期望＝当拍现读 `sprite.animation == "attack"`・且玩家掉血次数＝置闩次数（⛔ 动画改伤害＝两侧计数必须相等）・边界态＝`dmg == 0` 的家该行 `判=不适用`（现读零伤害出口一枚＝`slug.gd:516`）。
- A3 奇偶腿＝同一家连续 4 次攻击成立・期望＝槽序列＝attack・combo・attack・combo・`_act_seq` 现读 1→4・同 `SMOKE_SEED` 双跑逐字等值（⛔ rng）。
- A4 复位腿＝置闩后喂到 `animation_finished`・期望＝`_act_on=否` 且 `sprite.animation` 落 walk 或 idle（按 `velocity.length()` 现读）・该信号连接数现读＝1（⛔ 重复连接）。
- A5 抢占腿＝动作播放中调 `take_damage`（非致死）・期望＝当拍 `sprite.animation == "hurt"`・hurt 播完回轨・**下一次接触仍能播动作**（专防 §四 那条死锁）・`_act_seq` 不回零。
- A6 负例腿＝取 knight（hurt 有件・三动作无件・现读 §〇）・期望＝三动作分支不进・日志 `has_animation=否・判=跳过`・walk／idle 行为与基线逐字同。
- A7 die 优先＝动作播放中致死・期望＝`play("die")` 后 ⛔ 再出现任何三动作行・`dead` 为真时调度首行即退。
- A8 确定性／存档面＝同 `SMOKE_SEED` 双跑日志逐字等值・E1 指纹不漂（口径依实施单 `2876d771` §三）・`Game.to_dict()` 键集与基线逐字同（现读 18 枚）・`_act_on`／`_act_name`／`_act_seq` 俱不在键集内。
- A9 边界态腿＝stun／`jie_shou`／`Game.playing` 假／hitstop 冻结窗・期望＝各行 `判=不适用`＋原因字面・⛔ 拿未执行当通过。⚠ 其中 hitstop 子案按 §四 现读＝`_smoke` 旁路（`game_main.gd:911`）⇒ 该行只能记 `判=不适用・_smoke 旁路`・⛔ 记绿・⛔ 声称已验。
- done 行形制＝`[SMOKE-ACT-TRIG] done checked=N declared=N failed=0`・⛔ `checked != declared`・⛔ 未执行记绿。

## §六・改点文件／函数清单（施工面・候电令）

- `scripts/slug.gd`＝**唯一运行期改点**（现面 `0957977b`）：新增运行态三枚 `_act_on: bool`／`_act_name: String`／`_act_seq: int`（⛔ 进存档・⛔ 进残尸判定面・注释形制照 :69）；改 `_sync_locomotion`（:155・只加一态）・新增 `_on_act_finished()`（0 参・照 :182 形制）・置闩三处（:446／:745／:696）・hurt 侧清闩一处（:1182 同侧）・复位面四处（setup 头 :203・借命重绑 :222・签名重绑 :263・setup 尾重绑 :286・与 `_hurt_on` 同侧加）。
- `scripts/validate.gd`＝新增只读腿 `act_trigger_probe()`＋开关 `SMOKE_ACT_TRIG`（本刀现读面 `dc8c33a3`／216,401 B／3,866 LF）・在册计数现读＝`_RES_DECLARED` **18**（`validate.gd:2551`）＝§H528 所裁「17→18」那笔**已落**（§H528 当轮现读仍 17）・本票新腿计数**另立一名**（`_ACT_DECLARED` 一类）・⛔ 与留痕层计数混用・⛔ 本窗自定数值（多少枚在册＝候主理人裁）。
- `scripts/game_main.gd`＝探针挂载两行（照 :266 形制・⛔ 动其它段）。
- ⛔ 动 `scripts/assets.gd`（`ccd34a3a` 冻结面）・⛔ 动 `scripts/data.gd`（`ac37e52d`）・⛔ `resources/`・⛔ metrics／jsonl・⛔ 冻结表／git。

## §七・禁止事项

1. ⛔ 新 rng 消费・⛔ SceneTree 计时器／`create_timer`／`Game.safe_delay` 承载动画窗（hitstop 截尾・hurt 同裁）。
2. ⛔ 新存档字段（`to_dict` 键集恒 18 枚）・⛔ 进残尸 R1–R8 判定面・⛔ 进 E1 指纹串。
3. ⛔ 改伤害／hitbox／`_hit_cd`（0.7 s）・`ai_cd`（beholder 2.4／minotaur 3.0）・`Data.ATTACKS` 任何 `*_frames`・⛔ 以改数值收 §三 那条时序缺口。
4. ⛔ 单帧回落・⛔ 写死格数／fps・⛔ 第二份名册・⛔ 两份尺（动画名只以 `sprite.animation` 现读为准）。
5. ⛔ 覆盖 die・⛔ 让三动作盖 hurt・⛔ 在 `_sync_locomotion` 之外另起第二个调度点・⛔ 在 `_process` 轮询补帧。
6. ⛔ 动 `assets.gd`／`data.gd`／`resources/`・⛔ 自刷 `SPR21-FROZEN.md5`・⛔ git commit／push・⛔ 挪用 `signature` 七家判定面（其 tex 无三动作件）。
7. ⛔ 铺枪（发枪权在主理人）・⛔ 本窗自宣通过（新规②）・⛔ 合票。

## §八・待裁项（单列・⛔ 任何窗自取一案实现）

1. **minotaur skill 绑点**＝甲＝windup 起点（:745）・接受尾 3 拍跨 active；乙＝active 起点（:773）・动画尾落进 recovery 头 12 拍；丙＝本批 minotaur 不播 skill（只 attack／combo）。
2. **combo 语义来源**＝甲＝敌体奇偶计数（推荐・⛔ 新计时・照 :874 先例）；乙＝引 `Game.combo`（`game_state.gd:1415`・玩家击杀连击・进存档）＝把全局玩家态映到单体动画・Slug 单测不可复现；丙＝本批不播 combo・留待名册扩编票 `b06bb6c6`。
3. **beholder 是否也走奇偶**＝甲＝远程爆发同样奇偶（第 2 次播 combo）；乙＝远程只播 skill・combo 归接触腿（beholder 接触块现读亦真・dmg 2）。
4. **运行期开关**＝甲＝无开关（照 hurt 段直接生效・回归面靠 E1 指纹＋churn 对照）；乙＝加运行期开关默认关（命名候主理人裁・⛔ 本窗自定・⛔ 与 `SMOKE_*` 探针族混用）。
5. **射程**＝五家之外是否扩（knight 有 hurt 无三动作件・扩须先补素材・⛔ 本票内含素材义务）。
6. **显示尺度**＝三动作件格径恒 64 px＝与 walk 同（现读 §〇）・⛔ 另立尺度常量；64 格代补偿仍由 `monster_display_scale`（`assets.gd:214`）现读承担・本票不改。

## §九・本窗自证与卫生

- 🔴 返工 1／2＝本票首落面 `7889eab1` 已逐字节备份至 `_tools/spr47_distill/s49_quality/_t019_ticket_face_7889eab1.md`・返工成因＝首刀缺条目界・`data.gd` 段窗越界吃邻家键（本刀现读比对纠出 3 处＝minotaur ai_cd：旧 5.0→今 3.0・beholder ai_cd：旧 2.8→今 2.4・faerie drain：旧 有→今 无）・本件按 ENEMIES／AI_OVERRIDES 条目界重算（现读 beholder `ai_cd` 2.4／minotaur `ai_cd` 3.0）另修 §一 行号双冒号与 §〇 反斜杠转义。
- 本刀＝`_tools/spr47_distill/s49_quality/an_s530_action_trigger_ticket.py`・log＝`logs_s530_action_trigger_ticket.txt`・预览＝`_tools/spr47_distill/s49_quality/_t019_preview/`（五张・每张＝该家 attack＋combo＋skill 拼接・2× 最近邻）。
- 目视判图（判图必先目视）・逐张现读所记＝ogre：attack 挥拳／combo 低身连打／skill 双臂砸地溅尘；minotaur：attack 侧身挥砍带紫刃光／combo 突刺／skill 低头冲撞带地面拖痕（＝待裁项①把 skill 绑冲锋的成因）；slime：attack 弹起扑击／combo 挤压变形／skill 弹跳分裂带碎屑；beholder：attack 棘壳收缩前摇／combo 刃光连发／skill 大眼张开带粉环；faerie：attack 振翅喷粉／combo 红带挥击／skill 俯冲拖带。
- 写前内存闸＝票面渲染点 80 道（其后另跑卫生闸・负测 4 发各开火＝假 fps／假家集／挪调度锚／删 ENEMIES 行）・闸合计与红项数以本刀 log 现读为准・锚 103 条逐件现读（⛔ 认死行号・以句子为准）・数值全由 `data.gd` **条目界**现读解析（⛔ 越界串值・⛔ 两份尺）・全仓 `play` 字面零命中带非零对照＝7 枚（只数非注释行）。
- 本轮本窗写入＝本票（新建）＋自件（刀／log／预览五张）・⛔ 动 `scripts/*.gd`（本刀全程只读）・⛔ 动 `resources/`／metrics／jsonl／冻结表／git・⛔ 铺枪・⛔ 合票。
- ⛔ 本窗自宣通过无效・判收权在主理人（新规②）・本件＝设计票草稿（⛔ 未获电令不得动工）・新面号以主窗现读为准。
