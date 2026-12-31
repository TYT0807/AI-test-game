# AI 试手游戏

一个用 **Godot 4.7.2 / GDScript** 做的俯视角肉鸽地牢射击原型（改编自《六道卷》・自有），由 AI 协作开发，用来试手玩法系统设计与工程流程。世界观调性、六道框架、母题（代价守恒）与部分命名（残响 / 异常等）取自《六道卷》；主标题《见痕》、层名「往生脉」、「皆代价」、「游魂聚合体」等为本作原创命名，非小说正典用词（S54 正典贴合审计・裁定 K1/K3）。

## 项目概况

- 引擎：Godot 4.7.2，单场景 `scene/game.tscn`，GDScript，**39 个脚本**
- 战斗与构筑：12 种房型（含答案房与抉择圣所・房种白名单 `KNOWN_ROOM_KINDS` 现读 `scripts/validate.gd:7`）、9 枚地窖印记、7 种敌人编队、8 条反应词缀、4 件主动遗物、8 种楼层主题、3 位主题 Boss
- 局内变数：灾祸层、挑战因子、每日挑战、图鉴发现度被动
- 信息层：层签（主题 + 灾祸 + 本层房型概况 + 主题手记）、地窖低语、上局誓约回顾、圣所熟客手记
- 长线目标：通关后解锁**深渊难度档**（逐档解锁，t1..t10）
- 详细玩法见 [玩法说明.md](玩法说明.md)
- 各批规划、交付与核验文档见 `production/sprint-10` ～ `production/sprint-52`；主理人核验报告在 `production/` 根目录

## 当前状态

