# distill_facts.md — 《战魂铭人》APK 蒸馏事实总表（S47・蒸馏子窗口）

状态：主体骨架落盘（消息6③第一次回报载体）。T13/T14 与 T9 全量审计续进中（第二次回报）。
纪律自证：APK 只读流式・⛔执行包内字节・⛔图像解码库（PIL/imageio=0 用）・⛔pip/网络（skill 仓审读只读原文除外）・⛔素材像素入任何交付物・test-1/D:\大纲 只读・写落点=s47_distill_win + 全局 skill 目录（批准件）。
件指纹（本件・六字段）：见文末 MANIFEST（脚本自印・⛔手抄）。

---

## ① 框架蒸馏事实表（T1-T5/T7/T10-T12・每条标【事实】/【推断】）

来源：s47_apk_study/{structure.md, pixel_facts.md, phase2_queue.md, phase2/phase2_facts.md}＋catalog.json 9334 唯一路径＋三期 phase3_facts.md。APK＝`D:/Games/202612041634122_com.chillyroom.zhmr.aligames.apk`（1 090 405 026 B・18 154 entries・Unity 2022.3.62f2【事实・533/533 一致】）。

### T1 选人三层
- 【事实】UIPrefab 148 件；选人相关具名件：AllHeroSelectUI・ExtraHeroSelectCanvas・HeroPortraitUI（立绘）・HeroSkinSliderUI/hero_<名>.prefab（34 个皮肤滑动条）・SelectSkinBoxUI・ModePickCanvas。
- 【事实】皮肤编码 `hero_<名>_<皮肤>`（hero_olivia_sailor 等）；Materials/Hero 26 个皮肤材质目录；BodyPrefab 内 hero_* 50＝46 基础角色＋4 武器/形态变体。
- 【推断】三层＝模式选（ModePickCanvas）→角色选（AllHero＋ExtraHero）→皮肤选（34 件滑动条轮播＋SelectSkinBox）；立绘走独立 HeroPortraitUI 通道。
- 【口径缺口】phase2 刀4 停手：RectTransform 数字树在 LZ4HC 压缩块内，布局坐标不可证（三期票未含 UI bundle 解析）。
- 映射向（详案候 T13/T14）：我方无"每皮肤一 prefab"轮播结构→皮肤选择可用数据驱动滑动条；立绘通道与头像通道分离值得学。

### T2 主题怪群
- 【事实】敌人命名 `<关卡主题>_<怪名>.prefab`；主题前缀 43 种，大项 jpn(26)/forest(26)/ger(21)/arab(20)/magic(19)/nordic(18)/west(16)/nw(16)/cn(11)/fireDance(10)/asura(8)；变体后缀 `_plus`/`_max`；BodyPrefab 374（全部角色/怪物骨架）；SpriteReference 615（每敌人/宠物一 .asset，与 BodyPrefab 一一对应【事实】）。
- 【推断】"每关卡一个主题怪群"；_plus/_max＝同主题强度变体档。
- 我方现状：monsters/ 50 件平铺（25 PNG＋.import），无主题分组、无变体档后缀。
- 原创命名提案（⛔挪用其主题专名）：按我方脉系世界观自命主题前缀（如往生脉/刀山脉各立词根），目录按主题分组＋`_strong`/`_elite` 类自创变体后缀——具体词根候 T13 普查后定，⛔现在拍名字进正典。

### T3 技能帧通道
- 【事实】技能演出命名 `<角色><动作>Release.prefab`（KatherineFireBallRelease_1_magician、AdiraUpSlashStyle3StoneProjectile_christmas）；SkillReleasePrefabs 569；`CommonSkillReleaseWithSpriteFrameAnim.prefab` 存在；CharacterEffects 155・GraphicEffects 2816・Sprites/effect 641。
- 【推断】技能＝骨骼动画＋逐帧 sprite 混合通道（CommonSkillReleaseWithSpriteFrameAnim＝逐帧通道存在为事实，混合方式为推断）；后缀编码变体（_1_magician 形态/_style3 风格/_christmas 节日皮肤）。
- 【口径缺口】phase2 刀3 停手：曲线采样点/序列帧数组在压缩块内，帧率帧数不可证。
- 我方现状：attack_tell.gd＋特效贴图，演出无 prefab 化。映射向：技能演出 prefab 化＋命名 `<角色><动作>_fx`（自创，⛔抄 Release 专名结构可但词根原创）。

