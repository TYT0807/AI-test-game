# SPR53・票面・同家一套新锚重拉（18 终面）・v1（蒸馏子窗・**只读票**）

窗＝蒸馏子窗・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（sessionRef authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-19・令＝【主窗・令（S53 票2：同家一套新锚重拉票）】・本件＝只读票（⛔ 动刀／resources／scripts・⛔ 起重拉・⛔ 落成品・⛔ 自裁）
状态＝🟡 **待裁**（点单／判收权在主理人）・额度⑲ 本令实花＝起窗 **1 趟**／返工 **0**（现读三趟皆读盘・未起刀・未落盘・无崩）・本票系**起草**・⛔ 含施工预演产物
现读基（本渲染趟现读盘）・HEAD **`0253130`**・`git status --porcelain`＝2 枚（本票将落第 3 枚・另 `resources/texture/monsters/beholder_walk.png` 系 `88abb28` 量化进仓后的未提交改）・刀面 `_relift_8cell_v4.py`＝**`371f25cd`**・锚行 :197/:201＝地面锚・居中版在 `.bak_pre_S52P1_anchor`:197/:201・v7＝`3950538d`／slots 78（未动）・`monsters/` png **99** 枚
尺＝锚判据＝逐格 α>=128 内容 bbox・**地面锚**＝foot 行 61 且左缘列 6（刀规 `oy=max(62-h,0)`・`ox=min(6,64-w)`・照 knight 手拼）・**旧锚**＝居中 `t==(64-h)//2` 且 `l==(64-w)//2`・出处坐实＝`_tools/spr48_scene/s48_callback_ledger.md:582` §H637＋`SPR52_简报_新锚重拉目视_v1.md`（甲 `52920d5f`／乙 `4885f353`・判「可接受」）＋D10 承 `abb51183`

## 一・现读 18 终面锚分类（6 家×walk/idle/die・皆 512×64 8 格）
**已新锚＝3 枚**＝knight_walk `403bf658`／knight_idle `8a962480`／knight_die `6b72bd72`（手拼参照・脚线 61 左缘 6 齐・knight_hurt 亦新锚但在射程外）
**旧锚（居中）＝14 枚**＝beholder_idle `47345bd1`／beholder_die `ee230f94`・faerie_walk `74de46d4`／faerie_idle `903fa7ce`／faerie_die `1bd1bfc0`・minotaur_walk `defa382c`／minotaur_idle `19b8bdec`／minotaur_die `a10c63ff`・ogre_walk `d77005c0`／ogre_idle `fac990fc`／ogre_die `cdc84191`・slime_walk `a7b572eb`／slime_idle `76c3aca5`／slime_die `d3d6fb50`
**自placement＝1 枚**＝beholder_walk `9e275c7c`（切格器 run8-v3 乙案重切・既非居中亦非地面：left 5–6 近地面左缘・底行 55–59 浮动）・⚠ 该面刚于 `88abb28` 量化进仓・**若再重锚＝面号两改叠加**
佐证＝faerie_idle 逐格 foot `56,54,54,54,57,55,57,55`／left `14,14,14,9,8,8,7,14` 与在册目视简报 §三 甲腿逐字合⇒本判据与美术窗同源・非第二把尺
**范围外**＝attack／combo／skill 15 枚（切格器自placement・W2 裁锁档不追・锚同型不追）・hurt 5 枚 256×64 旧画幅・单格面 9 枚 64×64（W2 不追）・32×32 27 枚＋128×32 24 枚旧小画幅（monsters/ 99＝9＋34＋5＋27＋24）

