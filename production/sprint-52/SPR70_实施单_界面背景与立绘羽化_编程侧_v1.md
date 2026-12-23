# SPR70・实施单・票1 界面背景接线＋立绘硬边羽化・编程侧 v1（主理人・12-22）

- 依据＝作者 12-22 判断栏（S70 排程）：界面背景接线＋立绘硬边羽化（另：继续生图新一批 → 票2 归美术窗）。
- 现读基：HEAD 8e25305（已推）／冻结表 三十三取 **ecb46d9b**（39/39）／`menu.gd 4bb91ac4`・`hud.gd c2caf65b`・`shrine_panel.gd 9c978eef`。

## A・界面背景接线（照 S68 title_main 先例）

- 源：`_tools/spr69_art/out_ui_bg/codex_bg_v1.png`（57c43334・1672×941）→ `resources/texture/bg/codex_bg.png`；`loadout_bg_v1.png`（95967b0e・1672×941）→ `resources/texture/bg/loadout_bg.png`。原尺寸进仓（同 title_main 1672×941），`--import`＋边车入库；自报字节/md5。
- 接线点＝`scripts/menu.gd`：`codex` 页与 `weapon_pick` 页各加一页级背景层（同 S68 TitleArt 形制：`_root` 里 `_center` 之前、地窖板之上；`PRESET_FULL_RECT`・`EXPAND_IGNORE_SIZE`・`STRETCH_KEEP_ASPECT_COVERED`・`mouse_filter=IGNORE`・alpha **0.5**；切页按名取＋`queue_free`（⛔ 加成员变量动在册指针）；缺件守卫＝load 不到就不建＋一条 WARNING、⛔ ERROR）。
- 可读性：以「正文清楚」为准——若 0.5 致字对比不足，可降 alpha（下限 0.3）并在简报里写实测；⛔ 动文字/布局/滚动壳。
- 资产登记闸／ATTACH 等随动照 S68 先例自报。

## B・立绘硬边羽化（`t3b_key.sh` 抠像式）

- 现读：三枚 `resources/texture/bg/boss_portrait_{prism 7e1ad16f, pyro 5b142c87, third f5fa0b2f}.png` 为硬切（半透像素=0）。
- 改法：按洋红分 m = min(R,B) − G 做软边：m ≥ T_hi → α=0；m ≤ T_lo → α=255；中间线性过渡（阈值自取并在简报写死）；边缘 α>0 像素做去溢色（R,B 钳到 ≤ G+8 或去饱和）。
- 新机检（随腿自报）：ⓐ 四角 α=0；ⓑ 主体 α=255；ⓒ 洋红残留（α>0 且 m>40）＝**0**；ⓓ 半透像素（0<α<255）**>0** 且 ≤ 总像素 5%；ⓔ 非透明占比 8%–60%；ⓕ RGBA 320×480；ⓖ `_tools/` 源不改。
- 重落三枚＋`--import`＋复拍 3 只 Boss 给主窗目视（＋圣所回归一张）。

## 验收

1. ENVBASE 全套门控＋四门＋done 11 段全绿＋E1 a67ff557 不漂＋`lg_engine_chk` 红=0。
2. 离屏无感复拍（裁定 6df4458a §二形制，另起 TAG）：codex 页、weapon_pick 页各一张（含背景）＋3 只 Boss（羽化后）＋圣所回归一张 → `_tools/spr69/out_shots/`（或 spr70 目录）。
3. 简报 `production/sprint-52/SPR70_简报_票1界面背景与立绘羽化_编程侧_v1.md`；面号同一次 md5sum 取。
4. ⛔ 刷冻结表／commit／push（判收后主窗做）。
