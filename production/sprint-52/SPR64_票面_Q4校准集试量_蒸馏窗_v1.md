# SPR64・票3之二・Q4 校准集试量 v1（蒸馏窗・只读 T076・只报不判）

现读基＝HEAD `c12e791`・扫描瞬间 `git status --porcelain` 共 2 枚＝本窗 1（＝本件面）・非本窗 1＝production/sprint-52/SPR64_简报_T073小件并票_编程侧_v1.md・⛔ 动 `scripts/`／`resources/`／`_tools/spr47_art/_r33_refs_v1/`／BOARD／v7・⛔ commit／push・⛔ 起引擎・⛔ 判收・⛔ 自裁・本令未给行限・自设 <=46 行且单行 <=470 字・额度⑲ 起窗 1／返工 0（限 2）
依据＝圈名单 `production/sprint-52/SPR64_主理人裁定_Q4校准集圈名单_v1.md:7`・`production/sprint-52/SPR64_主理人裁定_Q4校准集圈名单_v1.md:8`・`production/sprint-52/SPR64_主理人裁定_Q4校准集圈名单_v1.md:9`・口径 `production/sprint-52/SPR64_主理人裁定_Q4校准集圈名单_v1.md:21`・裁语「作废重读」`production/sprint-52/SPR64_主理人裁定_Q4校准集圈名单_v1.md:15`・面值「以现读面号为准」`production/sprint-52/SPR64_主理人裁定_Q4校准集圈名单_v1.md:16`。
承前＝`production/sprint-52/SPR64_票面_Q4校准集候选清单_蒸馏窗_v1.md:26`・尺锚＝30° 等分 `_tools/spr47_distill/s49_quality/an_s49q_measure.py:89`・剔轮廓带 `_tools/spr47_distill/s49_quality/an_s49q_measure.py:132`・α 二值 `_tools/spr47_distill/s49_quality/an_s49q_measure.py:73`・色族表 `_tools/spr47_distill/s49_quality/an_s49q_measure.py:41`・读图 `_tools/spr47_art/s47_r33_body9/_r33b9_body_v1.py:184`・箱宽与中性阈另由本刀常量断言。
尺＝⛔ 复制源码＝自 `_tools/spr62_q4/s62_q4_probe.py` 现读摘 176 行（labelize／band_mask／comps／one／tone／slices）逐字 exec・唯一形变＝把 one 写死的 U 比例 0.10 与外环阈 0.60 提成入参（默认值不动・补丁 3 处）・并以 bw0 复现 `_tools/spr62_q4/q4_trial_readings_v1.md` 「正典 minotaur_hurt」四格＝nin／主色标占比／A2／C2／B2／明度箱数 全等 4／4 ⇒ 同尺同口径。
口径＝bw1（剔轮廓带）・色标取「族」（⛔ 族×明度箱）・分母按内部可见 px 归一到每 1024 px・条带按在册判据切 64 格・单位数＝正 22 格／负 40 格・逐件逐格与全档扫描另落 `_tools/spr64_cal/s64_q4_trial_readings_v1.md`。

## 一・名单钉盘（面号→路径・逐枚现读 md5 不合即红・⛔ 新起名册）
| 组 | 家_动作・件（末两段）・面号 | 画幅・单位 | 在册目视句（摘） |
|---|---|---|---|
| 正 | `minotaur／hurt` `minotaur／_strip_hurt.png` `1b852846` | 256×64・64 | 腰带扣（整条 AI 线唯一纹样） |
| 正 | `slime／hurt` `slime／_strip_hurt.png` `d173dc36` | 256×64・64 | 青绿躯＋亮青高光（三阶） |
| 正 | `slime／idle` `slime／_strip_idle.png` `d9d03fd2` | 256×64・64 | 肩部亮青高光（三阶明暗） |
| 正 | `slime／idle 黑砂` `out_f8c_slime_idle／_strip_slime_idle_relift8.png` `76c3aca5` | 512×64・64 | 躯干干净深青・噪斑消失 |
| 正 | `plant` `monsters／plant.png` `b1f4cbef` | 32×32・整件 | 轮廓/点缀目视在（批 9 锁档） |
| 正 | `beholder` `monsters／beholder.png` `1dcedf03` | 64×64・整件 | 轮廓/点缀目视在（批 9 锁档） |
| 负 | `minotaur／hurt 在售` `monsters／minotaur_hurt.png` `8f65e434` | 256×64・64 | 腰带扣纹样消失（只剩暗带） |
| 负 | `slime／hurt 在售` `monsters／slime_hurt.png` `bc542215` | 256×64・64 | 残留奶油色碎点（老木 160／骨白 67） |
| 负 | `slime／idle 噪斑 f8` `out_f8_slime_idle／_strip_slime_idle_relift8.png` `42b174c7` | 512×64・64 | 躯干新出棕褐噪斑 |
| 负 | `slime／idle 噪斑 f8b` `out_f8b_slime_idle／_strip_slime_idle_relift8.png` `b2ad9495` | 512×64・64 | 躯干新出棕褐噪斑 |
| 负 | `slime／idle 在售` `monsters／slime_idle.png` `99476b5e` | 512×64・64 | 现面在册无目视句 |
| 负 | `beholder／die 在售` `monsters／beholder_die.png` `4ff2ead2` | 512×64・64 | 色温句・非噪斑非纹样 |
- ⛔ 入册三件（照裁语不入组）・读数只列侧表＝`raw idle_q1` `42fef38c`／`icon diamond` `7957ab64`／`icon cards` `5c523350`・另锚 19 枚只作画幅与色数基准。

