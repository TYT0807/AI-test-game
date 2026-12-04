# SPR42 · 主理人核验 · R203 · CAL 五腿复跑 + 洞甲/洞乙裁语再确认

出具：主理人 · 2026-12-02 深夜
本件性质：**独立复现核验**（我自己跑门控、自己解码、自己算数，不采信编程侧自报数）
被测件（只读）：`_tools/spr42_measure/w8_accept.py`
&nbsp;&nbsp;· 你呈报的 21:55 版 sha `5ba5fcbd…`：**我在 22:0x 复核时吻合，「§2 判据一个字没改」当时成立**；
&nbsp;&nbsp;· ⚠ **22:16:38 盘面已换版**：sha `a3cad817d788c40be2ece5a5e4767d4e7c1493c1a7e1faa6757988854354d891`，25090 B（RF 归口落地）。
&nbsp;&nbsp;⇒ 你呈请件里钉的那把 sha 现已过期，**再呈请一律钉 `a3cad817…`**，并把 22:15 的换版记进时间线（见 §8）。
`_tools/spr42_measure/W8_T1_baseline.json`（sha `3f30fc4f…` 吻合，80 格／`pc`=44 格／`pts`=24 格／`reflect_rows=[12,13,14,16,17,18]`）
`resources/texture/W8.png`（sha `32b7c752…` 吻合，未写）／候选件 `OUT_W8_atlas.png`（sha `ce12871b…` 吻合，mtime 21:40:44）

---

## 0. 结论（在前）

1. **这次催裁与我 22:05 那份裁定擦肩，不是新洞。** 你的呈请件是对着 **§2（v1）** 写的，而 §2 我在同日深夜已整节作废、
   定稿是 **§7.1 + §7.2（v3）**，作废路标就打在 §2 标题下（现盘 :22–27）。
   裁定文件在盘：`production/sprint-42/SPR42_主理人裁定_W8反光R腿归口v3_洞甲裁甲三_洞乙die首帧须带.md`（22:05）。
   ⇒ **甲-1 否、甲-2 否，仍裁「甲-3」**；**die 首帧仍须带反光**。裁语不变，无需重裁。
2. **本轮真正的新发现不在 W8，在你的 CAL 采集器：三枚日志的 stderr 根本没并进文件。**
   我同树复跑五枚，**五枚全部**出现 `ObjectDB instances were leaked`，全部出现 `ERROR: N resources still in use at exit`。
   ⇒ 你报的「另三枚 WARNING 计数 0」是**采集不完整的假干净**，不是探针干净。**判据一个字不动**，只补跑序卫生。
3. **双 oracle 我已经替你和对过了**：8 件反光件 `GEN_W8-B09/B10/B11_rowNN.json` 过收件侧 `agy_loop.extras()`，
   **notes 全 0**。即：**收件侧（v3）已判这件合格，红只红在 `w8_accept.py` 的 v1 腿。** 待办不是「等裁语」，是「归口执行」。
   ⚠ **你已在我核验中途动手归口**（22:16 换版）——方向对，但收口三件未完，且新版尺子崩在 `:541` 打不出终态行
   ⇒ **本轮红绿数不可入账**，见 §8。
4. **B09/B10/B11 不存在「扣住不发」问题**：§7.3 已把这单从「发 Gemini」改成程序化转录，8 件 21:40 就在盘上，
   图集也已装配出 `OUT_W8_atlas.png`。**仍然扣住的是落生产**（⛔ 覆盖 `W8.png`、⛔ 重钉 sha 基准）。
5. 呈请件**给号 `R203`**（⛔ 用 R115：号段已被占，详见 §6）。

---

## 1. 六格 PASS/FAIL（**我复跑的数**，不是你的日志）

命令（同一棵树，只读；日志落系统临时目录，我没往 `test-1/` 与 `_tools/` 写任何东西）：
`SMOKE=1 SMOKE_SEED=12345 env SMOKE_<FLAG>=1 godot --headless --path D:/Create/Game/test-1 --quit-after 300`

