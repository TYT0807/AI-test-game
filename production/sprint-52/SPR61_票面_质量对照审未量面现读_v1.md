# SPR61・票2・质量对照审未量面三件现读 v1（蒸馏窗・T064・只读票）

现读基＝HEAD `8083aa7`・`git status --porcelain`（`-c core.quotepath=off`）现读共 **3** 枚＝本窗 **1**（＝本件已落面）・非本窗 **2**・本件全程只读＝⛔ 动 `scripts/`／`resources/`／`_tools/spr47_art/_r33_refs_v1/`／v7／`.import`・⛔ commit／push・⛔ 起引擎・⛔ 自裁改・额度⑲ 起窗 1／返工 **2**（限 2・未超）
依据＝`production/sprint-49/SPR49_质量对照审_AI线五家_v1.md:68`（未量面三条原文）・`production/sprint-49/SPR49_质量对照审_AI线五家_v1.md:63`（D5 族闸须在册探针自印）・`production/sprint-52/SPR61_主理人裁定_T061未达_v1.md:23`（T064 点名本票）・`production/sprint-52/SPR57_票面_剩余候选池清账表_v1.md:17`（§七-4 张二仍挂）

## 一・D5 族闸（跨件 vs 冻结参照集）
- 尺＝**在册且有牙**：腿＝`_tools/spr47_art/s47_r33_body12/_r33b12_body_v1.py:407`＋`_tools/spr47_art/s47_r33_body10/_r33b10_body_v1.py:304`（`== 族闸（FAM_GATE<0.60・iou_max span6）`）・阈定义 `_tools/spr47_art/s47_r33_body9/_r33b9_body_v1.py:39`・判词 `_tools/spr47_art/s47_r33_body9/_r33b9_body_v1.py:581`・已挂红 `_tools/spr47_art/s47_r33_body12/RUNLOG.md:38`（mush／flameskull／faerie 继承红三件）
- 数＝**盘上有 44 行读数**（含同批复跑面）・批面起行＝`_tools/spr47_art/s47_r33_body10/b10_run_v4.log:65`／`_tools/spr47_art/s47_r33_body11/b11_run_v4.log:145`／`_tools/spr47_art/s47_r33_body12/b12_run_v4.log:24`
- 参照集＝`_tools/spr47_art/_r33_refs_v1/` 现读 **19** 枚（全 32×32）・狼锚 md5-8 `dbfe550b`＝`production/sprint-47/_sections/_pending_dispatches_s55.md:1946` 裁语所记 `dbfe550b` 同值・与活盘同名件字节同 **0/19**（活盘单格名册现读 20 枚）⇒ 确为冻结快照・⛔ 活目录冒充
- 缺什么＝⑴ 覆盖 **17/19** 家・缺 `beholder／plant`（五家名册现读＝`beholder／faerie／minotaur／ogre／slime`）・其中 **1** 家在全部 log 里无族闸行；⑵ 已有读数对象＝美术侧待接线重画件（五家活盘单格 md5 命中 `body_*.png` 集 **0/5**）⇒ **在售件本身无族闸数**；⑶ 坑三十要求的逐件六字段 manifest 件不在该目录（非 png／非 `.import` 件 **0** 枚）・art 各批 log 内「manifest」命中 **17** 次＝其中缺项红条 9・命中条 1・组 md5-8 只印值 `2e038509` 而无拼接原文 ⇒ 值单飞不可复算（正是坑三十那条坑的形）；⑷ `production/sprint-47/_sections/_pending_dispatches_s55.md:1946` 仍记「未落盘」＝与盘不符（台账未回写）；⑸ `scripts/validate.gd:6016` 是痕阶武器族闸・「纹样」命中 **0**・IoU 命中 **0** ⇒ 引擎侧无此闸
- ⚠ 连带＝`production/sprint-49/SPR49_质量对照审_AI线五家_v1.md:12` 的「out_w4 `_strip_run` ＝活盘 `_walk`」等式现读＝生成件侧 **5/5** 复现（`_tools/perfectpixel_eval/out_w4/<家>/_strip_run.png`）・活盘侧 **0/5** 复现 ⇒ 该接线证据已断链（12-17 之后活盘又动过）・本票只报断链现状・⛔ 本窗复原・⛔ 据此判谁对
- 补量＝给在册腿换一份「活盘 `resources/texture/monsters/<家>.png` × 逐家」输入名册复跑＋随跑落 manifest・⛔ 新起第二把尺・代价 **小**・需主窗裁 **是**（跨窗改美术侧在册刀・且 0.60 闸是否施于在售件属裁量）

