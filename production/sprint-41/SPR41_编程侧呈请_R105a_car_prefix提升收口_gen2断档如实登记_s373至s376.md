# SPR41 编程侧呈请 R105a · car_prefix 提升收口（gen2 断档如实登记，s373—s376）

> 范围＝`_tools/`＋纯文档；零 `scripts/*.gd`、零 Godot、零起链、零 commit/push。
> 时次＝2026-11-26 本趟现读；HEAD＝`9e301efa17a6cdb0e7c832b0d7b688a605ff3486`；台账与证件读数均为写盘前／本刀现读。

## §A s373：宿主件提升＋gen2 归档

- 归档基准＝今日现读 `_tools/_pre_ref.py`：md5 `519e96c27b41451f128239eceeda230c`／22120B／370行；归档落 `_backup/r105_pre_ref_gen2/_pre_ref.py`，manifest 同目录现算。
- `pre_ref_by_car_prefix` 算法由 `_tools/_pre_ref_car.py` 平移进宿主件，走宿主 `run`／`fmt`／`SHA40`／`first_parent`；sidecar 只在文件头新增一行正源注释，函数体原样保留。
- **sidecar 提升不是补缺失函数**：提升前 sidecar 已有该函数，宿主件没有；本刀是把既有公共尺归一到宿主正源，不是修复一个缺席实现。
- gen1→gen2 断档＝**600B／4行**（gen1 manifest `lines=366`／21520B → gen2 manifest `lines=370`／22120B）。该断档只在本呈请件登记，gen1 manifest 原样未回填。
- s373 证件：`_tools/spr41_r105/s373_r105_pre_ref_gen2_promotion1.txt`；末行逐字：
  `S373-R105 GREEN 趟=1 站点=22 issues=0 基准md5=519e96c27b41451f128239eceeda230c gen2=D:\Create\Game\test-1\_backup\r105_pre_ref_gen2\_pre_ref.py 宿主md5=a3e4e059fc55035cccb8d178d029ce21 sidecar注释=1 未commit/push 耗时=0.4s`

## §C s374：两枚消费者翻正＋新趟

- 只翻 `_tools/spr41_r96/s308_r96_pre_ref_verify.py` 与 `_tools/spr41_r105/s362_r105_car_prefix_guard.py`：`PR_CAR.pre_ref_by_car_prefix` → `PR.pre_ref_by_car_prefix`，并清除两件 `PR_CAR` import。
- s307／s349／s361／s363 同形历史面未改；s308 历史证件1—22、s362历史证件1—3未覆盖未删。
- s374 趟1／2为 `ABORT-前置锚`（P7 候选令牌计数未过），证件均保留；趟3为最终 GREEN。
- s308 新趟23、s362 新趟4均 GREEN：
  - `S308-R96-PRE-REF-VERIFY GREEN 趟=23 站点=51 臂=7 issues=0 面=3 枚⇄派生靶集=['cd09392', 'cd09392', '4dafdaf']⇄车相对父=dfa6e19⇄旧代次形=cd09392⇄旧尺假绿面=1 枚⇄分枚=1 枚⇄区间全含=[True, True, True]⇄HEAD=9e301ef 耗时=2.9s`
  - `S362-R105 GREEN 趟=4 站点=24 issues=0 Guard=1/2/3/4 内存提交形=9 种 prefix='S41 R103 编程侧首段落盘' matches=1 intro=9e301ef 父=cd09392 耗时=0.2s`
- s374 证件：`_tools/spr41_r105/s374_r105_consumer_switch_and_rerun3.txt`；末行逐字：
  `S374-R105 GREEN 趟=3 站点=27 issues=0 s308_趟=23 s362_趟=4 历史证件未覆盖 未commit/push 耗时=3.5s`

## §D s375：独立结论刀

- 已独立核 gen2 manifest、宿主函数四形（裸短号错靶／完整车题正解／空前缀／零命中）、s308/s362 引用已翻、s373/s374/s308/s362 最大绿态、生产 `scripts` 零改动。
- s375 证件：`_tools/spr41_r105/s375_r105_closeout_verify1.txt`；末行逐字：
  `S375-R105 GREEN 趟=1 站点=27 issues=0 gen2基准=519e96c27b41451f128239eceeda230c s308最大=23 s362最大=4 生产scripts=0 未commit/push 耗时=0.2s`

## §E s376：登记车

- 台账 EOF append-only 一行；末键由现读 `⁗×15` 派生为 `⁗×16`，未回改任何历史行。
- 台账改前：md5 `90c515713bec7119b8fede672393e80e`／换行符 252／splitlines 252；改后：md5 `94afe6377ce5a09780ac220fb9c78dcb`／换行符 253／splitlines 253。
- 本呈请件＝`D:\Create\Game\test-1\production\sprint-41\SPR41_编程侧呈请_R105a_car_prefix提升收口_gen2断档如实登记_s373至s376.md`；s376 证件＝`_tools/spr41_r105/s376_r105_registration1.txt`。
- s376 末行逐字（写盘前装配，写后由本刀证件复核）：
  `S376-R105 GREEN 趟=1 站点=24 issues=0 台账=94afe6377ce5a09780ac220fb9c78dcb／253行 呈请=D:\Create\Game\test-1\production\sprint-41\SPR41_编程侧呈请_R105a_car_prefix提升收口_gen2断档如实登记_s373至s376.md 未commit/push`

## §F 回滚边界与实际文件

- `_tools/` 被 `.gitignore` 屏蔽且未被 git 追踪，**不能靠 git 回滚**；本车可回滚源是 `_backup/r105_pre_ref_gen2/_pre_ref.py` 与其 `_manifest.txt`。
- 实际改动／新增面：`_tools/_pre_ref.py`、`_tools/_pre_ref_car.py`、`_backup/r105_pre_ref_gen2/_pre_ref.py`、`_backup/r105_pre_ref_gen2/_manifest.txt`、s373—s376 四把刀体及各自证件、s308/s362 两枚消费者及新趟证件、`production/sprint-41/S41_台账.md`、本呈请件。
- 参照面显式排除 `sNNN_r37x_` 值守车茎：本轮排除 0 件；冻结／promote／EV／r8／selfaudit／run.sh 未碰，未建 `8fd6d633` 归档。
- 未 commit、未 push；HEAD 仍为 `9e301efa17a6cdb0e7c832b0d7b688a605ff3486`。
