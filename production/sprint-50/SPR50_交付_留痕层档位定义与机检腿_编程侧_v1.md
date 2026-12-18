# SPR50・作者直轮令・留痕层「档位定义」＋机检腿（`SMOKE_RESIDUE_TIER`）・编程侧交付 v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-18・腿时刻＝22:37:04→22:40:23
依据＝实施单 `SPR50_实施单_留痕层档位定义与机检腿_v1.md`（`2876d771`）・底稿 `SPR50_票面_留痕层落仓灰版共享_v1.md`（现读重锚 `466484ae`）・五项裁（§二）
令＝「validate.gd 新腿 `SMOKE_RESIDUE_TIER`＋T1–T10・实测交件」・额度⑲＝起窗 **1** 趟／返工 2 次・实花＝起窗 1 趟（腿序 `tier3200a→b→c`＋`tier9000`＋`offreg5`＝同一起窗趟内的迭代，⛔ 另计额度冒）
禁项遵守＝⛔ 刷冻结表（十一取归主窗）・⛔ commit・⛔ push・⛔ 动 index・⛔ 动 `resources/`・⛔ 动 metrics／jsonl・⛔ 动 `game_main`／`weapons`／`assets`／`slug`／`data`／`menu`／`boss`・⛔ 裸跑（五腿各先 `guard_instance.sh` rc=0）・⛔ 叠跑・⛔ 覆写旧 log（每腿新 TAG）・⛔ 改判据凑绿・⛔ 活窗

## §〇・改前坐实（本窗现读・⛔ 从电文或旧快照转录）

| 件 | 改前面 | 改后现面 | 字节 | LF | 本票是否动 |
|---|---|---|---|---|---|
| `scripts/validate.gd` | **`8f91886b`** | **`dc8c33a3`** | 216,401（改前 185,556） | 3,866（改前 3,338） | ✅ 唯一改点 |
| `scripts/game_main.gd` | `bd14b0ca` | `bd14b0ca` | 562,338 | 11,258 | ⛔ 未动 |
| `scripts/weapons.gd` | `7e29ae46` | `7e29ae46` | 17,898 | 419 | ⛔ 未动 |
| `scripts/boss.gd` | `cac2c26b` | `cac2c26b` | 33,387 | 941 | ⛔ 未动 |
| `scripts/assets.gd` | `ccd34a3a` | `ccd34a3a` | 41,525 | 849 | ⛔ 未动（裁② 系数照旧） |
| `scripts/slug.gd` | `0957977b` | `0957977b` | 52,688 | 1,285 | ⛔ 未动 |
| `scripts/data.gd` | `ac37e52d` | `ac37e52d` | 48,586 | 835 | ⛔ 未动 |
| `scripts/menu.gd` | `e2cf2958` | `e2cf2958` | 53,027 | 1,238 | ⛔ 未动 |

- `git diff --stat`＝`scripts/validate.gd | 530 +++, 1 file changed, 530 insertions(+), 2 deletions(-)`＝**净增**（两枚删除＝`_RES_DECLARED` 行与 `_res_red` 字符集行就地改）・`git status --porcelain` 只多一枚 ` M scripts/validate.gd`（＋本窗三份票面/实施单 untracked）。
- 素材现读（改前＝改后・逐字同）：`resources/texture/monsters/` png **87**・`resources/` 整面 png **189**・`*_die.png` **18**・`*_remains.png` **3**（knight／minotaur／ogre）・`resources/` porcelain=0（五腿各测）。
- 紧基准＝`_tools/spr50_act3/logs/SPR50W3__ctrl.log`（`8c25a8bf`／LF1,059）・开关关对照＝`_tools/spr51_break/logs/SPR51B__reg4.log`（`6e24b2e1`／941 LF）。

## 一・改点清单（只动一件・全部为**只读自证**）

件＝`scripts/validate.gd`・锚（现读盘上行号）：

