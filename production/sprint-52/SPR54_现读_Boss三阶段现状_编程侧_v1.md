# SPR54・现读・Boss 三阶段现状（只读短报）・编程侧 v1（12-20）

令＝主窗 12-20 电（作者问「比得上《战魂铭人》阿修罗三阶段吗」的尺面）・射程＝**只读现读**・⛔ 动 `scripts/`／`resources/`・⛔ 起引擎（额度⑲ **0／起窗 1＋返工 2 未动**）・⛔ 自裁设计（只列事实与空缺）
件面现读＝`boss.gd`（`cac2c26b`／941）・`boss2.gd`（`8ad6222d`／39）・`boss3.gd`（`f91cc17f`／43）・`data.gd`（`ac37e52d`）・`game_main.gd`（`5bb7cc96`）

## 一・三 Boss 是不是三只

⚠ **一只半**：`boss2.gd:1`／`boss3.gd:1` 皆 `extends PrismWarden`・覆写体只有 `setup()`＋`_enter_phase()`（super 后改色）⇒ 全部差异＝主题偏移 +0/+4/+2（`boss.gd:101`／`boss2.gd:25`／`boss3.gd:29`）・脉冲间隔 3.0/2.2/2.6s（`boss.gd:10 const`＋`:18 var`／`boss2.gd:31`／`boss3.gd:35`）・血量基数 320/360/360（`boss.gd:106`／`boss2.gd:29`／`boss3.gd:33`）・tint 数据驱动・`dmg=2`/`speed=42` 恒等（`data.gd:585-589` 在册抄表）
🔴 **分岔闸＝`boss.gd:172` `if codex_id == "prism_warden":`** ⇒ authored 相位机器（SHIFT／declaration／combo／sequence）**只守望者走**；熔潮／玄渊落 `:185` else＝`_tick_combat()`（`:624`）＝**追击＋每 `skill_interval` 一发 `_pulse_theme` 环＋22px 接触伤**，零阶段专属招式。出场层＝warden `(n-4)%8==7`（`game_main.gd:4597`）／sovereign `%16==15`（`:4602`）／third `%32==23`（`:4608`）・优先链 third>sovereign>warden（`:4873-4890`）・campaign F7 另有 `FacelessScript`（`:4891`・非本骨架）

## 二・状态机与触发条件（现读）

- INTRO→ACTIVE＝计时 `phase_t >= INTRO_DUR 1.6s`（INTRO／DYING 免伤）｜`boss.gd:11・176・189・839`
- ACTIVE→PHASE_2＝`hp <= 0.66*max_hp`（阈值单源 `phase_thresholds`）・**warden 等动作收尾**（`pending_phase`）⇒ 进 `SHIFT_1` 54 拍；**generic 支即时切**｜`data.gd:285`・`boss.gd:569-581`／`:193-194`
- PHASE_2→PHASE_3＝`hp <= 0.33*max_hp` ⇒ `SHIFT_2`（同上）・warden 独享防跨相钳制（一发跨过两阈值 ⇒ `hp = 0.33*max+1`・保 PHASE_2 不被跳过）｜`boss.gd:571・848-849`
- 破防／暴露／死亡＝`BREAK_THRESHOLD 3` 次有效击破 → `_enter_core_exposure(CORE_EXPOSURE_FRAMES 60 拍)`・盾反罚 `punish_state=="stagger"` 同效・三只皆**免晕**（`apply_stun` 空实现）・`apply_parry_punish` 对非 warden 直接 `return`・`hp<=0` → DYING `DYING_DUR 1.2s`＋碎裂 6 枚｜`boss.gd:14-15・850-856・872-883・897・861・901-941`

## 三・逐 Boss 阶段差异（真质变 vs 数值）

