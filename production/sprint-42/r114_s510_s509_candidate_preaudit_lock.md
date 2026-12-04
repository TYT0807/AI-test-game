# R114 s510 s509 候选预审清册锁 + 四条机检落地实测

> 本站唯一生产动作＝写本报告一件：13 件候选零复制、零落位、零 mkdir、零注册、零接线。
> 硬前置件只落 `_tools/`（现算枚举顶层 AGENTS.md,README.md,production,project.godot,resources,scene,scripts,tools；`_tools` 在面内＝False）：`s510_派单_R114_s509复元后候选预审清册与四机检.md` sha256=`b43ea0abf1635a135e27de175ecb91167e2e9cfd7b74a2737b46a7d8733dfe5d`／19390 字节／141 行／CR=0；侧挂 `s510_派单_R114_s509复元后候选预审清册与四机检.pin.txt` 7259 字节／55 行／CR=0。

## §0 双列印口径（🔴 先于任何断言印出；只印 station 单格即 FAIL）

```text
CALIBRE prior=E54 files=483 window=pre_land verdict=RED
CALIBRE station=E55 files=482 window=pre_land verdict=GREEN
CALIBRE prior=E55 files=483 window=post_land verdict=RED
CALIBRE station=E56 files=482 window=post_land verdict=GREEN trivially_true_pre_land=not_evidence
```

- pre_land 两格＝本车开跑、任何写盘之前现算；post_land 两格＝本报告落盘之后现算。两格同为 station 口径时仍分两行独立实测，不并条（裁语 1 落地）。
- 落盘把枚举总量顶高 1 格：RAW 现算 537→538，于是同批排除集整体 +1：post_land E54=484／E55=483／E56=482。派单 §A 算术声称 E54=484／E55=483／E56=482（值由解析入表，非源内字面）一事，本站只与自己的现算比，不引它当尺。
- 落盘前 E56 与 E55 差 0 属平凡真：s510 槽位在盘现算=True；排除一条不存在的路径恒不改变计数 ⇒ E56 只以 post_land 实测出现且挂 `trivially_true_pre_land=not_evidence`，不升主口径（裁 1）。
- 主口径维持 E55（pre_land 现算 482）；E54（现算 483）作红格反证并列印出。

## §1 六格基准复现（派单 §〇 声称 vs 本站现算；尺子＝s508 candidate 的 `protected_snapshot`）

| 口径格 | 排除集元数 | 现算 | 派单声称 | 判定 | 三键现算（派单声称） | 窗口 |
|---|---|---|---|---|---|---|
| RAW | 0 | files=537 | 537 | 等 | agents=True import=135 uid=39（声称 agents=True import=135 uid=39） | window=pre_land |
| E54 | 54 | files=483 | 483 | 等 | agents=True import=135 uid=39（声称 agents=True import=135 uid=39） | window=pre_land |
| E55 | 55 | files=482 | 482 | 等 | agents=True import=135 uid=39（声称 agents=True import=135 uid=39） | window=pre_land |
| E56 | 56 | files=482 | 482 | 等 | agents=True import=135 uid=39（声称 agents=True import=135 uid=39） | window=pre_land |
| E53 | 53 | files=484 | 484 | 等 | agents=True import=135 uid=39（声称 agents=True import=135 uid=39） | window=pre_land |
| E52 | 52 | files=485 | 485 | 等 | agents=True import=135 uid=39（声称 agents=True import=135 uid=39） | window=pre_land |

- 算术自洽（现算，非引用）：RAW 537 − E54 元数 54 = 483；RAW 537 − E55 元数 55 = 482。`excl-all-on-face`：E54 在面 54/54、E53 在面 53/53、E52 在面 52/52；六格空排除合计 0 件、面外名单 空集。
- `EXCLUDED_FIFTY_FOUR` 定义在 candidate:737—792，元数现算=54（含 s508 报告、不含 s509 报告）；`EXCLUDED_FIFTY_THREE` 在 candidate:793 由 `FIFTY_FOUR - {OUTPUT_REL}` 派生，元数现算=53；`E54 △ E55` 对称差现算=['production/sprint-42/r114_s509_s508_protected_face_restoration.md']（恰 s509 报告一件）。
- `OUTPUT_REL`（candidate:324）现算=production/sprint-42/r114_s508_s507_independent_review_lock.md；本站槽位 production/sprint-42/r114_s510_s509_candidate_preaudit_lock.md 由 §0 post_land 承担，与 s508 那格的 OUTPUT_REL 不同件，别混。

## §2 13 件 × 六栏清册（①②③④⑥ 全部现算；⑤ 按裁语甲照登并做四道现算校验）

