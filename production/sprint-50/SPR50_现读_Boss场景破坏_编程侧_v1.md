# SPR50 现读・Boss 场景破坏张力（两问・只读零改动）・编程侧 v1

- 触发＝§H511 令「**落票前先现读回我**（tilemap 可变格接口？Boss 房是否每房重建？）」・票面 `905e0ade`・上位要点 `23971912`。
- 本件＝**纯只读**（只 grep/Read・零写盘）・⛔ 未获电令不得动工（本件不实施任何格破坏）。
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`・HEAD＝`2a72201`（§H512 判收落盘后・本件写作时复核）。
- 行号＝**磁盘现读**（`scripts/game_main.gd` 面 `3578bc3a`／LF10985・`scripts/assets.gd` 面 `ccd34a3a`／LF849・`scripts/boss.gd`・`scripts/prop.gd`）。

## §一・问一：tilemap 有可变格接口吗？＝**有，且运行期一直在用**

| 项 | 实测 | 出处 |
|---|---|---|
| 载体 | 两个 **`TileMapLayer`**（非 `TileMap`）：`_floor_layer`・`_wall_layer` | `game_main.gd:109-110` |
| 层序 | 背景 `-11`／地板 `-10`／墙 `-9`（entities 之上） | `:5260`・`:5263`・`:10945` 注 |
| TileSet | **每房新建**（非预置 .tres・无 scenes 目录） | `:5237-5252` |
| source | 唯一 atlas source・index=0・贴图＝`Assets.T_TILES`（`resources/texture/瓦片.png`） | `:5242-5252`・`assets.gd:10` |
| 写格 API | `layer.set_cell(cell, source_id, atlas_coord)` **在册用例四处** | `:5294` 墙・`:5298` 危险・`:5300` 缆线・`:5302` 地板 |
| 可切格集 | `used` 共 **10 格**＝`Assets.TILE_FLOORS` 5 枚（`assets.gd:85`）＋`TILE_TRIM`（`:89`）＋`HAZARD_COORD(2,1)`／`CABLE_COORD(2,2)`／`WALL_COORD(3,2)`／`VOID_COORD(3,0)`（`game_main.gd:64-66`） | `:5246-5251` |
| 竞技场尺度 | `ARENA_W=44` × `ARENA_H=28`・`TILE=16` ⇒ **1232 格**・边框 1 格・门洞 3 格 | `:59-61`・`:5270-5289` |
| 碰撞 | **只有 `WALL_COORD` 挂碰撞多边形**（8×8 方） | `:5253-5256` |
| 染色 | 地板 `modulate` alpha=0.55（§H500 裁甲①）・墙不透明（裁甲②）・`FLOOR_TINTS[floor-1]` | `:5266-5268`・`:68` |

### §一b・三条对票硬律直接相关的发现（🔴 新事实・非我推测）

1. 🔴 **`erase_cell()` 全仓零调用**（含 `_backup/`、`_tmp/` 亦无）・可破坏语义在册**只有节点形**（`prop.gd`）。⇒ 票的「场地大事」若指**真挖掉一格**，是一个**新增调用面**（引擎自带・可证伪・零新素材），不是既有习惯。
2. 🔴 **`VOID_COORD(3,0)` 只被注册、从未被画过**：全文件仅 `:64`（定义）与 `:5248`（`create_tile`）两处，**无第三处** `set_cell(... VOID_COORD)`。⇒ 图上已有「空洞」格素材却零使用＝破坏落 VOID 的**零新素材正解候选**（合票「走在册素材」硬律），**候裁**。
3. **破坏墙 vs 破坏地板后果不等**：墙有碰撞体⇒炸墙＝真改通行/遮挡；地板/缆线/危险格**无碰撞**⇒炸它们＝**纯视觉**（玩家不会掉下去・现仓无落空判定路径）。若设计要「炸出能踩空的洞」，需另接玩家落地判定＝**超出「只改一格 set_cell」的范围**，须点明。

## §二・问二：Boss 房是否每房重建？＝**是・无条件重建**

调用链坐实：

```
_enter_room(coord, arrive_dir)            game_main.gd:4734
  ├─ _residue_rebuild(coord)              :4754   （SPR48 留痕＝记录常在、节点随房）
  └─ _build_arena(coord)                  :4756
        └─ for d in _doors: queue_free()  :5224-5227
           for n in _room_nodes: queue_free()  :5228-5231
           _floor_layer.queue_free()      :5232-5233
           _wall_layer.queue_free()       :5234-5235
           var ts := TileSet.new()        :5237   （TileSet 亦每房新建）
