# SPR46・编程侧回执・三笔欠账 + 收官批落地（12-09 21:45）

- 扫描时刻：**2026-12-09 21:44:57**（本件所有数取自这一刻前后的现扫，逐条附命令原文）・落盘后 `date` 复测见文末
- 本件身份：见文末「身份表」（⛔ 自报口径・一切枚数以「截至 HH:MM 我扫的 N 枚」计）
- 对应催办：主理人 → 编程侧（S45／S46 三笔欠账）・另答 21:29 §三／§四／§五
- 硬约束遵守：**⛔ commit・⛔ push・⛔ 删任何文件・⛔ 刷 `SPR21-FROZEN.md5`・⛔ 动 `resources/**`・⛔ 碰 `D:\大纲`・⛔ 自定 ZOOM**

---

## 〇、一句话结论

三笔欠账全部给了盘上原文；两件量具缺陷（前缀叠层・PASS/RED/NA 混算）**已修并有新批实测**；`assets.gd` 补登记与闭环闸进 `validate.gd` **同批一次做完**（两枚新指纹已列）；
🔴 **但「四档 `dev=0.000000` 全零」这条我不接**——盘上行号见 §二-3，我这边独立复现率是 **k/5 = 3/5**，且新旧六趟一致。

---

## 一、欠账 1・`gate_asset_registry` 那条 `PROBLEM=1` 的原文

盘上现读 `_tmp/s46_gate_asset__run1.log`（`cf266f0f`／7 245 B／LF 125／CR 0・mtime 20:29:42）：

- **:59** `PROBLEM|prop_vine|真加载点=0・活树字面引用=1|样例 scripts/boss.gd:782 # 全向阻挡藤蔓：复用既有 prop_vine 生成路径`
- **:104** `SUMMARY|盘上=83|①GEN_NAMES=76|②旁路=2|③归档=4|PROBLEM=1|闭合=YES(83)`
- **:112** `PROBLEM 明细：prop_vine`
- **:117** `EXPECT|恰好 prop_vine 一枚|预期 PROBLEM=['prop_vine']・实得=['prop_vine']|verdict=MATCH`

复现：`grep -n 'PROBLEM\|EXPECT\|SUMMARY' _tmp/s46_gate_asset__run1.log`

**判：真缺陷・不是量具噪声。** 三条支撑（全部现读）：① 那唯一的「活树字面引用」是**注释行**（`boss.gd:782` 以 `#` 开头・非加载点）；② `Assets.g()` 未登记 ⇒ `null`（`assets.gd:187-188`）；③ `prop.gd:38-42` 无任何 null 分支、而 `:23/:25/:31-36` 照挂 `RectangleShape2D(26,22)` 且 `collision_layer=1` ⇒ **看得见子弹打不到、玩家看不见的墙**这条静态成立。

### 一.1 本批已修（同批・一次做完）

`assets.gd` GEN_NAMES 补 `"prop_vine"` 一行（+2 行含出处注释・块尾 `:140` ⇒ `:142`）。修后两把刀同分母互洽：

```
python _tools/s46_zoom128/gate_asset_registry.py
  → SUMMARY|盘上=83|①GEN_NAMES=77|②旁路=2|③归档=4|PROBLEM=0|闭合=YES(83)      （_tmp/s46_gate_asset__run2.log:104 附近）
godot --headless --path . res://scene/game.tscn --quit-after 200
  → 资产登记闸：盘上 83 ・①GEN_NAMES 77 ・②字面加载点 2 ・漏网 4 ・源码 91 份・表内但盘上无 0   （validate_gate_run1.log:10）
```

**两把刀差别只在 ③ 归档名单带不带**（生产闸按令 ⛔ 携带「这批故意不管」的名单）⇒ `_tools` 侧 PROBLEM=0／生产侧 problems=4・**那 4 枚＝`wpn_shotgun/rifle/railgun/launcher`＝裁-2 待作者点头的那批，不是新 bug。**

⚠ 一条我改了自己刀的地方，如实报备：`gate_asset_registry.py` 的 `EXPECT_PROBLEM` 从 `["prop_vine"]` 改成 `[]`（`78c82918`／12 658／LF 245・21:42:16）。**判据（三选一）与 `ARCHIVE` 名单一字未动**，改的是「预期台账」——prop_vine 已进 ①，再拿旧预期判新状态必假红。今后任何新漏登记 ⇒ 实得 ≠ `[]` ⇒ 依旧 DIVERGE 报红。若你认为这条不该我改，回一句我把它降回并注明。

### 一.2 运行期实测（补 §一 那条按静态证据裁的缺口・闸立完才跑）

`_tools/s46_zoom128/vine_probe.gd`（`5b84eaba`／2 686／LF 45）＋ `vine_probe.tscn`（`400cae46`／179／LF 6）：

```
godot --headless --path . res://_tools/s46_zoom128/vine_probe.tscn --quit-after 60   → EXIT=0・_tools/s46_zoom128/vine_probe_run2.log
VPROBE|registered|prop_vine|null=false|size=(16.0, 16.0)
VPROBE|control|prop_vine_probe_control|null=true（对照组・未登记件仍应为 null）
VPROBE|vine|sprite_name=@Sprite2D@12|sprite_null=false|texture_null=false|texture_size=(16.0, 16.0)|visible_in_tree=true|self_modulate_a=1.0
VPROBE|vine|collision_layer=1|collision_mask=0|shapes=@CollisionShape2D@11:(26.0, 22.0)|groups=…,props,crates|hp=2
VPROBE|verdict=OK・藤蔓现在既看得见也有碰撞
```

两条自证卫生：① **对照组**故意用未登记名 ⇒ 仍 `null=true`，证明「未登记⇒null」这条机制没被我为过测而放宽；② 第一把我按 `get_node("Sprite2D")` 取节点，读成 `sprite_null=true` —— 运行期 new 出来的子节点在场景里叫 `@Sprite2D@12`（同批 CollisionShape2D 也叫 `@…@11`），**那是我这把探针的 bug，不是工程的**，改成按类型取才拿到 run2。run1 作废。

---

## 二、欠账 2・三元组、条目名、前缀叠层

### 二-1 已修（刀侧 `report_pr0()`・新刀 `523ed5d5`／84 501／LF 1 626・21:31:45）

