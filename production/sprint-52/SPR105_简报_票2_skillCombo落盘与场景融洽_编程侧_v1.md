# SPR105 简报・票2 ｜ skill/combo 落盘与场景地砖场外融洽（编程侧 v1）

- 工程：`D:\Create\Game\test-1`（引擎 Steam Godot 4.8.stable）
- 工单：`production/sprint-52/SPR105_主理人令_票2_skillCombo落盘与场景地砖场外融洽_编程侧_v1.md`
- 交件套件目录：`_tools/spr105_dev_t2/`（票1 证据目录 `spr105_dev/`、`spr105_judge_t1/` 一字未动）
- 日期：2027-01-02

## §〇 结论表

| 项 | 判据 | 实测 | 判定 |
|---|---|---|---|
| §一 14 枚 skill/combo png | md5-8 逐枚对工单值 | 14/14 全中（见 §1.1） | ✅ |
| §一 monsters png 枚数 | 121→135 | 135（png）＝135（边车） | ✅ |
| §一 新增边车 | 恰 14 枚新 .import・零新 _remains | resources/ 未跟踪恰 28 件＝14png+14边车・_remains 0 | ✅ |
| §一 旧 tracked .import 改动 | 须 0 | 0（48 枚被 4.8 导入器迁移弄脏后按工单补救条款逐字节 `git checkout --` 还原・此后未再跑 `--import`，见 §4 纪律账） | ✅ |
| §一 七族七槽断言 | skill/combo 各 4 帧・loop=false・fps=MONSTER_ACTION_FPS(16.0) | 7 族×2 槽×4 断言＝56 条全绿（真窗 W0 腿） | ✅ |
| §二 4 枚场景 png 覆盖 | md5-8 对值・同尺寸 | 瓦片 9a09ed01／prop_barrel f1b4ff62／prop_barrel_hit bf6e0452／door_closed a8c71774 全中・尺寸一致 | ✅ |
| §二 新瓦片运行时生效 | 采样格中心 ≠(172,159,149) | (8,8)=(138,129,117)・改动格 (1,1)/(17,17)/(17,33) 外圈恒同 | ✅ |
| §三A 墙地 ΔL（硬判据） | 层1・层4 均 ≥30 | 层1 **40.36**・层4 **34.41**（darkened 保持 0.38 未调档） | ✅ |
| §三B 场外收边 | avgL∈[55,100]・纯黑<5%・10帧静差<0.5 | **72.10 / 0.0000 / 0.000** | ✅ |
| §三B 生产 limit 四行 | ⛔ 未动 | 静态尺钉住＋探针临时放宽后复现 [0,0,704,448] 绿 | ✅ |
| §三C pickup 降噪 | ling 0.7・diamond 暖铜金・其余禁碰项未动 | 尺绿・radius 8.0／LING_MAGNET 48／LING_GAIN 16／_life／Game.rng 未动 | ✅ |
| §三D 可选置闩 | E1 漂即剥 | E1＝**a67ff557** 两路同值未漂 → **保留** | ✅ |
| headless 验收腿 | VERDICT 绿・硬红 0 | 判收尾微修后复跑仍全绿（driver：`_tools/spr105_dev_t2/logs/s105_t2_e_driver.txt`） | ✅ |
| 静态判据 | 票1 四组锚＋T2＋T2M 组 | 102 OK / 0 RED（尺面 22a6367e） | ✅ |
| ENVBASE 主判据 | problems=0・done=11・三族 0・^[ERR] 非R7=0・ok=false=0・WARNING=0・引擎 rc=0 | 全中（R7 末格带证豁免沿用票1） | ✅ |
| 真窗腿卫生 | SCRIPT ERROR=0・^ERROR=0・RED=0・FAILS=0・跑后 godot=0・真存档五枚未变・topmost=False | 全中（`T2W5.log` 面 2bc460ed・`T2WT_topmost.txt`） | ✅ |

**总判：票2 两内容块＋三.A/B/C/D 全部落地，验收腿全绿，交件成立。**

## §1 逐文件 diff（票1 既有差 vs 票2 增量）

现网 `git diff --numstat`（＝票1＋票2 累计）与 `prediff_t1.patch`（票1 收口态 389 行）对照：

