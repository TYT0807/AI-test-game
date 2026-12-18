# SPR50・作者直轮令・slime 三动作进仓（combo／attack／skill）・编程侧交付 v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-18・腿时刻＝拼件 22:55:58 → 尺与冻结表 23:02:32
依据＝实施单 `production/sprint-50/SPR50_实施单_slime三动作进仓_编程侧_v1.md`（现读面 **`b98e4934`**／2,117 B）・先例＝minotaur 三动作件 `_tools/s50_min/`（T005 已判收 PASS・commit `ab7cfcd`）
额度⑲＝起窗 1 趟／返工 2・实花＝起窗 **1** 趟・返工 0・⛔ 另计额度冒
禁项遵守＝⛔ 动其它家任何件・⛔ 重编码／改像素（逐字节取 cells）・⛔ 动 `scripts/`（接线已通用＝§〇）・⛔ 刷冻结表・⛔ commit・⛔ push・⛔ 动 index・⛔ 裸跑（两腿先 `guard_instance.sh` rc=0）・⛔ 叠跑・⛔ 覆写旧 log・⛔ 自改断言・⛔ 活窗

## 〇・接线现读（实施单 §一 末句「assets.gd 三动作槽已通用，slime 家自动接上」的核）

- `scripts/assets.gd:104`–`:108` `MONSTER_NAMES` 含 **`slime`**・`:187`–`:191` `_monster_attach(name, suffix)`＝`MONSTER_TEX_DIR + name + "_" + suffix + ".png"`（`ResourceLoader.exists` 即取）・`:283`–`:290` `for act in ["attack","combo","skill"]` **通用槽**（无件＝不注册・形制不合＝`push_warning` 不注册）・`:122` `MONSTER_ACTION_FPS := {"attack":12.0,"combo":16.0,"skill":16.0}` 单一出处・`loop=false`。
- 生效面实测（本腿 P4）＝`png=93 … attack=3 combo=3 skill=3`・`ids=37` 与 `orphans=0` 皆不动 ⇒ **新三枚被名册认得且已接进注册表**。
- ⇒ **素材面即生效面・零代码改动**（本窗 `scripts/` porcelain=0・`validate.gd` 仍 `dc8c33a3`・`assets.gd` 仍 `ccd34a3a`）・播放入口（slug.gd 触发面）＝另票（§H510 在册），故运行期行为不变＝回归面只有计数位移。

## 一・逐格对表（24/24・⛔ 集合命中充数）

件＝`_tools/s50_slm/SPR50S__build.py`（面 `fdac4192`／6,943 B／LF140）・逐格 md5 表**从实施单 §一 现读解析**（位置键 `cell_q1..q8`・⛔ 抄进代码写死）・源＝`_tools/spr42_gemini_inbox/ailine/s50_slime_<case>/cells/slime_<act>_q<N>_64.png`（另加一道**属家闸**＝表内目标名须以 `slime_` 起手・⛔ 动别家件）：

- 对表＝**24 格＝24/24 符・不合=0**（三项全核＝md5-8 ＋ 64×64 ＋ RGBA）・`S5|ALLDONE`
- 逐格 sha256-8／字节全列在 stdout（`S5|对|…`・raw `SPR50S__build.txt`＝`3a3da782`／3,067 B／LF36）・举六枚实测：`combo q1・c48708fe・1,971B・sha256-8=a689b8d6・64x64・RGBA ✓`・`combo q8・2035083e・1,933B・sha256-8=4fac1729 ✓`・`attack q1・2f872d4c・1,590B・sha256-8=d8a91289 ✓`・`attack q8・fc0e412e・1,912B・sha256-8=ac8c787f ✓`・`skill q1・a2ae61f6・1,500B・sha256-8=9278f983 ✓`・`skill q8・3dc50e92・1,580B・sha256-8=fec945a6 ✓`。
- 🔴 **import 后只读复验**（⛔ 写盘）＝`_tools/s50_slm/SPR50S__verify.py`（面 `5e3f24bb`／3,375 B）・raw `SPR50S__verify.txt`（`b86239de`／839 B／LF9）・`S5V|SUM|🔴枚=0（须0）`・三枚条带面号与 build 报数逐字同・三枚边车面号与 import 腿报数逐字同・`格对表＋回切全核＝8/8 ×3`＝**导入流程未改像素**・计数面 93/93/3/195 全合。

