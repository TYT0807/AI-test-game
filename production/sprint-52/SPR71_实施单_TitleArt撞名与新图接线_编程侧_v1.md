# SPR71・实施单・票1 TitleArt 撞名修＋新图接线（圣所/结算背景）・编程侧 v1（主理人・12-23）

- 依据＝作者 12-23 判断栏（S71 排程）：修 TitleArt 撞名＋新图接线（圣所/结算背景）＋多分辨率/切页补拍（第三项主窗自做）。
- 现读基：HEAD 9b03385（已推）／冻结表 三十四取 **3058a273**（39/39）／`menu.gd fda1ef8e`・`shrine_panel.gd 9c978eef`・`hud.gd c2caf65b`。

## A・TitleArt 撞名修（`scripts/menu.gd`）

- 病机＝S70 k2 那例同形：S68 `TitleArt` 用 `queue_free()` 帧末才放名牌，同帧 `add_child` 新件撞名被 Godot 自动改名 ⇒ main→其它页→回 main 的第二投标题图理论上失踪。
- 修：照 PageArt 的修法（先 `remove_child` 腾名牌再释放，或按名复用/显式唯一名）；⛔ 动视觉（alpha 0.5、COVERED、z 序在 `_center` 之下）。
- 自证：k 型 ×2 连进 main 的复拍 A/B（首投图在、二投图在、图面非空）；静态尺齐。

## B・新图接线

| 源（`_tools/spr70_art/out_ui_bg/`） | 落盘 | 接哪 |
|---|---|---|
| `shrine_bg_v1.png` ec92ea9c 1672×941 | `resources/texture/bg/shrine_bg.png` | 圣所面板背景（`scripts/shrine_panel.gd`：全屏 TextureRect 在卡下・FULL_RECT・COVERED・mouse_filter=IGNORE・alpha 0.5（可降，下限 0.3）・缺件守卫） |
| `result_bg_v1.png` 30de81c9 1672×941 | `resources/texture/bg/result_bg.png` | 结算/复盘屏背景（`scripts/hud.gd` 结算屏：同上形制；若该屏无独立背景层则加一片层；alpha 同） |

- 原尺寸进仓＋`--import`＋边车；资产登记闸／ATTACH 随动照先例；可读性以「文字清楚」为准，降 alpha 须简报写明。
- ⛔ 改文案/数值/布局/滚动壳；⛔ 新 rng/存档字段/新开关。

## 验收

- ENVBASE 全套（SMOKE_SEED=12345）＋四门＋done 11 段全绿＋E1 a67ff557 不漂＋`lg_engine_chk` 红=0。
- 离屏无感复拍（裁定 6df4458a §二形制・另起 TAG）：① TitleArt 二投 A/B；② 圣所三卡（含背影）；③ 结算屏（含背影）→ 主窗目视。
- 简报 `production/sprint-52/SPR71_简报_票1_编程侧_v1.md`（面号同一次 md5sum）。
- ⛔ 刷冻结表／commit／push（判收后主窗做）。
