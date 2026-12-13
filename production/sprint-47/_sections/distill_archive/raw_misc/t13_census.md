# t13_census.md — 我方空面普查（只读 test-1・每项带证据引用与 空/薄/有 三档标签）

状态：普查完毕。纪律：只读 `D:/Create/Game/test-1`；证据全部 file:line 坐实；⛔ 写游戏仓；
标签口径：**空**＝面不存在｜**薄**＝存在但显著弱于对方锚或我方其他面｜**有**＝存在且成体系。
量测数字引自 `t6/t6_pixel_baseline.txt`（118/118 全覆盖，指纹在册）。

## §1 前端面

| # | 面 | 现状事实（证据） | 标签 |
|---|---|---|---|
| 1.1 | 场景组织 | 单场景 `scene/game.tscn` 仅 1 个根节点；全部 UI 代码构建（menu.gd 1124 行／hud.gd 1178 行／upgrade_panel.gd／shrine_panel.gd 皆 `Script.new()+add_child`，game_main.gd:235-238 可见装配法） | 有（既定范式，非缺口） |
| 1.2 | 菜单分层 | menu.gd CanvasLayer layer=200 单场景覆盖层＋show_page 页系统（menu.gd:315）；页＝main／abyss／sigils／unlocks／codex／settings／pause／quit_confirm（menu.gd:65-176,354-374） | 有 |
| 1.3 | 模式选择 | 主菜单页 8 按钮：开始游戏／每日挑战／深渊／印记／解锁／图鉴／设置／退出（menu.gd:160-176）——三模式为并列按钮，无独立模式选择层、无模式插画 | 薄 |
| 1.4 | 选人／角色层 | menu.gd 无 hero／角色选择任何命中；游戏单角色固定，差异化只在武器（weapons.gd:4 基础法器＋DROP_POOL 4） | 空 |
| 1.5 | 图鉴（画册） | 文字型图鉴已成立：codex.cfg 持久化＋menu._build_codex＋CODEX_BOSS_NAMES（data.gd:574）／CODEX_BOONS（data.gd:595）＋boss codex_id（boss.gd:32）；无图像画册（Sprint 24 B codex_boons 在册） | 有（文字型）／图像面＝空 |
| 1.6 | 引导／教学 UI | 全仓无教学 UI；仅「引导加成」meta 数值机制（game_state.gd:1225-1235） | 空 |
| 1.7 | 转场／动画组织 | 无 AnimationPlayer／AnimationTree（全仓 grep 零命中）；动效全走 create_tween 22 处／7 文件（game_main 8・hud 7・bomb 3・其余各 1）；BGM 交叉淡入 tween 1.0s（game_main.gd:6076-6094）；无集中转场参数源 | 薄 |
| 1.8 | 色盲友好 | FLOOR_THEMES mark 符号（◆●▲）与 tint 并列，「颜色不是唯一编码通道」（data.gd:325 注・Sprint 13 E） | 有 |

## §2 后端面

| # | 面 | 现状事实（证据） | 标签 |
|---|---|---|---|
| 2.1 | 存档组织 | 4 个 user:// cfg（meta／codex／sigil／daily）各配 `_smoke_` 隔离变体（game_state.gd META_PATH 等四常量）＋merchant_ledger.cfg 独立账簿（schema1・FIFO24・坏档忽略且不反控机制，merchant_ledger.gd:5-9）＋settings（master／bgm／sfx／shake／compact_hud，game_state.gd:84） | 有 |
| 2.2 | meta 进度 | meta.gd 176 行＋解锁页＋引导加成＋印记（SIGILS data.gd:451）＋MILESTONES 9 成就（data.gd:518-530）＋每日挑战（daily cfg） | 有 |
| 2.3 | 商店／事件 | merchant.gd（按楼层换皮肤 `(floor-1)%3`、柜台起伏）＋merchant_ledger.gd＋shop_stand.gd＋G8 购买确认；圣所抉择 SHRINE_OFFERS（data.gd:551）＋MODIFIERS 池+权重（data.gd:507,515）＋OATH_CONDITIONS（data.gd:605） | 有 |
| 2.4 | 房间生成 | dungeon.gd Isaac 式随机游走 generate(floor_num,rng,count)；最远房＝Boss、死端＝特殊房；ROOM_META 13 房型（start／combat／signature／elite／treasure／shop／boss／answer／secret／super_secret／challenge／cursed／shrine，data.gd:532-546）各带 name／color／bgm／mark；注：加新房型＝表一条＋game_main 生成分支一个（data.gd:530 注） | 有 |
| 2.5 | 楼层与主题 | FLOOR_POOLS 4 层权重池（data.gd:313-324）；FLOOR_THEMES 4→7 循环，各带 rule 环境规则／pool／elite／boss／tint／mark（data.gd:325-334）；ELITE_BY_FLOOR {1:ogre,2:knight,3:minotaur}（data.gd:362）；BOSS_BY_FLOOR {1:boss,2:skeleton_king,3:demon}（data.gd:364） | 有 |
| 2.6 | buff／技能状态机 | player.gd buff 命中 43 处；_tick_buffs 每拍复位 damage_mult（player.gd:2927 注）；buff_mult 1.35／buff_time 2.0／totem buff:true；灾祸独占载体 ling_mult（SPR44 裁-173，player.gd:2291 注）；技能 SKILL_CD 22.0／SKILL_DUR 6.0（player.gd:21-22,414-418）；R106 缓冲动作 [bomb,skill,swap,shoot,melee_heavy]（game_state.gd） | 有 |
| 2.7 | 武器系统 | Weapons DEFS 四把基础法器（zhushan 起始＋DROP_POOL liechi／guanglei／fushe／ml_frostbite，weapons.gd:10）；MELEE_FIELDS 6 必填字段校验分派共用一份（weapons.gd:15）；rng_draws 守恒探针（weapons.gd:7） | 有 |
| 2.8 | 配置单源厚度 | data.gd 单文件 835 行 ~40 const 表（ENEMIES:6／ATTACKS:123／ABYSS_TIERS:728／FLAVOR:619 等全表位已录）；validate.gd 1417 行启动自检（KNOWN_AI 10・KNOWN_ATLAS [slug,enemy2]・KNOWN_ROOM_KINDS 12・STATUS_ICON_KEYS，validate.gd:6-11） | 有（单源纪律成立） |
| 2.9 | 数值组织 | ABYSS_TIERS 10 档线性成长 hp×1.10→2.00／speed×1.05→1.50／dmg×1.07→1.70（data.gd:728-739）；伤害公式内联散写 ≥4 处：`d["dmg"]*damage_mult*bullet_dmg_mult*(2.0 if crit)`（player.gd:1094,1149,1212,1570）——无单一伤害函数收口 | 薄（公式收口面） |
| 2.10 | 唯一判定入口纪律 | TraceRank 痕阶唯一判定入口（trace_rank.gd:3-4「⛔ 在任何第二处重算阶」）；AnswerDirector 答案寄生终幕三段复演（answer_director.gd:3） | 有 |