| ID | ① 源件 sha16／字节（现算｜派单｜票面） | ② 落点（票面现算） | ③ 落点在盘／父目录在盘 | ④ 严格引用 | ⑤ 门控 n | ⑥ 冻结面触碰（现算） |
|---|---|---|---|---|---|---|
| A01 | `86e1e9ce05563287`／79424 ｜`86e1e9ce05563287`／79424｜`86e1e9ce05563287` ｜三源全等 | `resources/audio/boss-start.wav` | False／True | 0 | 2 | assets.gd、boss.gd（点名 2 件、冻表内 2 件） |
| A02 | `e9842c631616a1aa`／19448 ｜`e9842c631616a1aa`／19448｜`e9842c631616a1aa` ｜三源全等 | `resources/audio/coin.wav` | False／True | 0 | 2 | assets.gd、pickup.gd（点名 2 件、冻表内 2 件） |
| A03 | `b9ca8af4b527800e`／44144 ｜`b9ca8af4b527800e`／44144｜`b9ca8af4b527800e` ｜三源全等 | `resources/audio/door.wav` | False／True | 0 | 1 | 无（票面技术状态现算=待裁，非无冲突） |
| A04 | `173324f1b2ccfece`／14156 ｜`173324f1b2ccfece`／14156｜`173324f1b2ccfece` ｜三源全等 | `resources/audio/footstep.wav` | False／True | 0 | 3 | assets.gd、player.gd（点名 2 件、冻表内 2 件） |
| A05 | `4ac3078cd0cf27f4`／28268 ｜`4ac3078cd0cf27f4`／28268｜`4ac3078cd0cf27f4` ｜三源全等 | `resources/audio/heavy-hit.wav` | False／True | 0 | 2 | assets.gd、player.gd（点名 2 件、冻表内 2 件） |
| A06 | `75a4c2e4f5625243`／15920 ｜`75a4c2e4f5625243`／15920｜`75a4c2e4f5625243` ｜三源全等 | `resources/audio/light-hit.wav` | False／True | 0 | 2 | assets.gd、slug.gd（点名 2 件、冻表内 2 件） |
| A07 | `42e94faef6da7c88`／24740 ｜`42e94faef6da7c88`／24740｜`42e94faef6da7c88` ｜三源全等 | `resources/audio/perfect-parry.wav` | False／True | 0 | 2 | player.gd（点名 1 件、冻表内 1 件） |
| A08 | `1b915d825c7db8b6`／57374 ｜`1b915d825c7db8b6`／57374｜`1b915d825c7db8b6` ｜三源全等 | `resources/audio/upgrade.wav` | False／True | 0 | 2 | assets.gd、game_main.gd（点名 2 件、冻表内 2 件） |
| T01 | `4d1eca114c6d0782`／842 ｜`4d1eca114c6d0782`／842｜`4d1eca114c6d0782` ｜三源全等 | `tools/attack_timeline/approved/recipes.json` | False／False | 0 | 2 | attack_tell.gd、data.gd（点名 2 件、冻表内 2 件） |
| T02 | `6dc7bbf14dd29697`／381 ｜`6dc7bbf14dd29697`／381｜`6dc7bbf14dd29697` ｜三源全等 | `tools/attack_timeline/approved/report.json` | False／False | 0 | 2 | 无（现算点名 0 件） |
| V01 | `e74622677851091c`／56514 ｜`e74622677851091c`／56514｜`e74622677851091c` ｜三源全等 | `resources/vfx/coin-collect.png` | False／False | 0 | 3 | assets.gd、pickup.gd（点名 2 件、冻表内 2 件） |
| V02 | `74bb2fe695ea4ba7`／16678 ｜`74bb2fe695ea4ba7`／16678｜`74bb2fe695ea4ba7` ｜三源全等 | `resources/vfx/crit-hit.png` | False／False | 0 | 3 | assets.gd、slug.gd（点名 2 件、冻表内 2 件） |
| V03 | `3dc02bb9aefc282a`／48248 ｜`3dc02bb9aefc282a`／48248｜`3dc02bb9aefc282a` ｜三源全等 | `resources/vfx/heavy-cleave.png` | False／False | 0 | 3 | assets.gd、game_main.gd（点名 2 件、冻表内 2 件） |

- 现算汇总（三数一律现算）：**`landed=0`／`referenced=0`／`gates_needed=29`**（派单声称 0／0／29；逐件公式 2+2+1+3+2+2+2+2+2+2+3+3+3=29、本站逐行重算 29；门控名去重后仍 29）⇒ 三数全等。
- 栏④ 扫面现算：`scripts/`=72、`scene/`=1、`resources/`=258 ⇒ 合计 331 件全量逐行读（派单声称 [72, 1, 258]；⛔ 只读白名单扩展名后当作扫全）；13 件命中行合计=0；明细=空集。
- 栏① 独立性：13 件源件在 `production/sprint-42/r114_showcase/` 现算存在=13/13；sha16 与派单、票面三源全等=13/13；字节全等=13/13（票面 SHA 列为第二独立源）。
- 栏② 独立性：落点全部由票面「源文件／建议落点」列的第二路径现算取，与派单照登值逐件比对 ⇒ 等=13/13。
- 栏⑥ 独立性：点名集合另从 `r114_s451_static_work_orders.md`「条件化文件／函数」列现算 `scripts/([a-z_]+\.gd)`，与派单点名逐件比对 ⇒ 等=13/13；点名总数 21 件中落在冻表 35 条内的合计=21 件。
- 栏⑤ 照登＋四道现算校验：前缀＝本行 ID 小写（不合 0 条）、全局不重名（去重后仍 29，改名 0、合并 0）、撞名扫描（s508 candidate 1 件／s509 车 1 件／`scripts/*.gd` 38 件，命中 0／0／0）、A03 例外 ⇒ 派单 §E-3 的「三处全 0」已复现=True。
- 门控名在盘上的唯一来源＝派单 §C 表体第 6 列，运行时反引号提取，得 29 个名字（本站三件源内无字面门控名）；另处只出现在本站自己的草稿探针 {"_s510_draft_probe.py": 0, "_s510_draft_probe.txt": 0, "_s510_draft_probe2.py": 0, "_s510_draft_probe2.txt": 0, "_s510_draft_probe3.py": 0, "_s510_draft_probe3.txt": 0, "_s510_draft_probe4.py": 0, "_s510_draft_probe4.stdout.txt": 0, "_s510_draft_probe4.txt": 0, "_s510_draft_probe5.py": 0, "_s510_draft_probe5.stdout.txt": 0, "_s510_draft_probe5.txt": 0, "_s510_draft_probe6.py": 29, "_s510_draft_probe6.stdout.txt": 29, "_s510_draft_probe6.txt": 29}，属草稿自我引用，不构成重名。

