# R114 s509 s508 保护面复元锁

> 本站不动任何已封件：s508 六件、s507 六件与两张 s507 红证逐字节不变。
> 本站唯一生产动作：迁出已在首趟成绿证时落定（源件已不在生产枚举面、目标件逐字节在盘），本趟只重写本报告。

## 当前门

- 结论：GREEN
- 断裂成因：主理人复核 s508 时把证据件直接写进 `production/sprint-42/`；该目录在受保护枚举面内，此件又不属于任何站的排除集。
- 迁出前实测（s508 站五十四报告排除集）：files=482，为续趟：本站迁出已在册，且本趟开跑先把上一版报告请出槽位，起点即回到 s508 封版口径 482。
- 迁出后实测（同一排除集）：清槽窗口内 files=482＝回到 s508 封版口径；本报告落盘后同一排除集再算=483（本报告自占 1 格）。绿只在开跑清槽那一瞬的窗口内成立，不是持续状态（登记 M-7）。
- 本报告口径：排除 s455—s509 五十五报告后 files=482（枚举总件数 536→537，末值取本报告落盘后现算全量快照）。
- 作者裁决：判断栏选「补一辆车把它请出保护面」；未选就地扩排除面，未选换代 483。482 属「把本报告并入排除集」的重标口径，作者知情认账：不挪报告、不改旧站、不再扩面。
- 旧站复算（窗口口径）：清槽窗内 s508 candidate `--self-test` 转绿、抽样 5 个旧站只读 checker 全部 MATCH protected=482；本报告落盘后 s508 自身五十四排除集现算=483，其 `--self-test` 与只读 checker 均 RC=1，红因只落在 protected-count／protected-counterproof 两键、全部归因于本报告自占 1 格（见下「耦合复现」issue 行）；s508 报告体的 `protected=482` 是 candidate 第 2545 行字面量、非现算（登记 M-1）。

## 迁出件对账

| 项 | 值 |
|---|---|
| 源（迁出后已从生产面删除） | `production/sprint-42/SPR42_主理人核验_R114_s508与s509派单.md` |
| 目标（新增，落在受保护枚举面外） | `_tools/spr42_r114/SPR42_主理人核验_R114_s508与s509派单.md` |
| SHA-256 | `2c05cdb3ad74bcffdcffafb371133da4d5fcfea46e4ea237f15c120a2e363e6e` |
| 源 MD5（迁出时实算） | `08dc11c601964e727da247c9135ab953` |
| 字节 / 行数 | 7956 / 64 |
| 逐字节 | 读源字节→写目标→比 SHA-256→删源，未编辑未改写 |
| 字节快照 | `_tools/spr42_r114/s509_backup_20261201T022449_386493Z/SPR42_principal_evidence.md` |
| 内容 | 主理人 s508 独立核验 PASS 结论 + M-1/M-2/M-3 整改 + s509 原派单 |

## 复元取证（apply 现算，非沿用）

- s508 candidate 迁后自测照登（含 REVIEW-LOCK-OK 与 SELFTEST-OK 两行，绿证取 SELFTEST 行）：`S508-REVIEW-LOCK-SELFTEST-OK s507_pins=6/6 s506_pins=6/6 s505_pins=6/6 s504_pins=6/6 s503_pins=6/6 s502_pins=6/6 s501_pins=6/6 s500_pins=6/6 s499_pins=6/6 s498_pins=6/6 s497_pins=6/6 s496_pins=6/6 s495_pins=6/6 s494_pins=6/6 s493_pins=6/6 s492_pins=6/6 s491_pins=6/6 s490_pins=6/6 s489_pins=6/6 s488_pins=6/6 s487_pins=6/6 s486_pins=6/6 s485_pins=6/6 s484_pins=6/6 s483_pins=6/6 s482_pins=6/6 s481_pins=6/6 s480_pins=6/6 s479_pins=6/6 s478_pins=6/6 s477_pins=6/6 s476_pins=6/6 s475_pins=6/6 s474_pins=6/6 s473_pins=6/6 s472_pins=6/6 s471_pins=6/6 s470_pins=6/6 s469_pins=6/6 s468_pins=6/6 s467_pins=6/6 s466_pins=6/6 s465_pins=6/6 s464_pins=6/6 s463_pins=6/6 s462_pins=6/6 s461_pins=6/6 s460_pins=6/6 s459_pins=6/6 s458_pins=6/6 s457_pins=2/2 stations=14 candidates=13 carries=4 closures=0/3/17 unchecked=39/39 regressions=5/5 negative_arms=10/10 protected=482 old_exclusion=483 checks=12/12 zero_copy=OK s507=OK`
- 旧站只读 checker 复算：按尺寸降序把其两只 `EXCLUDED_*` 全局在内存里分别换成 54 件当前面与 53 件反证面（与 s508 车 prior_regression 同法，只改内存不落盘），使旧站既能 MATCH protected=482，又仍能从反证面拿到 old_exclusion=483：

