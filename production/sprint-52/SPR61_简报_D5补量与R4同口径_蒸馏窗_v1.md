# SPR61・简报・D5 补量复跑＋R4 同口径重算（蒸馏窗・只报不判・v1）

现读基＝HEAD `64ad007`・扫描瞬间 `git status --porcelain` 共 **3**＝本窗 **2**（＝`production/sprint-52/SPR61_简报_D5补量与R4同口径_蒸馏窗_v1.md` 一支・含自家 `_superseded_` 备份）・非本窗 **1**＝`scripts/boss.gd`・本件存在后复扫＝共 **3**＝本窗 **2**／非本窗 **1**＝`scripts/boss.gd`・写点全列见 §三⑷・⛔ 动 `scripts/`／`resources/`／`_tools/spr47_art/_r33_refs_v1/`／v7／`.import`・⛔ commit／push・⛔ 起引擎・⛔ 判收・⛔ 自裁・额度⑲ 起窗 1／返工 **2**（限 2・未超）
依据＝`production/sprint-52/SPR61_主理人裁定_T063改令与T064收讫_v1.md:23`（D5 准补量・0.60 施于在售件＝只报）・`production/sprint-52/SPR61_主理人裁定_T063改令与T064收讫_v1.md:25`（R4 准・同口径重算一列并排・不需裁）・前票面现读面 `08844514`・两把尺俱在册＝`_tools/spr47_art/s47_r33_body9/_r33b9_body_v1.py:366` 的 `iou_max`（`_tools/spr47_art/s47_r33_body9/_r33b9_body_v1.py:38` SPAN＝6・`_tools/spr47_art/s47_r33_body9/_r33b9_body_v1.py:39` FAM_GATE＝0.60）与 `_tools/spr47_distill/blade5/b5_t6_cross.py:26` 的 `d12`・⛔ 新起第二把尺

## 一・D5 族闸复跑（活盘在售单格 21 枚 × 19 锚・在册腿 span6）
- 名册刀形（答唤巡 §二.4）＝「`resources/texture/monsters/` 内件名无下划线」得 **20** 枚＝20 的出处即此；本窗再加一枚成 **21** 枚＝加 `skeleton_king`（它系在册锚・名本身含下划线・被无下划线刀漏掉）・另 `goblin／shadow` 系活盘有而锚集无・与锚同 md5 者 **0/19**（⇒ 锚面确非活盘复制）・逐家全表另落 `_tools/spr61_d5live/d5_live_readings_v1.md`（34 行）
- 🔴 射程发现＝此 21 枚里仅 **15** 枚系 32×32（＝在册腿 `mask_of` 的行宽 N＝32 可用）・另 **6** 枚系 **64×64**＝`beholder／faerie／knight／minotaur／ogre／slime`（五家在售件落此列者＝`beholder／faerie／minotaur／ogre／slime`）・⛔ 直接喂腿（把 64 宽按 32 宽错读＝垃圾数・非新读数）：
| 家（射程外） | 件形 | α≥128 px | 自名剔除 |
|---|---|---|---|
| `beholder` | 64×64 | 732 | 无读数 |
| `faerie` | 64×64 | 679 | 无读数 |
| `knight` | 64×64 | 1196 | 无读数 |
| `minotaur` | 64×64 | 1409 | 无读数 |
| `ogre` | 64×64 | 1161 | 无读数 |
| `slime` | 64×64 | 767 | 无读数 |
- 跨分辨率何以不同尺＝32 组 α≥128 中位 **272** px 对 64 组 **964** px（约 **3.54** 倍）・∩/∪ ≤ 小边/大边・按两组中位推得上界约 **0.282**（算术推・非实测）⇒ 0.60 闸对 64×64 一枚也不成立・候主窗裁（加行宽参数＝改在册腿・或先降采样＝新口径）
- 射程内 15 枚读数＝自剔 max min／中位／max＝**0.229／0.438／0.615**・最高三家＝orc 0.615（imp）／wraith 0.561（imp）／goblin 0.515（imp）・≥0.60 者 **1/15** 家＝`orc`・本面 ⛔ 判红
- 上轮缺口＝plant 本轮**已获读数**（自剔 **imp 0.440**）・`skeleton_king` 因刀形修正才入册（自剔 **imp 0.365**）・beholder 系 64×64 **仍无读数**（原因坐实＝分辨率射程・非漏跑）・无锚两家只报全锚值＝goblin 0.515（imp）／shadow 0.248（wolf）
- 对照上轮美术侧重画件（盘上族闸读数 44 行／同家 17 名在册・俱 32×32）＝flameskull 重画 0.901→在售 0.286／skeleton 重画 0.927→在售 0.418／mush 重画 0.849→在售 0.464・⛔ 据此判谁优
- 坑三十 manifest＝`_tools/spr61_d5live/refs_manifest_v1.md`（29 行）・逐件六字段 **19** 枚・合计 **6937** B・非 png 非 `.import` 件现读 **0** 枚・组指纹拼接原文与速览值 `3398e6df` 同页（⛔ 拿组值当锚）・锚件零写

