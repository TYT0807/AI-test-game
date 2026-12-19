# SPR53・简报・路甲同家一套平移重锚施工（15 枚）・草案 v1（蒸馏子窗・**⛔ 判收**）

窗＝蒸馏子窗・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（sessionRef authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-19・令＝【主窗・裁 X1–X5（T032）＋准施工】・本件＝**施工简报**（判收权在主理人）・⛔ 自宣通过・落点＝`_tools/spr47_distill/s49_quality/_draft_s53p2_reanchor_v1.md`（草案・候誊 `production/sprint-52/`）
状态＝🟢 **施工完成・候判收**・额度⑲ 本令实花＝起窗 **2 趟**（r1 崩・r2 成）／返工 **1**（r1＝本刀 `shift()` 符号反）・本件数值全现读盘（⛔ 转录旧快照）
现读基＝HEAD **`7163789`**・`git status --porcelain`＝**0 枚**・刀面 `_relift_8cell_v4.py`＝**`371f25cd`**・:197/:201 逐字＝`oy, ox = max(62 - nh, 0), min(6, 64 - nw)`／`max(62 - ch, 0), min(6, 64 - cw)`・施工 log＝**`fba4399e`**／16,879 B・r1 作废件＝**`da02499c`**／8,212 B（⛔ 覆写・留盘登记）・本窗 ⛔ 未写 `resources/`／`scripts/`／BOARD／v7／冻结表／index

## 一・计数登记（⛔ 自裁・候 Y2）
令文「16 枚」＝X1 五家（beholder／faerie／minotaur／ogre／slime）× walk／idle／die＝**15 distinct 面**＋X2 点名 `beholder_walk`（**同一面**・X1 已含）・⇒本窗按 distinct **15 枚**施工・⛔ 自裁扩 knight（已新锚＝参照件）・⛔ 扩 hurt／attack／combo／skill（X3 明裁不追）・若主窗之「16」另有所指⇒候 **Y2**・本窗 ⛔ 猜

## 二・逐枚面号（旧→新・15 枚・皆本趟现读 md5-8・件脸断言全合）
beholder_walk `9e275c7c`→`ff1c405c`・beholder_idle `47345bd1`→`a2dd2450`・beholder_die `ee230f94`→`4ff2ead2`・faerie_walk `74de46d4`→`1088dd32`・faerie_idle `903fa7ce`→`c7eb9ff8`
faerie_die `1bd1bfc0`→`7d322215`・minotaur_walk `defa382c`→`31af282c`・minotaur_idle `19b8bdec`→`d91af5a4`・minotaur_die `a10c63ff`→`3bc8d31b`・ogre_walk `d77005c0`→`d97dd507`
ogre_idle `fac990fc`→`f07a5d00`・ogre_die `cdc84191`→`b9f54f02`・slime_walk `a7b572eb`→`44ff2a41`・slime_idle `76c3aca5`→`99476b5e`・slime_die `d3d6fb50`→`e12539d6`
落点＝`_tools/spr49_art/ai_relift/out_s53p2_reanchor/`（**新目录**・⛔ 动旧 out_）・strip 15（`_strip_<家>_<动作>_q8.png`・512×64 RGBA）＋cells 120（`cells/<家>_<动作>_qN_64.png`・64×64 RGBA）＋A/B 板 15（`<家>_<动作>_ab.png`・1024×516 RGB・上旧下新・2× NEAREST・红线＝foot 61／left 6 引导）

