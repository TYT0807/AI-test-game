# SPR44 编程侧 施工单 S45-1 · `settings.cfg` 的 `_smoke_` 孪生缺口（裁-515）

> **性质＝施工单・⛔ 已开工**：本件只落单据与取证，`scripts/*.gd` 一枚未动（裁-540 `:96`「⛔ 本批动 `scripts/*.gd`」、裁-515 `:52`「⛔ 本批动」）。放行句由主理人下。
> **队列位置**＝S45 序第 1 件（裁-538 §一・裁-540 `:96` 不变项复述）。
> **每处引用＝活件行号＋原文抄（新律-庚）**，检索时刻＝26-12-07 11:1x・computed。

## 一・正典锚点（现读）

| 出处 | 现身份 | 活件行 | 原文（摘） |
|---|---|---|---|
| `SPR44_裁定_裁513至520_§10落地我亲自跑收与五问答复.md` | `aca029d9`／14287 B／LF 104／CR 0 | `:37` | 「🔴 我另抓到一条**改变判读**的盘上事实：**工程本来就有隔离范式**，只是不是目录级的——`scripts/game_state.gd` 现读 `:35 META_SMOKE_PATH`／`:39 CODEX_SMOKE_PATH`／`:509 SIGIL_SMOKE_PATH`／`:714 DAILY_SMOKE_PATH` 四个 `user://_smoke_*.cfg` 孪生常量」 |
| 同上 | 同上 | `:39` | 「今天真目录里唯一被改动的正式档就是 `settings.cfg`……**三档隔离成功、独漏 settings ＋ 引擎日志**」 |
| 同上 | 同上 | `:52` | 「settings.cfg 的 `_smoke_` 孪生缺口＝**改代码**（39 个 `.gd` 全冻结＋E1 指纹）⇒ 立 **S45 首件之一**……⛔ 本批动」 |
| 同上 | 同上 | `:78`（新律-戊） | 「今后提隔离方案前必先 `grep -rn "SMOKE_PATH" scripts/*.gd` 再说话」 |
| `SPR44_裁定_裁540_前置一作废回到裁495有限浮点原文_hud85进批.md` | `87c58e74`／12922 B／LF 116／CR 0 | `:96` | 「S45 队列序仍为 **第 1 件＝`settings.cfg` 的 `_smoke_` 孪生缺口（裁-515）・S45-2＝取整批**」 |
| `SPR44_裁定_裁538_S45队列序与取整批立项句_检索串名实钉死.md` | `cc90199b`／13023 B／LF 103／CR 0 | `:82` | 「⛔ 与本件以外的第二件（隔离孪生）合并」＝**两刀⛔ 一件** |

## 二・缺口取证（现读・`scripts/game_state.gd`＝活件行号）

既有隔离范式（四处同形・逐字现读）：

- `:35`・`:39`・`:509`・`:714` 四枚 `*_SMOKE_PATH` 常量；override 与分流写法见 `:515-520`／`:559-563`／`:722-726`／`:1012-1017`，形状＝
  `var custom := OS.get_environment("SMOKE_X_PATH")` → 非空即返回；否则 `if OS.get_environment("SMOKE") != "": return X_SMOKE_PATH`；否则 `return X_PATH`。

🔴 `settings.cfg` 三处**全是字面路径**、无孪生常量、无 override、无 SMOKE 分支：

| 行 | 现读原文 |
|---|---|
| `:963` | `func load_settings() -> Dictionary:` |
| `:965` | `if cfg.load("user://settings.cfg") != OK:` |
| `:976` | `func save_settings() -> void:` |
| `:981` | `cfg.save("user://settings.cfg") == OK` 判断行（同函数内・字面路径） |

全仓检索（现算・⛔ 中文别名顶数・新律-戊 口径）：`SMOKE_SETTINGS`／`_smoke_settings`／`SETTINGS_SMOKE`／`settings_path` 在 `scripts/*.gd`＝**各 0 命中**；`settings.cfg` 字面命中＝`game_state.gd:965`、`:981` 与 `:33` 的一条注释（「局外存档路径：与 settings.cfg 分文件」）。⇒ **缺口成立**，不是「已有人写过我没找到」。

肇事现场（探针自己写玩家真档）：`scripts/menu.gd:680-682` 现读＝selftest 里 `Game.save_settings()` 之后**直接 load 字面 `user://settings.cfg`** 做往返校验 ⇒ 跑探针必然触碰真档（这正是 裁-515 `:35` 记到的 `settings.cfg f3f2d53c`@21:52:45 的成因）。

