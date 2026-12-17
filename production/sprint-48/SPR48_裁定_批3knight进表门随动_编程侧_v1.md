# SPR48・裁定・批3 knight 进表门随动（编程侧）・v1（主理人・12-17 §H424）

- 定性＝**纯门随动收口趟・零素材零生产面**：knight 五枚（base 64×64・idle/walk/die 512×64・remains 64×64）已于 12-16 17:54 随升格进仓令落仓・我亲验尺寸逐枚符・B3 walk/B2 三件核验件在档；唯一欠账＝`_DIE_IDS` 未含 knight（现读 `SMOKE-DIE`/`fam=knight` 两腿命中=0＝门对该家全盲）。本批把门追平盘面・S48 才算真闭。
- 🔴 **生效条件（⑭ 成对）**：本票面号随电直达即具生效条件・**⛔ 未获电令不得动工**（令到我另电＝下一封电里点票面现读 md5）。

## 一、门随动（validate.gd 四处・⛔ 动语义结构・照 §H416/§H418 先例）

1. `_DIE_IDS` 追加 `"knight"`（beholder,slime,faerie 行尾续・体例同前・注尾加 `批3＝§H424 knight 进表（remains 档首家既件既表）`）。
2. `_DIE_DECLARED`／`_GS_DECLARED` **18→19**（:2196 自洽随名单自动过）。
3. R2 门 `f <= 17` → **`f <= 18`**・文案与注尾随动（批3・19 家口径・基准仍 §H417 修复后两腿）。
4. 🔴 硬序照批先例：门常数 →（本批无素材段）→ 静态腿自证 → 双腿全套件・⛔ 倒序・⛔ 中间态起腿。

## 二、盘面义务＝零

- ⛔ 任何素材再生成／重拷（knight 五枚起程＝收工须逐字全等・md5-8 我票后独验）・⛔ 边车新增（png/边车恒 78）・⛔ `data.gd`／`game_main.gd`／`slug.gd`／`assets.gd` 触碰・⛔ GREY2 分母动（knight 本就在分母 3 家内）。

## 三、期望（双腿・SMOKE_SEED=12345・9000 尺・env 族照旧）

- `[SMOKE-DIE] done checked=19 declared=19 failed=0 ids=19`・GSHADOW 同面・**`id=knight` 行首次出现**（`die源=strip|帧数=8`・⛔ 4——64 代八格形制）。
- RESIDUE：两腿同面 `M==F ≤18`・**实测按现读报**（knight 运行期若未死则 17＝合法・⛔ 凑 18・⛔ 反向调门）；knight 若死＝`档=remains|cells=1` 行且 R7 按档分式（§H417）须绿——这是该分式对 remains 档**运行期真死**的首验面，红即停报。
- REMAIN 逐家：knight 行 `判=OK` 不变・SUMMARY `盘上remains=3・判红=0・只报=15・豁免家=3` 不变；GREY2 `9/9 分母3`・不适用家枚现读报（预期 18 不动・漂＝归因报）。
- ATTACH：`png=78 die=19 ids=37`・P4r `配OK=3 缺项=无`；SCALE 臂 64代家=6 不变。
- E1 指纹＝两侧与参考恒 `f8f948ff`（floor/rooms/kinds 未动）・漂移即停。
- churn 对照基准**换腿**＝批2 复跑双腿（`SPR48B2R__{ctrl,probe}.log`・本票起盘上最新全绿面）；白名单＝DIE/GSHADOW 18→19・R2 聚合行与门常数行・ATTACH die 计数・knight 逐枚新入册行（NOGHOST/GRAY/DIE）・AUDIO tick 族；⛔ 未解释项。

## 四、额度与收口

- 起窗 **1**／返工 **2**（另批另计・不占批2 残额）・屏面授权照旧开放・⛔ 两扇同开・沙箱照旧・改前 pre 备份照㊓。
- 交件带 session 全串＋实测数 → 我独验 → 判收＝**S48 真闭**⇒ 我重取冻结表（validate 将漂＝预期内）＋push 二推。落仓即工勿候・但**动工令以下一封电为准**。
