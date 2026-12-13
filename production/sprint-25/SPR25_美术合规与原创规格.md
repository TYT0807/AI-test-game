# SPR25 美术合规与原创规格（只读评估稿）

> **状态**：评估稿，供用户拍板；**不立项、不动仓库**。本稿不修改任何 `.gd` / PNG / 文档，不生成图片，不 commit，未联系其他成员。
> **审计范围**：`resources/texture/` 下全部 **88 个 PNG**（根 8 + `generated/` 59 + `monsters/` 21），另附越界发现（音频 / 字体 / 插件 / 命名层）。
> **判定依据（仅此五类）**：`玩法说明.md` 自述、文件名、IHDR 实读尺寸、`scripts/assets.gd` 的 rect 常量与切片逻辑、ViewImage 实读图。**不作法律结论**，「是否构成侵权 / 是否可保留」由使用者自行判断。
> **复核基线**：HEAD `4b96035`，工作树干净；Godot 4.7.2 `gl_compatibility`；`default_texture_filter=0`（Nearest）、`snap_2d_transforms_to_pixel=true`；`W.png.import` 等 8 个 `.import` 只映射路径+参数、不嵌源图 md5。

## 0. 结论速览

| 项 | 结论 |
|---|---|
| 分类计数 | **A 必须替换 3 / B 可保留 79 / C 需核实 6**，合计 88 PNG |
| 必须替换图集 | `W.png`(160×288)、`源石虫.png`(96×192)、`浮游炮.png`(384×32) |
| **换图不改代码是否成立** | **成立，但仅限「只换图、不改名、不改命名层」**。三条硬前提见 §2.3；一旦同时推进「原创剧情 + 全量改名」即**不成立**（会碰 `FLOOR_THEMES` / `FLAVOR` 冻结表 → 触发 E1 与冻结清单重定） |
| 最大隐藏风险 | 不在 PNG，而在**命名层**：「源石 / 源石虫 / 浮游炮」渗透进标题、遗物、楼层主题、`FLAVOR` 74 条键文案、`data.gd` 注释（§5） |
| 待拍板 | 见 §7，共 6 项 |

## 1. 合规分层清单

### 1.1 A · 必须替换（3）

| 文件 | 实读尺寸 | 判定依据 | 说明 |
|---|---|---|---|
| `W.png` | 160×288 | 文件名 `W`；`玩法说明.md:136` 自述「原版素材：W」；`assets.gd:5,39-46` 注释「W 图集」+ `W_ROW_*`；ViewImage 实读为浅色头发 / 红黑主色人形角色、5×9 格 | 明确含第三方商用角色命名与造型 |
| `源石虫.png` | 96×192 | 文件名「源石虫」；`玩法说明.md:1,53,136` 标题《源石虫清剿战》/「原生源石虫（游戏本体）」/「原版素材：源石虫」；`data.gd:5,7` 注释「原版源石虫（保留本体）」；`assets.gd:6,48-55`；ViewImage 实读为 3×6 格虫形图集 | 明确含第三方商用敌对单位命名与造型 |
| `浮游炮.png` | 384×32 | 文件名「浮游炮」；`玩法说明.md:106,132,136`「浮游炮升级」「双浮游炮」「原版素材：浮游炮」；`assets.gd:7,91-94` 帧区注释；ViewImage 实读为 8 组重复的小型红黑浮游体 | 明确含第三方商用角色标志性装备命名 |

**复核后新发现（A 类但非 PNG，属命名 / 剧情层，另立）**：

- 游戏标题 `玩法说明.md:1`《源石虫清剿战》；`:53` 小节名「原生源石虫（游戏本体）」；`data.gd:7` 注释「原版源石虫（保留本体）」。
- `玩法说明.md:118,120,128`「源石共鸣」、`data.gd:289` `"源石共鸣 · 爆发"`、`:384` `"shrine/ore_upgrade": "源石淬炼…"`、`:432` `"relics/drone": "双浮游炮…"`、`:103` `FLOOR_THEMES[4]["name"]="源石矿脉"`。
- `玩法说明.md:30` 楼层主题「源石矿脉」；`data.gd:218,222,274,277,315-323,360` 多处「源石」货币 / 文案。

> 这些是**文字**不是贴图；是否一并改为原创术语，直接决定「换图不改代码」能否成立（§5、§7）。

