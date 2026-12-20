# SPR59・票面・跨趟 rng 状态漂调研（编程侧・T058・只读・12-20）

只读票：⛔ 改码・⛔ 起引擎・⛔ 刷冻结表・⛔ 动在册腿件・⛔ commit／push。面号一律现读（md5 前8・G8・⛔ 手抄）。判收权在主窗（b3c66b12-…）・本件⛔ 自宣通过。

## 一・取数点（问1）

- 打印口＝`validate.gd:4931` `[SMOKE-HITCIRCLE] FOOTPRINT|rng=%d→%d・fx=%d→%d・group(enemies)=%d→%d…`；取数＝`:4845 rng0 := int(Game.rng.state)`／`:4917 rng1`・同在 `:4837 func _hitcircle_leg()` 内（validate.gd `d492e1b7`・338555B・6097L・⛔ 动）。
- 该腿**纯同步零 await**（`:128` 在册声明；实核 `:80..:131` 内 `await` **真语句 0 枚**——:117/:122/:123/:124/:128/:131 六处命中全是注释）⇒ 整条在 `Validate.run()` 同步栈内跑完；`run()` 调用点＝`game_main.gd:281 var problems := Validate.run()`（`4bf7e4cb`・620264B・12309L・`_ready` 起 :209・:281 无 await）。
- 🔴 播种点＝`game_main.gd:356 Game.rng.seed = int(seed_env)`（SMOKE_SEED=12345）＝ **:281 之后 75 行・同一 `_ready()` 内** ⇒ **FOOTPRINT `rng=` 是播种前快照**：读到的是 SMOKE_SEED 尚未生效时的 `Game.rng.state`。
- 对照点（播种后）＝`validate.gd:3691 rng0 := int(Game.rng.seed)`／`:3692 st0`（`_residue_leg` :3666 内）：五份全趟 log 的 `[SMOKE-RESIDUE-RNG-AGG] rng=` **恒＝12345**・`state=` 起点恒＝`2670981940372460203` ⇒ 该捕获落在播种之后，因 `_residue_leg` 在 :3679／:3683 有 `await get_tree().process_frame`（**早于** :3691）让位。**同一条 run() 内两快照分居播种线两侧**＝本簇形制根。

## 二・为何四档互异（问2）

- 实核＝**六档全互异**（票面所记四档＝T46 t1／T51 b1／k1／k2・另 T56 t1／cmp 各添一档）；同行 `fx=` 六趟恒＝`3039887031760447031`・`group(enemies)=0→0` 恒・`rng0→rng1` 六趟皆自等。
- 因此刻 `Game.rng` **项目侧从未播种、也无可变消费**：`game_state.gd`（`44b1d3fc`・1454L）内 `Game.rng.seed` 写点 **0 枚**（唯一 `rng.seed` 写点＝:395 `fx_rng.seed`）・`Game.rng` 字样 2 枚**全是 `##` 注释**（:513／:867）・`:48 var rng := RandomNumberGenerator.new()`；`game_main.gd:209-281` 内 `Game.rng` 引用 **0 枚**；`turret.gd`（`ed0857bb`）／`assets.gd` **0 枚**；`player.gd`（`163a94d5`・3314L）27 枚全在 1146…2884（战斗／游荡／自证）・`:247 func _ready()` 体内 **0 枚**；`data.gd` **无 `_ready`**・真消费只在 `roll_enemy`（:1046）／`roll_modifier`（:1084）・:707／:808 亦为注释；`dev_overlay.gd:64`（`_build()` :51 内）只**读** `.seed` 供 FPS 显示；`validate.gd` 的 `Game.rng` 引用全在 ≥3691／≥4845／≥5256 或注释（:463／:644-650）⇒ `_check_*`／`_die_leg` 前段零消费。
- ⇒ 票面三候选**逐条否**：①「ENVBASE 前序段消耗随 idle:phys 比变」⛔ 不成立——快照在 `_ready()` 内、**第一帧之前**取走・拍比无从参与；②「validate 段序」⛔ 不成立——六趟同码同段序（`run()` :80 起・:119／:126／:129／:131 序固定）且前段零消费；③「别处 rand」⛔ 不成立——上一行六处排除。
- 余项＝**引擎对未播种 `RandomNumberGenerator` 的初值非进程恒定**（⚠ 候选・**未坐实**：只读票不起引擎・引擎内部行为不在盘上）。
- 支撑（盘上）＝`fx_rng` 六趟恒定，恰因 `game_main.gd:211 Game.reset()` → `game_state.gd:395 fx_rng.seed = int(hash("spr8_fx:%d" % run_seed))`（此刻 `run_seed=0`・其赋值在 `game_main.gd:2001`・晚于快照）⇒ **一播一不播**即解释全观察集・零未解释项；六枚值铺满 int64 全域・正负混杂＝确定性管线给不出此分布。

