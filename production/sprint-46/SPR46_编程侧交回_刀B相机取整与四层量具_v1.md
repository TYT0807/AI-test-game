# SPR46・编程侧交回・刀 B 相机取整与四层量具・v1

- 扫描时刻：**2026-12-10 11:07:12**（本机时钟・`_tools/sp46_quality/r268_identity_scan.py` 现扫输出・下文所有 md5／枚数均为该时刻现扫・V-VI-3・本件自身 md5 因自指不写在文内，随交回消息报）
- 依据单：`production/sprint-46/SPR46_主理人核验_刀A与七条裁定_v1.md`（七条裁定）・`production/sprint-46/SPR46_实施单_编程侧_第二刀_甲1prime与相机取整_v1.md`（身份见现扫）・`production/sprint-46/SPR46_验证口径_画质整改_v1.md`（29 条 V-* ID）
- 本件为**新档另立**・⛔ 回改任何历史 log 与历史回执・⛔ 判画质・⛔ 裁方向・⛔ 改断言口径（口径疑点全部走 §十二 待裁）
- 刀件身份：驱动 `r266_blade_b_shot.py`＝**e88e8a18**・引擎侧 `r266_blade_b_shot.gd`＝**5d199884**・分区量具 `r264_layer_measure.py`＝35e66869・贴图户口 `r267_tex_inventory.py`＝81a39ab3・身份现扫 `r268_identity_scan.py`＝本轮新建・主理人件 `_tmp/s46_r263_grid_measure.py`＝cfcd36b1（⛔ 改动・只 exec 其函数段）
- 行前缀：驱动 `SM|`／引擎 `SD|`／分区 `LM|`／贴图户口 `NG|`／身份现扫 `IS|`・⛔ 与 R|／T|／Q|／U|／V|／W|／X|／CT|／Z|／K|／H|／S|／Y|／B|／P|／O|／N| 混计
- 交付物门位总结：**刀 B 已按令落盘两行，但恒等门在全部 5 个游戏档为红（落格帧 0/66）**——红因不在我的式子，在 `phantom_camera_host.gd` 每物理帧整体覆写 `camera_2d.global_transform`（行号与逐档实测见 §四）・我 ⛔ 自行改 host・⛔ 自行改 ZOOM・只把门位与实测补救一起交回

## 〇・出口自检（逐字三行）

```
date:            2026-12-10 11:07:12
刀B改动:         scripts/game_main.gd 取整行数=2 (L4916/L5428) 新md5=9eada1f4 B=545146 LF=10756 CR=10756
刀B门位:         恒等门 红 5/5 游戏档（落格帧 0/66）・正向扰动档 x_snapprobe run2 绿 66/66 run1 红 65/66
```

- 口径名：**取整行数=2** ＝被改的源码行数（非文件行数；文件行数＝LF=10756）・现扫命令与原文见 §二。
- **红 5/5** 口径＝`SD|SNAP` 的 `恒等门dx_最大==0.000000=false` 的档数／参与判定的游戏档数（⛔ 计 m1/m2 两个菜单档・那两档 `=N/A・菜单档无相机采样`）・分母来源 `r266_blade_b_shot__run2.log` 行 42/61/80/99/118。
- **0/66** 口径＝`dx_落格帧数`＝|cam−(cam×K)/K 取整| 严格为 0 的采样帧数／该档采样帧总数（`分母=66`）・⛔ 阈值化（裁定 4）。

## 一・身份现扫（本件全部所据盘上件）

| 件 | md5_8 | B | LF | CR | mtime |
|---|---|---|---|---|---|
| `scripts/game_main.gd` | **9eada1f4** | 545146 | 10756 | 10756 | 12-10 10:45:34 |
| `scripts/validate.gd` | f139329d | 70384 | 1417 | 0 | 12-09 21:52:41 |
| `scripts/assets.gd` | 0056ac94 | 27985 | 670 | 0 | 12-09 21:38:59 |
| `scripts/player.gd` | 163a94d5 | 169999 | 3314 | 0 | 12-09 08:47:22 |
| `scripts/merchant.gd` | 92242d06 | 943 | 32 | 0 | 11-15 18:11:50 |
| `addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd` | 397cec97 | 54986 | 1485 | 1485 | 11-05 00:12:36 |
| `project.godot` | eed0440a | 1280 | 52 | 0 | 12-09 23:41:00 |
| `resources/texture/hero128_atlas.png` | c8e6dc5f | 49317 | — | — | 12-09 09:12:07 |
| `production/sprint-21/SPR21-FROZEN.md5` | 3ce6d326 | 2084 | — | — | **12-08 10:46**（⇒ ⛔ 本回合刷过・V-IV-2 未越权） |

- 主理人单里给的期望值 `7a536120/544790/LF10756` ＝**刀 B 落盘前**的旧身份・现扫为 `9eada1f4/545146/LF10756`・差 **356 B＝2×178**（两行各自同行替换・LF 不变 ⇒ ⛔ 增删行）。
- `phantom_camera_host.gd` mtime 11-05 00:12:36・md5 与刀 A 交回件登记值 **397cec97 逐字相同** ⇒ 本回合 ⛔ 动过第三方 addon（否定句凭据＝`md5sum addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd`）。
- addon 内 `phantom_camera_2d.gd` 的真实路径 ⛔ 在我猜的位置：现扫 `ls addons/phantom_camera/nodes/2d/phantom_camera_2d.gd` → `No such file`；正主在 `addons/phantom_camera/scripts/` 下（下文行号按 `find addons/phantom_camera -name phantom_camera_2d.gd` 实读件引用・见 §四）。