## §3 四条已知坑处置实测（派单 §D）

- D-1 裸 stem 反证：A04 落点名 `footstep.wav` 若走裸 stem，现算命中 **1 个文件／3 次出现**（派单声称 1／3）：`resources/audio/sfx_footstep.wav.import`:6（path="res://.godot/imported/sfx_footstep.wav-9fa8ea1e3fe23a4c30bef7ab1eee8fe8.sample"）;`resources/audio/sfx_footstep.wav.import`:10（source_file="res://resources/audio/sfx_footstep.wav"）;`resources/audio/sfx_footstep.wav.import`:11（dest_files=["res://.godot/imported/sfx_footstep.wav-9fa8ea1e3fe23a4c30bef7ab1eee8fe8.sam）。该件本身在保护面内（`resources/` 枚举，命中件在面 1/1），故门控 ⛔ 写它；本站栏④ 走边界式正则后 A04 严格命中=0。
- D-2 落点父目录：`parent_missing=True` 现算 **5** 件（派单声称 5）：T01→tools/attack_timeline/approved/recipes.json、T02→tools/attack_timeline/approved/report.json、V01→resources/vfx/coin-collect.png、V02→resources/vfx/crit-hit.png、V03→resources/vfx/heavy-cleave.png。裁＝只登记不建目录 ⇒ 本站 mkdir_prod 实测=0、mkdir_other=1（§7），栏③ 的「落点在盘 False」本身即断言。
- D-3 冻结面分母：由 `SPR21-FROZEN.md5` 当场解析得 **35** 条（派单声称 35）、全为 `.gd`=True、重复条目=0 ⇒ `freeze-denominator-live` 三格（解析 35＝所印 35＝声称 35）。工作树对清单实文件重算=22 OK／13 FAILED（派单 22／13；FAILED 现算名单=assets.gd、attack_tell.gd、boss.gd、data.gd、dungeon.gd、game_main.gd、game_state.gd、hud.gd、menu.gd、player.gd、shop_stand.gd、slug.gd、validate.gd）；`scripts/*.gd` 实数=38（派单 38）、未入表=3 件（answer_director.gd、faceless.gd、merchant_ledger.gd）。
- D-3 对 HEAD：`git show HEAD:production/sprint-21/SPR21-FROZEN.md5` 现算=34 行（派单 34）、disk-only=scripts/attack_tell.gd（多出的一件=scripts/attack_tell.gd）、head-only=空集、共同路径=34 条，其中 md5 不同=10 件（assets.gd、boss.gd、bullet.gd、data.gd、game_main.gd、game_state.gd、player.gd、slug.gd、validate.gd、weapons.gd）、相同=24 件。
- D-3 尾格（行文数 vs 现算，只登记不修）：`AGENTS.md` 点名行 [62, 68, 70]，现算行文数字={"62": ["34"], "68": ["21", "21", "5", "34"], "70": ["2026", "11", "18", "25", "24", "10", "10", "33"]}；本站现算 冻表=35、OK/FAILED=22/13、`scripts/*.gd`=38 ⇒ 行文三组数全部过期。AGENTS 在保护面内（agents 枚举现算=True），改它属换面。
- D-4 逐件列名出处（现算定位 vs 派单 `grep -n` 坐实）：票面表头行=22（声称 22）、ID 行=24—36 共 13 行；施工单表头行=13（声称 13）、ID 行=15—27 共 13 行；A03 施工行=17（声称 17）⇒ 「无任何报告逐件列名」前提不成立。本站真增量＝栏③④⑤⑥ 四栏新增 ＋ 栏① 逐行现算比对；ID 列属照登，本报告不自称首次逐件列名。

## §4 四条机检落地取证（派单 §B-1…B-5，全部对靶面现跑）

- B-1 M-1 靶面：candidate 第 2545 行打印串含字面 `protected=`（该行格式符现算=4，无一映射 protected）、第 2546 行实参为条件字面量；源内 `protected=数字` 现算命中 **42** 行（派单声称 42）。s509 车第 57／58 行为模块级数字字面量，全文引用计数 PROTECTED=16 ＋ BROKEN=8 ＝ **24**（派单声称 24）；观测值兜底行现算命中=[705, 706, 707, 708, 709]，即派单点名的假绿机制（本站缺测即记 FAIL，⛔ 补默认）。
- B-1 本站自证（现扫自身三件源）：face 数字字面命中={"s510_check_preaudit_lock_static.py": [], "s510_preaudit_lock_candidate.py": [], "s510_preaudit_lock_car.py": []}、白名单字面字符类=0、`protected=数字`=0、观测值 setdefault 兜底=0。期望值一律由派单 §〇／§C／§G 解析后再与现算 assert；口径数由 `protected_snapshot()` 当场算：RAW:538 E54:484 E55:483 E56:482 E53:485 E52:486。
- B-2 M-5 靶面：绿证 3 第 51 行＝`WRITEPORT stage=apply delete_prod_other=0 delete_repo=1 delete_target=1 mkdir_other=1 mkdir_prod=0 outside=0 prod_other=0 pyc=`；s509 报告体第 78 行已是渲染期快照、第 79 行自纠旧措辞。本报告写口格取 `stage=apply` 终值（§7 第 2 行），渲染期快照另立一行并显式带 `stage=render_snapshot`，⛔ 裸写数字。
- B-3 M-6 靶面：绿证 3 内 `CAR-SHA256=` 现算终值行=0（散文行=[]，车第 652 行只把它写进台账措辞）；派单 §F 点名的五名 `car-sha-pinned`／`face-window`／`hygiene-single-source`／`freeze-denominator-live`／`excl-all-on-face` 在 s508 candidate 与 s509 车内登记态现算命中=0、散文态行号={"car-sha-pinned": [652], "excl-all-on-face": [], "face-window": [], "freeze-denominator-live": [], "hygiene-single-source": []} ⇒ 全新名，与绿证 3 既有 32 条 `^CHECK` 断言名逐条比对无撞名。本站绿证已加 `CAR-SHA256=<64 hex>`，车体现算 sha256=`95e83ba88e3215899d54957bbdac5e3612df007e25520a782514693a6a575137`。
- B-4 M-7×M-3 靶面：对现行 s509 报告体跑宽闸 `(?<![A-Za-z])(\w*face|old_exclusion|files)=(\d+)` 现算命中 **13** 处（行 [10, 11, 12, 31, 32, 44, 45, 46, 50, 84]），其中同行与前行均无 `window=` 标签 **10** 处；该报告全文含 `window=` 的行=1 ⇒ 旧报告按本站口径必红（已封件，只登记不回填）。词表四格 `apply_whole_self`／`apply_whole_prev`／`post_land`／`clear_slot` ＋ §A 自订字面 `pre_land`（见 §8）。
- B-4 本报告自证（对正文自己跑同一把宽闸，数字取渲染不动点、非写死）：带 face/files 数值的散文行现算 10 处（§9 检查项回显属引文、另计不参与该尺），其中同行与前行均无窗口标签的行=空；奇星号成对违例行=空；未渲染格式符行=空。四格用法：§1 用 `apply_whole_self`、§0 用 pre_land 与 post_land、§7 用 `apply_whole_prev`（绿证 3 那组），clear_slot 用于槽位格。
- B-5 M-8 靶面：现闸两份拷贝现算定位＝apply 腿行 [475]（`finditer` ＋ `str(PROTECTED)` 白名单）、dry 腿行 [853]（数字烤死在字符类，不走常量）；派单声称 [475, 476]／853 ⇒ 行号复核命中。窄/宽对照复算：窄=3 处（行 [44, 46, 84]）、宽=8 处（行 [31, 32, 44, 46, 50, 84]），宽多出的行=[31, 32, 50] ⇒ 反证面列此前确实不受该闸保护，且只放宽正则不改白名单会把合法的 484 误红。
- B-5 本站落地：apply 腿与 dry 腿共用同一个 `face_hygiene()` 与同一个口径字典（键→值全部由 `protected_snapshot()` 当场算）；本车源内行首 `def face_hygiene(` 定义数=1（尺子自身免疫：只数顶格 def，计数语句自己那行永不入数）、face 白名单字面字符类=0、face 数字字面={"s510_check_preaudit_lock_static.py": [], "s510_preaudit_lock_candidate.py": [], "s510_preaudit_lock_car.py": []} ⇒ `hygiene-single-source` 与 `no-face-literals` 双闸同绿。

## §5 三项裁定落地（派单 §E）与附裁

- 裁 1 E56 不升主口径：主口径 E55（pre_land 现算 482），E54（现算 483）作红格反证并列印；E56 只以 §0 的 post_land 实测出现，出现即挂 `trivially_true_pre_land=not_evidence`。
- 裁 2 栏⑥ 分母取现算：本报告分母一律 35（由文件当场解析，⛔ 写死 34 或 35、⛔ 引用 AGENTS 行文数）；`AGENTS.md` 点名行 [62, 68, 70] 的数字只作登记（§8）。
- 裁 3 门控名甲案：逐件原样保留（改名 0、合并 0），`gates_needed=29`；唯一例外 A03 只留 1 条且栏⑥ 印「无（票面技术状态现算=待裁，非无冲突）」——给它接入门等于替作者填票。
- 附裁（站内不清盘）：本站零删除、零清理；留盘实测 `s509_car_runtime_*`=33（派单 33）、`s509_review2_*`=17（派单 17）、`s508_car_runtime_*`=5、`s507_car_runtime_*`=5（派单各 5）；站点 `*.lock` 现算=[".s510_preaudit_lock.lock"]（派单声称本趟前 0）；草稿探针留盘=_s510_draft_probe.py,_s510_draft_probe.txt,_s510_draft_probe2.py,_s510_draft_probe2.txt,_s510_draft_probe3.py,_s510_draft_probe3.txt,_s510_draft_probe4.py,_s510_draft_probe4.stdout.txt,_s510_draft_probe4.txt,_s510_draft_probe5.py,_s510_draft_probe5.stdout.txt,_s510_draft_probe5.txt,_s510_draft_probe6.py,_s510_draft_probe6.stdout.txt,_s510_draft_probe6.txt，加 `s510_measure_view.json` 现算 dump 一并留给复核。

## §6 复现顺序实测（派单 §F 步骤 1—4；红项原样登记，⛔ 改写成绿）

- 步骤 1（只读起点）：`python _tools/spr42_r114/s508_s507_independent_review_lock_candidate.py --self-test` → **RC=1**，终行登记＝`S508-REVIEW-LOCK-FAIL protected-count:(484, True, 135, 39)`。本站报告在盘顶 1 格属设计如此，此红为链式口径而非内容漂移。
- 步骤 2：`python _tools/spr42_r114/s508_check_s507_independent_review_lock_static.py` → **RC=1**，命中行＝`FAIL protected-counterproof:current=(484, True, 135, 39) old=485`。该行 old 值=485，与本站 §1 现算 E52=485／E53=484／E54=483 一并登记（s508 站把派单 §F 声称的 old=484 烤进源内属 M-1 旧账，非本站修对象）。
- 步骤 3：s510 车 `--self-test` → `--check`（RC=0、`GENERATOR-CHECK MATCH drift=0`；派单期望 RC=0／drift=0）→ `--apply`。argparse 面现算=["apply", "approval", "check", "list", "reseal", "self-test"]，派单允许面=["apply", "approval", "check", "list", "reseal", "self-test"]；三件源内禁口 `--dry`／`--out` 的 add_argument 计数现算={"dry": 0, "out": 0}（派单上限每口 0）。
- 步骤 4：绿证 `^CHECK` 口径延用 rollback-exempt（绿证 3 里含 rollback 的断言名现算=0 条，豁免后其余全 OK）；派单 §F 点名的五条新断言 `car-sha-pinned`／`face-window`／`hygiene-single-source`／`freeze-denominator-live`／`excl-all-on-face` 全在本趟实跑，同现于绿证与 §9。
- 行号指针复核（派单点名的每个 `件:行号` 逐条坐实）：共 23 条，现算命中=23、不命中=空集。

## §7 写口与红线自证

- 渲染期快照（非封版终值，行内显式带标签）：`WRITEPORT stage=render_snapshot delete_prod_other=0 delete_repo=0 delete_target=0 mkdir_other=1 mkdir_prod=0 outside=0 prod_other=0 pyc=0 repo=11 target=0 events=open,os.mkdir`。
- 封版终值（正文写口格取此值，绿证同值复算）：`WRITEPORT stage=apply delete_prod_other=0 delete_repo=0 delete_target=0 mkdir_other=1 mkdir_prod=0 outside=0 prod_other=0 pyc=0 repo=19 target=2 events=open,os.mkdir`。
- 生产树净改动（现算＝本车开跑前对 `production/` 全树逐个记 sha256，封版后逐件比）：起点 628 件、终盘 629 件、新增=['production/sprint-42/r114_s510_s509_candidate_preaudit_lock.md']、改动=[]、删除=[] ⇒ 除本报告外零零件。
- 红线实测：`merchant_ledger.cfg` 全仓递归命中=0（派单 0）；存活锁（本站自锁除名后）=0；`production/sprint-42/*.md` 现算=73；`production/` 全树文件现算=630（派单 §八 声称 629）；Godot 进程现算=0；commit／push／联网／起链 本车零调用。
- 封件复核（派单 §G 钉值 vs 本站现算，逐字节）：`a0b66514cbd0ca03` 19969 字节／108 行 vs 声称 `a0b66514cbd0ca03`／19969／108 ⇒ 等（r114_s509_s508_protected_face_restoration.md）；`4a1773a84b8bb4d1` 7612 字节／58 行 vs 声称 `4a1773a84b8bb4d1`／7612／58 ⇒ 等（s509_census_restoration3.txt）；`878655e486fb6bf2` 67155 字节／1015 行 vs 声称 `878655e486fb6bf2`／67155／1015 ⇒ 等（s509_census_restoration_car.py）；`e243c462ea9bdd48` 14362 字节／264 行 vs 声称 `e243c462ea9bdd48`／14362／264 ⇒ 等（s509_restoration_state.json）；`afb842db87d6b272` 43211 字节／339 行 vs 声称 `506f6dca65ef41a3`／37086／295 ⇒ 不等（SPR42_编程侧交接_R114_s509复元收官实测与s510改派.md）。
- 两张 s507 红证定位现算=dbf287730415fb0f → s507_s506_independent_review_lock_red1.txt（6818 字节 vs 声称 6818）；fe849992ab62871a → s507_s506_independent_review_lock_red2.txt（7951 字节 vs 声称 7951）；冻结表 md5=`80cee5cba0f64a3bd92fa687dafef463`（钉值 `80cee5cba0f64a3bd92fa687dafef463`）、README md5=`94c6d984af14071d3097c85f2ac3a7ef`（钉值 `94c6d984af14071d3097c85f2ac3a7ef`）、AGENTS sha16=`33aae5fcec9d67fb`／110370 字节／384 行／CR=0 ⇒ 未刷表、未改 README 与 AGENTS、未动红证。

## §8 发现（只登记，不当本站修对象）

- 交接件对派单 §G 钉值是纯追加：现算 `SPR42_编程侧交接_R114_s509复元收官实测与s510改派.md` sha16=`afb842db87d6b272`／43211 字节／339 行／CR=0，钉值 `506f6dca65ef41a3`／37086／295 ⇒ 差 6125 字节、差 44 行（追加来自 §10.5 与 §11 两节，旧行逐字未动；前缀 sha 保留证明见交接件侧挂 pin）。
- 派单 §B-4 的 window 词表只有四格，未含 §A 自己规定的 `pre_land` 字面 ⇒ 本站按 §A 逐字印 `window=pre_land`，白名单并为五格（apply_whole_self／apply_whole_prev／post_land／clear_slot／pre_land），差异如实登记于此，不擅改 §A 输出格式。
- 未入冻表的 3 件现算=answer_director.gd、faceless.gd、merchant_ledger.gd；其中 `scripts/merchant_ledger.gd` 在盘、而账簿本体 `merchant_ledger.cfg` 全仓零命中（§7）——两件不同物件，登记以免后续混淆。
- 旧 s509 报告体的 13 处宽 face 命中今天全部无 `window=` 标签（§4 B-4），属上一站已封件的卫生欠账；本站只登记不回填（回填＝动封件），故 §9 的 `face-window`／`report-hygiene` 判的是本报告，对旧报告的复算另记于 `m7-window-ladder-on-old-report`。
- `E56` 在 §1 表里以 pre_land 态出现（现算 482，与 E55 差 0）：该格是平凡真、不是证据，故 §0 只以 post_land 实测印它并挂标注。
- 派单 §〇 把 s508 的 `OUTPUT_REL` 与本站槽位报告并提，两者并非同件（前者=s508 报告、后者=s510 报告）；§1 已分格现算，登记于此防混。

## §9 检查项汇总（与绿证 `^CHECK` 同源：本表由 `checks_view()` 现算生成）

- `OK` excl-all-on-face ｜RAW 537 − E54 元 54 = 483；− E55 元 55 = 482；面外幻元合计 0 件：空集（E56 唯一幻元＝未落盘的 production/sprint-42/r114_s510_s509_candidate_preaudit_lock.md → §A trivially_true_pre_land=not_evidence）
- `OK` census-six-cells-match ｜派单 vs 现算 RAW:537/537 E54:483/483 E55:482/482 E56:482/482 E53:484/484 E52:485/485
- `OK` census-keys-match ｜import 135/135/135/135/135/135 uid 39/39/39/39/39/39 agents True/True/True/True/True/True
- `OK` pre-land-census-reproducible ｜逐格 live−pre＝{"E52": 1, "E53": 1, "E54": 1, "E55": 1, "E56": 0, "RAW": 1}／派生期望（槽位在面=True 且是否入该格排除集）＝{"E52": 1, "E53": 1, "E54": 1, "E55": 1, "E56": 0, "RAW": 1}；状态件登记 pre_land {"e52": 485, "e53": 484, "e54": 483, "e55": 482, "e56": 482, "raw": 537}（尺子＝摘掉本站槽位后现数，⛔ 依赖「数时槽位刚好空着」）
- `OK` no-face-literals ｜三件源内 code 面（抹掉字符串字面量后）face 数字字面 空集；protected 字面 0；白名单字符类 0｜串面 needle 另计 空集／0／0（取证数据，非期望值常量）；派单声称的 35／17 由解析入表，非源内字面
- `OK` calibre-dual-column ｜现算 CALIBRE prior=E54 files=483 window=pre_land verdict=RED | CALIBRE station=E55 files=482 window=pre_land verdict=GREEN | CALIBRE prior=E55 files=483 window=post_land verdict=RED | CALIBRE station=E56 files=482 window=post_land verdict=GREEN trivially_true_pre_land=not_evidence ｜分窗口对表：可用格 4／派单 §A 共 4，station 现算尺 pre=482 post=482（红绿按各自窗口判，⛔ 只印 station 即 FAIL）
- `OK` calibre-claim-match ｜派单 §A 行 prior E54/pre_land files=483/483 | station E55/pre_land files=482/482 | prior E55/post_land files=483/483 | station E56/post_land files=482/482
- `OK` station-calibre-holds ｜pre E55 482 ＋ post E56 482 差 0
- `OK` prior-red-column ｜pre E54 483 vs E55 482（红格并列印出，只印 station 即 FAIL）
- `OK` car-sha-pinned ｜证上串 95e83ba88e321589… vs 现算车体 95e83ba88e321589…（s510_preaudit_lock_car.py）
- `OK` hygiene-single-source ｜本车 face 白名单字面字符类 0；face_hygiene 行首定义数 1；口径字典现算 RAW:537,E54:483,E55:482,E56:482,E53:484,E52:485
- `OK` face-window ｜本报告带 face/files 数值的散文行 10 处（§9 回显按引文剔除 0 行）、无 window 标签行 空；词表 apply_whole_self／apply_whole_prev／post_land／clear_slot／pre_land
- `OK` report-hygiene ｜奇星号成对违例行 空；未渲染格式符行 空；宽 face 散文命中 10 处
- `OK` freeze-denominator-live ｜解析数 35 ＝＝ 所印数 35 ＝＝ 派单声称 35；全为 .gd True；重复 0；源内无写死分母 0
- `OK` register-summary-live ｜现算 landed 0 referenced 0 gates 29（去重 29）；派单 0/0/29；逐件公式 2+2+1+3+2+2+2+2+2+2+3+3+3 和 29
- `OK` register-landed-zero ｜落点在盘 True 0 件；父目录缺 5 件（派单 5）：T01,T02,V01,V02,V03
- `OK` register-ref-scan-coverage ｜扫面 scripts 72 ／ scene 1 ／ resources 258 ⇒ 合计 331 件全量逐行读（派单 [72, 1, 258]）；逐件命中合计 0
- `OK` strict-boundary-regex ｜边界式正则 13/13 命中 0；A04 裸 stem 反证 1 文件／3 次：resources/audio/sfx_footstep.wav.import:6;resources/audio/sfx_footstep.wav.import:10;resources/audio/sfx_footstep.wav.import:11
- `OK` bare-target-on-face ｜裸 stem 命中件在保护面内 1/1（门控 ⛔ 写它）
- `OK` sha-column-cross-check ｜sha16 三源全等 13/13；字节全等 13/13；源件在盘 13/13
- `OK` landing-column-from-ballot ｜落点由票面现算取且与派单逐件等 13/13
- `OK` freeze-named-cross-check ｜栏⑥ 点名集合另由施工单现算，逐件等 13/13；点名总数 21 中落冻表 21 件
- `OK` gate-name-prefix-unique ｜前缀不合本行 ID 小写的门控 0 条；去重后仍 29（改名 0、合并 0）
- `OK` gate-names-collision-zero ｜撞名现扫 dispatch 1件/30中 own triad 3件/1中 s508 candidate 1件/0中 s509 car 1件/0中 scripts/*.gd 38件/0中；草稿件 {"_s510_draft_probe.py": 0, "_s510_draft_probe.txt": 0, "_s510_draft_probe2.py": 0, "_s510_draft_probe2.txt": 0, "_s510_draft_probe3.py": 0, "_s510_draft_probe3.txt": 0, "_s510_draft_probe4.py": 0, "_s510_draft_probe4.stdout.txt": 0, "_s510_draft_probe4.txt": 0, "_s510_draft_probe5.py": 0, "_s510_draft_probe5.stdout.txt": 0, "_s510_draft_probe5.txt": 0, "_s510_draft_probe6.py": 29, "_s510_draft_probe6.stdout.txt": 29, "_s510_draft_probe6.txt": 29}
- `OK` a03-no-action-only ｜A03 门控 ['a03-ruling-pending-no-action']；点名 0 件；施工单状态现算 待裁
- `OK` pointer-all-verified ｜派单点名行号 23 条，现算命中 23 条，不命中 空
- `OK` m1-counterproof-logged ｜candidate protected 数字命中 42 行（派单 42）；车字面量引用 16+8＝24（派单 24）；兜底行 [705, 706, 707, 708, 709]
- `OK` m5-writeport-body-final ｜正文含 stage=apply 终值行与 stage=render_snapshot 快照行＝True；绿证 3 第 51 行 target 终值 2
- `OK` m6-car-sha-new-name ｜绿证 3 内 CAR-SHA256 终值行 0（散文行 []）；五条新名在 s508／s509 登记态命中 空（散文态 {'car-sha-pinned': [652], 'face-window': [], 'hygiene-single-source': [], 'freeze-denominator-live': [], 'excl-all-on-face': []}）；既有 `^CHECK` 行现算 证1 30／证2 31／证3 32、去重名 32、靶车 self.check 名 35 －－ 派单 §B-3 只给「不与既有 19 条冲突」未标尺子，五种口径无一等于 19，取「≥ 且无撞名」为判据并把差值送复核
- `OK` m7-window-ladder-on-old-report ｜对 s509 报告体：窄 3（派单 3）宽 8（派单 8）最终宽 13；无标签行 10 行；含 window 行 1
- `OK` m8-hygiene-copies-located ｜靶车 apply 腿 finditer 行现算 [475]／白名单行 [476]（派单范围 [475, 476]）；dry 腿行 [853]（派单 853），dry 腿字符类烤死值现算 ['48[23]'] ⇒ 两份拷贝不同源
- `OK` sealed-bytes-unchanged ｜五件封件：逐字节全等 4/5；余下 ['handover'] 件走「合法纯追加」证法（前缀 sha16 ['506f6dca65ef41a3'] ＝＝ 声称 ['506f6dca65ef41a3'] 且行数只增）；CR 全 0 ＝[0, 0, 0, 0, 0]
- `OK` red-cert-seals ｜两张 s507 红证定位 ['s507_s506_independent_review_lock_red1.txt', 's507_s506_independent_review_lock_red2.txt']；字节全等 [True, True]
- `OK` guard-files-untouched ｜冻结表 md5 80cee5cba0f64a3bd92fa687dafef463／README md5 94c6d984af14071d3097c85f2ac3a7ef 与派单钉值全等；AGENTS sha16 33aae5fcec9d67fb
- `OK` no-ticket-filled ｜票面格数 现算 13 行 × 3 格 ＝ 39（派单 39）；未勾 39（派单 39）／已勾 0 ＝>0 即代作者填票
- `OK` dispatch-tools-only ｜_tools 在枚举面内＝False；顶层枚举 AGENTS.md,README.md,production,project.godot,resources,scene,scripts,tools；派单 sha16 b43ea0abf1635a13
- `OK` no-godot ｜Godot 进程现算 0
- `OK` no-ledger ｜merchant_ledger.cfg 全仓递归命中 0（派单 0）
- `OK` no-foreign-lock ｜站点锁现算 ['.s510_preaudit_lock.lock']（派单声称本趟前 0）
- `OK` writeport-selfarm ｜stage render_snapshot 计数器 target=0 prod_other=0 repo=11 outside=0 pyc=0 delete_prod_other=0 delete_repo=0 delete_target=0 mkdir_prod=0 mkdir_other=1
- `OK` zero-mkdir-prod ｜mkdir_prod 0／mkdir_other 1／delete_target 0／delete_repo 0／outside 0（D-2 裁：零建目录、零删除）
- `OK` writeport-final-equal-body ｜锚点＝§7 封版终值行 [99]（全文 stage=apply 命中 2 处，其余为引文不作锚）vs 实时计数器 diff 空；事件面 open,os.mkdir
- `OK` production-net-self-only ｜生产树净改动 新增 ['production/sprint-42/r114_s510_s509_candidate_preaudit_lock.md']／改动 []／删除 []（起点 628 件 vs 终盘 629 件）
- `OK` report-slot-single-write ｜production/sprint-42/*.md 开跑前（已扣自身槽位）72 → 现算 73；封版声称正文 33240 字节；烧穿循环写盘 0 次（循环一写盘就把 §7 的 target 顶起来，长度收敛而内容永无动点，实测 6 轮全 digest_stable=False 而 ABORT）。本格只自证『循环零写盘＋槽位为唯一净新增』：正文⛔ 自报磁盘实长——§9 是正文的一部分，渲染时盘上还只有占位稿，自取实况必然自相矛盾（实测盘 32239 vs 声称 33126 假红）；盘面对不起声称由站外只读复核件 report-digest-state 以 sha256／bytes／lines／CR 四格独立见证
- `OK` cli-port-surface ｜CLI 面现算 ["apply", "approval", "check", "list", "reseal", "self-test"] vs 派单允许面 ["apply", "approval", "check", "list", "reseal", "self-test"]（等值判据）；三件源内禁口 `--dry`／`--out` 的 add_argument 命中现算 {"dry": 0, "out": 0}，派单上限每口 0
- `OK` run-dir-own ｜本车运行目录 s510_car_runtime_20261202T005021Z_apply_pid24236；历史 s509 留盘 33／review2 17（附裁不清盘）
- `OK` approval-bytes-pinned ｜授权件 s510_approval_20261201.txt sha256 75930611865e75a9…；token 现算 APPROVED_S510_S509_CANDIDATE_PREAUDIT_LOCK
- `OK` generator-selftest-green ｜生成件 --self-test RC 0；checker RC 1
- `OK` all-measured ｜封版趟 SKIP 项 空
- `OK` legs-red-logged ｜步骤 1 RC 1／步骤 2 RC 1（派单 §F 要求 RC=1，原样登记不改写）
- `OK` legs-reproduced ｜两腿逐位比对 step1 rc 1→1 形等 True 数字差 [0]（位移基准 1）；step2 rc 1→1 形等 True 数字差 [0]（位移基准 1） ｜登记行 ["S508-REVIEW-LOCK-FAIL protected-count:(484, True, 135, 39)", "FAIL protected-counterproof:current=(484, True, 135, 39) old=485"] ｜复跑行 ["S508-REVIEW-LOCK-FAIL protected-count:(484, True, 135, 39)", "FAIL protected-counterproof:current=(484, True, 135, 39) old=485"]

- 汇总：checks=51 ＝ OK 51 ＋ FAILED 0 ＋ SKIP 0；MODE=apply。

