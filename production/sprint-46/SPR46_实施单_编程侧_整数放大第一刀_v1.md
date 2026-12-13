# SPR46 实施单 · 编程侧 · 整数放大第一刀（解算与仿真・⛔ 改生产）v1

- 出单：主理人 2026-12-09 23:58
- 依据：作者直令「整改一下游戏吧」＋作者裁定「甲・以撒范式」＋`SPR46_设计实稿_以撒范式整数放大_v1.md`（三条整数律）＋`SPR46_验证口径_画质整改_v1.md`
- 本刀范围＝**量与算＋离线仿真**。🔴 **⛔ 落任何生产文件改动**：`project.godot`／`scripts/**`／`scene/**`／`resources/**` 一律只读。第二刀（真改）等三条待裁拍完、仿真图作者看过点头之后才开。

---

## ① 硬前置（🔴 不满足就停手回报，⛔ 自己绕）

- 🔴 **P0** 本单**不改任何生产文件**。若你发现不改就跑不出仿真——把障碍写进「阻塞」交我，⛔ 自行改 `project.godot` 或 `.gd`。
- 🔴 **P1** 新刀号从 **`r244`** 起跳（⛔ 与我撞号）。每把写盘刀同回合把 stdout 落成 `__runN.log`。
- 🔴 **P2** 报告里每个 md5／字节／LF／行号＝当回合现扫（血账身份卫生・我 23:31 刚因为沿用旧行号错了一次）。
- 🔴 **P3** 写可视化页前先读 `AGENTS.md` §15.12（血账 51）：图必 base64 内嵌・`src=` 外部引用＝0・废件连名带件删净。
- 🔴 **P4** 计数必带口径名（血账 48）・「全绿」必带全档计数＋k/n＋分母（血账 50）。

---

## ② 交付 A：几何解算表（穷举・落 `_tools/sp46_quality/` 与 `production/sprint-46/`）

笛卡尔积必跑全：
- `viewport ∈ {1280×720, 960×540, 640×360, 480×270, 320×180}`
- `ZOOM ∈ {1.0, 1.5, 2.0, 2.5, 3.0, 4.0}`
- `sprite.scale ∈ {0.25, 0.5, 1.0}`
- 窗口档 ∈ {1280×720, 1600×900, 1920×1080, 2560×1440}

每行必须给：`k_cell`・`k_phys`・两级是否全整数（**附实际比值**）・每真点物理 px・角色占屏高 %・可见世界像素与 tile 数・相对现网视野比（现网基准 **26.7 格**＝`1280÷(3.0×16)`）。
再给一张**筛选表**：把「两级全整数 ∧ 视野 ≥ 20 格 ∧ 角色占屏 12–20%」的组合挑出来排序。⛔ 只给我候选，⛔ 你自己拍路线——路线是作者的。


---

## ③ 交付 B：破基线清单（要条数，⛔「若干／多处」）

逐文件 grep 按屏幕/canvas 像素取值的位点，给**文件名＋条数＋每档一行证据原句**：
- `project.godot` display 段（`viewport_width/height`、`stretch/mode`、`stretch/aspect`、`default_texture_filter`）
- `scripts/game_main.gd`：`const TILE := 16`、`const ZOOM := 3.0`、`camera.zoom = Vector2(ZOOM, ZOOM)`、房间边界与相机夹取、HUD 布局
- `scripts/player.gd`：`sprite.scale = Vector2(_hero_scale(), _hero_scale())`、`func _hero_scale()`（缺省 0.25・`SMOKE_HERO_SCALE`）、`circle.radius = 7.0`
- `scripts/assets.gd`：`const HERO_ATLAS_CELL := 128`、atlas 尺寸与 `cell_origin`／`FRAME_W`／行映射
- 面板与菜单：`upgrade_panel.gd`、`sanctum_panel*`、`menu.gd`（`CanvasLayer layer=200`）、标题/宣传图
- 探针与门控里按 px 取点处（V-12 一类截图几何）
- 字体（动态字体字号／位图字体有无）
- `_tools/**` 量具（截图裁剪、`get_region(Rect2i)`、`blit_rect` 格式一致那条）