## 二・刀 B 落地（相机取整・因子＝`root.size.x / visible_rect.x`）

现扫原文（`IS|SNAP-LINE`・两处逐字相同）：

```
L4916|camera.position = (player.position * (ZOOM * float(get_tree().root.size.x) / get_viewport().get_visible_rect().size.x)).round() / (ZOOM * float(get_tree().root.size.x) / get_viewport().get_visible_rect().size.x)
L5428|camera.position = (player.position * (ZOOM * float(get_tree().root.size.x) / get_viewport().get_visible_rect().size.x)).round() / (ZOOM * float(get_tree().root.size.x) / get_viewport().get_visible_rect().size.x)
```

- `IS|SNAP|取整行数=2・旧式裸赋值行数=0・新式全文出现次数=2`（口径＝子串 `camera.position = (player.position * (ZOOM` 命中数・否定句凭据＝`grep -c 'camera.position = (player.position \* (ZOOM' scripts/game_main.gd` → 2）。
- 取整因子＝`ZOOM × k_phys_REAL`・`k_phys_REAL = root.size.x / visible_rect.x`・符合单里「因子＝`root.size.x / visible_rect.x`」＋「ZOOM 一并入因子」（`ZOOM`＝`game_main.gd:67 const ZOOM := 3.0`・⛔ 自定 ZOOM）。
- **LETTERBOX 对照**（令：加 `get_screen_transform().get_scale().x` 对照・不等则打 `LETTERBOX`）：逐档现扫 `SD|GEOM`・**全部相等 ⇒ 6/6 档 `LETTERBOX=false`**：

| tag | k_phys_REAL | screen_transform_scale_x | 相等 |
|---|---|---|---|
| a_idle_f1920 / b / c / e / x | 2.000000 | 2.000000 | 是 |
| d_idle_w1280 | 1.333333 | 1.333333 | 是 |
| m1_menu_f1920 | 2.000000 | 2.000000 | 是 |
| m2_menu_w1280 | 1.333333 | 1.333333 | 是 |

- 另一对照 `k_phys_ORDER = content_scale_size.x / visible_rect.x` ≡ **1.000000**（canvas_items 拉伸下恒为 1）・⛔ 拿它当 k_phys（单里已明・本件复述）。

## 三・恒等门逐档实测（裁定 4＝恒等・⛔ 阈值化）

来源 `r266_blade_b_shot__run2.log` 行 42・61・80・99・118・137・146・155（`SM|VERDICT`）与 `SM|T-SNAP`：

| tag | 恒等门 | dx_最大 | dx_中位 | dy_最大 | 落格帧 dx | K_runtime | K 整数 | 未取整对照 dx_最大 | 对照非零 |
|---|---|---|---|---|---|---|---|---|---|
| a_idle_f1920 | **红** | 0.488037 | 0.417542 | 0.491608 | **0/66** | 6.000000 | true | 0.492798 | 是 |
| b_walk_f1920 | **红** | 0.488037 | 0.370972 | 0.491608 | **0/66** | 6.000000 | true | 0.499878 | 是 |
| c_combat_f1920 | **红** | 0.488037 | 0.404846 | 0.491608 | **0/66** | 6.000000 | true | 0.444153 | 是 |
| d_idle_w1280 | **红** | 0.267090 | 0.209229 | 0.490112 | **0/66** | 4.000000 | true | 0.436890 | 是 |
| e_idle_f1920_rpt | **红** | 0.488037 | 0.404846 | 0.491608 | **0/66** | 6.000000 | true | 0.436646 | 是 |
| x_snapprobe_f1920 | **绿** | 0.000000 | 0.000000 | 0.000000 | **66/66** | 6.000000 | true | 0.492798 | 是 |
| m1_menu_f1920 | N/A | None | — | — | None | None | None | 无对照 | ⛔ 计红计绿 |
| m2_menu_w1280 | N/A | None | — | — | None | None | None | 无对照 | ⛔ 计红计绿 |

- 「未取整对照」列＝**同档不落格**的对照组（`SM|CONTROL-LINE` 引刀 A r262 run6 的 `R|T-DEV` 行・分母=71），全部非零 ⇒ 量具有分辨力（V-VI-2 正向扰动要求满足）・对照若也 0 本门要判「未交」，已按此自检。
- 恒等门本身按「|x−round(x)|≤0.5 恒成立」的教训只用 **dx_最大==0.000000**，⛔ 任何 ε。

## 四・门为何是红：host 每物理帧整体覆写（行号证据・逐档实测）

盘上正典（现扫读行，⛔ 推测）：

- `addons/phantom_camera/scripts/phantom_camera_host/phantom_camera_host.gd:877 func _pcam_follow()` — 每物理帧跑；
- `:882 if _active_pcam_2d.snap_to_pixel:` — 默认走不进该分支；
- `:884` / `:886` `camera_2d.global_transform = ...` — **整体覆写**，把我在 `game_main.gd:4916`/`:5428` 写的 `camera.position` 连 `position` 一起换掉。
- `snap_to_pixel` 默认 false（`phantom_camera_2d.gd:213`）・全仓 `scripts/` 与 `scene/` 对它 **0 次赋值**：`grep -rn 'snap_to_pixel' scripts/ scene/` → 空输出（存在性否定）。
- `phantom_camera_2d.gd:813-814` SIMPLE 分支 `_follow_target_position = _get_target_position_offset()`，而 `:1099-1100` 该函数＝`follow_target.global_position + follow_offset` ⇒ **`game_main.gd:4917 _pcam.global_position = player.position` 同样被覆盖**（这条是我本轮新推论，实测见下行）。

