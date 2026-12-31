# 主理人自试玩核验报告（非 SMOKE 真人路径真窗试玩・手感／场景融洽／怪物动作／UI 缺陷清单）・v1（主理人・12-31）

- 背景：作者表示「之前其实一直没有开过局……你可以自己试试」。本件为主理人亲自驱动真实游戏窗口（非 SMOKE）的试玩与独立核验记录，不派活、不改工程代码；全部改动建议列候选池候作者点单。
- 硬纪律自证：未改 `scripts/`／`scene/`／`resources`／`project.godot`／冻结表；真存档目录（真实 `%APPDATA%\Godot\app_userdata\test_1`）文件 MD5 总账三次跑前/跑后全等（`630ba31e4957e687016a7f141302f529`）；每趟沙箱 `APPDATA/LOCALAPPDATA`＋实例闸 `51cb89e3`＋Win32 exstyle 实测 `topmost=False`（0 置顶）＋跑后 godot 进程 0＋tracked dirty 0。
- 运行环境实读：引擎二进制为 Steam Godot **4.8.stable**（OpenGL Compatibility 渲染器），窗口 1280×720，`physics/common/physics_interpolation=false`、`physics_ticks_per_second=60`、`vsync=1`、主屏刷新率 **165.00 Hz**。所有试玩趟 `PT` 钩子确认 `_smoke=false`、`Engine.time_scale=1.0`、`player._immortal=false`、`bullet_dmg_mult=1.0`、`fire_rate_mult=1.0`、`extra_count=0`、起手 `zhushan`（朱砂笔），通过真实菜单按钮「开始游戏」的 `pressed` 信号开局，升级卡用真实 `InputEventKey(KEY_1)` 走 `upgrade_panel._unhandled_input` 选牌（兜底 `_pick` 0 次）。
- 驱动与原始数据（gitignored `_tools/spr105_play/`）：
  - `scripts/play_driver.gd`、`run_playtest.sh`；日志 `logs/{play,manual}_{real.log,summary.json,trace.csv}`、`bossbar_probe`（`scripts/bossbar_probe.gd`）；实拍 `shots/*.png`（主窗全部亲自 Read 关键张）；贴图对照图 `monster_id_sheet.png`（防认错怪）。
  - 有效局两趟：`play`（autopilot 内建真打，未暂停真实游戏 **155.0s**、墙钟 167.8s、击杀 52、HP 3→1 存活、4 次升级全由 KEY_1 选牌、发射 841 发）；`manual`（合成真键盘/鼠标左键事件＋warp_mouse 校准，未暂停 **35.3s**，HP 3→0 阵亡、击杀 5，死亡链路触发）。
  - 第一趟早期 `play`（面板卡 165s）系驱动误以为 `upgrade_panel.autopilot` 在开后置 true 会选卡（实际只在 `show_choices` 检查一次，`upgrade_panel.gd:165`）所致，**该趟「冻在原地/ogre hurt 9961 拍」是面板暂停效应、不计游戏缺陷**；仅其中「`Game.time` 暂停照走」被代码与后续正常局复证。

## 一 实测表现正常／好的部分（不冤枉好件）

1. **地面移动很利落**：真 `KEY_D` 按下后约 2–3 拍起速、**8 拍（≈0.133s）** 达到满速 95 px/s；松手到停稳 **0.133s**、滑行距离仅 **6.18 px**；满速 -95 向左按 D 反向过零 **0.133s**。起步/停步/急转向不溜冰。
2. **左键射击与升级选牌链路通**：左键按住 1.2s 实发 4 发，吻合朱砂笔 `interval=0.30s`（非卡弹）；4 次升级面板用 `KEY_1` 键全部正常关掉选牌（`up_fallback_picks=0`）。
3. **Space 技能能触发但存在数拍延迟**：按下 Space 后第 5 拍读 `skill_t` 仍为 0，但随后横幅「极限过载！」与左下「空格·过载！」均出现（技能确实激活）——触发延迟 >3 拍（>50ms），建议编程侧核是否走 R106 输入缓冲延迟路径。
4. **贴四角不露纯黑块**：用真 WASD 走到左上 `(36,28)`（镜头中心 `(160,90)`）与右下 `(661,419)`（镜头 `(544,358)`），画面外圈 24px 边带纯黑像素占比 **0.000**；SPR101 给 `_pcam` 设四界的修正在静态贴边有效。（插曲：房间切换过渡瞬间测得视域瞬态超出 arena 最大约 101px，未见黑图，照记。）
5. **新 `zombie` 在实战里已正常出场和播动作**：手动局第 1 层遇到新 `zombie`（`manual_09`），存活 10.3s，`hurt`（最长连续 0.45s）与接触 `attack`（`act_seq_inc=1, started=1, drop=0`）都真触发，泥褐腐尸造型在灰底上可辨认。对照图确认截图里的肌肉红裤怪＝旧 `ogre`、举骨斧白方头＝旧 32 格径 `skeleton`、拿棍小角怪＝旧 `goblin`，没有把旧怪误算到新怪头上。

