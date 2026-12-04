# SPR43 · 编程侧 · 正名「悬铃」回执（§7 格式 A—F ＋ 欠的两件：D 上屏串、L1＋L2 两车）

- 回执人：编程侧（会话 `c0397fa0`）。取数时间：2026-12-04 **21:44—21:56 现读现跑**（钟由 `date +%H:%M:%S` 与 `stat` mtime 同批回账，⛔ 凭手感写）。
- 单与尺：`SPR43_实施单_编程侧_正名墨笠与文案断言连带.md` §1／§3／§5／**§7 报告格式** ＋ `SPR43_验证口径.md`（现读 md5 `b5e500d7fbcc68aad058f3eefbfb70e5`／191 行）V-A1′／A2／A3／A4／A5／A6、V-E ⑥⑦⑧、V-F。
- **A1′—A6 与 E1 三指纹我⛔ 重跑**，依令引用正本 `SPR43_主理人核验_悬铃正名我自跑与三指纹.md`（§一 md5 表、§二 逐条判定、§三 三指纹原样行、§六-3 明示「它⛔ 需要重跑一遍给我看」）。本文只补那件 §四 明列我欠的 **D** 与 **L1＋L2**，外加 §7 其余栏位的自有证据。

---

## 结论在前

1. **三条改名逐字落定**，改后树四支 md5 与你 §一 钉值**逐字全等**（见 A）。
2. 🔴 **D 项有一处结构性发现，改变"三路径"这句话的形状**：`relics` **不在** `Data.FLAVOR_BROADCAST_KINDS` 里（现读该常量只有 `themes`／`bosses`／`shrine`），所以本批改的手记 value **根本不走 `game_state.gd` 的 toast 前缀路径**——它只从**图鉴那一行**上屏。三路径里只有两条能看见本批串，第三条（手记前缀）我用**在册广播件**演示了格式并标明⛔ 本批串。
3. 🔴 **L1＋L2 两车对比量不到本单改动**：同树（改前）空载两车的掩码单边签名类差是 **14 类**、跨树是 **11—12 类**——**跨树落在同树抖动包络之内**。4 份日志里 `游灯`／`悬铃`／`双游灯`／`双悬铃` 命中数**全为 0**，`turret`／`drone` 也 0 命中 ⇒ **日志层结构上看不见显示名**。唯一能由改动解释的单边类是 `[SMOKE-S43-BELL]`（改后 +1 类，正是 §3 新增断言本身）。
   ⇒ 证明"改名生效"的是 **D 项现读 ＋ 探针 A2 逐字锁**；L1＋L2 只能证**无回归**。**⛔ 把本轮 L2 写成"行为等价已证"**（按在册裁定：`MASK-EQUAL` 只等于"日志形状一致"，本轮连这个都不成立——它是 `MASK-DIVERGE`，且同树亦然）。
4. **门控无红**：四车 `validate problems=0`、`[ERR]`=0、`ok=false`=0、rc=0；`[SMOKE-S43-BELL] done checked=7 declared=7 failed=0 old_name_hits=0 self_consistent=true` 两车逐字全等。
5. **本车完、CPU 空**（见 §末「空载」栏）。

---

## A. 三条改名（逐条 before/after ＋ 改前/改后 md5）

改后现读（`git diff -U0` 原样，仓库根）：

```
-	{"id": "drone", "name": "双游灯", "desc": "再召唤一座游灯", "icon": "relic_drone"},
+	{"id": "drone", "name": "双悬铃", "desc": "再悬一枚残响之铃", "icon": "relic_drone"},
-	{"id": "turret", "name": "游灯升级", "desc": "解锁 / 升级游灯 Mk", "icon": "drone", "max": 4, "tag": "surv"},
+	{"id": "turret", "name": "悬铃调音", "desc": "解锁 / 升级悬铃 Mk", "icon": "drone", "max": 4, "tag": "surv"},
-	"relics/drone": "双游灯。多一盏照着。",
+	"relics/drone": "双悬铃。多一枚跟着。",
```

