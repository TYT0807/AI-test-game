# SPR49・八格帧表模板 v1（帧表窗・12-17・§H442 批＋§H456 裁定落地・§七 批结果・§八 H456 执行记录＝offset 已刷＋九件定稿・beholder run 候件）

- 令源＝§H442（12-17）：「①出 8 格帧表模板（idle 8fps／run 12.0 荐・替 8.0／die 24.0 保 1/3 s／hurt 保 4 格不动）＋机检口径（逐格 op 带、帧序、与 4 格现册同尺 cons 对照）；②首件 ogre idle+run 到件即填表报我（到件前先把模板与尺落盘）」——本件两件齐：模板＋尺先落，**同日美术窗 §H441 八格两件到件**（`_tools/spr49_art/ai_relift/out_f8_ogre_{idle,run}/`），已按 §四 填表出判卡。
- 上游＝《SPR49_动作帧数扩容方案_v1》（B 7,614／md5-8 `9aa268c8`）档位表；D10 口径＝《SPR49_跨帧一致性阈值书面定义_v1》（B 5,152／md5-8 `d653bb2f`）§一／§二；判／报分界＝`SPR48_hurt_die档报而不判与段A诊断降级裁定_v1`（`5e63c2a5`）§二.4。设计实稿现面＝`2b31119d`（v1.1 红队勘定版・本窗动工时点为 `cf7f6155`・两面并记）。
- 执行窗 session 全串＝`c2f232a2-dd9d-5ebe-a727-19c5f2a67eee`。⛔ resources／scripts／scene／git・⛔ 开跑全批（首件判收＋本件候批）。

## 一・八格模板字段表（AI 线・形制 v1 之 8 格实例）

| 动画 | row_id | fps | loop | loop_point | 画布 | 时长 | D10 档 | 判决道 |
|---|---|---|---|---|---|---|---|---|
| idle | 0 | **8.0**（在册・assets.gd:116） | true | {first:0,last:7} | 512×64 | 1.000 s | 0.55 已锁 | 判＝ogre／minotaur・余报 |
| run | 1 | **12.0 荐**／8.0 替（周期 1.0 s 偏缓） | true | {0,7} | 512×64 | 0.667／1.000 s | 0.61 | 判＝ogre／beholder・余报 |
| die | 3 | **24.0**＝格数×3（A 案保时长恒等） | false | **null** | 512×64 | **1/3 s 恒等** | 0.26 参考线 | 一律报不判・**末对不计 min** |
| hurt | 2 | 12.0（4×3） | false | null | **256×64 保 4 格不动** | 1/3 s | 0.51 参考线 | 一律报不判・**本批无新模板** |

- 顶层五键照形制 v1：`unit`／`line:"ai-1"`／`cell:64`／`ptu:100`／`anchor_px:[32,32]`；`provenance`＝stage1_sheet＋board＋raw（TRIAL 号）＋prompt 件＋gen_script＋palette 面＋源表面＋note（v2 §三加项・逐段 file/bytes/md5-8/sha256-8）。
- 帧记录六键：`cell_no`（0..7 严格升序无空洞）・`tight{x,y,w,h}`（归一格内紧框）・`opaque_px`・`offset`・`pivot:[32,32]`・（可选 `file/bytes/md5-8/sha256-8` 逐格指纹）。
- 🔴 **offset 次序钉死＝[dx, dy]＝质心−锚（round-half-up）**。现册 20 件源表系统性写成 **[dy, dx]**（驱动 v2:197／v2.2:248／v2.3:250 字面 `[hy - cell//2, hx - cell//2]`・波 B 制表同形）——本窗复算全中（详 §五.1）。八格新表由本窗填表器产出、次序已正。
- die 8 格 JSON 骨架＝hurt 参数表 §四 knight 模板同形，改 `fps:24.0`／`frames` 8 条／`d10.pairs` 邻接 7 对 ⛔ 接缝・末对（c6⇄c7）附报 `in_min:false`。

