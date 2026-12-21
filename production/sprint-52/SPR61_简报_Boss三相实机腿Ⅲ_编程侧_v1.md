# SPR61 简报・Boss 三相实机腿 Ⅲ（S61・T063″ 末返工）・编程侧

- 票＝S61・T063″（末返工令・裁定①～⑤）・件面 171168f6。额度⑲：**实占 起窗 1／返工 1**（剩 1・§四）。
- 两组三趟＝6 次引擎调用・⛔ 叠跑・⛔ 覆写旧 log：run1 枪 `bw_third_key`（pierce=2）・run2 枪 `bw_red_dial`（pierce=0）。
- 两趟 `VERDICT|红・硬红枚=7`・且是**同一枚清单**（C3×3／C4×3／C10×1）・⛔ 本窗自宣通过（判收权在主窗）。

## 一、收益到手（令面「伤害驱动・⛔ 置血」的可测形式）
- 三趟总降＝765.4／1310.4／1759.7（hp→0）・首见 hp==max（C7e=eq ×3）・C11 注前'俗'→注后'器'・`Invalid get index` 枚=0 ×3。
- run2 换枪后同一枚结果 ⇒ 起窗那批零伤害**不是**枪的问题之外的东西：裁定③ 的「俗×乙⇒dissipate」在换器族后**消失**・harness `SUM|痕阶账` 的 feel 分布＝`{"full": N}` 全通过。

## 二、两红的机制（返工 1 加的**只读**逐帧账把它钉死・C14 只报⛔ 判）
- 三趟一致：`T63PP|BAND|66` 与 `BAND|33` 落在**不同帧**（run2 warden f133／f180・sov f140／f150・third f149／f173）・`SUM|逐帧账` 露核帧合计=0 ×3・`pending_phase=1` 从 66% 那帧一直挂到死帧（warden 48 帧／third 33 帧）。
⇒ 起窗列的三条候选：**①露核窗早退（boss.gd:216）＝否**（零露核帧）・**②同帧跳带＝否**（两带不同帧）・**③坐实并升级**：阈值检查见 `action_state in ["WINDUP","ACTIVE"] ∧ _warden_is_special` 时**只置** `pending_phase`（boss.gd:581-582），而释放要等 `_tick_warden_action` 的 `"RECOVERY"` 支里 `elif pending_phase >= 0`（:259）——Boss 在一个 authored 攻击周期内就死透（log 现读 `BOSS|id=…|interval=150,114,84|shift=54`）。
- k=1 没印 ⇒ st 进不了 PHASE_2 ⇒ k=2 的检查（:577 须 st=2）永不可达；`[SMOKE-BREAK] 名=` 只在**预告**拍印（game_main.gd:5442），而 `arena_event` 在 `_enter_phase` 入口即调（boss.gd:654）⇒ k=0 那一拍没走完预告就随 Boss 死亡收摊 ⇒ **C4 与 C3 同根**（〇b 早记「同耦合」・本腿实测自证）。
- 火力乘数现读＝game_main.gd:405/:406/:409（fire_rate_mult 3.0・extra_count 2・SMOKE_BOSS 支 bullet_dmg_mult 50.0）・且 log 里战斗中途 `[SMOKE] upgrade picked: atk`／`: rate` ⇒ dps 还在往上走。

## 三、其余判据（run1＝run2・逐枚）
- ✓ 宽口径 E1′ 三趟互等=6d800c27・严／宽同值（换层自指枚=0＝R6 防住）・双路同值・取数式负控两行集≠一行集・夹具负控过。
- ✓ 身份串锚定／`) boss state=combat` 锚定／combat_ticks 89／87／89／harness `DRV|VERDICT|PASS`×3・FAIL=0・ABORT=0・PROB=0・引擎族 ^ERROR=0・^[ERR]=^[WARNING]=0・source_node=0・done 段 failed=0・validate problems=0。
- 🔴 **未受核**（⛔ 记绿也⛔ 记红）：C13 裁定②(b) 的「留痕族 红条=0」——ENVBASE′ 主动关掉那族・0 枚是**关出来的**；C10 warden 复测——域B SHIFT（k>=1）枚=0（本腿没进过 SHIFT）。

## 四、为什么**不**花最后那 1 个返工（现读全表算过・⛔ 改判据凑绿）
- 式＝dmg×50×(count+2)×3÷interval・只算器族（剔 FAMILY 两支）且 kind∈{projectile,throw,wand}：最慢＝bw_core_hammer／bw_quiet_gauge dps≈281・bw_red_dial≈382・**最好情况只拉长 1.36×**。
- 要印出 k=1∧k=2 需战斗跨 ≳2 个 authored 周期（interval 现读 150/114/84・shift=54 ⇒ ≈300 帧）・实测 66%→死只有 33～48 帧・满血致死 ≈50～90 帧 ⇒ **缺 3～6 倍**。补得上这缺口的只有动生产码的 SMOKE 火力档位或砍升级＝⛔ 禁；置血拉长＝⛔ 禁。⇒ 再跑三趟只会重印同一枚红・白占额度⑲。

## 五、请主窗裁（本窗⛔ 自改判据・⛔ 合票）
1. C3「恰3」＋C4「名≥2」是否改到**关掉 SMOKE 火力乘数**的形态下量（另立尺・需新票面）；或
2. 按令面出口收 Ⅲ 档＋S17/S18 弱旁证（⚠ 该两件的版本不可核与层→身份映射冲突见 `SPR61_唤巡核验_T063停报_v1.md:32`）；或
3. 收本腿的**机制结论**为可交付：三相实机腿在 SMOKE 档位下**结构性观测不到** authored 相位门・并给「50 帧打死 Boss ⇒ 相门永不触发」另立产品票（真游戏里该不该发生由主窗判）。

## 六、产出与纪律
- 腿件：`_tools/spr61/leg_t063pp.sh`=7ef4ff06（〇a2b 选型账＋C14・判据一枚未动）・`SPR61T63PP__live.gd`=c68793a1（新增 FRM／BAND／SUM 逐帧账・编译闸 rc=0・负控过）・驱动 run1=0d33946c／run2=0604f980。
- log 面：run1 warden／sov／third＝195a1ded／3b59f658／e71f877e・run2＝9a83719f／4ec12f17／241d9a7e（chk＝16a1eb7b／82a1afcc／423cdddd・6deefb69／867d9d41／2d8b9c64）。
- 冻结表二十七取面 d68418b5・`md5sum -c` OK=39／FAILED=0・scripts/ 漂面=0・boss.gd 收口面=起程现读=02348e2639dc52da58c5a6dafd4411e7・⛔ commit／push／刷表＝本窗一律未动（HEAD 仍 3ae2c85・git status 净）。
- 已知印面缺陷（如实报・⛔ 影响判据）：`SUM|逐帧账` 的 max_hp 读到 -1.0＝`_finish` 时 Boss 节点已释放・权威 max_hp 见 `BOSS|读到` 与两枚 BAND 行；修它不需起引擎・等主窗一句话。
- 已判收件（⛔ 回改）：leg_t063p.sh=26162a71・SPR61T63P__live.gd=81379243・run2 旧三相 log 81be74b2／67d01e3c／cbde6a7c・两份在册简报——本腿全程只读。
- 下票预告：S62 票1 要改 `_tools/_template/leg_common.sh` ⇒ 会破**所有在册腿件**的 `lg_face "$COMMON" "3d97d9b3"` 钉面・与「⛔ 动在册腿件」正面冲突・起工前先请主窗定口径。