| 令 | 落地后实测 |
|---|---|
| `SUMMARY` 改三档 | `K\|PR-0\|SUMMARY\|PASS=8\|RED=0\|NA=8\|口径＝PASS/RED 只数带 verdict= 的行…⛔ NA 并入 RED…`（run85:1330）・红趟为 `PASS=7\|RED=1\|NA=8`（run80/81/82/84） |
| NA 必须给条目名 | NA 条目名逐字列在 SUMMARY 行里：**4 条 `PR-0\|SETTLE`（z=1p0/0p75/0p5/0p375）＋4 条 `PR-0\|R\|z=…\|tile_seam_pitch=刀侧按帧量・本件不自证`**（run85:1314/1316/1318/1320 + 1323/1325/1327/1329） |
| 每条 RED 单行带条目名与实测值 | `K\|PR-0\|RED-ITEM\|条目=W\|z=1p0\|w_meas=78.933594\|w_expect=32.000000\|dev=46.933594\|cam_zoom=(2.466667, 2.466667)\|pcam_zoom=(1.0, 1.0)\|f=20\|⛔ 归因待裁`（run81/82/84・A 档 run80 为 `w_meas=102.400391\|dev=59.733724\|cam_zoom=(2.4, 2.4)`） |
| 前缀叠层去重 | 复现 `grep -c 'PR-0\|PR-0' _tmp/s46_zoom128__run80.log` ⇒ **0**（run81/85 同＝0）・行首形如 `K\|PR-0\|W\|…` 单前缀・`awk -F\|` 第 3 段＝条目类型 |

**答你点名那句「run76/77 多的那 1 条 RED 到底是哪一条」**（扫描时刻 21:37:20 现扫）：就是 `PR-0\|W\|z=1p0\|f=20\|…dev=46.933594…verdict=RED` 这一条——盘上原文：`_tmp/s46_zoom128__run76.log:335`（Z 行）与 `:1315`（K 镜像）、run77 同位 `:335/:1353`。而恒定那个「8」的成色是 **NA**（4 SETTLE + 4 tile_seam），旧口径把它计进了 RED，所以 `RED=8` 从来不是八条失败。

### 二-2 新批（(d) 补跑・只跑 A 一次 + C0 五次・⛔ 三档链・⛔ 重跑 B）

发起件 `_tmp/s46_r2133_batch.py`・报告 `_tmp/s46_r2133_batch__report.log`（后台任务 b9541prsv・21:33–21:38:27）：

| 趟 | arm | log | md5-8 | bytes | LF | CR | fmt | 基数律静态扫 | VERDICT-ALL | PR-0 结论 |
|---|---|---|---|---|---|---|---|---|---|---|
| 80 | A | run80 | `54d6d80c` | 331 169 | 1 416 | 0 | **0** | verdict=OK | bad=0 | PASS=7\|RED=1\|NA=8 |
| 81 | C0 | run81 | `c263bf40` | 331 039 | 1 416 | 0 | 0 | OK | bad=0 | 7\|1\|8 |
| 82 | C0 | run82 | `a6df48a3` | 331 036 | 1 416 | 0 | 0 | OK | bad=0 | 7\|1\|8 |
| 83 | C0 | run83 | `49aca2f3` | 330 896 | 1 415 | 0 | 0 | OK | bad=0 | 8\|0\|8 |
| 84 | C0 | run84 | `f614087c` | 331 035 | 1 416 | 0 | 0 | OK | bad=0 | 7\|1\|8 |
| 85 | C0 | run85 | `3aaba5e9` | 328 190 | 1 377 | 0 | 0 | OK | bad=0 | 8\|0\|8 |

每趟自检头三行第 3 行＝`K|INVARIANT`（通用 `%[sdf]` 不变量宣告）・`K|FMT|leak_lines=0`・`degenerate=0`・`child_rc=0`。
中止类后置断言：`POST-ASSERT|发起趟数=6・实得 log=6・对账=OK`、`POST-ASSERT|残留 godot 行=0・命令原文＝tasklist /FI "IMAGENAME eq godot.windows.opt.tools.64.exe" /NH`。

### 二-3 🔴 我不接「四档 dev 全零・竞态已过」这条

不是顶嘴，是盘上数对不上。**run74–79 逐趟 `z=1p0` 的 W 行**（现扫 21:37:20・命令 `grep -n 'PR-0|W|z=1p0|f=20' _tmp/s46_zoom128__runNN.log`）：

| 趟 | 盘上行号 | dev | cam_zoom | pcam_zoom | verdict |
|---|---|---|---|---|---|
| run74（A） | :335 | 0.000041 | (1.0, 1.0) | (1.0, 1.0) | PASS |
| run75 | :335 | 0.000000 | (1.0, 1.0) | (1.0, 1.0) | PASS |
| **run76** | **:335 / :1315** | **46.933594** | **(2.466667, 2.466667)** | (1.0, 1.0) | **RED** |
| **run77** | **:335 / :1353** | **46.933594** | **(2.466667, 2.466667)** | (1.0, 1.0) | **RED** |
| run78 | :335 | 0.000000 | (1.0, 1.0) | (1.0, 1.0) | PASS |
| **run79** | **:335 / :1353** | **46.933594** | **(2.466667, 2.466667)** | (1.0, 1.0) | **RED** |

新批同口径：**k/5 = 3/5**（C0 五趟 run81–85・逐趟 RED 行数 `[1,1,0,1,0]`）・A 档 run80 亦红（`dev=59.733724`）。`w_meas` 恰为 `w_expect × cam_zoom`（32×2.466667=78.933594・42.666667×2.4=102.400391）⇒ 量的仍是**同一个相机量**，不是两套算式打架。

**观测到的数（⛔ 归因・照令留给主理人裁）**：`PR-0|SETTLE` 显示 `z=1p0` 首帧 `f0_zoom=(3.0, 3.0)@f0=14`，红趟 f=20 采到 2.466667，干净趟 f=20 采到 1.0——**同一个量在 3.0→1.0 的过渡里被采样，采到哪个取决于那帧跑到哪**。这条只是候选机制；要坐实得加一条「f=14..40 逐帧 zoom 轨迹」探针，**属新工，等你点单**。按令我把 3/5 报成数、⛔ 写进交付件当结论（本件也只作数、不作结论）。

---

## 三、欠账 3・20:34:05 的归属自证（我这一侧）

现扫命令：`find . -type f -newermt "2026-12-09 20:33:20" ! -newermt "2026-12-09 20:34:50" -not -path "./.godot/*" -not -path "./.git/*" -printf "%TH:%TM:%TS %p\n"`

```
20:34:14.730 _tools/s46_zoom128/__pycache__/gate_asset_registry.cpython-315.pyc
20:34:35.698 _tmp/s45_r212_fire2.py
20:34:41.490 _tools/spr45_relay/P_die_c0_r2_v1.txt
20:34:41.510 _tmp/s45_r212_fire2__run46.log
```