### 1.2 B · 可保留（79）

**B1 · CC0 Tiny Creatures（21）**：`玩法说明.md:137-138` 自述「来自公共素材包 Tiny Creatures（作者 Clint Bellanger，CC0 1.0 公共领域，可商用、无需署名），https://opengameart.org/content/tiny-creatures ，从 16×16 图集裁切后按 2× 最近邻放大到 32×32」。IHDR 实读 20 张 32×32 + `shadow.png` 20×8；`MONSTER_NAMES`(21) 与 21 文件逐一对齐、无孤立无缺失。清单（`resources/texture/monsters/`）：

`beholder.png`, `demon.png`, `dragon.png`, `faerie.png`, `flameskull.png`, `goblin.png`, `imp.png`, `knight.png`, `minotaur.png`, `mush.png`, `ogre.png`, `orc.png`, `plant.png`, `shadow.png`, `skeleton.png`, `skeleton_king.png`, `slime.png`, `vampire.png`, `wolf.png`, `wraith.png`, `zombie.png`

**B2 · 自绘 `generated/`（S25 快照 58 枚・现读盘上 83 枚）**：`玩法说明.md:139` 自述「自绘素材」；`GEN_NAMES` **现读登记 76 项**（块为 `assets.gd:109..140`・去重后仍 76・表内 76 枚盘上全在。本稿原文「`assets.gd:109-132` 登记 56 项」已腐烂：块尾实为 `:140`）；另有 `cellar_bg.png`(`menu.gd:40` 直接 load) **未登记但有加载点**、`prop_vine.png` **未登记且零加载点＝待补登记**。

> 🔴 **S46 第九轮・票-2 订正（只改标注、文件不动）**：本行原文称 `prop_vine.png`「(`boss.gd:261` 路径复用) 未登记但被显式引用，**非孤立资产**」——**该锚已失效、断言作废**。现读坐实：`boss.gd:259` = `_start_next_warden_attack(0)`、**`:261` = 空行**、`:262` = `func _warden_on_active_start()`，均与藤蔓无关；全仓 `prop_vine` 字面在 `.gd/.tscn` 里只剩 `boss.gd:782` **一条注释**（`# 全向阻挡藤蔓：复用既有 prop_vine 生成路径`）。⇒ **正是这句失效断言替一个运行期缺陷担保了存在性**：`Assets.g("prop_vine")` 因不在 `GEN_NAMES` 而恒为 null（`assets.gd:187-188` `return gen.get(name)`、`gen` 唯一写入点 `:158` 只遍历 `GEN_NAMES`），而 `prop.gd:25 collision_layer = 1`（含 vine）、`:39` 无 null 兜底、`data.gd:746 "vine": {"hp":2,"solid":true}`、生成点 `game_main.gd:5341`／`boss.gd:785` ⇒ **藤蔓是一堵玩家看不见、但挡人挡弹的实体墙**。补登记走正式批次（`assets.gd` 在 `SPR21-FROZEN.md5:3`），本订正⛔ 改代码。
> 一并澄清历史噪音：`SPR10:26` 与 `SPR12:54` 记过的「藤蔓隐形＝未 `--import`、已闭环」修的是**导入缺失**，与本轮的**登记缺失**是两个不同成因，⛔ 拿旧闭环当本轮结论。

IHDR 全部 RGBA8。下方清单为 S25 快照（58 项，即原文「59 项中扣除 `虫群2.png` 归 C」）；**盘上另有 25 枚未列入本清单**：`wpn_bw_*` 14 枚 ＋ `wpn_zhushan/liechi/guanglei/fushe` 4 枚 ＋ 形态族 6 枚（`wpn_ml_cleaver/wpn_ml_needle/wpn_sh_bulwark/wpn_sp_thorn/wpn_th_kunai/wpn_wd_whisper`）＋ `虫群2.png`。