## 二 缺陷与体验黑洞（按实战影响排序・均经源码＋实测双重坐实）

### P0-1 假「巨岩虫之王」Boss 血条从开局常驻头顶、跨普通房不消失（UI/自检污染）

- **实测**：两趟独立 run（不同沙箱）从第 1 层普通小怪房起，头顶就挂 `巨岩虫之王 180/360`（条宽实测恰约 50%）的 Boss 血条；在 `play` 155 秒里血条盒可见拍数 `9680`（几乎全程），穿多个普通/精英房不变，甚至 `manual` 玩家死亡（生命 0/3）那张图里仍挂在最上方。
- **根因**：
  - `game_main.gd:321` 非 SMOKE 也执行 `Validate.run()`；`bossbar_probe`（非 SMOKE headless）实测在 `n=0` 帧（`_ready` 内）就收到 **40 次真实 `Game.boss_hp_changed` 发射**（各 Boss 探针构造/受击产生），`validate.gd:6093` 的 V13 自检还硬编码 `Game.boss_hp_changed.emit(120.0, 360.0)`。进游戏第 2 拍 `hud._boss_box.visible` 已是 `true`。
  - `start_run()` 不复位 `_boss_box.visible`；`_enter_room()`（`game_main.gd:5106`）换房清实体直接 `queue_free()` 也不通知 HUD 收 Boss 血条 → 自检残留/已离场 Boss 的血条跨房永久挂着。
  - （注：V13 自身把 `box.visible=false` 收尾了，条值停在 180/360 的具体写点与信号之后无新 emit 的组合留编程侧一行断点即可定位；不影响「启动自检污染真 HUD 且未复位」这一实测结论。）

### P0-2 起手朱砂笔「俗」族对一切 Boss（乙阶）恒 0 伤，且右键炸弹也吃当前枪族一起 0 伤（体验黑洞）

- **规则与代码**：
  - `trace_rank.gd:16` `FAMILY = {"zhushan": "俗", "wd_cinnifuse": "俗"}`；`RANKS_ENEMY` 里 `boss`/`skeleton_king`/`demon`/`dragon` 全为「乙」；`trace_rank.gd:43` 「俗」对「乙」返回 `_void("dissipate")`（`ok=false`）→ `slug.gd:1207` `trace_gate` 失败后**直接 return，不掉血、不播 hurt、不进受击反馈**。
  - 炸弹爆炸 `explode()`（`game_main.gd:7641`）调 `slug.take_damage` → 内部 `trace_gate` 用 `_weapon_family()`（`game_main.gd:7512` 取当前武器 `cur_weapon` 的族）→ **只要手里当前武器是朱砂笔，右键炸弹炸 Boss 同样恒 0 散成烟**。
  - 「丙」阶（`ogre`/`knight`/`minotaur`）被「俗」族 cap 到最多 1.0 伤害（左上播报「食人魔 只懂了一下」），20 血新骑士要硬点约 20 下。
