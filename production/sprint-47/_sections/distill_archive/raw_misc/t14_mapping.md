# t14_mapping.md — 扩展映射（表外六面・每项＝对方事实＋映射句＋原创命名提案＋成本注・候主理人排序）

状态：六面映射完毕。纪律：对方事实全部引自在册件（distill_facts.md §①／phase3_facts.md／catalog），
【事实】＝册内坐实｜【推断】＝间接证据推得；⛔ 像素／人像／专有名词挪用／情节台词入册；
成本注＝小（数小时级整理）／中（一 Sprint 级改造）／大（跨 Sprint 体系工程）——**只注不定序，排序候主理人**。
我方现状全部引自 `t13/t13_census.md`（同刻坐实）。

## 1. 存档组织

- **对方事实**【事实】：配置单源双轨——ConfigData 46 枚（45 .asset＋60 .xlsx 源表），61 个 .psd 路径在册；对方存档结构本体（PlayerPrefs 类）壳层未测＝口径缺口，如实报。（源：distill_facts.md §① T5；s47_apk_study catalog）
- **我方现状**：厚（census 2.1）——4 user:// cfg＋`_smoke_` 隔离＋merchant_ledger 独立账簿（schema1・FIFO24・坏档忽略不反控）＋settings 五键。
- **映射**：我方存档组织无缺口可填；对方锚的可吸收面只剩「表域拆分单源」心智，而我方 data.gd 40 表＋validate.gd 自检已等价成立。**建议本面不动，登记 OBS 对照即可。**
- **原创命名提案**：不适用（无增量吸收面）。
- **成本注**：小（若主理人仍要拆表：data.gd 按域分册＋validate 引用改造，纯整理）。

## 2. meta 进度（含选人层联动）

- **对方事实**【事实】：选人三层组织——AllHeroSelectUI／ExtraHeroSelectCanvas／HeroPortraitUI／HeroSkinSliderUI（34 件）／SelectSkinBoxUI／ModePickCanvas（源：distill_facts.md §① T1；catalog）。
- **对方事实**【推断】：英雄收集＋皮肤滑条＋模式选择并存 ⇒ 对方 meta 进度挂在「角色/皮肤资产收集」轴上（壳层只有 UI 名证据，无进度结构直接证据）。
- **我方现状**：meta 轴厚（census 2.2：meta.gd＋解锁页＋印记＋MILESTONES＋每日挑战），但**选人／角色层＝空**（census 1.4：单角色固定，差异只在武器 4＋池 4）。
- **映射**：吸收「三层选择结构」（列表层→详情层→皮肤/变体表）落到我方**法器**轴：开一层「择器」页（主菜单→择器→法器详情→外观变体），复用现有 show_page 页系统，不新增 CanvasLayer。
- **原创命名提案**：「择器页」VESEL_PICK→**「器选」**（器物世界观词，⛔ 挪用对方 hero/skin 命名）；变体表叫「器纹」。
- **成本注**：中（一层新页＋4 法器详情数据＋皮肤字段占位；无存档结构改动——meta.cfg 已可扩展）。

## 3. 商店事件

- **对方事实**：无直接在册事实——壳层未见商店/事件系统条目（口径缺口，如实报）；仅 T11 组织级间接事实【推断】：BuffPrefabs 148 件＝效果资产 prefab 化组织（源：distill_facts.md §① T11）。
- **我方现状**：厚（census 2.3）——merchant 三皮肤按层轮换＋独立账簿＋G8 购买确认＋SHRINE_OFFERS 抉择＋MODIFIERS 池权重＋OATH_CONDITIONS。
- **映射**：对方无可锚定事实，**本面不映射吸收**；仅登记「效果资产化」一个组织级参照（OBS）：我方圣所/诅咒Offer 已数据表化，等价成立。
- **原创命名提案**：不适用。
- **成本注**：小（纯登记，零施工）。

## 4. 房间生成（配置化深化）