逐档实测（`SM|T-HOST-OVERRIDE`・分母=66 帧・末样本 f=80）：

| tag | cam（末样本） | 按 K 取整的 player | cam==取整值 | _pcam==player 原始位置 | cam==_pcam |
|---|---|---|---|---|---|
| a | (352.597076, 208.177933) | (352.666667, 208.166667) | false | **66/66** | 26/66 |
| b | (352.597076, 208.177933) | 同上 | false | **66/66** | 22/66 |
| c | (352.597076, 208.177933) | 同上 | false | **66/66** | 22/66 |
| d | (352.316772, 215.605988) | (352.250000, 215.500000) | false | **66/66** | 17/66 |
| e | (352.597076, 208.177933) | 同上 | false | **66/66** | 22/66 |
| x（探针） | (353.000000, 208.000000) | (352.666667, 208.166667) | false | **66/66** | **0/66** |

- 结论 1：`_pcam == player 原始位置` 在 6 档全是 **66/66** ⇒ 我在 :4917 写的钉姿赋值对 pcam 无效（被 host 重算覆盖）。
- 结论 2：a–e 档 `cam` 与 `_pcam` 末样本逐字相等 ⇒ `:4916/:5428` 的取整值活不过当帧。
- 结论 3：x 档 `cam=(353.000000, 208.000000)`＝host 自己按**整数世界像素**落格的结果（`cam==_pcam` 0/66 即证它插了手），而整数世界 px 必然落在 1/K 格上（K=6・353×6=2118・208×6=1248）⇒ 门转绿。
- ⛔ 我自行处置（走 §十二 待裁 (a)）：可选落点有 ①在 `game_main.gd` 每帧构造后设 `_pcam.set("snap_to_pixel", true)`（＝把裁定 4 的「相机取整」语义交给 addon 的整数世界 px 落格）・②改 `camera_2d` 的写入时机到 host 之后・③按本单字面在 `add_child` 前取整（＝本件实测无效）・我按 ③ 交回并只把 ①② 作实测登记。

## 五・正向扰动两读（V-VI-2）・snap_to_pixel 探针

同一开关、两个独立进程，读数不同，我都交：

| 读法 | 来源 | dx_最大 | dx_中位 | dy_最大 | 落格帧 dx／dy | 恒等门 |
|---|---|---|---|---|---|---|
| run1 | `r266_blade_b_shot__run1.log`（10:55） | 0.042358 | 0.000000 | 0.121490 | **65/66 ・ 65/66** | 红（1 帧漏格） |
| run2 | `r266_blade_b_shot__run2.log`（11:00・交付轮） | 0.000000 | 0.000000 | 0.000000 | **66/66 ・ 66/66** | 绿 |

- 口径＝探针只在刀内运行时设 `_pcam.snap_to_pixel = true`（`SM|T-PROBE|pcam_snap_to_pixel_now=true|pcam_follow_mode=2|pcam_class=PhantomCamera2D`）・⛔ 改 `scripts/**`、⛔ 改 addon。
- run1 那 1 帧＝开关生效后 host 第一次 follow 之前的采样（帧号在 `dx_不落格样本帧号`・run1 未打印前 8 项因全落格）；两读并列，⛔ 我裁哪个算「稳定达成」——**恒等门要 66/66 才算恒等，run1 的读法下它不成立**（§十二 待裁 (e)）。
- 关键否证：落格 ⇏ 主角变硬。`SM|DELTA-PROBE`：x ⊖ a 全帧逐像素差异 295038/2073600=**14.23%**（差异 bbox=1920x1080@(0,0)），而主角槽窗 `len1=1586/4966=0.3194`、`len6=598`、`len12=148`、独色 75 在 a 与 x **两档逐字全等**（窗位仅从 (866,378) 移到 (864,380)）⇒ 相机相位不是主角 1px 游程的因。

## 六・四层量具（V-I-8）・「1px 游程来自哪层」有答案了

来源 `r266_blade_b_shot__run2.log` 的 60 条 `LM|SHARE`／60 条 `LM|INTAXIS`／30 条 `LM|COLOR`（a_idle_f1920 档・全帧 1920x1080）。窗位：主角槽 192x192@(866,378)・地砖带 960x192@(482,545)・背景带 960x192@(482,212)・UI 顶带 1920x72@(0,0)・UI 底带 1920x72@(0,1008)。

| 层 | 轴向 | len1 run 占比 | len1 px 占比 | len6 run 占比 | 长度被 6 整除占比 | 中位 | 独色数 |
|---|---|---|---|---|---|---|---|
| 主角槽 | 水平 | **0.3194**（1586/4966） | 0.0430 | 0.1204 | 0.1998 | 2 | 75 |
| 主角槽 | 垂直 | **0.3095**（1696/5480） | 0.0460 | 0.1170 | 0.1856 | 2 | 75 |
| 地砖带(脚下) | 水平 | **0.0000**（0/6500） | 0.0000 | 0.5657 | — | 6 | — |
| 地砖带(脚下) | 垂直 | 0.0521（426/8178） | 0.0023 | 0.4813 | — | 6 | — |
| 背景带(头顶) | 水平 | **0.0000**（0/6284） | 0.0000 | 0.5885 | — | 6 | — |
| 背景带(头顶) | 垂直 | **0.0000**（0/8850） | 0.0000 | 0.5275 | — | 6 | — |
| UI 带(顶) | 水平 | 0.0270（145/5363） | 0.0010 | 0.4186 | 0.7335 | 6 | — |
| UI 带(顶) | 垂直 | 0.0141（152/10812） | 0.0011 | 0.3343 | 0.5141 | 6 | — |
| UI 带(底) | 水平 | 0.0372（385/10340） | 0.0028 | 0.2857 | 0.4302 | 6 | — |
| UI 带(底) | 垂直 | 0.0326（473/14513） | 0.0034 | 0.2677 | 0.3301 | 6 | — |

