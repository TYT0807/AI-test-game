# SPR58・票面・headless 帧预算（编程侧・只读分析）・v1（12-20）

- 立件＝主窗 S58 首件起工令（只读分析票・≤40 行・⛔ 改码・⛔ 起引擎大趟）。
- **本票零引擎趟**：三问全部从盘上现读答（两车 log＋两 driver＋源码＋在册正典注）；额度⑲ 起窗 **0** 趟・返工 **2** 趟未动。
- 现读基线：HEAD `15aaf59`（T046 判收）・冻结表二十二取 `771381b7`（39/39）。

## 一・`--quit-after` 与墙钟／帧率的关系（现读四条）

1. **它数 idle 帧・不数物理拍**：`_smoke_frame` 在 `_process` 内 `+=1`（`game_main.gd:617`）；`[SMOKE] t=` 每 **150** idle 帧一印（`:638`）。两车印枚 59／58 ×150 ⇒ 约 8850／8700 idle 帧・同量级于 `--quit-after 9000`（差 1–2 个印距）⇒ 判**触顶自止**；⚠ w15 少一印距・本票 ⛔ 起引擎 ⇒ 第三证缺・如实记。
2. **仿真钟走物理墙**：物理恒 **60.1 拍/真实秒**（不随 `Engine.time_scale`／刷新率变・`game_main.gd:579-580`）；每拍 `delta=(1/60)×time_scale=0.0333`；`Game.time += delta`（`game_state.gd:193`・裁-237）⇒ **仿真秒＝真实秒×time_scale**・smoke 下 `time_scale=2.0`（`game_main.gd:209`）。实测吻合：w1 `t=124.4`／墙 71s・w15 `t=125.2`／墙 67s ⇒ 皆 ≈2.0×。
3. **`WALL=1080s` 是外层保险・从来不是终止者**：两车实跑 71s／67s＝预算 **6.2%／6.6%**；`timeout -k 20 1080` 未触发（两腿 driver 皆 rc=0・无 timeout 痕）。
4. 🔴 **idle:物理 交换比不是常数（本票核心发现）**：S43-AUDIO 闸固定于 `physics_frame>=500` 触发（`game_main.gd:630`・log 自报 `source_line=630`）并印两侧计数 —— 同机同码同 seed 相隔 43 分钟的两车：w1 `idle_frame=1185`（比 **2.370**）・w15 `idle_frame=967`（比 **1.934**）⇒ **相差 22%**。漂移正典早已在册：`3845～4346÷1800=2.136～2.414`（n=23・`game_main.gd:621`／`game_state.gd:166`）・`同机两车 idle:phys 实测 2.384～2.411`（`game_main.gd:581-582`）。

## 二・跨腿跑长分岔机制（w15 比 w1 +83 行／kills 87→131／CALAMITY 0→1）

- **先排掉竞争解释＝代码差异**：两腿六个玩法脚本面号**逐字相同**（validate `00bfbcfd`・assets `46c0f1c2`・game_main `5bb7cc96`・data `ac37e52d`・upgrades `6360f916`・slug `fe97e07c`）＋ENVBASE **逐字相同**＋同 `--quit-after 9000`＋同 WALL＋同机 ⇒ 一次干净的天然实验・**分岔属环境・⛔ 代码回归**。（HEAD 异：`0253130` vs `6191c49`・driver 自记「⚠ 只现读不断言・权威尺＝面号」。）
- **机制＝分母错配**：预算以 **idle 帧**计・仿真以 **物理拍**进・两者交换比随负载漂（2.370 vs 1.934）⇒ 固定帧预算交付的拍数与仿真秒**不可复现**；战斗是混沌轨迹・微小差复合成 kills 87→131 与 CALAMITY 0→1。
- **首岔在第 1 条 `t=`**（两档皆行 309）：`t=2.4` vs `t=2.3`・而 floor／room／state／doors／kills／enemies **六字段全等** ⇒ 该瞬时确定性成立・漂的是**钟读数**。
- **+83 行零残项拆解**（⛔ 混记）：`[SMOKE]`+35・DOOR+18・E+15・STALL+9・NAV+5・RESIDUE+2・CALAMITY+1・P−2 ⇒ 全落战斗推进族＝**分岔下游・非独立成因**。
- 🔴 **未闭合项・如实披露（⛔ 留白）**：按 `Game.time×30` 反推的总拍数却相近（w1 3732 拍／约 8850 帧・末比 2.371；w15 3756 拍／约 8700 帧・末比 2.316）・与 kills 差 44 不相容。两条已见结构理由说明该反推不成立：① `game_state.gd:191-192` `if not playing: return` ⇒ 非 playing 期（商店／过场）拍照进但 `Game.time` 不累加 ⇒ 拍数≠`Game.time×30`・且非 playing 占比本身随负载变；② 交换比在单跑内部亦非均匀（w1 首印比 2.083→末 2.371・w15 2.174→2.316）。**能闭合它的一行测量**＝收口印 `Engine.get_physics_frames()`＋`playing` 假值拍数（本票 ⛔ 改码 ⇒ 候令）。

