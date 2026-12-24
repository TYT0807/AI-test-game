# SPR94・票2・L6 hitstop／震屏常数对照基准（蒸馏窗・只读反汇编）・v1

- 收＝主理人 SPR94 票2 起工令・依据＝本窗 SPR93 票面 §一 ⑵ 与 §二 汇总表的 P1 行（「起 L6 只读反汇编票・给 hitstop／震屏一条数量级对照基准）・S47 立的是「候另票・只读反汇编・⛔ 运行」。
- 令文边界＝⛔ 解包新内容／⛔ 运行商业作／⛔ 改代码・本窗照守・对方侧**零新解码・零解压**・只吃盘上已蒸件。
- 现读基＝HEAD `a4c8ee4`・`scripts/*.gd` 39 枚・冻结表 `production/sprint-21/SPR21-FROZEN.md5` 39 行 md5-8 `7c6572a2`・对方面＝`_tools/spr47_distill/` 已蒸件（含令中「已授权 541 件」口径对应的 541 页纹理普查面）。
- 写点清单（只读性以此自证・`_tools/` 系 gitignored・⛔ 拿 git status 当证据）＝⑴ 本件；⑵ `_tools/spr94/s94_q2_run_log.txt`。本窗未动 `scripts`／`resources`／任何在册文档／冻结参照集・未 commit／push・未起引擎・未跑腿。
- 引用口径＝本票 ⛔ 用 `≪…≫`（该逐字子串闸在自核脚本里只对 `玩法说明.md` 生效）・对方侧一律写「」摘述或给指针・我方代码面值以反引号原样誊写・所有指针皆经 grep -n 现读（新规③）・⛔ 转录旧快照。
- 额度⑲＝起窗 1・返工 1（首落面自核读出 4 枚红＝2 处代码面值里的半角双引号・1 行表格因组件全名带管道符使列不合・1 枚写点裸路径当时未落盘・已订正复跑）・限 2；⛔ 自裁・⛔ 判收（判收权在主理人）。

## 〇・一句话结论

**对方侧 hitstop 在盘上没有数值常数（件内无此项）・震屏只有组件名与挂载分布（12 枚）而无参数值**——两者皆非本窗偷懒：盘上已蒸件的字段面与「帧率＝代码侧」的在册自证一致。因此本票交付的三件东西是：① 结构对照（对方的震屏挂在特效／技能释放件上＝对象级・我方挂在相机 offset 上＝屏幕级・**不同轴**）；② 我方量级自陈（顿帧 4⇄6 物理步＝66.7⇄100 ms・震屏峰位移 ≤12 px・衰减 2.4/s）；③ 一条可换算边界（对方在册三处明令 ⛔ 把帧数读成秒）。

## 一・对方侧现读结果（只吃在册已蒸件・零新解码）

- ⑴ **hitstop＝件内无此项**（三条在册自证叠加）：
  - `_tools/spr47_distill/anatomy/RUNLOG.md:71`「clip 时序字段仍不可读（无 AnimationClip・`StringSpriteAnimUnit` 只有 name＋sprite 向量）・帧率＝代码侧・⛔ 猜数」。
  - `_tools/spr47_distill/distill_facts.md:109` 口径漏洞自报第 14 行＝「dex／il2cpp 扫描口径漏洞自报・与主理人票口径一致（IL2CPP 已知无效→如实报）」⇒ C# 侧常数（S47 §L6 原设想的那批）在盘上**从未拿到过**。
  - `_tools/spr47_distill/anatomy/l2e_loop.json:155`「含 timing／fps／speed 字段的行」＝**0**・同文件 `:374` 断「表侧无 loop／timing／fps 字段・⛔ 换算成秒」。
  - 本窗另按 8 个关键字（shake／stop／freeze／time／camera／knock／stun／slow／trauma／oscill／amplitude）在 840 枚唯一脚本名上现筛＝**无 HitStop／TimeScale／FreezeFrame 一类脚本名命中**（只有 `DefaultStopDebuff`／`TrapFreezeEffectRelease`／`RelicsTimeStopMarkEffect` 三枚玩法侧 debuff・语义是时停技能不是顿帧）。
