# SPR51・T021・beholder 三件替换进仓（idle／die／walk）・编程侧交付 v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-19・腿时刻＝拼件 01:18:21 → import 首趟 01:22:23／**第二趟（权威）01:29:02–01:29:27** → 回归 1 腿 12:55:02–12:56:18
依据＝实施单 `production/sprint-51/SPR51_实施单_beholder三件替换进仓_编程侧_v1.md`（盘上现读面 **`7b6ba525`**／2,389 B／LF30・由 `SPR51BH__build.py` ① 段自证）・先例＝`_tools/s50_bf/`（T018 新增票・已判收 PASS・⛔ 动它）・HEAD 起点＝**`5094b57`**（S51-1 案甲判收后）
额度⑲＝起窗 1 趟／返工 2・实花＝起窗 **1**・返工 **1**（import 腿 `TAG=2`・修首趟三处工序瑕疵・首趟件留盘 ⛔ 回改）・余 1・⛔ 另计额度冒
禁项遵守＝⛔ 动 `beholder_hurt.png`（落盘后仍 `9622f219`）・⛔ 动其它家任何件（SNAP 其它家面漂=0）・⛔ 重编码（idle／die `shutil.copyfile` 逐字节）・⛔ 动 `scripts/`（porcelain=0）・⛔ 用换板 run `dcd37a99`（出处闸硬拒）・⛔ 刷冻结表・⛔ commit・⛔ push・⛔ 动 index・⛔ 裸跑（三腿皆 `guard_instance.sh` rc=0 ＋ 沙箱 APPDATA）・⛔ 叠跑・⛔ 覆写旧 log（import 两趟＝两 TAG）・⛔ 自改断言・⛔ 自宣通过（判收权在主窗）

## 〇・交件面与状态（先说结论口径）

- **盘上改动＝恰 3 枚 `M`**＝`resources/texture/monsters/beholder_{idle,die,walk}.png`（`git status --porcelain`・`git ls-files -m`=3・`scripts/`=0・非本票 resources 改动=0）。
- 🔴 **本票 ⛔ 需刷冻结表**（更正在册预期）＝`production/sprint-21/SPR21-FROZEN.md5` 现读面 `60f17bbb`／39 行／**全册 `scripts/`**・`resources/` 命中 **0**・`.png` 命中 **0**・`beholder` 命中 **0**・`md5sum -c`＝**39 OK／0 FAILED**（两腿各现读一次・皆 0）。⇒ 主窗只需 commit 三枚 png。此条与 §二「变面白名单」不冲突＝白名单只列会变的面，未说冻结表必红。
- **本票只证 import 面＋回归面・⛔ 自宣通过**＝判收在主窗。

## 一・源件核面与出处闸（⛔ 抄电文数・面值一律盘上现读）

件＝`_tools/s51_beholder/SPR51BH__build.py`（面 `07732d8d`／12,701 B／LF232）・raw `_tools/s51_beholder/build_stdout.txt`（面 `b516651f`／4,069 B）：

| 目标 | 旧面（现面闸） | 新面 | 源件盘上现读 | 取法 |
|---|---|---|---|---|
| `beholder_idle.png` | `f02ce3d4` | **`47345bd1`** | `_tools/spr49_art/ai_relift/out_f8d_beholder_idle/_strip_beholder_idle_relift8.png`・41,268 B・sha256-8 `c9eee761` | **逐字节复制**（⛔ 重编码） |
| `beholder_die.png` | `f7cac897` | **`ee230f94`** | `_tools/spr49_art/ai_relift/out_d8f_beholder_die/_strip_beholder_die_relift8.png`・30,680 B・sha256-8 `9da6987e` | **逐字节复制** |
| `beholder_walk.png` | `b669b706` | **`7615d182`**（实施单＝「新」） | 8 格 cells・见 §二 | 行主序 hstack → 512×64 |