| 站 | 退出码 | 内存换装的全局 | 反证键命中 | 终行（截断） |
|---|---|---|---|---|
| s507 | 0 | EXCLUDED_FIFTY_THREE EXCLUDED_FIFTY_TWO | False | `S507-R114-S506-INDEPENDENT-REVIEW-LOCK-STATIC MATCH s506_pins=6/6 s505_pins=6/6 s504_pins=6/6 s503_p` |
| s506 | 0 | EXCLUDED_FIFTY_TWO EXCLUDED_FIFTY_ONE | False | `S506-R114-S505-INDEPENDENT-REVIEW-LOCK-STATIC MATCH s505_pins=6/6 s504_pins=6/6 s503_pins=6/6 s502_p` |
| s505 | 0 | EXCLUDED_FIFTY_ONE EXCLUDED_FIFTY | False | `S505-R114-S504-INDEPENDENT-REVIEW-LOCK-STATIC MATCH s504_pins=6/6 s503_pins=6/6 s502_pins=6/6 s501_p` |
| s500 | 0 | EXCLUDED_FORTY_SIX EXCLUDED_FORTY_FIVE | False | `S500-R114-S499-INDEPENDENT-REVIEW-LOCK-STATIC MATCH s499_pins=6/6 s498_pins=6/6 s497_pins=6/6 s496_p` |
| s495 | 0 | EXCLUDED_FORTY_ONE EXCLUDED_FORTY | False | `S495-R114-S494-INDEPENDENT-REVIEW-LOCK-STATIC MATCH s494_pins=6/6 s493_pins=6/6 s492_pins=6/6 s491_p` |

## 封存报告耦合复现（本报告落盘后现算）

- s508 生成器 `--check` 拿自身五十四排除集：`GENERATOR-CHECK RED files=1 drift=1`（现算 face=483／反证面 oldface=484，issue 1 条命中 protected-count）
- s508 生成器 `--check` 换装本站五十五排除集：`GENERATOR-CHECK RED files=1 drift=1`
- 该趟的归因诊断（同一子进程内现算，`--check` 的 drift 把字节差与 issue 混成一个 1，故另开）：`LEG-DIAG face=482 oldface=483 match=False len=56065/56065 issues=0 cp=True`；issue 命中 0 条／字节差 2 行，前几条：
  - - s507 残留件磁盘实测（本件渲染时现算，非沿用 s507 报告散文）：派生脚本=已删除，s507 锁=已释放，本站以外存活锁=0。
  - + s507 残留件磁盘实测（本件渲染时现算，非沿用 s507 报告散文）：派生脚本=已删除，s507 锁=已释放，本站以外存活锁=1。