### T4 音频两段式
- 【事实】音频 76 条：`boss_<主题>_start/loop.wav` 成对＋`level_<主题>_bgm.wav`＋`menu_<周年/节日>.wav`。
- 【推断】start/loop 两段式＝Boss 战标准结构（入场 sting→循环）。
- 我方现状候 T13 普查（boss 音频两段式 status）。映射向：boss 入场/循环分离约定＋主题级 BGM 命名式。

### T5 配置单源
- 【事实】Assets/ConfigData 46 个玩法配置（45 角色 .asset＋60 个 .xlsx 表名）；bundle 命名 `<资产名>_<32位hash>.bundle`；catalog 内 61 个 .psd 路径（源 psd 直接进包）。
- 【推断】配置单源＝xlsx 表→导出 .asset 双轨；角色贴图由 psd 逐层导出，非图集烘焙单卡。
- 我方现状：data.gd 单文件混装（:87 敌人表/:346 楼层表/:631 文案表同文件）。映射向：配置表化分单（角色/楼层/buff/文案各一源），data.gd 退为加载器——厚度候 T13。

### T7 鬼/渲染分层（草案核对见③）
- 【事实】渲染栈三件：SpriteGhost.mat＋SpriteGhostWithFade.mat＋spriteghost_half.shader（通用幽灵外观通道）；独立实体：fightghost.prefab（SeparatePrefabs）・ghost_adobe.prefab（BodyPrefab）・ancient_spirit.prefab（body_pet）；reviveEffectBattleGhost.prefab；AsuraXiuluodaoBattleGhostBuff.prefab。
- 【事实】possess/haunt/wraith＝0 命中（catalog 9334 路径重读复证）。
- 【推断】对方"幽灵"＝独立实体＋复活转化演出＋buff 状态修饰，非附身机制；我方 jie_shou 七态为自创。
- 我方现状：jie_shou_overlay.png＋T_BELL_GHOST hover（贴图级）vs 对方材质/shader 级——组织方式差异，功能等价【草案结论・引句已复核】。

### T10 前端流程完备度
- 【事实】ModePickCanvas（模式选）；IllustratedBookCanvas＋monsterIllustratedImage.spriteatlas（怪物图鉴·立绘槽）；lottie_json 3 件（shake_phone/swipe_right/twist_multi_angle＝引导手势动画）；UIPrefab 148；menu_<周年/节日>.wav（菜单节日音频）。
- 【推断】前端流程＝模式选→选人→选皮肤→局内→图鉴册＋lottie 手势引导层。
- 【口径缺口】刀4：布局坐标不可证。
- 映射向：我方有 icon_codex.png（图鉴图标）但无 IllustratedBook 级册子系统候 T13；引导层（lottie 三手势）我方无对应。

### T11 后端组织完备度
- 【事实】计数面：BuffPrefabs 148・SkillReleasePrefabs 569・BodyPrefab 374・Floor 156・SceneStuffs 699・SceneStuffPackages 498・BuiltInMesh 743・ConfigData 46・CharacterEffects 155・GraphicEffects 2816・SpriteReference 615。
- 【推断】后端组织＝buff prefab 化（状态修饰独立资产）、楼层主题化（Floor 156 对应 43 主题前缀族）、场景件库化（SceneStuffs＋Packages 双层）。
- 我方现状：buff＝player.gd _tick_buffs 内联；楼层＝dungeon.gd＋data.gd 楼层表；场景件无库化分层。
- 映射＋原创命名提案：buff 数据表＋效果资产分离（我方词根：`_buff`/`_state` 系自创）；楼层主题表化；场景件"散件包＋组包"双层——⛔挪用 BuffPrefabs/Floor/SceneStuffs 专名作我方资产名。

