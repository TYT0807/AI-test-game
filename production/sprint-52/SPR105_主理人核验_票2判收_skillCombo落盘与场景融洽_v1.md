# SPR105・主理人核验・票2判收（skill/combo 落盘与场景地砖/场外融洽・含判收尾微修）v1

- 判定：**PASS（全绿收官准）**
- 判收人：主理人（独立判收，全部关键读数与测试由主窗自跑复算，不采编程侧自报数当判据）
- 判收对象：编程侧票2 交付＋判收尾微修（信箱 `T105`）
  - 编程侧简报：`production/sprint-52/SPR105_简报_票2_skillCombo落盘与场景融洽_编程侧_v1.md`（主窗复算 md5-8＝`d773dfcf`，唯一末行 `S105票2微修交件完毕`）
  - 主理人票2 令：`production/sprint-52/SPR105_主理人令_票2_skillCombo落盘与场景地砖场外融洽_编程侧_v1.md`
- 关联前件：票1 判收件 `SPR105_主理人核验_票1判收_P0真局体验与子弹可读性修复_v1.md`（md5-8 `ea11798f`，PASS，已落地保留）；美术票1 判收件 `SPR105_主理人核验_美术票1判收_skill与combo动作槽候选_v1.md`（14/14 候选 PASS，其中 14 条已落盘进仓）。
- 基线与纪律核验：
  - 判收时点本地 HEAD＝远端 `origin/main`＝`7b6597c5204f3d3bc67a242ec6f1b25ae3d64692`（`7b6597c`），编程侧全程未 commit、未 push、未刷冻结表。
  - 冻结表 `production/sprint-21/SPR21-FROZEN.md5` 判收前仍为六十二取 `a88f882a`（由主理人在收官时统一刷为六十三取）。
  - `scene/`、`project.godot`（`eed0440a`）、`scripts/validate.gd`（`156edd76`）、`player.gd`（`ea395f0a`）、`boss.gd`（`f885646b`）、`assets.gd`（`c29b519c`）、`data.gd`（`318a62e1`）、`prop.gd`（`3d7852fe`）、`weapons.gd`（`9cefd69c`）面号 0 diff。

## 一・终版面号与范围精确面（主窗独立复算）

### 1. 七个改动 `.gd`（终版全量 md5-8）

| 文件 | 终版 md5-8 | 相对 HEAD numstat | 本批承载内容 |
|---|---|---|---|
| `scripts/bullet.gd` | `1521ae0e` | +62/−2 | 票1 我方 8×8 橙珠／敌方 9×9 品红菱（碰撞 r=3.0 未动） |
| `scripts/game_main.gd` | `4ae9b481` | +148/−46 | 票1 Boss 血条真名/显隐/跨房清零＋票2 地砖/墙 tint/trim/cover/场外遮罩＋T105 去亮环与撤 decor |
| `scripts/game_state.gd` | `76640c7b` | +13/0 | 票1 `run_clock`（仅 playing 且未暂停累加） |
| `scripts/hud.gd` | `3afaf86b` | +42/−5 | 票1 HUD 计时与结算「存活」走 `fmt_run_clock()` |
| `scripts/pickup.gd` | `1379b224` | +6/−1 | 票2 铜金钻色 `(0.95,0.82,0.55)`、钻与灵 `scale=0.7`、碰撞 r=8.0 不动 |
| `scripts/secret_wall.gd` | `f9b4fea1` | +39/−2 | T105 3 连墙砖条＋细裂纹（横 48×16／竖 16×48，static 缓存），碰撞 46×30 与 `bomb_hit` 不动 |
| `scripts/slug.gd` | `905b7099` | +9/−3 | 票1 Boss 判型/血条信号＋`_die()` 补 `boss_hp_changed.emit(0,max_hp)`＋票2 `_boss_volley` 尾 `_set_act("skill")` |

锁死复核：票1 锁定的 `bullet.gd 1521ae0e`／`game_state.gd 76640c7b`／`hud.gd 3afaf86b` 在票2 与 T105 微修后 md5 完全未漂。

### 2. tracked 改动恰 11 件（7 `.gd` ＋ 4 张场景 png）

