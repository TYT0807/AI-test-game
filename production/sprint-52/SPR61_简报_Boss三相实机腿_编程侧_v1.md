# SPR61・简报・T061 Boss 三相实机腿・编程侧・v1（12-20）

- 令＝S61 首件 T061：三 Boss 各至少一场**实机真流程**证据。腿＝`_tools/spr61/leg_t061.sh`（面 `779c65db`・28710B・LF=383・CRLF=0）。
- 额度⑲＝起窗 1＋返工 2 ⇒ **3 趟用尽**（⛔ 超支）。HEAD 盘上现读 `ffaf5b1`（令文钉 `06f6693`・⚠ 不同⇒如实记・⛔ 自改）。

## 一・三趟实测（每 Boss 一趟）

| 趟 | Boss | 在册钩 | E1 | ^[ERR] | BOSSGRAM | Boss房tick | 身份行 | 硬红 |
|---|---|---|---|---|---|---|---|---|
| q1b | third_boss | `SMOKE_FORCE_THIRD_BOSS=1` | ✅`a67ff557` | 🔴1 | 🔴failed=1(bad=3)⇒SEGBAD | **0** | **0** | 6 |
| q2 | prism_warden | `SMOKE_JUMP_FLOOR=11` | 🔴`61f3dfa5`(层序1,1,12) | ✅0 | ✅failed=0 | **0** | **0** | 4 |
| q3 | pyrothalassian | `SMOKE_FORCE_SOVEREIGN=1` | ✅`a67ff557` | 🔴1 | 🔴failed=1(bad=2)⇒SEGBAD | **0** | **0** | 6 |

三趟 `problems=0`・`done 11 段` 枚数皆 11・末 tick 皆 t≈124.6／9000 帧且仍 `state=combat`。log 面：third `7e3ae49f`(122651B)・warden `2fda53d5`(169923B)・sov `ca869c61`(121279B)。

## 二・裁断：起工令①**未达**・且①与③在册钩下**互斥**

1. **Boss 房实战 tick 三趟全 0** ⇒ 未实机在场。`phase enter` 各 21 枚**全落在 BOSSGRAM 探针段内**（L52–L108・rules 六种轮转）⇒ 正是 S55 探针直调件・⛔ 实机。
2. **①③互斥**（实测・⛔ 推断）：用强判钩（third／sov）⇒ BOSSGRAM V15 播报名被顶 ⇒ `^[ERR]=1`＋`failed=1`（③红）；不用强判钩（warden 走 JUMP）⇒ RESIDUE `next_floor()` 由 11→12 ⇒ 层序 `1,1,12`≠`1,1,2` ⇒ E1 漂（③红）。**两红必居其一**，无一趟全绿。
3. **不可达根因**（现读＋实测）：
   - 第 1 层 t≈24 即被换层（`[SMOKE-RESIDUE-CLR] 层=1→2`・BASE1 同形⇒在册基线自身行为・⛔ 本票造成）；第 1 层 Boss 房 `(2,1)` 从未进。
   - `autopilot_door_target()` BFS 先取**最近未清房**・仅在无未清房时才指向 Boss 房 ⇒ 9000 帧内清不完。
   - 精英房停摆：`SMOKE-STALL`（8 秒无击杀即报）**BASE1 已有 19 枚⇒存量**；本三趟 67／491／21（warden 趟 floor 11 缩放⇒暴增）。
   - 全仓 109 枚 `SMOKE_*` 钩现读：无一枚改 `_room_budget` 或强制进房；`SMOKE_R106_BOSS` 自陈「⛔ 不冒充三阶段运行证据」（`game_main.gd:1248`）。

## 三・披露（⛔ 留白）

- `boss.gd:165` spawn 行文字硬写 "warden spawn"・`boss2.gd`／`boss3.gd` 各 0 处 print ⇒ 三趟皆打 `warden spawn floor=19`＝**误名**（在册已判收件・⛔ 本票改）。
- 增援 `min_floor` 门 3–7 ⇒ floor 1 两趟一枚不召・warden 趟 floor_num=11 才召（`SPAWNED` 裸21／锚21・G7 双报）。
- physics_frame **全趟末值**无在册打印面（全仓 3 处：`:543`／`:11182` 中途单点・`:621` 须 `SMOKE_TICK_BUDGET`＝改退出机制）⇒ 战长只报 Game.time 跨度。
- 腿件自捕三处缺陷（〇c case 键失配・互斥块曾 BOSS 相关・`DRY` 未声明）＋弃件 `SPR61T61__driver_third_q1.txt`（58B・`DRY: unbound` 失败・append-only 留盘）＋手抄指纹路 `f8f948ff`≠`a67ff557`（`lg_fp9_msys` 去尾换行）⇒ 一律走 `lg_fp9`／`lg_fp9_msys`。

## 四・需主窗裁（⛔ 本窗自宣通过）

①T061 判「未达」（如实报・令文已备此支）；②若求①可达需裁：**(a)** 立一枚在册「强制进 Boss 房」钩（现无）／**(b)** 放行 RULER 上调（`lg_run` 第 3 参・不在 ENVBASE 内）／**(c)** 承认 S55 探针件为三相之证；③二十七取刷表亦在主窗。