## 三・实测四闸（⛔ 恒真闸・r1 假绿已自纠・见自曝⑵）
锚闸 **15/15**＝逐格实测 foot==`max(62-h,0)+h-1` 且 left==`min(6,64-w)`（内容恰落刀规位）・另报**恰 foot61 105/120**・**恰 left6 98/120**・恰 61 满 8 格之家＝9/15（beholder_walk・faerie_idle・faerie_die・minotaur_walk・ogre_walk・ogre_idle・ogre_die・slime_idle・slime_die）
色闸 **15/15**＝板键签名逐枚不变（`s51_boardkey_ledger.py:31-52` 本体口径・f-string 等价实现）＋逐格 opaque RGB 三重集不变＋α 值集不变・签名去重 旧 **8 种**→新 **8 种**⇒**键集 +0・种数 +0**（色未动）
结构闸 **15/15**＝新 mask == 旧 mask 逐格平移(dy,dx)（真比对）・RGB 随移逐像素等（`q[y+dy,x+dx]==c[y,x]`）・逐格 opaque px 守恒 **True**（15/15・无裁切）
回读闸 **15/15**（落盘后只算不写）＝strip 逐像素 == 内存・cells 重拼 == strip・回读签名 == 旧签名

## 四・🔴 刀规上限（本件最大发现・候裁 Y1）
票2 §三1 那句「逐格 foot 61 且 left 6・15/15」对本批 **35/120 格结构上不可达**＝foot≠61 **15 格**（h≥63 ⇒ 刀规只能 62/63）・left≠6 **22 格**（w≥59 ⇒ 刀规只能 64-w・即 0–5）⇒上限系**刀规本身**（`max(62-h,0)`／`min(6,64-w)`）・非本刀之过・⛔ 判红・⛔ 说成施工失误
  ・beholder_idle＝foot q2／q5（h 64／64）・left q2／q3／q4／q5／q7／q8（w 63／60／64／61／61／64）
  ・beholder_die＝foot q4／q5（h 64／64）
  ・faerie_walk＝foot q3／q4（h 63／64）
  ・minotaur_idle＝foot q1／q5／q8（h 63／64／64）
  ・minotaur_die＝foot q1／q2／q3／q4（h 64／64／64／64）・left q7（w 64）
  ・ogre_die＝left q6／q7（w 60／59）
  ・slime_walk＝foot q3／q7（h 64／63）・left q1／q5／q6／q8（w 64／64／64／64）
  ・slime_idle＝left q1／q2／q3／q4／q5／q8（w 64／64／64／64／61／64）
  ・slime_die＝left q3／q4／q7（w 59／59／64）
涉及 **9/15 面**・其余 6 面逐格 foot 全 61
两选＝**甲 收「按刀规落位」**（本件现状・色与结构不动・上限格留 foot 62/63 或 left 0–5）・**乙 要真 61/6 须缩内容**⇒缩即改像素・破色闸与结构闸・且须 raw／改刀（⛔ 本令明禁）⇒本窗荐**甲**・⛔ 自裁

## 五・D10 抽 1 枚（承 `abb51183`／`826033d4`・令文「可抽 1 枚复核」上限即此）
件＝beholder_idle・借在册尺（`fill_frame_table_v1.py`＋`s50_attack1/check_frame_table_cells_v2_1.py`・idle 槽载具・beholder∉JUDGE_SET⇒**report 档・REPORT_ONLY**・⛔ 改尺・⛔ 改他窗刀・只读 subprocess 跑）・旧 vs 新＝pairs `[0.5581, 0.8198, 0.8632, 0.8835, 0.5732, 0.6285, 0.8173, 0.5638]` **逐字段全等**（Δ＝0.0000）・min 0.5581・mean 0.7134・boil 42.9%・ops [1483, 2502, 2225, 2366, 2338, 1467, 2088, 2419]・reds []・warns []・抽验全等＝True
⚠ 该枚系 **report 档**（非判定道）⇒⛔ 当 PASS 引・⛔ 拿 boil 42.9% 当闸（§H487② boil 只报不判）・余 14 枚 ⛔ 全链重跑