## 二・机检尺（`_tools/spr42_gemini_inbox/ailine/check_frame_table_cells_v1.py`・现面 B 10,541／md5-8 `b99309f3`／sha256-8 `445ef6ca`／LF206／CR0）

> 🔴 12-17 §H448 批前改面（取数方法自裁面）：初面 `35f24e6d` 两处补强——①判定道 D10 FAIL 由「只显」升为**红**（exit 2）；②逐对沸腾 `boil_pct_later` 入 pairs 与 `boil_max_pct` 入摘要＝**只报不判**（35% 线在 AI 线过报・见 §五.8）。初面件照旧在册不覆（纪律㊓）。

六道闸＋两纪律・全量从像素重算、⛔ 信表自报：

1. **结构闸**：顶层五键值・row_id 对表・fps∈允许集（die/hurt＝格数×3・idle＝8.0・run＝{12.0,8.0}）・loop／loop_point 对表。
2. **帧序闸**：`cell_no` 逐字段判 0..7 严格升序无空洞・⛔ 按行序默判。
3. **逐格 op 带**：`--band lo,hi` 显式闸（缺省只报不带）。**八格带提案（候批）**：4 格现册带 ×[0.75,1.25] 对八格**失效**——relift 链「格内最大连通块 bbox+pad4 方裁再压 64」使内容更满格，ogre idle ops 较正典 +38%～46%。故八格带应**锚各家自身八格首件**＝首件实测带 ×[0.80,1.25]；该家首件前用全局卫生带 **[400,2400]**＋密度闸兜底。
4. **密度闸**：非末帧 ≥0.25・die 末帧 ≥0.15・分母＝紧框面积（595a1e91 §三.1）。
5. **D10 同尺对照**（§三表）：质心对齐 IoU・循环含接缝・die 末对豁免・判／报按家（JUDGE_SET）。
6. **沸腾尺**：逐对改动占比＝|后帧独有|／后帧 opaque・**>35% 红**；walk 合法 8–25%。
- 纪律甲 **R2**：同参双跑逐字节同（本尺已证 `R2=SAME`・md5-8 `a59edac2`；填表器双跑亦 `SAME`）。
- 纪律乙 **空锚即红**：任一掩码空／对集空 ⇒ SystemExit・⛔ 报绿。
- **两尺分置句**（总表 §H404）：美术窗八格表 `adjacency.cons`＝程序化线 best-offset 残差口径（idle 七对 0.346–0.532／run 0.158–0.377）・**不并入本尺、不互推**；§H442「与 4 格现册同尺 cons 对照」按本线尺落地＝同一把质心 IoU 尺跑八格新件与 4 格现册并排（§三）。若主理人原意确为程序化 cons 形制，请另裁——本窗不猜。

## 三・D10 同尺对照总表（本尺独算・20 现册＋2 首件・ops＝逐格不透明 px）

| 家・动 | 4 格现册 ops→min | 8 格首件 ops→min | Δmin | 道 |
|---|---|---|---|---|
| ogre・idle | [1161,1141,1145,1219]→**0.7218** | [1831,1672,1574,1694,1716,1659,1652,1682]→**0.7878** | +0.066 | 判・双 PASS |
| ogre・run | [953,934,963,948]→**0.7930** | [1424,1363,1487,1298,1342,1615,1292,1805]→**0.6105** | −0.183 | 判・八格贴线过（0.6105≥0.61） |
| minotaur・idle | [1409,1603,1408,1503]→0.7186 PASS | — | | 判 |
| minotaur・run | [992,979,936,924]→0.5830 REP | — | | 报 |
| beholder・idle | [737,724,840,731]→0.5417 REP | — | | 报 |
| beholder・run | [860,812,799,820]→0.6799 PASS | — | | 判 |
| slime・idle | [767,1167,1221,746]→0.4879 REP | — | | 报 |
| slime・run | [760,927,618,904]→0.3638 REP | — | | 报 |
| faerie・idle | [679,796,773,750]→0.4946 REP | — | | 报 |
| faerie・run | [517,614,452,789]→0.4167 REP | — | | 报 |
| ogre・hurt | [1395,1235,1091,1331]→0.5720 | 保 4 格不动 | | 报 |
| minotaur・hurt | [1015,1003,912,1056]→0.3775 | 〃 | | 报 |
| beholder・hurt | [1011,790,800,815]→0.5122 | 〃 | | 报 |
| slime・hurt | [1196,1243,812,1103]→0.4381 | 〃 | | 报 |
| faerie・hurt | [1249,903,930,952]→0.5144 | 〃 | | 报 |
| ogre・die | [1485,1470,1227,626]→0.7322 | —（扩容批后） | | 报・末对豁免 |
| minotaur・die | [1269,1310,1254,711]→0.7893 | — | | 〃 |
| beholder・die | [1485,1244,943,509]→0.6284 | — | | 〃 |
| slime・die | [987,973,834,425]→0.6999 | — | | 〃 |
| faerie・die | [833,607,343,78]→0.4272（c0＝正典回落件・裁 4ef5cffc ①） | — | | 〃 |

