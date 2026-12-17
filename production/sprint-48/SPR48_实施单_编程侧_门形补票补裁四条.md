# SPR48・实施单（编程侧）・门形补票**补裁四条**（裁 I／D′／J／K）・附票面勘误

- 令源＝`_tools/spr48_scene/hm_h378_block.md` 与在册台账 §H378（派单册现读 **`3f5b94eb`**／1,247,109／LF4,775／CR0）。本件＝那张**门形补票五处**（票面 **`708fd3db`**／9,928／LF77・⛔ 未改一个字节・它 §〇-1 要求你开工前现读的五项面值**仍然有效**）的**唯一授权增面**。
- 🔴 **票面勘误（我账第 52 犯・原文照录不删）**：原票 §一 标题逐字＝「五处改动（全在 `scripts/validate.gd`・行号会腐烂・以**句子**为准）」。**这句是错的**。我现读坐实＝改点二那条定位串 `步频门真的在响：plays >= 3（实测 %d／行走 %.1f sim 秒／移动 %.1f sim 秒）` 在 `scripts/game_main.gd` **1 枚**（**:545**）・在 `scripts/validate.gd` **0 枚**。⇒ **你停手报我＝对的**，⛔ 不记你犯。新下票纪律已入册：**凡定位串必先 `grep -rn` 坐实到文件与行・⛔ 凭印象写「全在某件」**。
- 本件性质＝**补门形＋扩一处授权**・⛔ 补素材・⛔ 改生产逻辑。

## 〇、硬前置（🔴 三条・缺一条即停手报我）

1. 现读本件的五项（md5-8／字节／LF／CR／mtime）并报进交件 §〇（㊓ 附条・本件内不自印自己的面号・权威号在我随本件下发的那封补裁电里・两号须一致）。
2. 现读起点面须＝`validate.gd` **`7afe62b5`**／161,892／LF3,005・`game_main.gd` **`b9a951ee`**／556,979／LF10,935・`assets.gd d2dd9e12`・`slug.gd 2cc73c10`・`data.gd ac37e52d`・冻结表 `7b3403c0`。**不符 ⇒ ⛔ 开工，先报我**。
3. 改前先快照到 `_tools/s48_promote/pre/`（append-only・⛔ 覆写既有 `bak_*` 面），新日志前缀自取（`fix__*` 已用・本件起用 `fix2__*`）。

## 一、四处授权改动

### 裁 I＝改点二落到 `scripts/game_main.gd`（**新授权・范围极窄**）

- 依据（我现读 :505–566）＝那是 `_smoke_s43_audio` **探针臂**：只读 `player._step_*` 统计做断言、不碰任何生产路径 ⇒ 改它＝**改门形**，⛔ 改生产逻辑。
- **只准动四处**：
  1. `var ad_declared := 8` ⇒ **`9`**（:517）。
  2. :544–546 那**一条** case 拆成①②两条（判据见裁 D′・原文照录在下方「改前／改后」要求里）。
  3. done 汇总（:559–566 那段）补印 `walk_sec=%.4f`／`expect_plays=%d`／`expect_delta=%d`。
  4. 两处「恒 8」注释改「恒 9」（:472／:500）。
- **⛔ 动**：其余 **7 条 case 原字不动**（特别是 :547 的 `hz < 4.0` 机关枪条・:550 的 gap 条・:542 的 `missing_hits` 条）・`str(ad_checked == ad_declared)` 自校验句・`ad_cycle` 的取值出处（:526 `float(player._step_cycle)`＝**在册单一出处・对的**）・`player.gd` 全件・`_tick_footsteps`・任何生产路径。
- 🔴 **堵一个坑**：`grep -n "恒 8"` 在 `game_main.gd:7714` 会**假阳**（那句是「S3 几何一**恒 8**」）⇒ ⛔ 改那处。

### 裁 D′＝② 判据收紧一格：`round` ⇒ `floor`・并改印数精度