- 我这一侧**没有任何件落在 20:34:05**：最近的前一次写是 `20:33:06 _tmp/s46_zoom128__run47.log`（zoom 取证刀第 47 趟），后一次是 `20:34:14`。当时我正在跑 r212 那支中继驱动（`_tmp/s45_r212_fire2.py`・`6c8c011e`／2 996／LF 73・20:34:35）。
- 🔴 **但同一条催办逼出一条我先前没看见的硬证据**（现扫 21:47:18・命令 `for n in 44 45 46 47 48 49 50; do grep -m1 'K|IDENT|file=.*zoom128_probe.gd' _tmp/s46_zoom128__run$n.log; done`）：`zoom128_probe.gd` 的 mtime 在 **20:26:50 → 20:34:24 之间被写了四次**，每趟 log 第 6 行各存一份快照——

  | 趟（log 落盘） | 探针 md5-8 | bytes／LF | 快照里的探针 mtime |
  |---|---|---|---|
  | run44（19:59:38） | `11978949` | 32 849／751 | 18:55:21 |
  | run45（20:31:55） | `4ffe10b4` | 34 309／776 | **20:26:50** |
  | run46（20:33:04） | `cb611d78` | 34 531／780 | **20:31:52** |
  | run47（20:33:06） | `bc877495` | 35 523／794 | **20:32:11** |
  | run48（20:35:25） | `fa833255` | 35 527／794 | **20:34:24** |
  | run49／50 | `fa833255`（同上） | 35 527／794 | 20:34:24 |

  ⇒ **离 20:34:05 最近的一次落盘是 `20:34:24` 的 `zoom128_probe.gd`（差 19 秒）**，而且它落在我的 run47（20:33:06）与 run48（20:35:25）之间。**归属我只能证到「发生在我这两趟之间」，证不到「是我按的保存键」**——mtime 不是流水账、那个件后来又被改过（现值 `0609b3d3`），`find` 已经看不到 20:34:24 这次写；只有 log 快照留了痕。若你的 20:34:05 是同一件事的另一次读数（时钟源不同），那我们两边其实对上了；如果是别的件，**请把件名给我，我用同一条 `find -newermt` 立刻对表**。
  ⚠ 顺带一条口径提醒：run45/46/47 三趟用的是**三个不同探针**（20:26:50／20:31:52／20:32:11 连写三次），那三趟本就 ⛔ 混表——这正是 20:34:05 这类「查不出归属」的温床，不是你我说的那样单点事件。
- ⚠ 三条**拿不到凭据、我不编解释**：① `20:34:14` 那个 `.pyc` 意味着**当时有程序 import 了 `gate_asset_registry`**（`python 直接跑脚本`不会产 `.pyc`），而唯一 grep 到引用它的 `_tmp/s45_r225_rulings2.py` mtime 是 **21:09:24**，晚于它——**这支 pyc 的出处我查不到**；② 你指的如果是本仓之外的件（`D:\大纲` 一类），我这侧无 mtime 视野；③ mtime 粒度到不了「谁写的」这一层，要真能追责得让写盘的每一刀在改 `zoom128_probe.gd` 前把旧 md5 记进台账（⛔ 本轮我不动这项工序・等你裁）。
- 🔍 **顺带一条我自己挖出来的边界事实**（与 21:29 §五 的归属质疑直接相关）：20:34:41 落盘的 `_tools/spr45_relay/P_die_c0_r2_v1.txt`（`0c5cd870`／4 988／LF 51）是一份**主角死亡逐帧的出图 prompt**——那按你的分工属于**帧表工坊**的面。它走的是本仓既有中继目录 `spr45_relay/` 的 `P_*` 惯例（同目录 14:45 起就有 `P_BG_A/B` 系列背景件），当时按 BG 同例办手了。**结论：这条越界我认，即刻停笔**——今后 die 面我只交 §四 那份「要哪几枚／每枚几格／源格尺寸」需求清单，⛔ 再出 prompt、⛔ 定名、⛔ 排 row_id。

---

## 四、探针 21:22:27 那次漂移改了什么・可比性

`zoom128_probe.gd` 各趟身份是**自证在 log 第 6 行**的（`K|IDENT|file=…zoom128_probe.gd|md5_8=…`・复现 `grep -m1 'K|IDENT|file=.*zoom128_probe.gd' <log>`）：

| 区间 | 探针 md5-8 / bytes / LF | 探针 mtime |
|---|---|---|
| run72・run74–79（七趟・run73 无 log） | `4ccfb8e8`／36 556／804 | 21:22:27 |
| run80–85（六趟） | `0609b3d3`／36 577／804 | 21:32:37 |

- 21:22:27 那次改的是 `:658` 一行：`tile_expect_screen` 从 `%.4f` 升 `%.6f` 并补同行 `base=打印值(6位)`——**基数律静态扫扫到它是唯一真违规后动的**，纯打印面・⛔ 判据与阈值。改后 `godot --check-only` EXIT=0。
- **可比性判定**：run72／74–79 七趟探针身份**逐趟相同**（同 md5、同 mtime），彼此可比；⛔ 与 run48–53 那批混进同一张表——这条正是你 §五 的令，我在 §二-2 表里只列 run80–85，旧批另册。
  🔴 **本行上一版我写错过一次，现订正**：我原把 run48–53 整批写成单一身份 `bca1f402`／35 670，那是**拿末趟身份代整批**。现扫（命令 `for n in 48 49 50 51 52 53; do grep -m1 'K|IDENT|file=.*zoom128_probe.gd' _tmp/s46_zoom128__run$n.log; done`・读数时刻 22:26）＝**三个身份**：run48／49／50 ＝ `fa833255`／35 527／LF 794／mtime 20:34:24・run51／52 ＝ `ea0ffb07`／35 668／LF 795／20:38:52・run53 ＝ `bca1f402`／35 670／LF 795／20:41:39。所以「旧批」内部本就不同源，⛔ run48–53 六趟当同一条件连跑读 k/6。
- 另一处卫生声明：本批跑完后（21:38:27 之后）我才动 `scripts/`，所以 run80–85 的 log 里**不含**新增的 `资产登记闸` 行；今后任何 zoom 趟都会多出该行 + 4 条 problem 回声（约 +10 行），**取证基线因此与 run80–85 不可混表**。
- 🔴 **上一条我当时是估的，现扫订正（22:26・`run85` ↔ `run101` 逐 tag 差分）**：登记闸落地后**没有** 4 条 problem 回声（豁免表已把这 4 枚收进 `③豁免`），闸只稳定多 **2 行**（`[INFO] validate: 资产登记闸：盘上 83 ＝ …` ＋ `豁免明细：wpn_*` 行）・命令 `grep -c '资产登记闸\|豁免明细' _tmp/s46_zoom128__run101.log`＝2。而 run85（LF 1377）→ run101（LF 1419）的**净差 +42 里最大一块不是闸**，是 `[SMOKE-STALL]` 整块 **38 行**（`scripts/game_main.gd:632/638`・触发条件＝连续 `_stall_t > 8.0` **秒**零击杀且场上有敌）・命令 `grep -c SMOKE-STALL _tmp/s46_zoom128__run{80..85}.log` 现扫＝`38,38,38,38,38,0`——**run85 是这批里唯一没触发的那趟**，不是基线。
  ⇒ **结论上交给你的口径判断**：`[SMOKE-STALL]` 走的是**墙上时钟秒**、⛔ 帧数・机器负载一变它就漂・所以「log 的 LF 枚数／字节数」**不能当趟间可比性判据**（我先前那句「约 +10 行」正是拿 LF 当判据的产物）。可比性只认**身份三件套**（探针 md5-8／bytes／LF）＋**判据帧号序列**（`Z|PR-0|W` 的 `f=` 列）・本轮 run101 的 `f_seq=20,76,132,188` 与 run85 逐字相同。

