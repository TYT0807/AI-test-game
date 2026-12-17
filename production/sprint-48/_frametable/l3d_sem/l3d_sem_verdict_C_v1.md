# S48・单 C・职业面 L3d 段语义目视判定表 v1（分层抽样 20 条・帧表窗 12-14）

- 抽样＝`out/c_sample_manifest_v1.jsonl`（36376b4e・s48_c_sample_v1：职业×攻击×seg3 帧框 300 行・45 层（基础英雄 token・含武器变体各自成层）等距 floor(i*45/20) 选 20 层各 1 行・层内 ord 最小・⛔ 挑好看的）。
- 目视板＝`out/clipboard_c/`（渲板器 s48_c_clipboard_v1・log md5-8 f3936e09・20 板全出・缺 0）・读板底账＝`out/c_visual_obs_v1.md`（批 C-1~C-20・读板当场落账・本表逐行回链底账批号）。
- 小怪面基数＝l3d_sem_verdict_B1/B2/B3_v1.jsonl 运行时现读（共 72 行・⛔ 手填）・对照见汇总。
- 语义枚举＝前摇|打击|后摇|位移|待机|其他；段内复合用「→」（主理人 12-14 裁定口径沿用）。
- ⛔ 本件只出判定・打回执行权在主理人窗・⛔ 动正典。