## 二・拼件与回切（512×64 RGBA・像素级自证）

| 目标 | md5-8 | 字节 | 形制 | 边车 md5-8 |
|---|---|---|---|---|
| `resources/texture/monsters/slime_combo.png` | **`e70d15ab`** | 14,157 | 512×64 RGBA | `644c8325` |
| `resources/texture/monsters/slime_attack.png` | **`7ec2fce8`** | 14,604 | 512×64 RGBA | `fed42b52` |
| `resources/texture/monsters/slime_skill.png` | **`5e5507ca`** | 12,131 | 512×64 RGBA | `00fd0820` |

- 拼法＝q1→q8 行主序 hstack（照 ogre／minotaur 先例）・⛔ 覆写（起腿前三枚目标与其边车**皆不在盘**＝`S5I|NOTE|…边车不在盘＝待本腿生成` ×3）。
- 🔴 回切自证＝拼件逐格裁回（`crop(k*64..)`）与源格 `convert('RGBA').tobytes()` **raw 字节全等＝24/24・不合=0**（⛔ 拿重编码 md5 当判据＝PNG chunk 差异会假红）。
- `--import` rc=0・3 枚边车在盘・`source_file="res://resources/texture/monsters/slime_<act>.png"`・`path="res://.godot/imported/…ctex"`・`process/size_limit=0`・`detect_3d/compress_to=1`（照在册导入参）。

## 三・盘上位移（四口独立尺坐实 ⛔ 未动既有件）

| 尺 | 前 | 后 | 判 |
|---|---|---|---|
| `resources/texture/monsters/` png | 90 | **93**（+3） | ✓ 实施单期望 |
| 同目录 `.png.import` 边车 | 90 | **93**（+3） | ✓ |
| `resources/` 整面 png | 192 | **195**（+3） | ✓ |
| `*_remains.png` | 3 | **3** | ✓ 不动 |
| `git status --porcelain resources/` | 0（T005 六件已随 `ab7cfcd` 入仓） | **恰 6 枚 `??`**（三 png＋三边车）・`M`=0・`git diff --quiet resources` rc=0・`git ls-files -m resources`=0 | ✓ |
| mtime ≥ 22:54:00（＝HEAD `ab7cfcd` 之后）・resources 树 | — | **6 枚**＝正是三动作六件・非本票件 **0**（raw `SPR50S__mtime2.txt`・`a2b0cd9f`） | ✓ 第二把尺 |
| 快照名册对（pre 183 → post 186） | — | 新增 3（三枚边车）・**消失 0**・**既有面漂 0**（含三枚新 png 未被 import 改写） | ✓ 第三把尺 |
| `scripts/` porcelain | 0 | **0** | ✓ ⛔ 动码 |

- 全仓另有一枚新于 22:54:00 者＝`production/sprint-50/SPR50_实施单_beholder_faerie三动作进仓_编程侧_v1.md`（主窗 22:55 落盘・非本窗件）。
- 腿件＝`_tools/s50_slm/SPR50S__imp_leg.sh`（面 `0f2f02fe`／6,442 B／LF88）・import raw log `SPR50S__import.log`＝**`a712b301`／25,459 B／LF319**・driver `SPR50S__imp.driver.txt`・快照 `SPR50S__pre.txt`（`252709df`／183）・`SPR50S__imp_post.txt`（`6ec48b64`／186）。

## 四・回归实测（三腿）

1. **标准 ENVBASE 回归（开关关）**＝`_tools/s50_slm/SPR50S__reg_leg.sh`（面 `5daa973d`／8,597 B・fork 自 T005 已判件的 `SPR50M__reg_leg.sh`・唯一改点＝resources 白名单六枚换成 **slime** 家＝只加名不减判据）・raw `SPR50S__regpost.log`＝**`bab5c79d`／117,850 B／LF1095**・`RG|VERDICT|PASS`：