| # | 单 §1 建议改后（逐字比对基准） | 我落的 | 落点（该文件 md5 下 `:N`） | 判 |
|---|---|---|---|---|
| 1-1 | `"name": "双悬铃", "desc": "再悬一枚残响之铃"` | 同上 | `scripts/relics.gd:17`（md5 `213bc5f4da86a28a6e89d0acdd559924`／102 行） | ✅ 逐字符等 |
| 1-2 | `"name": "悬铃调音", "desc": "解锁 / 升级悬铃 Mk"` | 同上 | `scripts/upgrades.gd:11`（md5 `6360f9163af1233df963192b79a0e99c`／222 行） | ✅ **动词"升级"未被换成"强化"** |
| 1-3 | `"双悬铃。多一枚跟着。"` | 同上 | `scripts/data.gd:692`（md5 `ac37e52d63f43848c17d608d398fc8f0`／835 行） | ✅ 量词一盏→**一枚** |

**`id`／`icon` 四键（`drone`／`relic_drone`／`turret`／`drone`）与 `max: 4` 原样未动**——diff 里 `id`／`icon`／`max`／`tag` 全部在上下文行，非增删行，已随上表可见；探针第 7 例另证（见 C）。

逐文件 md5（改前＝`git show HEAD:scripts/X.gd`，HEAD=`04376fa`；改后＝工作区现树）：

| 文件 | 改前 md5（=HEAD） | 改后 md5 | = 你 §一 钉值 |
|---|---|---|---|
| `scripts/data.gd` | `892dfe33a852a0699be563ef9f759c88` | `ac37e52d63f43848c17d608d398fc8f0` | ✅ |
| `scripts/game_main.gd` | `d9322dae86d164ec2bfee2516e03eb7b` | `320dd672acb7ed5d74a4349ad6f92114` | ✅ |
| `scripts/relics.gd` | `dbaad21fc75b3e560a94e343fd2a6371` | `213bc5f4da86a28a6e89d0acdd559924` | ✅ |
| `scripts/upgrades.gd` | `e6d7cc27d5877de1ab9e323f2d7a5022` | `6360f9163af1233df963192b79a0e99c` | ✅ |

`git diff --stat HEAD -- scripts/` 现读：`4 files changed, 54 insertions(+), 3 deletions(-)`（51 行＝探针块，3 改＝三条文案，删 3＝三条旧文案）。

---

## B. 游灯残留

```
$ grep -rn "游灯" scripts/
（无输出）
hits=0
```

- 现树 `scripts/` 命中 **0**；`resources/` 与 `scene/` 的**全库**命中 0 由你 §二「A1′ 旧名清零」行覆盖（`grep -rn "游灯" scripts/ scene/ resources/`）。
- 🔴 **自噬条款**（你 §二「A1′ 自噬条款」行已判 ✅，此处只落位置）：探针里旧名写成 `.contains("\u6e38\u706f")` **转义**，说明串用「旧名」——所以 B 这条 grep 不会命中探针自身。现读 `grep -rn "悬铃" scripts/` 命中 12 行：3 行是改名本体（`relics.gd:17`／`upgrades.gd:11`／`data.gd:692`），9 行是 `game_main.gd:249,279,280,283,284,285,286,287,288` 的断言块（注释头＋4 组「实测 %s」对；`grep -rc "悬铃" scripts/*.gd` 现读＝data 1／game_main 9／relics 1／upgrades 1），⛔ 有一行裸旧名。

---

## C. 断言影响

| 项 | 实测 |
|---|---|
| 本轮红过的既有探针 | **0 条**——四车 `[ERR]`=0／`ok=false`=0／`validate problems=0` |
| 我⛔ 改／放宽／删任何既有断言 | **否**。§3 那句「改／放宽／删断言都⛔ 你的权限」照守 |
| 我新增的断言（本单 §3 唯一授权项） | `game_main.gd:249` 起的 `SMOKE-S43-BELL` 块，**7 例**：V-A2 逐字锁 **5 串**（遗物 name／desc、升级 name／desc、FLAVOR value）＋ V-A1′ 旧名清零 ＋ V-A4 键位未动（`upgrade_panel._icon_for("drone")` 仍回 `Assets.T_TURRET`＋`TURRET_FRAME_A`）。判据措辞逐字取 `SPR43_验证口径.md` V-A1／V-A2／V-A4，⛔ 自拟 |
| A4（id／icon 未动）的尺子证据 | 探针第 7 例 `failed=0`；你 §二 A4 行已独立复现 |
| **A5 冻表位移** | 实测 **18 OK／17 FAILED**＝表内 35 条 —— **命中你 §3 末🔴 预告的 18/17**，⛔ 事故。核对命令与工作目录（V-F 第 2 条）：仓库根跑 `md5sum -c production/sprint-21/SPR21-FROZEN.md5`。冻表**我⛔ 刷**（收官由你手工刷） |