现册 20 件复算值与两波交付单逐位合（本尺＝交付尺・无漂移）；基线摘要 20 份＝`_tools/spr42_gemini_inbox/ailine/baseline8/`。

## 四・首件判卡（到件即填表・目视先行）

```
row_id=0 ogre idle8（ai-1・TRIAL47・源表 5b1f16da）
目视：画风走偏＝否（硬边像素・⛔灯/文字/徽章/暖光源）・同一造物＝是（八格同体・
      肩甲/腹补/红兜裆/红冠四元件齐・呼吸起伏可读）；对正典 4 格体型更瘦长（美术窗已披「另一代枪」）
实测 opaque_px=[1831,1672,1574,1694,1716,1659,1652,1682] 密度全≥0.25 帧间改动≤12.1%
      D10 min=0.7878（8 对含接缝 0.8796）mean=0.8687・档=judge(0.55)
判定: ACCEPTED（机检过闸・正表=ailine_frame_table_ogre_idle8_v1.json B 5,089／md5-8 6e53c45d・§H448 含 boil 字段重出・初面 40baf15d 作废见 §七）
```
```
row_id=1 ogre run8（ai-1・TRIAL46・源表 3744eaa7）
目视：画风走偏＝否・同一造物＝是（八格同体・步相位交替清晰・与 idle8 同代同体）；
      q8（c7）步幅张开明显＝该对弱因、非整团重随机
实测 opaque_px=[1424,1363,1487,1298,1342,1615,1292,1805] 密度全≥0.25
      D10 min=0.6105（c6⇄c7・接缝 0.7781）mean=0.7270・档=judge(0.61)→贴线过（余量 0.0005）
      沸腾尺 c6⇄c7 改动 34.96%＝贴 35% 红线过（ops 1292→1805 ＋39.7%）
判定: ACCEPTED（机检过闸・双弱环同对・是否重出 q8 候主理人裁・
      正表=ailine_frame_table_ogre_run8_v1.json B 5,073／md5-8 2f0115f2・§H448 重出・初面 34604c22 作废见 §七）
```
汇总：**本批过检 2 张／打回 0 张／总帧数 16**。审计件＝`f8_pilot/audit_idle8.json`（`bced011e`）／`audit_run8.json`（`ff06fc6e`）；对美术窗源表原样的机检红单＝`f8_pilot/ogre_{idle,run}_raw.json`（`bd985f7d`／`db50ae63`）。

## 五・上报主理人（方向级与候批面・⛔ 本窗自裁）