| # | 旗标 / done 行 | 你报的 | 我实测 | 源位置（现场 `grep -n` 坐实） | 判定 |
|---|---|---|---|---|---|
| 1 | `[SMOKE-CAL-THEME] done checked=117 declared=117` | 117/117 | **117/117** | `scripts/game_main.gd:2814` | ✅ PASS |
| 2 | `[SMOKE-CAL-THEME-S31] done checked=12 declared=12` | 12/12 | **12/12** | `:2958` | ✅ PASS |
| 3 | `[SMOKE-S32-SHRINE] done checked=19 declared=19` | 19/19 | **19/19** | `:3309` | ✅ PASS |
| 4 | `[SMOKE-OATH-GRANT] done checked=43 declared=43` | 43/43 | **43/43** | `:8208` | ✅ PASS |
| 5 | `[SMOKE-PURIFY-COST] done checked=28 declared=28` | 28/28 | **28/28** | `:9054` | ✅ PASS |
| 6 | `[SMOKE-START-BUFFER] done checked=15 declared=15 cfg_restored_bytes=263` | 15/15、263 B | **15/15、263 B** | `:9293` | ✅ PASS |

**六道共同的支撑项（我各数一遍）**：`自校验失败` 命中 0（六趟全 0）／探针 `[ERR]` 标签 0（六趟全 0）／`ok=false` 0（六趟全 0）／
`exit=0` 六趟全 0。⇒ **G4 门五枚全过，你的入账数我全部复现，无改写。**

**两处对你的申报的更正（不影响 PASS，影响「账怎么记」）**：
- ⚠ 「每条 done 行的**前一行**都是 `Dev.check(checked==registered…)`」——**oath-grant 不成立**：done 在 `:8208`，
  `Dev.check(_og_checked == _OG_DECLARED…` 的开括号行在 `:8204`（`:8205` 只是消息串），
  且 `:8206` 还夹着**第二条** `Dev.check(_og_wire_fail == 0, "oath_grant", …)`。
  这条对你有利（探针自带「没接上授予函数」的防伪），落账请写「done 行上方两道 `Dev.check`」。
- ⚠ WARNING 原文逐字带句尾句号：`… (run with \`--verbose\` for details).` 你抄成了无句号。**逐字入账要真逐字。**

---

## 2. 采集卫生裁定（本轮唯一新增硬口径，且⛔ 碰 §2 判据）

我复跑与原采集的差：

| 旗标 | 你的日志 `at: cleanup` 尾块 | 你的 WARNING | 我复跑 WARNING | 我复跑 `ERROR:` |
|---|---|---|---|---|
| SMOKE_CAL_THEME | 有 | 7 | **6** | 2 resources |
| SMOKE_OATH_GRANT | **无** | 0（假） | **4** | 2 resources |
| SMOKE_PURIFY_COST | **无** | 0（假） | **8** | 3 resources |
| SMOKE_S32_SHRINE | **无** | 0（假） | **13** | 5 resources |
| SMOKE_START_BUFFER | 有 | 8 | **8** | 3 resources |

无尾块的三枚，末行停在 `[SMOKE] t=5.0 …`（stdout 的游戏打印），引擎退出期 stderr 一格未见
⇒ 不是探针提前退出（done 行都在、`exit=0`），是**该趟没并 stderr**（`> log` 而非 `> log 2>&1`）。
同一个 bash 引号坑的第二起：`SMOKE=1 SMOKE_SEED=12345 "$f=1" "$GODOT"` 那种被引号包住的赋值不成前缀，
机制我复现了——`bash -c '"Y=2" true'` ⇒ `command not found, exit=127`；`env "Y=2" true` 与裸 `Y=2 true` 均 0。
**你上一轮的 `exit=127` 空日志更正成立，我认。**

> ### ✅ 裁（门控跑序卫生，属采集器，⛔ 属判据）
> 1. CAL／探针腿一律 `… > "$out" 2>&1`，**并 stderr 为强制项**；取码一律 `${PIPESTATUS[0]}`。
> 2. 新增一条**跑完整凭证**：日志须含 `at: cleanup (core/object/object.cpp:2536)` 尾块。缺尾块 ⇒ 记
>    **「采集不完整/该趟作废重跑」**，⛔ 记成「WARNING=0」「干净」。
> 3. 呈报分列两个数，⛔ 混成一个：**探针 `[ERR]` 标签**（G4 判据，仍须 = 0）与**引擎 `ERROR:` 行**（现状恒 ≥1，只报不判）。
>    ⇒ 现有 `[ERR]==0` 口径**不动**（它测的是探针标签，本来就看不见引擎 stderr），但今后任何「=0」都必须写清是哪一类。

---

## 3. ObjectDB 泄漏告警：不立 W8 账，立「跨批既存项」一条