### T12 美术风格蒸馏（气质可测事实・⛔锁档・⛔图入盘）
- 【事实・对方壳层】PLTE 色数分布 17-256・常见 17-20・90 件带调色板・6 件用满 256 色；硬边无羽化；密度倍率族＝Android dpi 族（12/24/36/48/72/96/144，壳层专属非本体）。
- 【事实・对方本体（三期新）】unit_ 541 纹理：image_count/mip_count 全 1；宽档 257-512 主导 49.4%；尺寸分层＝敌小（192×64/288×160/480×560 级）/英雄中大（640×1068/852×1748 级）/皮肤中大（480×715×8/740×1000×6）/boss 最大（1552×2452）；宽条 32 枚（128×32＝4 格形态与我方 walk 条同构）；元数据众数区 216-240B。
- 【事实・我方实测（T6・见②）】可见 RGB 中位 5/p90 8；≥3 明暗阶零族件 82/117；密度中位 37.5%；半透明件 4/117（硬边二值面保持）。
- 【推断】对方气质＝色幅宽（17-20 常见档）＋本体大画幅分层＋壳层硬边；我方气质＝窄色幅（中位 5 色）＋32px 网格＋硬边。风格连续性三项（硬边/册内色/无抗锯齿）与我方 D4 实测一致，冲突面仅在色幅与明暗层。
- D7 大画幅修正案草案（⛔锁档）：对方英雄/皮肤画幅 640×1068-2004×2228 级→我方大画幅通道（ComfyUI 立绘槽）另档建议值域待批9试制判收；32px 网格纪律⛔套大画幅。
- ⛔ 本表零像素零图：全部为数字与规格事实。

---

## ② 我方像素实测基线（T6・批9试制前置・数据件=t6/t6_pixel_baseline.txt・118 行逐件六字段指纹）

测量法：纯标准库（zlib+struct 自写 PNG 解码・s46 decode_rgba 语义复刻）；口径＝D1 spr25 五口径（B3）/D2 色相族明度级数（hue//30×12 族・V 量化 10%・S≥0.15 彩色）/D3 V-15（alpha≥128 枚数/面积・阈值 25%）＋紧框/alpha 集。量域＝resources/texture 全仓 118 PNG（monsters 25・top 10・generated 83）。

### D1/D2/D3 现基线 vs 提案档（SPR47框架_v1 §二 对照）
| 维 | 现基线（T6 实测・事实） | 提案档 | 备注 |
|---|---|---|---|
| D1 色幅 | 可见RGB：全仓中位 **5**・p90 **8**・max 237（hero128_atlas 512×768 图集）；RGBA全中位 6/max 299；monsters **25/25 全≤10 色**；generated **82/83 ≤10 色**；top 3 件>25 色（图集/特效） | 战斗精灵 10→16 色档 | 对方锚＝壳层常见 17-20【事实】；本体刀5 色数分布缺（⑤-2） |
| D2 明暗层 | 色相族≥2阶中位 **1**；**≥3阶（中间调）零族件＝82/117（70%）**；max 4（hero128_atlas）。代表件：knight [2,1,1] 无中间调・goblin [3,1,1,1,1] 一族三阶・vampire [3,3,1] 怪群最富 | 每主材质≥2 明暗阶（底＋影＋rim 三阶可选） | 丑因①"单色阶为主・无中间调"定量坐实 |
| D3 密度 | 全仓中位 **37.5%**・p10 14.7%；**<25% 件＝16/117**；分组中位：monsters 49%（4/25<25%）・top 14.7%（5/9<25%）・generated 37.9%（7/83<25%） | 下限 25% 不动；试制≥30% 观察 | 低于下限件多为特效/稀疏件（浮游炮 3%・shadow 0%＝占位） |
| D4 边缘 | 半透明件 **4/117**；alpha 集主体⊆{0,255} 二值；反例＝动态瓦片.png（6 值渐变・semi 376px） | 不动（硬边纪律） | 二值面保持良好 |
| D6 帧数 | walk 横条 4 帧先例在册（monsters 横条件 2 件皆 4 帧）；top 横条帧数分布 {4,6,12,18}（特效条）＋256/384（瓦片条非角色帧）；hero128_atlas＝384 格（16×24） | 每动作帧数下限档 | 对方帧数档缺（⑤-1）；我方先例数在册 |

