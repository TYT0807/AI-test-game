# SPR51-1・T020 后续・SMOKE-DIE 采样窗只吃非暂停量（案甲）・编程侧交付 v1（短件）

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-19・腿时刻＝d1 01:0x（01:03:08 毕）→ d2 01:07:34 毕
状态＝🔴 **已判收 PASS 闭案**（主窗 12-19 裁）・commit **`5094b57`**（12-19 01:10）・push 成（`2d85ccc..5094b57`）・冻结表十三取 **`60f17bbb`**（39/39）
依据＝主理人 12-19 裁（案甲照准）・改动单点＝`scripts/validate.gd`・尺＝`_tools/s51_die/die_row_cmp.py`（面 `01083f7e`／7,030 B／LF126）・腿＝`_tools/s51_die/SPR51D__reg_leg.sh`（面 `af6e5edf`／15,324 B／LF200）
禁项遵守＝⛔ 动三条节拍常数（`:3110`–`:3112`＝`_DIE_BEAT1 0.10`／`_DIE_BEAT2 0.30`／`_DIE_DEADLINE 0.90`・一字未动）・⛔ 改判定式五项（`validate.gd:3323`・一字未动）・⛔ 新增 print 行（只在既有该行追加两字段）・⛔ 动 resources／data／assets・⛔ 挂 `SMOKE_ACT_TRIG`・⛔ 裸跑・⛔ 叠跑・⛔ 覆写旧 log（d1／d2 两 TAG）・⛔ 自改判据凑绿・⛔ 自宣通过

## 〇・病灶与普查（动手前的只读证据）

- 现象＝`[SMOKE-DIE]` 有家长得慢、`末帧可见=N` 报红。因＝面板期 `get_tree().paused=true`（暂停源三家＝`upgrade_panel.gd:163`・`shrine_panel.gd:151`・`menu.gd:68`・autopilot 各 0.5 仿真秒后自拣）把 `AnimatedSprite2D`（`slug.gd:1324`）与尸身计时器 `safe_delay(0.35,…,false,…)`（`slug.gd:1342`・`game_state.gd:998-1004`・`process_always=false`）**一起冻住**，而旧口径 `t`＝墙钟×sc ⇒ **暂停期窗照烧** ⇒ `_DIE_DEADLINE` 在条带走完之前先到 ⇒ 末帧没机会被看见。
- 只读普查（`logs/` 正本・`帧数=8` 行 174 枚）＝被拉长（`采样时长>0.5s`）**19 枚**・2 枚红**全在这 19 枚内**・未拉长 155 枚**零红** ⇒ 拉长与红同源＝窗被暂停吃掉，非素材本身坏。

## 一・案甲改了什么（一处三点・`_die_one`）

| 落点（现读行号） | 改法 |
|---|---|
| `validate.gd:3116` | 新增 `const _DIE_GUARD_MAX := 1800`＝**有界兜底**・照 `:3120`–`:3128` 的 600 帧形制・⛔ 当窗用（窗仍只由 `_DIE_DEADLINE` 定・本数只防「面板永不自动选（`SMOKE_NO_AUTOPICK`）⇒ 永久暂停 ⇒ 无限等」）・量级自证＝正常腿一家 ≈63 非暂停拍（0.45 墙秒 × ~140 idle fps）＋每段暂停 ≈35 拍 ⇒ 1800 ≈ **12× 余量** |
| `validate.gd:3268`–`:3284` | 窗入账改「**墙钟 − 暂停累计**」＋暂停期**不入账不采样**：`pause_us`／`pause_n`／`pstart`／`guard` 四量・循环条件加 `and guard < _DIE_GUARD_MAX`（`:3272`）・`if get_tree().paused:` 段首记 `pstart` 并 `continue`（`:3276`–`:3280`）・出暂停时 `pause_us += now_us - pstart`（`:3281`–`:3283`）・`t = float(now_us - t0 - pause_us) / 1000000.0 * sc`（`:3284`） |
| `validate.gd:3303`–`:3306`＋`:3318`–`:3319` | 收尾段入账（退出时仍在暂停期・⛔ 漏记会让暂停累计小于真值）＋`why` 值域增「暂停超时」一枚（`:3306`）・**只在既有 print 语句（两行形制未变）尾部追加两字段** `暂停累计=%.3fs\|暂停段枚=%d`・中间 `:3307`–`:3317` 的 `has_die／n／fps／lp／src` 推导与 `:3323` 五项判定式**一字未动** |

