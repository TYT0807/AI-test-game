# SPR50・背景接线现读报告（只读）・编程侧・v1

- 令＝主理人电 §H492：「先请你出**只读现读报告**：现引擎有没有可挂的背景层？哪里是挂点（menu.gd 的 cellar_bg 先例／game_main 渲染层／game_state）？主题与 FLOOR_THEMES 怎么对应？⛔ 动代码／⛔ 落接线（待我出设计票）。」
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`・交件对象＝S45「主理人・裁定与核验」session `b3c66b12-5d11-5b60-ad3e-12e36661b632`／sessionRef authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`。
- 本件＝**纯只读**。全部 `文件:行号` 均由本窗 `Read`／`grep -n` 现读坐实（非沿用他窗旧号）。

## 〇・零写盘自证

| 项 | 现读 | 须 | 判 |
|---|---|---|---|
| `scripts/validate.gd` | `b42bd213`／LF3325 | ＝§H484 记录 | 符 |
| `scripts/slug.gd` | `0957977b`／LF1285 | ＝§H484 记录 | 符 |
| `scripts/assets.gd` | `78130bb6`／LF830 | ＝§H484 记录 | 符 |
| `scripts/game_main.gd` | `2de5c8fe`／LF10941 | ＝§H484 记录 | 符 |
| `scripts/data.gd` | `ac37e52d`／LF835 | ＝§H484 记录 | 符 |
| `resources/texture/bg/` | 8 png ＋ 8 边车（md5 逐枚＝票表） | 未动 | 符 |
| git | `HEAD=f570aa7`（＝主理人 §H484 判收 commit）・`status --porcelain` 空 | — | 符 |

- 🔴 **§H484 已被主理人判收入库**（`f570aa7`「S50 P0 背景八件进仓判收」含 16 枚 bg 件＋4 份 S50 文档），本窗未跑引擎・未起 Godot・额度未烧（⛔ 无谓重烧）。
- 本窗唯一落盘＝本 `.md`（报告本体）。

## 一・三问速答

1. **现引擎有没有可挂的背景层？＝没有。** 战斗场景内不存在任何背景节点／背景贴图／背景绘制。今天的「地板」本身就是背景：一枚 64×64 图集切 16px 瓦，由 `TileMapLayer` 铺 44×28（`game_main.gd:5236-5262`）。唯一的全屏图像背景是**主菜单**那张 `cellar_bg.png`，且它挂在菜单自己的 `CanvasLayer(layer=200)` 里，与战斗场景无关。
2. **挂点在哪？＝三条候选，物理上只有两条成立。** ①`menu.gd` 的 `cellar_bg` 先例＝**屏幕空间 `TextureRect`＋`STRETCH_KEEP_ASPECT_COVERED`**，形态可抄，但它所在图层 200 在最高，楼层背景需要压在瓦片之下（见 §三・约束表）；②`game_main.gd` 世界层＝在 `Main` 下挂一个 `z_index < -10` 的节点（瓦片 −10／墙 −9／留痕 −8，`:5259`/`:5262`/`:216`），**必须⛔ 进 `_room_nodes`**（`_build_arena` 每房 `queue_free` 该族，`:5227-5234`）；③`game_state.gd` 侧＝只有状态位（`floor_num:96`／`max_floor:98`／`run_mode:99`），**没有可挂的渲染节点**，它只是取数源，不算挂点。真正的**换装时机**＝`_apply_floor_theme()`（`:4250`），由 `next_floor` 在改完 `floor_num` 后调用（`:5043`→`:5048`）。
3. **主题 ↔ `FLOOR_THEMES` 怎么对应？＝文件名 == `rule` 字段，八枚一一对上；但楼层侧有三处不闭合（§四）。** `data.gd:325-342` 共 8 档（键 4–11），`rule` 取值 `vein/toxic/pressure/silent/magma/ice/swamp/vines`，与 `floor_<rule>.png` 八字节同名；查表函数 `theme_for_floor(n)`（`data.gd:751-755`）＝`n<4 → {}`，否则 `4 + ((n-4) % 8)`。

## 二・现读事实：背景这条线今天是空的