**棱镜守望者（authored・`data.gd:282-309`＋招式行 `:196-264`）**：一阶段 3 招 `w1_bolt 直射 320px`／`w1_measure 冲锋 260×28 击退12`／`w1_rule_pulse 断环 r112 gap90°`・普通间隔 **144 拍**・declaration=`w1_measure`
二阶段＝**多两招**（4 招）：`w2_fan 60° 扇`・`w2_mirror_arc 盾反判 120° punish=stagger`・`w2_rule_pulse_a 360° field`・`w2_rule_pulse_b 断环 r144`・间隔 **108 拍** ⇒ 新出现＝**盾反交互窗**＋更大半径环
三阶段＝3 招含 **combo 三段 `w3_verdict`**（红条 dash 176×28 → 白弧 parry 120° 伤2 → 断环 r160）**＋旋转环**（`w3_rule_pulse` 独有 `rotation_speed_frames=120`）・间隔 **84 拍**・`state_signature=verdict_clear_exposure`
⇒ 判定＝**招式表换血＋节奏提速＋新交互（盾反／旋转环）＝真质变**；数值面＝间隔 144/108/84 拍、单招伤害 1〜3（`data.gd:196-256` 逐行）
**熔潮主宰／玄渊之主（generic・`boss.gd:624-654`）**：一二三阶段之别＝**换 tint＋换一条 `FLOOR_THEMES` 环境的 `_pulse_theme` 表现＋阈值即切**（`:647-648・662-674`）・招式＝同一条脉冲环（无扇／无冲锋／无 combo／无盾反窗／无 SHIFT 演出／无 declaration）・`skill_interval` 一阶到三阶同值（2.2／2.6 常数）
两只有而守望者无的＝**无**（authored 面全在 warden 侧）・共同项＝阶段增援 `_call_reinforcement`（`boss.gd:721-756`・`Data.SQUADS` 权重随机吃 `Game.rng`・**构成不随阶段变**・只调 0.25s/枚延迟）

## 四・ARENA_BREAKS 6 件（`game_main.gd:5282-5289`）

`prism_warden|1` 浮晶棱碎 PHASE_2・wall・pierce／span3・pre4／post8・产物 VOID｜`prism_warden|2` 光环扫场 PHASE_3・floor・ring／6・4/8・VOID
`pyrothalassian|1` 裂纹被砸开 PHASE_2・floor・band／9・4/8・HAZARD｜`pyrothalassian|2` 熔沟合围 PHASE_3・floor・twin／9・6/8・HAZARD
`third_boss|1` 浮碑落砸 PHASE_2・wall・corner／3・4/8・VOID｜`third_boss|2` 黑潮上涌 PHASE_3・floor・rim／1・6/8・HAZARD
挂点＝唯一入口 `boss.gd:660-661`（三 Boss 同源）・`arena_event` 首行 `phase_k<1` 即退＝**ACTIVE 入场无件**・房型硬前置只动 boss 房・`_arena_ev` 非空即拒叠拍（`game_main.gd:5314-5327`）・三拍＝预告刻痕（`:5349`）→落→复位・`frenzy` 档把 `pre` 减 2（`:5340`）

## 五・明显缺什么（事实空缺・⛔ 设计建议）

1. 两只 Boss 的「三阶段」现在＝色＋间隔＋环境产物，**无阶段专属招式**（分岔闸 `boss.gd:172`／`:662`）；authored 机器是 warden 私有（`codex_id` 硬判）
2. 切换的可看面只有碎片 tint・`sfx("boss_phase")`・SHIFT 54 拍内部计时・场地预告刻痕；**镜头／血条分段／UI 播报＝0**：`grep -rn 'shift_stage\|stage_rule_signature\|action_state' scripts/` 除 `boss.gd` 自身外**命中 0 个消费者**
3. 贴图三只共用（`boss_prism_core`／`_shard`／`_death_shard`・`boss.gd:126・131・927`）＝换阶段／换 Boss 无外形质变；增援亦不吃阶段（`boss.gd:723-756`）・`_reinforced := [false,false,false]` 声明后**全文件仅 1 处命中＝零读写**（`boss.gd:39`・已 grep 坐实）
4. **在册机检缺位**：`validate.gd` 对 Boss 只有 `_check_boss_weapons()`（`:103・:660`＝专武侧）；相位链靠 `SMOKE_BOSS` 钩另跑（`game_main.gd:383-384` 火力×5 提速・历史件在 `_tools/s48_attach/logs/`）・**SPR54 ENVBASE 未开 `SMOKE_BOSS`／`SMOKE_ARENA`**（`:5562`）⇒ 本轮回归腿未覆盖三阶段行为面
5. 阈值语义两侧不一致＝warden 等动作收尾＋防跨相钳制（`:569-581・848`），generic 即时切且**可被一发大伤跳阶**（`:193-196` 无钳制）
