# SPR47 编程侧交回・ZOOM 字面与资源口径对账 v4

- 本件是前序件的勘误版（另立并存）：`SPR47_编程侧交回_ZOOM字面与资源口径对账_v1.md 39cf2138/5373B`、`SPR47_编程侧交回_ZOOM字面与资源口径对账_v2.md 56fbb99d/6734B`、`SPR47_编程侧交回_ZOOM字面与资源口径对账_v3.md 131eda11/7218B` 原样入册、⛔ 覆写。本件号由落件名自动派生（`SPR47_编程侧交回_ZOOM字面与资源口径对账`）・⛔ 手写版本串
- 前序错处：v1 §三 把一层通配标成两层；v2 头部残留一个未绑定的格式化占位符；v3 的 H1 手写「v2」与落件名 `v3` 不一致（本件起版本串自动派生）

- 现扫身份（扫描时刻 2026-12-10 13:38:46）：r273 件 `70ebc87d/143919B`・合并清单 v3 `9bf2de88/1555665B`
- 源件身份：game_main.gd `7a536120/544790B`・player.gd `163a94d5/169999B`・validate.gd `f139329d/70384B`・data.gd `ac37e52d/48586B`
- 本件定位：只补口径、⛔ 改动已交付表体（合并清单 v3 `9bf2de88` 原样入册）
- 数字与命令同源：下列每个数都是本件 `bash -c` 真跑该命令得到的行数，非手算

## 一、ZOOM 字面命中：两种边界口径（承 12:5x §三①）

| # | 口径名 | 命中 | 命令原文 |
|---|---|---|---|
| 1 | 字面・词边界 | **7 行** | `grep -rniE '\bzoom\b' --include='*.gd' --include='*.tscn' scripts scene tests project.godot` |
| 2 | 字面・子串（不设边界） | **8 行** | `grep -rniE 'zoom' --include='*.gd' --include='*.tscn' scripts scene tests project.godot` |
| 3 | 语义依赖（承件） | 22 行 | 见 r273 §3.1・本件 ⛔ 重扫 |

- 差额闭合：**8 − 7 ＝ 1 行 ＝ `scripts/validate.gd:785`**，原句：`## 生产闸 ⛔ 携带「这批故意不管」的名单——归档宣告留在 _tools/s46_zoom128/gate_asset_registry.py 人工维护。`
- 该行是注释里的目录名 `_tools/s46_zoom`（`zoom` 前是下划线・词边界口径不算它）；
- 所以主理人的 **8** 与我合并清单 v3 的 **7** 都对，分别是口径 2 与口径 1。件头并列两个数即此意；
- 词边界 7 行构成：注释/打印 3 行・语义码行 4 行（`game_main.gd`＝6・`player.gd`＝1）。

逐行（口径 1・现扫）：

| 文件:行 | 类 | 原句截断 |
|---|---|---|
| `scripts/game_main.gd:67` | 语义 | `const ZOOM := 3.0` |
| `scripts/game_main.gd:1242` | 注释/打印 | `## V-12 拍摄几何（s514 D-7）：靶 sprite 的显示区换算到画框像素（ZOOM=3.0 已在 viewport 的 can` |
| `scripts/game_main.gd:1486` | 注释/打印 | `print("[SMOKE-V12] CAL frame=%d seed=%d fps=pinned60 delta_smoothing=d` |
| `scripts/game_main.gd:1487` | 语义 | `_smoke_frame, int(Game.rng.seed), v12_vp, ZOOM, str(hud.visible), _v12` |
| `scripts/game_main.gd:5423` | 语义 | `camera.zoom = Vector2(ZOOM, ZOOM)` |
| `scripts/game_main.gd:5436` | 语义 | `_pcam.zoom = Vector2(ZOOM, ZOOM)  # pcam 会接管 Camera2D 的 zoom` |
| `scripts/player.gd:706` | 注释/打印 | `## 主角显示缩放双态（源格 128 现依 SPR45 **v4 §一·五**・此开关沿自上一代施工单、该单已由主理人删除）：128 vs ` |

⚠ **第二处差异不在行数、在归类**：主理人给「8 行・其中 2 行注释/打印」。本侧现扫为词边界 7 行里 注释/打印 **3** 行（`game_main.gd:1242`、`:1486`、`player.gd:706`）、子串 8 行里 **4** 行。要得到「2」需把 `player.gd:706`（`##` 文档行・行内只是引用 `ZOOM=3.0`）算作语义，或把 `:1486` 的 `print(` 与续行 `:1487`（裸 `ZOOM` 实参）并成一枚计数。⛔ 我自裁归类，请给注释/打印的判定口径，我按它重算并另立 v3。

## 二、addons 侧：两种口径（⛔ 动・只读登记）

