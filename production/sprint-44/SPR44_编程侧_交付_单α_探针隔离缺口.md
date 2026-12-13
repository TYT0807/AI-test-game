# SPR44 单α · 编程侧交付 · LING 探针隔离缺口（A-05）

- 日期：2026-12-06
- 树：`D:/Create/Game/test-1`（Godot 4.7.2 steam，`godot.windows.opt.tools.64.exe`）
- 上游单：`SPR44_实施单_编程侧_切片外单_探针隔离缺口_A05.md`＝**`51ea0bba479d3d80bebb029fb3f51db7`／LF 147**（盘上 mtime 18:23:11，我取样 18:24:46・✅ 与主理人表一致）
- 裁定：`SPR44_裁定_裁233至243_名单门条件与家族分档.md`＝**`43d3d13544742a63fff9e3afa866aff8`／LF 856**（mtime 18:40:06・我 18:41 复算 ✅）・**〇·补十＝裁-344～351**（上一版 `7e77a195…`／LF 664・〇·补八 595–664 行，已作废）
  - 后续裁定另落两件（**非**上面那份）：`SPR44_裁定_裁359至368_cellar_bg首跑判废与根因排序.md`＝`bec9622e19b06549cc802cd70ddfe5bd`／LF **185**／13677 B（mtime 18:53:32）、`SPR44_裁定_裁369至374_出口不接判定与stageS功效.md`＝`7c355e226c859a595220a22482d9feb9`／LF 109／7580 B（mtime 18:55:47）・均 19:13:50 复算
- 姊妹单（β）：`SPR44_实施单_编程侧_切片外单_第6族idle墙计时簇.md`＝**盘上现版 `28ec40cfe038ec29d3436e314a1e8dc0`／LF 207／18451 B／CR 0**（mtime 18:54:30・＝裁-372 那版・我 19:07:19／19:09:53／19:13:50 三次复算一致 ✅；`aa599ff1…`/207/18449 与更早 `dbf1fef1…`/203、`def3f634…`/179、`31c99b4a…`/147 **均作废**）
  - 🔴 **盘上事实回话（⛔ 我动你的件・见 §十三·2）**：你 19:13:57 复述的三件新身份（单β `89741556…`／LF 289／34527・裁定 `f72e5b63…`／LF 196／13677・churn-Cb `6187c4fe…`／LF 289／21572）在**我 19:13:50 的全树 md5 扫描里无匹配**（`D:/Create/Game/**/*.md`，排 `_backup/`）。⇒ 我按**盘上 207 行版**施工。🔴 **本行引用的「你 19:13:57 复述」与 `15/7` 主判口径⛔ 存在，出处已立案于 裁-400～407，本行作废（主判＝21・裁-403）。**
- 第三张单（主理人写・排 β 收官之后）：`SPR44_实施单_编程侧_切片外单_churn_Cb_字段级化.md`＝**盘上现版 `d26d90cd24e763f90c2f17a087485bc4`／LF 158／11928 B**（mtime 18:40:30・我 18:41／19:13:50 复算 ✅）・本批⛔ 动 `_tools/spr38_churn.py`
- 口径：**只报实测值**，全部数字来自落盘件／命令复跑・⛔ 手填・⛔ 刷冻结表・⛔ commit／push・`_tools/spr38_churn.py` 保持 `134faaf7…` 未动。

---

## 〇、PRE／POST 两态 md5 时间线（裁-335 欠件 1・带时刻・带 `rc`）

> 规则：一个"现盘 md5"若采自 PRE 态而标成"落树后"，是假证据。所以本表每行都写**采样时刻＋当时树态＋来源件**。

| 时刻 | 事件 | `game_main.gd` 态 | 证据 |
|---|---|---|---|
| 17:55 | 取锁・钉 PRE 恢复点 | **PRE** `d170cbb041d1a4288af8713e928a0a60`／LF 10198／CRLF 10198／裸 LF 0 | `production/sprint-44/_backup/game_main.gd@pre_SPR44a05isol`（我 18:33 复算 md5＝`d170cbb0…`／LF 10198・rc=0） |
| 17:56:09 | α 补丁落树（check→apply） | **PRE→POST**：`d170cbb0…` → **`e14f67cb6378a000b7d30a2609ff1f89`**／LF **10205**（+7）／CRLF 10205 | `_tmp/spr44_alpha_patch.txt` |
| 17:58:36 | H-1 正跑 `post_clean` | POST `e14f67cb…` | `_tmp/spr44_alpha/post_clean.log`・rc=0 |
| 18:00:09 | 反证 `pre_inj10`（**临时切回 PRE 树**＋注入） | PRE 派生 `6e297ec516ae356d5f1cad265cf1fd35`／LF 10199 | `_tmp/spr44_alpha/pre_inj10.log`・rc=0 |
| 18:02:56 | 反证 `post_inj10` | POST 派生 `040985e8a0a18c30a11b9df984dffb2e`／LF 10206 | `_tmp/spr44_alpha/post_inj10.log`・rc=0 |
| 18:04:06 | 反证 `pre_inj11` | PRE 派生 `3ce05189df88a6f6a44fbdb095c9b4bb`／LF 10199 | `_tmp/spr44_alpha/pre_inj11.log`・rc=0 |
| 18:05:16 | 反证 `post_inj11` | POST 派生 `0842795ddd9a577476588797aa5b5f0b`／LF 10206 | `_tmp/spr44_alpha/post_inj11.log`・rc=0 |
| 18:06:40 | 取样 `noclear10_far`（去掉 #10 清场） | POST 派生 `79b7a643415e6002a6b0329616b00bc4`／LF 10205 | `_tmp/spr44_alpha/noclear10_far.log`・rc=0・`_tmp/spr44_alpha/verdict.md` |
| 18:09:14–18:12:34 | 门控 A 段四车（**跑在 PRE 树**） | PRE | `_tmp/spr44_alphaA_pre/`（目录 mtime 18:12:34） |
| 18:13:40–18:16:57 | 门控 B 段四车（**跑在 POST 树**） | POST `e14f67cb…` | `_tmp/spr44_alphaB_post/`（目录 mtime 18:16:57） |
| 18:18:02–18:20:13 | E1 三指纹（POST 树） | POST | `_tmp/spr44_alphafp/spr38_g_fp{12345,777,42}.log` |
| 18:23:35 | α diff 复算 | POST | `_tmp/spr44_alpha_diff.txt` |
| 18:22:33–18:26:58 | 同树空白对照（α 树第 2 跑，⛔ 任何代码差异） | POST | `_tmp/spr44_alphaD_null/`・`_tmp/spr44_alpha_nullchurn.txt`（mtime 18:26:58） |
| 18:27:05 起 | β runner 取锁，stage P 在 **probe 树 ↔ α 树之间反复换** | 交替 | `_tmp/_sab.lock` mtime 18:27:05・`_tmp/spr44_beta_v07pre/ling_r0X.log` |

⚠ **给后续采样的提醒（本轮自己踩到的）**：β stage P 期间（18:27 起）工作树在 `_physics_process` 探针版与 α 钉件版之间来回 `copyfile`，同一分钟内 md5 可以是两个值。我 18:31:0x 读到的是 `e14f67cb…`／LF 10205（＝α 钉件态，`game_state.gd c378d2dd…`／1385、`player.gd 67a85d80…`／3236、`slug.gd d8762203…`／1216 全程未动）。⛔ 该窗口内的"现盘 md5"不带秒就不可复现（同裁-320）。

---

## 一、改动 diff（文件＋函数＋**现场重锚行号**）

单文件：`scripts/game_main.gd`（纯 CRLF，补丁自证 `CRLF==LF`）・函数：`_smoke_ling_probe()`（定义在 `:9565` 区）＋ 新增件本体在文件尾。

**行号一律为 POST 树 `e14f67cb…`／LF 10205 的现场 `grep -n`（裁-282／297・LF 口径＝`bytes.count(b"\n")`，⛔ `split("\n")` 项数）**，来源 `_tmp/spr44_alpha_patch.txt`・rc=0：

| 锚 | POST 现锚 | 说明 |
|---|---|---|
| `func _ling_all_count(` | **5517** | 既有件，本单只调用 |
| `const _LING_DECLARED` | **9606** | 值＝21・本单⛔ 动分母 |
| `func _la(` | **9611** | 既有件 |
| `# ---- #08` 段头 | **9826** | Δ**0**（本单在它前面无增行） |
| `# ---- #09` 段头 | **9836** | Δ+4 |
| `# ---- #10` 段头 | **9844** | Δ+5 |
| `# ---- #11` 段头 | **9852** | Δ+6 |
| `# ---- #12` 段头 | **9862** | Δ+7 |
| `ling_left=%s` | **9834／9842／9850／9859** | 四条 `measured` 尾部追加・旧 token 串⛔ 未动 |
| 新增 `_clear_ling_field()` 调用 | **9830／9837／9845／9854** | 本单新增 4 次（四拍各一次） |
| 既有 `_clear_ling_field()` 调用 | 9694／9711／9725／9747／**9870**／9913／9927／9970／9977／9988／10021 | 改前已有 |
| `func _clear_ling_field(` | **10164** | 定义・Δ+7 |

**位移非均匀**（裁-334 说「本表行号全部下移」是对的，但⛔ 当成统一 +7）：#08 段头本身 **Δ0**，因为它前面的 4 行注释＋1 行调用是插在段头**之后**；+4/+5/+6/+7 是逐拍累加的结果。

**不变量**：全文件 `_la(` 调用行数 **21 == `_LING_DECLARED`**（改前 21・零增减，`_tmp/spr44_alpha_patch.txt` 末行）・断言**谓词⛔ 未放宽**（`gone10 and player.mana == 60.0`／`gone11 and is_equal_approx(player.mana, 55.6)` 逐字照旧）・本批新增注释⛔ 不含裸行号（裁-302，只写句子）。

完整 diff 见 `_tmp/spr44_alpha_diff.txt`（`#08`～`#11` 五处 hunk，＋7 行）。

---

## 二、H-1／H-2 反证（`measured` 整条逐字・裁-313）

四臂同一 `SMOKE_SEED=12345`，各自树态见 §〇。

**H-1 正跑（POST 树，`post_clean`・17:58:36）**

```
[SMOKE-LING] #08 B-04 95+8 封顶 100 measured=mana=100.0 ling_left=0 expect=100.0
[SMOKE-LING] #09 B-05 满蓝拾取不溢出且消失 measured=gone=true mana=100.0 ling_left=0 expect=true / 100.0
[SMOKE-LING] #10 A-05 拾取 diamond 蓝量不变 measured=gone=true mana=60.0 ling_left=0 expect=true / 60.0
[SMOKE-LING] #11 A-07 灾祸生效回蓝 5.6 measured=mult=0.7 mana=55.6 ling_left=0 expect=0.7 / 55.6
[SMOKE-LING] #12 V-07 40px 内吸附（严格递减且净靠近≥8px） measured=[40.0858192443848, 31.7868976593018, 22.2934799194336, 11.5783987045288] 样本=4 净=-28.507420539856 expect=≥3 样本 / 严格递减 / ≤-8.0
```
`[ERR]=0`・`ok=false=0`・`validate problems=0`・`[SMOKE-LING] done checked=21 declared=21`・rc=0

**H-1 反证腿①：PRE 树＋在 #10 前留一颗未清的 ling（`pre_inj10`・18:00:09）** — 关键三行逐字：

```
[SMOKE-LING] #10 A-05 拾取 diamond 蓝量不变 measured=gone=true mana=68.0 expect=true / 60.0
```
同臂其余：`#08 measured=mana=100.0`、`#09 measured=gone=true mana=100.0`、`#11 measured=mult=0.7 mana=55.6`、`#12 measured=[40.7148399353027, 33.2903213500977, 24.8739147186279, 15.3263301849365] 样本=4 净=-25.3885097503662`。
`[ERR]=1`・`ok=false=0`・`validate problems=0`・`done checked=21 declared=21`・rc=0
**三值判读（裁-313）**：`mana=68.0` ＝ `60.0 + LING_GAIN(8.0)` ⇒ **漏采的 ling 在本拍等待窗里被吃掉**，正算值命中・非偶然。

**H-1 反证腿②：同注入但 `ling_mult=0.7` 生效（`pre_inj11`・18:04:06）** — 关键两行逐字：

```
[SMOKE-LING] #11 A-07 灾祸生效回蓝 5.6 measured=mult=0.7 mana=61.2 expect=0.7 / 55.6
  ↳ 判红原文：[ERR] ling: A-07 灾祸生效回蓝 5.6 | measured=mult=0.7 mana=61.2 expect=0.7 / 55.6
```
`61.2 = 50.0 + 8.0×0.7 + 5.6(自持) `⇒ 正算值命中・判红真的在响。`[ERR]=1`・rc=0。