- **答案：1px 游程只来自主角槽。** 世界层（地砖带＋背景带）水平方向 len1／len2 **严格 0 条**（0/6500・0/6284），len6 占 57%／59%，中位 6 ⇒ 世界层整数链 **已成立**；UI 带 len1 只有 1.4–3.7%，且中位 6、len6 42%／27%，属 HUD 文本自身的抗锯齿描边。
- 主角槽独色数 75（RGBA 逐字）・灰度 16bin 非零桶 **13/16**（掩码 `1111111111111000`）・⛔ 我拿它当画质门（V-VI-5・主理人 §四-1）。
- 1280 档（K=4）主角槽 len1 更高：水平 **0.4662**（1952/4187）、6 整除占比 **0.0504**・中位 2 ⇒ 非 6 倍率的窗口让主角更碎（世界层仍 len1 水平 0.0000）。
- 「12–15%」落点：我这套四层量具在主角槽的**两个口径**分别是 run 占比 31.94%／px 占比 4.30%（1920）、46.62%／5.30%（1280），⛔ 任一口径等于 12–15%。你的 12–15% 若来自 r264 对**刀 A** 帧的主角槽或来自另一种分母，请给口径名，我按它重算不重判（§十二 待裁 (f)）。
- 本件仪表自身缺陷登记：`LM|LAYER` 的 `窗=…@(0,0)` 是 r264:100-101 硬编码，⛔ 真窗位（真值见本表头）；r266 只调 `LM.axis_report`，⛔ 产出 `LM|SLOTBOX`／`LM|BAND`／`LM|UIBAND` 行（否定句凭据＝`grep -c '^LM|BAND' _tools/sp46_quality/r266_blade_b_shot__run2.log` → 0）。

## 七・红绸窗落点复算（用主理人自己的函数・⛔ 我另造判据）

`r267_tex_inventory.py` 直接把 `_tmp/s46_r263_grid_measure.py` 的 `png_read`／`hero_box`／`report` 函数段 exec 进来（`SM|R263-LOAD|md5_8=cfcd36b1|bytes=5995|exec 前 5120 行・跳过其自带 main（第 133 行起）`），再用同一 `r>110 且 r-g>55 且 r-b>55`（r263:127）复算：

| 档 | 他的窗（中央 25%..75% 红框中心±96） | 窗内主角 px | len1 | 独色 | 我的窗（人物差分框中心±96） | 窗内主角 px | len1 | 独色 |
|---|---|---|---|---|---|---|---|---|
| 刀A a_idle | 192x192@(1008,492) | **0／36864＝0.0000** | 0/1626＝**0.0000** | **9** | 192x192@(862,378) | 6368＝0.1727 | 0.3271 | 77 |
| 刀B a_idle | 192x192@(1009,501) | **3／36864＝0.0001** | 33/1601＝0.0206 | 11 | 192x192@(866,378) | 6390＝0.1733 | 0.3194 | 75 |

- 他的 `hero_box` 只搜 `x∈[480,1440) y∈[270,810)`（r263:122-124）・pad=48 对称不影响中心・中心 (1105,597)；人物差分框中心 (962,474) ⇒ 窗心偏 **(−143,+123)**；全帧口径的红 bbox 更散：红 px 7848・bbox **1768x993@(24,79)**（一把横贯全屏的红绸／红 UI 都被当「人物」）。
- 于是「主角层 len1=0.0%・独色 9」是**地砖＋背景**的读数（窗内主角 px＝0），与 §六「世界层 len1 严格 0」完全吻合 ⇒ 两把尺子不打架，是他的窗没框到人。
- 顺带把他只印 2..12 的谱补齐：`SM|GRID-FULL` 同一窗全谱里 >12 的游程有 566 条・6/12 覆盖 px 6216/36864=0.1686・`ch=4`（r263 的 report 只打印 2..12・其余质量看不见）。
- `SM|GRID-MASKED`：刀A 同一窗 带人帧 len1=0/1626、底图帧同窗 len1=0/1626 ⇒ 该窗两帧都没人，⛔ 归因于人物。

## 八・图集本体审计（V-II-3）・这才是主角发虚的落点

`NG|ATLAS-4X4`（`resources/texture/hero128_atlas.png`・md5 c8e6dc5f・IHDR **512x768**・全色数 293／不透明 292・不透明 bbox 505x725@(7,34)）：

- **越界块（块内 RGBA 非单色）＝6044／有内容块 6056＝0.9980**・基准「越界块数=0」⇒ **实测＝未达成**；
- 逐格：r0c0/r0c1 各 263/263、r1c0..r1c3 各 263/263、r2 三格 241/242、r3 各 286..312、r4 各 318..379、r5 各 197..297（`NG|ATLAS-CELLS`・行映射 `assets.gd:262`）。
- 我这件的字段卫生登记：`ATLAS-CELLS` 里「真点数」实为「**4×4 块代表色的去重数**」（24–38 枚），⛔ 当「32×32＝1024 真点」读・我下轮换字段名，本轮先在此标注（⛔ 影响 6044/6056 那条主判据）。
- 几何侧对得上：1 源 texel × scale 0.25 × ZOOM 3 × k_phys 2 ＝ **1.5 物理 px**（非整）⇒ 屏上 1px/2px 交替是图集倍率本身决定的，与相机相位无关（§五 已用 x 档否证相位因）；scale=1.0 的件（浮游炮／商贩／哥布林）＝**6 物理 px**，整数、干净。