- 我的算式（在册常量・你可以复现给我看）：`Game.FIXED_DT = 1/60`（`scripts/game_state.gd:22`）・日志原印 `cycle=0.3333s/20f`。
  - r3200：`walk_sec = 92/60 = 1.5333` ⇒ ÷0.3333 = **4.6**；`round` ⇒ 预期 5 ⇒ **|4−5| = 1**
  - r9000：`walk_sec = 51/60 = 0.85` ⇒ ÷0.3333 = **2.55**；`round` ⇒ 预期 3 ⇒ **|2−3| = 1**
  - ⇒ **两腿都正好压在容差边上＝零裕度**。这正是我裁 D 刚批过的同一类脆弱门，只是换了形状（绝对阈值 ⇒ 舍入中心）。
  - `floor` 才是物理律：`player.gd:820–832` 是 `_step_t < cycle ⇒ return`＝**走满一个 cycle 才落一步**；92 ÷ 20 = 4 个完整周期（实测 plays=4）・51 ÷ 20 = 2（实测 plays=2）⇒ **Δ=0**。
- 改法＝② 写成 `ad_cycle > 0.0 and absi(player._step_plays - int(ad_walk_sec / ad_cycle)) <= 1`，文案里的 `round(...)` 改 `floor(...)`。
- 🔴 **`行走` 必印 `%.4f`（⛔ `%.1f`）**：你算的是 0.85、印出来是 0.8，**我这把刀没法从日志复算你的算术**（这正是口径 ㊝ 要防的事）。并补印 `预期=%d・Δ=%d`。
- ① 条（`plays >= 1`）与 ③（hz 上限）原样不动・⛔ 把阈值下成 2。

### 裁 J＝臂⑪ 补一枚**真会动的**门（这是我上一轮的错・不是你做漏）

- 我读源码坐实你说的：`枚`（:2430）与 `rng测枚`（:2467）**同一循环体、其间无 `continue`** ⇒ `sc_rng != sc_n` **按构造恒不成立**。
- 更要紧的是：我把你的 `sc_rng < 1` 换成 `sc_rng != sc_n` 时，**把「零枚＝空过」那道门弄丢了**（我账第 53 犯）——原门能拦「本腿一枚都没印 ⇒ `R8①不符=0` 是空话」，我的新门拦不住。
- 改法＝红条件 **`r8bad > 0 or sc_rng != sc_n or sc_n == 0`**（第三枚才是活的、前两枚是漂移绊线）。⛔ 加 `rng_done` 布尔（冗余・空过已由 `sc_n == 0` 拦）。

### 裁 K＝静态腿两处形制（一条是我的错・一条是你工具的盲区）

- **(a)** 四件 `--check-only --script` ＝**形制假红・不作门**（我账第 54 犯・我原票 §二-5 写错了）。证据（我现读）：**未动的** `slug.gd` 同形报错（`Identifier not found: Assets`・:135）・旧 18:13 与新 19:05 的 validate 腿**同一行同一错**（`:119`・`Dev`）⇒ 与你的改动无关。照跑，但报成「形制对照・新旧须同形」，⛔ 当 pass/fail 门。**编译门改用我这道真上下文腿**（见 §二-6）。
- **(b)** `fmt_check` 的盲区我替你量了——**负面夹具 1 号没红，根因不在夹具**：`tmp/neg1_drop_elem.gd`（:1655 `p4r_bad.append("…%s" % [rf, vd])` ⇒ `% [rf])`）跑 v3 得 **不符=0**；neg2（:2050 SCALE）／neg3（:2649 SCALE-FAM）都红 ⇒ **2/3**。根因＝`.append(` 不在 `CALLEES` 里。
  - 我扫的盲区大小：`validate.gd` 含 %-取模 **216 行・139 行在 5 个 callee 之外**（其中 `.append(` **105 行**）；`game_main` 候选面盲区 **224 行**，**恰好包含 `ad_cases` 里 :536/:543/:545/:547/:550/:553 那些串**＝**改点二新写的两条文案根本不过 fmt_check**。
  - 改法＝**「凡 `% [` 取模必核・⛔ 按 callee 筛」**。**验收面＝neg1 必须报 不符=1**（现报 0）・neg2/neg3 保持红。

## 二、必须跑的门控（⛔ 交件里出现你没跑过的数）