1. **现册 20 件 offset 系统性 x↔y 交换**（表报[dy,dx]・实测[dx,dy]・tight/opaque 全合 ⇒ 非测量转置）：驱动 v2 族字面坐实；量级 ≤5px；AI 线未接线＝无现网实害；**§H456③ 准修・已刷毕**（详 §八.1・进仓口径＝表已正为 [dx,dy]、引擎侧无需 [y,x] 特例）。
2. **run8 双弱环同对（c6⇄c7）**：D10 余量 0.0005・沸腾余量 0.04pp・q8 ops 跳 +39.7%。过闸＝事实，**重出 q8 或照收**＝裁量归主理人。
3. **八格 vs 正典体型漂移**（更瘦长直立・盔感更重）：身份四元件齐＝本窗判「同一造物」；跨代枪体型是否照收＝作者面（美术窗 §H441 同披）。
4. **op 带提案**（§二.3）：各家首件 ×[0.80,1.25]＋全局卫生带兜底＝候批；批跑前不锁。
5. **「同尺 cons」口径**（§二末）：本窗按 AI 线尺落地；若原意＝程序化 best-offset cons 形制请另裁。
6. 美术窗源表形制违例清单（已由本窗正表补齐・源件 ⛔ 改）：无 ptu/anchor_px/cell_no/tight/offset/pivot/d10・`line`＝自由文本・loop_point 缺省（应 {0,7}）。
7. v7 色板面自相矛盾附报（美术窗 §H441 文内 57,105／`28012a07` vs 其表 provenance 59,639／`9d044a47`）＝事实登记、色数不属本尺射程。
8. **沸腾尺标定候裁（§H448 批新增）**：35% 线为程序化线 32px 口径——同式量已判收现册 20 件＝**11/20 超线**（die/hurt 消解与冲击帧天生高幅、slime idle/run 亦 47–56%）；八格新件 5/10 超线但目视皆连贯同体。判「尺过报」非「件沸腾」（规矩①尺眼冲突以眼为准）⇒ 本批沸腾**只报不判**；AI 线独立标定（分动作档或以「轮廓重随机」形态判）另票候裁。

## 六・复现与面号

- 尺＝§二首行面（现面 `b99309f3`）；填表器＝`fill_frame_table_v1.py`（现面 B 5,209／md5-8 `9575a158`／sha256-8 `1c319e86`／LF118／CR0・初面 `c2816133`・从零写＝纪律㉑・与尺互为独立实现＝双实现互证）。
- 首件复现：`python check_frame_table_cells_v1.py --table f8_pilot/ailine_frame_table_ogre_idle8_v1.json --src ../../spr49_art/ai_relift/out_f8_ogre_idle/cells --pattern "ogre_idle_q%d_64.png" --cells 8 --anim idle --family ogre`（run 同形・EXIT=0＝全闸过）。
- 到件面复核（本窗现读＝美术窗声称逐字合）：idle 条带 30,122／`fac990fc`・板 574,013／`6d55bd8b`・源表 7,454／`5b1f16da`；run 条带 26,472／`d77005c0`・板 519,731／`1b3c05b4`・源表 7,441／`3744eaa7`。prov 件＝`de00a46b`／`4d8290ec`。
- 本件为新文件：写前 `production/sprint-49/` 现读 12 枚无撞名；⛔ resources／scripts／scene／D:\大纲 写入・⛔ commit／push・⛔ 覆写旧件・⛔ 改美术窗源表与 v25 现册。

## 七・§H448 批结果（五家 idle/run 八格填表＋机检・12-17 晚）

- 批令＝模板 `dee5e0d4` 收讫・批（idle 8.0／run 12.0／die 24.0／hurt 保 4）；判收终面十条本窗现读**逐字合**（faerie／minotaur 终面在 `out_f8b_*`＝b 批替换首批・首批 `b546b922`／`fe737009`／`0f7d73f2`／`aa2f79e3` 不再引用）。die 八格五家已在盘（`out_d8_*`・beholder `f8d55cbb`／ogre `cdc84191` 合电文）＝**候令续填**。
- 目视六板（先目视后下尺）：走偏＝否×6・同一造物＝是×6；附报＝各板中排 raw 与下排归一体型不一（raw 瘦长・归一敦实近正典）＝板面排布现象・判定以 cells/ 件为准。
- 正表十件（`_tools/spr42_gemini_inbox/ailine/f8_pilot/`・全 R2 双跑逐字节同・审计＝尺 `b99309f3`）：