## 三・「headless 帧预算口径」提案（三口・主窗择一或组合）

| 口径 | 内容 | 判 |
|---|---|---|
| **甲・改分母**（推荐・需改码） | 预算改以**物理拍**计：`_physics_process` 内 `if _smoke and Engine.get_physics_frames() >= SMOKE_TICK_BUDGET: get_tree().quit()`；`--quit-after` 降为宽裕外层保险 ⇒ 跑长与负载解耦・收口 `Game.time` 成常数 | 可复现性根治 |
| **乙・只报**（零改码・本票即办） | 每跑收口印三数＋二：`idle_frame`／`physics_frame`／比 R／末 `Game.time`／`playing` 假值拍数；一律**情报・⛔ 判据**（S43-AUDIO 闸行已有此形・推广到收口） | 先有观测再谈阈值 |
| **丙・阈值硬门** | 钉 R 或末 `Game.time` 容差带（如 R∈[2.1,2.5]・`Game.time`∈[120,140]）・出带即红 | ⚠ 把环境噪声升格成判据・与差⑧「RUN 桶⛔判据」正典冲突 ⇒ **只在新立专腿时用・⛔ 并入主尺** |

- **建议＝乙 先立（零额度・本票即办）＋甲 作 S58+ 改码候令**；丙 ⛔ 入主尺。
- ⚠ **附带发现・耦合**：`SMOKE_RESIDUE_RULER=9000`（ENVBASE）与 `--quit-after "$RULER"`（CLI）是**同一个数走两处** ⇒ 只改其一会让留痕探针预算与跑长脱钩；甲口径落地须一并处理。
- ⚠ **同源在册未结项**：正典 `game_main.gd:582` 自记「挂在 idle 墙上的一切计时与 rng 抽样次数都是帧率的函数（裁-236 的 #6/#7/#8 三族同根・本批搬 #7/#8）」＋`:588-590` 自动驾驶计数器属拍计数 ⇒ 本票所见漂移与该簇同源・候主窗核 #6 现状。

## 四・引用件面号（现读・供主窗复核）

`scripts/game_main.gd=b8768dc0`(12247行/614994B)・`scripts/game_state.gd=44b1d3fc`(1454行/61167B)・`_tools/s53_walk/logs/SPR53WK__w1.log=3ef2ffb6`(797行/101413B)・`_tools/s53_reanchor/logs/SPR53RK__w15.log=a4a40977`(880行/105985B)・`SPR53WK__w1.driver.txt=5054e418`(161行)・`SPR53RK__w15.driver.txt=0f53a6bf`(240行)・`SPR57_实施单_清账小票与腿件模板_编程侧_v1.md=a56643a9`(33行)

⛔ 本窗不自宣通过：判收权在主窗。⛔ 未改任何码・⛔ 起引擎・⛔ commit／push／动 index／刷冻结表。