| 文件 | 累计 | 票1 prediff | 票2 增量 |
|---|---|---|---|
| scripts/game_main.gd | 148+/46− | 35+/12− | ≈113+/34−（§三A/§三B 全部＋判收尾微修①②・见 §5） |
| scripts/secret_wall.gd | 39+/2− | —（票2 原判收未碰） | 39+/2−（判收尾微修③・见 §5） |
| scripts/slug.gd | 9+/3− | 8+/3− | 1+（§三D volley 尾置闩行） |
| scripts/pickup.gd | 6+/1− | —（票1 未碰） | 6+/1−（§三C 全部） |
| scripts/bullet.gd | 62+/2− | 62+/2− | 0 |
| scripts/hud.gd | 42+/5− | 42+/5− | 0 |
| scripts/game_state.gd | 13+/0− | 13+/0− | 0 |

冻结三枚（bullet 1521ae0e／game_state 76640c7b／hud 3afaf86b）与 validate.gd（156edd76）票2 期间一字未再动，跑前跑后双面钉绿。

### 1.1 §一/§二 盘面（18 枚 png md5-8 终验）

14 枚 monsters skill/combo：skeleton_king 8a03a4bd/0a603560・demon 3a5f4fde/26b3cd74・dragon 4dd713c7/932db866・knight 4cd84c4f/4f32fc56・zombie 291305d0/6be6684e・vampire c4accc27/a6c7d8c4・shadow fd271dfa/58234cc9 —— **14/14 OK**。
4 枚场景覆盖：`resources/texture/瓦片.png` 9a09ed01・`generated/prop_barrel.png` f1b4ff62・`generated/prop_barrel_hit.png` bf6e0452・`generated/door_closed.png` a8c71774 —— **4/4 OK**。
源件取径合规：场景四枚取 `_tools/spr105_plan/scene_cands/` 根件（非 generated/ 子目录）；14 枚取 `_tools/spr105_art/cand/`。

### 1.2 §三A（game_main.gd）

- `:68` FLOOR_TINTS 全表（轮值 5 档）：①`Color(1,1,1)`（不动）②`Color(0.98,0.99,1.0)`（原蓝强偏 0.82/0.9/1.14→中性微冷）③`Color(1.0,0.97,0.94)`（原红强偏 1.16/0.85/0.82→中性微暖）④`Color(1.04,1.04,1.06)`（不动）⑤`Color(1.12,1.05,0.8)`（不动）。
- `:4549/:4557/:4562` 三纯函数 `_room_tint_now()`／`_floor_modulate_now()`（alpha 恒 1.0，注释明载覆盖 SPR50 §H500 裁甲① k=0.55）／`_wall_modulate_now()`（`darkened(0.38)`，⛔ `t*0.62` 写法未采用）。
- `_build_arena` 地面/墙赋值改走 helper（两处同源）；旧 alpha0.55 与 darkened(0.3) 口径清零（尺钉 0 残留）。
- `_apply_floor_theme`：两 modulate 刷新上提至 `_bg_apply(th)` 后、`if th.is_empty(): return` 前（尺钉位置序断言）；尾部两块 `if is_instance_valid(...modulate...)` 与未用 `var tint`、`tint.lerp(Color.WHITE,0.35)` 全删。

### 1.3 §三B（game_main.gd）

- `:113/:114` `_arena_trim_layer`（z=−9・不在 _room_nodes/entities/_floor_layer・每房 `queue_free` 子件后按 gaps 重填）与 `_offmap_veil_layer`（z=−10 固定容器）。
- `:12924` `BG_COVER_MARGIN := 192.0`；`_bg_crossfade` s 计算改按 1088×832 外扩框（cover 语义不变。01-02 判收尾更正：前文误书 896×640・公式 `704+2×192 / 448+2×192` 与空洞 Rect2(0,0,704,448) 自始未变）。
- `:12934` `_add_trim_mat()`：每豁口 3 枚 Sprite2D・纹＝`Assets.at(Assets.T_TILES, Rect2(0,0,16,16))`・modulate=`_floor_modulate_now()`・`centered=false`・世界位＝格左上角 `(cell.x*16, cell.y*16)`——**定位语义＝贴齐格左上角（非中心）**，豁口格位与 `_build_arena` skip 语法逐字对齐（顶 y=0 x∈[mid_w−1,mid_w+1] 等）。
- `:12946` `_offmap_veil_texture()`：1088×832 单张静态 ImageTexture（跨房缓存）・内 704×448 严格 alpha=0・（原判收稿）外 0–48 世界 px smoothstep 渐入 `Color(0.14,0.13,0.12,0.86)`——**该渐入带已在 01-02 判收尾微修① 撤除**（见 §5）・无 tween 无呼吸。
- 未动项（尺逐行钉死）：`camera.limit_*`/`_pcam.limit_*` 四行、`_bg_layer.texture_filter`、BG_STEADY_A=0.78、BG_FADE_SEC=0.4、`[SMOKE-BG]` 播报格式。