- 4 张场景贴图（现盘 md5-8）：`resources/texture/瓦片.png`＝`9a09ed01`、`resources/texture/generated/prop_barrel.png`＝`f1b4ff62`、`prop_barrel_hit.png`＝`bf6e0452`、`door_closed.png`＝`a8c71774`。
- tracked `.import` diff＝0（票2 导入期曾被 Godot 4.8 迁移加默认字段的 48 枚旧 `.import` 已由编程侧按具体路径 `git checkout --` 全部还原；主窗 `git status` 实测确认 tracked `.import` 零改动）。

### 3. untracked `resources/` 恰 28 件（14 新 png＋14 新 `.import`）

- `resources/texture/monsters/` 现盘 `png=135`、`*.import=135`（旧 tracked 121＋新 14），零新增 `_remains`。
- 14 条新动作条带（IHDR 实测全部 **`256×64`**＝4 帧 64px 格；现盘 md5-8 与判收前钉值 14/14 全中）：

| 家族 | `*_skill.png` md5-8 | `*_combo.png` md5-8 |
|---|---|---|
| skeleton_king | `8a03a4bd` | `0a603560` |
| demon | `3a5f4fde` | `26b3cd74` |
| dragon | `4dd713c7` | `932db866` |
| knight | `4cd84c4f` | `4f32fc56` |
| zombie | `291305d0` | `6be6684e` |
| vampire | `c4accc27` | `a6c7d8c4` |
| shadow | `fd271dfa` | `58234cc9` |

- 14 枚新 `.import` 格式与既有 64 格条带一致（`compress/mode=0` 无损、`detect_3d/compress_to=1` 关 VRAM 压缩等），无新 `_remains`。

## 二・主理人独立机检（非编程侧日志，全部由主窗重跑）

### 1. 独立 headless ENVBASE 腿（T105 微修后终跑）

- runner：`_tools/spr105_judge_t2/run_j2_e.sh`；静态尺：`_tools/spr105_judge_t2/check_s105_t2_static.py`（md5-8 `ca92b4da`）。
- 输出存档：`_tools/spr105_judge_t2/logs/run_j2_e_microfix.out`，日志前缀 `S105J2E`。
- 结果：
  - `E_RC=0`，终行 `S105J2E|VERDICT|绿・硬红枚=0`。
  - 层一范围：tracked 改动精确 11 件（7 `.gd`＋4 png）、`resources/` untracked 精确 28 件、14 新 png 与 7 `.gd` 面钉全中；跑后上述全部文件 md5 前后一致（含 `data.gd`、`assets.gd`、`weapons.gd`、`player.gd`、`boss.gd`、`validate.gd`、`prop.gd`、`project.godot`、`leg_common_v2.sh c91e3ea4`、`guard_instance.sh 51cb89e3`）。
  - 层二静态：票1 A/B/C/D 回归锚＋票2 T2 锚＋T105 T2M 锚（`alarm_frames()`／`screen_frames()` 在 `game_main.gd` 计数 0；`secret_wall.gd` 碰撞 46×30／`bomb_hit()`／`secret_walls` 组／`Vector2(4.0*dir.x, 4.0*dir.y)` 齐平偏移各 1）全 OK。
  - 层三 ENVBASE：**E1 指纹 `a67ff557/a67ff557`（两路同值）**、`problems=0`（done=11 段）、`^[ERR]=0`、`ok=false=0`、`^[WARNING]=0`（R7 末格逐枚 0，无豁免）。
  - 跑后 `godot.windows.opt.tools.64` 进程数＝0。
  - 如实注记：引擎日志退出阶段有 `ERROR: 1 resources still in use at exit` 与紧邻 `ObjectDB instances were leaked at exit` 提示（引擎退出清理噪音），运行期 `^ERROR`／`SCRIPT ERROR`／`[ERR]` 均为 0，不判红。
- 跑前过 `guard_instance.sh`（`51cb89e3`）与编程侧串行，未并发开引擎。

### 2. 独立非 SMOKE 真窗探针（1280×720，全新沙箱 APPDATA）