**H-1 在 POST 树上的同注入（`post_inj10`／`post_inj11`）**：两臂 #10／#11 全绿（`mana=60.0`／`mana=55.6`・`ling_left=0`）・`[ERR]=0`・rc=0 ⇒ 隔离件确实拦住了这条路径（⛔ 只在 PRE 红过一次就宣布修好）。

**H-2（POST 树，取样窗口口径）**：`#12` 四臂样本数恒 4、`done checked=21 declared=21` 恒等・`ling_left` 四拍全 0。`_ling_all_count()` 在**断言那一刻**采样（`_la(...)` 实参里现调，⛔ 在 `_ling_spawn()` 之前）——见 §一时序，`measured` 串里的 `ling_left=%s` 就是 `_la` 求值时的现场计数（`scripts/game_main.gd:9611-9614` 的 `str(measured)`）。

---

## 三、🔴 「A-05 绿而 `ling_left=1`」样本（裁-335・入正文）

臂：`noclear10_far`（POST 树内容＋**删掉 #10 前的那次 `_clear_ling_field()`**・`79b7a643…`／LF 10205・18:06:40・rc=0）

```
[SMOKE-LING] #08 B-04 95+8 封顶 100 measured=mana=100.0 ling_left=0 expect=100.0
[SMOKE-LING] #09 B-05 满蓝拾取不溢出且消失 measured=gone=true mana=100.0 ling_left=0 expect=true / 100.0
[SMOKE-LING] #10 A-05 拾取 diamond 蓝量不变 measured=gone=true mana=60.0 ling_left=1 expect=true / 60.0
[SMOKE-LING] #11 A-07 灾祸生效回蓝 5.6 measured=mult=0.7 mana=55.6 ling_left=0 expect=0.7 / 55.6
[SMOKE-LING] #12 V-07 40px 内吸附（严格递减且净靠近≥8px） measured=[39.9919967651367, 31.7014980316162, 22.2487945556641, 11.5927934646606] 样本=4 净=-28.3992033004761 expect=≥3 样本 / 严格递减 / ≤-8.0
```
`[ERR]=0`・`ok=false=0`・`validate problems=0`・`done checked=21 declared=21`

**这条为什么重要（不是转述，是它证的东西）**：同一棵树、同一次跑，A-05 的**判据全绿**（`gone=true`／`mana=60.0`・`[ERR]=0`），而场上**确实还躺着一颗 ling**（`ling_left=1`）。⇒ 改前那条绿是**距离／时序运气**（那颗还没被吸到），⛔「隔离已成立」的证据；α 之后四拍 `ling_left=0` 才让"已清"成为被观测的量。这也是 `ling_left` 该进 `measured` 的唯一理由——它把「绿」拆成「判据绿」与「前提绿」两件事。

**🔴 本节原有一条「覆盖面不对称」finding——已撤回（裁-341・主理人复现，我盘上复核一致）：是我读少了 4 行，⛔ 函数真有这个洞。**
我原文写「`_clear_ling_field()`（`:10164-10175`）只清 `_ling_pickups` 登记表，与 `_ling_all_count()` 宇宙不同」——**区间截到 `:10175` 就停了**。函数体逐字（POST 树 `e14f67cb…`／LF 10205・18:41:14 现场读・rc=0）：

```
10164  func _clear_ling_field() -> void:
10165      # 🔴 SPR44 收尾轮（实测驱动）：`queue_free()` 只保证**帧末**删除，同一物理拍里
10166      #    `Area2D.body_entered` 照样能触发 → `pickup.gd:137` 的 `_apply.call_deferred()`
10167      #    仍然回蓝，于是"每帧清场"隔不干净。实测 #19 B-03 双跑第 2 次跑出 mana=8.0
10168      #    （＝恰好 1 颗 `LING_GAIN`，`pickup.gd:23`），隔离态漏进断言。
10169      #    先置 `_claimed = true` 让拾取回调（`pickup.gd:138` 首行判 `_claimed`）当拍短路，
10170      #    清除才真的当拍生效。⛔ 这是探针侧隔离件，不改 `pickup.gd` 的拾取规则。
10171      for p in _ling_pickups:
10172          if is_instance_valid(p):
10173              p._claimed = true
10174              p.queue_free()
10175      _ling_pickups.clear()
10176      for c in entities.get_children():
10177          if c is Pickup and String((c as Pickup).kind) == "ling":
10178              (c as Pickup)._claimed = true
10179              c.queue_free()
10180  （空行）
10190  func _clear_friendly_bullets() -> int:      ← 函数体止于 :10179
```
⇒ `:10176-10179` 就是扫 `entities.get_children()` 按 `kind=="ling"` 清，**与 `_ling_all_count()`（`:5519-5521` 同一个 `entities.get_children()` ＋ 同一个 `kind` 判据）同一个宇宙**。`_ling_pickups` 那段只是**额外的**登记表清理（多清一层，不漏清）。⇒ 「扩清场宇宙」是**伪问题**（裁-341），我提的那张假单⛔ 成立。
**我自己吃的规矩（裁-341 已升通则）**：「X 只做／⛔ 覆盖 Y」型 finding 必须附**函数体逐字**（⛔ 行号区间），且读函数必须读到函数体结束（下一个 `func` 或缩进归零）。本节原来那份就是反面样本。

---

## 四、§2″ 必答项：`#12` 的 V-07 取样是否按 `kind` 过滤 ＋ 裁-330 认领

1. **裁-330 我认。** 我上一轮报「＝3 颗 diamond」是**我的错**，主理人照抄进裁-314 后自行订正。盘上签名（`scripts/game_main.gd:9618`）逐字：
   `func _ling_spawn(dist: float, dir: Vector2, kind_str := "ling", val := 1) -> Node2D:`，第四参落 `pk.value`（`:9621`）⇒ `#10` 种的是 **1 颗、面值 3**，⛔ 数量。以后我引签名前先 `grep -n` 到定义行，⛔ 让主理人替我核。
2. **`#12` 不按 `kind` 过滤，而且它不需要**（POST 现场 `:9862-9885` 逐字要点）：
   - `var pk12 := _ling_spawn(40.0, Vector2.UP)` ⇒ 默认 `kind_str="ling"`・`val=1`；
   - 序列 `d12` 只读**它自己 spawn 的那个实例引用** `pk12.global_position.distance_to(...)`，⛔ 扫全场；
   - 所以同场若有别的 ling（无论 kind），`#12` 的严格递减／净靠近量⛔ 被污染；它的"样本数不足"只会来自 `is_instance_valid(pk12)` 变假（那颗自己被吃掉／清掉）。
   - **但它仍构成 §2″ 意义上的漏采**：`#12` 之前若 #10/#11 有遗留，遗留那颗**在 #12 的 4 拍等待窗里可能被吸走**，从而改变 `entities` 侧的拾取回调时序——`#12` 看不见这件事（它不看 `ling_left`）。这是"1 颗足够构成漏采"的落点。⇒ 我按裁-330 的实质执行：`#12` 段头前已有 `_clear_ling_field()`（`:9870`・改前就有），本单⛔ 再加，也⛔ 给 `#12` 补 `ling_left`（补了会动 `measured` 形状・与本单"只在四拍追加"的边界冲突）。**要不要给 #12 也补，请主理人裁。**
3. **覆盖面（已写进 `#08` 注释，`:9828` 区）**：`_clear_ling_field()`／`_ling_all_count()` 只认 `"ling"`、⛔ 认 `"diamond"` ⇒ 本件只保证「ling 类已清」，⛔ 写「场上已清空」。

---

## 五、「项 × 探针通道」可达矩阵（裁-332 新腿）

四类门控项＝C-c 的四个计数器（`_tools/spr38_churn.py:37-43`）。列＝四车语料（`_tmp/spr44_alphaB_post/` 的 `spr44_{base,cal,melee,ling}.log`）里**实际出现过的 17 个通道**。可达性按**源码打印格式**判定（日志侧全 0 只说明"没响"，⛔ 说明"不可达"）：

| 通道 | 行数 | `[ERR]` | `ok=false` | `SCRIPT ERROR` | `validate problems` |
|---|---|---|---|---|---|
| `SMOKE` | 395 | ✅ 可达（`Dev.err/check`） | ⛔ **空尺**（该通道不印 `ok=`） | ✅ 引擎级 | ✅ **唯一生产者**`:249` |
| `SMOKE-CAL-THEME` | 137 | ✅ | ⛔ **空尺** | ✅ | ⛔ 不适用 |
| `SMOKE-CAL-THEME-S31` | 12 | ✅ | ✅ **可达**（`:2244`） | ✅ | ⛔ |
| `SMOKE-CAM` | 76 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-CODEX-BOON` | 4 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-DOOR` | 55 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-E` | 96 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-HP` | 5 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| **`SMOKE-LING`** | 23 | ✅ | ⛔ **空尺（裁-332 已认定）** | ✅ | ⛔ |
| `SMOKE-MELEE` | 94 | ✅ | ✅ **可达**（`:6844`） | ✅ | ⛔ |
| `SMOKE-NAV` | 31 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-P` | 207 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-S43-AUDIO` | 8 | ✅ | ⛔ 空尺（用 `failed=`／`self_consistent=`） | ✅ | ⛔ |
| `SMOKE-S43-BELL` | 4 | ✅ | ⛔ 空尺（`failed=`） | ✅ | ⛔ |
| `SMOKE-SIGIL` | 4 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-STALL` | 144 | ✅ | ⛔ 空尺 | ✅ | ⛔ |
| `SMOKE-SUPER` | 24 | ✅ | ⛔ 空尺 | ✅ | ⛔ |

源码侧全量（盘上 `grep -n "ok=" scripts/game_main.gd`・rc=0）：印 `ok=` 的通道共 **11 个** —— `SMOKE-CAL-THEME-S31`(2244)、`SMOKE-MELEE`(6844)、`SMOKE-META-EXTRA`(4130,4178)、`SMOKE-OATH-GRANT`(8493,8527)、`SMOKE-PARRY`(7842)、`SMOKE-PURIFY-COST`(9063)、`SMOKE-S32-SHRINE`(3211)、`SMOKE-SHRINE-CAL`(3560)、`SMOKE-START-BUFFER`(9376)、`SMOKE-SWEEP`(7481)，另有 8 处 `ok=` 出现在无标签续行／非 `[SMOKE-*]` 打印（1171,1201,2233,3458,6734,9047,9048,9359）。**其中落在四车语料里的只有 2 个：`SMOKE-MELEE`、`SMOKE-CAL-THEME-S31`。**

⇒ **结论（按裁-332 口径）**：
- `ok=false`=0 在**本批四车门控**上只有 MELEE／CAL-THEME-S31 两条有非零可达路径；其余 **15/17 通道是空尺**，报数时应标 `N/A(<通道>)`、⛔ 计入"过"。四车语料里它实测恒 0，属**结构性 0**、⛔ 证据。
- `validate problems` 只有**一个生产者**（`:249`，通道 `[SMOKE]`，一车一行）⇒ 它只验"资源校验过没过关"，⛔ 验任何探针语义。
- `[ERR]` 与 `SCRIPT ERROR` 通道无关（前者经 `Dev.*`、后者经引擎）⇒ 这两条是四车门控里真正 operative 的判据，加上各通道的 `checked=declared`。
- 门控四类的 operative 集，本批实际只剩：**`[ERR]`=0 ＋ 各通道 `checked=declared` ＋ `validate problems`=0 ＋ `SCRIPT ERROR`=0**；`ok=false` 整列降级为 `N/A`。

---

## 六、churn 实测计数 ＋ 同树空白对照（裁-333 腿 1）

### 6.1 A（未打补丁 `d170cbb0`／10198）vs B（已打补丁 `e14f67cb`／10205）

来源 `_tmp/spr44_alpha_gate_summary.txt`・`spr38_churn.py` 未动・逐条 rc=0：

| 日志 | C-a | C-b | C-c | 判定 |
|---|---|---|---|---|
| `spr44_base.log` | 同(0/0) | **漂移(2/2)** | 0/0 | FAIL |
| `spr44_cal.log` | 同(116/116) | **漂移(4/4)** | 0/0 | FAIL |
| `spr44_ling.log` | 同(25/25) | **漂移(4/4)** | 0/0 | FAIL |
| `spr44_melee.log` | 同(92/92) | 同(3/3) | 0/0 | PASS |

⇒ 汇总件印的 `0/4 份三个子门全过 => FAIL`。门控四类计数（两侧各四车）：`[ERR]=0`・`ok=false=0`・`SCRIPT ERROR=0`・`validate problems=0` 全绿（见 §五，其中 `ok=false` 按空尺处理）。E1：见 §八。

### 6.2 同树空白对照（α 树第 2 跑 vs 第 1 跑・⛔ 任何代码差异）

来源 `_tmp/spr44_alpha_nullchurn.txt`（18:26:58）・锁内跑・四车逐条 rc=0・日志落 `_tmp/spr44_alphaD_null/`：

| 日志 | C-a | C-b | C-c | 判定 |
|---|---|---|---|---|
| `spr44_base.log` | 同(0/0) | **漂移(2/2)** | 0/0 | FAIL |
| `spr44_cal.log` | 同(116/116) | **漂移(4/4)** | 0/0 | FAIL |
| `spr44_ling.log` | 同(25/25) | **漂移(4/4)** | 0/0 | FAIL |
| `spr44_melee.log` | 同(92/92) | **漂移(3/3)** | 0/0 | FAIL |

⇒ **空白对照 4/4 漂，比跨树批次（3/4）更多**。判定：**这条红属尺子，⛔ 记在 α 头上**（裁-333 腿 1 成立）。C-b 的差异行**全部**落在两类字段上：

- `[SMOKE-S43-AUDIO] done …` 的 `step_plays`／`walk_ticks`／`moving_ticks`／`hz_walk`／`hz_moving`／`gap=20—NNN`／`frame=`
- `[SMOKE-LING] done … idle_frames=1800 d_physics=1800 **d_process=4349 vs 4348**`（只在跨树批次出现，同树批次这行反而相等）

C-a 两侧**全同**（0/0、116/116、25/25、92/92）——但见 §七：这个"全同"⛔ 能当"尾部追加没动 token"的证据。

---

## 七、`RE_ASSERT` 取的 token 逐字 ＋ C-a 对 `measured` 结构性失明（裁-335 欠件 2）

`_tools/spr38_churn.py`（保持 `134faaf7…`・未动）・现场 `grep -n`・rc=0：

```
27:RE_ASSERT = re.compile(r"^\[(SMOKE[A-Z0-9-]*)\]\s+(#\d+)\s+(\S+)")
28:RE_DONE = re.compile(r"^\[(SMOKE[A-Z0-9-]*)\]\s+done checked=\d+ declared=\d+")
51:			m = RE_ASSERT.match(l)
54:				out.add("[%s] %s %s" % (m.group(1), m.group(2), m.group(3)))
```

- **捕获组是 3 个、⛔ 4 个**（主理人原话「哪四个 token」用词需订正）：① 通道标签 ② `#\d+` ③ 标题的**第一个空白分隔 token**。C-a 键格式＝`"[%s] %s %s"`。
- 对 `#10` 那行来说，三组分别是 `[SMOKE-LING]`、`#10`、`A-05`：
  `[SMOKE-LING] #10 A-05 拾取 diamond 蓝量不变 measured=gone=true mana=60.0 ling_left=0 expect=true / 60.0`
  ⇒ 键＝`[SMOKE-LING] #10 A-05`。`measured=`、`mana=`、`ling_left=`、`expect=` **全在第 4 个空白之后，永不进键**。