`boss_prism_core.png`, `boss_prism_death_shard.png`, `boss_prism_shard.png`, `cellar_bg.png`, `chest_closed.png`, `chest_open.png`, `door_closed.png`, `door_open.png`, `icon_affix_armor.png`, `icon_affix_boom.png`, `icon_affix_death.png`, `icon_affix_mender.png`, `icon_affix_ranged.png`, `icon_affix_shield.png`, `icon_affix_swift.png`, `icon_chain.png`, `icon_codex.png`, `icon_crit.png`, `icon_dice.png`, `icon_guard.png`, `icon_mod_barren.png`, `icon_mod_glass.png`, `icon_mod_overload.png`, `icon_mod_rage.png`, `icon_mod_silent.png`, `icon_mod_swarm.png`, `icon_pierce.png`, `icon_resonance.png`, `icon_suffix.png`, `icon_venom.png`, `merchant_0.png`, `merchant_1.png`, `merchant_2.png`, `pedestal.png`, `prop_barrel.png`, `prop_barrel_hit.png`, `prop_pillar.png`, `prop_spike.png`, `prop_totem.png`, `prop_vine.png`, `relic_bigbullet.png`, `relic_bounce.png`, `relic_drone.png`, `relic_eye.png`, `relic_fang.png`, `relic_frost.png`, `relic_heart.png`, `relic_mag.png`, `relic_radar.png`, `relic_thorn.png`, `secret_wall.png`, `stairs.png`, `wpn_arc.png`, `wpn_launcher.png`, `wpn_railgun.png`, `wpn_rifle.png`, `wpn_shotgun.png`, `wpn_swarm.png`

> 🔴 **S46 第九轮・票-2 标注（只改标注、文件不动）**：上列 `wpn_launcher.png`／`wpn_railgun.png`／`wpn_rifle.png`／`wpn_shotgun.png` **四枚＝零加载点・历史武器方案残留・⛔ 当现役素材引用**。判据（可 grep 字面锚）：`grep -rn "wpn_shotgun\|wpn_rifle\|wpn_railgun\|wpn_launcher" scripts/ scene/` → 空；四枚均不在 `GEN_NAMES`；`git ls-files` 逐枚 tracked=YES（已入库、非未提交残留）。命名判据亦支持"残留"：这四枚是西式枪械名，不在任何一代武器池里。**现役武器池**＝`wpn_zhushan/liechi/guanglei/fushe` ＋ `wpn_bw_*` 14 枚 ＋ 形态族 6 枚 ＋ `wpn_arc`/`wpn_swarm`。⇒ 本标注只改在册口径；**删除或归档须作者另行点头**，本条⛔ 构成删除授权、⛔ 授权动 `resources/**`。

> **B 类附带核实项（不改变 B 归类）**：`玩法说明.md:139` 声称 `_tools/gen_assets.py`、`gen_assets2.py` 可重生成，但工作树 `_tools/` 下仅有 7 个 `spr18/spr19_*` 辅助脚本，**这两个生成器文件不存在** →「可重生成」口径当前无法复验（见 V1）。

### 1.3 C · 需核实（6 PNG + 4 越界项）

| 文件 / 项 | 实读尺寸 | 待查原因 | 核实方式 |
|---|---|---|---|
| `generated/虫群2.png` | 96×192 | 位于 `generated/` 却用中文名；图集结构（3×6 格 32px、第 5 行共用死亡帧）与 `源石虫.png` 同源；`玩法说明.md:139` 自绘清单未逐名列出；`assets.gd:12` 以 `T_ENEMY2` 直接 preload、`validate.gd:6` `KNOWN_ATLAS=["slug","enemy2"]` | 查该文件首次入库提交；与 `源石虫.png` 逐像素比对；向使用者确认生成来源 |
| `爆炸特效.png` | 240×48 | `玩法说明.md:136` 归入「原版素材」但未标来源；ViewImage 实读 5 帧橙色爆焰 / 烟点，**无角色造型** | 确认是否与 A 类出自同一未署名原版包；无法确认则随第二批贴膜覆盖 |
| `瓦片.png` | 64×64 | 同上；实读 4×4 格地板 / 墙 / 危险 / 线缆 / 空洞，**无 IP 元素** | 同上 |
| `动态瓦片.png` | 64×96 | **未被 `玩法说明.md:136`「原版素材」清单列出**（该行列 6 项，漏此张）；实读警报灯 / 屏幕 / 木箱工业道具，无角色 | 补记来源；确认与 A 类是否同包 |
| `道具ui.png` | 64×80 | 归入「原版素材」但未标来源；实读 12 枚通用图标（时钟 / 脸 / 靴 / 耳 / 钻 / 兔 / 卡 / 箱 / 炸弹 / 书 / 金币），**无 IP 元素** | 同上；注意 `HP_BAR_RECT`(16,1,48,14) 为**定义但未引用**的常量 |
| `icon.png` | 512×512 | 🔴 **S46 第九轮・票-2 标注：判定为「Godot 模板残留」**（现读 `project.godot:16 config/icon="res://icon.svg"`・启动图标走的是 svg、与本件无关；`grep -rlw "icon.png" --include=*.gd --include=*.tscn --include=*.tres --include=*.godot scripts scene tests tools production addons project.godot` → 空）；无任何代码引用；ViewImage 实读为**模糊渐变色块、非像素风**，与全项目 32px 最近邻口径不符；来源未声明——**成因即 Godot 新建工程默认图标**，非本项目美术产出 | 已判孤立资产；删除或替换由使用者点头（本稿⛔ 删、⛔ 动 `resources/**`） |