- **对方事实**【事实】：roomgenerationconfig 束 35 枚＋Floor 156 枚在册——房间生成走**配置束**组织（源：phase3_facts.md §四缺口1；distill_facts.md §① T11）。
- **我方现状**：厚但留一条代码尾（census 2.4）：dungeon.gd 随机游走＋ROOM_META 13 房型，而「加新房型＝表一条＋game_main 生成/清场各一个分支」（data.gd:530 注）——房型行为仍散在代码分支。
- **映射**：把 ROOM_META 从「元信息表」升级为「房型图案全数据驱动」：每房型增 `gen`／`clear` 行为键（声明式：敌组权重／奖励表／机关开关），game_main 按键分派收敛为单函数——对方配置束心智的我方落地。
- **原创命名提案**：「房格表」ROOM_PLOT（格＝我方地牢世界观；⛔ 挪用对方 room/floor 命名当机制名）。
- **成本注**：中（13 房型行为键梳理＋game_main 分支收敛＋validate 增房型键校验；随机游走骨架不动）。

## 5. UI 转场（动效语言单源）

- **对方事实**【事实】：lottie 动画 3 件（shake_phone／swipe_right／twist_multi_angle）＋ModePickCanvas／IllustratedBookCanvas＋UIPrefab 148 件（源：distill_facts.md §① T10；catalog）。
- **我方现状**：薄（census 1.7）——无 AnimationPlayer/Tree，动效全走 create_tween 22 处散在 7 文件，时长/曲线/淡入淡出参数各自内联（唯一成体系的是 BGM 交叉淡入 1.0s，game_main.gd:6076-6094）。
- **映射**：建「转场动效单源表」：页切换/房间进出/受击/拾取四类转场的 duration・easing・fade 常量收口一张表（对齐我方 data.gd 单源纪律与 TraceRank 唯一入口先例），7 文件 22 处 tween 改读表；**不引 lottie**（我方无该管线，代码 tween 范式已立）。
- **原创命名提案**：「动效ledger」→**「移账」**（MOTION_LEDGER，账簿隐喻延续 merchant_ledger 在册词系）。
- **成本注**：小～中（表本身小；22 处改读表属散点改造，可逐文件分批）。

## 6. 数值组织

- **对方事实**【事实】：尺寸档分层——257-512 宽主导 49.4%；敌小画幅（≤512 级为主）／英雄中大（640×1000 级）／boss 最大（1000-2500 级），尺寸分层与角色层级对应（源：phase3_facts.md §3.1/3.3【形态结论为推断级，册内已注】）。
- **对方事实**【事实】：配置单源（同第 1 面：60 .xlsx→45 .asset 一条链）。
- **我方现状**：成长曲线厚且线性成体系（ABYSS_TIERS 10 档 hp/speed/dmg 三系数，data.gd:728-739）；但**伤害公式内联散写 ≥4 处**（census 2.9：player.gd:1094,1149,1212,1570 同型 `dmg*damage_mult*bullet_dmg_mult*crit`）。
- **映射**：两件事——a) **伤害单闸**：四处同型公式收口为单一函数 `calc_damage(base, crit)`，对齐在册 TraceRank「⛔ 第二处重算」纪律先例；b) **尺寸档分层**入 D7 美术规格增补稿（已草⛔锁，等批 9 票），敌方小画幅/精英中/boss 大 的层级对应关系作我方 atlas 分档参照【推断级锚，只作规格不作像素】。
- **原创命名提案**：a)「伤闸」DMG_GATE；b) 无新名（D7 增补稿在册）。
- **成本注**：a 小（四行收口一函数＋validate 增「⛔ 第二处同型公式」检查）；b 小（文本已草，仅候批 9）。

## 汇总（候主理人排序・只注成本不定序）

| 面 | 吸收增量 | 成本 |
|---|---|---|
| 1 存档组织 | 无（OBS 登记） | 小 |
| 2 meta/选人层 | 器选页三层结构 | 中 |
| 3 商店事件 | 无（OBS 登记） | 小 |
| 4 房间生成 | 房格表全数据驱动 | 中 |
| 5 UI 转场 | 移账单源表 | 小～中 |
| 6 数值组织 | 伤闸收口＋尺寸档入 D7 | 小＋小 |

MANIFEST|件=t14_mapping.md|映射刻=2026-12-13|模式=只读（test-1＋在册件引用）|对方事实源=distill_facts.md §①＋phase3_facts.md＋catalog|我方现状源=t13_census.md|指纹=见 t13_指纹台账