## 九・菜单两态只读截图・三角度对照图（产物清单）

**菜单（裁定 6・只读取证・⛔ start_game）**：

| 档 | 文件 | md5_8 | B | img_size 实测 |
|---|---|---|---|---|
| m1_menu_f1920 | `_tools/sp46_quality/outbox/bladeB_m1_menu_f1920.png` | 1e49bd5b | 85756 | (1920, 1080) |
| m1 连拍自检 | `…/bladeB_m1_menu_f1920_chk.png` | **1e49bd5b（与交付帧逐字节全等）** | 85756 | (1920, 1080)・⇒ 静态自检差 0 |
| m2_menu_w1280 | `…/bladeB_m2_menu_w1280.png` | a642ca93 | 66976 | (1280, 720) |
| m2 连拍自检 | `…/bladeB_m2_menu_w1280_chk.png` | **a642ca93（与交付帧逐字节全等）** | 66976 | (1280, 720)・⇒ 静态自检差 0 |

**三角度对照图（r265・3× 最近邻・⛔ 重采样判据）**：

| 角度 | 产物 | md5_8 | B | 窗 | 抽样独色 |
|---|---|---|---|---|---|
| 脚下（站立带人） | `_tools/sp46_quality/r265_feet_a_hero.png` | d93fbe27 | 9085 | 210x170@(860,470) | 78 |
| 脚下（站立底图） | `…/r265_feet_a_plate.png` | dbc1e317 | 4866 | 同上 | 15 |
| 脚下（战斗带人） | `…/r265_feet_c_hero.png` | 498c676a | 8798 | 210x170@(830,470) | 47 |
| 脚下（战斗底图） | `…/r265_feet_c_plate.png` | 86b49aaf | 5066 | 同上 | 14 |
| 右侧（移动带人） | `…/r265_right_b_hero.png` | 35c95692 | 9167 | 260x240@(1040,380) | 19 |
| 右侧（移动底图） | `…/r265_right_b_plate.png` | 8a5ee8c8 | 9085 | 同上 | 12 |

- ⚠ 这批放大图是**刀 A** 帧裁的（r265 建刀时刀 B 未落盘）；刀 B 帧的同位置对照我本轮 ⛔ 重裁（`_chk`／`_plate` 已齐，重裁一条命令即可，见 §十四）。

**刀 B 交付帧本体**：

| tag | md5_8 | B |
|---|---|---|
| bladeB_a_idle_f1920.png | **e7806dc6** | 71383 |
| bladeB_a_idle_f1920_plate.png | ccf1e78d | 58180 |
| bladeB_b_walk_f1920.png | b141a532 | 70776 |
| bladeB_c_combat_f1920.png | 69f25d30 | 72099 |
| bladeB_d_idle_w1280.png | 46d412b4 | 53352 |
| bladeB_e_idle_f1920_rpt.png | **e7806dc6**（与 a 逐字节全等） | 71383 |
| bladeB_x_snapprobe_f1920.png | 964a4303 | 70769 |

- 日志：`r266_blade_b_shot__run1.log`（54483 B・10:55）・**`r266_blade_b_shot__run2.log`（104945 B・421 行・含 210 条 LM|）・交付轮＝run2**・`r267_tex_inventory__run1.log`（11046 B）・`r268` 输出随本件消息贴。

## 十・断言逐条复核表

### A 组・`scripts/validate.gd` 静态门（刀 B 会不会把它们碰漂移）

现扫：`run()` 内无条件调用的 `_check_*` **31 条**（`grep -cP '^\t_check_\w+\(\)$' scripts/validate.gd` → 31）、定义 32 条（多出的 `_check_pool_dict` 由 `_check_pools` 间接调）、另有 `SMOKE_V8` 环境变量才跑的 `_v8_probe()` 1 条。

与相机／屏幕坐标的相关性＝**0 条**。逐串现扫计数（`IS|VGREP`・口径＝子串命中行数）：

| 串 | 命中 | 串 | 命中 |
|---|---|---|---|
| `get_screen` | 0 | `visible_rect` | 0 |
| `Camera2D` | 0 | `root.size` | 0 |
| `camera` | 0 | `get_viewport` | 0 |
| `Rect2` | 0 | `global_position` | 0 |
| `position` | 0 | `scale` | 0 |
| `zoom` | **1**（＝785 行注释文本・⛔ 读相机） | | |

⇒ **取整后无一条静态门会漂移**（相机／屏幕坐标在 validate.gd 里根本不出现）・本回合实测佐证：6 个游戏档 `SM|GATE` 全部 `rc=0|DONE=True|[ERR]+SCRIPT_ERROR=0|标识符类错=0|validate_problems=0|done_checked_declared=7/7,5/5|不等条数=0`。