| 口 | 实测 |
|---|---|
| 面号闸 | 七件码面逐字合（game_main `bd14b0ca`／weapons `7e29ae46`／boss `cac2c26b`／validate `dc8c33a3`／assets `ccd34a3a`／data `ac37e52d`／menu `e2cf2958`）・漂=0 |
| E1 指纹 | `a67ff557`・漂=**0**・与紧基准 `SPR50W3__ctrl.log` 指纹行**不等枚=0**（逐字） |
| validate | `[SMOKE] validate problems=0`（枚=1） |
| 错误面 | `^[ERR]`=0・含 `[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・`ok=false`=0・`红=非零枚`=0・`seed钉住`=2 |
| 九段 | 段枚=9・不符枚=**0**（CELL 8／ATTACH 11／S43-BELL 7／HERO-ATLAS 5／START-BUFFER 15／DIE 19／GSHADOW 19／S43-AUDIO 9／RESIDUE 18） |
| 白名单位移 | `[SMOKE-ATTACH] done checked=11 declared=11 failed=0 png=93 ids=37`・P4：`png 90→93`・`attack 2→3`・`combo 2→3`・`skill 2→3`・**`base/walk/idle/die/hurt/remains/orphans/ids 逐字不动**（`orphans=0`＝新件被名册认得） |
| 其它探针 | `[SMOKE-CELL] 家=slime|件=slime_walk.png|…cell=64|cells=8|代=64` 族行全绿・`[SMOKE-DIE] 19/19`・`[SMOKE-GSHADOW] 19/19`・`[SMOKE-RESIDUE] done 18/18 failed=0 灰版枚数=18 家数=18` ⇒ **无探针因新 3 png 变红**（实施单 §二 停报条款未触发） |
| 卫生 | 真档内新于起程文件枚=0・沙箱 `appdata_imp`／`appdata_reg`／`appdata_tier2`・`[SMOKE-BREAK]`=0・`拍=落空`=0 |

2. **T004 留痕层臂在新素材面复验**＝`_tools/s50_slm/SPR50S__tier_leg.sh`（面 `94071338`／8,679 B・同一改点）・raw `SPR50ST__post.log`＝**`a6d3e1b3`／118,259 B／LF929**・`SP50T|VERDICT|PASS`・`TIERdone枚=1`・`[SMOKE-RESIDUE-TIER] done checked=72 declared=72 failed=0・家集=18・档R=3・档B=15・不入痕=11・双档数=0・形制不符=0・像素不符=0・等值false行=0`・**GATE 行 `=true` 枚=18／`=false` 枚=0**・`GATE|T7 png总增量==0=true|本趟增量=0（基准 **195**・现读 195）`・`GATE|T7 灰版命名件==0=true`・`GATE|T1 档R==盘上 _remains.png 枚=true|R=3 盘上=3`・段枚=11（>=9）・不符枚=0・`[SMOKE-RESIDUE-GREY2] done 9/9 failed=0 分母枚=3` ⇒ 三动作件不污染档位定义面。

3. **冻结表现读（只读）**＝`md5sum -c production/sprint-21/SPR21-FROZEN.md5`＝**rc=0・39/39 OK・FAILED=0**（表面 `bf2feca8`・表内 png 条目=0 ⇒ 素材面号不在本表）・`_tools/s50_slm/logs/SPR50S__md5check.txt`（`9eda7444`）。

## 五・噪声逐条归因（⛔ 未解释项）