**Sprint 32–40 已收官（S40 文档面同步批：主理人独立核验 R18 PASS，S40 首次 RUN-GREEN 复现成立）。** 共 39 个 GDScript 脚本；冻结快照 `production/sprint-21/SPR21-FROZEN.md5` **39/39** 校验通过（S44 收官重取 `420d5140`・**S43 收官重取 `3ce6d326`／2 084 B／LF 39・2026-12-08 10:46 现读**）。**12-05 现读**：主角三图 `shardbearer{,_middle,_old}.png` 与矿工 `W8.png` 已按作者令全删，主角上屏＝`scripts/assets.gd` 的 `hero_frames()` 代码自绘 32×32 骨白占位方块（借命三阶段字段与机制保留）；新主角上屏尺寸已裁 **128×128**，正本＝`production/sprint-44/hero/liudao_player_concept_flare.png`（md5 `0786adec…`），重画从这张出发、⛔ 不再生成新图。
**S45–S47 批已收官（12-13：hero128 接线 v5・goblin/imp 条带换版・器选页配装面；批末门控 validate/[ERR]/ok=false/E1 全合，C1 47 枚・C2 891 枚・C3 1 枚三 commit 入库，push 快进 `c7ec34b..5213b9f`）。** 冻结表由主理人收官重取 → `7b3403c0`／2084 B／LF 39（改 9 行・未变 30 行・盘面口径・预刷备份 `_tools/spr47_closeout/backup/`）。
**S48 批已收官（12-17・小怪重做：AI 线波 A/波 B 正典 42 件＋进仓批1 ogre/minotaur・批2 beholder/slime/faerie＝knight 试点外五家 22 枚素材入 `resources/`・png 61→78・边车同面；两类门语义撞正典由主理人裁定随动＝R7 按档分式（§H417・链式 launcher 保 run() 不-await 声明）与 G2 消解型豁免＋反向在盘门（§H421・rot 闸封名册腐烂）；收官门双腿（SMOKE_SEED=12345・9000 尺）`[ERR]=0・problems=0・R2 17/17・DIE/GSHADOW 18/18・GREY2 9/9・ATTACH png=78・E1 指纹 f8f948ff 两侧与参考恒等`；churn 断言面全落白名单归因）。** 冻结表由主理人收官重取 → `131d06e4`／2084 B／LF 39・复验 39/39（本批漂 4 枚＝assets/game_main/slug/validate・预刷备份 `_tools/s48_promote/tmp/SPR48CLOSE_FROZEN_7b3403c0.bak`）；批3（knight 进表 19 家・§H424）后二重取 → `4a9fab01`／2084 B／LF 39・39/39（漂 1 枚＝validate・备份 `SPR48B3_pre_FROZEN_131d06e4.bak`）。
**S49 批已收官（12-17・受击接线与重拉全套进仓：hurt 槽接线（SMOKE-HURT 臂・idle 切格修正・§H446 DUP 回环邻接仅 loop 带）＋重拉全套 20 枚进仓（5 家 × hurt 4格／idle・walk・die 8格・v7 至 77 槽）＋knight hurt 进仓（png 84）；两腿 [ERR]=0・SMOKE-HURT 45/45・ATTACH 11/11・R2 18/18・GSHADOW 19/19・GREY2 9/9・E1 指纹 f8f948ff 不漂（probe 腿 DIE 一枚红定性为升级面板 paused 时序 flake・同 env 复跑 failed=0））。** 冻结表由主理人收官五取 → `1c7e5fcd`／2084 B／LF 39・39/39（漂 2 枚＝assets/validate・备份 `_tools/s48_promote/tmp/SPR49B3_pre_FROZEN_1fb96337.bak`）。
**S50 批已收官（12-18/19・静态大画幅＋三动作＋Boss 场地破坏＋留痕机检＋播放入口：①背景 P0 八件进仓（floor_* 8 枚 1536×1024）＋接线（地板 α 0.55・墙 modulate・懒载 LRU 2）②三动作 ogre 首件 3 枚＋接线（assets 三槽通用・MONSTER_ACTION_FPS attack 12／combo 16／skill 16・validate 后缀分类）③Boss 场地破坏 6 件（3 Boss×2 阈值・ARENA_BREAKS・set_cell VOID）＋竞技场几何甲案与 SMOKE_ARENA 拆钩④行尾归一（game_main／weapons CRLF→LF・E1 不漂）⑤留痕层档位定义＋机检腿（validate SMOKE_RESIDUE_TIER・T1–T10・_RES_DECLARED 18）⑥AI 线五家三动作 15 枚 prompt＋重锚修链双阈验收＋十五枚条带进仓（png 87→99・五家×3）⑦三动作播放入口（slug.gd 三闩 _act_on／_act_name／_act_seq・奇偶 combo・SMOKE_ACT_TRIG A1–A9・_ACT_DECLARED 28）；回归 E1 a67ff557 不漂・ACT 28/28・x1 交叉臂 PASS・ATTACH png=99）。** 冻结表由主理人收官十二取 → `2efedcb4`／2084 B／LF 39・39/39（尾面 slug `fe97e07c`／validate `aa9c00ab`／game_main `8d528c5a`；备份 `_tools/spr48_scene/pre_十二取_SPR21-FROZEN_bf2feca8.md5`）。
**S51 批已收官（12-19・修补＋联动批：①SMOKE-DIE 窗只吃非暂停量（案甲・暂停累计只读字段）②beholder 三件替换进仓（idle 47345bd1／die ee230f94／walk run8-v3 7615d182）③多重集承替尺 leg_line_cmp（E1/FAMDELTA 断言面）④ogre_skill 粉染修替换（dcf52c33）⑤C1 破坏产物代价（game_main 5bb7cc96：_break_haz＋_tick_break_hazard＋SMOKE_BREAK_USE SC1–SC7）⑥C3 三动作实机校（ACT 28/28・余量①实测成立・余量②未受核）⑦C5-3 板键集漂移账⑧C2 圣所×灾祸段3钩一（_break_cal＋pre 随 frenzy・SMOKE_CAL_BREAK CB0–CB7）⑨C4 终态表（新画幅＝6 家终态）；回归 E1 a67ff557 不漂・ATTACH png=99・ACT 28/28・BREAK-USE 7/7・CAL-BREAK 7/7）。** 冻结表由主理人收官十五取 → `ae378b48`／2084 B／LF 39・39/39（尾面 slug `fe97e07c`／validate `6665141c`／game_main `5bb7cc96`）。
**S52 批已收官（12-19・道具线收口：地层锚根因改刀×10（底行 61／左缘 6）＋新锚 D10／目视评估（D10 构造性平・乙观感可接受・不单件采用以免混锚）＋中性槽换槽评估（只 faerie 有肉→换槽致族色守恒红→撤件）＋beholder/hurt 换板不办（地板预演 0 px）＋S52 末健康回归全绿；生产面零变动・冻结表 `ae378b48` 39/39 不变）**
**S53 批已收官（12-19・收尾优化批：①XICON 图标缺口补齐（9 枚 icon_*.png 新增＋assets.gd GEN_NAMES +9 → `[S47-XICON-FALLBACK]` WARNING 22→0・WARNING 0）②C3 余量② minotaur 臂 A10 实测（validate 00bfbcfd：_ACT_DECLARED 31・windup 27==tell 27・跨界 ts=1.0 尾 +2.00＝跨／ts=2.0 −13.00＝不跨）③beholder_walk 量化（10 色）④路甲同家一套 15 枚新锚平移重拉进仓（5 家 walk/idle/die・四闸 15/15・D10 恒等・签名 +0）；ENVBASE E1 a67ff557 不漂・ATTACH png=99・冻结表十七取 `c0b0aa1d` 39/39）。**
**S54 批已收官（12-19/20・碰撞框与世界尺度对齐＋正典贴合审计：①T035 slug.gd 5e7e1c69（Z1 甲 拆 scale：self＝cfg／sprite＝32/cell → 世界 r＝9.0×cfg・屏上逐像素不变）＋接触门 `dist < 9.0×cfg+7.0`（boss 22.0 不动）＋validate b4ab12b3 新段 `[SMOKE-HITCIRCLE]` 6/6（37 家比值 {0.5625}・隔空 0・门幅 [12.40,28.60]）＋⑯R11／⑰R12 随动；②ACT 腿补测（31/31・digest 90a45362）＋G9 通规（引擎退出账只报不判）；③正典贴合审计（00a515d5：「没全部贴合」＝见痕／往生脉／皆代价／游魂聚合体为本作原创命名）＋六裁 K1–K6＋README:3 改口径；ENVBASE E1 a67ff557 不漂・ATTACH png=99・DIE 19/19・冻结表十八取 `d55c99ce` 39/39）。**
**S55 批已收官（12-20・Boss 三相成章：三只 Boss 各一套三阶段剧本——data.gd +258 纯新增（22 顶层招式＋6 combo 段・PYRO/THIRD grammar・BOSS_PHASE_GRAMMARS・warden 只增 phase_name/reinforce）；boss.gd aba63c14 拆 `codex_id=="prism_warden"` 分岔闸→class/grammar 驱动（统一 SHIFT 54 拍・跨相钳制・露核・增援吃阶段 `_reinforced`・弹幕色取相位 tint・core 基值回写）；game_state 新信号 `boss_phase_changed`；hud 血条名／相位标签／66・33 刻线／转段播报＋Boss 房与击溃横幅按实际 Boss 名；validate d492e1b7 新段 `[SMOKE-BOSSGRAM]` 18/18（_BG_DECLARED 18）＋ATTACK_IDS +22／零伤 +1／可选字段 theme_pulse／K3 借一刀表补两行（p2_scald_arc・t2_abyss_arc＋pose 扩两枚）；美术 Boss 核心两枚定稿（boss_pyro_core 73d65497・boss_third_core 65ffc8cd）＋T041 进仓（assets.gd a74037b5 GEN_NAMES +2・boss.gd a31c062c CORE_TEXTURES 按 codex_id 选 core・--import rc=0・generated png 92→94）；回归 E1 a67ff557 不漂・problems=0・^[ERR]=0・ATTACH png=99・DIE 19/19・HITCIRCLE 6/6・冻结表二十取 `1b717ee1` 39/39）。**
**S56 批已收官（12-20・Boss 碎片分套＋ally 解绑：boss_pyro_shard 88cf2ff9／boss_third_shard 6139712a 进仓（美术窗出图定稿）＋ally_shard b7d94b5e（＝boss_prism_shard 字节拷贝＋存量豁免・裁 S3）→ assets.gd a2f572a4 GEN_NAMES +3（88→91）＋boss.gd ec45fef6 SHARD_TEXTURES[codex_id]＋ally.gd 3a26f12a 改取 ally_shard；generated png 94→97；ENVBASE E1 a67ff557 不漂・problems=0・^[ERR]=0・ATTACH png=99・DIE 19/19・HITCIRCLE 6/6・BOSSGRAM 18/18・冻结表二十一取 `bc153cf8` 39/39）。**
**S57 批已收官（12-20・清账小票与腿件模板：① G 通规模板实物 `_tools/_template/leg_common.sh`（451 行・24 原语・self-test 11 项＋负控 4 红）＋README；② game_main.gd b8768dc0 spawned 日志门改读 `display_world_scale()`（scale-gated 族 6→0）；③ ally.gd 7a18f03d 接触门=7.0＋目标世界受击半径（slug 族・否则回退 14.0）；④ 池清账表 e15b9585（四态 16 项）；ENVBASE E1 a67ff557 不漂・problems=0・^[ERR]=0・done 11 段全绿・冻结表二十二取 `771381b7` 39/39）。**
**S58 批已收官（12-20・清尾四票：① 票4 headless 物理拍预算 `SMOKE_TICK_BUDGET`＋`[SMOKE-BUDGET]` 收据（game_main 4bf7e4cb）② 票1 walk 槽入 D10 ROW（fill v3 12713e71×8／check v2_2 0ce2f4d0×14・阈 A＋JUDGE_SET 空集・knight 重复格只报项）③ 票2 Boss death_shard 分套（boss_pyro_death_shard 38a458b5／boss_third_death_shard bf8be177 进仓・assets.gd 7b4a2c42 GEN_NAMES +2・boss.gd 36ea9606 DEATH_TEXTURES）④ 票3 色数直方探针 colorhist_probe 2ff1bc40＋报表 deae7c69（丙 只报）；ENVBASE E1 a67ff557 不漂・problems=0・^[ERR]=0・done 11 段全绿・冻结表二十四取 `c7599631` 39/39）。**
**S59 批已收官（12-20・小批两票：① T058 跨趟 rng 状态漂调研（`c3acc038`）＝`[SMOKE-HITCIRCLE] FOOTPRINT rng=` 为播种前快照（validate 调于 game_main.gd:281 早于 :356 播种）⇒ 六趟互异非缺陷・⛔ 当跨趟判据 ② T059 validate.gd `54b7c5cd`（+1/−1 恰 1 行）FOOTPRINT 行插 `pre_seed=1（播种前快照…）` 标注・门与取数点未动；ENVBASE E1 a67ff557 不漂・problems=0・^[ERR]=0・done 11 段全绿・冻结表二十五取 `658848d2` 39/39）。**
**S60 批已收官（12-20・三块零显示串补词（作者判断栏：全补词）：data.gd d082a8c9 `name` +58（ABYSS_TIERS 十档 探渊…渊底／CODEX_BOONS 四档 识敌・拾遗・历境・破关／ATTACKS 顶层 44 招名）＋validate.gd 64429c37 新门 `_check_display_names`（三块 name 非空）＋ATTACK_OPTIONAL_FIELDS 尾加 name＋hud.gd 970c2896 深渊档标签 `深渊 tN・名`；ENVBASE E1 a67ff557 不漂・problems=0・^[ERR]=0・done 11 段全绿・冻结表二十六取 `55089fae` 39/39）。**
**S61 批已收官（12-21・Boss 三相实机腿（三趟未达→Ⅲ 档收口：SMOKE 火力 50 帧打死 Boss ⇒ 相门不触发；余额＝痕阶正典 zhushan 俗×乙⇒0 伤害 实测证实）＋T065 冻结面缺陷修 `boss.gd 02348e26`（`:640` `has_meta` 守卫・引擎 ERROR 8→0）＋D5 补量／R4 同口径（64 代射程外・只报）；冻结表二十七取 `d68418b5` 39/39）。**
**S62 批已收官（12-21・桩/质量收尾：① 票1 引擎族闸 v2 `leg_common_v2.sh`（`a551cc9d`・ST-O・lg_lf/lg_lines・引擎族白名单）＋「新腿用 v2＋`lg_engine_chk` 硬门」＋`^SCRIPT ERROR` 病例入正典账 ② 票2 Q4 纹样定义提案（`211174f0`）＝三候选未过构念效度→维持暂缓；票3 S60 补词接 UI 挪 S63；冻结表仍二十七取 `d68418b5`）。**
**S63 批已收官（12-21・S60 补词接 UI：menu.gd 897caa0b（+34）——① 图鉴增益行「已得增益 · 识敌／拾遗／历境／破关」② 器选页 info 串尾接 32/44 招名（走 BOSS_WEAPON×BOSS_PHASE_GRAMMARS）；12 枚通用招名留白；模板 README 039ba9ee 第一步示例换 v2；ENVBASE E1 a67ff557 不漂・problems=0・done 11 段全绿・冻结表二十八取 `81c7115f` 39/39）。**
**S64 批已收官（12-22・收尾四票：① T073 小件并票（max_hp 印面修 harness／三枚裸 get 照记不动）② T074 Boss 立绘 3 张（生图中转站 gpt-image-2・out_boss_portraits/・仅概念层）③ Q4 校准集试量＝零重叠 0/29→收「暂缓（已尽力）」④ 票4 留痕层落仓已 S48 落地→作废；冻结表仍二十八取 `81c7115f`）。**
**S65 批已收官（12-22・小修三票：① T077 validate.gd `1dd9a558` `:5182` 同形 `get_meta("source_node",null)` 第二处（`has_meta` 守卫・+1/−1）② T078 R5 房型漂根因现读 ③ T079 validate.gd `2fe45872` R5 口径 ①＋③ 修（去 `enter` 过滤／回房后按本房记录位对／复读 `dungeon.current` 自证・+4/−4）；ENVBASE E1 a67ff557 不漂・done 11 段全绿・冻结表三十取 `0fa43299` 39/39）。**
**S66 批已收官（12-22・通用招名 linkage 只读提案（`7842a33c`）：12 枚在 class 轴有归属／ENEMIES signature 7 行有 attack 字段 ⇒ 裁「皆不做」12 枚照旧留白；冻结表仍三十取 `0fa43299`）。**
**S68 批已收官（12-22・标题图进仓接主菜单：`resources/texture/bg/title_main.png` 50c5a620（bg png 8→9）＋menu.gd f77cf4c4（+24 主菜单背景层・字面 load・COVERED・art 在 `_center` 之下・缺件守卫）；ENVBASE E1 a67ff557 不漂・done 11 段全绿・冻结表三十一取 `c81bef4d` 39/39）。**
**S97–S98 批已收官（12-24・① 防反反馈链：parry 成功 hitstop＋shake＋专属音 parry_ok＋闪白第四拍（player 80c90eeb）② 音频补齐 3 键（parry_ok／boss_die／upgrade_pick・音频 22 键 sfx_missing_hits=0・assets 95f77c18）③ 真窗实拍 38 帧（SPR95）④ `leg_common_v2` 模板保护洞修 ffdc99fc；game_main 812fad31・boss cb7309cd・upgrade_panel 4170b91e；冻结表五十一取 `9945cc2d` 39/39）。**
**主理人自试玩核验已落档（12-31・非 SMOKE 真窗 1.0× 正常血量伤害两趟：155s autopilot 真打＋35s 合成真键鼠至阵亡，沙箱存档真存档哈希零变；报告 `production/sprint-52/SPR105_主理人自试玩核验_真局手感场景怪物与UI缺陷清单_v1.md`：坐实启动自检残留假「巨岩虫之王」血条、朱砂笔俗族连炸弹对 Boss 恒 0 散成烟、敌我子弹同贴图无 tint 且框大于碰撞体、2/3 层 Boss 名错叫虫王、暂停 `Game.time` 虚走、浅层新怪曝光低与地砖透水墨叠层等；全部列 S105 打磨候选池候作者点单，未改代码/未刷冻结表）。**
**S103/S104 批已收官（12-31・打磨续：S103 怪物四线台账 PASS＋五裁；S104 七形象重画——skeleton_king/demon/dragon/knight/zombie/vampire/shadow 走生图中转站 gpt-image-2＋在册 PerfectPixel 链出概念与 64×64 新基帧（⛔ Qoder ImageGen），knight 换板去蓝圆筒、shadow 骨白眼缝、die 侧倒横躺；扩散上游晚间断流后改 0 枪刚体派生，票2b 分段判收＋票2c 五档终版＋vampire_hurt 单件微修全过；票3 落盘 43 件（21 覆盖＋22 新增，monsters png 99→121，只更 knight_remains，combo/skill 不落安全回落），5 档 idle/walk/attack/hurt/die，屏高 128×scale 不变；主窗复跑 ENVBASE E1 `a67ff557`/problems=0/done=11 绿＋5 张真窗实拍目视过；追认 `validate.gd`（`156edd76`）G2 残尸门适配＋刷冻结表六十二取 `a88f882a` 39/39＋素材账同步 121 行）。**
**S102 批（12-31・作者批注「背景不融洽／场景外黑块已修但仍不满意＋几个怪物形象也不过关」：① 场景融洽 round2：Q2 bg 8 枚色相轮转（两两 min 12.57°）＋Q3 `FLOOR_TINTS[3]`→`Color(1.04,1.04,1.06)`（game_main 0f4596f2）＋Q4 墙格 (3,2) 错缝砖纹（瓦片 037d8230）；Q1 按风险条款回滚照准 ② 怪物形象审查 10 条不过关（knight/skeleton_king/游魂 boss/dragon/demon/faerie/plant/zombie/vampire/shadow）＋Q3 调色：23 枚怪物 png 降饱和（slime hiSat 95.3→13.4%／plant→0%／wraith→0.3%／knight 蓝→0%／demon→6.7%・hiSat>20% 家族 5→0）③ 重画票 Q1/Q2/Q4 立项候出图；冻结表六十一取 `da281446` 39/39）。**
**S101 批已收官（12-30~31・作者批注「先别完成更多功能，打磨手感/画风/背景融洽度；场景外是黑块；不要一起同质」→ 票1 场外黑块修（`_pcam` 限位 game_main 37e3d49b）→ 票2/票3 票面（场景融洽度审查：8 不融洽点＋5 提案＋不同质区间／手感专项复核：A9/B7/C5）→ 票4 场景 P1 权重 `[5,2,2,1,1]`（assets c29b519c）＋P2 墙 `tint.darkened(0.3)`（×0.7・Δ≈41）→ 票5 C2 震屏/击退名册（game_state 15020507・player ea395f0a・boss f885646b・slug 82dca3fe・weapons 9cefd69c）＋C4 `[SMOKE-TIME-BASE]` 电文＋追加腿 `camera.offset` 按界余量夹（game_main 0c0382b2）；冻结表六十取 `d4764a75` 39/39）。**
**S100 批已收官（12-27・判断栏选「真窗验收＋评分复核」：票1 真窗实拍（bg 新采样＋0.4s 淡出中间态 PASS；hurt 画面被挥击窗吞＝真伤）→ 票2 受击／冲刺抢占挥击窗（player ce06a42c：优先级 die＞dash＞hurt＞attack＋swing= 自证＋STANCE 合法打断；腿二撤换）→ 票3 真窗画面证（事件驱动抓帧；game_main 1c6a8da3 纯增 109；12 张实拍 8 张姿势正身）→ 票4 确定性小票（prop 尖刺冷却搬物理拍 3d7852fe；game_main a27a5135 钩子 env 缓存＋smoke 逐拍节拍）＋票面 综合评价复核（加权 C+ 上沿・可通性 D 未动）；冻结表五十八取 `741ea153` 39/39）。**
**S99 批已收官（12-25・作者两问「背景突兀＋主角动作帧少＋立绘缺腿」：① 票1／1b 背景交叉淡出 0.4s＋稳态 0.78＋bg 层 LINEAR_WITH_MIPMAPS＋8 枚 floor_*.import mipmap（game_main f958f22c）② 票2 主角缺腿核查＝两腿在・右后腿被袍摆遮（采 A 不动）③ 票3–6 动作帧扩编案 A 6×8：hero128 图集 v3（2d96e35f・768×1024・idle 4／walk×3 6@18／hurt 4@12／dash 4@16）进 resources＋assets 30 槽（c22a45c3）＋game_main 探针口径（387ec15d）＋player.gd hurt／dash 播放（8a93d525）④ 票4 腿件卫生：leg_common_v2 c91e3ea4（沙箱清档＋appdata 面账＋astral 锚 sweep）⑤ 票5 ENVBASE 甲闸 SMOKE_TICK_BUDGET=1500 推在册（5 腿）＋9 枚 WANT_V2→c91e3ea4；冻结表五十五取 `439b9735` 39/39）。**
**S96 批（12-24・三票：① 音频扩容——9 个别名键各造独立 wav（assets 27872291，sfx_missing_hits=0）② AP 策略层（boss 优先＋零蓝期行为，player df59eb02；仍停 f1）③ 口径小票（房型统一 12 类；README dcb0cd5b／玩法说明 f41e4049）；game_main 60b1434e；冻结表四十九取 `1e59cb1e` 39/39）。**
**S88–S91 批（12-24・文档与测试面清账：SPR88 票1 玩法说明现盘同步票面（3942cd4a）→ S89 票1 apply（玩法说明 507ac2c7・两腿钉改）＋票2 ogre_hold 母本修（f99975f7）→ S90 三枚改钉（leg_t88_debt f2b01862／t045 8c1297a1／t046 95893f84）→ S91 debt 腿叙述段更正＋抽件面活钉（aa66e422）；S88 票2 清账小票（hud SKILL_CD 门／硬牙⑤域闸／ogre_hold 机检）。冻结表仍四十八取 7c6572a2 39/39）。**
**S87 批（12-23・票1 zhushan dmg 1.0→1.5（weapons 27a57588）＋散文刷 → 复测 r5 死 boss 房 kills=21／r6 死精英 kills=14 仍停 f1；定位：20 趟 boss 本体血量未动＝墙在进 boss 房的交换；冻结表四十八取 `7c6572a2` 39/39）。**
**S86 批（12-23・票1 LING_GAIN 12→16（pickup 6f3dc7e3）→ 硬牙 ≥13 上升沿 5/8 vs 改前 0；两趟仍停 f1（kills 28 最高・死于 boss）；零蓝 45.7%→34.6%% → 裁 zhushan dmg 1.0→1.5；冻结表四十七取 `e4451a8b` 39/39）。**
**S85 批（12-23・票1 SKILL_CD 22→14（player d81a8356）＋validate 274b72a1 散文改正 → 两趟皆死于 f1 boss 房（r2 kills=25 最高）・零蓝拍 45.7% → 裁 LING_GAIN 12→16；冻结表四十六取 `50b7a2c4` 39/39）。**
**S84 批（12-23・票1 ogre dmg 4→2（data.gd 318a62e1）→ 复测四趟 r1/r5 打进 f1 boss 房（kills 23/18）仍停第 1 层 → 裁 SKILL_CD 22→14；冻结表四十五取 `60b9cc96` 39/39）。**
**S83 批（12-23・票1 AP 逃生阀（player 4a1cd5e8・三门门槛 >=2→>=1）→ edge_dash 2→13、threats=1 指纹 13（改前 0）；复测 r5 t=303.6／r6 t=68.9 仍停第 1 层 → 裁数值档 ogre dmg 4→2；冻结表四十四取 `1050bdec` 39/39）。**
**S82 批（12-23・票1 AP 威胁识别（零改动定位）：threats 非漏计；真答案＝精英 hp 慢啃（0.23–0.36 hp/s・一枚 225–352s）＋ogre dmg 4＞玩家 hp 3 一击致死＋断供链；r3 已打胜精英推进到 f1 boss 房（kills=23）；裁 AP 逃生阀（_ap_edge_dash 门槛与只数无关））。**
**S81 批（12-23・票1 f1 精英 ogre×2→×1（game_main 80a29a5c・player 6fa2dd6a 注释同步）→ ogre 峰值 2→1、kills 15 仍死第 1 层；观测 hp=3/3 满血・mana=0・threats=0 而 alive=1 → 裁 AP 威胁识别；冻结表四十三取 `4180d2c6` 39/39）。**
**S80 批（12-23・票1 灵光拾取 +8→+12（pickup LING_GAIN e219c89e）＋game_main 97cb5e92 动态推导同步 → 复测仍死第 1 层 kills=14 → 裁 f1 精英 ogre×2→×1；冻结表四十二取 `9f606cef` 39/39）。**
**S79 批（12-23・票1 乙5 精英房可绕（game_main ecd5de4b：_bfs_find blocked 硬墙＋autopilot_door_target 三路）→ 本 seed (1,1) 精英房是必经走廊（bypass=1 forced=1）→ 复测仍死第 1 层 kills=14（死锁＝mana=0＋ogre 残 50/44）；冻结表四十一取 `30f68e55` 39/39）。**
**S78 批（12-23・票1 乙2 绕侧背＋乙4 缺蓝强制投雷（player.gd 4adc9d84）→ 复测 r7 kills=21 t=114.4（乙2 破局推进 (1,1)）仍死第 1 层 → 裁乙5 精英房可绕；冻结表四十取 `4365a08e` 39/39）。**
**S77 批（12-23・票1 甲调平：朱砂笔 ling_cost 2→1（weapons eec5ee8d）＋f1 精英房封顶 8（game_main 71d9b246）＋采A同步（validate 37adbbb6 LING_COST_MIN 2→1／#04・B-01・V-11 动态推导）→ 复测 r6 清第一间精英房 t=152s（kills=16）仍死第 1 层；冻结表三十九取 `78663f2d` 39/39）。**
**S76 批（12-23・票1 autopilot 乙1+乙3 修补（player.gd d77048db）＋复测两趟仍死第 1 层（kills 10/12）→ 裁甲（朱砂笔 ling_cost 2→1＋f1 精英房封顶 8 枚）；冻结表三十八取 `1e74c95a` 39/39）。**
**S75 批（12-23・票1 实战死局诊断（只读）：第 1 层精英房种子固定（budget 12・ogre×2 表定）・强度账明显不搭（供给 50–70 伤/层 vs 等效数百发）→ 裁乙先行）。**
**S74 批（12-23・票1 实战通关验证（新 env `SMOKE_CAMPAIGN_REAL=1`・autopilot 真打无 force-clear）→ **不作弊打不通**：两趟死第 1 层精英房 (0,2)；票2 左上角 HUD 体检＝现状 OK；票3 征录 `_write_zheng_lu` 落 user://zheng_lu；game_main c746105f・game_state 43c7b65a；冻结表三十七取 `b2605203` 39/39）。**
**S73 批（12-23・票1 端到端通关实证：`SMOKE_CAMPAIGN` 跑通 campaign 1→12 → `[SMOKE-CAMPAIGN] DONE floors=12`・gate/faceless 1..3・`[SMOKE-BG]` 8/8 主题 rule・`_smoke_meta.cfg` abyss_unlocked=true（smoke 口径・⛔ 当平衡通关）＋B 清账（game_main 5dee79d9・validate e04a5ee1：start_buffer/R7 在 SMOKE_CAMPAIGN 下不适用）＋HUD 复拍照收）。**
**S72 批（12-23・票1 bg 素材登记闸（validate.gd 9d84dfb5・19 枚表＋来源列）＋主菜单 27.5 上裁（menu.gd 017ce106・:171 一行）→ 冻结表三十六取 `6b836493` 39/39）。**
**S71 批（12-23・票1 TitleArt 撞名修＋新图接线：menu.gd 09a1b20e（TitleArt 二投撞名修）／shrine_panel.gd 2d8a0218 圣所背景（shrine_bg.png ec92ea9c）／hud.gd c6bfc5fb 结算屏背景（result_bg.png 30de81c9）；ENVBASE E1 a67ff557 不漂・冻结表三十五取 `b5c8dc73` 39/39；多分辨率补拍＝主窗自做）。**
**S70 批已收官（12-23・票1 界面背景接线＋立绘羽化：codex_bg/loadout_bg 进 bg（57c43334／95967b0e）＋menu.gd fda1ef8e 页背景层（codex／weapon_pick・alpha 0.5・撞名修）＋boss_portrait 三枚羽化（T_lo=32／T_hi=40・22eb5217／d84052a5／e6e82457）｜票2 生图 4 张（shrine_bg_v1／result_bg_v1／concept_canxiang_v1／concept_youhun_v1・仅编辑锚）；ENVBASE E1 a67ff557 不漂・冻结表三十四取 `3058a273` 39/39）。**
**S69 批已收官（12-22・票2 小件收口：boss.gd d3051e83 `:640` 三枚恒 null get 删＋menu.gd 4bb91ac4 器选 desc_l 受控折行・招名入 tooltip／abyss 双返回删／菜单页级滚动壳 codex・settings 溢出治愈・main 豁免｜票3 静态图接线：shrine_panel.gd 9c978eef 三卡底图（物/力/命三族）、hud.gd c2caf65b Boss 立绘（id→图三枚・显隐同血条・alpha 0.5）、resources/texture/bg 新增 6 枚（shrine_card_{obj,pow,life} 512×768、boss_portrait_{prism,pyro,third} 320×480 RGBA 色键抠像）｜票4 生图 4 张（codex_bg_v1／loadout_bg_v1／concept_wangshengmai_v1／concept_liudao_v2・仅编辑锚）；ENVBASE E1 a67ff557 不漂・done 11 段全绿・冻结表三十三取 `ecb46d9b` 39/39）。**
**S67 批已收官（12-22・静态大画幅四格补齐：① 主菜单标题图 `title_main_v1.png` 50c5a620 1672×941 ② 圣所卡面 3 张 obj 7a940376／pow e902f080／life d979d826；均主理人自看目视 ACCEPTED・仅编辑锚·⛔ 进 resources；冻结表仍三十取 `0fa43299`）。**