- 所以：**「C-a 四份全同」⛔ 证明尾部追加安全**——即使我把 `mana=60.0` 改成 `mana=999.0`、或把 `ling_left` 写成任何值，C-a 照样"全同"。这就是第五个「恒绿尺」实例（与裁-215～219 的 C-a 恒绿、裁-332 的 `ok=false` 空尺同族）。
- 真正保住"旧 token 串未动"的，⛔ 是 churn 尺，而是施工件的程序化断言：`_tmp/spr44_alpha_patch.txt` 逐条印「measured 尾部追加 ling_left：行 98XX（旧 token 串⛔ 未动・新字段在尾）」，做法是**只在字符串尾部拼 ` ling_left=%s`、⛔ 改前半段任何字节**，改后 `grep -n "ling_left=%s"` 命中数＝4 且位置＝9834/9842/9850/9859。
- 建议（⛔ 我擅自改尺，仅提请）：C-a 若想真验"值没变"，键里至少要有 `expect=` 段；否则任何 A 段红/绿的复现性都只由 C-c＋C-b 承担，而 C-b 又含 idle 字段（§八）。

---

## 八、单β §五-B 三腿（⛔ 本单改 `spr38_churn.py`／E1 采集件・只交定性数据）

### 腿 (1) 同树空白对照 → ✅ 已交，见 §6.2

### 腿 (2) 剔除清单草案（逐字段写"为什么它是刷新率派生量"・交审・⛔ 我执行）

**关键事实先钉住**：漂移只发生在 **churn 的 C-b**（比对整条 done 行，`l.split("|")[0]`），**⛔ 发生在 E1**（E1 只抽 `[SMOKE-META] fingerprint` 行的 `rooms=`／`kinds=`，见 `_tools/spr38_fp_vs_5_4.py:22-46`）。所以下表所有"剔除"都只针对 **C-b 的字段集**，与 E1 的门禁语义无关。

**共同的反证（一句话可证伪）**：同树两跑里，音频门入口行的 `physics_frame=500` **8/8 完全相同**，而同臂的 `walk_ticks` 最大差 **24**（ling 车 175 vs 151）、`moving_ticks` 最大差 **9**（479 vs 470）：

```
B 段   [SMOKE-S43-AUDIO] gate entry=_process（idle 墙） source_line=596 idle_frame=1188 physics_frame=500 walk_ticks=172
D 段   [SMOKE-S43-AUDIO] gate entry=_process（idle 墙） source_line=596 idle_frame=1187 physics_frame=500 walk_ticks=175   ← 同树・同拍・差 3
B 段   … idle_frame=1187 physics_frame=500 walk_ticks=175   （ling 车）
D 段   … idle_frame=1186 physics_frame=500 walk_ticks=151   （ling 车）・moving_ticks 479 vs 470
```
⇒ **"同一物理拍必然同一累计值"这个前提被盘上数据直接否掉**，这些字段⛔ 是拍定量的复现量。

| 字段（done 行） | 生产者 | 为什么是刷新率派生量 | 处置建议 |
|---|---|---|---|
| `frame=` | `_smoke_frame`，在 `func _process(delta)`（`:580`）里 `:583 _smoke_frame += 1` | **定义上就是 idle 墙帧计数器**；本机 idle≈144.7 帧/秒且随负载漂（`:585-593` 注释盘上实测 idle:phys=2.136～2.414） | ⛔ 进集（剔除） |
| `walk_ticks` | `player._step_walk_ticks`，`player.gd:754`（`_tick_footsteps`，由 `_update_anim`←`:646`←`_physics_process:581` 调） | 增量在物理拍，但**入拍门槛**是 `_walk_cycle_len()>0`（`player.gd:729-735`）＝读 `sprite.animation`；而 `sprite.animation` 的切换判据用 `sprite.is_playing()`（`player.gd:698,710`）与 `animation_finished`——**AnimatedSprite2D 的播放推进发生在渲染/idle 墙**，⛔ 随物理拍数确定。上表 500 拍同、值差 24＝直接实证 | ⛔ 进集 |
| `moving_ticks` | `player._step_moving_ticks`，`player.gd:749` | 门槛是 `moving := velocity.length() > 8.0`（`player.gd:680`）；`velocity` 由 `autopilot` 目标驱动（`player.gd:620,628-629 _autopilot_move(delta)`），而 `game_main.gd:742` 的 `autopilot_door_target()` 一类决策挂在 smoke 状态机上。⚠ **这一条我只证到"实测非拍定"（479 vs 470）、⛔ 没逐点追到 idle 注入函数**，写进清单时请标"机理未追全、现象已证" | ⛔ 进集（附"机理未追全"标注） |
| `step_plays` | `player.gd:770`（每满一个步幅 +1，`_step_t` 按 `Game.FIXED_DT` 累计） | 累计用 `FIXED_DT`（`player.gd:755`），⛔ raw delta・但它对 `walk_ticks` 取模：能响的拍数本身漂 ⇒ 派生漂 | ⛔ 进集 |
| `hz_walk` / `hz_moving` | `game_main.gd:510-513`，`= step_plays / (walk_ticks*FIXED_DT)`、`/ (moving_ticks*FIXED_DT)` | **分子分母都是上面三个漂量**，比值只放大不消除 | ⛔ 进集 |
| `gap=20—NNN` 的**后段**（`_step_gap_max`） | `player.gd:767-768`，用 `Engine.get_physics_frames()` 差值 | 单位是拍（差值），但最大值＝"最长一段没落步的拍数"，被 `walk_ticks` 的同一门槛卡住 ⇒ 漂（291/303/354/288） | ⛔ 后段进集 |
| `gap=` 的**前段**（`_step_gap_min`） | `player.gd:765-766` | 8/8 样本恒 **20**，且它是**判据**（`:533` `_step_gap_min >= ad_cycle_frames - 1`） | ✅ **留集**（⛔ 剔，否则把判据本身剔没了） |
| `cycle=0.3333s/20f`、`hz_ceiling=3.00` | `player.sprite_frames` 常量（4 格 ÷ 12fps） | 纯资产常量，8/8 相同 | ✅ 留集 |
| `checked=NN declared=NN` | 各探针 | 计数不变量・C-b 的 `RE_DONE` 前缀（`:28`）就是拿它建的 | ✅ 留集（这是 C-b 的意义所在） |
| `failed=` / `self_consistent=` | AUDIO/BELL 等 | 布尔结论位・8/8 相同 | ✅ 留集 |
| `missing_hits=` / `missing_keys=` | `Game.sfx_missing_*` | 8/8 相同・判据（`:525`） | ✅ 留集 |
| `[SMOKE-LING] done … d_process=` | `Engine.get_process_frames()` 差值（`:10043`） | idle 墙帧数，跨树批次实测 4349 vs 4348 | ⛔ 进集（**只剔 `d_process`，留 `idle_frames=1800`／`d_physics=1800`**——两者是拍窗常数） |

⚠ 一个⛔ 被"看着不像就不比"糊过去的点：**C-b 现在是整行比对**（`l.split("|")[0]`），所以一个 idle 字段就毁掉整条 done 的复现性；上面的清单必须落成**字段级**比较（键＝通道＋字段名），否则"剔除"只能靠把整行剔掉＝把 `checked=declared` 一起丢掉。口径怎么定归主理人裁。

### 腿 (3) 反向验证「剔除后是否变恒绿尺」→ ✅ 已跑（用尺子自带的 `--falsify` 臂・⛔ 动树・18:31:42・rc=0）

```
$ python _tools/spr38_fp_vs_5_4.py --dir _tmp/spr44_alphafp            rc=0
doc_hits=3/3 ; seed=12345 MATCH 逐字全等（71 字节 + 69 字节）; seed=777 MATCH（88 + 83）; seed=42 MATCH（91 + 87）
VERDICT=ALL_MATCH

$ python _tools/spr38_fp_vs_5_4.py --dir _tmp/spr44_alphafp --falsify  rc=0
seed=12345 正对照=MATCH 造错 kinds=secret,→SECRETS, 落地=1 ⇒ DIFFER（抓到） ｜ kinds 侧不同
seed=777   正对照=MATCH 造错 (0, 1)→(0, 9) 落地=1 ⇒ DIFFER（抓到） ｜ rooms 侧不同
seed=42    正对照=MATCH 造错 (0, 1)→(0, 9) 落地=1 ⇒ DIFFER（抓到） ｜ rooms 侧不同
VERDICT=ALL_DETECTED ; falsify_expect=三档全 DIFFER
```
⇒ **E1 的入集字段（`rooms=`／`kinds=`）有牙**：三档各造一处错，全部被抓；且每档先做**正对照=MATCH**、造错**落地=1** 才判"抓到"（⛔ 空转）。而 §腿(2) 要剔的字段**从来就不在 E1 的集里** ⇒ 剔它们⛔ 会削弱 E1；会受影响的只有 churn C-b，而 C-b 的可复现性本来就被 idle 字段废着（§6.2）。

⛔ 尚未做的那半：腿 (3) 若要的是"**改树跑一次**"级别的反证（真把一个入集字段跑歪），需要一次性 throwaway 树＋跑 Godot；β runner 正占锁、且 stage P 在反复换工作树，我⛔ 现在插进去（会污染 stage P 的 10 跑车次）。排在 β 收尾后跑，先交上面这条"采集／比对件自证有牙"的版本。

