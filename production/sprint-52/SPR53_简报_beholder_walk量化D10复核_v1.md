# SPR53・简报・beholder_walk 量化后 D10 复核 v1（帧表窗・12-19・S53 令・只读计算）

- 令源＝主窗 12-19【S53・beholder_walk 量化后 D10 复核】：旧 `7615d182`（9,035 色）已换量化件 `9e275c7c`（10 色・α 逐字等）；按在册口径 D10 只吃 α 掩码⇒预期不变・本件为实测坐实。
- 落点：原草案由帧表窗于 scratch 产出（`_tools/spr42_gemini_inbox/ailine/s53_walk_d10/`・`d407d0ba`）；主窗 12-19 誊入正位 `production/sprint-52/SPR53_简报_beholder_walk量化D10复核_v1.md`（数据未动）。

## 一・两行数据（pairs＝c0⇄c1…c7⇄c0・尺 v2.1 在册 `8898ca6a`）

| 件 | strip 面 | pairs | min | mean | boil_max | reds | verdict | 表/机检面 |
|---|---|---|---:|---:|---:|---|---|---|
| 甲・旧 | `7615d182`（47,198 B・9,035 色・git `67d4c30` 取） | [.8574,.7987,.9217,.87,.8594,.784,.891,.8425] | **0.784** | 0.8531 | 17.6% | [] | REPORT_ONLY | `86ce3b8d`／`0179a1a6` |
| 乙・新 | `9e275c7c`（16,317 B・10 色・现盘仓 working-tree・未 commit 如实注） | [.8574,.7987,.9217,.87,.8594,.784,.891,.8425] | **0.784** | 0.8531 | 17.6% | [] | REPORT_ONLY | `72435e93`／`47833530` |

- ops 两枚全同 [1858,1725,1984,1965,1932,1785,2040,1967]；逐字段全等（pairs/min/mean/boil/ops/reds）⇒ **停报条款未触发**。
- 前提自证（现算）：8/8 格 **α 通道逐字全等**＋hstack(cells)==strip 双出处 ✓——量化只动 RGB、未动掩码，与「D10 只吃 α⇒预期不变」机理吻合。

## 二・一句结论

**量化对 D10 的影响＝恒等**——新旧两面逐对数字全等（Δ=0.0000・min 0.784 ≥ idle 阈 0.55・且高于 run 闸 0.61）：α 逐字等＋D10 质心对齐只读掩码，RGB 量化（9,035→10 色）在 D10 口径下**不可见**；板键集锁档（≤10/≤10）由 VIOL 转 OK 属另一尺射程（C5-3 账・候主窗销案）。

## 三・载具披露（⚠ 候主窗知悉・非裁量项）

在册 D10 尺**无 walk 槽**（fill v1 `ROW={idle,run,hurt,die}`・check v2.1 `EXPECT` 七动作 idle/run/hurt/die/attack/combo/skill 皆无 walk）⇒ 本测借 **idle 槽**为载体：fps 8.0＝RECOMMEND idle＝`scripts/assets.gd:116` walk/idle 在册 8fps 口径；beholder ∉ idle JUDGE_SET ⇒ mode=report・verdict=REPORT_ONLY（零判收风险）；**D10 pairs 结构上纯由 cells 掩码算・与 anim 字段无关**（本测两行即证：同载体下新旧全等、S52 甲乙丙同载体下锚变全等）。⚠ walk 正式入册（ROW/EXPECT/BAND/JUDGE_SET 扩槽）＝方向级・候主窗裁・⛔ 本窗改尺。

## 四・面账（12-19 现算・目录 `ailine/s53_walk_d10/`）

- 草案＝本件（面见交卷电）・聚合 `agg_s53_walk_d10.json`＝面见交卷电・刀 `s53_walk_d10_run.py`＝面见交卷电。
- 表/机检/prov：甲＝表 `86ce3b8d`／机检 `0179a1a6`／prov `prov_甲.json`・乙＝表 `72435e93`／机检 `47833530`／prov `prov_乙.json`・旧面副本 `old_from_git_67d4c30.png`＝`7615d182`・旧格切 `cells_old/` 8 枚（scratch・⛔ 仓）。
- 原料（只读）：仓 `resources/texture/monsters/beholder_walk.png`（working-tree 未 commit・`M` 态如实）・`_tools/spr49_art/ai_relift/out_s53p1_beholder_walk/`（cells 8 枚＝新面格・只读；⛔ 未动该目录・其 `_opt` 件 `a0930499` 非令面・未碰）。
- ⛔ 动 scripts／resources・⛔ 进仓・⛔ 判收措辞。
