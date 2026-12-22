# SPR69・主理人裁定・票2 四候裁＋C 裁量（续做令）・v1（主理人・12-22）

- 来件＝`production/sprint-52/SPR69_简报_票2小件收口并票_编程侧_v1.md`（面 ddaf70b5）。
- 我现读盘：`scripts/boss.gd` d3051e83／`scripts/menu.gd` e1e095f3／`scripts/validate.gd` 2fe45872／`scripts/game_main.gd` 4bf7e4cb；`git diff` 两件 8+/10− 与简报合；gate `g2` VERDICT 绿（复读 driver）；`p2_meta_probe.gd` 我复跑：`set_meta(k,null)`→has_meta=false（②对象／③0／④空串＝true）。
- **本票尚未终判**：A①、E1 判收 PASS（下见）；C、E2 按本件续做后再跑门控，主窗再验。

## 裁

| # | 裁 | 一句根据 |
|---|---|---|
| ① A② | **撤枚（不补）** | `set_meta(k,null)` 不建键（我复跑同结论）⇒「入组即挂 meta」以 null 不可达；两读点（`boss.gd:640` 现面、`validate.gd:5182`）均已 `has_meta` 守卫 ⇒ 无缺陷面。`game_main.gd` 保持 4bf7e4cb 不动（本票零改） |
| ② B | **撤枚（不改 validate.gd）** | 现读证：`_enter_room` 全同步零 await・探针直调不过 `_fade_to`（:5142/:5179 才包）⇒「0.22s vs 24 拍失配」前提不成立；R5 红已由 T079 口径修收口。我裁令把 `current==a` 放离场环＝**我刀之误**（⑳照记）。`validate.gd` 保持 2fe45872 |
| ③ E2 | **采 (c) 页级滚动** | `_rows` 整体包进一个随页限高的 ScrollContainer（`_center` 直系＝标题＋滚动器）；页建完按内容高设滚动器高（短页＝内容高⇒居中观感不变；长页封顶可滚）；⛔ reparent 行・⛔ 改 `player.gd` 七处 `_rows.get_children()` 扫描；codex／settings 一刀同治 |
| ④ E1 | **判收 PASS** | diff 现读：`_build_abyss` 两支各删一枚，`show_page` 通用返回键未碰；锁定支只有静态证照记（可接受） |
| ⑤ C | **受控折行**（见下） | 本窗实测自然宽：boss 行 full 620／去备注 454／仅「属性＋专属」369 皆 > 分配宽 280（非 boss 行 260）⇒ **单行裁剪不可行**（14 枚 boss 行被吃的正是「本组招 N 枚」） |

## C 受控折行（续做口径）

1. 撤 `text_overrun_behavior`，`autowrap_mode = TextServer.AUTOWRAP_WORD_SMART` 恢复。
2. `info` 尾保留「 · 本组招 N 枚」；超越备注（note）留 inline（现面如此）；**招名仍只进 tooltip**（`"本组招：" + join`，可加枚数）。
3. 验收判据（布局尺同 `p2_layout.gd` 尺，须实报）：29 行里非 boss 行＝1 行（行高 32）；boss 无备注行 ≤2 行；boss 带备注行 ≤3 行（≤ ~56）；**无截断**（overrun=NO_TRIMMING）；滚动内容高须 < 1702（改前）且 ≤ 1250；tooltip 全名保留。

## 自证与回执

- E2＋C 改后：ENVBASE 全套（SMOKE_SEED=12345）＋problems=0／^[ERR]=0／ok=false=0／^[WARNING]=0／done 11 段全绿／E1 a67ff557 不漂／`lg_engine_chk` 红=0；布局尺 codex・settings 溢出 ≤0、weapon_pick／abyss 不回归；`_rows` 仍原对象、行仍直属 `_rows`（静态证）。
- 离屏复拍（照裁定 6df4458a §二形制：临时 override.cfg no_focus＋hidden→(-5000,-5000)→show，跑完删、git status 净）：codex／settings／weapon_pick 三页（另起 TAG）落 `_tools/spr69/out_shots/`；主窗自看。
- 瑕疵 ⑴–⑹ 照记（g1 假红留痕、b1/b2 废基准取 b3、b4/b7 废趟、b10 作废段、静态谓词改窄、CRLF 解析照记）——照收・⛔ 追认旧数。
- ⛔ 刷冻结表／commit／push（主窗判收后做）。