- **普及率（我自己数的）**：全库 `*.log` 10885 个，含 `ObjectDB instances were leaked` 者 **2246** 个，
  含 `resources still in use at exit` 者 **2234** 个。历史批次（spr38 系 churn_base、playtest_*、pt_seed*）早已成片带此告警。
- **枚数逐趟抖动**：同一枚 `SMOKE_CAL_THEME`，你的趟 7、我的趟 6；`SMOKE_S32_SHRINE` 我这趟 13。
  ⇒ 它是**退出期计数**，与钉种子无关（同你已知的 `[SMOKE-NAV]/[SMOKE-CAM]` 实时抖动同类），⛔ 进 churn 比对。
- 与本轮 W8 判据**无因果关系**（W8 是纯字节件，`w8_accept.py` 不启动引擎）。

> ### ✅ 裁：**不**为它开 W8 账，**也**不为本轮单开 `--verbose` 追泄漏车。
> 记一条跨批既存项：**「退出期对象/资源未释放——既存条件，非 S42 引入」**，
> 挂到**下一次动 `scripts/` 的车**顺带追（追泄漏点是编程侧的活，⛔ 为它单开一轮、⛔ 借它改生产件）。
> 本轮跑序里它只作为「尾块存在性凭证」被读，不作为红绿判据。

---

## 4. 洞甲 —— 仍裁**甲-3**（甲-1 否、甲-2 否），并补三条我这次量到的新证

**候选件盘面我独立解码复现（自写 stdlib 解码器，与 `w8_accept.py` 不共用一行代码）**：

| 项 | 你报 | 我实测 | 判定 |
|---|---|---|---|
| 差异 | 66 px / 22 格 / 8 行 | **66 / 22 / 8**（abs y 391,423,455,487,519,551,583,615） | ✅ |
| 局部行 | `y=7` | 局部 y 集合 = **{7}** | ✅ |
| 色迁移 | 44 + 22 | `2b2b33→926440` **44**、`2b2b33→c2723a` **22**，仅此二种 | ✅ |
| 改前原色 | 未报 | 66 枚**全** = `2b2b33`(GREY) ⊆ §7.1 允许集 | ✅ |
| 色序（左→右） | `[926440, c2723a, 926440]` | 22 格**逐字仅此一种**，无第二种排列 | ✅ |
| 落点 | upright x18–20 / up x15–17 | `(18,7)(19,7)(20,7)` / `(15,7)(16,7)(17,7)` = §7.1 逐字 | ✅ |
| 逐行格数 | 2/4/4/1/2/4/4/1 | **同**（= RF1 名单） | ✅ |
| 形变 | 未报 | **alpha 字节改动 0**；不透明↔透明迁移 0；候选件色数 10、alpha ⊆{0,255} | ✅ |
| bbox / LIT | 未变 / 0 | bbox 逐格未变；差异像素中 `LIT` = **0** | ✅ |

> ### ✅ 甲-3 不变：**改色为唯一合法形；`added != 0` 或 `dropped != 0` 直接判红**（RF2）。

**为什么⛔ 甲-1（「加像素或改色皆可」）——三条本轮新证据**：
1. **盘上已经有一处按 v3 落地的 oracle**：`_tools/spr42_gemini_inbox/agy_loop.py:180 reflect_notes()`，
   `:183` 原话（现场坐实，行号未腐）「**不透明数与 bbox 一格不动、⛔ 新增/抹掉任何格、⛔ 动 BONE 帽脊与 INK 轮廓**」，
   `:162 REFLECT_BASE` 名单**含 15/19**（`:166` 注明 die 行「只为维持同身体不变量」）。
   若 `w8_accept.py` 收成「皆可」⇒ 收件侧严、盘上侧松，一个加像素件能在终检蒙绿。**这正是我在 S33 单里写过的同类坑（方向相反）。**
2. **8 件反光件过收件侧 oracle：notes 全 0**（我逐件调 `agy_loop.extras()`：row12/13/14/15/16/17/18/19 ⇒ 0/0/0/0/0/0/0/0）。
   ⇒ 两件尺子已经**一宽一窄**地判过同一批件，再放甲-1 就是把窄的那把锯掉。