## 二・方案两路＋按家分档＋改权次序
路 **甲 本地平移重锚（本窗荐）**＝逐格按刀规把内容（RGB＋α 同移）平移至 foot 61／left 6・⛔ raw・⛔ 新枪・⛔ 改刀・一趟脚本／家・5 家×3＝**15 枚**（knight 已新锚不动）・色不动⇒**板键签名逐枚不变⇒键集 +0**・面号 15 变
路 **乙 真 relift 重拉**＝RAWG 现读只覆盖 idle／run／die×5 家 15 条・**walk 无 raw**（beholder_walk 无 TRIAL 号・余 walk 出自美术窗切格器）⇒ walk 须切格器改锚＝改在册刀（美术窗改权・须先落 `.bak`）・且 idle／die 重拉会重跑刀①–⑦⇒产物与判收面**不逐字等**⇒重判收更重・成本 15 趟＋改刀
**分档**＝荐按家一套同动（§H637 裁「不单独采乙」防 walk↔idle 混锚跳位）・次序荐 beholder→faerie→minotaur→ogre→slime・beholder 须先裁 X2（walk 自placement 面归不归地面锚）
**改权次序 §H505⑥**＝权威件改权＝主理人・⛔ 本窗动 resources・进仓须编程侧实施单＋主窗判收・美术窗目视先行・冻结表不触（39 行全 scripts・现读）

## 三・验收五带＋风险＋实话
1. **锚闸**＝逐格 foot 61 且 left 6・15/15・⛔ 只看并格不看逐格・⛔ 拿刀内 ±1 帧间账当闸
2. **色闸**＝板键签名逐枚不变 15/15・独色不变・键集 +0・⛔ 重算色数当锚闸
3. **结构闸**＝α 通道逐字等・逐格 opaque px 不变・新 mask == 旧 mask 逐格平移・bbox 底 61・strip 512×64 8/8 格
4. **D10**＝⛔ 本窗不算・承 `abb51183`「平移／新锚对 D10 构造性平」・抽 1 枚自证尺不变即可・归帧表窗
5. **目视**＝6 家逐家 A/B（旧锚 vs 新锚・2× NEAREST・形制照 `_s52_faerie_anchor_ab.png`）・路由美术窗・⛔ 拿数值代替目视
**风险**＝混锚跳位（同家不同动即炸）・beholder_walk 两改叠加面号再变・台账重写（素材账 15 行＝帧表窗件 ⛔ 代登）・平移后 deflate 微变（登记）・knight 若误动即破参照
**实话**＝收益＝全族落地锚一致＋与 knight 参照同规＋walk／idle 切换不跳位；代价＝15 枚已判收进仓面重出（重判收＋重目视＋台账）；但 D10 已证平＋目视 `74a33370` 已证可接受⇒判收阻力低・甲路不碰 raw 成本最低⇒**本窗荐办・荐甲路＋按家分档**・⛔ 自裁

## 四・待裁 X1–X5・禁项・⚒ 自曝
待裁＝**X1** 办不办／分档还是 6 家一次（本窗荐分档＋甲路）・**X2** beholder_walk 自placement 面归不归地面锚（归＝面号两改叠加・不归＝beholder 家内混锚）・**X3** hurt／attack／combo／skill 同型锚要不要追（本窗 ⛔ 自扩）・**X4** 目视路由与 A/B 板形制（美术窗）・**X5** 台账重写落点（素材账＝帧表窗件・本窗 ⛔ 代登）
禁项遵守＝⛔ 动 `resources/`／`scripts/`／BOARD／v7／`.import`／冻结表・⛔ 改刀（含切格器）・⛔ 起 relift／起重拉・⛔ 新枪・⛔ 起引擎・⛔ commit／push／动 index・⛔ 自宣通过・⛔ 代登他窗台账・⛔ metrics/jsonl・只读产物落 `_tools/spr47_distill/`
⚒ 自曝＝⑴ 锚分类系本窗逐格 bbox 现读判据・未与乙腿 `4885f353` 产物对逐像素（那须起 relift・⛔ 本令）⑵ 甲路平移不重跑刀①–⑦・描边／缩路系 baked 随内容同移・与真重拉**不逐字等**⑶ walk 现号 `9e275c7c` 系 `88abb28` 进仓后现读・⛔ 转录旧快照⑷ 目视未做・D10 未算・未起引擎⑸ 范围外 51 枚小画幅未逐枚分类・⑹ 14 枚旧锚面号皆本渲染趟现读 md5-8

候主窗裁 X1–X5・本件止于票面（⛔ 起重拉・⛔ 动面・⛔ 自裁）。