| 序 | 层 | 单元 | clip | n | lens | 机判strike | 一段 | 二段 | 三段 | 打击帧 | 打击段 | 盲区 | 置信 | 底账 | 理由 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 0 | adeline | `unit_hero_adeline.asset` | `skill3Ready` | 8 | [2, 3, 3] | 1 | 前摇 | 前摇 | 后摇 | 无 | — | — | 中 | C-1 | seg1(0-1) 站姿持晶杖 idle 状・seg2(2-4) 前倾举杖蓄力（青绿晶光增大）・seg3(5-7) 收势回站；Ready 态 clip・无打击爆发读数；机判 ss=1＝把站姿记击（语义误读候选） |
| 17 | aimi | `unit_hero_aimi_queen.asset` | `Skill2` | 8 | [2, 4, 2] | 2 | 前摇 | 前摇 | 其他→后摇 | 无 | — | — | 中 | C-2 | seg1(0-1) 小形态站定・seg2(2-5) 暗影膨胀蓄力（紫团增大＋绿焰舔边・5 最满）・seg3(6-7) 收缩后凝出镰/杖形；凝聚/召唤系・无打击爆发；机判 ss=2＝把膨胀峰记击（语义误读候选） |
| 21 | alessia | `unit_hero_alessia.asset` | `attack0` | 7 | [2, 3, 2] | 2 | 前摇 | 打击 | 后摇 | 2 | 2 | — | 高 | C-3 | seg1(0-1) 站姿・seg2(2-4) 白银大弧横斩（峰2・3 续扫・4 落收）・seg3(5-6) 回站；三段式完全成立；ss=2 合 |
| 31 | brunhild | `unit_hero_brunhild.asset` | `divineSkill` | 15 | [8, 4, 3] | 1 | 前摇 | 打击 | 后摇 | 8 | 2 | — | 高 | C-4 | seg1(0-7) 蓄力升旗（焰随蓄增大・7 最满）・seg2(8-10) 红橙焰爆（峰8）・seg3(11-14) 焰退消散（紫蓝余焰）；ss=1 失配（机判把蓄力末峰记击） |
| 45 | dolly | `unit_hero_dolly.asset` | `attack0` | 8 | [2, 2, 4] | 1 | 前摇 | 打击 | 后摇 | 2 | 2 | — | 高 | C-5 | seg1(0-1) 站姿持双刃・seg2(2-3) 白青斩弧（峰2・3 续扫）・seg3(4-7) 空隙帧＋回站；ss=1 失配（把站姿记击） |
| 60 | erdene | `unit_hero_erdene_huntingdragon.asset` | `skill1` | 15 | [2, 11, 2] | 1 | 前摇 | 打击 | 后摇 | 2 | 2 | — | 高 | C-6 | seg1(0-1) 蹲身引弓/唤龙（1 橙痕起）・seg2(2-11) 红龙扫击长段（2 龙首扫出・3-9 横扫连击・10-11 回收）・seg3(12-14) 龙盘回站；击点=2；ss=1 失配 |
| 65 | feiyu | `unit_hero_feiyu.asset` | `combo` | 22 | [7, 3, 12] | 1 | 打击 | 打击 | 打击→后摇 | 8（首击 1・次击 11・16・18） | 1・2・3 | 是 | 中 | C-7 | 全程连击：seg1(0-6) 连拳（1・6 绿弧）・seg2(7-9) 连击（8 绿大弧＝主峰）・seg3(10-21) 长连击尾（11・16・18 绿弧）→无前摇段；三段模型对 combo 失效＝盲区行；ss=1∈[1,2,3] 合 |
| 78 | hannah | `unit_hero_hannah.asset` | `frontKick` | 8 | [3, 3, 2] | 2 | 前摇 | 打击 | 后摇 | 3 | 2 | — | 高 | C-8 | seg1(0-2) 蓄势（足部橙焰点火）・seg2(3-5) 前踢（3 踢出＝峰・橙焰随足・5 收腿）・seg3(6-7) 回站；击点=3；ss=2 合；loop=1 机检注记 |
| 129 | hannahsniper | `unit_hero_hannahsniper.asset` | `backRoll` | 8 | [2, 2, 4] | 1 | 前摇 | 位移 | 后摇 | 无 | — | — | 高 | C-9 | seg1(0-1) 蹲伏蓄势・seg2(2-3) 后翻滚（位移）・seg3(4-7) 起身回站；位移 clip 无打击帧；机判 ss=1＝把蹲伏记击（语义误读候选・同 B geisha dodge 型）；loop=1 机检注记 |
| 144 | hillding | `unit_hero_hillding.asset` | `heavyCombo0` | 6 | [2, 2, 2] | 2 | 前摇 | 打击 | 后摇 | 2 | 2 | — | 高 | C-10 | seg1(0-1) 站姿・seg2(2-3) 白灰旋扫大弧（峰2）・seg3(4-5) 回站；击点=2；ss=2 合 |
| 160 | ixchel | `unit_hero_ixchel.asset` | `skill1Combo` | 8 | [3, 3, 2] | 2 | 前摇 | 打击 | 后摇 | 3 | 2 | — | 高 | C-11 | seg1(0-2) 举爪蓄势（暗紫能量）・seg2(3-5) 暗爪连扫（峰3-4）・seg3(6-7) 回站；击点=3；ss=2 合 |
| 164 | kilulu | `unit_hero_kilulu.asset` | `skill1` | 12 | [2, 4, 6] | 2 | 前摇 | 其他 | 后摇 | 无 | — | — | 低 | C-12 | seg1(0-1) 蹲伏・seg2(2-5) 俯身下压（4 压平＝动作谷・无特效）・seg3(6-11) 起身回站（长段）；无打击特效读数・读作俯身压地（疑击无据）→打击帧=无；closed=0.800 贴线（机检注记） |
| 172 | lionknight | `unit_hero_lionknight.asset` | `combo0` | 7 | [3, 2, 2] | 1 | 前摇 | 打击 | 后摇 | 3 | 2 | — | 高 | C-13 | seg1(0-2) 蹲身蓄势（武器拖地）・seg2(3-4) 青蓝大弧斩（峰3）・seg3(5-6) 回站；击点=3；ss=1 失配；loop=1 机检注记 |
| 192 | penhaligon | `unit_hero_penhaligon.asset` | `dashAttack` | 9 | [2, 4, 3] | 1 | 前摇→位移 | 打击 | 后摇 | 2（次击 1） | 1・2 | — | 中 | C-14 | seg1(0-1) 蓄势前倾＋1 起手刺（白痕起）・seg2(2-5) 冲刺刺斩复合（红披风拖影＋白痕）・seg3(6-8) 减速回站；位移×打击复合行；击点=2；ss=1∈[1,2] 合；loop=1 机检注记 |
| 209 | rana | `unit_hero_rana.asset` | `frontSlash` | 8 | [3, 2, 3] | 2 | 打击 | 打击 | 后摇 | 0（次击 4） | 1・2 | — | 中 | C-15 | seg1(0-2) 白弧连斩（0 首帧即斩・弧在左下・2 续斩）・seg2(3-4) 过渡站＋4 第二斩・seg3(5-7) 回站；clip 起点即击・前摇缺失（疑截取自连段中段）；closed=0.810 机检异常随片报；ss=2∈[1,2] 合 |
| 216 | ruthven | `unit_hero_ruthven_god_crazy.asset` | `Skill1` | 12 | [4, 3, 5] | 1 | 打击→前摇 | 打击 | 打击→后摇 | 7（首击 0・次击 5） | 1・2・3 | 是 | 中 | C-16 | seg1(0-3) 红弧起斩（0）＋暗聚蓄力（2-4）复合・seg2(4-6) 红痕斩（5-6）・seg3(7-11) 红大弧横扫（7-8＝主峰）＋红光回势收；段1 多动作并段＝盲区行；主击=7；ss=1∈[1,2,3] 合（首斩 0） |
| 262 | selenis | `unit_hero_selenis.asset` | `skill2` | 11 | [7, 2, 2] | 1 | 前摇 | 打击 | 后摇 | 7 | 2 | — | 高 | C-17 | seg1(0-6) 长站姿蓄（7 帧 idle 状）・seg2(7-8) 白青大弧斩（峰7・8 续扫）・seg3(9-10) 回站；击点=7；机判 ss=1 与 pre_frames=7 自相矛盾（击点若=帧7 应属段2）＝机检字段异常报蒸馏窗；目视打击段=2 |
| 271 | vesper | `unit_hero_vesper.asset` | `skill3` | 14 | [4, 4, 6] | 1 | 前摇 | 打击 | 后摇 | 4（疑次击 11） | 2 | — | 高 | C-18 | seg1(0-3) 举镰蓄势・seg2(4-7) 红大弧横扫（峰4-5・6 续・7 收弧）・seg3(8-13) 弧尾＋回镰收势（11-12 疑次击小弧）；击点=4；ss=1 失配 |
| 280 | xuanshe | `unit_hero_xuanshe.asset` | `combo0` | 14 | [4, 6, 4] | 2 | 前摇 | 打击 | 后摇 | 5（读数弱） | 2 | — | 中 | C-19 | seg1(0-3) 起手舞姿（蹲・扬臂）・seg2(4-9) 连击段（纯动作・无特效弧・击读数弱）・seg3(10-13) 收势；击点=5 读数弱；ss=2 合；击点=5＝bnd[3]+2 超出 +1 → 同位✗ |
| 286 | yoiko | `unit_hero_yoiko.asset` | `attack2` | 7 | [2, 2, 3] | 1 | 前摇 | 打击 | 后摇 | 2 | 2 | — | 高 | C-20 | seg1(0-1) 蹲蓄・seg2(2-3) 红大弧斩（峰2・3 续）・seg3(4-6) 弧尾＋冲刺拖尾残势；击点=2；ss=1 失配；loop=1 机检注记 |