| 越界项（非 PNG，不占 88 计数） | 事实 | 核实方式 |
|---|---|---|
| V1 生成器缺失 | `_tools/gen_assets.py` / `gen_assets2.py` 在工作树不存在 | 查 git 历史是否曾入库 / 是否在 `_backup/` |
| V2 音频 14 个 | `resources/audio/`：`1-27/1-28/1-29 Journey of the Prairie King*.mp3` 3 首 + `Cowboy_*.wav` / `cowboy_*.wav` 11 个；`玩法说明.md:136` 仅写「BGM/音效（项目自带）」，`assets.gd:14-37` 全部引用 | 核对音源许可与出处；不在本稿替换范围 |
| V3 字体 | `resources/font/IPix.ttf`（`assets.gd:140` load），来源未声明 | 核对字体许可 |
| V4 插件 | `addons/phantom_camera/`（`project.godot` autoload），第三方插件 | 核对其附带 LICENSE |

## 2. 替换规格（换图不改代码）

### 2.1 逐图集硬规格（文件名、尺寸、格式逐字不变）

| 图集 | 新图尺寸 | 格数 / 帧布局（**逐字沿用 `assets.gd`**） | 透明 / 色型 | 朝向 | 像素口径 |
|---|---|---|---|---|---|
| `W.png` | **160×288** | `W_CELL=32`；5 列 × 9 行。**仅第 0–3 列为动画帧**（`_row_rects()` 取 col 0,1,2,3）；`idle`=行2 col0-1；`walk_down`=行0、`attack`=行1、`walk_up`=行3、`walk_side`=行6、`die`=行8 各 4 帧；**行 4/5/7 与第 4 列代码不读取，须保留为全透明** | RGBA8、alpha=0 背景（`.import` `fix_alpha_border=true` / `mipmaps=false`） | 俯视角四向：行0 朝下、行3 朝上、行6 朝侧（朝右，代码做水平翻转）、行1 攻击、行8 倒地 | 32px 单元、硬边 1bit 轮廓、最近邻；`default_texture_filter=0` |
| `源石虫.png` | **96×192** | `S_CELL=32`；3 列 × 6 行。行0 `RUSHER` / 行1 `BRUTE` / 行2 `SPIT` / 行3 `ELITE`(亦供 `boss`) / 行4 `BOMBER` 各 3 帧行走；**行5 `GIB` 为全体共用死亡 3 帧**。`data.gd:8-22` 按 row 取图，行0 还供 `splitter`/`mini` 复用 | 同上 | 俯视，头朝右 / 前；每行须保持可区分的轮廓与色相（红 / 黑 / 紫 / 灰 / 橙），因敌人靠 row 与 tint 辨识 | 32px 单元；`FLOOR_THEMES[*].tint` 会整体染色，故**每行主体用中性明度 + 单色相**，避免 tint 后糊成一片 |
| `浮游炮.png` | **384×32**（不得缩小） | 代码只读 **x∈[0,64)**：`TURRET_FRAME_A=Rect2(2,1,12,30)`（大炮体）、`TURRET_SHOT_RECT=Rect2(34,2,12,18)`（子弹，`bullet.gd:64`）、`TURRET_FRAME_A2=Rect2(50,1,12,30)`（小炮体）；`upgrade_panel.gd:230` 用 `FRAME_A`。注释称「48×32 单元格内」，实图 384=8×48 为重复图样，**x≥64 代码不读，可全透明** | 同上 | 小型悬吊体；三个 rect 为**细长竖条**，主体须落在 x=2–14 与 x=50–62、y=1–31 | 12×30 / 12×18 硬边像素；**绝不可改动这三个 Rect2 数值** |