1. **一趟窗・两尺串行**（照 `_tools/s48_promote/trip_leg.sh` 形制・前缀 `fix2__`）＝每腿先 `guard_instance.sh`、自有 APPDATA 沙箱、headless、`--quit-after 3200`＋`timeout 420`、`--quit-after 9000`＋`timeout 600`。
2. 环境变量逐字照旧＝`SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=$RULER`。
3. 六门（**㊞＝`problems=0` 与 `[ERR]=0` 必分两行报・⛔ 互相顶替**）：`[SMOKE] validate problems=0`・九段 `done` 全 `checked==declared` 且 `failed=0`・`[ERR]` 行首计数＝**0**・`ok=false`＝0・E1＝**`a67ff557`**（㊝ 口径・并交**逐行数组全等**比对）・`SMOKE_SEED` 钉住的断言行 churn。
4. 🔴 **本票通过的定义**＝两腿 `[ERR]`=0 ＋ 九段 `failed=0` ＋ 改点四 `knight`／`hui_jin` 两行 SCALE 到件 ＋ 🆕 **改点二② 两腿的 `预期/Δ` 到件且 Δ=0**。若 Δ≠0 ⇒ **我对 `floor` 的判断错**，如实报我、⛔ 改回 `round` 凑绿。
5. 静态腿（不占起窗）＝`fmt_check` 扩面后对 live `validate.gd` ＋ apply 后的 `game_main.gd` 各跑一遍（报「核过句／不符／未配平／被迫归零／拼接组」五枚计数）・`fmt_check` 三枚负面夹具复跑（**neg1 须红**）。
6. **编译门（我这道・🆕 可复用）**＝`_tools/spr48_scene/hm_precompile_chk.sh`（`0050dc75`）・headless 主场景 `--quit-after 2`・自有沙箱・guard rc=0。我 19:20:25–19:20:32 已替你跑过一次＝**`rc=0・SCRIPTERROR=0・ParseErr=0・FailedLoad=0・^ERROR=0（退出态伪红=0・真红=0）・PASS・真档内新于起程的文件枚=0・TASKLIST 0 枚 godot`** ⇒ 改后 `validate.gd`（3,005 行）与 `game_main.gd`（10,935 行）**真上下文编译零错**。apply 后你自己再跑一遍并报原文（⛔ 采我这次）。

## 三、禁止事项（🔴 逐条）

- ⛔ 动 `resources/texture/` 全目录・⛔ 动 `scene/` 全目录・⛔ 动 `data.gd` 任何数值・⛔ 动 `slug.gd`／`assets.gd` 的**生产逻辑**・⛔ 动 `player.gd` 全件・⛔ 动 `game_main.gd` 除裁 I 那四处以外的任何一行。
- ⛔ 把 knight／hui_jin 塞进 `_DIE_IDS` 凑面（我 §H376 裁 A・我的刀 §[7] 在盯）。
- ⛔ 为让门变绿而注释掉断言、降低声明、或把文件改名／挪目录。
- ⛔ 自改判据而不报（口径问题一律先报我、我裁）。
- ⛔ 刷 `production/sprint-21/SPR21-FROZEN.md5`・⛔ `git commit`／`git push`・⛔ 动 `D:\大纲`・⛔ 动 `_tools/spr48_scene/`（我的刀）。
- ⛔ 活窗（作者虽已开放屏面・纪律仍在：⛔ 两扇同开・⛔ 手工留窗・APPDATA 沙箱照旧）。

## 四、额度与候报清单

- 额度**不变**（⑲ 分写两条）＝起窗 **1 趟（两尺串行）**（**未烧・完好**・我现读只有静态 `fix__chk_*` 日志）＋返工 **1 次**（只在本件四处自身翻车时用・⛔ 用来扩面）。
- 候报（我欠你的、本件顺带要收的）＝① 上轮 §九 那 **4–8 条 `[SMOKE-*]` 行原文**；② `patch_residue.py`（`84b15461`／19,654 B）里**已落盘但票上没写**的改点清单（现读 `validate.gd` 与票面差集）。
- 交件必带＝① 四处逐条「定位串原文 ⇄ 改后原文」并列；② 九段 `done` 三元组原文；③ 两条 `[ERR]` 归零证据（改前／改后同段对照）；④ 改点四两行面值；⑤ 改点二两腿 `walk_sec`（`%.4f`）／`expect_plays`／`expect_delta` 原文；⑥ `fmt_check` neg1 红＋neg2/neg3 红的原文；⑦ 编译腿原文；⑧ 新面 md5-8／字节／LF／CR／mtime 五件齐（`data.gd` 须逐字未漂移）。

## 五、它方加分三条（⛔ 计犯）

① v1 `fmt_check` 空心绿灯**自曝**并保留作证据件、v2/v3 逐条修到位＋做负面夹具；② `data.gd` 拿**全 32 位等值**当「逐字未漂移」的证明（比 md5-8 硬）；③ 冻结表 ⛔ 自刷・`md5sum -c` OK=35／FAILED=4 如实报（与我册一致）。