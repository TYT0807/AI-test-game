# SPR74・实施单・票1 实战通关验证／票2 左上角 HUD 体检／票3 通关记录·史书化（最小切片）・编程侧 v1（主理人・12-23）

- 依据＝作者 12-23 判断栏（S74 排程）：三选全选。
- 现读基：HEAD e429a8c（已推）／冻结表 三十六取 **6b836493**（39/39）／`menu.gd 017ce106`・`validate.gd 9d84dfb5`・`game_main.gd 5dee79d9`、`hud.gd c6bfc5fb`。

## 票1・实战通关验证（不作弊・autopilot 真打）

- 现状：S73 的 `SMOKE_CAMPAIGN` 走 `_smoke_force_clear_current_room`（force-clear＝smoke 口径，⛔ 当平衡通关）。
- 做：新增一路「实战 campaign」跑（建议 env `SMOKE_CAMPAIGN_REAL=1`；⛔ 改 `SMOKE_CAMPAIGN` 原语义）：autopilot 真打、**⛔ force-clear、⛔ 改伤害/血量/弹药**；跑到 `campaign_complete` 或死亡或帧上限（自标定）。
- 报：最远层、逐层结果/耗时、Boss 战结果、死亡层与死因（若死）、`[SMOKE-CAMPAIGN-REAL]` 日志行、四门零。
- 若卡住/死：**如实报＋定位**；⛔ 为凑通关改数值（要改先报主窗裁）。

## 票2・左上角 HUD 体检＋打磨

- 现读：`hud.gd` `_hp_panel`（生命条＋「生命 x/x」／灵光条＋「灵光 x/x」／弹药行）三行紧凑。
- 做：体检（长文本截断/重叠/行距/对齐/对比；1280×720 与 1920×1080 两档）→ 有瑕出最小打磨（⛔ 改玩法数值·⛔ 改布局其它块）并自报改前改后；无瑕＝出「现状 OK」账。
- 复拍两帧（战斗房 1280／1920）供主窗目视。

## 票3・通关记录（史书化最小切片；设计依据 `production/sprint-48/SPR48_设计实稿_怪物志_设定框架.md` §二-bis）

- 口径：一局 campaign 通关（`complete_campaign` 成功）＝生成一份**「征录」纯文本**（字段全取现成：run_seed、最深层、用时、击杀、残响、拾取、图鉴余数/已灭种快照、通关档位），落 `user://` 独立目录（如 `user://zheng_lu/<run_seed>.txt`；SMOKE 下走隔离路径，照 `_smoke_meta.cfg` 先例）；失败局可留「残卷」一行或不做（自选，写明）。
- 结算屏：可加一行小字提示「征录已落卷」（⛔ 改既有结算文案/布局）。
- ⛔ 新数值 / ⛔ 新 rng / ⛔ 改 `Game.meta` 字段结构（独立文件不算 meta 字段）。

## 验收

- 四门＋ENVBASE 全套（E1 a67ff557 不漂）＋done 11 段全绿＋`lg_engine_chk` 红=0（票1 实战趟单列其日志/结论）。
- 复拍：票2 两帧、票3 通关后结算/征录截屏或文本摘录。
- 简报 `production/sprint-52/SPR74_简报_票123_编程侧_v1.md`（面号同一次 md5sum）。
- ⛔ 刷冻结表／commit／push（判收后主窗做）。