**C 类若一并覆盖（可选，规格同样逐字不变）**：`爆炸特效.png` 240×48（`BOOM_FRAME=48`，5 帧：spark 帧0-1 / blast 帧2-4；`toxic_cloud.gd:38` 取帧4、`game_main.gd:1885` 取帧0）｜`瓦片.png` 64×64（`texture_region_size=Vector2i(16,16)`，`TILE=16`；`TILE_FLOORS`(5) / `TILE_HAZARD` / `TILE_CABLE` / `TILE_TRIM` / `TILE_WALL` / `TILE_VOID` 共 10 格坐标不得挪动，`WALL_COORD` 还挂碰撞多边形）｜`动态瓦片.png` 64×96（2×6 格 32×16；`DYN_CRATE`(y=80) / `DYN_ALARM`(y=0) / `DYN_SCREEN`(y=64) 各 2 帧）｜`道具ui.png` 64×80（`ICON_RECTS` 12 个 Rect2 逐字固定，4×5 格 16px）｜`icon.png` 512×512（无引用，若替换须改为像素风并保留 RGBA8）。

### 2.2 调色板口径（全 3 张统一）

- 索引色感、每图 ≤16 色；纯透明底、无半透明羽化、无抗锯齿（`IPix.ttf` 同款硬边气质）。
- 全局底色压低：矿灰 `#2B2B33`、岩褐 `#4A4038`、灯锈橙 `#C2723A`、冷青 `#5F8C86`、骨白 `#DCD5C4`；**禁用高饱和正红 + 纯黑 + 浅色长发**组合（见 §3.5）。
- 高亮只用「矿灯」一种暖色，不引入发光魔法色；`FLOOR_THEMES[*].tint`（`data.gd:103-108` 8 组 Color）运行时叠加，故新图**主体不得自带强色偏**。

### 2.3 「换图不改代码」三条硬前提（缺一即破）

1. **文件名逐字不变**（含中文 `源石虫.png` / `浮游炮.png` / `动态瓦片.png` 等）；`assets.gd:5-12` 的 `T_*` preload 路径、`menu.gd:40`、`data.gd` 的 `atlas="slug"/"enemy2"` 全部不改。
2. **尺寸 / 色型逐字不变**（IHDR 见 §2.1），RGBA8 透明底；`.import` 仅映射路径与参数、不含源图 md5，**同尺寸覆盖无需改任何 `.import`**。
3. **行列坐标与 rect 常量逐字不变**：不得重排帧序、不得增删行列、不得改 `W_CELL/S_CELL/BOOM_FRAME/ICON_RECTS/DYN_*/TILE_*/TURRET_*`；不得增删 `GEN_NAMES`(56) / `MONSTER_NAMES`(21) / `KNOWN_ATLAS`(2)。

> **不成立的情形**：若同时把「源石 / 源石虫 / 浮游炮」文案改成原创术语，会碰 `FLOOR_THEMES`(8 项) 与 `FLAVOR`(74 条键前缀)、`玩法说明.md`、README → 属**数据表改动**，必然触发 `.gd` 修改、E1 确定性复核与冻结清单重定。此路径须另立项，不在「换图不改代码」口径内。

## 3. 原创视觉方向（承接「废弃矿窟 · 六道卷 · 人间道」）

1. **存在即被看见，代价是磨损**：角色 / 怪物不是「英雄与敌人」，是**在矿道里被灯光照到才显形的东西**；轮廓边缘允许缺失、断裂、被暗部吃掉一角，不做完整闭合描边。
2. **实用主义，不抒情**：延续 `production/sprint-23/SPR23_设计实稿.md:162` 定下的「废弃矿窟的实用主义」——短句、功能性、只陈述状态。视觉同理：工装、矿灯、编号牌、修补痕迹，**不加披风 / 徽章 / 翅膀 / 光环等身份符号**。
3. **汪曾祺式的克制 + 拒绝温情**：允许搪瓷缸、一截麻绳、一盏歪掉的灯这类**生活实物**，但只作为道具质感，不组织成叙事镜头、不做暖色柔光、不做角色特写；整体干燥、平直、不煽情。
4. **人间道的代价可视化**：`被看见 / 被记住 / 被爱` 三态用**极轻的视觉差**表达（灯照到的亮一档 / 编号牌多一道刻痕 / 影子少一块），绝不用大特效；「皆有代价」靠**越被记住越缺损**表达，而非增益特效。
5. **明确排除条款**：**不得与《明日方舟》任何角色的造型、配色、标志性元素相似**——禁用浅色长发 + 红黑主色、禁用角 / 尾 / 十字星瞳、禁用「W」字样与字母标识、禁用源石结晶 / 橙黑病蚀纹、禁用浮游炮的环形悬浮阵列、禁用制服与三角徽记。主角改为「矿灯记录员」，敌人改为「矿屑 / 塌方残留物」。