## 三结论对照（现算・职业面 vs 小怪面）

| 指标 | 职业面 C（本表 20 行） | 小怪面 B（72 行） |
|---|---|---|
| 一段含前摇 | 18/20=90.0% | 66/72=91.7% |
| 打击所在段含段2 | 16/16=100.0% | 67/70=95.7% |
| 主击帧在段2 | 14/16=87.5% | 56/70=80.0% |
| 击点与段边界同位 | 13/16=81.2% | 49/70=70.0% |
| 机判strike_seg与目视打击段同位 | 9/16=56.2% | 39/70=55.7% |

## 汇总（现算）

- **行数**＝20
- **判定来源**＝["目视"]
- **置信分布**＝{"中": 7, "高": 12, "低": 1}
- **盲区行**＝[[65, "unit_hero_feiyu.asset", "combo"], [216, "unit_hero_ruthven_god_crazy.asset", "Skill1"]]
- **无击行**＝[[0, "unit_hero_adeline.asset", "skill3Ready"], [17, "unit_hero_aimi_queen.asset", "Skill2"], [129, "unit_hero_hannahsniper.asset", "backRoll"], [164, "unit_hero_kilulu.asset", "skill1"]]
- **复合段行**＝[[17, "unit_hero_aimi_queen.asset", "Skill2"], [65, "unit_hero_feiyu.asset", "combo"], [192, "unit_hero_penhaligon.asset", "dashAttack"], [216, "unit_hero_ruthven_god_crazy.asset", "Skill1"]]
- **职业面三结论**＝{"行数": 20, "一段含前摇": "18/20=90.0%", "有击点行": 16, "打击所在段含段2": "16/16=100.0%", "主击帧在段2": "14/16=87.5%", "击点与段边界同位": "13/16=81.2%", "机判strike_seg与目视打击段同位": "9/16=56.2%"}
- **小怪面基数（B1+B2+B3 现读 72 行）**＝{"行数": 72, "一段含前摇": "66/72=91.7%", "有击点行": 70, "打击所在段含段2": "67/70=95.7%", "主击帧在段2": "56/70=80.0%", "击点与段边界同位": "49/70=70.0%", "机判strike_seg与目视打击段同位": "39/70=55.7%"}
- **机检异常closed≥0.8或>1**＝[[209, "unit_hero_rana.asset", "frontSlash", 0.8101]]
- **loop=1攻击clip**＝[78, 129, 172, 192, 286]