## 二・方向一致检（组级〔min／中／max〕・归一到每 1024 内部 px・正例应高于负例）
| 候选档 | 正例 | 负例 | 方向 | 比值 | 可分性 |
|---|---|---|---|---|---|
| A・K1・U10%・β60% | 1.04／6.9／41.26 | 1.04／4.32／41.85 | 一致 | 1.6 | 否・下沿同值 |
| A・K2・U10%・β60% | 1.04／5.62／33.54 | 1.04／4.12／28.31 | 一致 | 1.36 | 否・下沿同值 |
| A・K3・U10%・β60% | 1.04／4.71／27.36 | 1.04／3.62／17.23 | 一致 | 1.3 | 否・下沿同值 |
| A・K4・U10%・β60% | 1.04／4.31／25.4 | 1.04／3.18／13.54 | 一致 | 1.36 | 否・下沿同值 |
| B・K2・U10%・Δ4・β60% | 0.0／4.57／20.63 | 0.0／8.43／24.27 | 🔴 反 | 0.54 | 否・下沿同值 |
| C・K2・U10%・β60% | 0.0／4.35／27.36 | 0.0／3.15／28.31 | 一致 | 1.38 | 否・下沿同值 |
全档合计＝扫 29 档（A 归一 4＋A 绝对 4＋C 之 U×β 9＋B 之 K×U×Δ×β 12）・方向一致 13 档・零重叠（正 min>负 max） 0 档＝一档不得・中位差最大者＝A・K1・U10%・β60%・中位差 2.58・仍因 正 min 1.04 <= 负 max 41.85 不得分。
按家看＝minotaur 正 27.97 对 负 19.13（一致）／slime 正 4.31 对 负 2.92（一致）／beholder 正 11.55 对 负 8.75（一致）・同家正负俱在盘者 3/3 向一致（承 `production/sprint-52/SPR64_票面_Q4校准集候选清单_蒸馏窗_v1.md:26`）・⛔ 单家撑盘＝slime 一线同时供正负两组・plant 侧无同家负例・beholder 负例只有色温句（非噪斑非纹样）。

## 三・判读候裁（⛔ 自裁・⛔ 立阈・只报方向与射程）
- 方向一致按族计＝A归一 4/4／A绝对 0/4／C 9/9／B 0/12（共扫 29 档・逐档档名见侧表反档栏）・最强档＝C・K2・U20%・β50%・比值 1.77・正 0.52／5.62／27.36 对 负 0.52／3.18／28.31・A 四档俱一致而比值仅 1.3-1.6・B 族（同族明度微结构）0/12 一致＝整族反档。
- 🔴 按件等权复核（每件先取格中位・防正 22 格对负 40 格的汇格偏置）＝A・K2 正 9.22 对 负 3.58（一致・比 2.57）／C・K2 正 7.95 对 负 2.98（一致・比 2.66）／B・K2 正 5.48 对 负 8.58（🔴 反・比 0.64）／A・K4 正 6.01 对 负 3.57（一致・比 1.68）・与汇格口径同向 4／4・零重叠 0／4。
- 🔴 关键不在中位方向而在区间重叠＝零重叠（正 min>负 max）汇格 0／29 档・件等权 0／4・正负区间互探⇒ 取不出「正例整段在上」的缝（连 min 都取不齐）・`production/sprint-52/SPR62_票面_Q4纹样定义提案_蒸馏窗_v1.md:30` 那类据现量立阈在本盘仍不成立・候裁走「暂缓（已尽力）」或加料。
- 参数敏感性＝C 随 U 放宽两侧同抬（U5% 正 3.68 负 2.49／U10% 正 4.35 负 3.15／U20% 正 5.62 负 3.18）・B 随 Δ 放宽两侧同抬而方向不改（Δ2 正 4.57 负 7.85／Δ4 正 4.57 负 8.43／Δ6 正 3.66 负 7.07）・A 绝对处数档＝正 1.0／5.0／15.0 对 负 2.0／5.0／23.0＝与归一口径反向（`production/sprint-52/SPR62_票面_Q4纹样定义提案_蒸馏窗_v1.md:26`）・⛔ 本窗择档。
- 加料候选（候裁・⛔ 本窗自圈）＝⑴ 真噪斑件首次入尺（`42b174c7`／`b2ad9495` 共 16 格・其中 A2>=3 者 14 格）・⑵ 正例侧再补 S57 之后目视含「纹样」字样的判收件（现读在册目视句只撑到圈定这六件）・⑶ 对方 ASTC 基线仍缺（须授权）・⑷ ⛔ 入册的 raw／icon 若解禁则需先裁「画幅外」与「第三类」两条。
- 盘证＝`_tools/perfectpixel_eval/out_w4/minotaur/_strip_hurt.png` 切四格与 `hurt_q1_64.png`…q4 逐像素同面 4／4（该目录 4 枚）・＝T075「条带即换面前在售」再进一步・承 `production/sprint-52/SPR64_票面_Q4校准集候选清单_蒸馏窗_v1.md:26`・本窗 ⛔ 翻案。
- 边界・写盘＝本件＋`_tools/spr64_cal/s64_q4_trial_readings_v1.md`＋`_tools/spr64_cal/` 四件（本刀＋自证刀＋读数表＋运行日志）・`_tools/` 系 gitignored（`.gitignore:6`）⇒ 只读性以本条写点清单自证・⛔ 拿 `git status` 当 `_tools/` 的证据・未起引擎・名单与参数取值候主窗裁・额度⑲ 返工计 0／限 2。