### 1.4 §三C（pickup.gd）

- 前置侦查回报：`validate.gd` 与 `game_main.gd` 的 SMOKE 断言中**不存在**任何对 Pickup `_sprite.scale/modulate` 的判据（grep 零命中）→ 本改无验收冲突。
- `:89` ling 档 scale 0.75→`Vector2(0.7,0.7)`（蓝 modulate (0.35,0.75,1.0) 未动）；`:94-97` match 块后、`var shape` 前插 diamond 档：`Color(0.95,0.82,0.55)`＋`Vector2(0.7,0.7)`，仅 diamond 命中。
- ⛔ 项复核：radius 8.0／LING_MAGNET_RADIUS 48／LING_GAIN 16／_life／position／掉数／Game.rng 全未动。

### 1.5 §三D（slug.gd・可选件）

`_boss_volley` 尾加一行 `_set_act("skill")`（带 SPR105 注）。E1 裁决：加行后两路指纹仍 a67ff557 → **保留**。

## §2 探针读数（真窗 T2W5・非 SMOKE・沙箱 APPDATA・1280×720）

- **ΔL（L=0.2126R+0.7152G+0.0722B・0–255）**：采样制＝玩家挪左上角（limit 钳位使 0 行/0 列入视）后只取屏内格（墙 7 格・地 5 格），完即复位。
  - 层1（无主题）：wall 88.70・floor 129.06・**ΔL 40.36**
  - 层2：wall 87.51・floor 127.71・ΔL 40.19（只报）
  - 层3：wall 86.93・floor 125.71・ΔL 38.78（只报）
  - 层4（主题・往生脉）：wall 76.24・floor 110.66・**ΔL 34.41**
  - 场内地面 L≈128 暖灰石地保持（层1 实测 129.06）。
- **门洞**：gap_L=94.18（≥80）・与邻地差 34.75（<40）・trim 子枚 12＝3×4 gaps・终面 12。
- **场外**（临时放宽 limit −192/−192/896/640・验毕复现 [0,0,704,448]）：n=15520・avgL **72.10**・blackRatio **0.0000**・10 帧亮度 series 全 69.48・range **0.000**。
- **动作槽触发账（8 例）**：skeleton_king/knight/demon/dragon × skill/combo——每例置闩名对、`_act_on=true`、播中动画名对、播帧推进至 **frame=2**（16fps 播到中段截图）、截图 8/8 err=0。
- **瓦片像素**：(8,8)=(138,129,117)≠旧 (172,159,149)；改动格间外圈 2px 三点恒同；WALL_COORD(3,2) 未动（覆盖仅 7 格）。
- 探针 109 条 CHK 全 OK・FAILS=0・SCRIPT ERROR=0・^ERROR=0。

## §3 截图目视账（`_tools/spr105_dev_t2/shots/`・逐张自 Read）