diffstat＝`33 insertions / 6 deletions`・hunk 落点 `-3112,0 +3113,4`／`-3254 +3258`／`-3257 +3261,13`／`-3259 +3275,10`／`-3277,0 +3303,2`／`-3279 +3306`／`-3291,2 +3318,2`。

## 二・两腿实测（同 ENVBASE 族・⛔ `SMOKE_ACT_TRIG`・`RULER=9000`・seed 12345）

| 项 | d1 `7ff85f73`／106,359 B／LF873 | d2 `91f22a30`／104,266 B／LF840 |
|---|---|---|
| 引擎 rc／E1 指纹 | 0／`a67ff557` 不漂 | 0／`a67ff557` 不漂 |
| `problems` / `^[ERR]` / SCRIPT ERROR / ParseError / `ok=false` / `判=红` / ACT 行 | 0／0／0／0／0／0／**0** | 同左 |
| 九段 done | checked==declared 且 failed=0・不符枚 0 | 同左 |
| `[SMOKE-DIE] done` | `checked=19 declared=19 failed=0 ids=19` | **同** |
| id 行／`末帧可见=N` 枚 | 19／**0** | 19／**0** |
| **暂停累计>0 枚** | **0** | **1**（ogre `暂停累计=0.508s\|暂停段枚=1\|采样时长=0.382s\|末帧可见=Y\|当时格号=7\|采到帧序=[0..7]`） |
| 拉长行（`采样时长>0.5s`）枚 | 0 | 0 |
| `die_row_cmp.py` rc | **1**（硬门合・info level 未合＝暂停累计>0 枚=0） | **0** |
| `SD\|VERDICT` | **FAIL** | **PASS** |

🔴 **d1 的 FAIL 是本票的在册口径而非返工**＝主理人 12-19 裁：「暂停累计>0 ⇒ 19 家全 Y・时长回落 ≈0.35」「暂停累计=0 ⇒ **本案未在本腿受核** ⇒ 须专跑 r2 条件（同 env 族）补核」。d1 那趟 19 家无一撞面板（暂停累计全 0.000s）⇒ 案甲**没被跑到**，故腿自宣 FAIL 并如实贴 `SD|NOTE|` 补核口径；d2 撞中 ogre 一段 0.508s 且该家仍 `末帧可见=Y`、`采样时长` 回落 0.382s（带内 [0.3,0.45]）⇒ **案甲在 d2 真受核**・19/19 Y。
⇒ 案甲生效面＝窗不再被暂停烧掉；**回归面**＝19 家全 Y・无新增红・`ACT行枚=0`（开关关自证）・E1 不漂。

## 三・发版与归因

- 冻结表＝案甲后 `validate.gd` 在册行必红 ⇒ 由**主窗**十三取刷表（`60f17bbb`／39 枚／`md5sum -c` 39 OK・⛔ 本窗动表），随 commit `5094b57` 入库；该 commit 含三文件＝`scripts/validate.gd`＋`production/sprint-21/SPR21-FROZEN.md5`＋S51 beholder 替换实施单（后者＝T021 的票面入库）。
- 归因四条（主窗照收）＝① 拉长与红同源（窗被暂停吃）② 素材无辜（普查 155 枚未拉长零红）③ ⛔ 动节拍常数与判定式（只改入账）④ 兜底不当窗（`_DIE_GUARD_MAX` 只防无限等）。
- 出口既存噪 `ERROR: 2 resources still in use at exit`＝d1／d2 各 1 枚・E1 基准腿 1 枚 ⇒ ⛔ 归因于案甲・只报不当门。
- 交件面（⛔ 入库・`_tools/` 在 `.gitignore:6`）＝`_tools/s51_die/SPR51D__reg_leg.sh`・`die_row_cmp.py`・`logs/SPR51D__regd{1,2}.log`＋两驱动・闸件与快照。

## 四・与本票（T021）的接缝

`die_row_cmp.py` 已判收件 ⇒ T021 回归腿 **⛔ 动它・只调**，且其 info level 的「暂停累计>0 枚>0」＝**本案甲的受核判据**，不为 beholder 换代而重开（换代腿只取硬门＋静态不等枚・rc 照报）；beholder 换代另立新尺 `_tools/s51_beholder/beh_row_cmp.py`（结构事实多重集・23 枚／缺键 0／不等项 0）。另见 `SPR51_交付_beholder三件替换进仓_编程侧_v1.md` §五 ⚒④。