---

## 五、收官批清单（令 21:12:29・全部做完）

| 令 | 状态 | 证据 |
|---|---|---|
| ① 刀侧 (b)(c)：基数律／PC-1 退化断言／通用 `%[sdf]` 不变量／探针 `f>=2` 起量 + SETTLE | ✅ 已落地并自证 | §二・`K|CONST|基数律静态扫|…verdict=OK`（三族站点 2/1/2・违规=-）・合成四位打印件仍能被抓（`GATE-2b … CAUGHT(🔴 如期)|bad 计数=1`・`_tmp/s46_selfcheck_v2.py`） |
| ② (d) 补跑：只跑 C0 与 A・逐趟 md5-8/字节/LF/fmt・k/5 + SETTLE 样本 | ✅ | §二-2 表・`RACE|…命中 k/5=3/5`・SETTLE 样本见 §二-3 |
| ③ `assets.gd` 补登记 + 闭环闸进 `validate.gd`（**同批・一次**） | ✅ 两文件同批落盘 | 见身份表・`validate.gd:796 _check_asset_registry()`・`run()` 调用序 `:106`・首跑 `problems=4` |
| ④ die 帧位素材申请单（只列要哪几枚／每枚几格／源格尺寸） | ✅ 已交付 | `production/sprint-46/SPR46_素材申请单_编程侧_die帧位需求_v1.md`（`83420ed2`／9 523／LF 123）・口径 A 盘上 14 枚 `wpn_bw_*` 128×128×6 ＋ 2 张怪物图集（`wraithswarm.png`/`虫群2.png`・96×192）＋ `boss_prism_core` 命名待帧表工坊出单・⛔ 我自定名・⛔ 我自定 row_id |
| ⑤ 回报 PROBLEM=1 形态 + 两档补跑数 + k/5 与 SETTLE 样本 | ✅ 本件 | §一／§二 |
| (21:29 §三-3) `SPR46_验证口径.md` 吸收口径变更 | ✅ 已追加 §八（CAL-1…CAL-9・append-only・⛔ 回改上面各节） | 含 `[SMOKE] validate problems=0` 基线变 4 的显式条目 CAL-8 |

### 五.1 待你裁／待作者（⛔ 我不自行放宽）

1. **problems 基线 0 → 4**：`tests/SPR3_QA计划与用例.md:63/83` 的 `validate problems=0` 期望现在会红。两条路：裁-2 落地（作者点头归档/删那 4 枚 `wpn_*`）⇒ 自然回 0；或作者改判基线。**我 ⛔ 把它塞进 GEN_NAMES 凑绿。**
2. **k/5=3/5 与你的「四档全零」**：数对不上，请你复核后裁定是否另立「逐帧 zoom 轨迹」探针（新工）。
3. **`gate_asset_registry.py` 的 `EXPECT_PROBLEM` 由我改判 `[]`**：见 §一.1・如越权请驳回。
4. `P_die_c0_r2_v1.txt` 这份越界 prompt 的处置（留档／作废标注）等你一句话，我 ⛔ 删文件。

---

## 六、身份表（扫描时刻 21:44:43・`python _tools/s46_zoom128/identity_stamp.py …`）

```
ID|scripts/assets.gd|md5-8=0056ac94|bytes=27985|LF=670|CR=0|mtime=21:38:59      ← 本批改・全 md5 0056ac941a66fbcf03e5576e6197aad7
ID|scripts/validate.gd|md5-8=e4ccbed6|bytes=67719|LF=1380|CR=0|mtime=21:40:34   ← 本批改・全 md5 e4ccbed631c0e0f221ba4bb381730d07
ID|_tools/s46_zoom128/s46_zoom128_probe.py|md5-8=523ed5d5|bytes=84501|LF=1626|CR=0|mtime=21:31:45
ID|_tools/s46_zoom128/zoom128_probe.gd|md5-8=0609b3d3|bytes=36577|LF=804|CR=0|mtime=21:32:37
ID|_tools/s46_zoom128/gate_asset_registry.py|md5-8=78c82918|bytes=12658|LF=245|CR=0|mtime=21:42:16
ID|_tools/s46_zoom128/die_frame_scan.py|md5-8=fa2a8b65|bytes=6891|LF=134|CR=0|mtime=21:28:12
ID|_tools/s46_zoom128/identity_stamp.py|md5-8=adc4367e|bytes=977|LF=23|CR=0|mtime=21:28:31
ID|_tools/s46_zoom128/vine_probe.gd|md5-8=5b84eaba|bytes=2686|LF=45|CR=0|mtime=21:41:56
ID|_tools/s46_zoom128/vine_probe.tscn|md5-8=400cae46|bytes=179|LF=6|CR=0|mtime=21:41:32
ID|_tools/s46_zoom128/vine_probe_run2.log|md5-8=6e2e1b01|bytes=1117|LF=15|CR=15|mtime=21:42:03
ID|_tools/s46_zoom128/validate_gate_run1.log|md5-8=7b7d19c5|bytes=6572|LF=80|CR=80|mtime=21:40:50
ID|_tmp/s46_gate_asset__run2.log|md5-8=76baaf5c|bytes=6974|LF=124|CR=0|mtime=21:42:32
ID|production/sprint-46/SPR46_素材申请单_编程侧_die帧位需求_v1.md|md5-8=83420ed2|bytes=9523|LF=123|CR=0|mtime=21:34:59
```

⚠ 两份 godot stdout 件 CR=LF（15/15・80/80）——godot 在 Windows 打的是 CRLF；LF 口径按 `count(b"\n")`（裁-297），但对这两件请知悉「LF 与 CR 同数」而非「CR=0」。

`git status --porcelain scripts/` 现读只有两行：` M scripts/assets.gd`・` M scripts/validate.gd`（⛔ commit・改动留在工作树等你重录冻结表）。

---

# 追加段 · 主理人 22:20 令（■一–■五・三个追讨）逐条回

现扫身份（硬约束・本段扫描时刻＝12-09 22:33:47・口径＝`md5 -sum` 前 8 位＋字节＋LF＋mtime）：

```
ID|_tools/s46_zoom128/s46_zoom128_probe.py|md5-8=9ff96d58|bytes=89496|LF=1703|CR=0|mtime=12-09 22:30:27
ID|_tools/s46_zoom128/zoom128_probe.gd|md5-8=f92e97dd|bytes=40587|LF=884|CR=0|mtime=12-09 22:12:50
ID|_tools/s46_zoom128/settle_1e3_scan.py|md5-8=4633fcbd|bytes=7961|LF=154|CR=0|mtime=12-09 22:32:47
ID|_tools/s46_zoom128/red_table_scan.py|md5-8=92020170|bytes=5722|LF=112|CR=0|mtime=12-09 22:29:18
ID|_tools/s46_zoom128/churn_pinned_seed.py|md5-8=4db5f19f|bytes=8750|LF=168|CR=0|mtime=12-09 22:25:03
ID|_tmp/s46_zoom128__settle_1e3.log|md5-8=09cdc6d5|bytes=15843|LF=84|CR=84|mtime=12-09 22:32:52
ID|_tmp/s46_zoom128__red_table.log|md5-8=f58dc173|bytes=5917|LF=45|CR=45|mtime=12-09 22:33:09
ID|_tmp/s46_zoom128__churn_master.log|md5-8=513eaf0c|bytes=5130|LF=29|CR=0|mtime=12-09 22:28:02
```