- ⑵ **震屏＝有组件名・无参数**：`ObjectShake|GameLogic` 本窗现读 `_tools/spr47_distill/det_seed0/f5_scan.jsonl` 全 3943 行得 **12 枚 prefab**（同目录 `f5_vfx.json:7988` 与 `anatomy/f5_mono_census.json` 皆记 12・`anatomy/f5_class_census.json` 的 5 与 `anatomy/f5_class_matrix.json` 的 6 系分组子集非全集）・按挂载组分布＝skillrelease 6／graphiceffect 5／buffprefab 1：
  - `skillreleaseprefabs/devilplus_calls`／`elvessacificecallrelease`／`kilulubroomcomborelease`／`kilulubroomseparationrelease`／`kilulubroomskill1release`／`witchcheap_calls`
  - `graphiceffects/butterflybossappear`／`firesoldierstartappear`／`hero_kilulu/skill2sweepingbroom`／`stoneeyeappear`／`trait_autoretaliatebar`
  - `buffprefabs/butterflybossflowerlavabuff`
  - 共现组件现读＝常与 `LevelRootScaleTool|GameLogic`（全仓 803 处）・`GraphicEffect|GameLogic`（2415 处）同挂・另有 2 枚挂在 UI（`Image`＋`CanvasScaler`）上 ⇒ 语义指向**特效件自身抖动**・⛔ 读成屏幕震。
  - 参数字段不可得：本窗在 `f5_class_census.json` 的 TypeTree 字段签名面（`id_field_sig` 现读 8 条签名・0 条含 shake／strength／duration／amplitude／frequency 一类字段名）里查不到该组件的字段布局・盘上无第二个含字段值的件。
- ⑶ **相机级震屏＝盘上无对应物**：840 枚唯一脚本名里含 shake 的只有 `ObjectShake` 一枚・无 Camera／Screen 系震屏脚本名 ⇒ 若对方确有相机震它就在 IL2CPP 代码侧＝⑵ 的同一个不可得。
- ⑷ **特效侧唯一在册帧率数值**＝`SpriteFrameAnim.speed` p10／p50／p90／max＝12.0／12.0／17.0／36.0（`_tools/spr47_distill/anatomy/RUNLOG.md:72`）・unit 侧无（`_tools/spr47_distill/anatomy/f5_vfx.md:140`）。
- ⑸ **动画 root 里确有名为 shake 的件**：`_tools/spr47_distill/anatomy/l3d_seg.jsonl:580` 与 `:3980` 两行＝`unit_forest_mandolin` 与 `unit_moye_mandolin` 的 clip `shake`・现读 n＝18 帧・seg＝3・lens＝[9, 4, 5]・pre_frames＝9・post_frames＝5・loop＝0・与 `beHit` 同属该单元的 root 集合（`anatomy/f2_units.jsonl` 里 roots 现读含 shake）⇒ 这是**角色本体抖**的帧结构・不是屏幕震・也不是顿帧。
  - 同表另现读受击族 frame 分布＝`beHit0` 402 行中位 **4** 帧（p25 4／p90 4／max 7）・`beHit1` 168 行中位 4・`beHit2` 120 行中位 4・对照 idle 中位 8・run 中位 9・attack 中位 14・skill1 中位 15（本窗 python 现算）。
  - lottie 三手势里的 `shake_phone` 系**引导手势动画**（`_tools/spr47_distill/distill_facts.md:49`）・⛔ 混入震屏对照。
- ⑹ **同名音频件**＝`anatomy/f6_clips.jsonl` 现读 2 条 `adira_wolf_armor_shake_0`／`_1`・行内 `field_D_f32`＝1.253878（该字段语义在册未裁）・`freq_hz`＝44100 ⇒ ⛔ 把它当秒数。

## 二・我方侧现读常数（本窗逐条 grep -n・⛔ 凭记忆）