Sprint 27–31 的主题是**「不加机制、只改关系」**：项目当前的主矛盾是 Mechanics 过饱和、Dynamics 贫乏，所以这五批一条新实体、一张新表、一次新 `Game.rng` 消费都没有，只让已有系统互相改写——主题改灾祸（S27 批一）、跨局改开局资本（S27 批二）、倍率分离修「只升不降」（S27 批三）、净化代价咬到底（S28 批一）、第 12 层以上回卷并把文案改报实值（S28 批二）、发现度改写深渊起点（S29）、资产文件名原创化（S30）、灾祸文案改读施加时快照（S31）。

Sprint 25–26 的主题是**「换名字 → 换灵魂」**：Sprint 25 把显示层命名原创化（源石→残响、矿脉→往生脉、主标题《见痕》），并原创覆盖了 3 张第三方图集与 13 个音频；Sprint 26 分三批把**调性**从「矿窟」整体搬到《六道卷》——批一换视听（拾痕者 / 游魂聚合体 / 残响悬铃 + 三首禅意·轮回·克制的 BGM），批二深绑语义（手记 54 条注入六道轮转与「皆代价」），批三清掉显示层残留的「矿」字。**三层表层全换，机制层一条未动。**

| 方向 | 内容 |
|---|---|
| A · 层签形势层 | 层签第二行显示本层房型概况（精英数 / 是否有诅咒房）。读的是本层已生成的地图，房间数随楼层增长、精英与诅咒房随机，**每局每层都不同**。只报数量不报位置，保留探索 |
| B · 主题手记回转 | 层签第二行附该层主题的见痕手记，复用既有 `FLAVOR` 文案，让世界在首见之后仍持续在场 |
| C · 上局誓约 | 印记页显示上局誓约是否兑现（`上局誓约 · XX（未兑现 12/30）`），让「继续补齐这枚还是换一枚」有依据。纯只读，不新增任何持久字段 |
| D · 圣所熟客手记 | 圣所三卡下方各显示一句见痕手记，10 条圣所选项全覆盖。只加渲染，不动代价与效果 |
| S19 · 已行抉择（第六类发现集） | 圣所选项**实际交换过**才登记进图鉴（挂实际交换回调，看过的卡不算），首次交换播报手记；图鉴「已行抉择 n / 10」，分母单源取 `SHRINE_OFFERS` 表长。开局铭刻词缀派生跳过 shrine（跨版本派生逐字不变），`CODEX_BOONS` 禁用 shrine 阈值（P0 同型防线） |
| S20 · 手记扩容全六类 | `FLAVOR` 20→74 条逐键对齐六类；新播报白名单仅 themes/bosses/shrine，防开局刷屏；启动自检加全六类覆盖门 |
| S21 · 深渊难度档 | 击败第三 Boss 后解锁。主菜单按**阶梯逐档解锁**（`0..min(10, 已通关最高档+1)`），t10 敌人血量 ×2.0 / 移速 ×1.5 / 伤害 ×1.7。纯乘算因子、**零新增随机数消费**；局内 HUD 常驻「深渊 tN」；meta 平行记录解锁与最高档 |
| S22–S24 · 聚合播报 / 连绩闭环 / 复盘三刻度 | flash_toast 同帧聚合、跨局誓约连绩、复盘页发现度档只读交叉陈述 |
| S25 · 命名原创化 + 第三方资产覆盖 | 显示层命名全换（内部标识符 `diamonds` 等零改动），3 张图集与 13 个音频原创覆盖，世界观归属声明入 README / 玩法说明 |
| **S26 批一 · 视听大换血** | 贴图 3 张升为六道卷调性（拾痕者 / 游魂聚合体 / 残响悬铃），3 首 BGM 重写为禅意·轮回·克制（自合成、无 ID3、-20 LUFS）。零 `.gd` 改动、E1 零重定 |
| **S26 批二 · 语义深绑** | `FLAVOR` 54 条手记 value 注入六道语义（八主题对应六道轮转、三位守关者对应道、圣所十条统一「以 X 换 Y」的皆代价写法、敌人归「异常·虫／灵／妖」三族）。**每条首词逐字保留** → 既有探针零同步、E1 零重定；另补 4 条字面量锁真渲染断言 |
| **S26 批三 · 显示层清零** | 播报前缀「矿工手记」→「见痕手记」、主菜单副标题「深入矿脉 · 清剿虫群 · 带回归途」→「入六道 · 清异常 · 记归途」、灾祸名「贫矿」→「残响枯竭」，另清两条手记后半段。纯文案零机制 |
| **S27 批一 · 主题×灾祸复合** | 8 个楼层主题各给本层灾祸一个**方向从主题自身杠杆推出**的变体（轻 3 重 5），灾祸不再是独立惩罚倍率表。零新增实体/表/rng，只做「系统之间互相改写」 |
| **S27 批二 · 誓约遗赠** | 誓约连兑现 → 下局开局残响 0/3/5/8（封顶 8 < 12），跨局把「守约」变成可见的起手资本 |
| **S27 批三 · 倍率回落 + 狂乱接全** | `_mod_*` 与主题贡献双字段分离，`_apply_floor_theme()` 在空主题早退**前**回落 `_mod_*` → 修掉「倍率只升不降」；狂乱四条路径全部接上 |
| **S28 批一 · 净化代价** | `purified_run` 按局布尔，圣所的「净化」代价不再只咬第一次 |
| **S28 批二 · 第 12 层 + 文案实际值** | 第 12 层及以上主题回卷，灾祸/虚弱文案改报**实值**而非名义比例；补 117 条 CAL-THEME 断言 |
| **S29 · 发现度改写深渊起点** | 深渊局按已解锁铭刻数按 1:1 给开局环盾（0..4 档 → 0..4 层），让「发现度」第一次反过来改写开局强度。零 rng |
| **S30 · 资产文件名原创化** | 15 个资产 `git mv` 改名（`W.png`→`shardbearer.png`、`源石虫.png`→`wraithswarm.png`、`Cowboy_*.wav`→`sfx_*.wav`、`* Prairie King*.mp3`→`bgm_{overworld,outlaw,finale}.mp3`），`.import` 路径与 7 个常量同步，**内容零字节改动**。至此「内容洗净 → 换灵魂 → 清命名」三层闭环 |
| **S31 · 灾祸显示口径收敛** | `狂乱` / `弹药荒` 两支文案由读 **live 值**改为读**施加时快照**——修掉「施加瞬间数字对、换层后层签说谎」；0 值走「敌人不再加速 / 弹匣不再削减」，禁 `0%`/`-0%`。纯显示改动、零 rng、E1 零重定 |
| **S32 · 圣所随地形改写** | 圣所三卡由「均匀 3 子集抽取」改为按**本层地形**改写构成：每个主题 1–2 张「更常」+ 至多 1 张「更少」。方向从各主题自己的杠杆推出（成本相对性／伤害的时间形状／兑现前提），不是「难就卖强的」——同一个回血卡在毒巢判高、在岩浆判低（tick 差 6 倍）。机制上只换「被取模的池」，派生 key 与三个 hash 串逐字不动、零 rng、价格与效果全不改 |
| **S33 · 圣所灾祸分槽 + 部分赎回** | ①灾祸压低名单并进 `dn`——**只并进 c1，c2 逐字不动**，四种灾祸从此在圣所第二/三槽两两可分（实测全 1681 网格逐坐标比对，「少卖而不是禁卖」）；②净化代价由「一刀切作废 ×1.5」改为**按未赎回份额**回升：`×(1 + 0.5·N/(N+R))`，N=未赎余债层数、R=已赎层数（欠债未赎仍 ×1.5／历 2 赎 1 = ×1.25／赎满 = ×1.0）；③新增 `Game.redeemed_floors` 赎回账，记账位恰一处、`reset()` 同组归零。零新哈希后缀、零新 `Game.rng` 消费 |
| **S40 · 文档面同步与链卫生（R17/R18）** | 两份文档 13 处冻结活声称位由 (24,10)/(23,11) 同步为 (34,0)＋EOF 各追加一行（依据 S40 冻结重登 ace857f1…，旧值存 `_backup/spr40_r17_docsync/`）；S40 首次独占全量链 RUN-GREEN（12:07:32→12:21:04）；M1'④ run.sh 表体串落地（ad612787…）；F-1/F-2 链卫生改动裁定并入 M4。产品码零改动，冻结 34/34 |
| **S43 · 真八向（八视向 ＋ 20 动画槽 ＋ 程序化占位页）** | 主角朝向由「四向＋左右用 `velocity.x` 二次推」改为**八扇区纯映射**（先比主轴、再比 `tan22.5°`、边界归顺时针下一扇区・滞回落 `_update_anim` 的 `want` 处沿用 `_last_facing`），`flip_h` 改由**朝向**决定并补齐**停步分支**（原缺陷：停步瞄左不翻面）；动画槽 **20 枚**（`{down,downright,right,upright,up}×{idle,walk,attack,die}`・左三向⛔ 注册槽＝复用右向名＋镜像・fps／loop 逐项照抄旧值）、占位页 `_hero_placeholder_tex()` 运行期生成 `128×640`／4 列×20 行／32px 格、≤10 色、纯 0/255 alpha、幂等、⛔ 落盘 ⇒ `resources/**` 零新增。门套件三档种子（12345／777／42）全绿：validate `problems=0`、**十枚**断言行 `checked=declared`（新增 `SMOKE_FACING8` 含 A2b 移动态滞回＝21/21）、`[ERR]`=0、`ok=false`=0、E1 十枚指纹逐字不漂移、churn 断言面唯一实质变化＝FACING8 `20→21`。🔴 本批最贵的一条：STANCE／AUDIO 的节律族（`shots` 97→17／`window` 265→57／`samples` 673→487）看着像 5.7 倍回归・**四臂对照（前件 92／94・现件 16／17）＋主理人独立复跑＋两臂还原反证（还 `velocity` 与还 `velocity`＋`_aim` 都仍 17）定性为「只读探针之间不隔离」**——A2b 在 `_ready` 期直接调 `player._update_anim()` 并摆 `_aim`／`velocity`，主角**进正式局前的姿态**被改变，而 STANCE 观测的是整局；⛔ 判为游戏回归、⛔ 当随机抖动掩进 C-3（同件四跑 spread ≤1・它是确定性的）。立法 修订 **C-9**（整局观测型探针的基准值与上游探针实现**绑定**・改探针必重采基线并声明）・结案 **C-8**。冻结表由主理人刷 **`420d5140`→`3ce6d326`**（39/39 通过・本批恰漂 3 枚：`assets`／`game_main`／`player`）；**D7 目视门仍在作者手上**（八向是否真是八套画・⛔ 截屏探针代判） |
| **S44 · 收官与链卫生（刀①②③）** | 冻结表由主理人重取 **35→39 枚**（`420d5140`／2 084 B／LF 39；旧 21 枚漂移值逐枚留痕 `SPR44_清理台账.md` §七）；`_tmp`／`_backup` 按名单回收 **42 枚／2 555 634 B**（先备份后删・备份代 `_backup/s44k2del_20261208T003456Z`）；`AGENTS.md` 追加 **§13 十六条核验附款**（块 `31d4393d`／6 509 B）＋第 72 行整行换新。收官门套件三档种子（12345／777／42）全绿：validate `problems=0`、八支探针 `checked=declared`、`[ERR]`=0、`ok=false`=0、E1 `VERDICT=ALL_MATCH`＋distinct=3、活性 `--quit-after 3200`；本批未动任何 `.gd` ⇒ churn 无比对对象，改以**同种子双跑断言字段 diff=0** 验 |