- 探针：`_tools/spr105_judge_t2/scripts/judge_t2_probe.gd`（跑时 md5-8 `3950e380`）；runner：`_tools/spr105_judge_t2/run_real_j2.sh`；沙箱：`appdata/j2_real_fresh4`（全新目录）。
- 结果：`rc=0`、终行 `J2|VERDICT|green fails=0 []`（全部 `J2|CHK` 断言 OK）；`SCRIPT ERROR=0`、`^ERROR=0`、`noTweeners=0`；`topmost` 两次外部核查 `0/0`（探针内 `root.always_on_top=false`＋外部 `win_topmost.ps1`）；跑后 `GODOT_LEFT=0`；真实存档目录哈希前后相等（`39aeff0ce7a42c4adecccfb381b14697`）；7 个被测 `.gd` md5 跑前跑后完全一致。

## 三・真窗关键实测读数（全部主窗自测）

### 1. 动作槽注册与自然/直调触发（如实区分）

- 7 家（`skeleton_king/demon/dragon/knight/zombie/vampire/shadow`）`Assets.monster_frames` **七槽全有**；7 家 `skill` 与 `combo` 参数均为 `[帧数 4, 帧数 4, fps 16.0, fps 16.0, loop false, loop false]`（`MONSTER_ACTION_FPS` skill/combo 16.0 原生契约生效）。
- 自然 AI 触发与槽位真播统计（`J2|INFO|ACT` 原值）：

| 家族 | `ai` 型与触发机制 | 自然 skill / combo 起数 | skill 动画名真播帧 / combo 动画名真播帧 | 备注 |
|---|---|---|---|---|
| skeleton_king | `ai="boss"`，`_boss_volley` 已补 `_set_act("skill")`＋奇偶挑槽 | 2 / 2 | 32 / 21 | `fallback=false`（纯自然 AI） |
| demon | `ai="boss"`，同上 | 2 / 3 | 21 / 48 | `fallback=false`（纯自然 AI） |
| dragon | `ai="boss"`，同上 | 2 / 3 | 21 / 48 | `fallback=false`（纯自然 AI） |
| knight | `ai="chase"`，近战按既有契约奇 attack 偶 combo | 0 / 13 | 21 / 216（skill 为直调 `_set_act("skill")` 槽位入口） | `fallback=true`（见下方契约说明） |

- **契约说明（不隐瞒、不改坏）**：`slug.gd` `_set_act(primary)` 在奇偶序列上 `pick = primary if _act_seq%2==1 else "combo"`，近战 chase 怪生产只调 `_set_act("attack")`，故自然战只会发 `attack/combo`；`validate.gd` 的 `SMOKE-ACT-TRIG` A1–A9 钉死 `_act_on`/`_act_name`/`_act_seq` 触发契约且 E1 `a67ff557` 依赖现状，故本批**不改近战置闩逻辑**。knight/zombie 的 `skill` 槽已正确注册为 4 帧 16fps 非循环动画，且直调 `_set_act("skill")` 槽位入口实测真播 skill 动画 21 帧、截图 `j2_act_knight_skill.png` 目视确认为骑士 skill 姿态。`shadow` 贴图由 `echo` AI 使用，同理槽位已就绪。
- `_boss_volley` 只多一行 `_set_act("skill")` 动画置闩（不改弹幕几何与 rng 抽数），E1 实测 `a67ff557` 零漂移，保留。

### 2. 场景地砖、墙体、门洞 trim 与融洽度

- 运行时新像素生效（证明不跑 `--import`、直接由 Godot 加载新源 png 已生效）：
  - `瓦片.png` 格 `(0,0)` 中心像素实测 `(0.5412, 0.5059, 0.4588)`＝RGB `(138,129,117)`（新暖灰素砖色）；格 `(0,1)` 旧亮米相框色 `(172,159,149)` 不再出现。
  - `prop_barrel.png` 旧高饱红像素＝`0`；`door_closed.png` 旧亮红荧光钮像素＝`0`。