- 全仓对 `bg` 目录的引用＝**0 处**：`grep -rn "texture/bg|floor_silent|floor_ice|floor_vines" scripts/ scene/` → `0`。八枚进仓后**没有任何代码或场景读到它们**（与 §H484 票面「⛔ 动 scripts・接线另票」一致）。
- 场景侧无可挂载容器：`scene/game.tscn` 全文只 6 行＝一个 `Node2D` 根 `Main` ＋ `script = res://scripts/game_main.gd`，**无 CanvasLayer、无 z_index、无 y_sort、无背景节点**；渲染结构全部代码内建。
- `game_main.gd` 里 `grep -c "draw_"`＝**0**（无 `_draw`／`draw_texture`／`draw_rect` 兜底可蹭）；只有 `slug.gd` 有 19 处特效绘制。
- 现成层序（自下而上・均已带行号核实）：

  | 档 | 节点 | 出处 |
  |---|---|---|
  | world `z=-10` | `_floor_layer`（TileMapLayer・每房重建） | `game_main.gd:5257-5259` |
  | world `z=-9` | `_wall_layer` | `:5260-5262` |
  | world `z=-8` | `_residue_layer` | `:216` |
  | world `z=-1` | 角落装饰 AnimatedSprite2D | `:5423`/`:5432` |
  | world `z=0` | `entities`（`y_sort_enabled=true`）／`telegraphs` | `:212`/`:218-220` |
  | CanvasLayer 5 / 8 | `fx_layer`／`fade_layer`（全屏 ColorRect） | `:5449`/`:5458` |
  | CanvasLayer 10 / 20 / 21 / 60 / 200 | hud／upgrade／shrine／dev／menu | `hud.gd:99`／`upgrade_panel.gd:27`／`shrine_panel.gd:24`／`dev_overlay.gd:13`／`menu.gd:30` |