- **实测表现**：155 秒局发射 841 发，进第 1 层 BOSS 房后 Boss 血条满格（372/372）几乎不动，左上角反复挂「巨岩虫之王 散成烟」（`hud.gd:777` 痕阶播报位），画面没有解释「为什么打不动」。玩家开局槽 1 为空（`weapon_slots` 只有槽 0 朱砂笔），没捡到第二把武器就进 Boss 房时缺少常规输出口（其它非 `zhushan`/`wd_cinnifuse` 武器默认「器」族可打乙阶；`术` 族 dot 与「讳」也能打）。
- **定性**：痕阶数值表是实稿正典（`trace_rank.gd` 注释 §1.4/1.8 硬约束），不建议乱改数值；问题在于**呈现与引导缺失**（怪头顶/血条无明确「免疫/换族」提示，只在左角写「散成烟」，且炸弹跟随手持枪族判定）。改呈现不改规则可保 E1 思路；炸弹改独立族属规则微调，须单独评估并候作者裁。

### P0-3 敌我子弹同色、同形、同贴图，视觉大框远超碰撞半径，`tint`/`scale_f` 参数被丢弃（弹幕手感与画风硬伤）

- `bullet.gd:27` `setup(..., tint: Color, scale_f: float, ...)` 收了 `tint` 与 `scale_f` 但**函数体及全类从未使用**；`bullet.gd:75` 无论 `friendly` 与否统一 `s.texture = Assets.at(Assets.T_TURRET, Assets.TURRET_SHOT_RECT)`（`assets.gd:102` `Rect2(34, 2, 12, 18)`）＋`s.scale = Vector2.ONE * 0.9`、默认原色不染色。
- 调用侧 `game_main.gd:7658`（玩家弹）与 `:7676`（敌弹）都只是 `setup` 后 `add_child`，无外部补色。
- **实测画面**：`manual_02`/`play_04` 里子弹是斜飞或竖立的灰黑小长牌（往右飞画成竖条，截图约 6–20px 宽、30–48px 高的旋转矩形框），「朱砂笔」的橘红 `tint(1.0,0.62,0.25)` 完全没体现；**我方弹和敌方弹在视觉上无法区分**，只能凭碰撞方向猜。而碰撞圆半径只有 3 世界 px（`bullet.gd:68`）→ 视觉矩形面积约 `12×18` vs 碰撞圆面积 `π×3²≈28`，**视觉面积约是碰撞圆面积的 7.7 倍**（宽高大一圈半），弹缝与擦边命中都会误判。

### P1-1 slug 系 Boss 血条名字恒写死「巨岩虫之王」，2/3 层 Boss 真身与横幅名矛盾（命名错乱）

- `slug.gd` 全文件 **0 次** emit `boss_phase_changed`；`boss_hp_changed` 信号只带 `(hp, max_hp)` 不带名字，`hud.gd:385` 每次血条盒由隐→显都硬写 `_boss_name_label.text = "巨岩虫之王"`。
- `Data.boss_for_floor` 在非主题层取 `BOSS_BY_FLOOR = {1:"boss", 2:"skeleton_king", 3:"demon"}`（`data.gd:622`），生成侧（`game_main.gd:5214` 等）按它刷 Boss → **第 2 层 BOSS 房真身是新骷髅王 `skeleton_king`、第 3 层是 `demon`**；但 `_actual_boss_name()`（`game_main.gd:5070-5076`）只按主题层/7 层分支取名，非主题层一律返回「巨岩虫之王」，导致 2 层骷髅王房的入场横幅、头顶血条名、击溃横幅（`:5004`）全叫「巨岩虫之王」。（`:5068` 注释误以为 `boss_for_floor` 会返回主题 Boss id，注释与 `BOSS_BY_FLOOR` 数据表已脱节。）
- 第 1 层 BOSS 房真身是旧 `slug` row 3 的 `boss`（240 基血，缩放后 372 与实测吻合），不是新怪。

### P1-2 新怪浅层曝光率过低（为什么前两趟 155s＋35s 基本只见 zombie）