| 家・动 | 正表 md5-8 | D10 min（档/道） | 沸腾max | ops 带 | 判定 |
|---|---|---|---|---|---|
| ogre・idle | `6e53c45d` | **0.7878**（0.55・判） | 12.1% | [1574,1831] | ACCEPTED |
| ogre・run | `2f0115f2` | **0.6105**（0.61・判） | 35.0% | [1292,1805] | ACCEPTED（贴线双弱环・重出 q8 候裁） |
| minotaur・idle | `8095d968` | **0.7228**（0.55・判） | 21.1% | [1255,1546] | ACCEPTED |
| minotaur・run | `f91503a0` | 0.6264（0.61・报） | 27.7% | [1261,1512] | ACCEPTED |
| faerie・idle | `224a1b9e` | 0.6272（0.55・报） | 31.2% | [942,1216] | ACCEPTED |
| faerie・run | `1d186d25` | 0.4537（0.61・报） | 45.2% | [1006,1348] | ACCEPTED（报值・较现册 +0.037 仍远低于参考线） |
| beholder・idle | `d7cd1d8f` | 0.5581（0.55・报） | 42.9% | [1467,2502] | ACCEPTED（ops 跳 c0→c1 +69% 附报） |
| **beholder・run** | `860760de` | **0.5423＜0.61 判道红** | 45.3% | [1264,2474] | **REJECTED（D10 判定道 FAIL・较现册 −0.138・打回段1 重拍）** |
| slime・idle | `03c69d04` | 0.6012（0.55・报） | 39.2% | [1136,2205] | ACCEPTED |
| slime・run | `f82f70be` | 0.3181（0.61・报） | 66.5% | [787,2018] | ACCEPTED（**双附报最弱**：min 低于现册 −0.046・c3⇄c4 ops 787→2018） |

- 汇总：**过检 9／打回 1（beholder run）／总帧 80**。审计件＝`audit_<家>_<动>8.json`（ogre 两件面 `76ca77fa`／`175e27dc`）；美术窗源表原样机检红单＝`<家>_<动>_raw.json` 十件（形制缺项类红同 ogre）。
- 八格 op 带实测（§二.3 提案数据）：idle 全局 [942,2502]・run [787,2474]——各家带宽差异大（beholder/slime 满格化显著）＝支持「按家锚定」而非全局带。
- 现册 4 格对照（同尺 Δmin）：ogre idle +0.066・run −0.183・minotaur idle +0.004・run +0.043・faerie idle +0.133・run +0.037・beholder idle +0.016・**run −0.138**・slime idle +0.113・**run −0.046**＝八格总体不劣于现册、唯 beholder run 真回落。

## 八・§H456 执行记录（12-17 深夜・裁定落地面）

裁定照收：①beholder/run 重拍候件、②ogre/run 照收＋披露、③offset 准修表、④体型不另裁、⑤op 带按家＋卫生带、⑥沸腾只报。**本窗已办＝③＋九件定稿・①候件**。

### 8.1 现册 20 件 offset 次序修正（③・已刷・只改表⛔ 碰生产）