件数对账：`scripts/` 域 `.gd`＝**39**（computed・与 裁-540 `:96`、裁-495 `:52` 的「39 个文件」逐字相等）。

## 三・施工内容（草案・等放行后原样实施）

1. `scripts/game_state.gd` 顶部（与 `:35`／`:39` 同族位置）加两枚常量：`SETTINGS_PATH := "user://settings.cfg"`（收 1・把两处字面并一处）・`SETTINGS_SMOKE_PATH := "user://_smoke_settings.cfg"`。
2. 加一个取径函数（形状照 `:515-520` 逐字对齐，含 `SMOKE_SETTINGS_PATH` override）：`func _settings_path() -> String:`。
3. `:965` 与 `:981` 的字面路径改为 `_settings_path()`；`load_settings()`／`save_settings()` 的签名与返回契约⛔ 变。
4. 调用点**不改**（除 `menu.gd:680-682` 的探针往返校验：⛔ 让它读字面 `user://settings.cfg`・改读 `Game._settings_path()` 同一路径来源）——这一步是本件的**第二处行为面**，若你判定「探针就该验真档」则我把 4 拆出去单列。
5. ⛔ 顺带做迁移（真档 → 孪生档拷贝）・⛔ 改设置项默认值・⛔ 动 `merchant_ledger.gd`（见 §五）・⛔ 与 S45-2 同刀（裁-538 `:82`）。

## 四・验收（供测试工程师・运行条件写死）

- 前置：`SMOKE=1` 跑一次非落盘台＋一次落盘台；`SMOKE_SETTINGS_PATH` 另指临时路径再跑一次（验 override 优先级）。
- **绿判据**：`SMOKE=1` 下 `user://_smoke_settings.cfg` 被写、`user://settings.cfg` **跑前跑后 md5 同值**；⚠ 判据一律用 **md5 比对**、⛔ 用 mtime（SPR44 裁-541 台账 §三 已登记：`shutil.copy2`／`copystat` 会把源 mtime 搬到目的端・mtime ⛔ 当入盘时刻用）。
- 身份口径：件＝md5-8／字节／LF／CR 四项并报・行数一律 `count(b"\n")`。
- 回归读数（裁-538 `:78`）：`validate problems=0`・每探针 `done checked=N declared=N`・`[ERR]=0`・`ok=false=0`・**E1 指纹不漂移**（`SMOKE_META_FINGERPRINT=1`）・churn `hard=0`・`SMOKE_SEED` 必钉。
- 冻结表：分母 **39** 的 `SPR21-FROZEN.md5` 由主理人刷（裁-540 `:96`・现读仍 35 行／`80cee5cb`），我⛔ 自刷、⛔ 改表。

## 五・同类缺口（只呈报・⛔ 并进本件）

`scripts/merchant_ledger.gd:5` `const PATH := "user://merchant_ledger.cfg"`・`:25` `static func load_facts(path: String = PATH)` 默认参数直指真档・全仓⛔ 该档的 `_smoke_` 孪生。它与本件同形但**不同批**：并入会把「一处缺口」扩成「命名空间隔离普查」，超出 裁-515 立项范围。⚖ 是否另立 S45-1b 由你定。

## 六・风险与未完成

- 风险 1：新常量若与既有 `*_SMOKE_PATH` 命名不齐（单数／复数、`SMOKE_` 前缀位置），隔离范式会出现两套写法 ⇒ 实施时逐字照 `:515-520` 抄形。
- 风险 2：`menu.gd:680-682` 的往返校验若改读孪生路径，则该探针不再验「真档可读」＝覆盖面变小（这条是取舍，不是我自选，见 §三 第 4 步）。
- 未完成：本件⛔ 开工前**不动一行代码**；行号会随 S45-2 落刀漂移（两批不同刀・但同域文件 `game_main.gd`／`hud.gd`／`player.gd`／`slug.gd`・`game_state.gd` 不在 S45-2 靶值内 ⇒ 本件行号不受 S45-2 影响）。

---

编程侧会话 `9cb2a6af-a7a3-5cb6-a3b3-df5eb21cc0da`・建件时刻 26-12-07 11:1x・证件 `_tmp/spr44_s441_attrib_110400.txt`（`8ac91a1c`／7112 B／LF 70／CR 0）§4。