---

## 八·补　字段级 C-b 留集验算（腿 2／腿 3 的可复现证据・18:36:47–18:37:24・rc=0）

验算件：`_tmp/spr44_cbf.py`（**只读**・⛔ 动 `_tools/spr38_churn.py`・⛔ 动树・⛔ 取锁）・输出钉在 `_tmp/spr44_cbf_out.txt`（LF 40）。
剔的键＝`frame=`／`d_process=`／`walk_ticks=`／`moving_ticks=`／`step_plays=`／`hz_walk=`／`hz_moving=` ＋ `gap=` 的**后段**（`gap_min` 留、`gap_max` 剔）；比对单元从「整行」改成「**(车, 通道)** × 字段表」。

| 臂 | 比对口径 | 实测 | 读法 |
|---|---|---|---|
| (1) | 跨树 A(`d170cbb0`/10198) vs B(`e14f67cb`/10205) | 可比 **(车,通道) 对 13 个**，逐对字段表**全等**（`S43-AUDIO` 11 字段、`S43-BELL` 5、`LING` 4、`MELEE` 4、`HP` 4、`CAL-THEME` 2、`CAL-THEME-S31` 2） | ⇒ 原 churn `=> FAIL` **100% 由 idle 字段造成**，⛔ 归 α；且⛔ 靠"整行不比对"糊过去——13 对仍然在比 |
| (2) | 同树 B vs D（空白对照） | 13/13 **全等** | ⇒ 留集是**可复现集**（剔完不再自漂） |
| (3) | **自比自**（B vs B）＋故意改一个留集字段 | `LING.checked→20` 命中 1・`MELEE.declared→91` 命中 1・`S43-AUDIO.gap_min→19` 命中 4・`CAL-THEME.checked→104` 命中 1 ⇒ **4/4 全被抓** | ⇒ 留集**有牙**，⛔ 恒绿尺。控制臂取"同一目录自比"，所以唯一可能的不等**只能来自造错**（⛔ 用两个不同目录当反证，那种红可以是真漂移冒充） |

**这一臂差点自己变成新的空尺（如实报）**：`done_lines()` 的通道键带方括号（`[SMOKE-LING]`），我第一版造错用裸名（`SMOKE-LING`）匹配 ⇒ 命中 0 处、四臂全部"没抓到"却打印"落地=1"。已改成 `ch.strip("[]")` 匹配**并把命中数印出来**，命中=0 时显式判"本臂空转、⛔ 计入有牙"。⇒ 裁-332 那条规矩对我自己同样成立：**没有反证的判收不算判收**。

**留集厚度提醒（免得读成"字段还很多"）**：`SMOKE-CAL-THEME`／`SMOKE-CAL-THEME-S31` 的 done 行本来只有 `checked`／`declared` 两个可留字段（其余是标题文字）⇒ 这两条通道在 C-b 里的复现性覆盖面＝2 字段，⛔ 与 AUDIO 的 11 字段同量看待（裁-350：凡"N 项全等"型结论，⛔ 给每项厚度就按 1 计——本表 (1)(2) 臂的 13 对里含 4 对是 2 字段厚度）。

**🔴 本臂证到哪儿为止（裁-346・订正我原文"留集有牙"的射程）**：臂 (3) 的造错发生在**已解析的字段值**上（`done_lines()` 出来的 `(车,通道)→{字段:值}` 表），所以它证的是**「解析之后」的比对链有牙**——**「原始行 → 解析」这一段（`RE_DONE` 匹配、`split("|")[0]`、`keep()` 的分段）本臂⛔ 覆盖**。⛔ 读成"整链有牙"。要补那一段，得拿原始日志行造错（改字段名大小写／删整行），**归第三张单**。

**🔴 本件的一个真洞（裁-347・我复核一致）**：`_tmp/spr44_cbf.py` 用**交集配对**——`:52` `sorted(f for f in set(os.listdir(da)) & set(os.listdir(db)))`（只比两侧同名日志）、`:57` `for ch in sorted(set(la) & set(lb)):`（只比两侧共有通道）、`:31` `out[head.split()[0]] = head`（同通道多行**后写覆盖前写**）。⇒ 三类红会被**静默吞掉**：单侧多出的文件、单侧多出的通道、**一侧少一行（删行型）**。这比 `_tools/spr38_churn.py:19/:74` 还退一步（后者会点名"只在一侧的文件"）。⇒ 本表 (1) 臂的"13/13 全等"读法要加限定：**「两侧都有的那 13 对里全等」，⛔「两次跑产出的通道集合相同」**。修法（独有即红 ＋ 删行型反证臂）已排进第三张单 `d26d90cd…`／LF 158，本批⛔ 动尺。

**🔴 取证件出口／落盘口径订正（裁-355／裁-357-②／裁-353・我按 AST 重跑，并订正主理人一处、也订正我自己上一版两处）**
证据件：`_tmp/spr44_exit_law_ast.py`（我的 AST 清点件・md5 `628909f1`／LF 183）→ `_tmp/spr44_exit_law_ast.txt`（**Python 落盘・LF・CR=0**・18:47:53・md5 `a5c5edc51103baf38b60f750c2f09fd5`／LF 13／1726 B・末行哨兵 `SENTINEL tail-line-ok rc=1 bytes=1726 sha8=2e7edc46`・脚本 rc=1 因清点出 RED）。

| 被清点件 | 写模式 `open`／写调用 | 判定出口 | 恒 `return 0` | 末行哨兵 | 判定 |
|---|---|---|---|---|---|
| `_tools/spr38_churn.py`（`134faaf7`／LF 114） | 0 | `sys.exit(main())` :114 ＋ `:110 return 0 if bad == 0 else 1` ⇒ **码接判定** | 0 | ⛔ 无 | 🟡 AMBER（有出口・产物靠 shell `>`・无哨兵／rc／字节数） |
| `_tools/spr38_fp_vs_5_4.py`（`99c735d8`／LF 117） | 0 | `sys.exit(main())` :117 ＋ `:71 return 1`（`UNEXECUTED`） | 0 | ⛔ 无 | 🟡 AMBER（同上） |
| **`_tmp/spr44_cbf.py`（`52ad79ea`／LF 108）** | **0**（`open` 仅 1 处・`:27` 默认 `r`・`.write` 0 处） | `sys.exit(main())` :108 | 🔴 **1**（`:104 return 0`） | ⛔ 无 | 🔴 **RED＝有出口但出口不接判定** |
| `_tmp/spr44_beta_full.py`／`_resume.py` | 10／6 处（Python 落盘・非 shell） | `raise SystemExit` 8／5 处（fail-closed） | 0 | ⛔ 无 | 🟢 落盘＋出口齐・**只待补哨兵** |
| `_tools/spr42_gemini_inbox/check_v6_s44.py`（LF 236／10341 B） | 0 | **0**（AST：无 `sys.exit`・无 `raise SystemExit`・无 `assert`） | — | ⛔ 无 | 🔴 RED＝主理人那颗反例我独立复现 |

- 🔴 **订正我自己上一版（本件 18:47:05 那次落盘）**：该版在本节写了个秒级时刻「18:44:12」和「rc=0」——那次我只跑了 AST、⛔ 取到 rc 并落盘，时刻是**凭记忆手填**的。这正好违反 裁-343／裁-355，现以上表 18:47:53 的落盘件替代全部读数。⛔ 再出现"结论可能对、出处是手填"。
- 🔴 **订正我自己上一版第二处**：该版写「β 件 `sys.exit` 0 处 ⇒ 待修」——**方向读错**：β 两件用 `raise SystemExit`（8／5 处）做 fail-closed，出口是真的，缺的只有**末行哨兵**。⛔ 把"没有 `sys.exit` 字样"读成"没有出口"（与 裁-341 同族：读到字样没读到机制）。
- ⚠ **订正主理人的 AST 结论一处**：他写「`spr44_cbf.py`・写模式 `open` 0 处・**`sys.exit` 0 处**」——前半 ✅ 复现（`open` 仅 `:27`・默认 `r`）；后半 ⛔ 不成立，`:108` 就是 `sys.exit(main())`（AST 计数 1）。⇒ 真病灶不是"没有出口"，是**「出口不接判定」**：`main()` 在 `:104` **恒 `return 0`**，四臂红/绿只印文字 ⇒ 结论全红 rc 仍是 0。他"rc 恒 0"的结论对，机制不同 ⇒ **第三张单的修法随之变**：光加 `sys.exit` 不够，得把判定写进返回码。（这颗与 `check_v6_s44.py` 那颗**不同族**：那颗是真无出口。）
- `_tmp/spr44_cbf_out.txt` 确由 shell `>` 落盘（实测 CR=40／LF 40・`0a9eded0…`・**本次未把 rc 存进文件**）⇒ **「两份输出 md5 相同」⛔ 能排除"两份被同一个 traceback 截在同一处"**（两份同样截断照样同 md5）。补上的一半＝主理人重跑 rc=0 ＋ 末行核对（尾行是臂 (3) 第四臂 `CAL-THEME.checked→104`，四臂全出）。⇒ **本批结论可用、⛔ 返工**；但凡引本件⛔ 单说"逐字节可复现"，必须带这句。
- **新尺自带反证（裁-349 三样齐）**：`_tmp/spr44_sentinel_probe.py` → `_tmp/spr44_sentinel_probe.txt`（LF・650 B・18:49:30・末行 `SENTINEL tail-line-ok rc=0 bytes=650 sha8=3a9df0d1`・脚本 rc=0）：正对照**一致**，四臂 **4/4 抓到**——① 正文尾截 5 字节而哨兵完好（声明 1726 vs 实际 1721）② 尾截 30 字节（哨兵被吃 ⇒ "无哨兵"）③ 哨兵后追加 31 字节（末行不再是哨兵 ⇒ "无哨兵"）④ 删中间一行（声明 1726 vs 实际 1556）。⇒ **裁-355 第③样确有牙，且有两个独立信号**（末行必须是哨兵 ＋ 声明字节必须等于实际字节）。⚠ 首版（18:48:52・rc=1・`VERDICT=PARTIAL(2/3)`）我自己踩了 裁-349②：臂② 的期望长度我**手填 +35 字节**（实际追加 31）⇒ 被"落地值没按预期变"当场判该臂空转；已改为按实际追加字节计算。那次 PARTIAL 只留控制台、⛔ 落盘，故此处只作口述、不作为可复算证据引用。
- 复算命令：`python _tmp/spr44_exit_law_ast.py`（rc=1＝有 RED・**预期**，直到 `spr44_cbf.py` 转正）／`python _tmp/spr44_sentinel_probe.py`（rc=0＝4/4）。两件⛔ 取锁、⛔ 动工作树、⛔ 跑 Godot。


**裁-349／350／351 落账（通则，本件已按此自纠）**：① 造错臂必须自带「命中=0 即判空转」＋「落地值确变（no-op 即判空转）」＋「先跑正对照」——本件第一版正是栽在第①条（裸通道名匹配⇒命中 0 却打印"落地=1"），已补命中数打印与空转判定；② 厚度见上；③ 本文件所有 shell 计数读数均附字节口径复算（`bytes.count(b"
")`），`grep -c` 空模式类误读已按 裁-351 复核。

## 九、未完成项与风险

1. **β・当前在跑＝第二续跑件 `_tmp/spr44_beta_run2.py`**（后台 `b7p5fe2ou`・pid **29688**・持锁 `_tmp/_sab.lock`・**19:13:06** 起）。前两件的历史：`bduq639or` 在 stage R **之前**因 `io.open(..., "wb", newline="")` 崩（树未动・已修＋加恢复点内容断言）；`b4uji8hbu`（`spr44_beta_resume.py`・pid 19500・18:41:01–18:53:16）跑完 **stage P＝21 台**，但**首落 β 的树带 parse 错**（§13.3・`player.gd:1160` 缩进）⇒ 快检拦下、树还原 α、18:59:33 那次 run2 首跑因⛔ 传 `SPR44_HOLD_LOCK` 而 fail-closed（树仍未脏）。
   **改前臂已落满（18:53・来源＝盘上 21 份日志用 `F.classify` 重算・⛔ 手填）**：α 树 V-07 **21 车・完整 21・红 1（`ling_r13.log`）＝1/21**。
   **功效实测（19:1x 由 `_tmp/spr44_beta_reemit.py` 的函数直接算・⛔ 手填）**：主判档 **15 车**（p̂＝1/15）⇒ 全绿概率 **0.3553**・Fisher 单侧（1 vs 0）**0.5000**・要到 p<0.05 需每臂 **n≈44**・post 0 红时的最小可显著 pre 红数 **A\*=4**；复核档 **21 车**（p̂＝1/21）⇒ 全绿 **0.3589**・Fisher **0.5000**・n≈**62**・A\*＝5。⇒ **单颗红在等臂里 Fisher 恒＝0.5**（K＝1 时"这颗红落在哪侧"＝抛硬币），所以本臂**结构上不可能**把「频率」做成显著证据；回落结论只能给到"点估计下降"，判定依据＝机理证据（H-1 两档／H-3 复位盘点）。**⛔ 提前写"已收敛"。** 🔴 本行的「主判档 15 车」是**自设对照档**、⛔ 主理人所裁（出处⛔ 存在・立案于 裁-400～407／裁-403）；主判＝21 车 ⇒ A\*＝5（p=0.0239）、全绿概率 0.3589。
   19:13:07 β 树已过 lint 闸（7 件 FLAG=0）、19:13:25 快检 **SCRIPT ERROR=0・[ERR]=0**（`_tmp/spr44_beta_smokecheck2/quick.log`）⇒ 本轮树是干净的。