- 替换票专用＝**现面闸**（⛔ 沿用 SPR50BF 的「⛔ 覆写已在盘目标」闸）＝三枚落盘前现读须逐字等于实施单现面列，不合即 ABORT＝「要么已换过、要么状态不明・⛔ 未知态即工」。实测三枚＝`f02ce3d4`／`f7cac897`／`b669b706` ✓。
- 源件形制闸＝两枚皆 `512x64 RGBA`・且源件 md5-8 逐字等于实施单新面列（idle `47345bd1`／die `ee230f94`）✓。
- 🔴 mtime 轨独立自证（与面号轨互不替代）＝三枚新件 **同批 01:18:21**（`idle .806`／`die .814`／`walk .824`）落盘・`beholder_hurt.png` 仍 **12-17 21:16:04／10,197 B／`9622f219`**＝本窗全程未写它（两轨皆现读）。
- 🔴 出处闸＝walk 出自 **run8-v3 乙案重切**，非换板 run：`summary_s51_run8v3.json` 面 **`28518f89`**（≠ `dcd37a99` ✓）・`verdict=PASS`・`family=beholder`・`anim=run`・`cells=8`・**D10 min=0.784**（阈值 0.61）・`reds=[]`。

## 二・逐格对表与回切（walk 8 格・像素级自证）

- 逐格基准＝实施单 bullet 行现读解析（位置键 q1→q8・⛔ 抄进代码写死）＝`dd31537b 3c932821 535a7efc d8e4eb27 008829c7 187aa053 9424708d 28f07845`。
- 源格＝`_tools/spr42_gemini_inbox/ailine/s51_run8v2_recheck/cells_r3v3_a/beholder_run_q<N>_64.png`・对表＝**8/8 符・不合=0**（三项全核＝md5-8 ＋ 64×64 ＋ RGBA）。
- 拼件＝`_tools/s51_beholder/stage/beholder_walk.png`・47,198 B・md5-8 **`7615d182`**・sha256-8 `57c5b091`・`512x64 RGBA`（拼完先落 stage、⛔ 未落 resources）。
- 🔴 回切自证＝拼件逐格裁回（`crop(k*64..)`）与源格 `convert('RGBA').tobytes()` **raw 字节全等＝8/8・不合=0**（⛔ 拿重编码 md5 当判据＝PNG chunk 差异会假红）。
- 落盘＝三枚皆 `shutil.copyfile` 逐字节・落盘后现读＝`47345bd1`／`ee230f94`／`7615d182`（与源逐字同）・计数面 **99 png／99 边车／3 remains／201 全仓 png** 全合・`BH|ALLDONE`。
- ㊓ 备旧＝`_tools/s51_beholder/bak_pre/`・build 时 6 枚（三 png `f02ce3d4`/`f7cac897`/`b669b706` ＋ 三边车 `80e5e795`/`1bc41060`/`05cf1ee7`）。⚠ 边车备份后被 `--import` 就地改写＝见 §五 ⚒②・已修复并另存 `.godotrewritten`。

## 三・import 腿（两趟・第二趟＝权威）

件＝`_tools/s51_beholder/SPR51BH__imp_leg.sh`（面 `c924aadf`／15,747 B／LF190）・第二趟驱动 `logs/SPR51BH__imp2.driver.txt`（面 `bf8f99bc`／6,635 B／LF69）・raw 引擎日志 `logs/SPR51BH__import2.log`（面 **`2b5b0f2c`**／12,873 B／LF151）。fork 自 `SPR50BF__imp_leg.sh`・五处改点＝① BANDS 换三枚新面 ② 🔴 SNAP 由**新增票口径**（新增 6／面漂 0）改**替换票口径**（新增 0・消失 0・png 面漂 0・边车面漂 ⊆ 三枚・其它家 0）③ MTIME 阈值改 HEAD `5094b57` 的 01:10:00（⛔ 用起腿时刻） ④ GIT 闸改「恰 3 枚 M ＋ 边车至多 3」 ⑤ 落点 `_tools/s51_beholder/` ＋ 新增 `.godot/imported/` 现读。

| 项 | 实测 | 须 | 判 |
|---|---|---|---|
| `--import` rc | 0 | 0 | ✓ |
| SNAP pre→post | 198 → 198・新增 **0**・消失 **0**・面漂总 **0** | 新增0／消失0／png漂0／其它家漂0 | ✓（`SNAP rc=0`） |
| 三枚边车 | `80e5e795`／`1bc41060`／`05cf1ee7` → **不变**（0→3 允许区间内取 0） | uid 若变照报 | ✓・uid 稳定＝`dwf46ytxnqrxk`／`nayw0xwqw64f`／`co40gg0jv3oij` |
| MTIME（新于 01:10:00） | resources 树内 **6 枚**＝三 png ＋ 三边车・**非本票件=0**・三 png 皆在册=3 | 非本票=0 | ✓ |
| 真档 APPDATA | 新于起程 **0 枚**・沙箱条目 1 | 0 | ✓ |
| import 日志内 ERROR/FAILED | 18 枚・**涉 beholder 且入 ERROR/FAILED=0** | 0 | ✓・18 枚逐条归因见 §四 |