| 落点 | 行 | 内容 |
|---|---|---|
| 声明数 | `:2551` | `const _RES_DECLARED := 17 → **18**`・同行臂名册追加 ` ⑱T3 档位定义与单档不变量（开关 \`SMOKE_RESIDUE_TIER\`・裁③入册＝17→18・关＝未跑仅登记额度・⛔ 顶在册 R2）` |
| 开关态累加器 | `:2559`–`:2567` | `_res_tier_on` / `_res_tier_ran` / `_res_gmeas` / `_res_rooms` / `_res_rt_rec` / `_res_png0` / `_res_peak`・两枚词表常量 `_RES_TIER_PAT`（存档面）与 `_RES_TIER_GREY_PAT`（灰版命名件面＝⛔ 含 `remains`） |
| 腿头开闸 | `_residue_leg` 头 | `if OS.get_environment("SMOKE_RESIDUE_TIER") != "": _res_tier_on = true; _res_png0 = _res_png_walk()`（基准枚数**起腿时现读**＝⛔ 写死 87） |
| 在册钩子 ×4 | `_res_emit`／`_res_grey`／`_res_room` | **只在开关开时**累加：`_res_peak`／`_res_rooms["fam|房"][tex id]`／`_res_gmeas["fam|档"]`（回读在册 R4 的像素三元组，⛔ 本腿另起一把尺）／`_res_rt_rec[0..3]`（R5 窗两侧读数） |
| 臂登记 | `_residue_leg` 尾（`self_ok` 之前） | `var t_r18 := _res_tk("⑱")` → `if _res_tier_on: _res_tier(recs, stat)` → `_res_arm("⑱T3 …", _res_tk("⑱") - t_r18, …)`＝**在册 `_res_arm` 绿时不印行**（`:2571`），故关态日志面零新增行 |
| 新函数 | `:3272`–`:3740` | `_rt`／`_res_tier_gate`／`_res_strip_hash`／`_res_hits`／`_res_join`／`_res_png_walk`／`_res_save_face`／`_res_tier(recs, stat)` |

- ⛔ 生产帧循环内不加任何 `print`（§六 禁令）・⛔ 新 rng 取数・⛔ 新存档字段・⛔ 新定时器・⛔ 逐实例材质・⛔ 封顶／淘汰・⛔ 复用 `_DIE_IDS`／`_NO_REMAIN_IDS` 当档名册（家集＝由 `_DIE_IDS` 现读折算＝裁⑤）。
- 位置＝本腿坐 `_residue_leg` **最尾**（在册 R2 聚合／R4 量测／R6 换层清之后）・原因＝⛔ 腿交错污染在册判据；因此三处证据（`_res_seen`／`_res_rooms`／`_res_rt_rec`）一律**开关门控采集＋尾段汇总**。

## 二・五项裁落点（对实施单 §二・逐条可指到行）

| 裁 | 落点 | 实测 |
|---|---|---|
| ①「≤24/层」作废＝双量只报不封顶 | `KEEP-X` 行恒印 `封顶=无（裁①＝双量只报不封顶・⛔ 任何淘汰／按数量丢弃）`・`记录数峰值` 为**测得**值 | 3200 趟峰值 65＝记录数 65・9000 趟 59＝59・代码面零 `pop_*`／`resize`／下标（`T9 …无 pop_*／resize／下标=true`） |
| ② 去色系数不动 | `assets.gd:321` 未触及（面 `ccd34a3a` 逐字同）・⛔ 为此补注释 | 未改一行 |
| ③ T3 入册 17→18・R2 原判据一字不动 | `_RES_DECLARED := 18`・在册 R2（`:2777`）判据未改字・T3 只补族级定位面 | 双档数=0（无一家两枚非空灰版）・非空tex=18＝家数 18 |
| ④ 档 R 以 `_remains.png` 为准・⛔ 要求与末格等值 | T2 `等值` 只报不判、`盘上remains=是 → 推导档=R` | knight／minotaur／ogre 三家等值=true 只报；`T1 档R==盘上 _remains.png 枚=true|R=3 盘上=3` |
| ⑤ 家集分母＝`_DIE_IDS` 折算 18 家・⛔ 第三份名册 | `_res_tier` 内由 `_DIE_IDS` 现读折算（tex 键归一）⇄ 盘上递归双路枚举 | `家集=18・档R=3・档B=15・不入痕=11・B+R==F=true`・覆盖自校验=是 |

## 三・T1–T10 逐字段原文行（`tier3200c`・`--quit-after 3200`・raw log `9d9546cd`／111,284 B／LF779）