### 六字段指纹体例（自证）
- 逐件：`T6FP|<rel>|<bytes>B・<md5-8>・<sha256-8>・LF/TAB/CR=N/A・bin(mode・WxH)`（118 行全在册）。
- 口径缺口如实：bell_ghost_B.png bd=4 索引色→s46 解码器（bd8 限定）不可测，1/118；扩 bd4 解码纯 stdlib 可行为候裁（⑤-5）。
- 代表件指纹示例（脚本自印源）：monsters/knight.png＝236B・0e57ab1b・76db258f；hero128_atlas.png＝85459B・ce6f7409・6a9161ac。

---

## ③ ghost 草案核对差异表（T7・草案＝s47_ghost_study/ghost_facts.md・不可信稿→复核后）

复核法：catalog 直读重计（_raw_catalog_paths.txt 9334 行）＋test-1 引句逐条重读（只读）。

| # | 草案断言 | 复核结果 | 差异定级 |
|---|---|---|---|
| 1 | 关键词总表"118 条唯一路径" | 并集重计＝**119**（soul50+ghost31+phantom18+summon11+spirit5+attach4・无双关键词路径） | **差 1**：表头合计错，逐关键词计数全对 |
| 2 | possess/haunt/wraith＝0 | 重计 0/0/0 | 一致 |
| 3 | data.gd:87 jie_shou 条目 | 逐字一致（含 contract_range 42.0） | 一致 |
| 4 | data.gd:346 往生脉第4层 | 逐字一致 | 一致 |
| 5 | data.gd:631 文案 | 逐字一致 | 一致 |
| 6 | slug.gd:8-13 六常量 | 逐字一致（36/360/18/48/60/3） | 一致 |
| 7 | slug.gd:420-451 状态流转 | _tick_life_borrow 起 416・DORMANT@421・DISSIPATE@448 在引程内 | 一致（引程为代码段非函数首） |
| 8 | slug.gd:483-495 _enter_life_borrow_possessed | def@483 | 一致 |
| 9 | player.gd:498-589 三信号处理 | started@498・shortened@508・ended@520・_sync_life_borrow_sprite@563 | 一致 |
| 10 | 三档阈值 youth≥241/middle121-240/old≤120 | player.gd:555-560 阈值逐字一致 | 一致 |
| 11 | game_main.gd:6023-6030 exorcise＋:6026 边界检查 | def@6023・`not in ["POSSESSED","RELEASE"]`@6026 | 一致 |
| 12 | assets.gd:49 游魂聚合体 96x192 3×6 格 32px | 逐字一致；与 T6 实测 generated/虫群2.png 96×192・18 格交叉自证 | 一致 |
| 13 | "三档返回同一 SpriteFrames（SPR44 裁定）" | _sync_life_borrow_sprite@563 未展开逐读 | **未核**（低风险・不影响差异定级） |
| 14 | dex/il2cpp 扫描口径漏洞自报 | 与主理人票口径一致（IL2CPP 已知无效→如实报） | 一致 |

结论：草案可信度高，唯一硬差异＝#1 表头 118→**119**；9 处代码引句全部坐实。

---

## ④ skill 审读与安装清单（T8・作者亲点面）

审读件＝skill_audit/audit_sheet.md（100 skill 全 SKILL.md＋脚本逐字读毕・执行面 grep 扫描 0 命中记录在册）。本窗复核：4 处高危引文逐字坐实（never-block L9/L11/L14・make-bot-ui L89 curl|sudo・L57 0.0.0.0 绑定・poteto-mode L76/L80・implement L15 自动 commit）。