31 条逐条（函数名・行首・体内几何串）：`_check_enemies`(L128,atlas)・`_check_enemy_refs`(L146,无)・`_check_attacks`(L156,无)・`_check_k3_borrows`(L162,.size/width)・`_check_pools`(L333,无)・`_check_rooms`(L964,无)・`_check_textures`(L970,无)・`_check_icons`(L980,无)・`_check_status_icons`(L1007,.size)・`_check_affixes`(L1021,无)・`_check_modifiers`(L1034,无)・`_check_upgrades`(L1047,无)・`_check_meta`(L1063,无)・`_check_themes`(L1227,无)・`_check_ai_params`(L1241,无)・`_check_contracts`(L1262,.size)・`_check_registration`(L1299,.size)・`_check_apply_ids`(L1327,.size)・`_check_payload_refs`(L943,无)・`_check_squads`(L368,无)・`_check_active_relics`(L387,无)・`_check_suffixes`(L401,无)・`_check_shrine`(L415,Vector2)・`_check_codex`(L457,.size)・`_check_abyss`(L523,.size/tile)・`_check_weapon_kinds`(L564,.size/tile)・`_check_boss_weapons`(L645,无)・`_check_ling_cost`(L1395,无)・`_check_daily`(L745,.size)・`_check_asset_registry`(L808,.size)・`_check_scripts_compile`(L922,无)——**几何串全部是数据结构的 `.size`／数据字段名，⛔ 一条触及屏幕像素**（逐条命令见 §十四）。

### B 组・`SPR46_验证口径_画质整改_v1.md` 的 29 条 V-*（逐条状态）

| ID | 依赖相机／屏幕？ | 本回合状态 | 取整后是否漂移 |
|---|---|---|---|
| V-I-1 | 是（k_cell×k_phys） | k_cell=3・k_phys=2.000000／1.333333・乘积 6／4 整数 ✓ | ⛔ 漂移（刀 B 未改变渲染） |
| V-I-2 | 是（K 整数） | 1920→K=6 ✓・1280→K=4 ✓・2560→K=8 ✓（刀 A e_idle_n2560 实测 k_phys 2.666667） | ⛔ |
| V-I-3 | 是 | **✗ 未达成**：主角槽短边 min=1、中位=2（期望 6 整） | ⛔ |
| V-I-4 | 是 | **✗ 未达成**：同图混排（len1 1586＋len2 1575） | ⛔ |
| V-I-5 | 是 | 灰度 16bin 非零桶 **13/16**・独色 75（⛔ 独色当门・V-VI-5） | ⛔ |
| **V-I-6** | **是（本刀主体）** | **✗ 红 5/5・落格 0/66**（§三／§四） | ⛔（＝门红本身） |
| V-I-7 | 是（帧位下界） | ✓ 达标：abs_frame 323/346/329/323/323/323・全部 ge_f80=true・种子 20261209 入日志头 | ⛔ |
| V-I-8 | 是（分四层） | ✓ 工具达成（§六）・判读：1px 全部来自主角槽 | ⛔ |
| V-I-9 | 是（统计形状） | ✓ 比形状达成：a vs e 游程档数 73/73 逐档全等；**逐字节也全等**（e7806dc6）・但 `on_floor=false` | ⛔ |
| V-II-1 | 世界坐标（⛔ 屏幕） | ✓ 128×0.25＝32 世界 px | ⛔ |
| V-II-2 | ⛔ | ✓ 现扫 cell=128（`assets.gd:258`）・atlas IHDR 512x768・md5 c8e6dc5f | ⛔ |
| V-II-4 | ⛔（重烘前后对拍） | ⛔ 本回合未测（本刀 ⛔ 重烘素材） | 未测 |
| V-III-1 | 是 | ✓ 20.0＝960÷(3×16)（现网 26.7）・`可视框=(960.0, 540.0)` 实报 | ⛔ |
| V-III-3 | 是 | c 档同屏敌 `在可视框内=1`（`SM|T-ENEMIES|count=1`）・⛔ 上限值未与现网对拍 | 未测 |
| V-IV-1 | ⛔ | ✓ 6 档 `validate_problems=0`・`7/7,5/5`・`[ERR]` 0・`ok=false` 0 | ⛔ |
| V-IV-2 | 是（指纹随截图几何） | ⛔ 本件 ⛔ 自刷（`SPR21-FROZEN.md5` 现扫 3ce6d326／2084 B／mtime 12-08 10:46＝未动）・由主理人收官手刷 | 登记为「几何未变⇒指纹理论可不动」 |
| V-IV-3 | ⛔ | 本刀不做 churn・不适用 | — |
| V-IV-4 | ⛔ | ✓ 现扫原句 `game_main.gd:61 const TILE := 16`・`player.gd:255 circle.radius = 7.0` | ⛔ |
| V-IV-5 | ⛔ | ⛔ 本回合未采（沿用 S33 条件）・登记为未测 | 未测 |
| V-V-1/2/3 | 是（目视） | 图齐（§九）・**裁权在作者**・可视化页 ⛔ 我建 | — |
| V-VI-1 | ⛔ | ✓ 本件每条带 k/n＋分母＋口径名 | — |
| V-VI-2 | ⛔ | ✓ 正向扰动两读（§五） | — |
| V-VI-3 | ⛔ | ✓ 全部 11:07:12 现扫（§一） | — |
| V-VI-4 | ⛔ | 本件无 HTML 产物・不适用 | — |
| V-VI-5 | ⛔ | ✓ 独色只登记・⛔ 当清晰度门 | — |

### 「19 条」计数（存在性否定・附命令）

