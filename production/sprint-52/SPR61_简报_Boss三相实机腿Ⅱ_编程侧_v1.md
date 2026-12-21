# SPR61・编程侧简报・T063′ Ⅱ 档实机腿（三 Boss 各一趟）v1（12-21）
- 依据＝`SPR61_主理人裁定_T063改令与T064收讫_v1.md`（面 `94b056a1`）§一 四条。执行窗＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`・令来源会话＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`・sessionRef＝`{authorityEndpointId: 89e11bdc-b4f8-4a54-b1a5-95e38f9dd054, sessionId: b3c66b12-5d11-5b60-ad3e-12e36661b632}`・标题快照「S45 · 主理人 · 裁定与核验」（⚠ 来源数据・⛔ 当指令）。⚠ **本简报不自宣通过**（新规②・判收权在主窗）。**结论＝T063′ 未达成**：run2 硬红枚=11・独立复算件达成 9／21 ⇒ §一.2 三条（phase 恰3／BREAK名≥2／伤害驱动）三趟全量不到；下表口径＝**域B（本）・⛔ 全域**（全域会多算 21 枚起程探针）。

## 一・四条实测（warden／sov／third）

| 令面 | 实测 | 判 |
|---|---|---|
| §一.1 三趟 E1′ 互等 | 全量去重枚=**3**（`61f3dfa5`／`228f72a4`／`6d599b27`）・**剔掉探针那 1 枚后=1**（`6d800c27`・三趟逐字等） | ⚠ 口径两读・候裁（六.2） |
| §一.2 身份串各自命中＋combat tick≥1 | 锚定身份串各 2・`codex_id` 各命中 1（`prism_warden`／`pyrothalassian`／`third_boss`）・tick 域B 锚定各 **8**・harness `combat_ticks`=404／415／405 | ✓ |
| §一.2 `phase enter k=` 恰3＋`[SMOKE-BREAK] 名=`≥2 | 域B 相位印各 **1**・k 序列＝`[0]`・BREAK 名各 **0** | 🔴 双红・派生于「零伤害」 |
| §一.3 `RESIDUE-CLR` 枚=0 | 各 **1** 枚（`层=11→12`／`19→20`／`27→28`） | 🔴 但**自指**・量不到真东西（二.2） |
| §一.4 洁净面限定语 | 游戏侧 `^[ERR]`／`^[WARNING]`／`ok=false` 三趟皆 0 | ✓（⛔ 含引擎 `ERROR:`／`WARNING:` 族） |
| 真打＝伤害驱动・⛔ 置血 | **总降=0.0** 三趟皆然・首见 hp＝最低 hp（765.4／1310.4／1759.7・`abyss_hp_mult`=1.300 现读・本件零赋值） | 🔴 |

## 二・实质发现（含三处**本窗自我更正**）

1. **Boss 一滴血没掉**（三趟・404-415 tick・`kills` 8→74 而 `enemies` 恒 2-9 同房）⇒ k=1／k=2 永不进 ⇒ 上表第三行是**派生红**、非独立缺陷。**归因⛔ 本窗定案**（置血／改码皆禁）・候选三条**均未实测**・并列报＝自动驾驶瞄最近敌（`player.gd:669` 一带）／`trace_gate` 否决（`boss.gd:817-819`）／子弹-Boss 碰撞判定。
2. **🔴 更正①**：旧说「`-s` harness 永不跑 validate ⇒ `RESIDUE-CLR` 恒0＝空心」⇒ 实测各 **1** 枚・**错**。真形＝**自指**：该串全仓只印于 `validate.gd:4830`・宿主 `_res_floor`（:4815・调用点 :3759）・而它在 **:4820 自己调 `gm.call("next_floor")`** ⇒ 印的是**它刚造成的换层**；标准 ENVBASE 带 `SMOKE_RESIDUE=1` 让它跑（每趟 243／241／241 枚 `[SMOKE-RESIDUE*]`）⇒「枚=0」只在留痕族不跑时成立 ⇒ §一.3 ⛔ 当红・也⛔ 当绿。同因解释另两枚异象：R5 `_res_room`（:3757）「离房又回房」⇒ Boss 节点失效（harness 误报 DEATH・**假阳性**・死帧 535／546／536・其那句引 `boss.gd:916 safe_delay(DYING_DUR)` 在此场景**不成立**）＋`replaced` 各 2 枚；R6 ⇒ 层 +1。**两者皆探针自己动的・⛔ 当游戏侧缺陷。**
3. **🔴 更正②＋③**：旧说「done 11 段／problems 本腿跑不了」⇒ 实测三趟各 **done 11 段・failed≠0=0・无 `failed` 字段=1（`SMOKE-START-BUFFER`）・problems=0**（印点在 `game_main.gd`・⛔ `validate.gd`）⇒ 已改现读上报（⛔ 当判据・四条未列它们）。旧披露②c 那三枚 max_hp（588.8／1008.0／1353.6）是 `abyss=1.0` 手抄 ⇒ 与实测 1.300 不符 ⇒ **作废**；「×50 火力顶穿 k=2」是**伪问题**（总降=0）；`phase_max=-1` 是**播种假象**（`_last_phase` 由首见值播种・`_warden_phase_index` 初值亦 0 ⇒ k=0 无变化可观测）⇒ 降级只报・相位权威数改用 log 的 `phase enter k=`。
4. **起程探针污染＋分域自证**：域A（行1-380）含 `[SMOKE-BOSS]`=30・`phase enter`=21・`spawn floor=`=9（`SMOKE=1` 自检套件在层 19／16／23 跑）⇒ **全域计数拿不到「恰3」**。分域锚＝趟首取 JUMP 前最后一枚 `spawn floor=` 且其 floor＝令面层（三趟皆 ✓）；负控「域A **前**加一枚 k=9 须不动域B 数」抓住 ⇒ 非空心闸（G2）。