| 文件 | md5-8 | 目视判词 |
|---|---|---|
| s105t2_f1_crew.png | 53355c00 | 层1 暖灰石地＋goblin/zombie/barrel/钻石同屏；无照片框、无山水透底、barrel 棕调正常 |
| s105t2_f1_doorway.png | e3098fdd | 顶门洞门槛垫图在场、豁口不裸、墙砖与地面明暗分层清晰 |
| s105t2_f2.png | 0fa86bb6 | 层2 中性微冷——肉眼不再发蓝 |
| s105t2_f3.png | f2def5b7 | 层3 中性微暖——肉眼不再发红 |
| s105t2_f4_theme.png | d09fc269 | 层4 主题色统一罩全房、横幅与手记在位、融洽 |
| s105t2_offmap.png | 17c3f111 | 场外柔暗收边、无纯黑死边、无山水可辨轮廓 |
| s105t2_zoom_floor_tiles.png | deca8a6b | 4×4 格 ×3 放大：砖缝匀、speckle 一致、无接缝亮线 |
| s105t2_act_skeleton_king_skill.png | 3db605a2 | 骷髅王 skill 中段帧（举臂姿态）・血条名「骷髅王」 |
| s105t2_act_skeleton_king_combo.png | 226cf2ef | combo 中段帧（俯身爪展）——与 skill 帧姿态可辨异 |
| s105t2_act_knight_skill.png | 49a57253 | 骑士持盾举剑 skill 帧 |
| s105t2_act_knight_combo.png | a1b75d90 | 骑士突进格挡 combo 帧——姿态异于 skill |
| s105t2_act_demon_skill.png | fd510dce | 恶魔展翼 skill 帧 |
| s105t2_act_demon_combo.png | 23b92af6 | 恶魔收翼前扑 combo 帧 |
| s105t2_act_dragon_skill.png | 3e829309 | 龙昂首张翅 skill 帧 |
| s105t2_act_dragon_combo.png | a0ed486e | 龙低伏合翅 combo 帧 |

## §4 纪律账

- ⛔ commit/push/刷冻结表——未做（留主窗收官）；⛔ ImageGen——全程未调用（本票零出图）。
- 票1 证据目录只读未触；`_tools/spr105_dev_t2/` 为唯一新落件地。
- 起工硬基线核对通过后才动工；未用 checkout/restore/reset 回退票1 成果。
- **旧 .import 事件账**：首趟 `--import` 后 48 枚旧 tracked 边车被 4.8 导入器 schema 迁移追加默认字段（compress/high_quality_mode、mipmaps/preserve_alpha_test_coverage、mipmaps/alpha_test_threshold）——该迁移对旧边车天然非幂等（复跑再脏）。按工单补救条款对 48 枚清单逐字节 `git checkout -- <具体旧.import路径>` 还原（清单：`_tools/spr105_dev_t2/logs/import_sidecars_touched.txt`），此后**未再跑 `--import`**；新像素独立存于 `.godot/imported/` 缓存，运行时 TILEPIX 断言已证生效。还原口径只动边车文本，4 枚覆盖 png 与 14 枚新件未受影响。
- 真存档五枚终面＝基线：codex 530a090e／meta c3e7e918／settings f3f2d53c／sigils 3f5c71be／_smoke_codex c1f7224c（全程沙箱 APPDATA）。
- 真窗腿全程非 SMOKE、沙箱、串行实例闸绿；跑后 godot 枚=0；topmost 复核 `WT|…topmost=False|visible=True`（`logs/T2WT_topmost.txt`）。
- 探针侧防坑沿用票1：遮罩判据走 `upgrade_panel._root.visible`、拍前清面板、冻结用 paused。

## §5 判收尾微修（01-02・纯视觉三件套）

主窗判收发现 3 处机检全绿替代不了的目视硬伤，按令只改 `game_main.gd`＋`secret_wall.gd` 两枚，其余代码零 diff（tracked 改动 10→11 件＝7 .gd＋4 png）。

### 5.1 新面号与施工

| 件 | 新 md5-8 | numstat（累计） | 改动 |
|---|---|---|---|
| scripts/game_main.gd | **4ae9b481** | 148+/46− | ①② |
| scripts/secret_wall.gd | **f9b4fea1** | 39+/2− | ③ |