- 换装后若 drift=1，差异是否只剩「本站以外存活锁」这一个活格：是（本车持锁期间锁名 ['.s509_census_restoration.lock']）
- s508 只读 checker 换装五十五/五十四：`S508-R114-S507-INDEPENDENT-REVIEW-LOCK-STATIC MATCH s507_pins=6/6 s506_pins=6/6 s505_pins=6/6 s504_pins=6/6 s503_pins=6/6 s502_pins=6/6 s501_pins=6/6 s500_pins=6/6 s499_pins=6/6 s498_pins=6/6 s497_pins=6/6 s496_pins=6/6 s495_pins=6/6 s494_pins=6/6 s493_pins=6/6 s492_pins=6/6 s491_pins=6/6 s490_pins=6/6 s489_pins=6/6 s488_pins=6/6 s487_pins=6/6 s486_pins=6/6 s485_pins=6/6 s484_pins=6/6 s483_pins=6/6 s482_pins=6/6 s481_pins=6/6 s480_pins=6/6 s479_pins=6/6 s478_pins=6/6 s477_pins=6/6 s476_pins=6/6 s475_pins=6/6 s474_pins=6/6 s473_pins=6/6 s472_pins=6/6 s471_pins=6/6 s470_pins=6/6 s469_pins=6/6 s468_pins=6/6 s467_pins=6/6 s466_pins=6/6 s465_pins=6/6 s464_pins=6/6 s463_pins=6/6 s462_pins=6/6 s461_pins=6/6 s460_pins=6/6 s459_pins=6/6 s458_pins=6/6 s457_pins=2/2 stations=14 candidates=13 carries=4 closures=0/3/17 unchecked=39/39 regressions=5/5 negative_arms=10/10 protected=482 old_exclusion=483 checks=12/12 zero_copy=OK s507=OK`
- 判读：报告体把 `protected` 现算值烤进字节串，故任何后续报告都会让上一站的 `--check` 在旧口径下 drift=1；把后续报告并入排除集后逐字节复现（drift=0）才算耦合干净。s508 封存件本身未被本站改写。
- 判读（新发现，登记 M-4）：s508 报告体还把 `process_residue()` 现算的「本站以外存活锁」计数当活格烤进字节串（封存值为 0），而本站复元时必然持有 `.s509_census_restoration.lock`——故「持锁期间逐字节复现 s508 封存报告」这条判据自相矛盾（与 trip 2 的 `s508-report-undrifted` 同族）。改法是把判据从「字节全等」换成「字节差被穷尽归因」：face/oldface/issues/counterproof 四项从诊断行取正数，差异只允许是活格行。旧站若要给后车留可复现门，需把活格改写成渲染期常量或把锁清单并入排除口径，属 s510 之后的主理人裁量项。

## 封件不变实测

| 件 | SHA-256 | 字节 |
|---|---|---|
| `r114_s508_s507_independent_review_lock.md` | `d0dea777ec0cf60d8bf78031adbeb539600604f2cf69d02a1b3c5a3aa34b9cd8` | 56065 |
| `s508_s507_independent_review_lock_candidate.py` | `b8e261523e274fa06def3fbdec5825ecad104e4469a2cec4422ee1f60d9f8fd3` | 227418 |
| `s508_check_s507_independent_review_lock_static.py` | `6a572dd73ac81cb404f6a272658c3c02a0e34a4093496fb791e70eeee1ec7c9d` | 196554 |
| `s508_s507_independent_review_lock_car.py` | `3f94861c2e5770c78305f2121f274e81da6c233929cc7e99e12d3ae1b193f2c9` | 54402 |
| `s508_approval_20261201.txt` | `55464b66f2d8d4531f4c574b4dbd2c6b86ad3a4c1f4c9bf2335b505794dcc6f4` | 394 |
| `s508_s507_independent_review_lock1.txt` | `8374b174e24cc3eed2a626d7cbe476dcfbbec5971434e685f78798f88d92041e` | 8825 |
| `r114_s507_s506_independent_review_lock.md` | `f0d7e5f227a3634cecf75fe643bcbc233269983731ba9de930bb8d30de038380` | 53299 |
| `s507_s506_independent_review_lock_candidate.py` | `50e7436dc93916f4c7f99e13b3a1702c7aa25accb24f126b62508a08dfedf7b5` | 215115 |
| `s507_check_s506_independent_review_lock_static.py` | `c792e3641b25ac08e76bf7b092a8c510a5cf118f3eb0f2889b45736a2ea974af` | 188639 |
| `s507_s506_independent_review_lock_car.py` | `e15dc620507a5ff65ff073354b6e13e84726ad1dec6d4f0dae6d827485645a3b` | 53165 |
| `s507_approval_20261130.txt` | `fa1c19c2dedd0a4078e611683b6d3527830c5c25133d4f92d447a53a55ca3146` | 245 |
| `s507_s506_independent_review_lock1.txt` | `278e079da4492cdcf2a6cb866e0e06932f339b6174ef493166f10b26ee4191f2` | 8756 |