- 我找不到盘上有**任何**恰好枚举 19 条断言的清单：`grep -rlE '19 条断言|19条断言' production/ tools/ _tools/ scripts/` 回 20+ 个文件，但全部是**引用**该数（如 `SPR46_实施单_编程侧_敌人缩放口_v1.md:83`「validate.gd 的 19 条」、`SPR46_设计实稿_以撒范式整数放大_v1.md:103`「19 条冻结断言」、`SPR42_主理人核验_J8六格独立复现.md:76`「历史 19 条断言的地基」、`SPR40_设计实稿_武器族去火药枪化.md:200`「回归 19 条断言」），⛔ 一处列出这 19 条是谁。
- 最接近的两份枚举：`validate.gd` 现扫 **31 条**（A 组）・`production/sprint-17/SPR17_断言盘点清单.md` 现扫 **25 行编号**（`grep -cE '^\| *[0-9]+ *\|' …` → 25）。⇒ 「19」＝**该文件历史某刻的条数**，现值已长到 31。
- 我按「A 组＝validate 静态门全集（31）＋B 组＝画质口径 29 ID」两张表交，⛔ 自己把 19 圆成 31・计数换算由你裁（§十二 待裁 (b)）。

## 十一・目视三问回话

**① 主角脚下那个硬边棕色矩形是什么？**
＝**浮游炮（`resources/texture/浮游炮.png`）的 AtlasTexture region `Rect2(2, 1, 12, 30)`**（`assets.gd:92 TURRET_FRAME_A`）在 scale 1.0 下的绘制件。证据：
- 帧内物理矩形 **72x180@(x0,y0)=(920,545)**（中心＝`SD|SPRITES` 报的 logical (478.2, 317.5)×k_phys 2・尺寸＝12x30 世界 px×6）；
- 区内主色 **#7A604C(a255)** 在帧内该矩形里也是 **#7A604C(a255)×5616 居首**（`NG|FEET-RECT` 与 `NG|TEX|浮游炮 的 region` 两行对色即定性）；
- **带人帧 ⊖ 底图帧 逐字不同的 px＝0**（`NG|FEET-VERDICT`）⇒ 它 ⛔ 主角画出来的、⛔ 拖尾／残帧／落地影，是主角之外的一枚静态绘制件（主角差分框另在 110x126@(908,412)，与它只上缘相接）。
- ⚠ **自我更正**：刀 A 轮我曾用 `turret.gd:53 visible = tier >= 1` 推断「本状态不该有炮」把这条排除掉——**该排除在本状态是错的**，帧证据显示它就在画。这条我认。

**② NPC 与主角是否同源同轴？**
**⛔ 同源・⛔ 同轴。**
- 源不同：主角＝`hero128_atlas.png`（512x768・293 色）的 128 格；商贩＝`generated/merchant_0/1/2.png`（32x40・8 色）・哥布林＝`monsters/goblin.png`（32x32・10 色）・浮游炮＝`浮游炮.png`（384x32・7 色）・影子＝`monsters/shadow.png`（20x8・**1 色 #000000 a90**）。
- 轴不同：NPC 全部 node scale **1.0**（`grep -n 'scale' scripts/merchant.gd` → 0 命中）⇒ 1 texel＝**6 物理 px**；主角 scale **0.25**（`SD|SPRITES|scl=(0.25, 0.25)`）⇒ 1 texel＝**1.5 物理 px**，两者差 4×，⛔ 共用一条物理格轴。
- 体量：商贩不透明剪影 25x35 texel ⇒ 物理 **150x210**，对主角可见剪影 110x126 ＝ **宽 1.36／高 1.67**；哥布林 32x32 ⇒ 192x192 ＝ 1.75／1.52；浮游炮整件 360x156（⛔ 我只量了 region）；影子 108x48＝0.98／0.38。
- 结论供你裁：主角比任何一个 NPC 都「细」，而它 126 物理 px 高里要装 32 真点（3.9 px／真点，⛔ 整数）——⛔ 素材重烘我 ⛔ 改 scale，两条都由你开（§十二 待裁 (c)）。

**③ 世界层属哪层？**
- 绘制归属：世界（地砖／背景／NPC／炮）在 **CanvasLayer 0**（`SD|SPRITES` 的 z 与 `SD|UI-OOB` 报的 HUD 件分属两层）・HUD 在 CanvasLayer 上，⛔ 与相机无关（r264 取顶／底各 72 行整幅宽）。
- 整数链归属（这更是你要问的）：**世界层已经整数**（地砖带／背景带水平 len1＝**0.0000**・len6＝56.6%／58.9%・中位 6・被 6 整除占比 UI 顶带 73.4%）、**碎的全在主角槽**（len1 31.9%・中位 2・被 6 整除占比 20.0%）。⇒ 「糊」是**主角素材自己的倍率**问题，⛔ 世界层拖后腿，也 ⛔ 相机相位（§五 x 档谱逐字不变）。

## 十二・待裁（我 ⛔ 自裁・⛔ 停在刀中间）・五条