## §3 内容面

| # | 面 | 现状事实（证据） | 标签 |
|---|---|---|---|
| 3.1 | 怪物多样性 | ENEMIES 66 敌（data.gd:6-312 行计数）；**全部共用 slug 图集按 row 取格**（"atlas": "slug", "row": n），validate KNOWN_ATLAS 仅 [slug,enemy2] 两张——无主题分组前缀、无主题怪群 | 薄 |
| 3.2 | 音频 | 13 文件＝3 BGM（bgm_overworld／outlaw／finale.mp3，assets.gd:43-46）＋10 SFX（sfx_*.wav）；ROOM_META 13 房型→3 轨映射（signature／elite→1，boss／answer→2，余→0，data.gd:532-546）；双播放器交叉淡入（game_main.gd:228-233,6076-6094）；**无 boss start/loop 两段式**（boss 房单轨 bgm2） | 薄（两段式面＝空） |
| 3.3 | 精英／词缀 | ELITE_BY_FLOOR 三层＋AFFIXES（data.gd:368）＋SQUADS（data.gd:383）＋RELIC_SUFFIXES（data.gd:421） | 有 |
| 3.4 | 美术规格基线 | T6 实测 118/118：monsters 25/25 ≤10 色、密度中位 49%；generated 82/83 ≤10 色；BASE 可见 RGB 中位 5／p90 8／max 237（hero128_atlas）；密度中位 37.5%、<25% 16/117；色相族 ≥3 阶中位 0、零族 82/117＝70%（丑因①量化坐实）；semi 4/117（D4 硬边二值维持）；六字段指纹逐件在册（t6_pixel_baseline.txt＋t6_patch_bd4.txt） | 有（基线已立） |

## §4 空面汇总（供 T14 映射取料）

**空（3 项）**：1.4 选人／角色层｜1.6 引导教学 UI｜3.2-boss 两段式音频（start/loop）。
**薄（5 项）**：1.3 模式选择独立层｜1.5 图像画册｜1.7 转场集中组织｜2.9 伤害公式收口｜3.1 怪物主题分组。
**有（14 项）**：其余全部——我方「都很空」假设不成立，实际空面集中在**前端表现层**（选人／教学／画册图像／转场组织）与**音频结构**，后端组织面（存档／meta／房间生成／楼层主题／buff／武器／配置单源）已厚。

## §5 与对方锚对照的一句话结论

对方（战魂铭人）强在前端表现组织（选人三层／画册／lottie 转场／UIPrefab 148）与主题怪群前缀（43 组＋_plus/_max）、音频两段式（boss 76 条）；我方强在后端单源纪律（data.gd 40 表＋validate 自检＋TraceRank 唯一入口）、存档 smoke 隔离、痕阶判定纪律。T14 映射取我方薄/空面 × 对方组织事实。

MANIFEST|件=t13_census.md|普查刻=2026-12-13|模式=只读 test-1|证据=全 file:line 坐实|量测引用=t6_pixel_baseline.txt（066c1686 系）＋t6_patch_bd4.txt|指纹=见 t13_指纹台账