- **没有可参照的「按层换媒体」节律**：BGM 是按**房间类型**切的，不是按主题——`game_main.gd:4964` `_switch_bgm(int(Data.ROOM_META.get(kind, {}).get("bgm", 0)))`（表在 `data.gd:533-546`），`grep bgm.*theme` ＝ 0 命中。⇒ 接线要新立一条「按层换图」的节律，⛔ 蹭 `_switch_bgm` 的先例。
- 主题的**活状态位在世界侧、不在 `Game` 侧**：`game_main.gd:159 var _theme_rule := ""`、`:161 _theme_t := 0.0`、`:187 _calamity_theme_rule := ""`（后者是施加瞬间快照，注释明写「禁现查 floor_num——陷阱 1：换层时 floor_num 已先自增」`:2122`）。`game_state.gd` 只有 `floor_num:96`／`max_floor:98`／`run_mode:99`／`codex["themes"]:559` ⇒ 印证 §一・2「`game_state` 是取数源、不是挂点」。
- 主题其余消费点（说明「背景跟随主题」不是孤立改动，实机回归面在此）：HUD 主题标签 `hud.gd:812`、层签拼装 `game_main.gd:4593`/`:4601`、小地图隐藏 `:4286`（silent）、横幅 `:4287`、物理倍率 `:4270-4278`、DoT `:4349-4359`、圣所供奉倾向 `:6317-6325`（`match` 全 8 条 rule）、刷怪与借寿 `:4757`/`:5385`/`:5707`。
- ⚠ 未坐实项（诚实标注）：屏幕空间档位若要压在**世界瓦片之下**，需要 `CanvasLayer.layer` 取负值才可能低于默认 world canvas。**此语义本窗未跑引擎验证**（验证＝改代码，违 §H492 ⛔ 落接线），列为设计票待验项 D-3。
- 注册闸不拦：`validate.gd:800 REGISTRY_PNG_DIR := "res://resources/texture/generated"`，`:814` 注释明写「本闸分母只有 generated/*.png（不扩面）」，`_check_asset_registry()` 在 `:820`；ATTACH 探针只扫 `assets.gd:111 MONSTER_TEX_DIR`。⇒ 接线本身不会撞这两把闸，**但 `assets.gd` 是 39 枚冻结面之一**（先例见 `SPR45_裁定…v1.md:55`「⛔ 改 `menu.gd`（它在 39 枚冻结面里）」口径），动它要走冻结面手续。

## 三・相机与画幅：背景必须尊重的硬约束（均已核实）

- 视口＝**960×540**，`stretch/mode="canvas_items"`、`aspect="keep"`；`project.godot:51 default_texture_filter=0`（**Nearest**）、`:52 snap_2d_transforms_to_pixel=true`；无 `transparent_background`、无 `[rendering]` 环境键 ⇒ 今天露底处＝引擎默认清屏色（不是背景）。
- `func _build_camera()` `game_main.gd:5467-5483`：`ZOOM = 3.0`（`:67`）、`limit_right = ARENA_W*TILE = 44*16 = 704`、`limit_bottom = 28*16 = 448`，另有 `PCam2D`（`:5478`）接管跟随／缩放。⇒ **单帧可见世界＝320×180 世界像素**，而整层竞技场＝704×448，**镜头是滚的**（`cellar_bg` 用屏幕空间才躲过这件事）。
- 由此得出三种铺法的实测算术（⛔ 无 mipmap ＋ Nearest ⇒ 非整数缩放必抖）：

  | 铺法 | 需要的 scale | 落点 | 风险 |
  |---|---|---|---|
  | 屏幕空间铺满视口 960×540 | 0.625（宽贴合） | 高 640 → 纵向**裁 100px** | 非整数缩＋裁切落点可能削掉「下三分」内容 |
  | 世界空间铺满整层 704×448 | ≈0.458（宽贴合） | 高 469 → 溢 21px | 镜头滚时背景跟着滚，观感＝一幅大画平移 |
  | 世界空间只铺单帧窗 320×180 | ≈0.208（宽贴合） | 高 213 → 溢 33px | 缩到 1/5・且无 mipmap ⇒ 细节糊／ shimmer 最重 |

- 素材侧现读（`--import` 后边车实际参数・八枚同形制）：`type="CompressedTexture2D"`、`compress/mode=0`（无损）、`mipmaps/generate=false`、`metadata.vram_texture=false`、`process/fix_alpha_border=true`。与现网大件（`瓦片.png`／`动态瓦片.png`／`ground_shadow.png`）**同口径**，未自创参数。
- 体量：源 2.3～2.6 MB／枚（八枚合计 ≈18 MB 盘上）、`.ctex` 1.18～1.63 MB／枚；**RGBA8 常驻显存＝6.0 MiB／枚・八枚全载＝48.0 MiB**，单张挂载＝6.0 MiB。⇒ 「八张同时 preload」与「按层懒载一张」的差是 42 MiB，这是设计票 D-5 的输入。

## 四・主题 ↔ 背景 对应表（现读・含三处不闭合）

| 键 | 层名 | `rule` | 可直接对上的文件 | `tint` | mark |
|---|---|---|---|---|---|
| 4 | 往生脉 | vein | `floor_vein.png` `bf678200` | (0.95,0.85,0.6) | ◆ |
| 5 | 毒巢 | toxic | `floor_toxic.png` `800767cf` | (0.62,0.85,0.55) | ● |
| 6 | 高压层 | pressure | `floor_pressure.png` `d068e5d8` | (0.95,0.58,0.5) | ▲ |
| 7 | 静默层 | silent | `floor_silent.png` `9d7b9dad` | (0.58,0.60,0.85) | □ |
| 8 | 岩浆灼烧 | magma | `floor_magma.png` `a11e7055` | (1.0,0.62,0.42) | ★ |
| 9 | 冰面打滑 | ice | `floor_ice.png` `9d721b4e` | (0.72,0.86,1.0) | ◇ |
| 10 | 毒沼减速 | swamp | `floor_swamp.png` `c0a5be79` | (0.68,0.92,0.62) | ▽ |
| 11 | 藤蔓阻挡 | vines | `floor_vines.png` `841a1abd` | (0.52,0.85,0.56) | ■ |

出处＝`data.gd:325-342`（表）・`data.gd:751-755`（查表）・八枚 md5 见 §H484 票 `:11-18`。**八档 `rule` 与八枚文件名严格 1:1 且无多余**，这是接线最省事的对应键（不需要新建映射表・⛔ 新常量）。

三处不闭合，设计票必须点名（否则实机必然出现「背景与层不符」）：

1. **1–3 层无主题**：`theme_for_floor(n)` 在 `n<4` 直接 `return {}`，`_apply_floor_theme()` 走 `:4258-4262` 早退分支。⇒ 开局三层要另给背景方案（无图／复用某一张／出 P0 之外的中性底），本批八张覆盖不到。⚠ 另注：`data.gd:323` 与 `:750` 两行注释仍写「按 4→5→6→7 循环」，表已扩到 8 档 ⇒ **注释漂移**，接线票若引用注释会取错数。
2. **第 12 层回卷到 vein**：`CAMPAIGN_FLOORS := 12`（`game_main.gd:62`），`theme_for_floor(12) = 4 + ((12-4) % 8) = 4` ⇒ 终层背景＝与第 4 层同图（`vein`）。终层是 `answer` 叙事层（`next_floor:5035-5040` 在此收束主线），同图是否可接受属方向级。
3. **Boss 三阶段横跨三个主题**：`boss.gd:92-93 phase_theme_index(floor,k) = 4 + ((floor-4+k) % 8)`，`setup()` 在 `:100-103` 装出 3 条 `_phase_rules`/`_phase_tints`；⚠ 另两家是**带偏移的同一函数**：`boss2.gd:7/25` `_theme_offset := 4`（`phase_theme_index(floor_num + 4, k)`）、`boss3.gd:9/29` `_theme_offset := 2` ＋ `posmod(…, 8)`（注释自陈「C-style % 会取负 → 键越界（首跑实证）」）。⇒ 若背景跟随主题，Boss 战会**中途换背景**，且**三家 Boss 的换色起点互不相同**（换图时机＝`_enter_phase`→`_pulse_theme`，`boss.gd:648`/`:670`/`:760`）。⚠ 附一条硬约束：`validate.gd:1186` 断言 Boss 源文件必须同时含 `func _enter_phase(` 与 `func _pulse_theme(` ⇒ 接线若挪动这两个函数名会直接撞闸。

### 四・附：「8」这个数字是钉死的，别用「加一档」来解决 1–3 层没背景

现读到的四处硬闸／硬编码（这就是 `AGENTS.md:112-113` 把「`FLOOR_THEMES` 8→12」列为**永不接**红线的原因：`data.theme_for_floor()` 用 `.size()` 动态取模，而周期判定硬编码 `%8`/`%16`——四处来源不一致）：

| 处 | 内容 | 出处 |
|---|---|---|
| ① | `_ct_assert(Data.FLOOR_THEMES.size() == 8, "⑤6 …（常量自比较）")` | `game_main.gd:2644` |
| ② | 守关／主权／第三 Boss 层判定＝`(n-4)%8==7`／`%16==15`／`%32==23`（**字面量**） | `game_main.gd:4545`/`:4550`/`:4556` |
| ③ | FLAVOR 覆盖分母 `"themes": Data.FLOOR_THEMES.size()`，缺条目即 `problems.append("FLAVOR themes 覆盖不全")` | `validate.gd:496`・`validate.gd:499-500` |
| ④ | 字段闸：每档须有 `name`/`rule`/`pool`，且 `pool` 必在 `FLOOR_POOLS`、`elite`/`boss` 必在 `ENEMIES` | `validate.gd:1239-1249`（`_check_themes`） |

⇒ 加一档要连带动 `FLOOR_POOLS`（`data.gd:313` 只有 1–4）・`FLAVOR["themes/<rule>"]`（`data.gd:623-630` 现正好 8 条）・周期字面量・⑤6 断言，且**改的是 39 枚冻结面里的 `data.gd`／`game_main.gd`／`validate.gd` 三枚**。故 1–3 层与第 12 层的背景方案**不应走「新增主题」这条路**（属主理人裁，编程侧只报代价）。

另两条接线卫生：**(a) 查表键请用 `rule` 字符串**——八枚文件名即 `rule`，而 §H484 票 `:11-18` 的行序是 **trial 号序**（silent/ice/swamp/vines/toxic/magma/vein/pressure），既非表序（vein/toxic/pressure/silent/magma/ice/swamp/vines）也非键序，⛔ 按数组下标取图。**(b) 八字组名在两处正典各存一份**：`FLOOR_THEMES[*].rule`（`data.gd:326-340`）与 `FLAVOR["themes/<rule>"]`（`data.gd:623-630`），二者 1:1；本批八张图与之第三处同名（文件名），**没有第四处**，接线不需新建名册。

## 五・🔴 只读顺手坐实一条现成缺陷（比 `SPR45_裁定` 的记录更严重）

- **缺陷（精确口径）**：**`FLOOR_THEMES[*].tint` 经「地板／墙 modulate」这条通道在正常游玩路径上一帧都不会显示**——不是「第 2 个房间起被覆盖」。⚠ 注意这只否掉 **modulate 通道**，`tint` 本身另有**活着的**消费点：`player.gd:1719-1722`（`theme_hazard` 词缀云直接现查 `Data.theme_for_floor(Game.floor_num).get("tint", …)`）与 Boss 阶段色 `boss.gd:132`/`:665-667`（`_phase_tints[k]` 涂 core／碎片）·`boss2.gd:27/33/39`·`boss3.gd:31/37`——那些不经 `_floor_layer`，不受本缺陷影响。
- 证据链（逐条现读）：`_apply_floor_theme()` 在 `:4279-4283` 写 `_floor_layer.modulate = tint`、`_wall_layer.modulate = tint.lerp(WHITE,0.35)`；随后**任何一次进房**都会 `_enter_room()`（`:4733`）→ `_build_arena()`（`:4755`）→ `:5231-5234` 把两层 `queue_free()` 并**重建**，`:5265-5267` 无条件写 `modulate = FLOOR_TINTS[(floor_num-1) % 5]`（`FLOOR_TINTS` 5 色＝`:68-74`）。
- 关键顺序（这是新增的一环）：`next_floor()` 里 `_apply_floor_theme()` 在 `:5048`，而 `_enter_room(...)` 在 `:5060` —— **主题先刷，进房后刷**，所以本层**第一个房间同样被抹掉**；开局路径同构（`start_run` `:1959` 刷主题 → `:1991` 进房重建）。`_apply_floor_theme()` 的全部调用点＝`:845`/`:1959`/`:1970`/`:2425`–`:3175`（validate 探针族）/`:5048`，**无一处来自 `_enter_room`**。
- ⇒ 与 `SPR45_裁定_生图中转站准入与首单_v1.md:107-108` 的两点差异：①该行号已漂（旧 `_apply_floor_theme :4215-4255`→现 `:4250-4290`；旧 `_build_arena :5218-5220`→现 `:5265-5267`；旧 `_enter_room:4709`→现 `:4733`/`:4755`）；②旧表述「同层第 2 个房间起」偏乐观，实测口径应是**全程不可见**。
- 对本票的意义（不裁、只报）：**背景接线若打算复用 `tint` 做每层重音色，那条通道目前是坏的**；而 `_theme_rule`／倍率／`Game.mark_codex("themes",…)`（`:4263-4264`）不吃这一亏，**只有 modulate 受害**，故修复面很窄。
- ⛔ 本窗未跑引擎采样、⛔ 未加打印、⛔ 未改任何一行——上面全部是源码顺序推演＋行号坐实。若主理人要 R-45-1 那种「固定 seed・逐房间采样 modulate 数值」的可证伪实证，需要另票放行只读探针（现探针不打印 modulate）。
- ⚠ 同时提示：`SPR50_静态大画幅线_方案与首件_v1.md:25`／`:66`（§H464 裁②）已明确 **`tint` 暂不启・保持纯水墨**。⇒ 本缺陷**不影响 P0 八张背景本批落地**，只影响「将来要不要 tint」。是否顺手修＝主理人裁。

## 六・契约侧现读（设计已定的约束，接线⛔ 违反）

- `_tools/spr50_scene/SPR50_静态大画幅线_方案与首件_v1.md:10` 把 P0 八张**直接绑在** `data.gd:325-342 FLOOR_THEMES 现读` 上（＝本票 §四 同源）。
- 同件 `:24`：每张同契约「无人物／无灯／无文字／无暖光源／**中央留空作精灵可读区**／**内容压在下三分与左右边缘**」；prompt 首行同句复述。**⇒ 接线不得在背景之上再叠中景遮挡，且屏幕空间居中裁切的落点会削下三分（见 §三 表第一行）——这是 D-2 的真问题。**
- 同件 `:65`（§H464 裁①）：「**收浅米纸底・⛔ 压暗返工**（纸本水墨定调；若实机嫌亮另议）」⇒ 接线侧若加全屏暗化 ColorRect ＝ 变相压暗，属**另议**范畴，需主理人点头。
- 同件 `:75`（§H466）：「层色系指令失手不判违反・水墨克制优先・层靠形制区分；实机辨识度不够另议」⇒ 八张之间的**可辨识度只能靠实机眼校**，⛔ 截图当判据的老规矩不变。
- 历史裁定链（勿当已废）：`SPR44_待投递…:310` 甲裁「`cellar_bg.png` 只当菜单背景板收・**场景背景那条线本批不开**」→ `SPR45_裁定…:56` 件二「⛔ 现在不动手・等编程侧只读回答后再开单」→ 本件即那份只读回答；`SPR45_裁定…:44` 🔴「**接线优先于产出・⛔ 在确认代码有接口之前不出图**」——⚠ 注：S50 实际是先出图后进仓（§H464–§H484），故 `:44` 这条原则在 P0 上已被后续电令事实上越过，**但 `:56` 末尾「开单后判据已定＝每张成品与其 `tint` 的平均色偏差必过阈值・逐档不得同图」未见后续废止**。本窗不下结论，列为 D-8 请主理人明确。

## 七・待主理人拍的决策点（本窗⛔ 裁）

| 编号 | 决策 | 编程侧现读输入 |
|---|---|---|
| D-1 | 挂世界空间还是屏幕空间？ | 世界＝跟镜头滚（704×448）；屏幕＝不滚但要解决压到瓦片之下 |
| D-2 | 裁切／缩放落点 | 见 §三 表；屏幕铺满＝纵裁 100px・恐削「下三分」契约（`:24`） |
| D-3 | 屏幕空间能否压到世界层之下（负 `layer`） | 未跑引擎验证・需放行只读探针或让设计侧改走世界层 |
| D-4 | 1–3 层背景方案 / 第 12 层是否允许与第 4 层同图 | §四・1/2・**⛔ 建议走「非主题通道」**，加一档主题的代价见 §四・附 |
| D-5 | 八张全载还是按需单载 | 48 MiB vs 6 MiB（§三） |
| D-6 | Boss 阶段要不要跟主题换背景 | §四・3・三家 Boss 起点不同・附 `validate.gd:1186` 函数名硬闸 |
| D-7 | tint 通道（§五 缺陷）修不修・何时修 | §H464 裁②已「暂不启」，修属另票；注意 modulate 通道之外 tint 仍活着 |
| D-8 | `SPR45_裁定…:56` 的「与 tint 平均色偏差必过阈值・逐档不得同图」判据是否仍生效 | 若生效・接线前须先跑该校；⚠ 该判据本身绑 tint，与 §H464 裁②「tint 暂不启」存在张力 |
| D-9 | 深渊（endless）模式下背景如何随 8 周期滚动 | `run_mode` 默认 `"abyss"`（`game_state.gd:99`）、`_is_warden_floor` 等按 `(n-4)%8/%16/%32` 判层（`game_main.gd:4545-4556`）⇒ 19/27… 层背景会重复，是否接受 |
| D-10 | 背景节点归属：新建独立层 vs 复用 `_floor_layer` 同族 | ⛔ 不得进 `_room_nodes`／不得挂 `_floor_layer`（每房 `queue_free` 重建・`game_main.gd:5227-5234`） |

## 八・本件未覆盖（诚实边界）

- 未跑引擎、未起 Godot、未碰沙箱 ⇒ 「实机观感／辨识度／投影上看不看得清」类结论一律空缺（⛔ 截图当判据＋本票只读）。
- 旧欠账不随本件销：E1 指纹口径差异（实测 `a67ff557` vs 票面 `f8f948ff`）、HOLD 尺过严（建议拆断言面／测量面）、DIE `failed` 为只print不进 `Dev.check` 的空心闸、`ogre` 在 0.90 deadline 下恒余 ~7 ms、批2 knight idle 8 格未目视／`knight_hurt.png` 去留——均待主理人另电。
- 接线代码量估算本窗故意不给（⛔ 落接线・给了就是替设计票做决定）。
