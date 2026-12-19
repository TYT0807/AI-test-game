# SPR53 简报・T029 XICON 九枚进仓（编程侧 v1）

- 令＝主窗电（T029 起工令＋三裁甲／乙／丙・12-19）・票面＝`SPR53_实施单_XICON九枚进仓_编程侧_v1.md`（`e17b0415`）・执行窗 session ID=`d132347b-8276-5eb9-a379-7e9edf5ddb80`・⛔ 本简报自宣通过（判收权在主窗）。
- 三裁落地：**（甲）** 只改 `scripts/assets.gd` GEN_NAMES 九名＋一行出处注・（**乙**）引擎＝回归 1 趟（起窗额度）＋ import 1 趟（另记）・（**丙**）一段式（改码→落九枚→import→回归腿一趟做下去・未停中间红态交件）。

## 一・改码（唯一码改点）

- `scripts/assets.gd` 面 `ccd34a3a`（41,525B／LF849）→ **`46c0f1c2`（41,821B／LF852）**・`git diff --numstat`＝**+3／−0**（一行出处注＋两行九名）・CR0／tab 缩进照旧。
- GEN_NAMES 枚 **77→86**・`icon_*` 名枚 **22→31**・**重复名枚=0**・九名缺登=无（`verify_import.sh` §四）。
- ⛔ 动 `upgrades.gd`／`validate.gd`／`game_main.gd`／`data.gd`——四面收口现读逐字节未漂：game_main `5bb7cc96`・validate `6665141c`・data `ac37e52d`・upgrades `6360f916`・project.godot `eed0440a`。

## 二・落件＋import（引擎趟①・另记）

- 九枚逐字节复制（python `shutil.copyfile`・⛔ 重编码／⛔ 改像素）：md5-8 与票面 §一 表**九枚全等**（clock `d49fc9be`／face `cd77b1df`／dot `f5fc9195`／boots `668f0fe5`／ears `e168540f`／diamond `7957ab64`／cards `5c523350`／bomb `6027c316`／book `8d3d2eac`）・皆 **16×16**・与源件 `cmp` 全等。
- `--import` **rc=0**（21s・沙箱 APPDATA／LOCALAPPDATA・guard `ddf6b51d`・起程前 tasklist 318 行内 godot 匹配 0）→ 九枚 `.import` 边车形制与既有 83 枚同：`importer="texture"`／`compress/mode=0`／`mipmaps/generate=false`／`vram_texture": false`・边车 40 行。
- generated png **83→92**・icon png **22→31**・`.import` 边车 **83→92**・monsters png **99 不动**・全仓 png（⛔ `.git`／`.godot`）**11,868→11,877**・git 在册 png 406 未动（新增 18 枚皆为 untracked）。
- **既有件对账**＝`pre_snapshot.json`（`0a414770`・402 条目＝generated 166＋monsters 198＋texture 22＋bg 16）逐字节：**改动 0・消失 0・新增恰 18・表外新增 无・缺件 无**・`resources/audio/` porcelain **恰 0**（import 一并扫音频而未改面）。

## 三・标准 ENVBASE 回归 1 腿（引擎趟②＝起窗额度）

`_tools/s53_xicon/leg_xicon.sh`（`4c98b157`／23,691B／LF327／CR0／反引号 0）・TAG=`xr1`・RULER 9000・seed 12345・标准 ENVBASE 族（⛔ SMOKE_ACT_TRIG／ARENA／BREAK_USE／MAGMA／CAL_BREAK）・guard `3595237a`・**红项 FAIL=0**。

- **主问皆绿**：`[S47-XICON-FALLBACK]` 行枚 **22→恰 0**・`^WARNING` **22→恰 0**（本腿全日志零 WARNING）・资产登记闸 INFO 逐字＝`盘上 92 ＝ ①GEN_NAMES 86 ＋ ②字面加载点 2 ＋ ③豁免 4 ＋ 真漏网 0 ・恒等=OK・源码 91 份・表内但盘上无 0`（六字段逐钉＝仅「盘上／①」两枚按裁定动，余四枚不动）。
- 在册全绿六枚：E1＝**`a67ff557` 漂=0**・`problems=0`（行枚恰 1・逐字 `[SMOKE] validate problems=0`）・`^[ERR]`=0 且含 `[ERR]`=0・`ok=false`=0・九段（段枚=9・`checked==declared` 不符枚=0・failed=0）・ATTACH **`done checked=11 declared=11 failed=0 png=99 ids=37`**・DIE `checked=19 declared=19 failed=0 ids=19`。
- 编译族另九枚皆 0：`SCRIPT ERROR`／`Parse Error`／`Compile Error`／`Identifier not found`／`UNEXECUTED`／判=红／红=非零／ACT 行／红条非零・`^ERROR`=0（基准腿在册 1 枚「resources still in use at exit」本腿未现）・seed 钉住=2・`素材加载失败` 枚=0（＝86 名全装载成功）。
- 零污染五枚全 0（沿 S52 自加闸）：`[SMOKE-BREAK-USE]`／`[SMOKE-BREAK] 拍=`／`[SMOKE] break-haz tick`／`[SMOKE] magma tick`／`[SMOKE-CAL-BREAK]`。
- 两把多重集对照 rc 皆 0（尺 `eec404dd`・族＝FP＋ATT・⛔ 整件逐行）：主对照＝同面 `5bb7cc96` 的 S52 末健康回归腿 `ba761676`（FP 3=3／ATT 49=49／E1 两腿等／硬门不等 0）・次对照＝T026 判收腿 `319b5d00`（同判据全合）→ 产出 `acb24f2b`／`86876063`。

## 四・本窗自纠两枚（如实报・⛔ 瞒）