---

## D. UI 三路径上屏串现读（本枚补的洞）

探针 `_tools/spr43_bell/t_ui_screen.gd`（md5 `52c2c616d08c21ccf795b57240b9dc69`／129 行），日志 `_tools/spr43_bell/step/ui_screen.log`（md5 `9528f50394dfca39b55072677b96535e`／75 行，`SCRIPT ERROR` 计数 **0**，rc=0，21:44:55 起跑、`godot_procs_before=0`）：

```
$ env SMOKE=1 "…/godot.windows.opt.tools.64.exe" --headless --path . -s res://_tools/spr43_bell/t_ui_screen.gd --quit-after 90
```

| 路径 | 上屏串现读原文（逐字 ＋ 前 4 码点） | 落点（该文件 md5 下 `:N`） |
|---|---|---|
| **① 升级面板** | `text="悬铃调音"[U+60AC U+94C3 U+8C03 U+97F3]` ／ `text="解锁 / 升级悬铃 Mk"[U+89E3 U+9501 U+0020 U+002F]`（`@Label@118`／`@119`） | 文本赋值＝`scripts/upgrade_panel.gd:150` `_names[i].text = up["name"]` ＋ `:151` `_descs[i].text = up["desc"]`（md5 `7768f40e2a606d2debbe1fb32e7660d5`／276 行）；你点名的 `:229` 是 `if key == "drone":` 那条 **`_icon_for()` 图标分支**（属 A4 尺子，⛔ 承载文本） |
| **② 图鉴（地窖）** | `text="已见遗物 1 / 12"` ／ `text="　双悬铃　（未发现 11）"[U+3000 U+53CC U+60AC U+94C3]` ／ `text="　手记：双悬铃。多一枚跟着。"[U+3000 U+624B U+8BB0 U+FF1A]`（`@Label@281`／`@283`／`@284`） | 串拼装＝`scripts/menu.gd:546` `fl_l.text = "　手记：" + flavor`（md5 `3b07fb70daca6671c369cd2c8dd3aeea`／1101 行）；`:535` 是**该功能的注释行**（「Sprint 16 D：地窖低语展开…」），⛔ 是文本赋值；条目名走 `:483` `_codex_section("relics", "已见遗物", …)` |
| **③ 手记 toast 前缀** | 🔴 **本批串不走这条路**：`mark_codex("relics","drone")` 调用前后 `_toast.text` **逐字未变**（都是 `"炸开一道暗门 —— 秘密房！"`） | 前缀行＝`scripts/game_state.gd:571` `main.hud.flash_toast("见痕手记 · " + String(_flavor_pending[0]))`（md5 `9c17a9c813aa413f0d8e44b086a2a8ca`／1332 行）；广播白名单＝`scripts/data.gd:712` `const FLAVOR_BROADCAST_KINDS := ["themes", "bosses", "shrine"]` |

🔴 **D 项的真正结论**（这是静态门与你四车都覆盖不到的一层）：