- 🔴 「import 真吃到新件」的第二把尺（⛔ 只凭 rc=0）＝`.godot/imported/` 内**边车 `path=` 所指的**三枚 ctex 的 `.md5` 档载 `source_md5`＝新件全串 md5・mtime 01:22:34：
  - `beholder_idle.png-3dc6f74991af518c7dae9bedb6b530c4.ctex`（6,548 B）＝`source_md5="47345bd1b55ca534fe5d25993f4fc4c8"`・`dest_md5="b04d5d71c2b4f913bb752335d3845de1"`
  - `beholder_die.png-0b5343850e695fe2830a16d7e1339cd2.ctex`（5,324 B）＝`source_md5="ee230f949cb90ea31ffce8036130339b"`・`dest_md5="f98a2294118264cb3cb24cedfe481fc9"`
  - `beholder_walk.png-5c31b772b8cff830ccda424f1c999394.ctex`（43,262 B）＝`source_md5="7615d1820f24cba0829d749220210584"`・`dest_md5="1e82aa56b30550ed18b1489a1530e2db"`
  - 第二趟 `CACHE 新落枚=0`＝幂等（已导入・未重导），故上面三枚 mtime 停在工作面首趟 01:22:34・`source_md5` 仍是新件＝**内容已换的证据未被后续腿推翻**。
- 📌 现读所得机制（入备案・非断言）＝边车 `uid` 与 `path` 哈希由 **import 参数**定、**非源内容**定 ⇒ 512×64 RGBA 换 512×64 RGBA ⇒ 边车面可以不动；另 Godot 会把 `source_file` 与 png 实际位置不符的边车**就地改写**（bak_pre 三枚即栽在此・见 §五 ⚒②）。

## 四・回归实测（r1・验收「换代对不上即停报」）

件＝`_tools/s51_beholder/SPR51BH__reg_leg.sh`（面 `4fd3231a`／20,334 B／LF235）・驱动 `logs/SPR51BH__regr1.driver.txt`（面 `75b88733`／21,358 B／LF193）・raw `logs/SPR51BH__regr1.log`（面 **`a6f3f993`**／104,244 B／LF842）。
ENVBASE 八字（⛔ `SMOKE_ACT_TRIG`）・`RULER=9000`・churn 紧基准＝`_tools/s51_die/logs/SPR51D__regd2.log`（`91f22a30`／LF840・同 ENVBASE 族・同 seed 12345・19/19 Y）、E1 基准腿＝`_tools/spr50_act3/logs/SPR50W3__ctrl.log`（`8c25a8bf`）。

**硬门（逐条现读）**

| 门 | 实测 | 须 |
|---|---|---|
| 引擎 rc ／ E1 指纹 | 0 ／ **`a67ff557`**・漂=**0** | 0 ／ `a67ff557` 不漂 |
| `problems=` | 1 行＝`[SMOKE] validate problems=0` | 0 |
| `^[ERR]`／含 `[ERR]`／SCRIPT ERROR／ParseError／UNEXECUTED／`ok=false`／`判=红`／红条非零／ACT 行 | **0／0／0／0／0／0／0／0／0** | 皆 0 |
| 九段 done | 段枚 **9**（⛔ +ACT）・`checked==declared 且 failed=0` 不符枚 **0**・自证 rc=**0** | 9／0 |
| 逐段 | CELL 8/8・ATTACH 11/11 `png=99 ids=37`・S43-BELL 7/7・HERO-ATLAS 5/5・START-BUFFER 15/15・DIE 19/19・GSHADOW 19/19・S43-AUDIO 9/9・RESIDUE 18/18（`红条=0 自校验=是`） | 全合 |
| **ATTACH png** | **99**（两腿相等） | 99 不变 |
| seed | `rng=12345→12345` 钉住枚=2 | 钉住 |
| 真档 APPDATA | 0 枚 | 0 |
| 冻结表 | `60f17bbb`・39 OK／**0 FAILED** | 0 |