1. **import 趟 x1 腿 `XT9I|VERDICT 红项FAIL=1`＝本窗闸自身口径错・非生产红**：该闸断「九名 `.godot/imported` 产出枚合计须 9」，实测 36。正解已由 `verify_import.sh`（`562e0df8`／138 行・**⛔ 未起引擎・⛔ 未花第二趟**・§一 rc=0）钉死：缓存名＝`md5(res:// 全路径)`，九名**正主 ctex 各 1 枚在盘且与边车 `path=` 逐字一致**；多出的 27 枚＝每名 1 枚 `.md5` 伴随件（9）＋`_tools/spr53_scene/xicon_scratch/` 源件同被编辑器扫入的 ctex＋md5（18・该目录在 `res://` 内・`.godot` 在 `.gitignore:2` ⇒ ⛔ 影响 git 面）。
2. **同腿 ERRDUMP 用 `head -12` 把 18 枚 `^ERROR` 截成 12 枚**（触 ⛔ 未解释项）⇒ §二 已补全表并与在册历史 import 腿 `SPR51BH__import2`（`2b5b0f2c`）做**签名＋计数对照**：6×`Format not supported for WAVE (not PCM)`＋6×`Condition "f.is_null()"`＋6×`Can't save empty resource .../bgm_{outlaw,finale,overworld}.wav-*.sample`＝**新增签名 0・计数差 0**＝bgm 非 PCM 的在册旧账・与本票无关。
- 另：x1 起程首次尝试在**预检即 ABORT（exit 3・未起引擎・未落件）**＝本窗把入参 `pre_snapshot.json` 误列进「ABORT-if-exists 产出闸」；修闸后同 TAG 重跑（该次 logs 目录为空，⛔ 覆写成立）。

## 五・口径差披露（⛔ 凑绿・逐条已写进脚本头注）

- 冻结表断言由母本形「FAILED 恰 0／OK 39」改「**FAILED 恰 1＝`scripts/assets.gd`／OK 恰 38**」（甲）授权改点必使那枚漂・表面 `ae378b48` **未刷**；scripts porcelain 恰 1・resources porcelain 恰 18 逐名对账（丙）。
- HEAD 只现读不断言（本腿现读 `0f9382c`・import 趟现读 `297635b`＝别窗文书 commit 漂号而面不动・S52 在册先例）；权威尺＝八面号。
- **跨腿总行数抖 −255（h52 1052 → xr1 797）分解**：`^WARNING` −22＝本票预期（XICON 归零）・`[SMOKE]` −36／`[SMOKE-DOOR]` −16／`[SMOKE-E]` −14／`[SMOKE-STALL]` +10／余族±1。旁证＝在册两把已判收腿同面同 env 亦差 167 行（h52 1052 ↔ regr26 885），且本腿 `[SMOKE]` 枚数 95 **与 regr26 的 95 全等**而 h52／fullr1 为 131／133＝该族在两条已收腿之间本就双峰・非本票引入；FP／ATT 两族多重集与 E1 皆全等（在册权威口径）。⚠ 若主窗认为 `[SMOKE]`／`[SMOKE-DOOR]` 计数须入硬闸，须另票（本窗不自加口径）。

## 六・额度⑲ 与禁项自证

- 引擎趟数＝**2**（回归 1 腿＝起窗额度・import 1 趟＝（乙）另记・⛔ 叠跑＝两趟串行且各自 guard rc=0／tasklist godot 匹配 0・logs 现读 `SPR53XR__*.log` 枚=1／`SPR53XI__import*.log` 枚=1）・**返工 0/2（未动）**・离线件（`verify_import.sh`＋负对照 SELFTEST）⛔ 计额度。
- 负对照（⛔ 起引擎）＝拿改前在册腿 `ba761676` 喂本腿判据面 ⇒ **FAIL=2・红项恰 2 枚**（XICON=22 须 0・登记闸 83/77 须 92/86）＝两把新闸非空心；产出 `33dfe157`／LF113・cmp `cfa33210`／`0197fc0a`。
- 真档（`%APPDATA%/Godot/app_userdata/test_1`）新于起程 **0 枚**・沙箱条目 2。
- ⛔ commit／push／动 index（本窗全程未动）・⛔ 刷冻结表・⛔ 动既有 icon 22 枚／其它 generated 件／monsters png／`upgrades.gd` 及其它任何码・⛔ 重编码／改像素・⛔ 自改判据凑绿・⛔ 未解释项（§四 §五 已逐条归因）。

## 七・交件面号

腿件 `run_import.sh 84ffdc7b`／`verify_import.sh 562e0df8`／`leg_xicon.sh 4c98b157`／快照 `0a414770`・import log `b6cd051a`／30,025B／LF380・import driver `b96bc5ea`／LF95・复核 driver `3adea701`／LF42・**回归 raw log `f69fb189`／101,973B／LF797**・回归 driver `04a9ba1c`／LF92・guard `ddf6b51d`／`3595237a`・cmp1 `acb24f2b`／cmp2 `86876063`・负对照 driver `33dfe157`。

## 八・结论候判收

- 现面（assets.gd `46c0f1c2`＋九枚件与边车）下：**XICON 缺口已闭合（22→0）・标准 ENVBASE 回归全绿・FAIL=0・新增红 0 枚・既有面逐字节不动**。
- 候主窗：独验 → 判收 → **十六取（`scripts/assets.gd` 新面）＋冻结表刷表＋commit＋push**（本窗 ⛔ 动）。
- ⚠ 排队项（主窗已许自定串行）：S53・C3 余量② **minotaur 臂**（须动 `validate.gd`・与本腿的 `6665141c` 面断言互斥 ⇒ 必待本票十六取后起手）。