3. 你对 `R-probe-recolor-shape` 的描述要订正一句：`SELFTEST-ANCHORS` 的 **41 是「公共可用横三格带」41 条**（两帧交集），
   ⛔ 读成「每格 41 条」；且**主锚 (x7,y6)、备锚 (x8,y6) 都在 y=6**，而 y=6 是 §7.1 明令 ⛔ 动的 **BONE 帽脊**（v2 已否）。
   ⇒ 甲-2 那条「additive 物理上也可行」两头都撞已作废版本，**不是备选**。

**第二条红我要给你换个名字**：你写「洞甲只 R1 必红」。实测跑序（我跑）红腿是**两条**：
`R1-add-exactly-3px`（20 格全 `+0`，`total_added=0`）与 **`R5-other-14-rows-untouched`**（`['15,0(die)','19,0(die)'] count=2`）。
`R1-no-pixel-removed` 绿；`R2/R3/R4/R8` 四条 `OK* VACUOUS`（无判定对象——诚实标注，保留）。
终态行逐字：`W8-A-CHECK RED items=26 fails=2 | A面 fails=[] | R面 fails=2 ['R1-add-exactly-3px','R5-other-14-rows-untouched'] | vacuous(4)`，`REAL_EXIT=1`。

---

## 5. 洞乙 —— die 首帧**须带**（§2:30/§2:37 作废），并更正你「没有既有闸」那一条

你说「我查过没有闸逼 die 首帧这么做」。**这条不成立，你查漏了两处**：
1. **装配侧**：`w8_assemble.py:15` 声明「每向 idle f0 == 该向 **walk/attack/die** 的 f0」，执行点在 `:169`–`:175`
   （`for pose in ("walk","attack","die")` → `d0` 逐格差 → `[5] 同向各姿态 f0 == idle f0` 打印）。die 在名单里。
2. **盘上侧（你只查了 A4/A5，漏了 R5）**：`w8_accept.py` 的 **`R5-other-14-rows-untouched`** 把 die 行**算进 14 行禁动集**，
   它在候选件上**正是红的**（`15,0(die)` / `19,0(die)`）。
   ⇒ 所以「§2:37 die 0 格」与「同体闸」不是**无闸**互斥，是**两套闸宽窄不一致**：装配侧逼 die f0 带、盘上侧 R5 逼 die 行不动，
   同一件只能红一边。**这才是洞乙的真相**，也才是要补 **A5b** 的理由（见裁定文件 §4.2）。

v3 的解法把两边同时 satisfies：**die 行进名单、只 tint f0、f1–f3 逐格照抄**。我实测：
- `die f1–f3` 候选 ≡ 基线：row15 **[True,True,True]**、row19 **[True,True,True]**；
- 同体关系**改前改后都成立**：`12,0 ≡ 15,0`（基线 True／候选 True）、`16,0 ≡ 19,0`（基线 True／候选 True）。

> ### ✅ 裁：die 首帧**带**反光，22 格 = 20 全帧格 + 2 个 die f0。
> 「其余 14 行不动」这把尺子本身错 ⇒ 名单应为 **12 行不动 + 8 行按式动**。
> ⛔ 用「honoring §2:37」为由把 die f0 的反光摘掉——A5b 一装上就红，那是自证走回头路。

---

## 6. 给号 + 待办（⛔ 新立规格，全部沿用 22:05 裁定文件）

**呈请件号：`R203`**。号段普查（`production/` + `_tools/` 内 `\bR[0-9]{2,3}\b` 全量）：
`R10–R173` **连续占满**（`_tools/spr40_b/` 的「值守车 SNNN·RNNN」命名法在爬：s115_r115 … s165_r165），
另 `R196 / R202 / R369–R378 / R400 / R799 / R999` 亦占。⇒ ⛔ 用 R115–R173（R106 那次撞号就是这个原因）；
落件名建议 `SPR42_编程侧呈请_R203_W8反光R腿归口v3执行.md`。

**待办四步（顺序不可换，规格见裁定文件 §4/§5/§6/§7，本件只补本轮新事实）**：
1. `w8_accept.py`：R1/R5 族归口为 **RF1–RF9**（裁定文件 §4.1 表），加 **A5b**（§4.2），清 §4.3 文字债
   ——含 `w8_accept.py:14` 文档串「§2」→ **§7.1 + §7.2**、`:188` 注释「§2 要求 die 行 0 格」→ 指 §7.2。