- **① veil 去亮白环**：`_offmap_veil_texture()` 撤 `elif d_out >= 48` 与 smoothstep 渐入分支——`d_out<=0` 仍严格 alpha=0（场地一像素不遮）、`d_out>0` 直接整档 `Color(0.14,0.13,0.12,0.86)`（常量 RGBA 固定・无 tween・无每帧变色）；顺带更正两处注释 `896×640`→`1088×832`（公式与空洞自始未变）。
- **② 撤科幻装饰**：`_spawn_decor()` 函数体换为一行注释＋`pass`；函数定义与 `_enter_room` 调用保留（防空引用）；`assets.gd` 的 `alarm_frames`/`screen_frames` 未删（对照钉 c29b519c 未漂）。game_main 内 `blink/flicker/alarm_frames/screen_frames` 残留＝0（尺钉）。
- **③ 暗墙齐平**：`_ready()` 纯表现替换——`Assets.T_TILES` 取 (3,2) 墙砖 blit 拼 48×16 横条／16×48 竖条（3 连砖）＋硬编码 8 点之字形细裂纹 `Color8(52,47,42,255)`（⛔ 随机源）・static 缓存跨实例复用・取不到源图回退旧贴图（原 scale/position）。`dir.x!=0` 用竖条否则横条；`scale=ONE`；`position=Vector2(4.0*dir.x, 4.0*dir.y)`（顶 y=12−4=8＝墙行 0..16 中心・底 436+4=440・左 12−4=8・右 692+4=696・横 48px 恰盖 3 豁口格）。**禁碰项逐字保留**：`var dir`／`var hp := 1`／组名／`collision_layer=64`／`collision_mask=0`／`rect.size=Vector2(46,30)`／`bomb_hit` 全文／`_sprite` 成员名——尺逐枚钉死；`dir==Vector2i.ZERO` 裸建（B9 `game_main.gd:9126` 形制）真窗实测安全走完。

### 5.2 回归（全绿）

- 静态尺 `check_s105_t2_static.py` 面 **22a6367e**：票1 A/B/C/D＋T2 原锚全保（含 slug 3 处 `ai=="boss"` 与 `emit(0.0,max_hp)`）＋T2M 新组 14 条＝**102 OK / 0 RED**。
- ENVBASE 腿复跑（runner 面 09ee7c40・tracked 闸 11 件・.gd 集七件・resources 未跟踪仍恰 28・旧 .import 0）：**E1 仍 a67ff557/a67ff557**・problems=0・done=11・三族 0・^[ERR]/ok=false/WARNING 全 0・引擎 rc=0・跑后面全未漂・VERDICT 绿。
  - 插曲账：首趟范围闸红 1＝仓根多出 0 字节杂件 `=`（本会话 shell 误触残留・非工程件），删除后复跑全绿；未动任何工程文件。
- 真窗腿 T2W6（非 SMOKE・1280×720・沙箱・面 30176019・**FAILS=0**・SCRIPT ERROR=0・^ERROR=0）：
  - M1：`_room_nodes` 内 AnimatedSprite2D＝0（装饰确已撤）。
  - M2：横条 48×16／竖条 16×48／顶门 sprite 世界心 (360,8)／侧门 (8,232)／ZERO 裸建安全／scale 全 1.0／裂纹点与源砖像素断言全中。
  - M3：veil 实尺寸 **1088×832**・界内 alpha=0・界外 5px 与 47px 均 0.86（无渐入带）；临时放宽 limit 后**紧贴墙外 0–40px 环带 avgL=51.72（<100）・纯黑占比 0.0000（<5%）**・全域场外 avgL=53.40；limit 复现 [0,0,704,448]。
- topmost 双查（同形制沙箱起窗）：`WT|…topmost=False|visible=True`（`logs/T2MT_topmost.txt`）・跑后 godot=0・真存档五枚仍＝基线（530a090e/c3e7e918/f3f2d53c/3f5c71be/c1f7224c）。

### 5.3 三新图（`_tools/spr105_dev_t2/shots/`・逐张自 Read）

| 文件 | md5-8 | 目视判词 |
|---|---|---|
| s105t2m_secretwall.png | 9e32ff13 | 顶墙豁口暗墙＝3 连墙砖与墙行精确齐平、细裂纹在墙上、**无灰膏药下凸盖地**；藏普通门后拍（拍毕复门 2 枚） |
| s105t2m_room.png | aebce2c3 | 普通房全景：小屏幕与红点报警灯已消失、地面干净无框不透山 |
| s105t2m_offmap.png | 839d0bea | 左上越界：墙外紧贴即整档深灰、**亮白环带已除**、无纯黑死边、场内暖灰地面不受遮 |

S105票2微修交件完毕