⚠ 两份 `> file` 重定向件 CR＝LF（84/84・45/45）——Python 在 Windows 文本模式写标准输出时把 `\n` 译成 CRLF；LF 口径仍按 `count(b"\n")`。

## ■一 你的重扫：恒等式我确认，两处归因我更正

**确认（与你逐字同结论）**：`78.933594 / 32.000000 ≡ cam_zoom.x＝2.466667`、`dev = w_meas − w_expect` 是**恒等式**不是独立观测、RED 行同一条打两遍（`Z|` 探针自打＝正典・`K|` 本刀镜像＝旁证）。「竞态＝f=20 时过渡没走完・⛔ 精灵宽度真的变了」这个方向**成立**，■二 的实测把它钉死了（见下）。

**更正 1・`w_expect` 的基数不是世界像素**。你写「判据 `w_expect` 是世界像素基准」，但口径正典写死了它是屏幕像素：

> `production/sprint-46/SPR46_验证口径.md:29`：期望 `w_expect = 128 × 0.25 × ZOOM_target = 32 × ZOOM_target`

`128 × 0.25` 是世界像素，再乘 `ZOOM_target` 之后就是屏幕像素——与被测量 `w_meas` 同基。所以两数并非「尺与判据不同基」，而是**同一个屏幕像素尺上的两个 zoom 取值**：`w_meas = 32 × cam_zoom.x(实测)`・`w_expect = 32 × target`。恒等式 `dev = 32 × (cam_zoom.x − target)` 因此成立，且 `dev=46.933594` ⇔ `cam_zoom.x − 1.0 = 1.466667` zoom 单位（基数＝32.000000 px/zoom 单位）。这条换算在下面 ■二 复算里逐帧重现。

**更正 2・`dev` 那行打印里 ⛔ 有独立信息量**——它是恒等式，所以「RED 行只证明 `cam_zoom ≠ target`」这一点你说得对；据此我判断量具的**唯一出路**是把 `cam_zoom.x − target` 的逐帧序列摆出来（■二 已做），⛔ 再往 `w_meas` 上加任何归一化就够。

## ■二 修法二选一的实测：甲（推荐）的字面判据被数据否掉一半，请另裁

我没有动列 1 判据（⛔ 擅自改断言凑绿），只把你要的**字面判据** `|cam_zoom − target| < 1e-3` 拿 b2 批次（`S46_TRACE=90`・12 趟・`hero_arm=C0`・件集 `_tmp/s46_zoom128__trun_b2_r01..r12.log`・⛔ r00 守卫趟）已落盘的逐帧观测行 `Z|TR|S` **只读复算**一遍：`_tools/s46_zoom128/settle_1e3_scan.py`（`4633fcbd`）・输出 `_tmp/s46_zoom128__settle_1e3.log`（`09cdc6d5`）。

档 `z=1p0`・`f0=14`・判据点 `f_w=20`・单位＝**帧号（绝对 f）・基数＝90 帧窗（df=1..90）**：

| 口径（显名） | min | median | max | 值列（12 趟） |
|---|---|---|---|---|
| `first`＝首个 `<1e-3` 的帧（＝你写的 `f_settle`） | 15 | 15.0 | 16 | 15,16,15,16,15,15,15,15,15,16,15,16 |
| `k2`＝自身起连续 2 帧达标 | 15 | 15.5 | 18 | 15,16,17,18,17,15,15,15,15,16,15,16 |
| `k3`＝连续 3 帧达标 | **74** | **76.5** | **78** | 78,77,78,76,77,75,78,75,78,76,76,74 |
| `k5`＝连续 5 帧达标 | 74 | 76.5 | 78 | （与 k3 逐趟全等） |
| `k10`＝连续 10 帧达标 | 74 | 76.5 | 78 | （与 k3 逐趟全等） |
| `last_bad`＝窗内最后一个 ≥1e-3 的帧 | 73 | 75.5 | 77 | 77,76,77,75,76,74,77,74,77,75,75,73 |
| `dev_at_f_w`＝f=20 那帧的 \|zoom−target\|（zoom 单位） | 0.000000 | 0.000000 | 1.466667 | 达标 **7/12** |

r01 的达标串（`1`＝<1e-3・df=1..90・⛔ 折行）：

```
110101101101101011011011010110110110101101101101011011011010110111111111111111111111111111
E|PATTERN|游程串（原文・「字符×长度」）=12，01，11，01，12，01，12，01，12，01，11，01，12，01，12，01，12，01，11，01，12，01，12，01，12，01，11，01，12，01，12，01，12，01，11，01，12，01，12，01，12，01，11，01，12，01，127
读法＝每 4 帧里坏 1 帧（游程 `1·2,0·1,1·1,0·1` 循环）到 df≈63・随后 `1·27` 一路到底＝真到位
```

三条结论，按你的可证伪判据逐条对：

1. **`f_settle` ⛔ 恒为 14**。实测 `first`＝**15–16**（`f0=14` 后第 1–2 帧）・`median=15`。你预设的「若 `f_settle` 恒为 14 而你在 f=20 取到 zoom=2.4667・那说明缩放根本没走完」这一支**没触发字面形态**，但你的**实质判断成立**：`cam_zoom` 在 df 1..60 区间是**周期 3 振荡**（好-坏-好-好-坏-好…），f=20 落在振荡内，达标率＝该串的密度 **458/720＝63.6%**（口径＝df=1..60・每趟 60 帧・12 趟）——这就是「7/12」的来源，⛔ 任何"竞态""时序抖动"式的额外解释。
2. **甲按字面写会失手**：`从 f_settle+1 起量` 那一帧（＝`first`+1）在 **3/12 趟仍然 ≥1e-3**（dev＝1.466667／1.533333／1.533333 zoom 单位）・见 `E|RUN|…甲取 f_settle+1 那帧`；而 `k2` 口径（min 15／max 18）同样落在振荡里。**门槛必须 ≥3 帧连续达标**：`k3 ≡ k5 ≡ k10`＝74–78，说明一旦连续 3 帧达标就再没坏过（`last_bad`=73–77・正好在 `k3` 前一帧）。
3. **稳定到位的真值是绝对帧 74–78**（＝`f0+60..64`）・比现在的 `f=20` 晚 **54–58 帧**。另外三档（`0p75`／`0p5`／`0p375`）逐趟 `bad_frames=0`・`last_bad=-1`・`dev_at_f_w` 全 0.000000・达标 **12/12**——它们**一次到位**，没有振荡。所以这是 `z=1p0`（目标 zoom=1.0＝初始 3.0 收敛下来的那一档）独有的形状。