- 修复器＝`_tools/spr42_gemini_inbox/ailine/fix_offset_order_v1.py`（B 3,992／md5-8 `b2d8d12c`／sha256-8 `56aaaa7c`／LF98／CR0）。形制＝从像素独立重算质心 offset=[dx,dy]・逐帧安全断言（旧值∈{[dx,dy] 已正・[dy,dx] 待换}两者皆非⇒整件拒改）・正则跨行替换保留原空白形制＋匹配数断言＋回读断言＋行数断言。⚠ 初面 `c5e69975` 单行正则对 indent-4 多行形制零命中・被回读断言拦下・磁盘未动（断言生效＝设计面登记）。
- **DRY-RUN 20/20 异常＝0・待换 62／已正 18（合计 80 帧）・APPLIED 20/20**。逐件已正数＝ogre idle2/run3・minotaur idle0/run0・beholder idle1/run1・slime idle0/run2・faerie idle1/run0（idle/run）＋hurt/die 同表（详台账 `canon_fix/`）。
- 改动面自证＝`canon_fix/verify_only_offset_v1.py` 逐键语义 diff（备份 vs 现面）：**BAD=0・全部改动只落 frames[*].offset・键集无漂移・字节数逐件不变**。
- 复检＝尺 `b99309f3`・审计十＋十件落 `canon_fix/post_H456/audit_<家>_<动>.json`：**idle/run 十件 EXIT=0（自报对账红全零）・hurt/die 十件残留＝已登记结构红**（fps=8.0∉{12.0}・hurt loop=true 应 false・loop_point 应 null）**＝另票面・⛔ 本窗未扩权改**（准改面只有 offset）。
- 面账＝`canon_fix/pre_H456_faces.json`／`post_H456_faces.json`・原件备份 `canon_fix/pre_H456/`（20 件・纪律㊓）。改后正表面（md5-8）：ogre idle `b15ecab1`／run `1059b718`／hurt `66d4b103`／die `ae7b4e5a`・minotaur idle `5de8f287`／run `3b11e2fa`／hurt `51a93d71`／die `46dfcc09`・beholder idle `f33e55b5`／run `99aa972d`／hurt `fb79320b`／die `8398ce2a`・slime idle `1e3e6f03`／run `351a7fac`／hurt `f7e08f2b`／die `554365d4`・faerie idle `6c260f85`／run `43ba95fb`／hurt `af1bd3b9`／die `8a576d39`。
- §五.1 状态更新＝「只报不刷」→ **已刷（③准）・现册表 offset 次序＝[dx,dy] 与 §一·18 钉死口径一致**。

### 8.2 九件已收正表定稿面（续活二・⛔ 后续改动须新批）

| 件（f8_pilot/） | B | md5-8 | sha256-8 | LF/CR |
|---|---|---|---|---|
| ogre_idle8_v1 | 5,089 | `6e53c45d` | `bf5e03df` | 304/0 |
| ogre_run8_v1 | 5,073 | `2f0115f2` | `b9163690` | 304/0 |
| minotaur_idle8_v1 | 5,143 | `8095d968` | `8ade781f` | 304/0 |
| minotaur_run8_v1 | 5,122 | `f91503a0` | `73f99c59` | 304/0 |
| faerie_idle8_v1 | 5,112 | `224a1b9e` | `18bdaf3a` | 304/0 |
| faerie_run8_v1 | 5,101 | `1d186d25` | `6f2b31da` | 304/0 |
| beholder_idle8_v1 | 5,128 | `d7cd1d8f` | `983c5ff0` | 304/0 |
| slime_idle8_v1 | 5,087 | `03c69d04` | `e3809e7e` | 304/0 |
| slime_run8_v1 | 5,079 | `f82f70be` | `2f3ba746` | 304/0 |

＝§七 披报面现读复核逐字合（无漂移）・beholder_run8_v1 `860760de` 随 REJECTED 作废候重拍。

### 8.3 候件与盘上异动登记（现读 12-17 深夜・⛔ 本窗擅填）

- **beholder run 重拍件＝未到盘**：ai_relift 无 beholder 新目录（仅 `out_f8_beholder_run` 19:30＝已判 REJECTED 件・strip `3fd331ef` 面未变）。到件即目视→填表→判卡。
- **美术窗已续产（本批令外）**：`out_f8b_slime_{idle,run}`（20:25・strip `b2ad9495`／`e5ab60dc`≠已收终面 `42b174c7`／`a87cc0dc`）＝slime 又出一版 b 替换・**无主理人令・本窗不填表只登记**；die 扩容批已见 `out_d8b_*`／`out_d8c_slime`／`out_d8d_slime` 等新目录＝候令续填（§七·1 口径不变）。⚠ 本节候件面已由 **§H461 落地**（见 §八.4）・`out_f8b_slime_*` 与终面 `76c3aca5` 不同面＝c 批又后再替・仍无令登记。