## 工程约定

- 计时统一走 `Game.FIXED_DT`（1/60），核心循环不新增 `Game.rng` 消费
- 每批走「实施 → 四门控 → 冻结重定 → 交付文档 → 单独提交 → 读码核验」
- `meta.gd UNLOCKS` 属冻结规格 v2.11，不可改（升档经 S36 T-A 已裁条目授权）；局外内容一律平行只读派生
- 新资源走 `Assets.g()` 必须同步登记 `GEN_NAMES`（漏登记会得到静默空图标）
- **E1 确定性校验方法（两问两答，缺一不算答）**：`SMOKE_META_FINGERPRINT=1`，跑 12345/777/42 三档。①**漂移问**＝每档 `[SMOKE-META] fingerprint` 的 `rooms=`/`kinds=`（rooms 坐标 + kinds）**逐字等于 `production/sprint-32/SPR32_验证口径.md` §5.4 它自己那一行**（机检 `_tools/spr38_fp_vs_5_4.py` → `VERDICT=ALL_MATCH`）；②**种子生效问**＝三档指纹**互不相同**（distinct=3；地图走 `run_seed` 派生）。⛔ 断言「三档彼此逐字相等」＝恒不成立的判据；也 ⛔ 只拿 distinct=3 单独当 E1 通过依据。同 seed 只比对 `[SMOKE-META] fingerprint` 行，**不要拿整体日志 `cmp`** —— 日志含逐帧玩家坐标、敌人数量等实时抖动，必然不一致
- **E1 跨批对照禁用 `SMOKE_DAILY`**：daily 模式会用当日日期派生 seed 并**覆盖 `SMOKE_SEED`**，跨零点跑不可比
- **敌人数值缩放走隔离乘子**：`enemy_hp_mult`/`enemy_speed_mult` 会被挑战因子与楼层主题在运行时直接赋值覆盖，新批次若要叠加全局难度须另开乘子，不要复用