| 判定 | 件数 | 处置 |
|---|---|---|
| **装** | 63 | **已装 62**（install_t8.py・REFUSE-OVERWRITE 预检通过・目标 ~/.qoder/skills/ 28→90 件・逐件 SKILL.md 六字段指纹入 install_manifest.txt・总文件 114） |
| 装-跳过 | 1 | pstack/tdd 与 skills-main/tdd 撞名→取带确认门版（skills-main・已装），pstack 版跳过候裁（⑤-3） |
| **改造后装** | 18 | 未装・候批：改造点逐件在册（audit_sheet §3②：路径改写/加作者确认门/去 poteto-mode 依赖/去 Cursor 绑定）；含 6 件自动 git commit/push 指令件（implement/implement-spec/prototype/wayfinder/setup-pre-commit/scaffold-exercises*） |
| **不装** | 19 | 理由在册（audit_sheet §3①逐条附冲突原文）；核心＝never-block 系（与「方向级要问我」正面冲突）・make-bot-ui（执行面最危险：curl\|sudo＋提权＋公网绑定）・Cursor/TS/Claude-CLI 绑定件 |

高危可疑件（审读记录・未执行）：make-bot-ui 🔴・poteto-mode 🔴・never-block 🔴（三件均判不装）；statechart 🟠（改造件・mise 网络安装面）。
Qoder 兼容备注：disable-model-invocation/paths 键支持未知→"仅斜杠调用"件装入后可能变模型可调用；本批 62 件 principle-* 系内容温和（审读表判定影响可控），wizard 类敏感件在改造批（未装）故风险未入盘。
salvage 备注：git-guardrails 拦截清单（push/reset --hard/clean -f/branch -D/checkout ./restore .）与在册纪律同向→建议手动纳入项目纪律文本（候主理人裁・⛔本窗不擅自改 test-1）。

---

## ⑤ 开放问题（候主理人裁）

1. **D6/刀2 帧数档缺锚**：unit_ 533 束 image_count 全 1（phase3 已证）→动画帧纹理在 hero_(86)/skill_(61)/player_(36)/boss_(46) 束（票面范围外・7056 总束只覆盖 7.6%）。是否另票扩束解析？
2. **刀5 本体色数分布缺**（D1 对方锚只有壳层 17-20）：需像素解码授权（ETC2 解码・只统计不复制）。phase3 另证 91/541 纹理像素内联于 SerializedFile（byte_size 1288B-3.8MB）＝潜在低成本路径，但解码仍禁・候票。
3. **tdd 撞名处置**：现取 skills-main 版（确认门契合纪律）。若需两版并存→改名改造候批。
4. **改造 18 件时机**：本批只装净件；改造批（18 件路径/确认门/依赖改写）是否本轮做、做完即装？
5. **bell_ghost_B.png bd=4**：T6 唯一不可测件（1/118）。扩 bd4 纯 stdlib 解码器成本小，是否补测？
6. **git-guardrails 拦截清单 salvage**：是否纳入项目纪律文本（写 test-1 需授权）。
7. **ghost 草案 §⑥ 开放问题 1-6**（对方附身真实载体/jie_shou 重构/三阶段视觉落地/游魂关系显式化/清场时序边界/fightghost 头测量）仍候裁——超本窗授权，原样上呈。
8. **UI bundle 布局坐标**（T10/T1 深层）：刀4 停手面，需三期同式 LZ4 解析授权扩到 UI bundle（38 件）才可证。

---

## 附：三期 phase3 摘要（票面另件 phase3_facts.md 已落盘）

停手闸未触发・全量通过：533/533 unit_ 束零错・541 Texture2D 逐对象字节对账精确・手证 224B hexdump（ashigaru 480×686・completeImageSize 330240＝120×172 ETC2 块×16B 交叉自证）。数字分布：宽 257-512 主导 49.4%・image_count/mip_count 全 1・尺寸分层敌小/英雄中大/boss 最大（1552×2452）・宽条 32 枚。口径缺口 6 条在册（phase3_facts §四）。

MANIFEST|件=distill_facts.md|产出=手写体＋脚本自印指纹（⛔手抄）：本件六字段指纹登于同目录 `distill_facts_指纹.txt`（stamp 脚本落盘・登账后本件字节不再变动）