### 8.4 §H461 终面件回填（12-17 晚・六面到齐・目视先行）

- 令＝「终面件逐件回填帧表＋机检（D10 等）报我；九件已收件正表定稿一并报」。六面全盘坐实（strip md5-8 逐字合电文）＝beholder run v2 `b669b706`（out_f8c）・beholder die v3 `f7cac897`（out_d8c）・slime 黑砂 hurt `bc542215`（out_f_slime_hurt_v7・**4 格**）・idle `76c3aca5`／run `a7b572eb`（out_f8c）・die `d3d6fb50`（out_d8e）。各目录 cells 齐・64×64・**主副跑（_r2）逐字节同**。
- prov 构建器＝`build_prov_h461_v1.py`（B 4,125／`9636b112`／`0ff9ba6f`／LF84／CR0）：输入段面全盘验证（RAW TRIAL65/67/53/54/60/38・prompt 六件・palette v7 现盘 63,068／`9d4d86e2`・脚本两件＝美术窗声称逐字合）。**§五.7 色板矛盾随 v7 换面自解**（盘＝报）。
- 🔴 **touch_edge 自报漂移**：五件源表 provenance.touch_edge 自报全零・本窗从 cells 重算＝beholder run c1/c5・beholder die c3/c4・slime idle c0/c1/c2/c3/c7・slime run 六格・slime die c6 触边＝**5/6 件不符**（登记于各 prov・只报不判＝非闸面）。
- 填表器换面＝B 5,404／`1945494e`／`c8b9ee0d`／LF120／CR0（初面 `9575a158`）：**die 末对豁免入填表口径**（pairs 附 in_min・measured_min 与尺同集＝取数方法自裁面）。批驱动＝`run_h461_batch_v1.py`。
- 黑砂身份自证：slime idle/run v2 与 v1 **α 掩码逐格 8/8 全同**＝同链换槽换色非重拍 ⇒ D10/ops 与 v1 同值属必然；hurt v7 ops 较现册 ±3（同 TRIAL38 换槽・归一边缘微差）。
- 六表（f8_pilot/・全 R2=SAME・审计同区）：

| 件 | 表 md5-8（B） | D10 min（档/道） | boil max（报） | 带闸⑤ | 判定 |
|---|---|---|---|---|---|
| beholder_run8_v2 | `1c190243`（5,568） | **0.6033＜0.61 判道红**（弱对 c1⇄c2・次弱 c5⇄c6 0.6038） | 36.7% c4⇄c5 | 1011,3093 过 | **REJECTED 候裁**（较 v1 +0.061・目视连贯同体） |
| beholder_die8_v1 | `bd6d0184`（5,422） | 0.6012（0.26・报・末对 c6⇄c7 0.2408 不计 min） | 55.5% c6⇄c7 | 首件无锚・报带 | ACCEPTED（报值） |
| slime_hurt4_v1 | `45c37be0`（3,518） | 0.4360（0.51・报） | 45.9% c2⇄c3 | 650,1554 过 | ACCEPTED（报值） |
| slime_idle8_v2 | `8f0ba325`（5,535） | 0.6012（0.55・报） | 39.2% c2⇄c3 | 909,2756 过 | ACCEPTED |
| slime_run8_v2 | `64b8c2fd`（5,526） | 0.3181（0.61・报最弱） | 66.5% c3⇄c4 | 630,2523 过 | ACCEPTED（报值） |
| slime_die8_v1 | `b58f435a`（5,373） | 0.6259（0.26・报） | 26.4% c5⇄c6 | 首件无锚・报带 | ACCEPTED |

- 定稿面更新：slime idle/run 以 **v2 替换 v1**（`03c69d04`／`f82f70be` 降为在册旧面・纪律㊓）；九件定稿＝§八.2 中 ogre×2・minotaur×2・faerie×2・beholder idle 六面不变＋slime idle/run 换 v2 面。