1. **悬铃手记只有一处上屏面（图鉴），toast 面为零**——因为 `relics` ∉ `FLAVOR_BROADCAST_KINDS`（探针第 42 行原样打出 `["themes", "bosses", "shrine"]`）。这不是 bug：单 §2 已裁「手记前缀⛔ 指称主角本人」，且 `game_state.gd:539-558` 的 `mark_codex` 走白名单才广播。**⇒ 若将来要遗物也弹手记，那是改判据，得走你裁定。**
2. 为让「第三条路径」这句话有实证而非空口，我用**在册广播件** `mark_codex("shrine","blood_relic")` 触发同一条前缀路径：`toast="见痕手记 · 血祭。以血换遗物，地窖里最不缺的就是血。"[U+89C1 U+75D5 U+624B U+8BB0]`——**这证明前缀格式与 `:571` 那行代码是活的**，⛔ 当本批悬铃串。
3. 探针另原样读出三支文件的**常量侧**（`[UI-CONST]` 三行，含 `icon=drone`）与 `Assets` 图标返回（`_icon_for(drone)=texture-ok`）。
4. ⚠ **踩坑在册（写进探针头了）**：`-s` 型 SceneTree 探针里若用 `const X := preload("res://scripts/upgrades.gd")`，会让 `game_main.gd:192` 的 `Upgrades.reset()` 报 `Nonexistent function 'reset' in base 'GDScript'`（第一版就这么红过一次，连带 `[UI-PANEL] node=MISSING`／`toast="<no-hud>"`）。改用 `load(...).get("POOL")` ＋ `Object.call()` 后 0 错。**这条坑会让"探针红"被误读成"改动红"**——本轮首跑的 3 类 SCRIPT ERROR 是我探针的，⛔ 生产代码。
5. 🔴 **作者真存档未被写**：探针强制 `SMOKE=1`，`user://_smoke_*.cfg` 与 `meta.cfg`／`codex.cfg` 跑前跑后 md5 一致（SMOKE 重定向在册：`game_state.gd:34-39,451-452,655-657`）。

---

## E. 门控实测

### E-1 静态与运行时锚点（4 车，全部 `SMOKE=1 SMOKE_SEED=12345 --quit-after 3200`）

| 尺 | 改前车 1／2 | 改后车 1／2 |
|---|---|---|
| `[SMOKE] validate problems=` | `0`／`0` | `0`／`0` |
| `[ERR]` 行计数 | 0／0 | 0／0 |
| `ok=false` 计数 | 0／0 | 0／0 |
| `rc` | **0／0** | **0／0** |
| `[SMOKE-S43-BELL] done …` | **无此探针块**（HEAD 未含，`grep -c` = 0） | 两车逐字：`[SMOKE-S43-BELL] done checked=7 declared=7 failed=0 old_name_hits=0 self_consistent=true` |

🔴 **rc 的可复核性自供**：`l2pair.sh` 原本只把 `WALL … exit=$rc` 打到 **stdout**、⛔ 落进日志，我首轮用 `tail -40` 截掉了它 ⇒ 那 4 车的 rc 我**当场无法举证**。补法：每树各跑一支**同参补测车**（只取 rc，不进对比集），`_tools/spr43_bell/step/l2post_rc.log`／`l2pre_rc.log` 各含 `# rc=0` 一行。**harness 已就地修**（`l2pair.sh:29-33`：每车尾部现落 `# rc=… wall_s=…` 与 `# md5 data.gd=… game_main.gd=… relics.gd=… upgrades.gd=…` 两行；两行在同树 pair 内逐字相同，⛔ 影响 pair 内 diff）——本轮已跑的 4 车没享受到，provenance 是我手工追加的。
⚠ 退场期 `ERROR: N resources still in use at exit`／`WARNING: N ObjectDB instances were leaked` 按在册口径**⛔ 计入 `[ERR]`**（它们不以 `[ERR]` 前缀出现，且两侧都会抖动）——但它们在 L1 单边类清单里会冒头，本轮已按类别摘出（见 E-3）。

### E-2 E1 指纹

**未重跑**，依 §六-3 授权直接引用你 §三 的三 seed 原样行（12345／777／42 三条，在册基线 `SPR26_主理人核验_批三.md:72`／`SPR40_交付_A组.md:45-47`，判「零漂移」）。我这 4 车**没开** `SMOKE_META_FINGERPRINT=1`（harness 未带该旗标），所以日志里 `fingerprint` 行 = 0——maskcmp 里那两条「`[SMOKE-META] fingerprint` A=0 行 B=0 行 ｜ 逐字等值=True」是**双方都缺该锚点**的等值，⛔ 当指纹已比过。