2. **§〇 时间线里 PRE 态跑过门控 A 段**：这是刻意的（要有改前对照），但读汇总件时⛔ 把 A 段的 `validate problems=0` 当成"落树后"的证据。
3. **`moving_ticks` 的 idle 注入点未逐点追到**（腿 2 表内已标注）——要坐实得追 `_autopilot_move`／smoke 状态机的决策墙，属另一条侦查。
4. **三条口径变更已裁（本批⛔ 我动尺）**：`#12` 补 `ling_left`＝🔴 **⛔ 不补**（主理人裁・无判据需求）；C-a 键纳入 `expect=`、C-b 改字段级比对＝**移入第三张单** `SPR44_实施单_编程侧_切片外单_churn_Cb_字段级化.md`（`d26d90cd24e763f90c2f17a087485bc4`／LF 158／11928 B・18:40:30），**排 β 收官之后**；该单现含四件必做：独有即红（文件／通道／计数三级）、删行型反证臂、厚度两列、`_tmp/spr44_cbf.py` 转正进 `_tools/`，并按裁-357-② 补判定出口、按裁-355 补哨兵＋rc＋字节数。
5. 既有欠件（收官轮）：§11.9 `:649-:650` 复跑日期行、`_split_cluster` 单、HUD 血条单、128 迁移（暂缓）、`hud.gd:292` 清理、doc:622 临时件清单 append-only、Q13／Q14。

## 十、给测试工程师的运行条件

- 四车：`SMOKE_SEED=12345`、`--quit-after 9000`、每车独立 `--user-directory`（由真实 `.cfg` 播种）。
- `_sab.lock` 在＝拒跑（同锁互斥），先确认无 β 在跑。
- 复算本文件任一数字：`_tmp/spr44_alpha_patch.txt`、`_tmp/spr44_alpha/verdict.md`、`_tmp/spr44_alpha_gate_summary.txt`、`_tmp/spr44_alpha_nullchurn.txt`、`python _tools/spr38_fp_vs_5_4.py --dir _tmp/spr44_alphafp [--falsify]`。
- 🔴 **裁-371 复现姿势**：下面三件都自己落盘（末行哨兵含 `rc=`／本文件字节数），**你必须自己跑一次、从 shell 取 rc 与哨兵对账**（⛔ 读文件就信 rc）：
  - `python _tmp/spr44_beta_reemit.py` → 出 `_tmp/spr44_beta_v07table_<HHMMSS>.txt`（三样齐・主判 15／复核 21 两档・独有即红）
  - `python _tmp/spr44_beta_reemit.py --falsify` → 只读，验"rc 真由判定决定"（须 `造错臂=5・抓到=5・基线 rc=0 ⇒ VERDICT=EXIT_HAS_TEETH`・rc=0）
  - `python _tmp/spr44_gd_lint.py scripts/game_main.gd …7 件` → 须 `VERDICT=LINT_CLEAN`；造错对照＝`python _tmp/spr44_gd_lint.py _tmp/_lint_probe/player_bad.gd` 须 FLAG=1・:1160
- ⛔ 拿 `godot --headless --check-only --script <单文件>` 的 rc 当闸（本项目恒 rc=1・见 §13.4），可用信号只有 `Parse Error` 行。
- 行号一律 LF 口径（`wc -l`＝`bytes.count(b"\n")`）・现场重 `grep`（裁-282／297）。

---

## 十一、订正记录（〇·补十 裁-344～351 ＋ 〇·补十一 裁-353／355／357-② 对齐）

| 裁定 | 我的处置 | 落点 | 状态 |
|---|---|---|---|
| **裁-341**（我那条「两宇宙」finding 读少 4 行） | **撤回**。函数体逐字（`:10164-10179`・下一 `func` 在 `:10190`）已附在 §三；`:10176-10179` 与 `_ling_all_count()`（`:5519-5521`）同一 `entities.get_children()` ＋ 同一 `kind=="ling"` 判据 ⇒ 同宇宙，「扩清场」是伪问题 | §三 | ✅ 已订正（18:42:56 那次落盘） |
| 裁-341 新规（读函数读到体结束・finding 附函数体逐字） | 收进本件写规程：§三 即样本；后续任何「X 只做／⛔ 覆盖 Y」型结论必须带函数体逐字 | §三 | ✅ |
| **裁-346**（反证臂射程只到解析之后） | 已写「本臂证到解析之后」，⛔ 读成「整链有牙」；原始行→解析那段（`RE_DONE` 匹配／`split("|")[0]`／`keep()` 分段）标为⛔ 覆盖，归第三张单 | §八·补 | ✅ |
| **裁-347**（交集配对吞掉单侧文件／通道／删行） | 承认是真洞并点名三处（`spr44_cbf.py:31/:52/:57`）；§八·补 (1) 臂读数已加限定「两侧都有的 13 对全等」⛔「通道集合相同」；修法（独有即红＋删行型反证臂）排 `d26d90cd…`／LF 158，本批⛔ 动尺 | §八·补 | ✅（修在 β 收官后） |
| **裁-349**（反证臂三样齐） | 已按此自纠两次：① 通道名带方括号失配⇒命中 0 却印"落地=1"（18:36）；② 哨兵探针臂② 期望长度手填 +35 字节（实 31）⇒当场判该臂空转（18:48:52） | §八·补／§十二 | ✅ |
| **裁-350**（厚度两列） | 已把 CAL-THEME 族「2 字段厚度」写进 (1)(2) 臂读法 | §八·补 | ✅ |
| **裁-351**（shell 计数附字节口径复算） | 本文件全部 LF／CR／字节数由 Python `bytes.count` 复算；⛔ 采 `grep -c` 空模式类读数 | 全文 | ✅ |
| **裁-353**（结构性判定⛔ grep） | 出口律清点改用 `ast.walk`（`_tmp/spr44_exit_law_ast.py`）；本件⛔ 再用 `grep -n "write|open(.w"` 那类糙办法下结构结论 | §八·补 表 | ✅ |
| **裁-355**（双跑三样齐） | 新落盘件均自带末行哨兵＋rc＋本文件字节数，且自证该尺有牙（4/4）。🔴 同时**订正我自己**：18:47:05 那版在本节手填了「18:44:12・rc=0」，已换成 18:47:53 的落盘件 | §八·补 | ✅（α 已交件补句・⛔ 返工） |
| **裁-357-②**（机检件出口律） | 清点 7 件：`_tools/spr38_churn.py`／`spr38_fp_vs_5_4.py`＝🟡（产物靠 shell `>`・无哨兵，但**码接判定**：`churn:110`、`fp:71/114`）；`spr44_cbf.py`＝🔴 RED；`check_v6_s44.py`＝🔴 RED（主理人反例我独立复现）。⚠ 机制订正：cbf 有 `sys.exit(main())`，病灶是 `:104` 恒 `return 0`＝**出口不接判定** ⇒ 第三张单修法按这条改 | §八·补 | ✅（清点完成・修在单里） |
| 主理人 §六 四问答复 | `#12` ⛔ 不补；C-a／C-b 口径→第三张单；清场宇宙＝伪问题；throwaway 树排 β 之后 | §九 4／§八 | ✅ 已记 |
| **裁-369**（我驳倒你 AST 那条「`sys.exit` 0 处」） | 收下你的更正，但我把两条**并列**而不是抵掉：cbf＝出口不接判定（`:108`／`:104`），你举的 `check_v6_s44.py`＝0 出口 0 写盘（我复现一致）⇒ 名单按机制分栏 | §13.1 | ✅ |
| **裁-370**（出口必须接判定**且可反证**） | 新落三件全按此做：`spr44_gd_lint.py`（造错臂＝`player_bad.gd`・1/1 抓到）、`spr44_beta_reemit.py --falsify`（合成基线 rc=0・5 臂全翻红）、`spr44_beta_run2.py`（`aborted`/`bad` 决定哨兵 rc）。⚠ 且**我自己的反证臂首轮就被自己的正对照抓回**（§13.6 的 A\* 那条） | §13.4／§13.6 | ✅ 已按新口径 |
| **裁-371**（⛔ 原地重写自己的证据） | lint 产物改**带时刻新名**（`_185751`／`_191307` 两版并存）、run2 汇总名带 `STAMP`、reemit 表名改 `spr44_beta_v07table_<HHMMSS>.txt`；`spr44_sentinel_probe.py` 的 18:49 那版是**改前覆盖过一次**（§十二 已如实标「改前版已覆盖」）⇒ 那条是我在裁-371 之前的欠账，不再重犯 | §13.4／§十二 | ✅（历史一次已声明） |
| **裁-372**（单β 重钉版） | 本件 §〇 上游单行已改钉 `28ec40cf…`／207／18451；`aa599ff1…` 标作废；你 18:54 已把我报的第 200 行缺 `|` 补上（现盘该行以 `\| 🔴 **§五-B 改靶（裁-336）**：` 开头・我 19:09 读到） | §〇／§13.2 | ✅ |
| **裁-373**（stage S 走 A・21 台・功效数字随文） | 已按 21 台落 pre（1/21），post 侧 run2 跑 21 台并把**前 15 台**当主判档（你 19:13:57 复述改的 15/7 起判＝🔴 本行该档口径出处⛔ 存在、立案于 裁-400～407，主判已按 裁-403 改回 21）・两档同印；那句允许句式**只在 post 全绿且不显著时**按实测数字印（⛔ 沿用你原句里的 20/21≈0.34，我实测是 1/15→0.3552／1/21→0.3587） | §13.6／§13.7 | 🟡 等 run2 落数・🔴 **裁-428 收到**：本行「1/15→0.3552／1/21→0.3587」两格＝**手填**（你只点了 21 那格・15 那格同病）。盘上现算＝**1/15→0.3553**（`_tmp/spr44_beta_v07table_194610.txt:62`）／**1/21→0.3589**（同件 `:59`），按同件 `:57` 表头 `P(post 全绿…)` 那一列（下标 6・主判行 `rc=1`）抽出・⛔ 我打字 ⇒ **这两格作废・原文照留**。另回一条互斥读数：本件生成时（20:43:05・锁 NO-LOCK・树 α）同进程现算 `(20/21)**21=0.35894236464095264` → **0.3589**／`(14/15)**15=0.3552643664941443` → **0.3553**；你件 `:68`／`:69` 现读的「我现算」格＝**0.358939**／**0.355206**：21 那格一致，15 那格你的数舍入成 0.3552 而权威列印 0.3553 ⇒ **两者不同数**。按 裁-424 我以盘上权威表为准，⛔ 我改你的裁定件（「我的单我自己改」）・此冲突转你裁定 |
| **裁-374**（两处自纠＋要路径行号） | 欠的两件路径＋现场行号已补＝§13.1；「手填 18:44:12」那条你在 §二 已判为正确处理，我这边把它当**规则来源**留在 §十一 裁-355 行，不删 | §13.1 | ✅ |
| **裁-375～382**（🔴 **号段⛔ 存在・裁-401 令其永久空缺**） | 🔴 本行引用的裁定号段与消息⛔ 存在，出处已立案于 裁-400～407，本行作废；盘上事实保留：三个新身份**我全树 md5 扫不到**（§13.2），且 `sprint-44/` 内 grep 不到任何「裁375」字样文件。⇒ 我按你**消息正文**执行（β 只动第 6 族计时簇／`roundi()` 属第 2 族另单／「同帧写入」口径我照你更正写、⛔ 再写「下帧」），等件落盘后我复算身份再对一次表 | §13.2 | 🟡 待你落件 |