## 二・R4 同口径重算（`d12` 原函数・活盘条带 39 枚）
- 射程＝条带判据 `w%64==0 且 w>=256`＝**39** 枚（另单格与小图 **60** 枚不入此列）・每枚走 `d12(buf,w,h)`＝全像素・仅 a≥128 计族・色相 12 族・`n_ge2`／`n_ge3` 阈＝级数 ≥2／≥3
- 并排一列（形＝min／中位／max・参考侧 `production/sprint-47/_sections/distill_archive/raw_f/f2_palette.jsonl` 现读 541 行・三字段缺行数 0／0／0・件面积＝参考侧中位 307200 px 对我方条带 32768 px≈9.4 倍⇒⛔ 把中位落差当质量差）：
| 字段 | 参考侧 541 行 | 我方条带 39 枚 |
|---|---|---|
| `fams` | 0／10／12 | 3／5／12 |
| `n_ge2` | 0／9／12 | 1／3／10 |
| `n_ge3` | 0／7／12 | 0／1／7 |
- 我方 `n_ge3`≥3 者 **15/39** 枚・族数最高三枚＝slime_attack fams 12・ge3 7／slime_skill fams 12・ge3 6／beholder_skill fams 11・ge3 6・只报数・⛔ 据此立阈（立阈即转需裁）
- 🔴 订正追认（⛔ 回改已入库面 `08844514`）・＝前票 §三 把 stride=4 记进 `fams`／`n_ge3` 的口径差是**错的**：现读 `production/sprint-47/_sections/distill_archive/raw_f/an_f2_palette.py:91` 系 `rec.update(d12(rgba, w, h))` 在先・`production/sprint-47/_sections/distill_archive/raw_f/an_f2_palette.py:92` `hue_stats` 在后・`production/sprint-47/_sections/distill_archive/raw_f/an_f2_palette.py:24` STRIDE＝4 只进 `samp_*`／`fam_px`／暖冷・⇒ 真实两差＝α 阈（`d12` a≥128 对 s49q a>0）与占比阈（级数 ≥2／≥3 对 ≥1%）
- 名册口径差（⛔ 与前轮混谈）＝前轮 s49q 侧 35 行拆三＝与本轮回同名条带 **18** 行・活盘 32×32 单格 **12** 行・活盘已无此件名 **5** 行（五家 `run` 位・活盘叫 `_walk`・且字节已非生成件＝唤巡 §二.2 断链）；本轮另 **21** 枚（`attack`／`combox`／`skill` 等）从未入前轮名册

## 三・⚒ 对唤巡件的答与自曝
- ⑴ 唤巡 `production/sprint-52/SPR61_唤巡核验_S61票2质量对照现读_v1.md:32`（含『纹样』枚数 13 对 14）＝**已解・主因不是自漂**：本窗一层普通件刀 **13** 枚・递归刀 **14** 枚・多的那枚＝`_tools/spr47_distill/s49_quality/__pycache__/an_s57_ticket_write.cpython-315.pyc`（编译缓存・字节里含「纹样」）・贵窗与我差 1 即此；自指确在＝剔本轮自家刀与补丁后 **12** 枚・`_tools/spr47_distill/s49_quality/an_s61p2_ticket_write.py` 内含「纹样」11 行／15 处；`_tools/spr47_distill/s49_quality/_patch_s61p2_r1.py` **未修**此名册（只修 porcelain 归属）・复跑仍得 13 枚・请主窗定名册刀形制（本窗 ⛔ 自裁亦 ⛔ 回改已入库面）
- ⑵ 唤巡 `production/sprint-52/SPR61_唤巡核验_S61票2质量对照现读_v1.md:33`（20 枚无定义）＝本轮已把刀形写进 §一 首行・答案＝**20** 枚・贵窗两把自然刀得 19／27 皆未命中此形（19＝锚名册・27＝全部 32×32 含下划线者）；⑶ 腰带扣家名从贵窗判＝`minotaur`・本窗 ⛔ 回改两处正典面（属主窗面・本窗只报证据在盘）
- ⑷ 本轮写盘＝本件＋`_tools/spr61_d5live/` 三件（本刀＋manifest＋读数表）・`scripts/` 与 `resources/` 与冻结参照集零字节写・`_tools/` 系 gitignored（`.gitignore:6`）⇒ 只读性以本条写点清单自证・⛔ 拿 `git status` 当 `_tools/` 的证据・⛔ 拿 mtime 先后当红判据
- ⑸ 崩数与返工面序随回电列・面值随盘漂（现读 HEAD 已印）・复跑若变即说明盘已动・本件 ⛔ 判收 ⛔ 排序・候裁三条＝①64×64 那六枚要不要给在册腿加行宽参数（＝跨窗改美术侧在册刀・须 .bak）或先降采样（＝新口径）・②D5 射程内读数是否并入台账・③R4 是否据以对表立阈（③一立即转需裁）。