```
[SMOKE-RESIDUE-TIER] AGG|resid键枚=35|非空tex=18|家数=18|双档家=(无)|双档数=0
[SMOKE-RESIDUE-TIER] GATE|T3 双档数==0=true|一家两枚非空灰版＝按档并存・双档家=(无)
[SMOKE-RESIDUE-TIER] GATE|T3 非空tex==家数=true|m2=18 f=18・不合＝有 `resid_*` 键挂在家集外（缓存键 ⛔ 含 variant id／坐标＝V1／V2 同族各建一枚）
[SMOKE-RESIDUE-TIER] GATE|T1 B+R==F=true|R=3 B=15 F=18
[SMOKE-RESIDUE-TIER] GATE|T1 名册折算家盘上必有 die 件=true|名册有而盘面无件＝名册腐烂・=[]
[SMOKE-RESIDUE-TIER] GATE|T1 档R==盘上 _remains.png 枚=true|R=3 盘上=3
[SMOKE-RESIDUE-TIER] GATE|T1 隐形件（有 remains 而无 die／越名册）=true|越界家=[]・⛔ 让它悄悄生效（T7 灰版命名件同族）
[SMOKE-RESIDUE-TIER] remains枚=3|灰版命名件=0|名册外家=[]|png总增量=0|png基准=189|png现读=189|png面=res://resources/ 整面递归・⛔ 写死 87（那枚是 monsters 子集＝在册 [SMOKE-ATTACH] 的尺）    ← tag=`[SMOKE-RESIDUE-NOASSET]`
[SMOKE-RESIDUE-TIER] GATE|T7 灰版命名件==0=true|盘上以 grey／gray／resid 命名的 png=0（灰版只能运行时派生）・⛔ 新素材进 resources/（§六）
[SMOKE-RESIDUE-TIER] GATE|T7 名册外家==[]=true|盘上有 die 件而不在 `_DIE_IDS` 折算名册＝隐形家・=[]
[SMOKE-RESIDUE-TIER] GATE|T7 png总增量==0=true|本趟增量=0（基准 189・现读 189）・⛔ 写死 87 当恒真
[SMOKE-RESIDUE-TIER] SHARE-X|goblin|跨房数=2|同一对象=true|0,0→-9223371023343154396 | 0,1→-9223371023343154396
[SMOKE-RESIDUE-TIER] SHARE-X|imp|跨房数=2|同一对象=true|0,0→-9223371016615490600 | 0,1→-9223371016615490600
[SMOKE-RESIDUE-TIER] SHARE-X|orc|跨房数=2|同一对象=true|0,0→-9223371019182404813 | 0,1→-9223371019182404813
[SMOKE-RESIDUE-TIER] SHARE-X|plant|跨房数=2|同一对象=true|0,0→-9223371007924892531 | 0,1→-9223371007924892531
[SMOKE-RESIDUE-TIER] SHARE-X|skeleton|跨房数=3|同一对象=true|0,-1→-9223371012135974173 | 0,0→-9223371012135974173 | 0,1→-9223371012135974173
[SMOKE-RESIDUE-TIER] SHARE-X|wraith|跨房数=2|同一对象=true|0,0→-9223371021447328790 | 0,1→-9223371021447328790
[SMOKE-RESIDUE-TIER] GATE|T4 同家跨房仍同一对象=true|越界家=[]・缓存键含坐标＝V2・测到样本=6 家
[SMOKE-RESIDUE-TIER] fam=beholder|盘上remains=否|推导档=B|生效档=body|等值=true|cells=8|idx=7|非透明=742|r==g==b=true|α直方图全等=true|形制=OK|件=512x64|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=faerie|盘上remains=否|推导档=B|生效档=body|等值=true|cells=8|idx=7|非透明=141|r==g==b=true|α直方图全等=true|形制=OK|件=512x64|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=flameskull|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=7|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=goblin|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=40|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=imp|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=19|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=knight|盘上remains=是|推导档=R|生效档=remains|等值=true|cells=1|idx=0|非透明=497|r==g==b=true|α直方图全等=true|形制=OK|件=64x64|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=minotaur|盘上remains=是|推导档=R|生效档=remains|等值=true|cells=1|idx=0|非透明=509|r==g==b=true|α直方图全等=true|形制=OK|件=64x64|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=mush|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=42|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=ogre|盘上remains=是|推导档=R|生效档=remains|等值=true|cells=1|idx=0|非透明=875|r==g==b=true|α直方图全等=true|形制=OK|件=64x64|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=orc|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=23|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=plant|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=25|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=shadow|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=6|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=skeleton|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=45|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=slime|盘上remains=否|推导档=B|生效档=body|等值=true|cells=8|idx=7|非透明=850|r==g==b=true|α直方图全等=true|形制=OK|件=512x64|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=vampire|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=14|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=wolf|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=19|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=wraith|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=49|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=zombie|盘上remains=否|推导档=B|生效档=body|等值=true|cells=4|idx=3|非透明=4|r==g==b=true|α直方图全等=true|形制=OK|件=128x32|回读=在册R4实测
[SMOKE-RESIDUE-TIER] fam=bomber|盘上remains=否|推导档=不入痕|生效档=未入册|等值=不适用|cells=0|idx=-1|非透明=不适用|r==g==b=不适用|α直方图全等=不适用|形制=源null|依据=盘上无 bomber_die.png・⛔ 写 true 冒充绿
（`boss`／`brute`／`demon`／`dragon`／`elite`／`mini`／`rusher`／`skeleton_king`／`spitter`／`splitter` 共 10 行同形制＝不入痕・⛔ 计入 checked・枚数＝11＝`不入痕=11`）
[SMOKE-RESIDUE-TIER] GATE|T2 覆盖自校验（档面行==家集）=true|行=18 家集=18・有家无行＝隐形件／有行无家＝重复行・⛔ 拿未执行当通过
[SMOKE-RESIDUE-TIER] GATE|T1 家集非空=true|家集=0＝`_DIE_IDS` 折算与盘上 die 无交集・整条腿不可判
[SMOKE-RESIDUE-TIER] SRC|留痕函数枚=5|判据面(去行内注释)命中=0・material=0,shader=0,self_modulate=0|原面命中=2・:5935 material | :5935 shader|点名排除=slug.gd:1252 既有死亡／借命演出（乘色压暗、非去色）・⛔ 计入本闸
[SMOKE-RESIDUE-TIER] GATE|T5 留痕函数区 material／shader／self_modulate==0=true|去行内注释面命中=0（material=0,shader=0,self_modulate=0）・原面那 2 处全在注释里＝在册 :5935 那句禁令本身・⛔ 逐实例材质（V3）
[SMOKE-RESIDUE-TIER] KEEP-X|记录数峰值=65|等式（在册同尺）=true|峰值==记录数=true|换层后记录数=0|封顶=无（裁①＝双量只报不封顶・⛔ 任何淘汰／按数量丢弃）・在册 KEEP(:2841) 原样不动|源面触及=83:声明,5888:size只读,5898:append,5951:迭代只读,5960:clear|越界枚=0
[SMOKE-RESIDUE-TIER] GATE|T9 _residue_records 无 pop_*／resize／下标=true|越界=[]・只允许 声明／append／clear／只读・⛔ 自定阈值当上界
[SMOKE-RESIDUE-TIER] GATE|T9 记录数等式 s==d-x-y（在册 R8② 同尺）・换层后==0=true|s=65 d=69 x=4 y=0 换层后=0（-9＝R6 未读数）・峰值=65・⛔ 拿枚数顶家名・⛔ 自定阈值当上界
[SMOKE-RESIDUE-TIER] RT-REC|去房前=65|回房后=65|换房后记录数==去房前记录数=true|窗内换层=否|依据=R5 窗内两侧现读（-9＝该窗未测）・⛔ 拿路径缺档当『无需清』
[SMOKE-RESIDUE-TIER] GATE|T10 换房不清记录=true|去房前=65 回房后=65（窗内被 R6 换层腿清过＝不适用）・路径档 未回房=1
[SMOKE-RESIDUE-TIER] SAVE|to_dict键枚=18|留痕键=0|键名=combo,diamonds,floor_num,kills,level,meta_spent,milestones,modifier,playing,relics,resonance,run_diamonds_earned,score,time,upgrades_taken,wave,xp,xp_need|meta档=user://_smoke_meta.cfg|codex档=user://_smoke_codex.cfg|user档枚=1|档内模式命中=[]|from_dict命中=0
[SMOKE-RESIDUE-TIER] GATE|T8 to_dict 键集==在册 18 枚且留痕键==0=true|键枚=18 留痕键=0（…）・⛔ 新存档字段・生产文件那句 `留痕键=` 在 game_main.gd:3957＝本票禁改面・等价断言落本行（已披露）
[SMOKE-RESIDUE-TIER] GATE|T8 user:// 档面模式命中==0=true|档枚=1 命中= from_dict=0・模式=resid,grey,gray,remains,record・⛔ 用存档复原留痕（作者裁④＝换层即清）
[SMOKE-RESIDUE-TIER] done checked=72 declared=72 failed=0・家集=18・档R=3・档B=15・不入痕=11・尺=3200・两路枚举=盘上递归⇄运行时・档R家=knight,minotaur,ogre・等值false行=0（须0）・形制不符=0・像素不符=0・判过家=18・不适用家=11・API可加载=18・双档数=0・覆盖自校验=是・空家集闸=是
```