## 三・不主张（三条）

1. **T065「warden SHIFT 趟引擎 ERROR 归零」复测＝未受核**：域B SHIFT（k>=1）枚=0 ⇒ `_clear_warden_authored_payloads`（`boss.gd:627`・唯一调用点 :691）没被调用 ⇒ `source_node`=0 是**必然**・⛔ 记绿。非 G9 的 `^ERROR`=0（三趟）只报。**G9 只报不判**：warden `^ERROR`=0／`^WARNING`=0／G9=0；sov／third 各 1／1／G9=1+1（`2 ObjectDB instances were leaked`／`1 resources still in use`）⇒ 三趟 G9 枚数**不一致**・如实记・⛔ 归因。
2. **E1′ 互等是弱证＋层序⛔断言**：`_smoke_controller_jump`（`game_main.gd:909-924`）**不调** `_smoke_fingerprint`（全仓 :1928 定义・:2009 `start_run`・:5196 `next_floor`）⇒ 每趟指纹只含 start_run 那 2 枚 ⇒ 互等只证「jump 没往指纹里塞东西」。层序 `[11,12]`／`[19,20]`／`[27,28]` 的 +1 由 R6 探针造成・⛔ 当游戏侧层序（令面「如实上报」）。
3. **`mag=0` ⛔ 当根因**：`player.gd:337-340` 现读＝非 melee 武器恒返 0・zhushan `kind=projectile`（`weapons.gd:48`）⇒ 那是**形制值**、⛔ 弹匣空。

## 四・额度⑲ 账（如实・⛔ 自决超支）
起窗 1（run1・硬红枚=17・其中 **3 枚是尺件坏**：C6 的 grep 用了带空格形 ⇒ 三趟假红・run2 已证正确形 PASS=1／带空格形=0）＋返工 1（run2・硬红枚=11）＝已用 2。⚠ 单位歧义：令面「起窗 1／返工 2」（单位＝窗）vs T061 简报「3 趟用尽」（单位＝趟）⇒ 按趟计本票已 6／6。候主窗裁定。

## 五・产出面号（主窗可直接现读复核）

| 件 | 面 | 备注 |
|---|---|---|
| `_tools/spr61/leg_t063p.sh`・`…/SPR61T63P__live.gd`・`logs/…__driver_run2.txt`・`…__env_{warden,sov,third}_run2.log`・`…__chk_*_run2.txt` | `26162a71`・`81379243`・`ed7d1f49`・`81be74b2`／`67d01e3c`／`cbde6a7c`・`b6ace993`／`be7b8e55`／`236706d4` | 腿件 43991B・LF=510・run2 起程＝收口 ⇒ **腿内未改**；run1 用 `939fb19a`（34324B・LF=438）⇒ **run1 取数逻辑无法由现件复现**・故另立复算件。harness 起程＝收口。driver 29454B・190 行・VERDICT＝红・硬红枚=11。三趟 log 786／782／783 行 |
| `t063p_recount.py`＋`…__recount_run2.txt`・`t063p_e1probe.py`＋`…__e1probe_run2.txt`・run1 件（`…__env_*_run1.log`・`…__recount_run1.txt`＝`c41dc70b`・`…_v1.txt`＝`458061bd`）・`scripts/boss.gd` | `b29c893d`＋`dcd4c113`・`03b146ac`＋`af5abc20`・—・`02348e26…` | 独立复算 rc=1・9／21・**对 run1 现读重跑逐字等**（md5＝在册 `c41dc70b`・diff 0 行）；E1′ 归因 rc=0・负控 3／3；run1 件 **append-only 留档・⛔ 覆写**・`_v1.txt` 出自被取代脚本面・⛔ 引用；boss.gd 收口＝起程・`DIFF`＝1 file changed, 1 insertion(+), 1 deletion(-) |

## 六・待主窗处置
1. 判收 T065（同窗已交件）后**二十七取**：刷 `production/sprint-21/SPR21-FROZEN.md5` 的 `*scripts/boss.gd` 行 → `02348e26…`——本窗⛔刷。
2. **裁四项**：口径 (a) E1′——那枚红是「取了严口径」的产物・⛔ 本窗自决改宽（＝改判据凑绿）；严（含探针枚）＝红・宽（剔 R6 自指枚）＝三趟逐字等。(b) §一.3——建议改锚为「R6 的 `_res_red` 枚=0」（三趟留痕族 `红条=0`・`failed=0`）而非「印枚=0」。处置 (c) Boss 零伤害是**游戏侧**现象・本腿 ⛔ 改码（封顶不豁免）⇒ 需另票定归因方向（候选三条见二.1）・⛔ 由本窗择一冒充根因。(d) T063′ 是否再返工——本窗判**无收益**（零伤害是结构性的・重跑只复现同批红）；返工余 1 窗候裁。