### 3.1 造型锚点

| 对象 | 锚点 | 对应行 / 帧 |
|---|---|---|
| 主角（替 `W.png`） | 矮身工装、胸前**方形矿灯**（唯一光源色）、头戴无字护目帽、腰挂空白编号铜牌；**无长发、无角、无披风**；走路灯影前后摆，攻击是「举灯照」不是举枪 | W 行 0/3/6/1/8 |
| 敌人（替 `源石虫.png`） | **矿屑聚集体**：碎石、断镐头、塌方木屑被看不见的东西推着走；靠轮廓区分 5 种变体（碎 / 块 / 酸蚀 / 巨岩 / 将散），不用昆虫足与甲壳；死亡帧为**散落成普通碎石** | S 行 0–4 + 行 5 |
| 浮游体（替 `浮游炮.png`） | **悬吊的矿灯残件 / 测风片**，非武器化无人机；细长竖条内是锈铁片 + 一点灯芯光；子弹帧为一粒掉落矿砂 | 三个 `Rect2` |
| 环境（替 `瓦片/动态瓦片`） | 枕木、道钉、渗水、缆线、木箱、老式仪表屏；无 logo、无文字 | `TILE_*` / `DYN_*` |

### 3.2 配色方向

主色 **矿灰 `#2B2B33` / 岩褐 `#4A4038` / 骨白 `#DCD5C4`**；唯一暖色 **灯锈橙 `#C2723A`**（只给矿灯与爆焰）；唯一冷色 **巷道青 `#5F8C86`**（只给阴影与危险格）。8 组 `FLOOR_THEMES[*].tint` 在此低饱和基底上叠加才不脏。

## 4. 生图提示词模板（中文，可直接用；本稿不实际生图）

> 通用后缀（每条都接）：`…纯透明背景，RGBA8，硬边像素，无抗锯齿无羽化，索引色 ≤16 色，仅供 2D 俯视角游戏 sprite sheet；不得出现任何文字、字母、logo；不得与《明日方舟》任何角色的造型、配色或标志性元素相似（禁浅色长发红黑配色、禁角/尾/源石结晶、禁制服徽章）。`

| 图集 | 提示词（含尺寸 / 构图约束） |
|---|---|
| `W.png` | `160×288 像素 sprite sheet，5 列×9 行每格 32×32。画一个矮身矿工「矿灯记录员」：无字护目帽、褪色工装、胸前方形矿灯（唯一暖橙光）、腰挂空白编号铜牌；无长发、无角、无披风、无武器。仅在第 0–3 列绘制动画帧，第 4 列与第 4/5/7 行保持全透明。行0 朝下走4帧、行1 举灯照4帧、行2 站立2帧(col0-1)、行3 朝上走4帧、行6 朝右走4帧、行8 倒地4帧。矿灰/岩褐/骨白为主，灯锈橙点缀。` + 通用后缀 |
| `源石虫.png` | `96×192 像素 sprite sheet，3 列×6 行每格 32×32。画「矿屑聚集体」：碎石、断镐头、塌方木屑被无形之力推着移动，不是昆虫、无足无甲壳无复眼。行0~行4 各 3 帧行走，5 行主体轮廓与色相须互不相同（碎屑/整块/酸蚀/巨岩/将散）；行5 三帧画「散落成普通碎石」的共用死亡帧。俯视角，头朝右，主体中性明度+单色相，避免被运行时整体染色后糊成一片。` + 通用后缀 |
| `浮游炮.png` | `384×32 像素横向 sprite sheet，8 组 48×32 重复图样；仅 x=0–64 区间需实画，其余全透明。在 x=2–14、y=1–31 画一片悬吊的锈铁测风片/矿灯残件（细长竖形，有一点灯芯暖光）；x=34–46、y=2–20 画一粒掉落的矿砂作为弹丸；x=50–62、y=1–31 画同款更小的残件。非无人机、非炮管、无环形阵列、无发光魔法色。` + 通用后缀 |
| `爆炸特效.png`（可选） | `240×48 像素，横向 5 帧每帧 48×48：帧0-1 灯芯迸出的极小火星，帧2 中爆，帧3 大爆（矿灰扬尘+锈橙，不做魔法光环），帧4 散去的一撮灰点烟雾。纯透明底。` + 通用后缀 |
| `瓦片.png`（可选） | `64×64 像素 tile sheet，4×4 格每格 16×16：地板(0,0)(1,1)(1,2)(0,1)(0,2)、危险格(2,1)、缆线(2,2)、收边(2,3)、墙(3,2)、空洞(3,0)。枕木、道钉、渗水、锈蚀缆线、砖墙；格位置严格固定，无文字无 logo。` + 通用后缀 |
| `道具ui.png`（可选） | `64×80 像素 UI 图标 atlas，4×5 格每格 16×16，12 枚通用道具图标按固定坐标排布：时钟/空白脸谱/圆点/靴/耳/菱形/兔/卡片/木箱/炸弹/书/金币。矿灯色调、硬边 1px 描边、纯透明底；无角色无文字。` + 通用后缀 |