- `FLOOR_POOLS`（`data.gd:571`）：
  - 1 层：`rusher:6, goblin:5, skeleton:3, wolf:2, zombie:1` —— 本批新怪只有 `zombie` 权重 1，其余 4 种都是旧 32 格径杂兵；精英 `ogre`（`ELITE_BY_FLOOR`）。
  - 2 层：池里 **0 家本批新怪**（`knight` 只作 2 层精英房怪出现，且是丙阶吃朱砂笔 cap）。
  - `vampire` 第 3 层池才进；`knight` 普通池第 4 层池权重 1；`shadow` tex 由 `echo`（只在 `SQUADS["echo_pack"]` `min_floor:7` 编队，`data.gd:669`）与 `jing_tong`（第 9 层签名怪）使用，**前 6 层常规局基本看不到新 `shadow`**。
  - 新三 Boss：`skeleton_king` 在 2 层 BOSS 房及 4/9 层主题层，`demon` 在 3 层 BOSS 房及 5/8/10 层主题层，`dragon` 在 6/11 层主题层（且 2/3 层名字被错叫虫王，见 P1-1）。
- 结论：作者若只浅尝前几层，主要看到的仍是旧 32 格径四杂兵（rusher/goblin/skeleton/wolf）＋旧 ogre＋1 层旧 Boss。下一波「怪物形象不过关」打磨若讲投入产出，**1–2 层主力 32 格径杂兵和池子曝光优先级高于沉在 7/9 层的怪**（改池会动 E1 指纹，须作者明确授权重定 E1 才能碰）。

### P1-3 场景融洽与画风割裂（亲自 Read 多图确认）

- **背景叠床架屋**：`manual_02`/`manual_04`/`manual_05`/`manual_09`/`manual_14` 显示房内是**半透明浅灰方格砖块（多块带斜三角白斑）直接叠在大幅灰绿水墨远山底图上**，山水从砖缝里透上来，像「半透明塑料格片浮在山水画上」，再加一圈灰砖墙，三层材质互不统一；而普通无主题层又是纯灰砖地（`play_04`），有无背景底图两种房间底色跳变明显。
- **风格拼贴与图标噪音**：场上纯红高饱和大箱子（UI 风扁平色块）、黄黑警示条、黑白同心圆靶心图标与蓝色菱形图标多个叠串在怪身上/半空（`manual_09`/`manual_14`），像调试标签贴在场景里。
- **新旧精度落差**：旧 32 格径 `goblin`（方脸小角拿棍）/`skeleton`（白方块头）放大到屏高约 50–80px 后明显方块感，旁边是细节翻倍的 64 格径新怪与新主角斗笠红绸，一屏里像两代游戏素材拼在一起。
- **主菜单可读性**（`play_01_menu.png`）：水墨碑林底画意境好，但左侧「入六道 · 清异常 · 记归途」「ROGUELIKE / 六道拾痕录」「近 7 日」浅灰字压浅底几乎看不清；右侧按钮半透明底叠在黑石碑柱上影响文字（尤其「深渊档·通关解锁」）；底部版本行仍写 `v1.1 · Sprint 11 · 按 Esc 暂停`（文案陈旧且低对比）。

### P1-4 计时、动作槽、顿帧与杂项小账

1. **暂停期 `Game.time` 照走、HUD 计时与结算存活时间都跟着虚增**：
   - `Game` autoload `process_mode=PROCESS_MODE_ALWAYS`（`game_state.gd:140`）且 `_physics_process` 只判 `if not playing: return`（`:191-192`），暂停时没人把 `playing` 置 false（全仓 `Game.playing=false` 写点只有死亡/结算/特定结束函数，不含 `toggle_pause`、升级面板、主菜单）→ **暂停时 `Game.time` 按 1:1 真实秒累加**。
   - HUD `process_mode=ALWAYS` 的 `_process`（`hud.gd:1062`）每帧刷 `_time_label.text = Game.fmt_time()`（`fmt_time` 取 `int(time)`）；结算「存活 %s」（`hud.gd:1239`）同样吃 `Game.fmt_time()`。
   - 实测：第 1 趟卡在升级面板约 166s，`Game.time` 从 9.15 涨到 175，右上角从 `00:09` 走到 `02:55`；第 2 趟正常玩仅 4 次选卡（每次停约 0.65s＋按键间隙）就漏了 `pause_clock_leak_s = 6.32s`。主菜单停留期（`playing` 在 `_ready` `Game.reset()` 后为 true）同理会计入。
   - 修时注意：SMOKE 下 `Game.time` 被不少探针当仿真钟（含 `paused=true` 的探针窗口），直接在 `Game._physics_process` 加 `paused` 早退可能动 E1/探针计时 → 优先路线 A：HUD 计时与结算存活时长改用「非暂停累计秒」变量（不动 `Game.time` 物理钟与 E1）；路线 B：加 paused 早退但须先过 ENVBASE E1 与 R7/R106 计时回归。