在册对照行（同趟・逐字）：

```
[SMOKE-RESIDUE] done checked=18 declared=18 failed=0 红条=0 自校验=是 留痕=64 灰版枚数=18 家数=18 材质=0 rng=12345→12345 state=2670981940372460203→9193888476203672685 fx=-7475945367901225854→-971114231576448286 排除:jie_shou=0,mini=4,boss=0
[SMOKE-RESIDUE-GREY2] done checked=9 declared=9 failed=0・分母枚=3・API可加载枚=3・不适用枚=18・在册枚=21・覆盖自校验=是・空分母闸=是・判据＝裁D②三条（r==g==b／α直方图全等／非透明>0）・基准＝get_image 源末格（⛔ 磁盘 png）
[SMOKE-RESIDUE-RT] 房=0,1|去房前=54|回房后=54|逐字复原=true|pos漂移=0
```

- T6（1.0／非 1.0 双档出现）＝在册 R10①② 两臂（`_RES_DECLARED` 名册 ⑬⑭）已守，本腿**不重印**；T2 `生效档` 列即其族级投影（18 家全 `等值=true`・无一家同时两档）。
- T4 的在册同族行＝`[SMOKE-RESIDUE-SHARE]`（本趟 18 枚）・新增的是**跨房**样本（同一家在不同房号取到同一 `instance_id`＝6 家测到、缓存键 ⛔ 含坐标＝V2）。