> `动态瓦片.png` / `icon.png` 属 C 类且 `icon.png` 无引用，**暂不出提示词**，待 §7 拍板后再补。

## 5. 命名与登记影响

| 对象 | 处置 | 理由 |
|---|---|---|
| `assets.gd:5-12` `T_*` 常量**路径与常量名** | **可保留（建议不改）** | 换图不改代码的核心：路径逐字不变即可；改注释里的「W 图集 / 源石虫图集 / 浮游炮帧区」属 `.gd` 改动，纯文字但会动冻结快照 md5，建议不动 |
| `assets.gd:109-132` `GEN_NAMES`(56) | **禁止改** | 历史事故：新增资源漏登记 → `Assets.g()` 返回 null → 静默白框（`icon_codex`）。本次**不新增 PNG**，无需登记；不得扩表 |
| `assets.gd:102-107` `MONSTER_NAMES`(21) | **禁止改** | 与 `monsters/` 21 文件逐一对齐，B 类保留 |
| `validate.gd:6` `KNOWN_ATLAS=["slug","enemy2"]` | **禁止改** | `data.gd` 的 `atlas` 值依赖它；改则自检门失效 |
| `ACTION_DEFS`(18) / `CODEX_KINDS`(6 类) / `FLOOR_THEMES`(8) / `FLAVOR`(74 键前缀) | **禁止改（冻结规格）** | 主理人冻结口径：不得扩表、不得随意改名。这也是「原创剧情 / 全量改名」必须另立项的原因 |
| `玩法说明.md:136` 素材声明 | **必须改（文档，非代码）** | 现状写「原版素材：W、源石虫、浮游炮、爆炸、瓦片、道具 UI（项目自带）」且**漏列 `动态瓦片.png`**；替换后须改写为「原创 / AI 生成图集」并补齐 7 张根图集清单 |
| `玩法说明.md:137-139` CC0 与自绘声明 | **可保留** | CC0 来源事实属实；但 `:139`「`_tools/gen_assets.py`、`gen_assets2.py` 可重生成」需按 V1 核实后订正 |
| `README.md` | **可保留（建议加一行）** | 现 README 无素材声明；如需对外说明可在「说明」节加一句来源口径，不改工程约定与冻结描述 |
| `.png.import` × 8 | **禁止改** | 同尺寸同格式覆盖时 Godot 自动重导入 `.godot/imported/`（gitignored），`.import` 无需变动 |
| `icon.svg` / `project.godot` | **禁止改** | 与本次贴图替换无关 |
| 游戏标题 /「源石」「浮游炮」等文案 | **待拍板（§7）** | 属命名层，改则破「换图不改代码」，且触碰 `FLOOR_THEMES` / `FLAVOR` 冻结表 |

## 6. 顺序与回滚

### 6.1 分批建议：**先试点 3–5 张，不全量**