据此我要的裁定（⛔ 我自定）：

- **甲′（我建议的改法）**：轮询到「连续 **K≥3** 帧 \|cam_zoom.x − target\| < 1e-3」的首帧记为 `f_settle`・从 `f_settle+1` 起量・并打 `PR-0|SETTLE|z=…|f_settle=N|K=3|verdict_of_settle=…`。代价＝档 1 判据点从 f=20 推到 ~78，`--quit-after` 与整趟时长要跟着放宽（现在 f=440 已是上界・装得下）。
- **乙（归一化 `w_meas / cam_zoom`）**：在 `z=1p0` 上它把「没到位」变成「除完之后正好等于 32・永远绿」——`w_meas = 32 × cam_zoom.x` 是恒等式，除以 `cam_zoom.x` 后恒等于 `w_expect`（基数＝屏幕像素・⛔ 世界像素）・**该判据在此档下无信息量**（可自证：`grep -c 'dev=0.000000' 恒等推演`）。我不推荐。
- **维持原判据（不动）**：把 `z=1p0` 的 7/12 当**已知量具行为**入册・命中率写进交付件时点名「＝ f=20 落在周期 3 振荡串里的比例 458/720＝63.6%（基数＝df 1..60・12 趟）・⛔ 竞态」。

## ■三 SUMMARY 口径：你引的 `red=0` 行是 PC-1 的字段，⛔ PR-0 的汇总漏了账

先给盘上凭据（`_tmp/s46_zoom128__run82.log`・行号＝磁盘现读）：

```
379:Z|PC1-SUMMARY|z=1p0|f=0|n=37|red=0      ← 你引的「red=0」形态在此族（PC-1・每档 3 条＝12 条）
857:Z|PC1-SUMMARY|z=0p375|f=0|n=37|red=0
1353:K|PR-0|W|z=1p0|f=20|…|dev=46.933594|…verdict=RED   ← 镜像（旁证）
335:Z|PR-0|W|z=1p0|f=20|…|dev=46.933594|…verdict=RED    ← 正典
1369:K|PR-0|SUMMARY|PASS=7|RED=1|NA=8|…                 ← PR-0 的汇总・已经报 RED=1
```

即：**run82/84 的 PR-0 汇总并没有把 RED 记成 0**，`red=0` 那 12 行属于另一检查项 PC-1（字段名同为 `red`・语义＝该 id 集在当前帧的 RED 枚数・与 PR-0 无涉）。你算出的 **7/12 这个数我复核为对**；「每档 SUMMARY 只统计自己那一档・拿末行当全场」这条**归因**我不接（凭据如上・SUMMARY 行数=1・`grep -c 'PR-0|SUMMARY'` 于 run83/84/85 均＝1）。

不过你点的**裸 grep 会超数**是真的，量级如下（`_tools/s46_zoom128/red_table_scan.py`・`92020170`・件集＝全部 `_tmp/s46_zoom128__runNN.log` 27 份・Z 通道单计＝正典）：

| 口径（显名）・趟集 | 趟数 | 有 RED 的趟 | k/n | RED 行合计 | 裸 grep 判色字段合计 |
|---|---|---|---|---|---|
| 全部 runNN 文件（含自检趟 101–104） | 27 | 12 | **12/27** | 12 | 522 |
| 同档 `hero_arm=C0` | 18 | 10 | **10/18** | 10 | 377 |
| 同档 `hero_arm=A`（run74／80／46／49／52） | 5 | 1 | 1/5 | 1 | 94 |
| 同档 `hero_arm=B` | 3 | 1 | 1/3 | 1 | 34 |
| `hero_arm` 现扫不出（run44・早于 `K|RUN|` 带该字段） | 1 | 0 | 0/1 | 0 | 17 |
| 你指的批次 run74..85（**混档**） | 12 | 7 | **7/12** | 7 | 258 |
| run74..85 中 `hero_arm=C0` | 10 | 6 | 6/10 | 6 | 215 |

档分布：RED **全部落在 `z=1p0`**（其余三档 0 枚・27 趟一致）。裸 grep 之所以是 258 而不是 7：双通道 ×2 ＋ 其它检查项自带同名字段（`K|FMT`／`K|VERDICT-ALL`／`K|PC-1|汇总`）＋ 散文行写了字段名；**26/27 趟**裸 grep 数 > 真 RED 数，最坏 run101＝裸 23 vs 真 0（那 23 枚全是我上一版 ALL 行的散文污染・已修・见下）。

你要求的「每趟末尾加一行全档汇总」我落了，并且被自己的量尺抓出两个坑、修到第三个才干净：

- `K|PR-0|SUMMARY|ALL|run=104|hero_arm=C0|red_rows=1|pass_rows=7|na_rows=8|verdict_rows=8|同档批次=10/18(hero_arm=C0・本趟含在内)|全档跨度=12/27(全部 runNN 文件・其中 hero_arm 无法现扫=1・⛔ 与同档数混读)|…截至本行已落盘的判色字段裸 grep＝19 枚・…本刀 PR-0 散文污染=0…`（`_tmp/s46_zoom128__run104.log:1373`）
- 去重说明、⛔ 拿几条 PASS 行代全场、宣布无 RED 必须同时给 `red_rows=0` 与同档批次 k/n，都写进了同一行的字段串里。
- **坑 1・污染了量尺**：run101 那版 ALL 行自己写了 `verdict=RED` 字面量，导致「按你要的命令扫这份 log」得 1・真值 0。改法＝散文里 ⛔ 出现该 ASCII 字面量（写成「判色字段（字段名＝verdict・后跟半角等号）」），run102 起 `散文污染=0`。
- **坑 2・⛔ 可粘贴的命令**：我先写的是 `grep -c '^Z\|PR-0.*verdict='`，BRE 里 `\|` 是「或」而非字面竖线・命令跑出来是错的。现正典串＝`grep -c '^Z|PR-0.*verdict=' 于本 log（BRE 里竖线是字面量）`。
- **坑 3・流中段数 ≠ 终值**：ALL 行落在 `K|FMT`／`K|VERDICT-ALL` 之前，它报的 19 是「截至本行」。为此加了 log **末行** `K|GAUGE-FINAL`・并让 ALL 行前向引用它（命令原文只在末行出现一次・以免二次污染）：

```
K|GAUGE-FINAL|run=104|本行落盘前裸 grep 终值=21|PR-0 数据行(双通道)=16|Z 通道单计=8|其它检查项自带同名字段=5|本刀 PR-0 散文污染=0(此项必须=0)|安全量尺命令＝grep -c '^Z|PR-0.*verdict=' 于本 log（BRE 里竖线是字面量）・本行自身因写了命令串再加 1 枚・故本行落盘后整份 log 裸 grep＝22（本行为 log 末行・其后无行）
```