## 四・双尺趟（`--quit-after` 现读值・§六 要求）

| 趟 | `--quit-after` | ENV（在 ENVBASE 九项之外追加） | raw log md5-8 | 字节／LF | 结论 |
|---|---|---|---|---|---|
| `tier3200c` | **3200**（＝`SPR50T__tier_leg.sh` 内 `RULER` 现读・命令行逐字入 log） | `SMOKE_GREY2=1 SMOKE_RESIDUE_TIER=1` | `9d9546cd` | 111,284／779 | `SP50T\|VERDICT\|PASS`・`done checked=72 declared=72 failed=0・尺=3200` |
| `tier9000` | **9000** | 同上 | `9b82811a` | 121,050／970 | `SP50T\|VERDICT\|PASS`・`done checked=72 declared=72 failed=0・尺=9000` |

两趟逐字段对照（唯一变量＝尺长）：`家集=18／档R=3／档B=15／不入痕=11／等值false行=0／形制不符=0／像素不符=0／判过家=18／不适用家=11／API可加载=18／双档数=0／覆盖自校验=是／空家集闸=是／checked==declared==72／failed=0` 全同；随尺长动的只有死亡计数族＝`AGG resid键枚 35→37`、`KEEP-X 记录数峰值 65→59`、`[SMOKE-RESIDUE] 留痕 64→58／排除 mini 4→6`＝9000 拍切在战斗不同点的墙钟路噪（同 reg4 §七 已归因族），判据字段零漂移。

## 五・开关关＝回归 1 腿（`offreg5`・标准 ENVBASE 九项・⛔ 无 `SMOKE_RESIDUE_TIER`）

尺＝⛔ 另立一把＝`_tools/s50_tier/SPR50T__reg_off.sh`（面 `8ebcf21a`・逐字 fork 自 `_tools/spr51_break/SPR51B__reg_leg.sh`・只改三处＝validate 面钉 `dc8c33a3`・落点目录归 `_tools/s50_tier/`・沙箱名 `SPR50T_offreg`＝⛔ 动别票件）・面 `dc8c33a3` 七枚全合・`guard_instance.sh` rc=0・沙箱 APPDATA。