```

- 函数头注释逐字即答案：**「每个房间重建瓦片层（含门口豁口）；旧门/装饰一并清掉」**（`:5223`）。
- 另一处重建＝秘密房开启 `_build_arena(dungeon.current)`（`:5020`）。
- Boss 房**不走特例**：`kind == "boss"` 只影响 spawn 面（`:4525`・`:4814`・`Game.floor_num == 7 and kind == "boss"` `:754`），房间构造仍走同一 `_enter_room → _build_arena`。

⇒ 对票硬律「**只破坏不回填**」的含义（请主窗按此裁残留范围）：

1. **房内**＝破坏天然持续（`set_cell` 改一次即定格・无逐帧重刷・⛔ 不需 `_process` 轮询补帧）。
2. **回房／跨房**＝破坏**自动归零**（层与 TileSet 皆重建）。
3. 若要「炸开的洞下次回来还在」＝必须外挂一本**按 `coord` 记账**的账；在册正例＝SPR48 留痕 `_residue_records`（`:83` 注「记录常在、节点随房」）・`_residue_pending`（`:84`）・`_residue_rebuild(coord)`（`:5671`・每房 `:4754` 调用）。⛔ 本窗自决走哪条，**候裁**。

## §三・顺带现读：三 Boss 的阶段／阈值钩（已在册・票「数值不进」对应面）

- 状态机＝`INTRO→ACTIVE→PHASE_2→PHASE_3→DYING`・三阶段主题＝**纯函数（floor mod 8・零 rng）**（`boss.gd:5` 头注）。
- 阈值判定＝`_check_warden_phase_threshold()`（`boss.gd:561`）：`ACTIVE && hp <= 0.66*max_hp` → phase 1；`PHASE_2 && hp <= 0.33*max_hp` → phase 2。**两处分母已在册写死**（⛔ 新常量・票「数值不进」）。
- 迁移**不在招中打断**：招中命中阈值→置 `pending_phase`，等 `action_state=="RECOVERY" && _warden_action_frames_left<=0` 才 `_enter_phase()`（`:562-566`）。⇒ 「场地大事」若挂在相位迁移点＝**必然落在收招后**，与票「三拍可读（预告→发生→残留）」时序天然对齐。
- 相位字符串键＝`_warden_phase_key()` → `"ACTIVE"/"PHASE_2"/"PHASE_3"`（`:592`）＝日志字段名现成可复用（票「日志字段名＋期望值由你提」）。
- 三主题索引＝`phase_theme_index(floor_num, k)`（`:92`・k=0/1/2）。
- **三 Boss 同源**：`boss.gd`＝`class_name PrismWarden`・`boss2.gd:1`／`boss3.gd:1` 皆 `extends PrismWarden` ⇒ 九个场地大事可挂**同两个钩**（阈值迁移点＋收招点），⛔ 三套并行实现。
- 破坏先例（节点形・可照抄形制）＝`prop.gd`：`crate_take_damage(amount)`（`:64`）→ `_broken` 幂等 guard → 按 `kind` 分派 → 命中闪色 + `get_tree().create_timer(0.08,false,true).timeout` 一次性还原 → `hp<=0` → `_break()`（`:84`）→ `match kind` 后果（barrel 走 `Game.main.explode(...)`）。且在册明示「**石柱不可破坏**」（`:68`）＝「哪些格/件不许破坏」有在册表达位。

## §四・现读结论与候裁两点（⛔ 本窗自决）

接口与重建两问皆**坐实为「有／是」**，票的四条硬律可行性无阻塞项。开工前请主窗裁两点：

- **裁一（落哪格）**：破坏＝`erase_cell()`（真空洞・下层背景 `-11` 透出）或 `set_cell(cell, 0, VOID_COORD)`（走图上在册空一格）？后者**零新调用面**且贴「走在册素材」；前者更干净但系本仓首次用该 API。
- **裁二（残留范围）**：只要求**房内**残留（零外挂账・重建即洗・最小面）还是要**跨房持久**（须按 `coord` 记账・照 `_residue_records` 形制）？
- 另需裁：**破坏是否要真改通行**（只破坏 WALL＝有碰撞・真效果；破坏地板＝纯视觉）与**九个大事各自落哪一类**。
- 验收探针：拟沿用「引擎内、断言外」只读机读形制（§H510 已验可跑通・件面 `e3221951`），字段名建议取 `W4|破坏|coord|层|改前|改后|拍|时刻`・期望值随票出（⛔ 往 `validate.gd` 立断言＝同 §H510 令）。

## §五・卫生自证（§H512 判收落盘后复核・本件全程只读）

- 本件零写盘（除本文档自身）・未起任何 godot 进程・⛔ 动 resources／data.gd／素材。
- 复核实测：HEAD=`2a72201`（12-18 17:42）・`git status --porcelain` 只剩本现读件一枚（untracked）・`scripts/` 与 `resources/` **porcelain 枚=0**（§H510 两件已由主窗 commit 入库）。
- 六码面＝判收件逐字同：`validate 8f91886b`／`assets ccd34a3a`／`game_main 3578bc3a`／`slug 0957977b`／`data ac37e52d`／`menu e2cf2958`。
- 冻结表＝主窗已刷：现面 `ae6688af`／39 行，内含 `scripts/assets.gd ccd34a3a…`＋`scripts/validate.gd 8f91886b…`（与我交件一致）・⛔ 本窗刷表・push 待主窗重试。
- §H510 额度终账：起窗 1/1・返工 1/2（中止腿按 §H512 裁**不计**）・余 1。
