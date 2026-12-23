# SPR73・实施单・票1 端到端通关实证（campaign 12 层→主线完结）・编程侧 v1（主理人・12-23）

- 缘起＝作者 12-23 追问（「确定基本能通关了？背景板切换好了？左上角优化好了？游戏吸收完了？」）。主窗自查：近批（S69–S71）门控只跑 ENVBASE 11 段（floor 1–2・[SMOKE-BG] 只见 rule=silent）；**没有近期的端到端通关实证**。
- 目标＝一局 campaign（run_mode=campaign）从第 1 层打到「主线完结 · 深渊已解锁」的端到端机检（headless）。

## 做什么

1. **现读 `SMOKE_CAMPAIGN` 控制器**（`scripts/game_main.gd`：:376 开关／`_smoke_controller_campaign` :818／`_smoke_controller_faceless` :845／`_smoke_controller_answer` :870／`_smoke_force_clear_current_room` :947／`_smoke_controller_finish` :964；打印前缀 `[SMOKE-CAMPAIGN]`）。S41 时代件，经 S55 Boss 三相等改动后**未复跑**。
2. 跑它（`SMOKE_CAMPAIGN=1`＋标准 ENVBASE 同款 env・`SMOKE_SEED` 钉 12345），**跑到出终局**（或超时＝红），如实报：
   - 是否走到 `campaign_complete=true`／「主线完结 · 深渊已解锁」；逐层 `[SMOKE-CAMPAIGN] forced_clear`／`[SMOKE-BG] rule=…` 行全列；终局结算（结算屏文字/落账字段）。
   - 覆盖到哪些 `rule`（floor_* 8 主题：若 12 层 campaign 没盖齐 8 种，照实报覆盖集合并说明可另跑 `SMOKE_SIGNATURE`/`SMOKE_ENDING` 补）。
   - `^[ERR]`=0／ok=false=0／problems=0／引擎族红=0／E1 a67ff557 不漂；`--quit-after` 足够（防「帧数不足假绿」）。
3. 若现跑暴露**真缺陷**（卡关/崩/断言红）：先如实报＋定位（改前先报主窗裁）；能不动机制的小修（如测试钩自身过期）可随票修，须简报写明改了什么、为什么。
4. ⛔ 改机制/数值/文案/掉落/相位；⛔ 把 force-clear 当「平衡通关」——本票只证「流程链路可通＋状态落账」。

## 附带（同票，只报）

- 左上角 HUD（`hud.gd` `_hp_panel`：生命／灵光两条短条＋数值＋弹药行）：现看代码未见改动；离屏复拍一张战斗房帧（1280×720）供主窗目视确认现状（⛔ 改）。

## 验收

- 简报 `production/sprint-52/SPR73_简报_票1_端到端通关实证_编程侧_v1.md`（面号同一次 md5sum）＋证据 log 落 `_tools/spr73/`。
- ⛔ 刷冻结表／commit／push（判收后主窗做）。