**beholder 换代专用尺**＝`_tools/s51_beholder/beh_row_cmp.py`（面 `003f2362`／13,637 B／LF238・新件・⛔ 沿用 `die_row_cmp.py`）：结构事实 **23 枚／基准 23 枚**・按 (段,子型) 15 组（ATTACH×4・CELL×9・DIE 1・GSHADOW 1・RESIDUE 系 5）・**缺键=0**・**多重集不等项=0**・**beholder 行内红判=0**・**rc=0・硬门=合**。
🔴 形制＝**结构事实多重集・⛔ 逐行位置对照**（缘由见 §五 ⚒③）。对照前的只读预判（`BHR|BEH|` 块）＝idle／die 的 **α 通道与旧面逐字节全等**（RGB 不等＝色确实换了 ✓），逐格非透明数旧→新＝idle `[1483,2502,2225,2366,2338,1467,2088,2419]`（不变）・die `[1586,1504,1279,1823,1426,1263,961,742]`（不变）・walk `[1858,1725,1984,1965,1932,1785,2040,1967]`（旧 `[1802,2370,1518,1483,1504,2289,1488,1508]`・α **不等**＝形确实换了・run8-v3 乙案重切的应然）。⇒ 三枚**末格非透明皆 >0**，故 `[SMOKE-DIE] 末帧可见` 须仍 Y、`墨量`／`非透明` 须仍 **742**（die 末格未动）。

**关键 beholder 读数・基准 d2 → 现腿 r1（结构面逐字未动）**

- `[SMOKE-DIE] id=beholder|die源=strip|帧数=8|末帧可见=Y|子件=3|采到帧序=[0,1,2,3,4,5,6,7]|fps=24.0|循环=false|当时格号=7|暂停累计=0.000s|暂停段枚=0` → **同**（仅 `t0.10帧 0.109s→0.111s`／`采样时长 0.361s→0.346s`／`尸身最后有效帧时刻 0.343s→0.329s` 抖＝情报类）
- `[SMOKE-RESIDUE] … 墨量=742・档=body・末帧索引=7・格数=8・显示scale=0.640・系数=0.500・在册scale=1.280・格径=64` → **同**（三枚）
- `[SMOKE-RESIDUE-GRAY] fam=beholder|非透明=742|r==g==b=true|α直方图全等=true|形制=OK` → **逐字同**
- `[SMOKE-GSHADOW] id=beholder|影子件==家族基帧=false|影件=20x8|独色=1|α众数=90|家族基帧=64x64` → **逐字同**
- `[SMOKE-CELL] 家=beholder|件=beholder_walk.png|宽=512|高=64|cell=64|cells=8|last=7|fps=8.0|代=64`（＋die 同形制 fps=24.0）・`FAM 格径集合={64}|条带枚=4|齐=是`・`SCALE … Δ=0.0|判=OK`・`DUP walk 相邻全等对=0|非相邻全等对=0|判=绿`（idle 永久只报＝§H368 裁 B）・`REMAIN … 消解型豁免（§H393／§H421）` → **全同**
- 🔴 **停报条件未触发**＝SMOKE-DIE／GSHADOW／RESIDUE 探针 **没有**因 beholder 换代对不上・⇒ ⛔ 无需改断言・⛔ 无需重跑凑绿。
- `die_row_cmp.py`（19 家尺・⛔ 动它・只调）＝静态不等枚 **0**・缺新字段=0・末帧 N=0・拉长行=0・格号不合=0・**硬门=合 枚=1**・rc=**0**（其 info level 的「暂停累计>0 枚>0」＝S51-1 案甲的受核判据・本案已闭 ⇒ 本腿**照报**不当门・见 §五 ⚒④）。本腿 `暂停累计>0` 枚=1（ogre `0.493s|暂停段枚=1`）・beholder 家=0.000s（该家未撞面板）。
- `FAMDELTA`（⛔ 不当门・情报）＝现腿独有族 **无**（✓＝新错误种类 0）、基准独有族 `['SMOKE-CALAMITY']`（本次没打到）・行数 839→841（净 +2＝同码两跑天然抖）・计差族 9 个（SMOKE +4／STALL −8／DOOR +2／RESIDUE −1／CODEX-BOON −1／E −1／NAV −1／CALAMITY −1／WARNING +1・_其它 +8）＝运行时累积类，逐族皆落在「非 beholder 探针」上。

