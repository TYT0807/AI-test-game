# SPR72・实施单・票1 bg 素材登记闸＋主菜单 27.5 上裁・编程侧 v1（主理人・12-23）

- 依据＝作者 12-23 判断栏（S72 排程）：bg 素材登记闸＋修主菜单 27.5 上裁（另：帧表窗「≥0.8 阈值」项——主窗复核＝**S49 已兑现** `SPR49_跨帧一致性阈值书面定义_v1.md` d653bb2f（0.8 提案证伪作废、idle ≥0.55 档），⛔ 再派）。
- 现读基：HEAD 82e0de6（已推）／冻结表三十五取 **b5c8dc73**（39/39）／`validate.gd 2fe45872`・`menu.gd 09a1b20e`。

## A・bg 素材登记闸（`scripts/validate.gd`）

- 现读缺口：既有资产登记闸只枚举 `resources/texture/generated/`（`GEN_NAMES` 等）；`resources/texture/bg/` 19 枚在闸外（S71 合规规格 §六 已披露）。
- 做法（照既有形制）：加一张 bg 登记表（19 枚现读：8 floor_* ＋ title_main／codex_bg／loadout_bg／shrine_bg／result_bg ＋ boss_portrait×3 ＋ shrine_card×3）＋每枚**来源标记**（扩散／程序化或 S50 批）；新闸判据：①盘上 bg png 枚==表枚；②表内每枚在盘；③盘上每枚在表（多/缺/未登记＝problems）；④来源标记非空。
- ⛔ 动 GEN_NAMES／ATTACH／在册其它闸与断言；新闸计数字段另立名（照既有 `_RES_DECLARED` 等先例）。

## B・主菜单 27.5 上裁（`scripts/menu.gd`）

- 现读：main 页内容高 595 > 逻辑视高 540 ⇒ 顶裁 27.5（「开始游戏」按钮上半被切）；1280／1920 分辨率同状。
- 修：让 main 页整页入屏（顶 ≥0）。⛔ 改文案/数据；⛔ 动其它页（codex/settings 滚动壳、weapon_pick、abyss 等不回归）；方案自选（缩 main 内部间距/按钮高度等）并自报改前改后布局数（中心 min、gpos.y、溢出）。

## 验收

- ENVBASE 全套（SMOKE_SEED=12345）＋四门＋done 11 段全绿＋E1 a67ff557 不漂＋`lg_engine_chk` 红=0。
- 布局尺（p2_layout 形制）：main 溢出 ≤0；其余页同前（codex 0／settings 0／weapon_pick −35／abyss −152.5）。
- 离屏复拍（§二形制另起 TAG）：main 1280×720＋main 1920×1080 各一张供主窗目视（首钮完整）。
- 简报 `production/sprint-52/SPR72_简报_票1_编程侧_v1.md`（面号同一次 md5sum）。⛔ 刷冻结表／commit／push（判收后主窗做）。