## 上报项

1. **分层全覆盖不可行（候裁）**＝帧框实测 45 层 > 票面 20 条；本件取等距 floor(i*45/20) 覆盖 20 层（层键＝基础英雄 token・hannahrevolver/hannahshotgun/hannahsniper 武器变体各自成层）；未触及 25 层＝adira・akaisha・annice・bunny・clara・dragon・feim・gangdan・hannahrevolver・hannahshotgun・hayfa・hualing・katherine・licco・linxiao・olivia・qifeng・rosilia・sakari・seebee・uliana・wufei・yangkyi・youzi・yufeng——候主理人裁是否补切片轮换。
2. **职业面三结论核对**＝段1 含前摇 18/20＝90.0%（小怪 91.7%・同量级）；打击所在段含段2 16/16＝100%（主击帧在段2 14/16＝87.5%・小怪 80.0%）；击点同位 13/16＝81.2%（小怪 70.0%・职业面略高但样本小）；机判 strike_seg 同位 9/16＝56.2%（小怪 55.7%・两面同量级）——**小怪面三结论在职业面大体成立**；例外行＝feiyu・rana（段1 即打击・combo/截段起点）；机判 strike_seg 两面都只有 ~56% → 击点判读照旧以目视为准。
3. **无击 clip 4 行**＝adeline（skill3Ready 就位态）・aimi（凝聚/召唤系）・hannahsniper（backRoll 位移）・kilulu（俯身压地疑击无据）——帧表工坊口径：此类 clip 若进帧表需按非攻击语义处理・候主理人裁。
4. **机检面异常读数随片报（报蒸馏窗参考）**：closed≥0.8＝ord209 rana/frontSlash 0.810（kilulu 0.800 贴线）；机判字段自相矛盾 1 例＝ord262 selenis/skill2（机判 ss=1 与 pre_frames=7 冲突・击点=帧7 应属段2）；loop=1 攻击 clip 5 行＝ord78/129/172/192/286；机判语义误读 3 行＝adeline/aimi/hannahsniper（把无击段记击・同 B geisha dodge 型）。
5. **落点**＝本窗 `out/`；`production/sprint-48/_frametable/l3d_sem/` 由主理人代移（12-14 短唤口径③）。