每档另标：**「viewport 640×360 会破」／「只有改 ZOOM 才破」／「两者都破」**。

---

## ④ 交付 C：三张真截图（不是渲染缩略图）

**两态口已经存在**（更正：`player.gd:710 OS.get_environment("SMOKE_HERO_SCALE")`・缺省 `0.25`・量具 `_tools/s46_zoom128/hero_scale_shot.py`）——我 23:31 说它「从未存在」是错的，已作废。

1. 带窗跑 `game.tscn`（先 `menu.start_game()`，菜单是 `CanvasLayer layer=200` 会盖画面）・`SMOKE=1`・`SMOKE_SEED` 钉住・`--quit-after 3200`・同坐标同帧号同朝向同动画行。
2. 交三张 **1920×1080**：`A 现网（scale 0.25）`／`B scale=1.0`／`C 整数 3×`。**viewport 不许动**（未授权）・整数 3× 那档用**离屏拼装**在 `_tools/sp46_quality/` 里做（⛔ 新增 `.gd` 进 `scripts/**`）。
3. 每张附三行实测：`占屏物理 px`・`真点密度（外轮廓内 4 连通同色块最小短边 px）`・`物理像素重合率 %`（算法：同色块内相邻像素逐字相等的最长连续段 ÷ 短边）。
4. 页尾自检行逐字：`gate 3・源 128／真点 N・整数链＝是／否`。

---

## ⑤ 交付 D：正向扰动（封无效闸）

对②④用到的每个指标做**一次故意造坏**：手工生成一张 `k=1.125` 的图与一张 `k=3.0` 的图，证明「真点密度／灰度级／重合率」**会动**且方向正确。⛔ 恒零或恒常数的指标进交付（血账 50・这条我这窗刚为它立过账）。

---

## ⑥ 同批并交（我 22:53 那单未闭的两项）

1. `f_settle` 位移分布：12 趟 `min/median/max`・单位逐字写・加「不抖动样本数／总样本数」・全档 `SUMMARY|ALL|…|k/n`。
2. `gate_asset_registry` 对账：problems=4 vs 我实扫 **6 枚**（`mob_normal.atlas.png`／`s41_wpnpierce`／`s41_wpnbounce`／`s41_wpnsplit`／`s41_wpnbanner`／`icon.png`）逐枚给「已覆盖／未覆盖／为何不算缺陷」。⛔ 改文件，豁免只许文档标注（作者已裁）。

---

## ⑦ 禁止事项（🔴）

- ⛔ 动 `project.godot`、`scripts/*.gd`、`scene/`、`resources/`（本刀是只读解算）
- ⛔ 自行刷新 `production/sprint-21/SPR21-FROZEN.md5`・⛔ `git commit` / `git push`
- ⛔ 擅自改断言或改验收口径——发现口径漏洞如实报我，我裁
- ⛔ 为了清晰去降素材精度／改图集容器尺寸／动 `TILE`／动碰撞圆 `radius 7.0`
- ⛔ 拿「独色数」当清晰度证据・⛔ 拿 1254×1254 那类通道产物当在架素材
- ⛔ 囤废案：跑挂的中间产物同刀删净，⛔ 留「作废」文件

---

## ⑧ 出口自检（写进回执抬头，逐字三行）

```
身份|project.godot|md5=<8>|bytes=<n>|LF=<n>|CR=<n>|mtime=<..>（本刀只读・应与你上轮扫到的一致）
范围|生产文件改动=0|新增 scripts/scene/resources 文件=0|新刀号=r244..r2xx
门|解算表行=<n>|筛选候选=<n>|截图=3|正向扰动=2|阻塞=<n>
```
方向级问题列「待裁」交我。短、有证据、结论在前。