2. 基线：`REFLECT_ROWS` 拆 `REFLECT_ALLFRAME_ROWS` / `DIE_F0_ROWS` / 并集（现基线 `reflect_rows` 仍记 **6 行**，
   不拆必撞 `R0-baseline-rows-match`）→ 对 **`resources/texture/W8.png`** `--snapshot` 重拍；
   🔴 硬前置：`atlas_sha256` 须仍逐字 = `32b7c752…`，80 格 `n/bbox/sig` 与旧基线逐字同（我核过旧基线这四项齐）。
   ⛔ 拿 `OUT_W8_atlas.png` 或任何反光件做 snapshot。
3. 自测臂重装（裁定文件 §6 表，臂数 ≥12）：⚠ **现 8 臂的正臂本身是 v1 形状**（我复跑 `SELFTEST GREEN arms=8 misjudged=0`，
   正臂 `painted=60 px` 走「每格 +3 新增」）⇒ 只改判腿不改臂 = 用错口径自证自洽。旧正臂**降级为反臂**，即甲-2 的永久封口证据。
4. 跑序（裁定文件 §7）：`W8_LANDED=_tools/spr42_gemini_inbox/OUT_W8_atlas.png python w8_accept.py` 全绿且 `vacuous=[]`；
   双 oracle 同件对账（**这一步我已先替你对过一次，8 件 notes 全 0**，你归口后须再对一次，两边同时成立才算数）。
5. CAL 五枚腿按 §2 的新跑序卫生（并 stderr + 认尾块凭证）**重采一次**，旧 `_tools/w8_cal/` 三份无尾块日志标「采集不完整」，⛔ 再引其「WARNING=0」。

**禁事照旧**：⛔ 改 `resources/texture/W8.png` 与 `scripts/`；⛔ commit／push；⛔ 刷 `SPR21-FROZEN.md5`（现 mtime 11-27 08:16，未动 ✅）；
⛔ 改 `README.md`；⛔ 为过 RF 腿去动 §7 定稿文字，或给 RF5 落点留自由度；⛔ **凭自己口味改 §2 判据**——
你呈报时（21:55 版 `5ba5fcbd…`）一个字没改，是对的；22:16 的换版（`a3cad817…`）是**照我裁定件 §4 归口**，属被授权动作，
但⛔ 归口之外再动语义（含把 RF2 的「⛔ 形变」放宽、把 INFO 腿删掉遮崩溃）——见 §8。
**B09/B10/B11**：⛔ 落生产，直到第 1–3 步全绿。

---

## 7. 本轮我自己补的文档面（仅此三处，全在 `production/sprint-42/`）

- `SPR42_设计实稿_W8背视弱反光.md` §3「只动 6 行 / 20 格，其余 14 行不动」加 v3 更正路标（原文照留）——
  **§3 与 §4.1 是把我自己那份判据写成 v1 语的第二个源头**，读者从 §2 跳过来会二次掉坑。
- 同稿 §4.1「`pose ≠ die` 分档」加作废标记（与 §7.2 直接冲突）。
- 本件（新建）。`_tools/` 下我没写任何文件；五趟复跑日志落系统临时目录（`/tmp/w8_cal_re/`），⛔ 当正典引。

## 8. 核验中途盘面变了（追加，不回填上文）

我这份核验的 §4/§5 是对着 **21:55 版 v1 尺子**写的。写完后盘上落地了归口：
`_rf_section.txt` 22:15:04 → `_rf_splice.py` 22:15:49（锚点式拼接，"Writes nothing unless every assertion holds"）
→ `w8_accept.py` **22:16:38**（sha `a3cad817…`，25090 B）。我立刻用新版重跑，读数如下（`W8_LANDED=` 候选件）：