| # | 口径名 | 命中 | 命令原文 |
|---|---|---|---|
| 1 | `.zoom` 成员访问（＝r273 §3.2 登记的口径） | **6 行** | `grep -rnE '\.zoom\b' --include='*.gd' addons` |
| 2 | 全字面（含属性定义与文档） | **34 行** | `grep -rniE '\bzoom\b' --include='*.gd' --include='*.tscn' addons` |

- 口径 2 拆分：注释/文档 19 行・码行 15 行（命令：`grep -rniE '\bzoom\b' --include='*.gd' --include='*.tscn' addons \| grep -cE ':[0-9]+:[[:space:]]*(#\|@)'`）；
- 集中度：口径 2 里 28 行来自 `phantom_camera_2d.gd`（该件是 zoom 属性的定义方），剔除它后＝**6 行**＝口径 1 的 6；
- r273 §3.2 登记的 6 个 `文件:行` 与现扫口径 1 **逐字对上**（本件对集合相等做了断言，⛔ 承件不复核）；
- addons 侧两数不互替：口径 1 是「谁读写 Camera2D 的 zoom」，口径 2 是「字面出现」。

## 三、资源枚数口径（承 13:2x 的「106 件里 16x16 占 56」）

| 口径名 | 枚数 | 命令原文 |
|---|---|---|
| 递归 `resources/**` 全量 | **113** | `find resources -name '*.png' \| wc -l` |
| 一层通配（＝`resources/texture` 根） | 9 | `ls resources/*/*.png \| wc -l` |
| 两层通配（＝`texture` 下两个子目录） | 104 | `ls resources/*/*/*.png \| wc -l` |
| 子目录 `resources/texture/generated` | 83 | 同上再按目录分桶 |
| 子目录 `resources/texture/monsters` | 21 | 同上再按目录分桶 |
| 子目录 `resources/texture` | 9 | 同上再按目录分桶 |
| **16x16**（IHDR 现扫） | **56** | 逐件读 PNG IHDR 前 24 字节 |

- 逐字对上的一条：**16x16＝56**；113 ＝ 83(resources/texture/generated) ＋ 21(resources/texture/monsters) ＋ 9(resources/texture)（本件断言自闭合）；
- ⚠ **待裁**：主理人给的「106 件」本侧不可复现。已试并落盘的候选：递归 113／两层通配 104／剔 `monsters` 92／剔 `texture` 根 104／「文件名被 `scripts/**` 引用」口径＝113（未引用 0 枚）。注意 104 有两条到达路径（`resources/*/*/*.png` 与「113 − texture 根 9」），数值相同、口径不同。⛔ 我据此改数、⛔ 自裁口径，请给命令原文我复现。
- 尺寸分布前 8：16x16＝56、32x32＝27、32x16＝9、32x40＝3、96x192＝2、20x16＝2、32x28＝2、512x768＝1。

## 四、本轮自现缺陷（如实报）

1. 我第一次复核 r273 §3.2 时探测命令写成 `addons/phantom_camera/scripts/*/*/*${fn}`，层级不够，误报 4 个 `MISS`；改用 `find addons -name` 取实路径后 **6/6 对上**。教训：否定结论之前先复核探测命令本身，⛔ 拿探测脚本的失败当被检对象的失败（血账候选）。
2. 本件 v1（`SPR47_编程侧交回_ZOOM字面与资源口径对账_v1.md`）§三 把 `ls resources/*/*.png` 标成「两层通配＝104」，实际该命令＝**9**（它只到 `resources/texture` 根）；104 属 `ls resources/*/*/*.png`。表体数字来源没错、标签写错，故另立 v2 并存、v1 ⛔ 覆写。教训：通配层级这类标签要跟着命令一起现扫，⛔ 凭记忆命名（血账候选）。
3. v2 落件后目视发现头部残留一个未绑定占位符（`A()` 里写了格式化槽位却忘了跟 `%` 绑定，Python 不报错、原样写进交付件）。本件起写盘后加断言：输出全文不得出现未渲染的格式化槽位；并把这条立成机检候选——生成式文档落件后统一扫残留占位符（血账候选）。
4. v3 的 H1 标题把版本手写成了「v2」，与落件名 `_v3.md` 不一致——同一类根因：**版本串写在正文里、没从落件名派生**，改文件名不会带着标题走。本件起 `VER` 由「已存在的前序件数 ＋ 1」自动派生，标题与件号同源（血账候选：交付件内的版本号一律派生，⛔ 手写）。

---
- 本件生成刀：`_tools/sp46_quality/r274d_zoom_literal_reconcile.py`・日志：`_tools/sp46_quality/r274d_zoom_literal_reconcile__run4.log`
- 写权区自检：只落 `production/sprint-47/` 与 `_tools/sp46_quality/`；⛔ `spr42_gemini_inbox/`・⛔ `spr47_scene/`（本件运行前已断言）
