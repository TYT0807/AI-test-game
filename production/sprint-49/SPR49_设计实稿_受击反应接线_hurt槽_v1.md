# SPR49・设计实稿・受击反应接线（hurt 槽）v1（主理人・12-17）

- 状态＝**设计层定稿・v1.1（12-17 红队审后勘定・§H431）・实施票已发（批1 在途）**。
- 🔴 v1.1 勘定（承 `SPR49_红队审_hurt槽实稿_v1.md` H2/H3/H5/C1/C2/C4/U2・处置件 `SPR49_裁定_hurt红队审处置_v1.md`）：§一 射程收窄＋死优先句；§二.1/2 改按入口枚举；§二.3 补 `has_animation` 守卫＋**起表挪到播放面**（C1）；§二.4 补闩随重绑归零（H5）；§二.5 补第三态＋去裸常量 13（H1/H4/C4）；§二.7 补两门 band 加 hurt＋同格径臂（H3）；§三 补 hitstop 注（C1）；§四.3 理由作废重写。
- 素材依据＝S48 波 B 已交付的 hurt 正典格（`production/sprint-48` 波B 票 §六家表・帧表窗产物）・工程先例＝idle/walk/die 三段的 `_monster_attach` 装配形（`assets.gd:226-253` 在册）・动线正典＝《八帧循环与地面残尸》。

## 一・玩家可感知到什么

被**打中且没打死**的一瞬，怪物自己播一段受击形（受挫→回稳・**格数随家**：五家四格 256×64・knight 八格 512×64＝12-17 §H428 裁），播完自然接回它原本在做的事（走路／待机）。死亡**照旧直进 die 段**——受击段永不为死亡让路，也永不掩盖死亡（致死伤打断 hurt 属**正解**＝死优先・不属回归）。与既有受击反馈（S41 闪白・0.08 s 沿打击轴压扁・掉血数字・sfx）是**叠加关系不是替换关系**：形变管"这一拳的力度"，hurt 段管"它是活物"。

- 🔴 **射程（12-17 §H431 裁・H2）**：本承诺只覆 `monster_frames()` **条带腿**的怪（hurt 有件家＝现盘五家，knight 批2 入）。**图集 8 家**（`data.gd` `atlas:"slug"`：rusher/brute/spitter/bomber/elite/boss/splitter/mini）走 `slug_frames`（只建 walk 3 格＋die 3 格・无 idle）、`_sync_locomotion` 在 idle 现读处早退 ⇒ **不在本批射程・⛔ 当漏实现报**；要 hurt 属另批（需素材＋slug_frames 扩展）。

## 二・机制层条款（七条・每条给观测面・U2 勘）