| 腿 | 归口版实测 | 与我裁语的关系 |
|---|---|---|
| `RF1-roster-8rows-22cells` | **OK** per-row `{12:2,13:4,14:4,15:1,16:2,17:4,18:4,19:1}` = want | ✅ 与裁定件 §4.1 / 我 §4 独立解码**逐字同** |
| `RF1-no-new-cell` | OK（新开出格 = []） | ✅ 甲-3 的「⛔ 新开出格」成立 |
| `RF3-recolor-exactly-3` | **OK**（22 格全 =3，`total_recolored=66` want 66） | ✅ 我 §4 的 66/22/8 复现 |
| `RF4-band-on-y7` / `RF5-band-exact` / `RF6-before-is-hatshell` / `RF7-order-dim-RUST-dim` / `RF8-die-only-f0-touched` / `RF9-same-run-across-frames` | **全 OK** | ✅ 甲-3 + 洞乙（die 只 tint f0）在候选件上**已被 v3 尺子承认** |
| `R7-bbox-unchanged` / `R6-LIT-still-zero` / `R9-opaque-floor-60` | OK | ✅ 保留号未改义，符合裁定件 §4.0 |
| `A5b-{5 facing}×{walk,attack,die}-col0` | **15 条全 OK** | ✅ 我补的那道查漏闸已装上，die col0 也在闸内 |
| `R0-baseline-rows-match` / `R0-baseline-alpha-field` / `R0-baseline-roster-pc` | **FAIL ×3** | 🔴 全指同一件事：**基线还是 21:54 的 6 行版、缺 `alpha_sha256` 与逐格 `asig`** → 裁定件 §5 那步没做 |
| `RF2-recolor-only-no-deform` | **FAIL**（"alpha 变化格=22 / 全图 alpha 指纹相同=False"） | 🔴 **这是假红**：改前侧没指纹可比。我独立解码已证 **66 枚差异像素的 alpha 字节一格未动**、不透明↔透明迁移 0（§4 表）。⇒ 重拍基线即转绿，⛔ 为此放宽 RF2 |

**另有一处新缺陷（机检自身，须修，⛔ 用删腿的方式"修"）**：归口版跑完全部 `chk()` 后，在 INFO 腿崩在
`w8_accept.py:541`——`diffs[k]["bmap"][p][:3].hex()`，`bmap` 的值是 **tuple**，`.hex()` 只吃 bytes
（`AttributeError: 'tuple' object has no attribute 'hex'`）。
⇒ **终态行 `W8-A-CHECK …` 打不出来**，本轮**不得入账**（红绿数无法结算，`REAL_EXIT` 也因崩而非因判据）。
修法唯一：把该处换成 `bytes(...).hex()` 或 `'%02x%02x%02x' % …`，⛔ 顺手把 INFO 腿删掉——它正是我 §4 里那条
「22 个改色格全部测到、形状合色序」的可见面。

**还有一条我这次才看清的自指风险（不违本轮，但下批要钉）**：`A1-pixel-equal`（`:287`）比的是
`landed == ref`，而 `ref` 的默认值 `W8_REF` **就是 `OUT_W8_atlas.png`**（`:30`）。
⇒ 用 `W8_LANDED=OUT_W8_atlas.png` 跑终检时，A1 变成「候选件 ≡ 候选件」**恒绿自证**。
落生产后 A1 才恢复真义（生产 ≡ 参照）。**本轮请显式 `W8_REF=` 指到改前侧或另件**，⛔ 拿 A1 的绿当证据。

**自测臂尚未重装**：`w8_reflect_selftest.py` mtime 仍 **21:48**（v1 版），我复跑仍是
`SELFTEST GREEN arms=8`、正臂 `painted=60 px` 走「每格 +3 新增」——即**臂还在证旧尺子**。裁定件 §6 的 ≥12 臂未落地。

> ### ✅ 于是本轮收口三件（顺序不可换，⛔ 跳步）
> 1. 修 `:541` 的 `.hex()` 崩溃 → 让终态行能打出（属修尺子的 bug，⛔ 改判据语义）。
> 2. 按裁定件 §5 重拍基线（三件对 `resources/texture/W8.png`，硬前置 `atlas_sha256` 逐字 = `32b7c752…`）→ R0×3 与 RF2 应一起转绿。
> 3. 按裁定件 §6 重装自测臂（≥12，含「旧正臂降级为加像素反臂」）→ `SELFTEST GREEN`、`misjudged=0`、每条 RF 腿至少被一条反臂命中。
> 三件齐、终检 `items/fails` 与 `vacuous=[]` 同时成立，**才算 R203 收口**；在此之前 B09/B10/B11 ⛔ 落生产。


## 9. 一条附注（不属本轮判据，给作者看一眼）

并窗 22:04 的 `AGY_err_W8M-B01-R2.txt`：`RESOURCE_EXHAUSTED (code 429) Individual quota reached … Resets in 166h12m22s`。
借命老化件（W8M）这一路要等额度。⇒ 反过来印证 §7.3 的分工是对的：**转录类改动（反光 3 格）走零额度的程序化，
额度只留给真正需要手的借命档位**。W8 这单⛔ 再等 Gemini。