实盘对账（同一条命令现扫 run104）：`grep -c 'verdict=' → 22`・`grep -c '^Z|PR-0.*verdict=' → 8`・`grep -c '^Z|PR-0.*verdict=RED' → 1`・与行内预告的 22／本行落盘前 21＋1 自洽。run101–104 四趟逐趟数：red 0/1/0/1・pass 8/7/8/7・na 8/8/8/8・safe 8/8/8/8。

## 追讨 3・探针漂移对 churn 可比性的影响 ＋ 钉种子重跑

**书面说明**：21:22:27 那次漂移是 `_tools/s46_zoom128/zoom128_probe.gd`（`4ccfb8e8`/36 556/LF 804 → `f92e97dd`/40 587/LF 884・22:12:50），改动面＝逐帧 trace 观测行 + `%.4f`→`%.6f` 打印位数（基数律）・**该件只在 `-s` 独立脚本入口跑**，⛔ 进 `--quit-after` 主路径・⛔ 进地图生成。churn 路径真正加载的是 `game_main.gd`／`player.gd`／`assets.gd`／`validate.gd` 四枚（现扫身份见上表・其中 `assets.gd 0056ac94`@21:38:59・`validate.gd f139329d`@21:52:41——你表里的 `e4ccbed6`@21:40:34 已被我这轮白名单落地覆盖，请以此为准）。所以「探针漂移」对 E1 指纹的**先验影响＝0**；下面是实测。

**重跑**（`churn_pinned_seed.py`・`4db5f19f`・`SMOKE=1 SMOKE_META_FINGERPRINT=1`（⛔ `SMOKE_META`）・`--quit-after 3200`・种子序列 12345,12345b,777・⛔ 每趟前 `rm -f _smoke_*.cfg`（硬约束）・`_tmp/s46_zoom128__churn_master.log`（`513eaf0c`））：

```
C|RUNEND|tag=c1_12345|rc=0|seconds=24.4|fp_lines=1|fp_join_md5_8=c2969180|[ERR]=0|ok=false=0|script_err=0|validate_problems=0
C|RUNEND|tag=c2_12345b|rc=0|seconds=24.2|fp_lines=1|fp_join_md5_8=c2969180|…同上全 0
C|RUNEND|tag=c3_777|rc=0|seconds=24.2|fp_lines=1|fp_join_md5_8=e166dba1|…同上全 0
C|VERDICT|同种子逐字全等＝OK・探针漂移未带跑指纹・口径＝对每趟 log 的全部 `[SMOKE-META] … fingerprint` 行按行序拼接取 md5_8（含枚数）・趟对=c1_12345↔c2_12345b|c2969180↔c2969180
C|VERDICT|换种子确实变指纹＝OK・种子在绑・⛔ 若此项为 RED・则上面的「同种子全等」是常量假象・对照趟=c3_777
C|CROSS|件数=3・样件=s43_fp_post_12345.log・该件 fp_join_md5_8=c2969180・本刀趟 1 同种子=c2969180・只报数不判等
```

三个要点：① 同种子两趟指纹**逐字全等**，且与 s43 收官基线 `s43_fp_post_12345.log` **同值 `c2969180`**——即 21:22→22:12 的探针漂移、以及 `assets.gd`／`validate.gd` 两枚的改动，**没有搬动 E1 指纹**（churn 可比性成立）。② 换种子（777）确实变成 `e166dba1`，所以「全等」⛔ 常量假象。③ **混杂项披露**：本刀 ⛔ 清档，`_smoke_codex.cfg` 在三趟间由 `25a93dd7`(21:55:06) 变到 `50d17d16`(22:27:51)（只有换种子那趟把它写了），与 `s43_gate_post.sh:16` 的「每趟前 `rm -f $ISO/_smoke_*.cfg`」不同源；c1↔c2 的 `cfg_before` 相同，故同种子全等项不受影响，`C|CROSS` 只报数不判等即为此。

另：⛔ 拿 LF／字节数当趟间可比性尺——`[SMOKE-STALL]` 是**墙上时钟**触发（`scripts/game_main.gd:632/638`・`_stall_t > 8.0` 且敌人未清空），run85 单跑 0 条而 run80–84 各 38 条，一趟能多出 38 行、把 LF 差冲成 +42。可比性只认「身份三元组 + 判据帧序列」。

## 探针身份链（run44 → 本次・现扫・供你比对漂移表）

```
run44 11978949/32 849 → run45 4ffe10b4 → run46 cb611d78 → run47 bc877495 → run48–50 fa833255/35 527/LF 794
→ run51–52 ea0ffb07/35 668/LF 795 → run53 bca1f402/35 670/LF 795 → run72/74–79 4ccfb8e8/36 556/LF 804
→ run80–85 0609b3d3 → （22:12:50 收尾轮）f92e97dd/40 587/LF 884 → 自检趟 run101–104 均 f92e97dd
```

即：run101–104 与 run80–85 ⛔ 同一探针身份（`f92e97dd` vs `0609b3d3`），跨这两段比 `dev`／`verdict` 时请把它当已知混杂项。

## 本段落盘清单（⛔ 动 scripts／scene／resources・⛔ commit／push・⛔ 刷 `SPR21-FROZEN.md5`）

```
_touch|_tools/s46_zoom128/s46_zoom128_probe.py（ALL 行去污染＋命令串改正＋GAUGE-FINAL 末行・9ff96d58）
_new |_tools/s46_zoom128/red_table_scan.py（92020170・只读）
_new |_tools/s46_zoom128/settle_1e3_scan.py（4633fcbd・只读）
_new |_tools/s46_zoom128/churn_pinned_seed.py（4db5f19f）
_log |_tmp/s46_zoom128__run101..104.log・__churn_master.log・__churn_c1_12345/c2_12345b/c3_777.log
_log |_tmp/s46_zoom128__trun_b2_r00..r12.log・__trun_b2_report.log・__settle_1e3.log・__red_table.log
```

待你裁的三件：① 甲′（K≥3 连续达标才算 `f_settle`）／乙／维持原判据——我 ⛔ 自定；② `f92e97dd` 探针件要不要进 S45 收官冻结表（我 ⛔ 手刷）・你表里 `validate.gd` 的值请改登 `f139329d`；③ run101 的散文污染账（红→绿之间那一趟）按血账还是按自检趟入册。


## 追讨 1・你扫的「未登记 6」逐枚对账（我这边 4 ＋ ②字面加载点 2 ＝ 你的 6）

现扫身份（扫描时刻＝12-09 22:37:59・口径＝md5-8／字节／LF／mtime）：

```
ID|_tools/s46_zoom128/gate_asset_registry.py|md5-8=78c82918|bytes=12658|LF=245|mtime=12-09 21:42:16
ID|_tmp/s46_gate_asset__run1.log|md5-8=cf266f0f|bytes=7245|LF=125|mtime=12-09 20:29:42
ID|_tmp/s46_gate_asset__run2.log|md5-8=76baaf5c|bytes=6974|LF=124|mtime=12-09 21:42:32
ID|_tools/s46_zoom128/validate_gate_run2.log|md5-8=0dff60cd|bytes=2782|LF=32|mtime=12-09 21:55:44
ID|_tools/s46_zoom128/validate_gate_run3.log|md5-8=ccbd1106|bytes=3541|LF=36|mtime=12-09 21:58:23
ID|scripts/validate.gd|md5-8=f139329d|bytes=70384|LF=1417|mtime=12-09 21:52:41
ID|scripts/assets.gd|md5-8=0056ac94|bytes=27985|LF=670|mtime=12-09 21:38:59
```