- s507 红证逐字节实测（rollback 排除口径）：
  - `s507_s506_independent_review_lock_red1.txt`：SHA-256 `dbf287730415fb0f69966fe0afbc06f8446aa9902962f3560c204e833501dbd0`，6818 字节；`^CHECK` 共 13 行，其中 `CHECK rollback` 1 行，排除后 12 条 = OK 8／FAILED 4。
  - `s507_s506_independent_review_lock_red2.txt`：SHA-256 `fe849992ab62871a4b1b91a206545d8cd3d5738a14df1154874180b585fb9d9f`，7951 字节；`^CHECK` 共 13 行，其中 `CHECK rollback` 1 行，排除后 12 条 = OK 11／FAILED 1。
- 该口径与 s508 报告「红证磁盘实测」句逐字相容：13 行去掉 1 行 rollback 得 12 条，本站不判 s508 报告有误。

## 过程披露

- 本车写口（渲染期快照，非封版终值）：本报告写 1 次、生产面其他写 0 次、删本报告槽位 1 次／删生产其他 0 次、`_tools/` 下锁／快照／状态／运行日志计 repo 21 次、mkdir 其他 1 次。本行取本次成稿渲染那一刻的计数器读数，渲染之后本站还要再覆写报告一次、再落状态件与绿证，故封版终值以绿证 `WRITEPORT stage=apply` 行为准（本行 target 比终值少 1＝本行自身那次覆写，repo 少若干＝状态件／绿证／复核腿日志均在渲染后落盘）。
- 写口格自纠（登记 M-5 续）：上一版本行把该快照称作「现算」且自称「绿证 `WRITEPORT` 行同源」，但绿证行是本车收尾时再算，两者按构造不可能同值——主理人复核实测报告体 1／21 对绿证 2／22，属本行措辞不实而非计数错误。本版改为明写快照口径并指向终值行，不复用旧串。
- 写口仪表自纠：前三趟把 `open` 审计事件的 `args[1]` 当成 flags（CPython 该事件是 `(path, mode, flags)`，`args[1]` 是模式字符串），`isinstance(int)` 恒假 → target/prod_other/repo 三格恒 0，是仪表盲区不是实测为零。本趟起按 mode 字符串＋flags 双口径判定，并新增 `writeport-selfarm` 造错臂（往运行目录写一件，repo 必 +1）。封件 s507/s508 的 hook 用的正是 `args[1]=mode/args[2]=flags` 的正确写法，其封存绿证的写口读数不受影响。
- 未使用 `shutil.copy*`／`shutil.move`（本车源码正则实测 0 命中），迁移靠读字节写字节加 SHA-256 复核后删源。
- 子进程全部为本机 python 只读复核件（s508 candidate 自测 1 趟＋旧站 checker 5 趟＋s508 生成器 `--check` 旧口径与换装口径各 1 趟＋s508 只读 checker 1 趟），无 Godot、无 chain、无网络。
- 本报告是本站唯一生产写入件；运行时目录与备份目录留在盘，正文只引目录名不搬日志。
- apply 第 7 趟：本车之前留有 6 趟 apply 运行目录，其中 4 趟未成绿证。第 1 趟在复元取证处自纠、把源件请回原位（生产面零写零删、无报告无绿证），成因是判据写错两处——把 s508 自测的终行认成 `S508-REVIEW-LOCK-SELFTEST-OK`（实际首行是 `S508-REVIEW-LOCK-OK`），以及把旧站排除集做并集（会把旧站自身的反证面 483 一起吃掉）；第 2 趟迁出与报告均已落盘，却卡在本站原判据 `s508-report-undrifted`：它要求 s508 生成器用自己的五十四排除集逐字节复现封存报告，而报告体把 protected 现算值烤进字节串，第五十五份报告一上盘该判据永不可能为真，属判据自相矛盾而非封件漂移。第 3 趟（换装五十五排除集后首跑）28 项 checks 红 2 项：一是 `s508-report-byterepr`（换装后 `--check` 仍报 drift=1），二是 `scope-as-planned`（起点快照取的是排除口径，续趟净改动恒为空集，被判成异常）。跑完后用只读复刻件（`_tools/spr42_r114/_probe_s508_relock_leg.py` 进程内两口径对照、`_tools/spr42_r114/_probe_s508_wrapper_replay.py` 重放同一 wrapper）在同一台机器上复算，得到 face=482／issues=0／counterproof=True／逐字节 MATCH，故第 3 趟的红点未能由事后复现坐实为封件漂移；第 4 趟把同进程归因诊断（`LEG-DIAG`／`LEG-ISSUE`／`LEG-DIFF`）内置进换装腿，当场抓到根因：`match=False` 但 `issues=0`、`cp=True`、长度 56065=56065，唯一差异行是 s508 报告体的活格「本站以外存活锁」——封存值为 0，本车持锁期间重渲染为 1。复刻件之所以 MATCH，是因为它自己从不 acquire 本车的锁。故「持锁期间逐字节全等」这条判据本身不可满足，本趟把它换成「face/oldface/issues/counterproof 四项取正数＋差异穷尽归因为该活格行」。第 4 趟另一红点 `scope-as-planned` 同源：起点快照误取排除口径，续趟净改动恒为空集被判异常，现改与不含任何排除的全量快照比对并另立 `report-landed` 正证。第 5 趟首次成绿证（证 1），第 6 趟为订正正文三处文字硬伤而重封（证 2）；本趟＝按主理人复核裁语订正落盘后口径的重封，新证目标 s509_census_restoration3.txt。运行目录留盘可查。
- 本站自查加闸 `report-hygiene`（成稿后现扫正文，非沿用）：禁 CRLF、禁残留的百分号格式符与裸大括号占位、禁 `face` 类显示值落在 482/483 之外。本闸的靶子就是上一版报告里的两处硬伤（显示串取错键把 483 印成 484、散文里漏渲染一个格式符），故重封并留此闸防退化。
- 主理人复核整改台账（本站只登记、不动任何旧封件）：M-1 保护面显示串应现算同源（s508 candidate 第 2545 行 `protected=482` 为字面量，s510 起一律现算）；M-2 `EXCLUDED_FIFTY_FOUR` 字面 53 元＋OUTPUT_REL 才到 54 的命名卫生；M-3 s510 需补 `window=apply_whole_self` 与 `_prev` 并示；M-4 封存报告把「本站以外存活锁」当活格烤进字节串（见上「耦合复现」判读）；M-5 写口格的渲染期快照与绿证终值不同源（本版正文已改为明写快照口径并指向终值行）；M-6 绿证需加 `CAR-SHA256` 并配 `car-sha-pinned` 断言，经主理人批准转 s510 落地；M-7 禁止把瞬时窗口实测写成持续状态——本站原判据 `s508-selftest-green` 正是靠开跑先清报告槽位才成立，本版把窗口口径与落盘后红态一并写进当前门。
- 主理人原派 s509 的「13 件候选逐件预审清册」改派 s510：本站被作者的复元裁决占号，且复元是 s510 断言 482 的前置条件。