## 三・判（问3）

- **是否缺陷**：分两层。①对 HITCIRCLE 腿自身 ⛔ 不成立——该门吃的是**差值**（`:4926 bad5 := (0 if rng1 == rng0 else 1) + …`・`:4942 _hc_arm("⑤构造零足迹与离场自证", bad5, …)`），六趟全部 `rng=X→X` ⇒ 腿零消费・门成立・**绝对值不是任何门的输入**。②对量测面 ⚠ **是缺陷**——拿 `FOOTPRINT rng=` 当跨趟复现性判据⛔ 成立（它在播种线之前・天然不可比）。修法＝取数点移到 `game_main.gd:356` 之后（**改码・本票⛔ 改・候裁**）。玩法可复现性不受影响：播种后 AGG 起点 `state=2670981940372460203` 五趟恒等・且 T46 与 T51 b1（同标准 ENVBASE・同 RULER 9000）出口 `state` **逐字等＝`-2722414231487285051`**。
- **是否影响 E1**：⛔ 不影响。五份全趟 log 的 `[SMOKE-META] fingerprint` 各 3 枚・与 T46 **逐字等（`cmp`=True）**（T56 cmp 腿只 2 枚・非全趟不入判）⇒ E1 内容不漂；本枚与 E1 无耦合（E1 面＝房间坐标／kind・不含 rng）。
- **与 T051 物理拍预算的关系**：**正交**。FOOTPRINT 在第一帧之前取走 ⇒ 与 `--quit-after`／`SMOKE_TICK_BUDGET`／idle:phys 比无先后关系・预算改不改都动不了它 ⇒ ⛔ 拿甲闸去钉它・⛔ 把它计入甲闸的复现性账。甲闸钉死的是 `physics_frame`＝4000＋`game_time` 差恰 0（两专腿全等）⇒ 拍侧复现性成立。⚠ k1／k2 与 T46／b1 之间 AGG **出口** `state=`／`fx=` 互异（k1 `1531953536244578018`・k2 `4578767029933843137`・T56t1 `2628903591478770047`・fx 五趟皆异）＝帧数不同⇒消耗次数不同（在册「只报不判」）・与本枚（播种前）**不同源**・⛔ 混记。

## 四・披露

- ⚠「引擎未播种 RNG 初值取自 OS 熵」为**候选未坐实**。坐实二法均超出本票只读界・候裁：同码连跑两趟只读 `:4845` 一值（起引擎・占额度⑲）／查引擎源码（本窗⛔ 未做）。
- ⛔ 本件未起引擎・未改码・未刷表・未动在册腿件・未 commit／push；六趟 log 全为只读现读。
- 面号现读：validate.gd `d492e1b7`・game_main.gd `4bf7e4cb`・game_state.gd `44b1d3fc`・player.gd `163a94d5`・turret.gd `ed0857bb`・T46 log `65d1f926`・b1 `4c81852b`・k1 `a22940e4`・k2 `b53c76a0`・T56 t1 `366db7b7`・cmp `a8eb462d`。