2. **动作槽缺口导致 Boss/冲锋怪动作大量落空（纯素材可补一半）**：
   - `slug.gd` 触发面：接触 `:543` 传 `"attack"`、远程爆发 `:794` 传 `"skill"`、leap/冲锋/Boss dash windup `:852` 传 `"skill"`；`_set_act`（`:257-268`）奇数次播 `primary`、偶数次播 `"combo"`，且 `_boss_volley`（Boss 每 3.2s 弹幕）**根本没调 `_set_act`**。
   - 本批只落了 `attack` 槽，没落 `combo`/`skill` → 实测 `play` 里 `boss` 类动作请求 `_act_seq` 增 6 次、`_act_on` 置位成功 **0** 次、6 次全落空，`an_ticks` **100% 是 `walk`（1846/1846 拍）**；`wolf`（leap）2 次请求也全落空；手动局 `zombie` 接触 1 次成功播 `attack`。
   - **零代码补法**：给这 7 家补 `<tex>_skill.png`（冲锋/前摇 4 格）和 `<tex>_combo.png`（第 2/4/6 次动作 4 格）纯新增 png，`Assets.monster_frames`（`assets.gd:298`）原生加载这两个槽、无 `.gd` 改动、不碰冻结表、不破 E1。Boss 远程齐射若也要播动作，需在 `_boss_volley` 加一行动画触发调用（由编程侧改并验 E1）。
   - **hurt 高频重入/后仰占比偏高**：`ogre` 在弹幕命中下 `hurt` 帧占存活 63%（1848 vs walk 1056），89 次切入 hurt，最长连续 0.45s（手动局）——像一直挨打僵直不太推进，是否加 hurt 触发最小间隔属手感微调（会影响受击手感与探针，先候裁）。
3. **顿帧**：`hitstop_total_ticks=0`（155 秒局 0 次顿帧）——普通怪远程命中无顿帧（`slug.gd:1255` 只对 `variant=="boss"` 置 hitstop，非 boss 近战首击另有入口但这把远程全程未触发）。远程枪斗缺一点命中重量感，可作为手感打磨候选小项（须评估每发顿帧对 E1/节奏的影响，不宜直接大改）。
4. **165Hz 屏 + 60Hz 物理拍 + `physics_interpolation=false`**：渲染帧间隔 `p50/p95 = 6.06ms`（165Hz 满帧，全程仅 18 帧 >25ms），物理拍墙钟间隔 `p50=18.06ms`（165 不能被 60 整除导致 2/3 渲染帧交替步进）→ 镜头跟物理目标步进时会有 2 帧/3 帧交替的微顿挫（作者早前提过「手感忽快忽慢」，SPR101 也立过时基观测）。开物理插值或镜头插值属于工程设置/相机行为改动，需编程侧开分支评估验证（不擅改 `project.godot`）。
5. **空 Tween 引擎报错 7 次**：`apply_audio_settings()`（`game_main.gd:7904-7910`）`tw.set_parallel(true)` 后 `for p in _bgm: if p.playing: tw.tween_property(...)` —— 两路 `_bgm` 都没在 `playing` 时一个 tweener 都没加，空 tween 起步触发 7 次 `ERROR: Tween (bound to /root/Main): started with no Tweeners`；同时说明这些调用点上 **BGM 两路都没响**（`S104` 之前回归只看三族 `^\[WARNING` 等口径未拦这条 `ERROR: Tween`——本批非 SMOKE 真窗才抓到）。纯守卫修复（无 tweener 时 `tw.kill()`/不建）零风险。
6. **照记非缺陷**：`manual` 死亡图（`manual_14`）因驱动在 dead 当拍立即抓图，结算面板尚未弹出、`die` 动画仅走 1 拍——**死亡结算 UI 与玩家倒地动画本批未取得有效帧，不作「无结算」判词**，下次专门补一张死后等 2.5s 的图即可。