## 五・自曝（四道・⛔ 掩）・修复与去向

**⚒① import 首趟三条工序瑕疵**（首趟件留盘 ⛔ 回改・以第二趟为权威）＝(a) ERROR/FAILED 分解那条 `sed` 缺 `@` 定界符 ⇒ 分解没落进首趟驱动；定位教训＝该 `sed` 的 **stderr 在 `{ … } | tee` 下不进管道**＝输出里位置错乱、⛔ 凭位置认定是哪条，须逐条单测 ＋ `grep -n "s@\^[^@]"` 扫同类（全脚本仅 1 处命中・正形 7 处）。(b)「冻结表三枚必红」是**未现读的断言** ⇒ 现读＝39 枚全册 `scripts/`・beholder 命中 0・39 OK／0 FAILED ⇒ 本票 ⛔ 需刷表（已改现读口径＋加 `FAILED=0` 硬门・只加不减）。(c)「边车 path 哈希须变＝import 真重导」拿错了 pre（见 ⚒②）。
**⚒② `bak_pre` 当 pre 的谬误 ＋ ㊓ 备份被污染**＝`--import` 把 `bak_pre/*.png.import` **就地改写**（其 `source_file` 指 `res://resources/…` 而 png 实在 `_tools/…`・mtime 01:22:34 vs png 01:18:21 为证）⇒ 修复＝把被改写件另存为 `*.png.import.godotrewritten`（⛔ 删）、从 `git show HEAD:` 还原三枚真旧面、逐字节核验等于 PRE 快照面（`80e5e795`／`1bc41060`／`05cf1ee7`）。腿侧改点＝对照一律取 **PRE 快照面**（`logs/SPR51BH__pre.txt`・面 `156dc2ac`／198 枚）当 pre・并明记期望＝边车面**不变**・另加 CACHE 尺（§三）。
**⚒③ 🔴 新发现・入正典（影响历轮「两腿逐行对照」类尺的可信度）**＝同码两跑的**日志行数本就不同**（实测 `SPR51D__regd1.log` LF873 vs `regd2.log` LF840・烟测量随运行时累积变）⇒ 任何「第 i 行 vs 第 i 行」都在比**不相干的行**，结构固定的键（`id`／`fam`／`格径`／`墨量`…）会成片报「不等」＝**假红制造机**。本尺首版（逐行对照版）实测 607/873 行「不等」・已废 ⇒ 改**排序后比多重集**（与行序／行数无关）并用两把自证闸：覆盖枚>0（⛔ 零命中当绿）・缺键=0（⛔ STRUCT 表与日志形制脱节时静默当等）。
  - 尺的自测（⛔ 拿真腿赌尺）＝d2-vs-d2 rc=0・**d2-vs-d1 rc=0・硬门=合**（两条同码不同跑的腿之间不产红）＝证据 `logs/SPR51BH__cmpselftest_d2d2.txt`／`..._d2d1.txt`。调试中还撞上并修了三处解析坑：子标签须紧跟 `|`（否则把 `id`／`fam` 当子型 ⇒ DIE／RESIDUE／GSHADOW 整段抽不到＝覆盖只剩 13 枚）、`r==g==b=true` 与 `影子件==家族基帧=false` 须按**末个** `=` 切、`采到帧序=[0, 1, …]` 值内含空格 ⇒ ⛔ `[^\s|]*` 截断；以及 `[SMOKE-ATTACH] P5 ids=37 多帧=34(beholder(8), …)` 汇总结行不是逐条资产行。