| 口 | 期望 | 实测 |
|---|---|---|
| `SMOKE-RESIDUE-TIER` 行枚 | **0**（＝「默认关＝一行不打」） | **0**（对照：开态 59 枚）・log 内 `⑱`/`⑰` 痕迹枚＝0（在册 `_res_arm` 绿时不印行＝`:2571`） |
| E1 指纹 | `a67ff557` 不漂 | `a67ff557`・漂=0 |
| validate | `problems=0` | `[SMOKE] validate problems=0`（枚=1） |
| 段枚／checked==declared | 9 段（＝在册原枚）・全合 | 段枚=9・不符枚=**0**（CELL 8／ATTACH 11 png=87／S43-BELL 7／HERO-ATLAS 5／START-BUFFER 15／DIE 19／GSHADOW 19／S43-AUDIO 9／RESIDUE 18） |
| 错误面 | 全 0 | `^[ERR]`=0・含 `[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・红=非零枚=0・`ok=false`=0・`seed钉住`=2 |
| 卫生 | 0 | 真档内新于起程文件枚=0・`resources` porcelain=0・`[SMOKE-BREAK]`=0・`拍=落空`=0 |
| 收口 | — | raw `SPR50T__offreg5.log`＝**`fff14dd6`／106,480 B／LF888**・`rc=0`・`RG|VERDICT|PASS` |

「日志面逐字不变」的证明口径＝⛔ 拿两趟墙钟路噪冒充：
- 结构面（字段名形状集・数字归一・值丢弃）对 `SPR51B__reg4.log`：reg4 128 种／off5 127 种，差集全落在自动驾驶路噪族（撞到哪种怪／挑了哪个升级／里程碑），**无一枚新增或消失的探针字段名**，`SMOKE-RESIDUE-TIER` 形状 0 枚。
- 🔴 唯一在册可见漂移＝`[SMOKE-RESIDUE] done` 行的 `checked／declared` 由 **17／17 → 18／18**（裁③「17→18」的字面后果＝臂额度多一枚）・同行其它字段名与形制逐字不变（`failed=0 红条=0 自校验=是`）。这是「关态也改 `const`」的必然，已列入 §七 披露。

## 六・红因与噪声逐条归因（⛔ 未解释项）

迭代腿（同一起窗趟内、非终面）：

- `tier3200a`（面 `cda280f9`）・`SCRIPT ERROR`=14・TIER `done` 未印＝腿中途断。根因＝`String(int)`／`String(bool)` 在 GDScript 4 无构造器 ⇒ `_res_join` 与 R4 布尔回读改 `str()`。修复后 a 的 2 枚 `[ERR]` 不再复现。
- `tier3200b`（面 `ad64b007`）・`done checked=71 declared=125 failed=2`＋`[ERR]`=3。四因逐条：① `T7 灰版命名件=3` 假红＝词表含 `remains` 撞三枚正典残肢件 ⇒ 拆出 `_RES_TIER_GREY_PAT`（盘上实测 0 命中）；② `api_ok` 在 T2 循环里重复自增（残留两行）⇒ 删＝`API可加载 36→18`、declared 归 72；③ `T9 等式=false (s=59 d=69 x=9 y=0)`＝误用 `_res_printed`（只数入画）⇒ 改在册 R8② 同一条尺 `_res_seen.size()`；④ `T8 from_dict命中=1`＝`_slice(...,"func from_dict","")` 扫到 EOF ⇒ 收口为 `"func from_dict"→"func "`。另 `_res_rt_rec[1]` 恒 -9＝一次 Edit 静默未落盘（"File has not been read yet"），以带断言的补丁重落。
- 交付面腿 `tier3200c`／`tier9000`／`offreg5`：`^[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`problems=0`。
- `^ERROR`=1 枚（三腿同）＝`ERROR: N resources still in use at exit`＝引擎退出期计数族（基准 2／reg3 1／reg4 2／本三腿 1），与内容无关。
- `WARNING: ObjectDB instances leaked`／`[S4?-XICON-FALLBACK]` 回落栈＝§H516 与 reg4 §七 已归因的 UI 回落噪声，随自动驾驶走到哪一屏而抖。
- 行数 779／970／888 互差＝差在 `[SMOKE-RESIDUE] fam=` 与 `[SMOKE-DIE]` 枚数（本趟死了几具）＋回落栈行数；`[SMOKE-META] fingerprint` 三行逐字合（E1 漂=0）＝尺本身未动。
- 🔴 机检口径披露：`problems=` **不计** `Dev.err` 的 `[ERR] residue:` 行（b 腿 3 枚红而 `problems=0`）⇒ 本腿闸以 `^[ERR]`=0 独立把关（⛔ 只信 `problems=` 当绿）。

## 七・披露偏差与设计张力（5 项・候您裁）

1. **「默认关＝一行不打」⇄「`_RES_DECLARED` 17→18」**：两者字面冲突。落法＝臂 ⑱ 恒登记（关时 reds=0 不印行）・只让 `done` 行的 `checked／declared` 数字显形。若您要关态连数字都不变，须把 ⑱ 挪出 `_RES_DECLARED` 名册＝与裁③ 冲突，候裁。
2. **T8 的 `留痕键=` 字段落点**：票面 §五 T8 那句在生产文件 `game_main.gd:3957`（本票禁改面）。等价断言已落 validate 侧 `[SMOKE-RESIDUE-TIER] SAVE|to_dict键枚=18|留痕键=0|…`，并在 GATE 行文字里点名原因。⛔ 为凑票面去动 `game_main.gd`。
3. **`⑱` 需扩 `_res_red` 的 token 字符集**（`"R0123456789①…⑰⑱"`）＝在册一行。扩了之后旧臂名不变、行为不变（关态无红条即无差）；若不扩，新臂的红会被 `_res_red` 静默丢弃＝假绿。
4. **T2 以「在册 R4 实测回读」为像素基准**（`回读=在册R4实测`）＝⛔ 本腿另起一把像素尺：R4 已量 `r==g==b`／α 直方图／非透明三元组，重量＝每死亡两次取档（违 §六・每死亡恰一次取档）。代价＝T2 的像素断言依赖 R4 先跑；若 R4 未跑（开关组合变化）该行会落 `不适用` 而非 `true`（已按「⛔ 拿未执行当通过」写死）。
5. **png 分母双口径**：`resources/` 整面 189 枚（本腿 T7 尺）⇄ 在册 `[SMOKE-ATTACH] png=87`（＝`resources/texture/monsters/` 子集）。两口径都在行里写明（`png面=res://resources/ 整面递归・⛔ 写死 87`）・⛔ 混用。T005 落三枚条带后本腿 `png总增量` 会变＝**那张票须在本腿读数之后起**（您批的序＝T004 → T005）。

## 八・卫生与候裁

- 🔴 **冻结表现读**（⛔ 本窗刷表・只读跑 `-c`）＝`production/sprint-21/SPR21-FROZEN.md5`（39 条）・**38 OK／1 FAILED**・末 5 行逐字如下：
```
scripts/upgrade_panel.gd: OK
scripts/upgrades.gd: OK
scripts/validate.gd: FAILED
scripts/weapons.gd: OK
md5sum: WARNING: 1 computed checksum did NOT match
```
  唯一 FAILED＝本票唯一改点 `scripts/validate.gd`（表内 `8f91886b`・现面 `dc8c33a3`）＝**候您十一取**・⛔ 本窗动表／commit／push。
- 交件件数＝代码 1 枚（`scripts/validate.gd`）・腿件 2 枚（`_tools/s50_tier/SPR50T__tier_leg.sh` 面 `087f9d41`・`SPR50T__reg_off.sh` 面 `8ebcf21a`）・raw log 5 份＋driver 5 份＋`SPR50T__md5check.txt`，全落 `_tools/s50_tier/`（gitignore 内）・⛔ 覆写旧件（`tier3200a/b/c`、`tier9000`、`offreg5` 并存）・每腿先 `guard_instance.sh` rc=0・沙箱 `appdata_tier`／`appdata_reg`。
- 资源面零改动坐实＝五腿各测 `git status --porcelain resources/`＝0・盘上 png 枚数起腿／收腿同值（189／87）・T7 `png总增量=0`。
- ⛔ 本窗自宣通过・判收权在主理人（新规②）・⛔ 拿「跑绿了」当结论＝本文逐字段贴原文行。
- 下一件候令＝T005（minotaur 三动作进仓）・本窗 ⛔ 未获电令不得动工。

## 九・复现

```bash
cd /d/Create/Game/test-1
TAG=tier3200d RULER=3200 VFACE=dc8c33a3 bash _tools/s50_tier/SPR50T__tier_leg.sh    # 开关开・短尺
TAG=tier9000  RULER=9000 VFACE=dc8c33a3 bash _tools/s50_tier/SPR50T__tier_leg.sh    # 开关开・长尺（双尺趟）
TAG=reg6 bash _tools/s50_tier/SPR50T__reg_off.sh                                    # 开关关・标准 ENVBASE 回归
md5sum -c production/sprint-21/SPR21-FROZEN.md5 | tail -5                            # 冻结表只读（validate 1 枚候十一取）
```