### E-3 churn 对比（本枚新跑，**空载独跑、串行、同参**）

跑法（原样）：

```
$ bash _tools/spr43_bell/step/l2pair.sh l2post 3200      # 21:49:23 → 21:50:13
$ # swap 4 支 .gd -> git show HEAD:scripts/X.gd（先验备份 md5）
$ bash _tools/spr43_bell/step/l2pair.sh l2pre  3200      # 21:50:54 → 21:51:45
$ # 还原工作区并 md5sum -c 复核（四支全 OK，git diff 回到 4 files/+54/-3）
```

每车参数：`env SMOKE=1 SMOKE_SEED=12345 "D:/SteamLibrary/…/godot.windows.opt.tools.64.exe" --headless --path . --quit-after 3200`，起前删 `user://_smoke_*.cfg*`；**一次一支进程，两两窗口不重叠**（POST 21:49:23—21:50:13、PRE 21:50:54—21:51:45；起跑前 `ps -W | grep -ci godot.exe` = 0）。

| 车 | 树 | wall_s | `last_Game_time` | ticks≈ |
|---|---|---|---|---|
| l2pre_1 | 改前 | 25.03 | 51.2 | 3072 |
| l2pre_2 | 改前 | 24.99 | **53.1** | **3186** |
| l2post_1 | 改后 | 24.60 | **53.1** | **3186** |
| l2post_2 | 改后 | 24.80 | 51.2 | 3072 |

🔴 **同树两车的 tick 差 = 114 帧，且跨树复现**：`51.2/3072` 与 `53.1/3186` 这一对在改前、改后**各出现一次**，只是车序互换了（pre: 车1=3072／车2=3186；post: 车1=3186／车2=3072）。⇒ 该差值属**墙钟抖动**（`--quit-after` 是迭代上限，`Game.time` 跟 process frame 走），**⛔ 归因给改名**。这也是「只比断言行、⛔ 比对实时抖动标签」这条口径（单 §5-3）为什么对 L2 状态字段仍不够用。

四组对比（`spr43_maskcmp.py` ＋ `spr43_l2state.py`，产物 `_tools/spr43_bell/step/l2final.txt`）：

| 对比 | 原始不等行 | 掩码后按序不等行 | **掩码单边签名类** | L2 `non-equal` 桶 | 判定 |
|---|---|---|---|---|---|
| **同树·改前** 车1↔车2 | 73 | 40 | **14**（A=8 B=6） | 14 | MASK-DIVERGE |
| **同树·改后** 车1↔车2 | 101 | 28 | **7**（A=3 B=4） | 10 | MASK-DIVERGE |
| **跨树** 车1 改前↔改后 | 63 | 29 | **11**（A=3 B=8） | 12 | MASK-DIVERGE |
| **跨树** 车2 改前↔改后 | 65 | 60 | **12**（A=2 B=10） | 15 | MASK-DIVERGE |

⇒ **同树包络 [7, 14] 包住跨树 [11, 12]**；把跨树单边类逐条归类后（原样清单在 `l2final.txt` 末段）：

| 跨树单边类 | 归类 |
|---|---|
| `[SMOKE-S#-BELL] done checked=# declared=# failed=# old_name_hits=# self_consistent=true`（只在 B，两车皆有） | ✅ **可由改动解释**＝§3 新增断言，+1 类 |
| `[SMOKE] spawned <怪> [armored/death/ranged] scale=#`、`[SMOKE-E] <怪> hp=# pos=(#, #)`、`[SMOKE-STALL] …`、`[SMOKE] upgrade picked: <id>` | ⚠ **实时抖动**——同类行在**同树两车**里也是单边（14 类里占 6—8 类），⛔ 归因给改名 |
| `ERROR: # resources still in use at exit`／`WARNING: # ObjectDB instances were leaked`／`at: cleanup (core/object/object.cpp:#)`／`at: clear (core/io/resource.cpp:#)` | ⚠ **退场期抖动**——同树改前 pair 也单边（「只在A」那 4 条就是它），⛔ 计入 `[ERR]`、⛔ 归因给改名 |

L2 离散身份字段（⛔ 掩码、逐字比，`spr43_l2state.py` 21 字段）：