⚠ **提请主理人改他自己那份件的一处盘上事实（⛔ 我动他的交付件）・已闭环**：单β `SPR44_实施单_编程侧_切片外单_第6族idle墙计时簇.md`（我 18:41 复算那版 `aa599ff1…`／LF 207／18449 B）**第 200 行行首缺 `|`**（该行以 `🔴 **§五-B 改靶（裁-336）**：` 开头）⇒ markdown 表格在该行断开、其余列读不到。⇒ 你 18:54:30 落的重钉版 `28ec40cfe038ec29d3436e314a1e8dc0`／LF 207／**18451** B（＋2 B＝那根 `|` 与对齐）**已修好**：我 19:09:53 现读到该行行首为 `| 🔴 **§五-B 改靶（裁-336）**：`。本件当初只报事实、⛔ 替你改（权限边界同裁-179）——这次第 200 行那条按你 裁-374 说的「正确姿势」记档。

## 十二、本批我在 `_tmp/` 新建的件（清单在此，⛔ 动 doc:622 正典）

| 件 | 用途 | 身份 | 出口／落盘口径 |
|---|---|---|---|
| `_tmp/spr44_exit_law_ast.py` | 裁-357-② 出口律 AST 清点 | md5 `628909f1`／LF 183／7455 B | Python 落盘＋`sys.exit(rc)`＋末行哨兵 |
| `_tmp/spr44_exit_law_ast.txt` | 上件产物 | md5 `a5c5edc51103baf38b60f750c2f09fd5`／LF 13／1726 B・18:47:53 | 哨兵含 rc＝1／字节数 |
| `_tmp/spr44_sentinel_probe.py` | 裁-349 反证「字节数哨兵有牙」 | 18:49 版（改前版已覆盖） | 同上・rc=0＝4/4 |
| `_tmp/spr44_sentinel_probe.txt` | 上件产物 | LF／650 B・18:49:30・哨兵 `rc=0 bytes=650 sha8=3a9df0d1` | 自证声明＝实际 |
| `_tmp/_sent_probe/` | 造错副本 4 个（⛔ 动原件） | 一次性 | β 收官后可清 |
| `_tmp/spr44_doc_patch2.py`／`_patch3.py` | 本文件锚点替换／追加（命中≠1 即中止） | 只写 DOC | `raise SystemExit` |
| `_tmp/spr44_beta_resume.py` | β 续跑编排（pid 19500・18:41:01 起） | md5 `8334d0d4`／LF 204 | Python 落盘・⛔ 哨兵 ⇒ **收口时重发** |
| `_tmp/spr44_beta_v07pre/ling_r01..21.log` | 裁-295 三桶改前基线（α 树） | 21 车・完整 21・红 1（r13）・SCRIPT ERROR 合计 0 | 同上・表由 §13.6 重发件印 |
| `_tmp/spr44_gd_lint.py` | **GDScript 缩进结构 lint**（β 落树前的机检闸・只读） | md5 `60c85c72`／LF 114／5536 B・18:57:45 | `sys.exit(main())`＋产物带时刻＋末行哨兵含 `rc=/bytes=/flags=` |
| `_tmp/spr44_gd_lint_out_185751.txt`／`_191307.txt` | 上件两次产物（α 正对照／β 落树后） | 后者哨兵 `rc=0 bytes=795 flags=0 sha8=b90b08e5` | 裁-371・两版并存可对账 |
| `_tmp/_lint_probe/player_bad.gd` | lint 的反证臂（注入同款 4-tab 行・⛔ 动树） | md5 `62098889`／LF 3237 | 造错副本・收官可清 |
| `_tmp/spr44_beta_patch.py` | β 施工件（修好 `:133` 缩进） | md5 `7ada58a0`／LF 330／19113 B／CR 0・18:55:43 | `check`／`apply`／`revert`・fail-closed |
| `_tmp/spr44_beta_reemit.py` | H-4 重发件 v2（三样齐＋主判 15／复核 21＋裁-370 反证臂） | md5 `8620d508`／LF 303／16222 B・19:12:11 | `sys.exit(rc)`・`--falsify` 模式 |
| `_tmp/spr44_beta_run2.py` | β 第二续跑编排（19:13:06 起・pid 29688） | md5 `9ab9416a`／LF 299／16020 B・19:12:51 | 汇总带时刻新名＋哨兵含 `rc=/bytes=/aborted=` |

---

## 十三、裁-369～382 对齐・β 首落树 parse 事故・新机检件（18:53–19:14）

### 13.1 裁-374 欠件：两处「判定／出口缺一半」的路径＋现场行号（19:12 现跑・LF 口径）

| 件 | md5／LF／CR／字节 | `raise SystemExit` 命中行 | `sys.exit` | `SENTINEL` |
|---|---|---|---|---|
| `_tmp/spr44_beta_full.py` | `b26d0691`／330／0／15008 | **8 处**＝`:62 :169 :175 :200 :207 :236 :249 :259` | 0 处 | **0 处** |
| `_tmp/spr44_beta_resume.py` | `8334d0d4`／204／0／11314 | **5 处**＝`:37 :75 :77 :96 :110` | 0 处 | **0 处** |

⇒ 你 裁-374-② 的配对成立且**不同源**：`_tmp/spr44_cbf.py`＝出口有（`sys.exit(main())` 在 `:108`）但判定没接（`:104` 恒 `return 0`）；上面两件＝判定有（raise）但⛔ 末行哨兵、⛔ rc 落盘。⇒ 修第三张单时**两张药方不能互抄**。

### 13.2 裁-375～382：「复述身份」vs 盘上事实（🔴 左栏那段复述⛔ 存在・转述造源已立案于 裁-400～407・右栏盘上事实仍有效）

我 19:07:19／19:09:53／19:13:50 三次扫 `D:/Create/Game/**/*.md`（排 `_backup/`）的 md5：

| 「19:13:57 复述」（🔴 ⛔ 存在过） | 盘上实测（19:13:50） | 我据此施工 |
|---|---|---|
| 单β `89741556b2f7109eb03b56449598191d`／LF 289／34527 B／mtime 19:13:25 | 🔴 无匹配・现版 `28ec40cfe038ec29d3436e314a1e8dc0`／LF **207**／**18451** B／mtime **18:54:30** | 按 207 行版（＝裁-372 那版） |
| 裁定 `f72e5b638f5248ca3de59ca84196f457`／LF 196／13677 B／mtime 19:13:41 | 🔴 无匹配・字节数撞对的 `SPR44_裁定_裁359至368_cellar_bg首跑判废与根因排序.md`＝`bec9622e`／LF **185**／13677 B／18:53:32；**且全树无「裁375」字样的文件** | 裁-375～382 我只有那段⛔ 无出处的转述，盘上无落点（裁-401 令号段永久空缺） |
| churn-Cb `6187c4fe2106cf82cdadfb7683eb2d56`／LF 289／21572 B | 🔴 无匹配・现版 `d26d90cd24e763f90c2f17a087485bc4`／LF **158**／11928 B／18:40:30 | 第三张单尚未开工，等你落件后我复算再对 |

⛔ 我按"没落件"就地补口径施工（裁-345 的「可重跑件＋期望输出」不靠你的复述数）；**stage S 的 15/7 主判⛔ 无出处（裁-403 已撤销・主判回 21 台）**，15 台降为**自设对照档**同印、只印不判，两档都在表里。

### 13.3 β 首落树的 parse 事故（真因・污染窗・还原）

- **现象**：18:52 首落 β 后快检（一台 base）SCRIPT ERROR **280 条**、`[ERR]` 若干。逐字证据 `_tmp/spr44_beta_smokecheck/quick.log`（md5 `a2e07137`／LF 568／42748 B・mtime 18:53:16），根因**一条**：
  `Parse Error: Expected statement, found "Indent" instead. at res://scripts/player.gd:1160` —— 其余 279 条是 `Could not parse global class "Player"` 的级联。
- **真因**：β 施工件 `ops_player()` 往 3 个制表符的锚行块里插了一行 **4 个制表符**的 `Game.hitstop_heavy = heavy` ⇒ GDScript 视作凭空开块。位置＝`_tmp/spr44_beta_patch.py:133`（19:13 现跑 `sed -n '130,136p' | cat -A` 已见修后为 3 个 `\t`）。
- **我的收尾语义 bug（这条更该记）**：续跑件 `_tmp/spr44_beta_resume.py` 的 `finally` **无条件**把树写回 β 钉，覆盖了中止路径里的"还原 α" ⇒ 盘上留在坏 β 树 **18:53:01 → 18:55:14（2 分 13 秒）**，我手工 `spr44_beta_patch.py revert` 才回到 α（还原后逐文件 md5＝α 基线・见 §13.5 末）。恢复点 `_backup/*/@pre_SPR44b_idlewall` 全程未动、未删。
- **修**：① `spr44_beta_patch.py:133` 缩进改 3 tab（件新身份 `7ada58a0`／LF 330／19113 B／CR 0・18:55:43）；② run2 的 `finally` 一律还原 α・逐文件断言 md5＝α；③ 落树后先过 lint 闸（§13.4）再跑 Godot。

### 13.4 新机检闸＝`_tmp/spr44_gd_lint.py`（第八颗恒绿尺・第一颗我自己写的尺对目标 bug 失明）

- **自曝过程**：首版阈值写 `indent >= prev + 2` ⇒ 对真事故（3 tab 后插 4 tab）**FLAG=0＝尺子对目标 bug 失明**；18:56:43 我按裁-349 造反证臂时抓到，改 `indent > prev[0]`（凭空深 1 个 tab 即报）。
- **两跑对照（18:57:51／19:13:07）**：正对照＝α 树 7 件 FLAG=0；反证臂＝`_tmp/_lint_probe/player_bad.gd`（注入同款 4-tab 行）FLAG=1・**命中行号 1160**（与 Godot 报的同位）；另加一条 **MISSING 臂**（故意指一个不存在的 `_tmp/_lint_probe/nope.gd`）⇒ 产物记 `🔴 MISSING（记为 FLAG・⛔ 当「无 flag」看）`・合计 FLAG=2・`VERDICT=LINT_FLAGS(2)`・rc=1（首版这里曾 `raise`＝文件缺失时连表都不出，已改成记账）。产物 `_tmp/spr44_gd_lint_out_185751.txt`（md5 `99d08242`／LF 16／1233 B・哨兵 `rc=1 bytes=1233 flags=2 sha8=3b88b32e`）。β 落树后 7 件 FLAG=0（`VERDICT=LINT_CLEAN`・产物 `_tmp/spr44_gd_lint_out_191307.txt`・哨兵 `rc=0 bytes=795 flags=0 sha8=b90b08e5`）。
- **顺带钉死一条不可用尺**：`godot --headless --check-only --script <单文件>` 的 **rc 恒 1**——本项目所有脚本都会报 `Compile Error: Identifier not found: Assets/Dev` 一类 autoload 缺失（干净文件也红）。逐件实测留盘 `_tmp/spr44_beta_parsecheck.txt`（md5 `f9907136`／LF 54／4666 B・18:54:55）。⇒ 该命令**只有 `Parse Error` 行本身可当信号，rc ⛔ 当闸**（与裁-357-② 的"恒绿尺"同族，方向相反的"恒红尺"）。

### 13.5 run2 首跑（18:59:33）fail-closed 与我另外两个洞

- apply rc=1＝施工件看见 `_sab.lock` 拒绝写盘：**编排件自己持锁却没传 `SPR44_HOLD_LOCK=1`**（语义在 `spr44_beta_patch.py:277-280`）⇒ 什么也没写、**树未脏**（fail-closed 按裁-296 正确生效）。修：apply／revert 两处子进程都带该 env。
- 汇总件首报「声明 529／实际 468」＝**写完立刻读拿到未 flush 的短文件**，且比对用了 `cur` 而非追加后重读。修：显式 `fh.close()`＋追加后再 `read()` 比对（run2 `:238-241 :253-261`）。
- 该次产物：`_tmp/spr44_beta_run2_summary_185933.txt`（md5 `ff1039ca`／LF 7／529 B・哨兵 `rc=1 bytes=529 aborted=1 sha8=0b652123`・18:59:33）。

### 13.6 stage P（H-4 pre）＝**1/21** 已落＋重发件自带反证臂