- `--import` 日志内 `ERROR/FAILED`=**18 枚**＝`6× "Format not supported for WAVE file (not PCM)"` ＋ `6× 'Condition "f.is_null()" is true. Continuing.'` ＋ `6× "Can't save empty resource to path 'res://.godot/imported/bgm_{overworld,outlaw,finale}.wav-….sample'"`＝**全 BGM 导入族**・`bgm` 出现 12 次・**slime／minotaur 入 ERROR 枚=0**・涉 png 枚=0・日志内 6 条 `slime` 行皆 `[ 39–42% ] reimport`／`_update_scan_actions` **进度行**。🔴 两把旧尺对上＝ogre 先例 `_tools/spr50_first3/logs/SPR50F3__import.log`（`925216c3`／45,709 B）同 **18 枚・6/6/6**・minotaur 腿 `af4fe703` 亦 18 枚 ⇒ 本腿零新增族（行数 319 vs 569＝差在本仓已增量 import・待扫面短）。
- `^ERROR` 枚＝regpost 腿 0・tierpost 腿 1（`ERROR: 5 resources still in use at exit`）＝引擎退出期计数族（reg4 2／offreg5 1／T005 腿 0–1・本处同形），与素材无关。
- `WARNING` 24 枚（regpost）＝**单一族** `[S47-XICON-FALLBACK] key=… 落回旧图集（generated/icon_*.png 缺失）`＝clock 8／face 4／boots 3／diamond 2／book 2／ears 2／dot 1／cards 1／bomb 1・`ObjectDB instances leaked` 枚=0・§H516 已归因族。T005 腿同族 12 枚（键集是本腿子集＋dot 3→1）＝随自动驾驶走到哪一屏抖。
- 行数 **1095 vs T005 942（+153）＝逐族剖面闭合**：`_其它/引擎行` +96・`[SMOKE]` +27（升级 +6／共鸣 +6／开门 +5／房间态 +13）・`[SMOKE-DOOR]` +13・`WARNING` +12・`[SMOKE-E]` +10（遭遇怪 hp/pos 行）・`[SMOKE-NAV]` +5・`[SMOKE-RESIDUE]` +2（goblin／skeleton 逐次留痕行）− `[SMOKE-STALL]` 10 − `[SMOKE-CALAMITY]` 1 − `[SMOKE-P]` 1 ＝ +153；而**素材面探针逐字等数**（CELL 157／ATTACH 49／RESIDUE-GRAY 18／SHARE 18／RNG 38／NOGHOST 38／NOGHOST-X 38／SCALE-FAM 18／DIE 20／GSHADOW 20／START-BUFFER 17／META 3／CODEX-BOON 11 差皆 0）⇒ 位移全在路线深度，尺本身未动（E1 三行不等枚=0 同证）。

## 六・自曝（本窗自己的工序瑕疵）

1. `SPR50S__imp_leg.sh` 首稿里快照比对的 python `dd` 字典推导被我写歪（对已 `rsplit` 过的串再剥一次＝必 `IndexError`）。落盘后、**起腿前**自审发现，改回与 `pd` 同式，并用 `pre` 自对（183/183・新增 0・消失 0・面漂 0）验尺后才起腿＝坏尺未上过场。
2. 第四把尺（mtime）首取阈值用了 import 起腿时刻 22:56:51，只圈到 3 枚边车（三枚 png 系 22:55:58 build 步落盘）＝尺口开早。改以 HEAD `ab7cfcd`（22:54:00）为阈值重开＝恰 6 枚・非本票件 0（`SPR50S__mtime2.txt`）。旧尺件 `SPR50S__mtime.txt`（3 枚）**并存 ⛔ 删**・此条即其归因。
3. 本窗 ⛔ 动 git・⛔ 动 `scripts/`・⛔ 刷冻结表（`bf2feca8` 原样）・⛔ 覆写任何旧 log（拼件／import／verify／regpost／tierpost／md5check／mtime 各件面号互异且皆首笔）。

## 七・卫生与候裁

- 交件面＝素材 6 枚（3 png＋3 边车）・腿件 5 枚全在 `_tools/s50_slm/`（gitignore 内）・raw log 6 份＋快照 3 份・⛔ 覆写旧件。
- 🔴 **候您 add**＝6 枚 untracked 资源件（⛔ 本窗动 git）・⛔ 刷冻结表（表内无 png 条目，若要刷素材面号请点单）・⛔ commit／push。
- ⛔ 本窗自宣通过・判收权在主理人（新规②）。
- 下一件＝**T018 beholder＋faerie 三动作进仓（6 枚条带）**（实施单 `982b01f8`）・已接令、本窗即起（png 93→99）。

## 八・复现

```bash
cd /d/Create/Game/test-1
python _tools/s50_slm/SPR50S__build.py                          # 对表 24/24・拼 3 枚・回切 24/24
bash _tools/s50_slm/SPR50S__imp_leg.sh                          # guard＋--import＋四口尺
python _tools/s50_slm/SPR50S__verify.py                         # import 后只读复验（🔴枚须 0）
TAG=post bash _tools/s50_slm/SPR50S__reg_leg.sh                 # 标准 ENVBASE 回归（png=93）
TAG=post RULER=3200 VFACE=dc8c33a3 bash _tools/s50_slm/SPR50S__tier_leg.sh   # T004 臂复验
md5sum -c production/sprint-21/SPR21-FROZEN.md5 | tail -3       # 39/39 OK
```