## 已知限制

- **冻结清单是工作树字节快照**，不是仓库归一化字节。S50 行尾归一后 `scripts/` 39 个 `.gd` 全为 LF（CRLF 0 枚・含 `game_main`／`weapons`）；`.gitattributes` 为 `* text=auto eol=lf`。若在 `core.autocrlf` 配置不同的环境 clone 后改出 CRLF，对应行 md5 会对不上，属预期行为，不是文件被篡改
- **Boss 血量只接深渊档、刻意不接 `enemy_hp_mult`**：三位 Boss（`boss.gd` / `boss2.gd` / `boss3.gd`，同出 `PrismWarden` 骨架）走独立血量公式，**已折入** `abyss_hp_mult`——t=10 时血量 ×2.0，`SMOKE_ABYSS` 探针守着这条（`t=10（hp=2.00）warden/boss2 ×2.0`，`[ERR]`=0 即通过）。但**刻意不接** `enemy_hp_mult`：那是普通敌人的缩放（`slug.gd:86` 两者都接），接进 Boss 会动 E1 基线，属 P1 红线，`player.gd` 另有 `enemy_hp_mult=5.0` 的负对照断言把它锁死。所以在带 `enemy_hp_mult` 修正的局（如软弱 0.85）里 Boss 血量不受影响——这是刻意设计，不是遗漏，也不是「高难度档 Boss 偏易」
- 全量日志偶现 `Lambda capture at index 0 was freed`（0–4 条随机）。已用同 env 同 seed 交叉对照确认 **HEAD 基线同样出现**，属既有缺陷，与本批改动无因果
- 层签第二行的**主题手记**按 8 个楼层主题循环，第 9 层起文案会重复 —— 属文案量限制，不是逻辑缺陷。同一行的**本层房型概况**不受影响，房间数随楼层增长持续变化

## 说明

本仓库为个人试手项目，仅用于学习与试验，非商业发布。