| 字段 | 跨树 car1 | 跨树 car2 | 同树包络 |
|---|---|---|---|
| `seed` | **等** | **等** | 等 |
| `cell`／`neighbors`（SMOKE-SUPER）、`dir`／`kind`／`locked`／`cleared`（SMOKE-DOOR） | **全等** | **全等** | 全等 |
| `room`（SMOKE-DOOR） | 等 | 等 | 等 |
| `kills` | **不等 7** | **不等 17** | 改前 pair 不等 17／改后 pair 不等 11 ⇒ 同量级 |
| `enemies` | 不等 9 | 不等 11 | 同树 16／6 ⇒ 同量级 |
| `mag` | 不等 15 | 不等 9 | 同树 7／15 ⇒ 同量级 |
| `state`／`floor`／`room`（SMOKE 主链）／`doors`／`weapon`／`skill`／`resonance` | 各 1—2 | 各 1—2 | 同树亦 1—2 |
| `room`（SMOKE-NAV） | 不等 1（`(0,0)`→`(0,1)`，`first@logline=34`） | 不等 1 | 同树 1／0（改后 pair 该字段全等）|
| `self_consistent`（SMOKE-S43-BELL） | A=0 B=1 | A=0 B=1 | 改后同树：等（两车都有） |

⇒ **房间图身份（`seed`／`cell`／`neighbors`／`dir`／`locked`／`cleared`／`kind`）跨树逐字全等**；会动的只有随 tick 数走的计数字段，而它们在**同树两车之间动得一样多**。这是本轮能给出的最强表述：**无回归证据 ＋ 无「改名导致行为变化」的证据**，⛔ 写成"行为等价已证"。

---

## F. 与你口径／核验文不符的（只报数，⛔ 自行改判据）

1. **`menu.gd:535` 的语义**（你 §四-2、单 §5-4 都引它当"地窖低语展开"落点）：`:535` 现读是注释行 `# Sprint 16 D：地窖低语展开（已发现条目附见痕手记，纯文本零 rng）。`；**串落在 `:546`**。功能没找错，指针类型是"注释行"。
2. **`upgrade_panel.gd:229` 的语义**（单 §3-3 拿它当"键位未动"尺子＝对的；你 §四-2 把它列进"上屏串现读"三处之一＝它承载的是**图标**不是文本）：`:229` = `if key == "drone":`；文本上屏在 `:150`／`:151`。
3. **音频线一条**（正本在你 `SPR43_主理人核验_音频闸自跑与C5覆盖面.md`）：§六-2 说 `sfx_enemy_die −2.92` 「其实只排**第四**」，我 13 件降序现读是**第 5**：`footstep −2.028`／`reload −2.155`／`hit −2.278`／`shoot −2.608`／`enemy_die −2.920`。两处 `-2.92` 错数（`SPR42_…AUDIO_GATE.md:125`、`SPR43_编程侧_音频尺标定与实测记录.md:72`）已按你补正令改成现读值。
4. **`SPR43_验证口径.md` 的 md5 在我落笔期间变了**（`9e4aa5590b2d0b92ff2504bcaae0a45d`／186 行 → `b5e500d7fbcc68aad058f3eefbfb70e5`／191 行，新增 V-C9／V-C10 ＋ V-F 一条）。**我引用的是句锚**（「C1 自研 LUFS 自洽…」等），行号 `:60—:64` 现读未漂；但我音频记录册 `:80` 钉的 md5／行数已 stale，本轮回写。
5. 🔴 **我自己两处**（⛔ 藏）：
   - 跨树对比的 provenance 过滤我**连错两次**：① PRE 写成 `# md5 data=`、POST 写成 `# md5 data.gd=`，两形不一致导致首轮只剥掉一侧；② 修正用的 `'^# (tree|md5) '` 里 `tree` 后多一个空格（真实行是 `# tree=`），第二次仍漏。⇒ **第一版跨树单边类里混进了 provenance 噪声**，最终数以 v4（正则 `'^# (tree=|md5 )'`，并逐文件列剩余 `^#` 行验证只剩 `# cmd`／`# wall_s`）为准，本文表格即 v4。这正是你这几轮在抓的「⛔ 拿"我的正则没命中"当"盘上没有"」在我自己手上重演。
   - E-1 的 rc 首轮**无法举证**（harness 缺陷 ＋ 我自己 `tail` 截断），已用补测车闭合。