- 地面与墙不透明度与色差（ΔL 用主窗自写亮度算法对实砖 `(3,2)` 与相邻地砖采样）：
  - F1：`floor alpha=1.0`、`wall alpha=1.0`；`wallL=64.95, floorL=130.05, dL=65.10`（≥30 硬闸，实测 65.095）。
  - F2（新中性微冷 `0.98,0.99,1.0`）：`floor alpha=1.0`、tint 为新中性色（旧偏蓝感消除）。
  - F3（新中性微暖 `1.0,0.97,0.94`）：`floor alpha=1.0`、tint 为新中性色（旧偏红感消除）。
  - F4 主题层（往生脉）：`_apply_floor_theme` 连续重入 3 次 `floor/wall modulate` 不变；`floor modulate == th.tint`（alpha=1.0，不透山水）、`wall modulate == th.tint.darkened(0.38)`（彻底去掉旧 `lerp(WHITE,0.35)` 墙提亮）；实测 `wallL=55.82, floorL=111.58, dL=55.76`。
  - 三纯函数 `_room_tint_now()`（`game_main.gd:4549`）、`_floor_modulate_now()`（`:4557`）、`_wall_modulate_now()`（`:4562`）在 `_build_arena` 与 `_apply_floor_theme` 两处同源调用，普通层与主题层一致。
- 门洞豁口门槛砖 `_arena_trim_layer`（`z_index=-9`，固定 `Node2D`）：
  - 实测活子件数 `12`＝当前墙层豁口格数 `12`（每洞 3 枚 16×16 `Assets.T_TILES` `(0,0)` 素砖，使用 `_floor_modulate_now()`）。
  - 全部子件位于边界格且 `position` 对齐 16px 左上角；容器不在 `_room_nodes`（清房不会被误释放后残留空引用，重建时 `_build_arena` 内先 `queue_free` 旧子件再重填）。
  - `_floor_layer` 的 `skip` 格逻辑与 `TILE_FLOORS` 11 权重、`roll`/`_pick_floor()` rng 抽数顺序零改（E1 `a67ff557` 实证）。

### 3. 判收尾微修三项（T105）专项核验

- **① 撤科幻小屏与闪烁报警灯**：`_spawn_decor()`（`game_main.gd:7118`）保留函数签名与 `_enter_room` 调用点，函数体改为注释＋`pass`；`assets.gd` 未动。真窗实测 `_room_nodes` 内 `AnimatedSprite2D` 计数＝`0`，`_spawn_decor` 方法仍存在（`has_method` true）。实拍 `j2_f1_room.png` 地面无任何黄条托小屏与红点报警灯。
- **② 去场外紧贴墙外白光环**：`_offmap_veil_texture()`（`game_main.gd:12926`）在 `d_out<=0` 严格 `alpha=0.0`，`d_out>0` 直接固定 `Color(0.14,0.13,0.12,0.86)`（删掉 0→48px 透明渐入段，无 tween、无每帧变色）；遮罩纹理实际尺寸 **`1088×832`**（`ARENA_W*TILE+2*192=1088`、`ARENA_H*TILE+2*192=832`；代码注释两处旧 `896×640` 字样已同步更正为 `1088×832`，公式未变）。位于 `_offmap_veil_layer`（`z_index=-10`，在 `_bg_layer -11` 之上），场外平均 L **56.43**（区间 `[50,105]` 内）、纯黑像素占比 **0.0000**（<5%）；紧贴左墙外 0–40px 窄环带 `n=1425` 平均 L **56.42**、`L>150` 亮像素 **0 枚**（原白光环彻底消除）。背景 cover 尺寸与 veil 同源（`1088×832`），`BG_STEADY_A=0.78`、`BG_FADE_SEC=0.4`、相机与 `_pcam` 生产 `limit`（`0/0/704/448`）均未动，探针临时放宽 limit 拍完已验证恢复 `[0,0,704,448]`。
- **③ 秘密墙与墙行齐平**：`scripts/secret_wall.gd`（`f9b4fea1`）新增 `static func _secret_strips()`（`:40`）从 `Assets.T_TILES` `(48,32,16,16)` 实墙砖拼 `48×16` 横条／`16×48` 竖条并画硬编码 8 点细裂纹（`Color8(52,47,42,255)`，无 `randf`/`Game.rng`，static 缓存；取不到图回退旧贴图）。`dir.x != 0` 用竖条否则横条（`dir==Vector2i.ZERO` 走横条安全），`scale=Vector2.ONE`、`position=Vector2(4*dir.x, 4*dir.y)`。
  - 真窗实测 B9 默认 `dir=ZERO` 裸建 `_sprite` 有效且 `hp=1`；顶向 `dir=(0,-1)` 贴图 `[48, 16, scale(1,1), offset(0,-4), 碰撞(46,30)]` 全中；仍在 `secret_walls` 组、`hp=1`；`bomb_hit()` 全文与闪白逻辑零改。