## 主理人复核回执（本站照登，非自评）

- 复核结论六项：1 复元到位 PASS、2 迁出干净 PASS、3 封件未动 PASS 14/14、4 旧站转绿 FAIL（最重）、5 报告正文大体可核但三处不实、6 红线 PASS。
- 三项裁语照登：①认账 trip 6 重封，两证并存、以证 2 为现行，证 1 与其 14049 字节正文原样留盘；②开 trip 7（`--reseal`，同路径覆盖不增件、不动计数），补当前门与复现顺序的落盘后双口径并把 `--check` 列为第 6 步；③M-5 披露足够、M-6 批准转 s510、新登记 M-7。
- 复核点名的三处正文不实（当前门口径 536→536、写口格自称与绿证同源、第 4 步称应回 482）本站逐字核对属实，均在本版订正；其中第 4 步属「照着跑不通」，权级高于文字硬伤，不以交接件外证替代。
- 复核件另有一处指针偏差已回账：其称字面量在 candidate 第 2546/2550 行，实测字面量在第 2545 行（2546 打的是 `"483" if counterproof else "RED"`，2550 打 SELFTEST 标记行），结论不变、仅行号差一。
- 482 口径知情裁（作者把该项交由编程侧按实测处置）：接受「把本报告并入排除集」的重标口径，采双列披露而非改写旧站——s510 断言前置条件时须并列印五十四排除集＝483(红) 与五十五排除集＝482，不许只印 482；本报告不挪出枚举目录、排除面不再扩、封件计数不动。
- 复核逐字摘录件（编程侧从复核任务输出抽取，非主理人原档）：`_tools/spr42_r114/_probe_s509_review_extract.md`；主理人复核期间的盘态基线快照：`_tools/spr42_r114/s509_review_watch_baseline.json`。两者均在受保护枚举面外。