## 三 建议的下一批打磨优先级（候作者点单・不自动开工・全不加新功能）

- **第一批（P0 纯修坏，最推荐先派，价值/风险比最高）**：
  1. **假 Boss 血条与名字链**（编程侧）：启动自检结束后复位 Boss 血条 UI（或自检期解绑信号到真 HUD），`start_run`/`_enter_room` 清场同步收血条；slug Boss 血条名改从真实 `variant` 的 `Data.ENEMIES[name]` 取（修掉骷髅王/恶魔被叫虫王）。纯 UI/自检边界，跑 ENVBASE 保 E1 `a67ff557` 不变。
  2. **子弹敌我可读与弹体尺寸/tint 落地**（编程侧＋美术侧）：`bullet.gd` 应用 `tint`/`scale_f`、换用尺寸贴合碰撞圆（如 6–8 世界 px 小弹芒/墨点/短符笔锋，不再用 12×18 大框）的弹体贴图，敌弹统一高辨识敌色（或加描边/敌形）与我方弹明确区分；不动速度/伤害/碰撞半径数值 → E1 应不变（跑 ENVBASE 实证）。若要新画弹体原图走生图中转站，⛔ Qoder ImageGen。
  3. **空 Tween 守卫＋BGM 两路未播原因排查**（编程侧）：消灭 7 条 `Tween started with no Tweeners` 报错并确认 BGM 正常响。
  4. **暂停计时与结算存活时长口径**（编程侧）：优先不动 `Game.time` 物理钟的独立非暂停计时方案，保 E1 与 SMOKE 探针零漂。
- **第二批（动作补全＋浅层观感，可紧随第一批）**：
  5. **7 家补 `<tex>_skill.png` 与 `<tex>_combo.png`**（美术侧出 4 格条带，主窗判收后编程侧只落 png＋重导，0 `.gd` 改动、0 冻结表改动、E1 不动）：让 leap 前摇、Boss windup、偶数次接触都有真动作播；Boss 齐射 `_boss_volley` 动作触发另行评估（若改 1 行 `.gd` 由编程侧验 E1）。中转站图像上游若恢复可用扩散，未恢复用已验证的小幅刚体派生（不追求大甩角指标）。
  6. **场景地砖与水墨底图分层治理**（美术窗出方案＋编程侧落参数）：房内地面不透水墨山水（或把山水退为墙外远景/压至极低对比纹理），统一地板与墙体材质；墙外边缘做非纯黑的暗岩/雾带自然收边（回应作者「场外黑块、不要同质闪眼」）；纯红大箱与黑白图标串降饱和统一像素描边。改动需保证房内亮度/可读性与主角红绸唯一高饱和焦点不被抢，并过既有 ENVBASE。
- **第三批（涉及设计呈现/规则权衡，须作者明确点头才动）**：
  7. **痕阶「散成烟」信息透明化**：不改痕阶伤害表，把免疫原因写成玩家能看懂的提示（首次/持续免疫时血条旁或怪头顶短提示「此物压不住它：需换器/术族武器」，替换/补强左角小字「散成烟」）。是否让炸弹脱离手持武器族固定按「器」算、是否给开局槽 1 配一把非俗兜底武器——都会触及规则/E1，单列候作者一句话裁决。
  8. **浅层刷怪池与新怪曝光调整**（如 1–2 层池加入 knight/vampire/shadow 系低权重、或提升 zombie 权重）＋ **1–2 层主力旧 32 格径四杂兵（goblin/rusher/skeleton/wolf）换代**：这两项直接决定玩家开局第一印象，但改池/刷怪权重会改变固定种子刷怪序列 → **E1 指纹会变，必须作者明确授权重定 E1 后走正式重定批**。Boss 改层分配同理候裁。
  9. 其他候选：物理插值/镜头微顿挫评估、远程普通怪轻微顿帧手感小试、`ogre` hurt 重入节流、`Space` 技能数拍延迟路径核查、主菜单文字对比度与版本号文案、死亡结算与倒地动画专门实拍补测。