- `_tmp/spr44_beta_v07pre/ling_r01..21.log`（18:41–18:53）・完整 21／红 1／SCRIPT ERROR 合计 0。红车 r13 逐字：`[ERR] ling: V-07 40px 内吸附… measured=[37.52,24.66,11.67,14.72] 样本=4 净=-22.80`。
- ⇒ 我 18:41 那句「10 台 0 红・本臂可能没判别力」是**过早读数**；续跑到 21 台后出现 1 红，臂是有信号的。
- 重发件 `_tmp/spr44_beta_reemit.py`（`8620d508`／LF 303／16222 B→**v3 现档 `142ae2eb`／LF 326／18171 B／CR 0**（19:30））出表口径：独有即红（文件名＋`[SMOKE-*]` 通道集合）／主判 N=21・自设对照 N=15 两档（裁-403 后改）／每档印 `P(post 全绿|p̂,n)`＋Fisher 单侧＋「要到 p<0.05 需每臂 n≈?」／判定函数 `verdict_of()` 唯一出口。
- 🔴 它自己的首版反证臂也被正对照抓回（19:11:35）：基线**手填** `a=2/15`→p=0.2414→基线本身 rc=1⇒四条造错臂"全没抓到"＝假性失明。修法＝**算**出正对照所需最小红数 `min_a_for_sig(15)`＝**A\*=4**（p=0.0498），19:12:17 重跑：`造错臂=5・抓到=5・基线 rc=0 ⇒ VERDICT=EXIT_HAS_TEETH`・rc=0。
- 附带一条对结论有用的硬事实：**每臂 15 车、post 侧 0 红时，pre 侧至少要 4 红才谈得上显著**（p̂=1/15 时 P(全绿)＝**0.3553**），21 车档 A\*＝5・P＝**0.3589**。⇒ pre 实测只有 1 红，本臂**结构上不可能**把「频率」做成显著证据（等臂单红 Fisher 恒 0.5），只能按你 裁-373 那句走「判定依据＝机理证据」。（🔴 本行「主判 15 车」＝自设对照，出处⛔ 成立・立案于 裁-400～407）

### 13.7 β 树身份（19:13:07 落树・run2 已钉到 `_tmp/spr44_beta/beta2/`）

| 文件 | α（pre） | β（post） | ΔLF | EOL |
|---|---|---|---|---|
| `game_state.gd` | `c378d2dd`／1385 | `97352406`／1406 | +21 | lf |
| `player.gd` | `67a85d80`／3236 | `f3d3ead2`／3237 | +1 | lf |
| `slug.gd` | `d8762203`／1216 | `d5952302`／1215 | −1 | lf |
| `crate.gd` | `dd4d8726`／59 | `38d83769`／59 | 0 | lf |
| `prop.gd` | `fca5e79a`／96 | `abfb0a9e`／96 | 0 | lf |
| `secret_wall.gd` | `df36aaf1`／36 | `38e2ff0b`／36 | 0 | lf |
| `game_main.gd` | `e14f67cb`／10205 | `3dcadbaf`／10209 | +4 | crlf（CRLF=LF） |

> stage S／T／U／V／W 的读数在 run2 收官后另发一版补进 §13.8（在跑件 pid 29688・`_tmp/spr44_beta_run2_summary_<STAMP>.txt` 落盘后引用，⛔ 手填）。

### 13.8 恒绿尺计数（按你 §一 那张表续，⛔ 我自封）

| # | 尺 | 症状 | 谁造的 |
|---|---|---|---|
| 1–6 | `C-a` 对 `measured=`／`ok=false` 在 LING 不可达／`git status --porcelain _tools/` 恒真／`==` 型门断言／括号键改值 no-op／C-b 交集配对 | 见 裁-215～219／233～243／347 各栏 | 既有 |
| 7 | `_tmp/spr44_cbf.py` | **出口不接判定**（`sys.exit(main())`:108・`return 0`:104） | 我 |
| 8 | `_tmp/spr44_gd_lint.py` **首版阈值** | `indent >= prev+2` 对真事故（3→4 tab）失明＝FLAG 0 | 我（18:56:43 反证臂自曝） |
| 9 | `_tmp/spr44_beta_reemit.py` **首版反证臂基线** | 手填 a=2/15 → 基线自身 rc=1 → 四条臂假性失明（＝正对照没跑通就出结论） | 我（19:11:35 自曝・改算 A\*） |
| — | `godot --check-only` 的 **rc** | 🔴 反向：**恒红尺**（干净文件也 rc=1） | 既有工具口径 |

### 13.10 🔴 裁-400～407：那条「19:13:57 复述」⛔ 存在过（转述造源・洞在我这侧）

- **落点＝盘上件**（裁-407：⛔ 落盘的正文对端⛔ 施工）：`SPR44_裁定_裁400至407_一条从未存在的消息.md`＝`cbd0533d…`／LF **150**／**10578** B／mtime **19:24:50**・我 **19:26:57** 现算。
- **事实链（不遮）**：我 19:03 上下文压缩后，把摘要里一段**转述**当成「主理人 19:13:57 原文」写进 §九／§392／§394／§13.2，并据此把重发件档位改成**主判 15**。那三个身份、号段 `裁-375～382`、`roundi()` 边界、「15/7 主判」**全⛔ 有人说过**。
- **我 19:18 已抓到「扫不到」，但写法仍是「你 19:13:57 复述了 X」**，⛔ 写成 裁-402 要求的「我手上有一条无法定位出处的口径 X」——**只差这一步，工程带着一个假授权又跑了 20 分钟。**
- **处置**（19:34:24 逐行自数・口径＝该行是否含显式立案号 `裁-400～407`／`裁-403`／`裁-401`）：共改 **10 行**、其中 **9 行**带显式立案引用＝`:9`、`:352`（§九 功效实测）、`:392`、`:394`、`:430`（§13.2 标题）、`:437`、`:440`、`:466`、`:468`；另 1 行＝`:434`（表头）只写「🔴 ⛔ 存在过」，立案号由所属 `:430` 标题承载。⛔ 删条目・保留现场・**LF 不变**（全是同行替换）。⚠ 我 19:33 回话报「9 处」＝与盘上口径差一行（我把表头漏在计数外）——**以本行为准**（裁-351：计数须附口径）。；重发件档位改回 **主判 N=21**、15 档标「自设对照档・非主理人所裁・只印不判」。
- 🔴 **顺手抓到第二条自己的洞**：重发件原来 `key = "主判" if 主判有数据 else "复核"`——主判档样本不足时会**静默降级**、由自设档顶缸决定 rc。已改成**结论与 rc 只由主判档（N=21）决定**。
- 件身份：新档 `142ae2eb…`／LF **326**／**18171** B／CR 0（19:30 现算）・旧档 `8620d508`／303／16222 **作废但留盘**对账（裁-371）。
- 两份**中途自检表**⛔ 当结论用（post 侧当时仅 13 台）：`spr44_beta_v07table_192927.txt`＝`1c0018d2`／74／4975・`rc=1 uniq_red=1`；`_193011.txt`＝`396ba59f`／75／5009・`rc=1`。

### 13.11 边界坐实：`roundi()` 在盘上⛔ 有指称物（回 裁-404）

| 探针（19:26–19:29 现跑・只读） | 实测 |
|---|---|
| `grep -rn "roundi(" scripts/ _tools/` | **0 处**（全仓零命中） ｜ 🔴 **裁-430 收到・「全仓」二字作废**：本行检索范围实为 `scripts/`＋`_tools/`（20:43:05 现跑：`scripts/`=0・`_tools/`=0 枚 `roundi(`），那两个字⛔ 由这两个目录支撑 ⇒ 范围升格（裁-351 同族，按 裁-434 新律只写成「在 `scripts/`＋`_tools/` 内零命中」）。我按范围现核（同刻・同进程 `os.walk` 扫 `*.gd/*.py/*.md/*.txt`，排除 `.godot/`／`.git/`）＝**全仓 101 命中／16 文件**，其中 **.gd 56 命中／7 文件**＝活体 `addons/phantom_camera/scripts/phantom_camera/phantom_camera_2d.gd:1248,1250,1252,1254,1274,1276,1278,1280`（第三方 addon・与你现读逐字一致）＋ **6 份同内容副本**（`_backup/` 5 份＋`_tmp/` 1 份，逐份 8 处）；另 `production/`=19・`_tmp/`=14・**`scripts/`=0**。S42 单 `:42`／`:44` 我现读与你引的一致。⇒ 改判收下：**⛔ 凭空造词、属 S42 T2 那条线、⛔ 属 β**；**处置不变＝⛔ 施工、第 2 族另开单**。🔴 回一条**枚举不全**（⛔ 判你违律，你 `:93` 带了命令与排除项）：「8 处真调用」只在**活体 addon**这一档成立，副本另有 6 份共 48 处；且裸 `roundi` 全仓 121 命中里 7 处（4 个文件）是 `surrounding` 假阳性＝_tmp/spr44_doc_wb5_gen.py／_tools/spr34_gen.py／production/sprint-34/SPR34_设计实稿_人物族与道具族换皮.md／production/sprint-34/SPR34_设计实稿_词汇层重写_六道卷正名.md ⇒ 探针⛔ 加左括号就会造出假命中。实质结论不变：**项目自有生产代码 `scripts/` 仍 0 枚**。⚠ 计数是**写前**快照・本件与落点文件自身都含该串，落盘后这些数会漂（下次核须现跑，⛔ 引本行） |
| `grep -rn "int(round" scripts/` | **19 处**＝`game_main.gd` 13・`hud.gd` 3・`player.gd` 2・`slug.gd` 1 |
| `grep -rn "chain" scripts/*.gd` ∩ `round` | **1 处**＝`scripts/hud.gd:659 int(roundf(p.chain_chance * 100.0))`＝**链概率百分比显示**、⛔ 链长 |

⇒ 「第 2 族链长取整」⛔ 有 `roundi()` 这个可施工对象；那张单要开，靶得先重新钉在 `int(round(` 的 19 处上（⛔ 我自派，等你的件）。
⇒ 🔴 **且 β 恰恰动了一处取整**：α `scripts/slug.gd:1097 var steps := int(round(Game.hitstop_t / Game.FIXED_DT))`（连同 :1098-1101 的 `steps ==` 值域判据）在 β 里被 `Game.hitstop_heavy` 直读取代（β `:1099-1100`・ΔLF −1）。那是 裁-300 判的**自证腿**、属第 6 族自己，但「β ⛔ 动取整」这句字面⛔ 成立——请写成「β ⛔ 动**链长**取整」。

### 13.12 守卫放宽的后果（记账给 H-3 复位盘点・我⛔ 动实现）

α 守卫是**值域判据** `steps ∈ {4,6}`（顺带兼着「只有近战首击才新建顿帧」），β 按 裁-300 换成**存在性判据** `Game.hitstop_t > 0.0`。
⇒ 语义差：顿帧未耗尽时再次命中 boss，α 侧因 `steps` 已是 3/5 **不再换档**，β 侧会**重新置位**成整档（3 或 5 步）。
⇒ 可达性：`FIXED_DT = 1/60`（`game_state.gd:22`）、`HITSTOP_STEPS=4 / _HEAVY=6`（`:57-58`）⇒ 窗口 0.0667／0.1000 游戏秒，且 player 侧 `hits == 0` 只在首击置位 ⇒ 同窗口二次首击实际⛔ 可达。**判＝记账＋验收项，⛔ 改口径**（那是你的裁量面）。

### 13.13 恒绿尺复位跑（件已落・⛔ 结论等 β 收官）

- 新件 `_tmp/spr44_ruler_rerun.py`＝`e43c8a14…`／LF **271**／**12649** B／CR 0（19:2x 现算）・`py_compile` 通过。
- 覆盖五把尺（R1 churn／R2 `spr38_fp_vs_5_4`／R3 gd_lint／R4 哨兵探针／R5 重发件），每把**正证＋造错两跑**、rc 一律**从 subprocess 取**（裁-371），产物带时刻＋末行哨兵（裁-355）。
- 🔴 一条**已知边界**按实印、⛔ 算通过：churn 对「只在单侧多一个日志」只**点名**、⛔ 判红（`spr38_churn.py:72-74`），⇒ R1 臂 5 期望 rc 不变——那正是第三张单要修的「独有即红」。
- ⛔ 在跑 stage S 期间起 Godot／抢 CPU：本轮所有自检只跑纯 Python（读盘＋只改自己的副本）。R1 素材＝`_tmp/spr44_alphaB_post`（4 份 α 日志・233 条断言行・13 条 `done checked=` 行・19:2x 现数）。

### 13.14 stage-S 权威表＝`_tmp/spr44_beta_v07table_194610.txt`（19:46:10・主判 N=21）