**⚒④ 判收口径边界（明示・⛔ 偷偷减门）**＝fork 的 VERDICT 含 `die_row_cmp.py` rc=0 硬门，而该尺 info level 含「暂停累计>0 枚>0」＝**S51-1 案甲的受核判据**（12-19 已判收闭案・r2 补核口径），本腿不是案甲的受核腿（案甲受核腿＝`SPR51D__regd1/d2`）。⇒ 本腿把该 rc **照报**（可能=1・本次实测=0）、硬门只取「名单等＋新字段齐备＋末帧N=0＋可解析＋拉长=0＋格号合」与「静态不等枚=0」，且驱动内 `BHR|DIEGATE|` 逐字贴出所取用的行供主窗复核。**若主窗认为本腿也须吃「暂停累计>0」这条，据实改回即可**（⛔ 我自改）。
**⚒⑤ 一处我自己写错的自报标签**＝`BHR|GUARD|rc=0（须0）・盘上 godot 枚=2` 那句：变量取的是**闸件输出文本里含 "godot" 的行数**（`grep -c -i godot "$GF"`・=2 来自闸自己那两行文字），不是进程数・与叠跑无关（同行闸体报 `godot 匹配行=0`・腿毕后 `tasklist` 现读含 godot 的行=**0**）。⇒ 读数无害、标签错，登记备查（⛔ 回改已跑腿的驱动）。
**⚒⑥ 电文面值可以过期＝本窗自己撞上的工序错**＝我在发主窗电文**之后**又给本件补了两处（§一 mtime 轨自证・§五 本条）、且电文里引的字节数本身就抄错（写 18,377 B・当时盘上实为 18,280 B）。⇒ 规矩＝**同一轮里改过件就不再引旧面**・要引必先重测再发・或只引「盘上现读」让主窗自取（已追加更正电文・⛔ 回改旧电文）。
**⚒⑦ 追加本条时又撞一次工具误用**＝用 Edit 加 ⚒⑥ 时把 `old_string` 写成 ⚒⑤ 整段 ⇒ **⚒⑤ 被替换掉**（＝误删既存自曝・违 ⛔ 回改旧文）、已即时以第二次 Edit 复原 ⚒⑤ 并把它排在 ⚒⑥ 之前。教训＝往已有文末**追加**时 `old_string` 只准取**插入锚点**（如末行短句），⛔ 整段吞。本件面号以盘上现读为准。

## 六・噪声逐条归因（⛔ 未解释项）

| 噪声 | 枚 | 归因 |
|---|---|---|
| `ERROR: Format not supported for WAVE file (not PCM)` | 6 | bgm 三档 ×2 缓存哈希・引擎音频导入既存噪・与 png 无关 |
| `ERROR: Condition "f.is_null()" is true. Continuing.` | 6 | 同上（WAVE 打不开的后继） |
| `ERROR: Can't save empty resource to path 'res://.godot/imported/bgm_*.sample'` | 6 | 同上（`bgm_overworld`／`bgm_outlaw`／`bgm_finale` ×2） |
| `ERROR: 2 resources still in use at exit` | 回归 1 | 引擎出口既存噪・现读＝E1 基准腿 1 枚・churn 基准腿 1 枚・现腿 1 枚 ⇒ ⛔ 归因于换代 |
| `WARNING` 族 | 5 → 6 | 情报类・⛔ 不当门・非 beholder 探针（FAMDELTA 逐族） |
| import 日志「涉 beholder 枚=12」 | 12 | 皆正常导入行（非 ERROR/FAILED）・入 ERROR/FAILED 枚=**0** |

## 七・交件清单（盘上・⛔ 入库）

`_tools/` 整体在 `.gitignore:6` ⇒ 下列件**只在盘上**（主窗复核需直接读盘）＝`SPR51BH__build.py`・`build_stdout.txt`・`SPR51BH__imp_leg.sh`・`SPR51BH__reg_leg.sh`・`beh_row_cmp.py`・`bak_pre/`（9 枚：三 png ＋ 三边车 ＋ 三 `.godotrewritten`）・`stage/beholder_walk.png`・`logs/`（`SPR51BH__pre.txt`、`SPR51BH__imp.driver.txt`＋`import.log`＝首趟、`SPR51BH__imp2.driver.txt`＋`import2.log`＝**权威**、`SPR51BH__regr1.driver.txt`＋`regr1.log`、`SPR51BH__r1.stdout.txt`、`SPR51BH__diecmpr1.txt`、闸件三份、尺自测两份）。
待主窗＝① 独验（三枚新面 `47345bd1`／`ee230f94`／`7615d182`・walk 逐格 8/8・回切 8/8） ② 判收 ③ **只 commit 三枚 png**（§〇：⛔ 需刷冻结表）・⛔ 本窗动 git。