### 4. 票2 其余项与票1 回归

- `pickup.gd`：`diamond` 铜金色 `(0.95,0.82,0.55)` 且 `scale=0.7`；`ling` 原蓝色不变且 `scale=0.7`；`circle.radius=8.0` 不变（`LING_MAGNET_RADIUS=48`、掉数与 rng 不动）。
- 票1 回归：普通房无 Boss 时血条不冒（`visible=false`）；骷髅王出现时亮条、毒 dot 烧死后血条熄灭（`_die` 补发 0 信号生效）；BGM 在播；探针全程未误进 `game_over`。
- 弹体几何未再动（我方 8×8 圆珠 D=6 世界 px、敌方 9×9 同心菱，碰撞半径 3.0）。

## 四・主理人亲自目视记录（规矩①，不代判）

以下截图均为主理人本人用 Read 逐张打开目视（非仅看 md5），确认无新瑕疵：

| 截图（`_tools/spr105_judge_t2/shots/`） | md5-8 | 目视结论 |
|---|---|---|
| `j2_secret_wall_top.png` | `b527afd2` | 顶墙暗墙为 3 连墙砖＋细裂纹，与左右墙砖高度/纹理精确齐平，无旧灰板下凸，地面干净 |
| `j2_offmap.png` | `55d64236` | 左墙与顶墙之外为均匀深暖灰（L≈56），紧贴墙外无任何白光环，也非纯黑死块，过渡安静不刺眼 |
| `j2_f1_room.png` | `e004e09d` | 地面素砖连续无缝、无斜三角相框白边、不透山水，旧黄条小屏与闪烁报警灯完全消失 |
| `j2_f1_doorway.png` | `b8353ed6` | 顶墙豁口 3 格门槛砖补齐齐平，无山水漏底、无暗黑洞、上方无灰膏药遮挡 |
| `j2_f4_theme.png` | `b18b60dc` | 往生脉主题层地面为不透明暖赭色，不透山水斑驳；墙地明暗分明，主题物件（木箱/石台/地刺）清晰 |
| `j2_act_skeleton_king_skill.png` | `829240d2` | 骷髅王 skill 披风扬起与胸前紫晶核心清晰有体量，品红菱弹与主角红绸斗笠对比分明，顶部真名「骷髅王」红条正常 |
| `j2_act_knight_skill.png` | `4c4feb8b` | 骑士 skill 架式真播入画（非回退 idle），关门贴图为深色框＋暗金横条＋绿钮，无旧荧光红钮 |
| `s105t2m_secretwall.png`（编程侧 `_tools/spr105_dev_t2/shots/`） | `9e32ff13`（主窗复算与简报一致） | 真顶门豁口处暗墙裂纹砖与墙行齐平、比例自然 |
| `s105t2m_offmap.png`（编程侧 `_tools/spr105_dev_t2/shots/`） | `839d0bea`（主窗复算与简报一致） | 越界视角下场外暗灰均匀、无白环，与主窗 `j2_offmap.png` 一致 |

## 五・结论

S105 票2（7 家 14 条 skill/combo 动作落盘＋场景地砖/透山/偏色/门洞/桶门/铜金钻融洽＋T105 三项判收尾视觉微修）**独立判收 PASS**。允许并入 S105 批次统一收官：由主理人更新素材账、刷六十三取冻结表、写 README 收官批次行并执行唯一一次 commit/push（票1 不单独提前 commit）。