## 六・实话：收益／代价／风险／一句建议
收益＝5 家 walk／idle／die 各一套同锚⇒同家内 walk↔idle 切换不跳位（§H637 混锚之虞归零）・与 knight 参照同规・色未动⇒键集与种数 **+0**・D10 实测恒等⇒进仓阻力低（几何平移被质心对齐吸收）
代价＝**不在算力**（15 枚本地纯平移・一趟脚本）・真正的账是：15 枚**已判收进仓面**重出⇒重判收＋重目视（15 枚 A/B 板路由美术窗・X4）＋台账重写（素材账 15 行／自查表 15 格／C5-3 账 :111・:112・:230 各 +15 枚）——**皆他窗件・本窗 ⛔ 代登**
风险＝①**路甲不重跑刀①–⑦**・描边／缩路 baked 随内容同移⇒与真 relift（路乙）**不逐字等**・若主窗要的是「真重拉」则本件不是那条道・②上限 35 格（Y1）⇒同家格间左缘可能差 0–6 px・底行差 0–2 px・**只有目视能判**能否接受・③`beholder_walk` 系 `88abb28` 刚进仓面・本次再动⇒面号**两改叠加**（票2 §一已点名）・④本件 α **不逐字等**（几何移动）・票2 §三3 那句「α 通道逐字等」系**量化票口径**・本件以 mask 平移等为准
一句建议＝**收本件＋先裁 Y1／Y2 再谈进仓**・A/B 板已备（上旧下新・红线引导）・美术窗目视后由主窗裁进仓票（编程侧）・⛔ 本窗代目视・⛔ 自宣通过・⛔ 代跑编程侧规格

## 七・待裁 Y1–Y3・禁项・⚒ 自曝
待裁＝**Y1** 35/120 格刀规上限收「按刀规落位」抑或要真 61/6（本窗荐前者）・**Y2** 令文「16 枚」与 distinct 15 枚之差（本窗按 15 施工・若另有所指候示）・**Y3** 台账重写落点与誊位（素材账／自查表／C5-3 账皆他窗件・本窗 ⛔ 代登）・进仓票（编程侧）候主窗点单
禁项遵守＝⛔ 动 `resources/`／`scripts/`／BOARD／v7／`.import`／冻结表／index・⛔ 改刀（含切格器）与在册尺（fill／check 只读借跑・⛔ 改他窗刀）・⛔ 新枪／起 relift／起重拉／起引擎・⛔ 动旧 `out_` 目录・⛔ commit／push・⛔ 碰他窗在飞件（XICON 9 枚／`assets.gd`）・⛔ 代登他窗台账・⛔ metrics/jsonl・⛔ 印 32 位全 hex・⛔ 自宣通过
⚒ 自曝＝⑴ 四闸皆本刀**自算自证**・无第二方复核・锚判据系本窗照 :197/:201 现读自建（与在册目视简报同源尺・faerie_idle 佐证见票2 §一）・⑵ 🔴 **r1 崩件**＝`logs_s53_p2_reanchor.txt` `da02499c`／8,212 B・闸红 15/15・崩因＝本刀 `shift()` **符号反**（`out[y]=cell[y+dy]` 实为反向平移⇒内容上移）・mask 平移等因**两侧同错而假绿**・RGB 随移等与 opaque 守恒遂红・r1 的红分支曾落 log（形制失当）・r2 已改为**闸红即 ⛔ 落 log**・r1 期间 OUT 目录未建⇒无半产品・留盘 ⛔ 覆写 ⛔ 回改・⑶ D10 只抽 1 枚且系 report 档⇒非判定道・⑷ 目视未做・未起引擎・未进仓・未跑真 relift 链・⑸ 15 枚面号／签名／dy／dx／h／w 皆本趟现读・令面件脸断言 15/15 合（不符即 assert 止・⛔ 落盘）・⑹ A/B 板系 RGB 压 48 灰・**非进仓形制**・进仓件须用 `_strip_*_q8.png`（512×64 RGBA・色型 6・与现盘同形制）
候主窗判收・本件止于简报（⛔ 进仓・⛔ 动 resources・⛔ 自裁）。