| 编号 | 事实（全部盘上证据・⛔ 判断） | 我能给的落点 |
|---|---|---|
| (a) | 刀 B 按字面落盘后 **恒等门红 5/5・落格 0/66**，因 `phantom_camera_host.gd:877/:884/:886` 每物理帧整体覆写 `camera_2d.global_transform`，且 `:813-814`＋`:1099-1100` 使 `game_main.gd:4917` 的 pcam 赋值同样失效 | 三选一：①运行时 `_pcam.snap_to_pixel=true`（实测 run2 66/66 绿・run1 65/66 红）・②把取整挪到 host 之后・③保持现状判 V-I-6 未达成 |
| (b) | 「19 条断言」盘上 ⛔ 无枚举（§十 命令・否定句附全文），现值 validate 31 条／SPR17 盘点 25 行／画质口径 29 ID | 你定「19 条」指哪一套，我按那套重排表；⛔ 我自圆 |
| (d) | 裁定 1 的前置条件 `on_floor_now=true` 在本 build **到不了**：`grep -c 'gravity' scripts/player.gd` → 0・`grep -c 'is_on_floor' scripts/player.gd` → 0・`extends CharacterBody2D`（`:2`）⇒ 顶视无落地判定；但 a↔e 仍逐字节全等（`e7806dc6`）⇒ 裁定 1 换「统计形状」为门这件事已被实测满足，前置条件本身 ⛔ 可满足 | 要不要撤 `on_floor` 前置、或改用「动画自持连续 ≥3 帧」替代，由你裁 |
| (e) | 同一探针两次独立进程读数不一致：**65/66（红）vs 66/66（绿）**・差 1 帧＝开关生效后 host 首次 follow 之前 | 恒等门是按「任一档出现非恒等即红」还是「剔首帧」，我 ⛔ 自定 |
| (f) | 主角槽 1px 游程两个口径实测 **31.94%（run 占比）／4.30%（px 占比）**，⛔ 任一口径等于你单里的 12–15% | 给我你那 12–15% 的口径名＋分母，我重算不重判 |
| (g) | **跨刀像素 ⛔ 可比**：刀 A 交付帧 abs_frame＝83/106/89（钉姿 idle_up／walk_right／attack_up），刀 B＝323/346/329（钉姿 idle_up／**idle_upright**／**idle_up**）⇒ b/c 两档状态不再对得上、底图帧也差 37–56%（`SM|DELTA`・b 档 1156742/2073600＝55.78%） | 要不要让刀 B 也钉 f83 且 b/c 保 walk／attack 姿态，由你点单（我 ⛔ 自改采样口径） |
| (h) | 平台侧一条（与 S46 无关・按你 12-10 令打包不阻塞）：本会话的 knowledge store 的 `owner_tag` 与当前工作区标识不一致，Repo Wiki／知识卡／`wiki_plan.yaml` 我 ⛔ 动 | 已按你的指令停手，只登记 |

## 十三・本件 ⛔ 越权清单（自检）

⛔ commit・⛔ push・⛔ 删文件（本轮新建见 §十四）・⛔ 刷 `SPR21-FROZEN.md5`（现扫 mtime 仍 12-08 10:46）・⛔ 回改历史 log・⛔ 动 `resources/**`・⛔ 动 `addons/**`・⛔ 改 `scripts/**` 除 §二 那两行・⛔ 自定 ZOOM（`game_main.gd:67` 现扫仍 `const ZOOM := 3.0`）・⛔ 改断言口径・⛔ 碰 `D:\大纲`・⛔ 动 CanvasLayer／锚点／字号・⛔ 清档。

## 十四・复现命令（逐条可直接跑）

```bash
# 身份与门位现扫（本件 §一 §二 §十）
python _tools/sp46_quality/r268_identity_scan.py

# 刀 B 八趟（§三 §五 §六 §九・⛔ 判画质）
python _tools/sp46_quality/r266_blade_b_shot.py

# 图集户口＋脚下矩形＋红绸窗＋NPC 体量（§七 §八 §十一）
python _tools/sp46_quality/r267_tex_inventory.py

# 静态门条数与相机串（§十 A 组）
grep -cP '^\t_check_\w+\(\)$' scripts/validate.gd
grep -c '^func _check_' scripts/validate.gd
for s in get_screen Camera2D camera visible_rect root.size get_viewport Rect2 global_position position scale zoom; do
  printf '%-16s %s\n' "$s" "$(grep -c "$s" scripts/validate.gd)"; done
grep -n 'const TILE := 16' scripts/game_main.gd; grep -n 'circle.radius = 7.0' scripts/player.gd

# snap_to_pixel 在自家代码里从未被设过（§四）
grep -rn 'snap_to_pixel' scripts/ scene/

# 「19 条」引用面与否定句（§十）
grep -rlE '19 条断言|19条断言' production/ tools/ _tools/ scripts/
grep -cE '^\| *[0-9]+ *\|' production/sprint-17/SPR17_断言盘点清单.md
grep -oE 'V-[IVX]+-[0-9]+[a-z]?' production/sprint-46/SPR46_验证口径_画质整改_v1.md | sort -u | wc -l

# 主理人件身份（⛔ 改动・只 exec 函数段）
md5sum _tmp/s46_r263_grid_measure.py
```

- 本轮新建文件（⛔ 删任何既有件）：`_tools/sp46_quality/r267_tex_inventory.py`・`_tools/sp46_quality/r267_tex_inventory__run1.log`・`_tools/sp46_quality/r268_identity_scan.py`・`_tools/sp46_quality/r266_blade_b_shot__run2.log`（run1 为同件崩溃轮产物・原样留盘）、以及 §九 表内 8 张刀 B 帧与 6 张 r265 放大图（r265 批是 10:40 轮）；r267 崩溃轮（run1 之前那次）**没落盘日志**，即 §八 引用的 run1 是修好轴序后的完整件。
- r267 崩溃根因登记（⛔ 隐瞒）：`bbox()` 返回 `(x0,y0,x1,y1)` 闭区间角点，r263 的 `hero_box` 返回 `(x0,x1,y0,y1)`，我把两者混用把窗算成零宽、`sum(...)==0` 触发 `ZeroDivisionError`・修复＝§七 表前一行（现扫 `NG|REDBOX` 行把两种口径并列印出）・同陷阱已复核 `NPC-GEO`（E 段用的是自家 bbox，⛔ 错位）。