逐枚（判据源＝`_tmp/s46_gate_asset__run2.log:10-12`・锚同回合现读）：

| # | 件 | 归类 | 覆盖在哪一行（现读） |
|---|---|---|---|
| 1 | `generated/cellar_bg.png` | ②字面加载点 | `scripts/menu.gd:40` — `bg.texture = load("res://resources/texture/generated/cellar_bg.png")` |
| 2 | `generated/虫群2.png` | ②字面加载点 | `scripts/assets.gd:12` — `const T_ENEMY2 := preload("res://resources/texture/generated/虫群2.png")` |
| 3-6 | `wpn_shotgun`／`wpn_rifle`／`wpn_railgun`／`wpn_launcher` | ③豁免（本轮按你授权落闸） | 豁免表 `scripts/validate.gd:796-801`（逐枚自带出处）・闸体 `_check_asset_registry()` at `:808`・`run()` 调用序 `:106` |

锚的时效性（「锚失效即断言作废」的现验）・命令原文与同回合输出：

```
$ grep -n "cellar_bg.png" scripts/menu.gd
40:	bg.texture = load("res://resources/texture/generated/cellar_bg.png")
$ grep -n "虫群2.png" scripts/assets.gd
12:const T_ENEMY2 := preload("res://resources/texture/generated/虫群2.png")
```

即我判为「已覆盖」的两枚＝`cellar_bg`（菜单背景・经 `load()` 直接赋纹理）与 `虫群2`（`assets.gd` 顶部 `preload` 常量、经 `T_ENEMY2` 使用）。它们运行时确实被绘制，只是走的是字面加载点而不是 `GEN_NAMES` 查表路径，所以按「①∨②」判绿。若你要把 ② 也强制成「必须登记」，那是**判据变更**・由你裁（我 ⛔ 自改）・代价是这两枚要进 `assets.gd` 表、`validate.gd` 的 `①` 分母从 77 变 79、恒等式行随之改写。

## 追讨 2・白名单已落闸 ＋ 复绿 stdout 现扫 ＋ 冻结表对账

**(a) 四枚 `wpn_*` 有没有在 `SPR21-FROZEN.md5` 里冻结？没有。** 该表是 scripts-only 表、⛔ 任何 resources 行——存在性否定句附命令原文（同回合现扫）：

```
$ grep -c "generated" production/sprint-21/SPR21-FROZEN.md5
0
$ grep -c "wpn_" production/sprint-21/SPR21-FROZEN.md5
0
$ wc -l production/sprint-21/SPR21-FROZEN.md5
39 production/sprint-21/SPR21-FROZEN.md5
```

所以这四枚 png 的指纹⛔ 在任何冻结面上、你 S45 收官手刷时不会碰到它们（⛔ 我手刷、本窗对该表零写・mtime 仍是 `12-08 10:46:06`）。

**(b) 复绿现扫（你要的是 stdout，⛔ 只报结论）**：`_tools/s46_zoom128/validate_gate_run3.log`（`ccbd1106`・21:58:23・口径＝Godot 4.7.2.stable.steam 实跑 `--quit-after`）

```
9:GATE|[INFO] validate: 资产登记闸：盘上 83 ＝ ①GEN_NAMES 77 ＋ ②字面加载点 2 ＋ ③豁免 4 ＋ 真漏网 0 ・恒等=OK・源码 91 份・表内但盘上无 0
10:GATE|[INFO] validate:   豁免明细：wpn_launcher, wpn_railgun, wpn_rifle, wpn_shotgun・宣告但不在本盘上=（无）・票-2 同批但本闸不覆盖=icon・豁免已冗余(该件另有在册/加载点)=（无）
12:COUNT|problems=（正典・数组长度）0・启动自检失败头=（无）・[ERR]=0・ERROR:[validate]=0・✗汇总=0
14:  A problems=0 ：PASS
16:  C 恒等：77＋2＋4＋0 ＝ 83 vs 盘上 83 ⇒ PASS（行内标记=OK）
25:DELTA 归因：本次比 run1 少 4×3=12 行镜像（4 枚漏网转豁免）・多 2 行（豁免明细＋恒等式改写）・⛔ 拿增量当缺陷
```

同一条闸在 churn 主路径里也是绿的：`_tmp/s46_zoom128__churn_master.log`（`513eaf0c`）三趟 `validate_problems=0`・`[ERR]=0`・`script_err=0`。

**(c) `validate.gd` 的值请登 `f139329d`**（你表里的 `e4ccbed6`@21:40:34 已被后续一次闸内自检覆盖：21:52:41 加了「豁免已冗余」检测＝防有人把已有加载点的件也塞进豁免表凑绿）。

**(d) 🔴 更正本件 :198 的一条现扫（append-only・原句 ⛔ 删）**：那句「`git status --porcelain scripts/` 现读只有两行」**不成立**——同命令现扫＝**12 行**（`assets.gd crate.gd game_main.gd game_state.gd hud.gd pickup.gd player.gd prop.gd secret_wall.gd slug.gd validate.gd weapons.gd`）。归因数据：12 枚里只有 `assets.gd`(21:38:59)／`validate.gd`(21:52:41) 落在本窗；`game_main.gd`(09:29:36)／`player.gd`(08:47:22) 的时间戳早于本窗；其余 8 枚 mtime 在 12-05／12-06。与 SPR21 表的关系我另算了一遍（脚本现算・非引用你的数）：**表内 39 枚・35 枚盘上值与表全等・4 枚不一致＝你列的那 4 枚**（`8192729d→0056ac94`／`3c40c29c→7a536120`／`699b63bc→163a94d5`／`402b4c44→f139329d`）。读法＝该表是「12-08 10:46 的工作树快照」、⛔ 对 HEAD 的快照（`git diff --numstat -- scripts/` 现扫 12 枚合计 **+2294／−348**・命令＝上面那条＋`python` 逐行求和・22:38 现算（同回合）。🔴 本行 22:38 初稿我写的是「+2223/−347」＝**口算错**、非盘上值・此处按现扫数订正（同一行内改・改前值留此备考））。对你手刷的净影响：**要改的就是那 4 行，其余 35 行 ⛔ 动**；另请注意 `scripts/game_main.gd` 有 CRLF 警告（`warning: in the working copy of 'scripts/game_main.gd', CRLF will be replaced by LF the next time Git touches it`）——该件盘上 CR＝LF＝10 756・`md5 -sum` 与 `git` 眼里的内容**不同**，手刷时以 `md5sum` 现扫值为准，别用 `git cat-file` 的值。