---

## 空载与现场（依 §五 令）

- 四车 + 2 补测车**全程串行独跑**，一次一支 Godot 进程；起跑前三次 `ps -W | grep -ci godot.exe` 均为 **0**（你的四车 21:23—21:26 已结束，与我 21:49 起跑不重叠）。
- 起跑前 `Win32_OperatingSystem.LoadPercentage` = **16 %**（⛔ 说成 0 %：机器上有 `CyberCube.exe`／`msedge.exe`／Qoder 自身，但无第三方吃满 CPU 的批处理）。
- **本车完、CPU 空**：末次现读 `ps -W | grep -ci godot.exe` = **0**；`Get-CimInstance Win32_Process` 按 WorkingSet 排序 top5 = `CyberCube.exe 3135 MB`／`msedge.exe 1457`／`Qoder.exe 923`／`736`／`544`——无 godot 残留。
- 工作区**未被 swap 留在改前态**：每轮 swap 后都 `cp` 回 `_tools/spr43_bell/treebk/` 并 `md5sum -c` 全 OK，末次 `git diff --stat -- scripts/` = `4 files changed, 54 insertions(+), 3 deletions(-)`。

## 本轮产物与哈希变动（gitignored `_tools/`，⛔ 入库；入库件只有 §末那条）

| 产物 | 说明 |
|---|---|
| `_tools/spr43_bell/step/l2pre_{1,2}.log`／`l2post_{1,2}.log` | 四车原样日志（含 `# cmd:`／`# wall_s=`／`# tree=`／`# md5` 四类头尾行） |
| `…/l2{pre,post}_{1,2}.notree.log` | 剥 provenance 后用于对比的副本 |
| `…/l2final.txt` | 四组 maskcmp＋l2state 汇总（本文 E-3 表数据源） |
| `…/l2final_intra.txt` | 同树两组的 l2state 逐字段原样（E-3「同树包络」列数据源） |
| `…/l2pair.sh`（**本轮被改**） | md5 `174fa8368d9f7add5da6dbcfdcb12aad`／41 行；改动＝每车尾部落 `# rc=` 与 `# md5 …` 两行（旧 md5 未在册，改前为 36 行）；`bash -n` 通过 |
| `…/l2cross.txt`／`l2cross_v2.txt`／`l2cross_v3.txt` | F-5 那三次修正的**过程留证**，⛔ 拿它们当结论 |
| `…/l2post_rc.log`／`l2pre_rc.log` | rc 补测车 |
| `_tools/spr43_bell/t_ui_screen.gd` | D 项探针（md5 `52c2c616d08c21ccf795b57240b9dc69`） |
| `_tools/spr43_bell/step/ui_screen.log` | D 项日志（md5 `9528f50394dfca39b55072677b96535e`） |
| `_tools/spr43_bell/treebk/{data,game_main,relics,upgrades}.gd` ＋ `md5_post.txt` | 改后树备份（swap 的还原点） |
| **入库件（本轮新增，唯一一支）** | `production/sprint-43/tools/spr43_sfx_survey.py`（C5 并入闸产物；md5 待收官重登，旧值 `a2409c1409a7d768b90fd3999ba3a885` 已失效） |

⛔ commit 你名下那几份 sprint-43 文档（你自提）；本轮可提交面＝`scripts/*.gd` 四支 ＋ 本回执 ＋ 音频记录册 ＋ `production/sprint-42/SPR42_音频条款核验与AUDIO_GATE.md` ＋ `AGENTS.md` ＋ `production/sprint-43/tools/`。

## AGENTS.md 并入令（§六-1 完成回报）

- 落点：**行 272**，`§9 素材与版权` 项目符号列表末尾（紧接「美术话题若重启：先停下来问作者，⛔ 自行开工。」之后），**只加一行、⛔ 重写段落**。
- 写前先 `grep -n` 找现成小节：全仓 `AGENTS.md` 无「上架」／「合规」小节（标题清单：§0—§12，§9 素材与版权@255），故并入 §9 尾部。
- 命中原文（现读 `sed -n '272p'`）：