## 二・Q4 纹样（细节纹样承载手作感）
- 判据在册＝`production/sprint-47/SPR47_目视基准裁定_对方质量判据_v1.md:14`（Q4 行）・`production/sprint-47/SPR47_目视基准裁定_对方质量判据_v1.md:27`（D9＝点缀色 ≤2 族＋每单位 ≥1 细节纹样）・`production/sprint-48/SPR48_美术合规与原创规格_增补_v2.md:49`；**量纲未定义**＝几 px 起算／描边接缝算不算／分母按格还是按件・三处文字皆无可测口径
- 数＝**无轴无数**：`scripts/validate.gd` 内「纹样」命中 **0**・本窗 `_tools/spr47_distill/s49_quality/` 含「纹样」二字之件 **13** 枚（皆登记条／草稿・非测量件）・在册近邻可测腿只有点缀族 `n_accent`（`_tools/spr47_distill/s49_quality/an_s49q_measure.py:174`）与色相族・皆非纹样
- 唯一证据已失＝`_tools/spr47_distill/s49_quality/_draft_relift_app1.md:54` 记 minotaur／hurt v2 腰带扣消失・`_tools/spr47_distill/s49_quality/_draft_closeout_v1.md:78` 同物记作 ogre・⚠ 两稿家名不一（本刀逐行现读断言坐实）・主窗引用前先定一枚
- 补量＝主窗先裁「纹样」最小可测定义（例・非建议值：非轮廓带内 3×3 窗含 ≥2 色的连通块计 1 处・阈另裁）・定义落了才谈建探针；代价 **中**・需主窗裁 **是**（定义权与阈值权均不在本窗・⛔ 自裁）

## 三・R4 参考侧 fams／n_ge3 对表
- 参考侧＝`production/sprint-47/_sections/distill_archive/raw_f/f2_palette.jsonl` 现读 **541** 行・面 `59140d39`＝`production/sprint-49/SPR49_质量对照审_AI线五家_v1.md:6` 所记 R4 册面 `59140d39` 同值・`_tools/spr47_distill/anatomy/f2_palette.jsonl` 同 md5（无漂移）・字段含 `fams`／`n_ge2`／`n_ge3`／`stride`・聚合 `_tools/spr47_distill/anatomy/f2_units.jsonl` 现读 533 行（带 palette 者 495/533＝495 行）・`fams_med` 中位 **10**／`ge3_med` 中位 **8**
- 尺＝`_tools/spr47_distill/blade5/b5_t6_cross.py:26`（`d12`）・阈 `_tools/spr47_distill/blade5/b5_t6_cross.py:56`（`n_ge2`＝≥2・`n_ge3`＝≥3）・`production/sprint-47/_sections/distill_archive/raw_f/an_f2_palette.py:24`（stride＝4）与 `production/sprint-47/_sections/distill_archive/raw_f/an_f2_palette.py:41`（仅 a≥128 计族）・偏倚自陈 `production/sprint-47/_sections/distill_archive/raw_f/RUNLOG.md:69`
- 我方侧＝`_tools/spr47_distill/s49_quality/s49q_summary.jsonl` 现读 **35** 行・`strip_fam.n_fams_ge1pct` 落 **2–5**（35 行）・口径＝全像素・阈 ≥1%（`_tools/spr47_distill/s49_quality/an_s49q_measure.py:271`）
- 缺什么＝两侧三重不同尺（抽样 stride 4 对 1・α 阈 128 对我方 a>0・占比阈 ≥3% 对 ≥1%）⇒ **2–5 对 10／8** 的落差不能当结论・只当「待同口径重算」的立项凭据
- 补量＝以 `d12` 原函数（⛔ 新尺）对裁-205 条带名册按同 stride／同 α 阈／同占比阈重算一列并排・只报不判；代价 **小**・需主窗裁 **否**（补数不改判据・若据以对表立阈即转需裁）

## 四・三件一表
| 轴 | 在册尺 | 盘上有数 | 缺什么 | 代价 | 需裁 |
|---|---|---|---|---|---|
| D5 族闸 | 有・0.60 有牙 | 部分（读数行见 §一） | 在售五家无数・无 manifest・台账未回写 | 小 | 是 |
| Q4 纹样 | 判据在册・量纲无 | 无（validate 0 命中） | 先要可测定义 | 中 | 是 |
| R4 对表 | 两侧各一尺 | 两侧都有数 | 口径三重不同 | 小 | 否（立阈则需） |

## 五・⚒ 自曝与边界
- ⑴ 本票只读现读・⛔ 判收・⛔ 排序（序归主窗）・⛔ 代登他窗台账；⑵ 「44 行」＝本刀现扫 `_tools/spr47_art/s47_r33_body*/` 全部 log 的族闸读数行（含同批多跑面）・若主窗要「按批去重」口径请另裁；⑶ 「在售件无族闸数」＝比 md5 而得・⛔ 等于说美术侧读数造假；⑷ 返工面序＝**2**（限 2・未超）・落盘前本刀自报崩 **5** 次（成因随回电列）・二数皆人工记・⛔ 由闸自动生；⑸ 面值随盘漂（现读 HEAD `8083aa7`）・复跑面值若变即说明盘已动・须以新面为准。