| 面 | 面值（逐字现读） | 出处 |
|---|---|---|
| 顿帧步数四档 | `const HITSTOP_STEPS := 4`／`HITSTOP_STEPS_HEAVY := 6`／`HITSTOP_STEPS_BOSS := 3`／`HITSTOP_STEPS_BOSS_HEAVY := 5` | `scripts/game_state.gd:72`-`:75` |
| 物理步长 | `const FIXED_DT := 1.0 / 60.0` | `scripts/game_state.gd:24` |
| 置位（玩家近战首击） | `Game.hitstop_t = (Game.HITSTOP_STEPS_HEAVY if heavy else Game.HITSTOP_STEPS) * Game.FIXED_DT` | `scripts/player.gd:1240` |
| 强度携带件 | `Game.hitstop_heavy = heavy` | `scripts/player.gd:1241` |
| Boss 侧改档闩 | `if Game.hitstop_t <= 0.0:` 才置位（裁-432 空档闩）・档位读携带件 ⛔ 除法 | `scripts/slug.gd:1251`-`:1252` |
| 递减与复位 | `hitstop_t = maxf(0.0, hitstop_t - delta)`・`hitstop_t = 0.0` 与 `hitstop_heavy = false` 同复位 | `scripts/game_state.gd:217`・`:409`-`:410` |
| 冻结载体 | `entities.process_mode = Node.PROCESS_MODE_DISABLED`・相机／HUD／房间 tick 照走＝「渲染 UI 不停」 | `scripts/game_main.gd:1043`-`:1051` |
| 采样落拍 | `_tick_hitstop()` 从 `_process` 搬进恒定物理拍 | `scripts/game_main.gd:671` |
| ⛔ 全局时标 | 在册自书 ⛔ `Engine.time_scale`（E6＋smoke 2.0 叠乘污染）・⛔ create_timer 承载玩法窗・⛔ 任何 rng | `scripts/game_state.gd:71` |
| 震屏累加 | `func add_shake(amount: float)`・`_trauma = clampf(_trauma + amount, 0.0, 1.0)` | `scripts/game_main.gd:7704`-`:7705` |
| 震屏衰减 | `_trauma = maxf(0.0, _trauma - 2.4 * delta)` | `scripts/game_main.gd:672` |
| 震屏落画面 | `var s := _trauma * _trauma * 12.0`・`camera.offset = Vector2(Game.fx_rng.randf_range(-s, s), ...)` | `scripts/game_main.gd:674`-`:675` |
| 用户倍率 | `add_shake` 前先按设置项 shake 乘 amount・该乘子 clamp 0.0..2.0・设置页「屏幕震动」滑条 | `scripts/game_state.gd:970`・`scripts/menu.gd:712` |
| 六处调用值 | 0.35／0.4／0.5／0.55／0.8／0.9 | `scripts/player.gd:3053`・`scripts/game_main.gd:5221`・`scripts/boss.gd:791`・`scripts/game_main.gd:7463`・`scripts/game_main.gd:7226`・`scripts/game_main.gd:8314` |
| 复位与快照 | `_trauma = 0.0`・烟测电文印 trauma・存档位 `trauma` | `scripts/game_main.gd:1627`・`:1640`・`scripts/validate.gd:5381` |
| 我方动作帧率 | `MONSTER_WALK_FPS := 8.0`・`MONSTER_DIE_CELLS_PER_SECOND := 3.0`・`MONSTER_ACTION_FPS` 三档＝attack 12.0／combo 16.0／skill 16.0 | `scripts/assets.gd:115`・`:117`・`:122` |

## 三・量级对照表（本票主交付）

| 维度 | 对方在册读数 | 我方现读 | 判定 |
|---|---|---|---|
| 顿帧时长 | **件内无此项**（代码侧・IL2CPP 已知无效） | 4／6 物理步＝66.7／100 ms | ⛔ 换算・只作我方自陈 |
| 顿帧分档 | 不可证 | 普 4・重 6・Boss 减半 3⇄5（×0.5 一档） | 我方有显式分档 |
| 顿帧载体 | 不可证 | `entities.process_mode` 翻转・渲染墙不停 | 我方为节点树冻结 |
| 受击反馈帧数 | `beHit0` 中位 **4** 帧（402 行）・`beHit1`／`beHit2` 中位 4 | 动作槽 fps＝attack 12／combo 16／skill 16・hurt 槽随 die 时长守恒律 | 帧数可比（同单位）・秒不可比 |
| 震屏载体 | `ObjectShake` 组件（全名见 §一 ⑵）挂特效／技能释放／buff prefab 共 12 枚＝**对象级** | `camera.offset`＝**屏幕级** | 🔴 不同轴・⛔ 当同一物对照 |
| 震屏参数 | 字段布局与值皆不可得 | 累加 clamp 0..1・二次方衰减包络・上限 12 px | 我方全显式 |
| 震屏时长 | 不可证 | 单次＝trauma÷2.4 秒（0.35→0.146 s・0.9→0.375 s） | 我方可算（自家常数） |
| 用户强度闸 | 盘上无 | `shake` 设置项・clamp 0..2 | 我方有 |
| 逐帧率（特效侧） | `SpriteFrameAnim.speed` p50＝12.0（p90 17・max 36） | 我方 `MONSTER_ACTION_FPS` 12／16／16 | **唯一同轴可比的一格** |
| 角色侧帧率 | unit 侧无（在册明令 ⛔ 拿特效 12fps 代角色） | 我方 walk／idle 8・die 条 1/3 s 恒时长 | ⛔ 补数 |

## 四・我方可自算的量级（⛔ 对方 ms・只算自家）