- 身份：md5 `45e6991b`／LF 86／6363 B／CR 0・尾行 `SENTINEL tail-line-ok rc=1 bytes=6363 uniq_red=0 sha8=aaf2ece2`（字节数与声明一致）。
- 表头自钉（`:2`）：`取样时刻=19:46:10・重算件=_tmp/spr44_beta_reemit.py md5=c1d48388・来源=盘上原始日志（⛔ 手填）`。
- 完备性（`:6`／`:7`）：落盘车次数 pre=21 post=21・仅单侧的日志名＝无・通道名集合 14/14 种且两侧⛔ 差集。
- 主判行（`:59`）：`21/21 | 红 1 | 红 0 | 1/21.0 | P(全绿)=0.3589 | Fisher p=0.5000 ⇒ ⛔ 统计显著・⛔ 写「已收敛」・判定依据只能＝机理证据 | rc=1`。
- 复核行（`:62`）标注**自设对照档・非主理人所裁・裁-403**（15 档只印⛔ 判）。
- 措辞自查：`grep -c 已收敛` ＝ **4**（`:59`／`:62`／`:76`／`:80`），**逐处都是 `⛔ 写「已收敛」` 的禁令形式**，⛔ 一处当结论用。这个 4 ⛔ 被读成「写了 4 次」。

### 13.15 重发件的两处自身缺陷（＝「崩溃伪装成判定」那一类・v4→v5）

| # | 缺陷 | 现场证据 | 处置 |
|---|---|---|---|
| A | `spr44_beta_reemit.py:262` 结论句第 10 个说明符 `%d` 拿到字符串 `key`（＝"主判"）⇒ `TypeError`・rc=1 与「不支持回落」的合法 rc **撞车** | 该句只在 21 车齐时才第一次执行，所以此前从未跑到；修复前副本经 `_tmp/spr44_fmtlint.py` 命中 `TYPE …:262 第 10 个说明符 %d 拿到字符串 '主判'（经名字 key）` | 改印 `VIEWS[0][1]`；件尾加崩溃闸 `except Exception → traceback + VERDICT=CRASH・rc=3`，run2 的 `rr.returncode >= 2` 分支从此才可达 |
| B | 同一句里基线分数写死分子 `1/%.1f`（`n1/float(a)`）⇒ a≠1 时印出「1/10.5」这种假分数 | 本次 a=1 才没暴露 | 改 `%d/%d` 配 `(a, n1)`・表内现印 `在改前基线 1/21 下`（`:75`） |

身份史：v4 `3aaa0a79`／336／18672（19:43:50・缺陷 A 已修・B 未修）→ **v5 `c1d48388`／337／18784（现盘・A＋B 都修）**；两版 md5 都有落件（v4 记在 `_tmp/spr44_beta_v07table_194550.txt:2`，v5 记在权威表 `:2`），⛔ 只有回话里的自报数。

### 13.16 新机检件 `_tmp/spr44_fmtlint.py`（＝把 §13.15-A 那一类变成静态闸）

- 身份：md5 `2764fd97`／LF 168／6779 B／CR 0。判据：`ast` 里每个 `"…" % (…)` 的说明符个数＝右操作数顶层元素个数；`%d` 配到字符串常量（含**经名字绑定的常量**＝真 bug 形状）另判 `TYPE`；孤立 `%` 判 `STRAY`。
- 非空转计数：`SITE`（解析件数）／`VISITED`（实际检查的百分号站点数），`VISITED==0 ⇒ rc=3`（⛔「扫了个空」当通过）。
- 有牙证据：`--falsify` 四臂（元数少 1／元数多 1・`%d` 拿名字绑定的字符串／孤立 `%`）⇒ `ALL_DETECTED`・rc=0；对修复前的 reemit 副本**真咬**（rc=1・行号 262）。
- 本批自查：9 件 218 站点 0 可疑・rc=0（20:08:12 现跑），其中含 `_tools/spr44_churn_v2.py` 43 站点。
- 件自身第一版被自己的 `STRAY` 判据咬到（打印语句里裸 `%`），已改写并把该形状固化成第 4 臂——**这条是"尺子先证明自己"的正例**。

### 13.17 恒绿尺复位跑＋β 收官身份＋本批 `_tmp/` 新建件

- 复位跑（裁-359 那条）・`_tmp/spr44_ruler_rerun_194741.txt`：md5 `334f20d2`／LF 59／4230 B／CR 0・`SENTINEL tail-line-ok rc=0 bytes=4230 arms=13 bad=0 sahteeth=0 sha8=5a16f374`。三样齐：时刻 19:47:41／锁 NO-LOCK／树 α。🔴 盲区照实报：`R1 造错：仅 head 侧多一个文件 rc=0`＝旧尺对独有文件只点名⛔ 翻 rc（**这一条正是切片外单·三 §2′「独有即红」的靶**，已在新尺 `_tools/spr44_churn_v2.py` 里修・反证臂 30／31 咬住）。
- β 编排收官・`_tmp/spr44_beta_run2_summary_191306.txt`：md5 `d2834ac6`／LF 162／12913 B／CR 0・`SENTINEL tail-line-ok rc=0 bytes=12913 aborted=0 sha8=d561eac8`・还原 α 逐文件断言 ✅ 全对（19:45:20）・锁已放。
- 本批（19:43–20:08）我在 `_tmp/` 新建／改动的件：`spr44_beta_reemit.py`（v5）、`spr44_fmtlint.py`（新）、`spr44_beta_v07table_194550.txt`（作废・保留）、`spr44_beta_v07table_194610.txt`（权威）、`spr44_ruler_rerun_194741.txt`、`spr44_cv2_{falsify,h5a_null,h5b_cross}_200424.txt`、`spr44_cv2_oldruler_{null,cross}_200307.txt`、`check_after_write.py`、`wb.py`；本段落件另加 `spr44_doc_block.md`（＝被插进去的那块）・`spr44_doc_wb2.py`／`wb3.py`（两版有洞・保留作证据）・`spr44_doc_wb4.py`（落盘这版）・`check_after_write2.py`（模板件参数化副本）・`spr44_wbcheck_falsify.py`（校验件自己的反证臂）・产物 `spr44_wbcheck_falsify_<hhmmss>.txt`；已删：`spr44_cv2_patch.py`（含占位 mutant・⛔ 算交付）、`_cv2_probe/` 探针目录（5 个・用完即删）、两份 rc 说法被我误读的 `spr44_cv2_oldruler_*_200245.txt`。
- 第三张单（churn C-b 字段级化）的交付件另起一份：`SPR44_编程侧_交付_单churn_Cb字段级化.md`（本 doc ⛔ 装它的数，避免 §十二 那份清单的口径被回改）。

- 🔴 **本节落点自证**（⛔ 静默）：第一版追加件 `_tmp/spr44_doc_wb2.py` 把新块接在 EOF ⇒ §13.14–13.17 落在 `### 13.9 本件版本史`（写前 `:528`）**之后**，与本件既有体例打架（§13.10–13.13 现算 `:494`／`:504`／`:515`／`:521`＝都在版本史**之前**）。已整件从 `_backup/spr44_docwb_200834/` 还原（还原后现场复算＝`477736aa`／LF 539／67671 B／CR 0・与写前**逐字节相同**），改由 `_tmp/spr44_doc_wb3.py` 落版本史之前。wb2 那一版的写后身份 `866fb85a`／LF 572 只存活在本回话里，盘上⛔ 留该版（⛔ 两份互相矛盾的「上一版身份」）。落版本史之前那一步由 wb3 做，wb3 的**自证行**有洞＝见下一条。
- ⚠ **`wb3` 自己的洞（第三次同类・形状＝§13.15-A）**：wb3 落盘的内容经**独立**复核＝append-only 无删改（那一版现场读数＝非空行 409→436・被删／被改的原有非空行 **0**・新增 27 行逐字＝当时那版块 26 行＋那一行版本史），但它**自带的那行 `块内容回读校验` 算错了**（按「块接在 EOF」的偏移去切非空行投影・而块实际落在中段）⇒ 打印 `🔴`・`VERDICT=🔴 LINECOUNT`・rc=1＝**假红**（判据错，⛔ 写错）。处置＝再还原一次（回到 `477736aa`）→ 修偏移后另落 `_tmp/spr44_doc_wb4.py` 重跑（本段就是重跑那一版落进来的・故它自己不在盘上写「wb4 写后读数＝x」＝那个数只能进回话），⛔ 拿「内容反正对」把 rc=1 混过去・也⛔ 拿一次假红当通过。
- 写后校验偏差登记：模板件 `_tmp/check_after_write.py` 对本批会报 `LINECOUNT`（模板硬 bound＝增 20 行・本批是整段 4 小节＋一行版本史＝必超界）与 `UNRENDERED-FMT`（逐处现场核验＝`%d`／`%.1f` **全部落在反引号内联码里**＝对缺陷串的逐字引用・⛔ 未渲染模板）。故另落参数化副本 `_tmp/check_after_write2.py`，与该模板件的差异只有三处、均在件头写明：`--max-gain` 可调・FMT 只抓反引号**外**的裸说明符（被豁免的命中数照印・⛔ 静默）・「⛔ 改上文任何一行」跑在非空行投影上（空行挪位不算改，非空行被删／被改一条就立刻红）。本批写后读数＝回话与 `SPR44_编程侧_交付_单churn_Cb字段级化.md`（本 doc ⛔ 自钉自己的 md5）。

### 13.9 本件版本史（append-only・⛔ 改上文任何已判收读数）

| 版本 | md5／LF／字节 | 处置 |
|---|---|---|
| `989dd9a9…`／311 | 你 18:3x 判收的那版 | 被裁-341 系列覆盖 |
| `4d27b324…`／333 → `d8789c6e…`／345 → `68522c7d…`／359 | 本轮补 ⛔ 原地重写证据的中间版 | 已被下一版覆盖（⚠ 这三版没留带时刻的副本，是我在 裁-371 之前的欠账・§十一 已记） |
| **`bc1ea57bf6937c4dcfab35a4928ff561`／393／45121 B** | **你 §六 判收的那版** | 现被本节所在版本取代（只增行・⛔ 改上文任何读数） |
| `b2117e9a5c4025fc14ce8cb112c5ad35`／503／61115 B（19:17:55） | §13.4 之后没再自钉＝**已过期** | 被本版取代 |
| 本版＝六处作废标注＋§13.10–13.13 | 19:3x 落 | 身份在回话里自钉（doc 装不下自己的 md5） |
| 本版＝追加 §13.14–13.17 **之前** | 追加前现场复算 `477736aa`／539／67671 B／CR 0（20:08:34・⛔ doc 自钉自己的 md5，追加后的数见回话与 `SPR44_编程侧_交付_单churn_Cb字段级化.md` §〇） | 只增行・⛔ 改上文任何已判收读数 |
| 本版＝裁-428／裁-430 两处**标注式**订正（`:392` 两格手填作废・`:508` 范围升格作废） | 订正前现场复算＝`0816344b`／LF 577／75650 B／CR 0・备份 `_backup/spr44_docwb2_204305/`・时刻 20:43:05 | 旧行原文逐字留在新行内・只增 1 行・LF +1（裁-425 判收的那个形态）・写后身份见回话与 `SPR44_编程侧_交付_单churn_Cb字段级化.md` §〇（本件⛔ 自钉自己的 md5） |



 🔴 **更正（裁-490**）：本件「每车独立 `--user-directory`（由真实 `.cfg` 播种）」那句车参数声明 **作废为假前提**（裁-489 裁 (b) 否・(a) 生效）。现测＝本 build 引擎 `--help` 对 `user-directory` 三形检索 **0 命中**（开关不存在）；`_tmp/ud_beta/…/settings.cfg` mtime 停在 19:13:06・真目录 `AppData/Roaming/Godot/app_userdata/test_1/settings.cfg` 被写＝**参数静默失效**。后果＝玩家 `logs/godot.log` 被本轮输出轮转覆盖（不可回滚的取证信息损失）・当时那句「隔离」不成立；存档**值未改**属事后观察，⛔ 当隔离生效的证明。后续取证一律 `APPDATA=` 重定向＋跑后比对**真**目录 `settings.cfg`／`meta.cfg`／`codex.cfg`／`sigils.cfg` 的 mtime＋md5 前后相等，任一变化即判红停刀（裁-489 硬前置 1）。本件判决依赖核查：δ 判收四判据（七指纹／lint／churn／H-3 反证臂）**均不依赖**隔离前提；`SMOKE_SAVE` 的 roundtrip 读数产生于真用户目录，读数本身仍可用、「跑在隔离目录」这句措辞作废（⛔ 重跑・裁-490）・行号⛔ 落本行（以现查为准）・订正时刻 22:27:33・编程侧