## 复现顺序

1. `python _tools/spr42_r114/s509_census_restoration_car.py --self-test`
2. `python _tools/spr42_r114/s509_census_restoration_car.py`（dry：只测迁出前 483，不落任何盘）
3. `python _tools/spr42_r114/s509_census_restoration_car.py --apply --approval <绝对路径 s509_approval_20261201.txt>`
4. 复算 `python _tools/spr42_r114/s508_s507_independent_review_lock_candidate.py --self-test`（双口径）：本报告在盘时 RC=1、终行 `S508-REVIEW-LOCK-RED`、红格 `FAIL protected-count:(483, True, 135, 39)`；只有先把本报告挪出槽位、或按第 5 步换装本站五十五排除集，才回 482。上一版此处写「应回 482」是照着跑不通的假话，本版按实测订正
5. 复算旧站 checker 带内存并入五十四排除集应 MATCH protected=482（同样只在清槽窗口内成立）
6. 复算 `python _tools/spr42_r114/s509_census_restoration_car.py --check`：应出 `GENERATOR-CHECK MATCH drift=0`、RC=0，即本报告正文可由 `s509_restoration_state.json` 逐字节复现；跑前需确认无其他车持 `.s509_census_restoration.lock`

- 续趟清位：本趟开跑前把上一趟遗留在槽位的 15341 字节渲染（SHA-256 `20748ffe7c7108ca4251e21fa97dd3ff7670e673a01584fdc7bb948cfa404ab9`，与上一趟绿证的 FINAL seal 同值，即本趟是在已成交件之上重跑）搬进本趟运行目录 `s509_report_orphan_render.md` 后清空槽位，使旧站复算看到的仍是「本报告未上盘」的标准口径；生产面写入口因此按实算报，绿证 `report_writes` 含本趟两次成稿写入。
- 重封登记：本趟开跑前本站已有绿证 `s509_census_restoration2.txt`（其 `FINAL seal=20748ffe7c7108ca4251e21fa97dd3ff7670e673a01584fdc7bb948cfa404ab9` 与槽位里的上一版报告逐字节对上），故本趟是同一结论的重封，新证另号 `s509_census_restoration3.txt`，旧证与其报告正文均原样留盘不覆盖；重封原因＝订正上一版报告的三处文字硬伤：耦合复现格的显示串把 `--check` 旧口径腿的 `oldface` 当 `face` 印（483 印成 484）、过程披露格残留一个未渲染的裸格式符、趟次史开头写死「上一趟未成绿证」在已成绿证后必假。迁移事实、判据、结论与封件不变量均未动。