1. **触发入口（按入口枚举・⛔「全仓唯一」措辞・C2 勘）**：`slug.take_damage`（**接**：仅在 `trace_gate` 通过・`shield_hits` 未吞・`hp -= final` 后 `hp > 0` 三条件同成立才置 hurt）；`boss.gd:834 take_damage` **不接**（Sprite2D 无 SpriteFrames）；`faceless.gd:113-124 take_damage` **不接**（同上＋`hp = maxf(1.0,…)` 打不死）；DOT 腿 `slug.gd:361-363` **不接**（绕过 take_damage・致死直进 die）。致死伤直进 die 路径（:1213/:1229 在册）・⛔「die 前最后一拍 hurt」。
2. **boss 口径＝按结构（C2 勘）**：`variant == "boss"` 那道守的是**图集 boss**（`data.gd:18` `atlas:"slug"`・走 sprite_frames 腿）；`boss.gd` 的 Sprite2D／faceless 结构上无槽。`jie_shou` 借命三支（:1090）本就不结算，天然免疫。
3. **调度只走现读闸**：`slug.gd:157-162` 选槽函数增一态——hurt 闩在时目标槽＝`"hurt"`（**现读 `has_animation("hurt")` 为假即跳过**・H1 勘）；到期即按原逻辑回 walk/idle。**复位源＝`sprite.animation_finished` 逐节点信号（anim=="hurt" 那支）**（C1 终裁：⛔ 在 take_damage 处起 SceneTree 计时器——hitstop 冻结子树时动画不走、信号不到 ⇒ 整段播完；红队审已证伪「全局单例互扰史」前提）；调度面首次 `play("hurt")` 时接一次，回调里 `_hurt_on = false`。⛔ 新计时体系・⛔ `_process` 轮询补帧・⛔ 覆盖 die（该函数 :153 注释「见 dead 即退」原语义保留为硬条款）。
4. **重入语义**＝hurt 期间再被命中**不重启不回摆**（闩只在不活期置位）——密集溅射下动画不抽搐；掉血数字／闪白／压扁照旧逐次发生（反馈密度不降、动画节奏不乱）。**闩随 frames 重绑归零**（`setup()`／借命／签名重绑处 `_hurt_on = false`・H5 勘）。
5. **注册装配**＝`assets.monster_frames()` 第四段：`_monster_attach(name,"hurt")` 现读、有则按格数推导 fps（`格数 × MONSTER_DIE_CELLS_PER_SECOND` 同款口径・⛔ 新常量・⛔ 美术自报 fps）、**非循环**；**无件家＝不注册 hurt 槽**（`has_animation("hurt")==false`→ 触发面现读自然跳过＝行为零变化）；**第三态＝有件但形制不合（`strip_cell` 给 0）⇒ 不注册＋`push_warning`（`[SMOKE-HURT]` 须红）**（H4 勘）。⚠ 12-17 改：初稿写「单帧回落＝沿用 idle 帧」，自纠驳回——那会让无件家被打时定格 idle 0.3 s＝可见回归；die 单帧回落是因为死必须有帧可播，hurt 没有这个约束。「无件家」数＝**现读导出式**（有 idle 条带家 − hurt 件家・⛔ 写死 13・C4 勘：定格 idle 风险面 18−5＝13 vs 探针未注册断言面 21−5＝16＝同词不同分母・分写）。
6. **零副作用面**：hurt ⛔ 进残尸／留痕（R1–R8 判定族零触碰）・⛔ 进 `resid_*` 缓存键・⛔ 新 rng 消费・⛔ 新存档字段・⛔ 动 E1 指纹三面（floor/rooms/kinds）。
7. **门侧（随实施票落）**：新 `SMOKE-HURT` 臂＝分母现读盘上 `*_hurt.png`、逐家须「注册成功・非循环・帧数==格数（格径现读 `strip_cell`）・fps==格数×3」・**无件家 `has_animation("hurt")==false`**；`_DIE_IDS` 性质名单**不复用**——hurt 是**素材属性**不是死亡属性，两套名单 ⛔ 混用。**H3 勘（补丁令 §H431）**：⑥ FAM 门与 DUP 门的 band 表 ＝ `["walk","idle","die"]` → 加 `"hurt"`（防混代跳一倍大）；`SMOKE-HURT` 增一臂「该家 hurt 格径 == 该家 walk 格径（现读・⛔ 写死）」。

## 三・表层/机制层分界

- 表层（玩家读到的）＝「它被打疼了还会站稳」；机制层只承诺：命中→非致死→整段播完→回原态（fps＝格数×3 ⇒ 总时长恒 1/3 s・与格数无关）。**hitstop 注（C1 终裁）**：动画与 `animation_finished` 信号随 hitstop 冻结同停同走 ⇒「整段播完」真机成立（非冻结帧语义＝帧数/fps 恒 1/3 s）。⛔ 硬直／减伤／打断 AI＝全部不做——本批只补**动画槽**，任何 gameplay 数值语义都不许夹带（这是本件最容易被越界的地方，实施票将按此设闸）。
- 格数口径＝**随家不跨代强行统一**（12-17 §H428 裁）：引擎消费面格数无关（`strip_cell` 现读→fps＝格数×3→时长＝帧数/fps＝1/3 s 恒等）・knight 家内 idle/walk/die 皆八格 ⇒ knight hurt 取八格 512×64。
- 与小说素材的关系＝不取具体情节；「受挫→回稳」的身体语汇走项目原创命名与既有调性（克制实用主义），无需作者再裁设定面。

## 四・前置与风险（12-17 已闭：见 v1.1 勘定）

1. **素材进仓口径**：波B hurt 正典格→`resources/` 的装配趟（照批1/批2 逐字节复制先例・逐枚 md5 表进票）——需先现读哪些家已有 hurt 正典（knight？六家？）。
2. **attach 计数随动**：P4 现读后缀面（walk/idle/die 分计）加 hurt 后的期望漂移面＝实施票 §期望重写，⛔ 拿 78 当恒等式。
3. **动画互斥的真机形态**：**终裁＝`animation_finished` 腿（C1）**——复位源＝该节点 `animation_finished` 且 anim=="hurt"（非计时器：SceneTree 计时器在 hitstop 冻结期照走会截尾）；原「互扰史」理由**作废**（红队审证伪：Godot 4 逐节点信号・盘上仅 `explosion.gd:25` 自身节点连接）。