| 批次 | 内容 | 验收方式 |
|---|---|---|
| **P0 基线** | 只读留档：8 张根图集 + 3 张 A 类取 md5 与截图；确认 HEAD `4b96035`、冻结 `SPR21-FROZEN.md5` 34/34 现状 | `git status --short` 为空；记录基线供回滚比对 |
| **P1 试点（推荐 1 张）** | 只换 `源石虫.png`（结构最简单：3×6、无四向朝向、无细长竖条 rect） | ① IHDR 96×192 RGBA8 复核；② `validate.gd` 自检通过、无 `push_warning 素材加载失败`；③ 逐行核对 5 种敌人 + 共用死亡帧可见且不串帧；④ E1 同 seed `[SMOKE-META] fingerprint` 与基线一致（**禁用 `SMOKE_DAILY`**，README:38） |
| **P2 主图集** | 换 `W.png` | 逐动画验 `idle/walk_down/walk_up/walk_side/attack/die` 六组不串帧、第 4 列与行 4/5/7 全透明；截图比对四向朝向 |
| **P3 最易错** | 换 `浮游炮.png` | 验三处：`turret.gd` hover 两帧、`bullet.gd:64` 弹丸、`upgrade_panel.gd:230` 面板图标；**重点确认宽度仍 384 且 x≥64 透明不误裁** |
| **P4 可选** | C 类 4 张（`爆炸特效/瓦片/动态瓦片/道具ui`） | 逐 rect 验收；`WALL_COORD` 碰撞多边形仍生效、`ICON_RECTS` 12 图标不缺 |
| **P5 命名层（另立项）** | 标题 / 术语原创化 | 不在本稿范围；须重定 E1 + 冻结清单 |

### 6.2 每批通用验收门

1. 尺寸 / 色型 / 透明底核对（Python 读 IHDR，方法同本稿审计口径）。
2. `git status` 只出现预期 PNG；**无任何 `.gd` / `.import` 变更**。
3. `validate.gd` 打印「自检通过」、无 `✗` 清单；无 `push_warning` 素材加载失败（尤其 `GEN_NAMES` 56 项）。
4. E1：同 seed 只比 `[SMOKE-META] fingerprint` 行，**不做整体日志 cmp**（README:37）。
5. 视觉：与 §3 造型锚点、§2.2 调色板一致；偏离项标注在交付文档里。

### 6.3 止损口径（「换图不改代码」被打破时）

- **触发条件**：出现任一 —— 需改 `assets.gd` 任何 rect 常量 / 需改文件名 / 需增删 `GEN_NAMES` / 需改 `FLOOR_THEMES`·`FLAVOR` / 出现 `.gd` diff / E1 fingerprint 漂移。
- **立即动作**：① 停止该批、不继续后续批次；② 用 `git checkout -- <该批 PNG>` 还原到 `4b96035` 基线（**只还原 PNG，不动任何脚本**）；③ 复跑 P0 基线验收；④ 把「为何必须改代码」写成独立议题回主理人，**由用户重新拍板是否立项**，不自行放宽约束。
- **回滚粒度**：按 PNG 单文件回滚即可，`.import` 与 `.godot/imported/` 由 Godot 自动重导入；因未改 `.gd`，冻结 `SPR21-FROZEN.md5` 34/34 不受影响、无需重定。
- **红线**：不得通过「改名 + 改 preload 路径」绕过约束；不得为迁就新图删除 `W.png` 第 4 列或 `源石虫.png` 第 5 行。

## 7. 待用户拍板项

1. **范围**：只换 A 类 3 张，还是连 C 类 4 张根图集一并贴膜（后者覆盖 `玩法说明.md:136` 全部「原版素材」）？
2. **命名层**：「源石 / 源石虫 / 浮游炮 / 游戏标题」是否同步原创化？——**选「是」即脱离换图不改代码，须另立项并重定 E1 与冻结清单**。
3. **视觉方向**：§3「矿灯记录员 / 矿屑聚集体 / 悬吊测风片」三锚点是否采纳，或另给方向（用户始终掌舵）。
4. **`generated/虫群2.png`**：确认为自绘、还是与 `源石虫.png` 同源需一并替换？
5. **`icon.png`**：孤立且非像素风，删除 / 重绘 / 保持现状？
6. **越界项**：音频 14 个、字体 `IPix.ttf`、`addons/phantom_camera/`、以及 V1 生成器缺失，是否另开一次许可核实？