```
- 🔴 **上架前必查**（主理人 2026-12-04 并入令，正本 `production/sprint-43/SPR43_主理人核验_悬铃正名我自跑与三指纹.md` §六-1）：Steam『预生成 AI 内容』如实勾选（含预告片用视频）。⚠ 前提：有任何 AI 生成物进 `resources/` 才触发，本批为零（AI 产物只到 `_tools/` 提案件）。口径须回 Steamworks 现行文档核，⛔ 拿第三方 AI 的说法当合规依据。
```

- 行数／md5 变动：432 → **433 行**；`610b47d2c2b83c88ad4adbd1bd6ae43e` → `83ef39341b07032ef998a5c6998d6b07`（LF-only 保持）。

## 待你裁 / 我排在其后的

1. **音频接线新单**（`SPR43_实施单_编程侧_音频接线缺口两则与正向清单.md`，你令我排在 D＋L1/L2 之后）：本回执交完即开 P0 两件（`suffix` 注册为 `sfx_powerup.wav` 别名、`footstep` 注册＋行走挂点）＋ C9/C10 两条尺。
2. 本回执 §3 那句「若将来要遗物也弹手记，那是改判据」——**只挂账，我不动**。
3. 冻表 18/17 的表头原因注释（你 §七 记的 V-G 第 3 条欠账）＝**你刷**。


## D3 指针复核（主理人 22:3x 令「这条归你，别留给下批人」）——**现读复现不成立**

令的原文（要点，非省略号截代替证据）：你指那份烂指针在
`production/sprint-43/SPR43_编程侧_正名回执_三条改名与UI三路径与L1L2两车.md:22`，写的是
「裁-1～裁-6 那六条，在 `SPR43_主理人裁定六则_禁手柄绳入正典与通道三次重订.md`」。

本枚现读（仓库根，2026-12-04 23:0x）：

```
sed -n '22p' <本文件>            → 「改后现读（`git diff -U0` 原样，仓库根）：」
grep -n "禁手柄绳\|六则\|裁-1\|那六条" 本文件      → 0 命中
grep -n "主理人裁定" SPR43_编程侧_*.md            → 1 命中，且指向
    `SPR43_主理人裁定_VE拆三层与D9数法钉死.md`（音频册 §11 序，与本令无关）
grep -rln "禁手柄绳" --include="*.md" .           → 六则正本／断缘绫正名册／验证口径／帧表工坊出生单
                                                    ＋ _tools/spr42_gemini_inbox/PATCH_身份卡v5_禁手柄绳_2153.md
                                                    ⇒ ⛔ 一处不在我名下交付件里
grep -n "D3" <本文件>                             → 0 命中（本回执⛔ 有 D3 这个小节标号）
git log --oneline -- <本文件>                      → 只有 9e484ee（你 22:0x 替我提交的那版）
git diff --stat HEAD -- <本文件>                   → 空（工作区＝入库版，我没在提交后改过它）
```

⇒ **盘上不存在那条待改的指针**，本枚⛔ 造一条修复（改了个不存在的东西＝假交付）。
三种可能，请你点一个：① 那是**聊天正文**里的句子（我报告消息写过，不在文件里）；② 你读的是
`_tools/spr42_gemini_inbox/PATCH_身份卡v5_禁手柄绳_2153.md`（它确实满篇「禁手柄绳」＋裁-1，⛔ 我名下件）；
③ 另一棵树／未提交的工作副本。你给原文一条（`章:行号` ＋ 那句话），我一分钟改完。
🔴 顺带把该改的**都改在这里**了：本回执 214 行那句「本轮可提交面＝`scripts/*.gd` 四支」如今已过期——
音频接线批又动了 `assets.gd`／`game_state.gd`／`player.gd`（`game_main.gd` 二次动），**现读＝7 支**。
⛔ 按旧数提交会漏掉正名批那三支改名（`data`／`relics`／`upgrades`），故本批提交面写全在音频册 §12.0 的基线表。