- 顿帧＝步数 × 16.67 ms：普 **66.7 ms**・重 **100 ms**・Boss 普 **50 ms**・Boss 重 **83.3 ms**。
- 单次震屏（不叠加）时长＝amount ÷ 2.4 秒・峰值位移＝12 × amount² 像素：0.35→0.146 s／1.47 px・0.4→0.167 s／1.92 px・0.5→0.208 s／3.00 px・0.55→0.229 s／3.63 px・0.8→0.333 s／7.68 px・0.9→0.375 s／9.72 px・满 trauma 1.0→0.417 s／12.0 px。
- 两条形状性事实（比数值更要紧）：① 衰减是**线性减 trauma・二次方出位移**⇒ 手感是「急起缓收」；② 位移每物理拍重掷 `Game.fx_rng`＝**白噪声抖**・非方向性甩拍・也无旋转分量。连续命中会把 trauma 顶到 clamp 上限 1.0 后走满值 12 px。
- ⚠ 本票 ⛔ 由此得出任何「对方更脆／更黏」的结论——那需要对方的时长或帧率・盘上无。

## 五・口径洞与风险（本窗自抓）

- ⑴ **在册普查表把手感常数判成了世界像素**：`production/sprint-47/SPR47_编程侧普查_世界px常数与单位判定_v1.md:1437`-`:1440` 四行给 `HITSTOP_STEPS` 系列的判定是「世界px（候选）・名含几何关键字 STEP」・换算栏给 16.0／24.0／12.0／20.0；实际量纲是**物理步数**（×`FIXED_DT` 得秒）・与像素无关。同表内 `Game.shake(0.5)` 一类给的是「未定・⛔（按单位判定不适用）」＝判定不一致。
- ⑵ **同一张普查表行号已漂**：其所记 `scripts/game_state.gd:57`-`:61` 与 `scripts/game_main.gd:4971`／`:5584`／`:5821`／`:6651` 在本窗现读里分别是 `:72`-`:75` 与 `:5221`／`:7226`／`:7463`／`:8314`（差 15～350 行）⇒ 该表只能当线索・⛔ 当指针源（与指针卫生工序同口径）。
- ⑶ **「ObjectShake 是对象抖」这一判断本身是推断**：依据只有组件名＋挂载 prefab 的组别＋共现件・无字段值无源码。若主窗要把它当结论用・建议按「结构证据・语义推断」双标签引用・⛔ 单标签引用。
- ⑷ 令中「已授权 541 件」在盘上现读对应的是纹理页普查面（`anatomy/RUNLOG.md:86`・`:114` 两处皆记 LF 541）・本窗 ⛔ 把它读成「541 件里必有手感常数」。

## 六・若要真拿到对方 hitstop 数值（三条腿・⛔ 自裁）

- 腿 A（成本最低・唯一不需授权）＝**作者目视标定**：由作者在真机上打几场・给「重击像几帧／Boss 受击像几帧」两个口令值・我方按 `FIXED_DT` 换算入库。SPR93 §〇 已指出手感评价目前无判据・这条腿能在本 sprint 内把判据补上。
- 腿 B＝IL2CPP metadata 的字段名与常量恢复（`global-metadata.dat` 侧）・盘上无该件且在册已自报「IL2CPP 已知无效」⇒ 需主理人新授权＋新工具・且属 ⛔ 解包新内容范畴。
- 腿 C＝录像逐帧计数（起引擎＝本窗禁项・且需对方安装包真跑＝⛔ 运行商业作）。

## 七・候裁・边界・自核

- 候裁⑴＝§〇 的「震屏不同轴」是否接受为 L6 的收口结论（即本期 ⛔ 再追对方 ms・改走腿 A）。
- 候裁⑵＝§五 ⑴ 的普查表判定误读是否另立勘误票（该件是已验收在册件・本窗 ⛔ 回改）。
- 候裁⑶＝§二 表内「六处调用值」的档位（0.35／0.4／0.5／0.55／0.8／0.9）是否要重排成显式命名常数（现散落 6 个调用点・无档位名册）。
- 候裁⑷＝§四 ②「白噪声抖而非方向性甩拍」是否列为 I 条引导／手感二期议题。
- 边界＝本票只读・未动 `scripts`／`resources`／任何在册文档／冻结参照集／BOARD／v7・未 commit／push・未起引擎・未跑腿・未解包・未运行商业作・⛔ 判收（判收权在主理人）。
- 不可观测＝对方 hitstop／shake 的数值与单位・对方角色侧帧率・`ObjectShake` 字段布局・`f6_clips.jsonl` 的 `field_D_f32` 语义・`Temp/s47_apk_study` 那批早期工作目录（本窗现读已不在盘）。
- 自核＝本件终面经 `_tools/spr88/s88_q1_face_selfcheck.py`（FACEPATH 指向本件）读出红 0・面号见回执（⛔ 面内自引面号）。
