# SPR53・简报・T031・beholder_walk 量化替换进仓・编程侧 v1

- 票＝**`production/sprint-52/SPR53_实施单_beholder_walk量化替换进仓_编程侧_v1.md`**（面 `57681387`）・照记不改一字
- 射程＝**只** `resources/texture/monsters/beholder_walk.png` 一枚（＋其 `.godot/imported` 副产物）・⛔ 动 scripts／⛔ 动其它任何 resources 件／⛔ 重编码／⛔ 刷冻结表／⛔ 合票
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`・主窗 sessionRef＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）
- 额度⑲＝**起窗 1 趟已用**（`leg_walk.sh`・TAG=w1）・**「--import」刷 .ctex＝另记 1 趟已用**（`run_swap.sh`・TAG=swap1・照 T029（乙）在册口径）・**返工 0/2 未用**・离线件（`audit_swap.sh`＋两把 SELFTEST 对照）⛔ 计额度・⛔ commit／push／动 index／刷冻结表

## 一・结论摘要（交件口径＝实测已上盘・判收权在主窗・⛔ 本窗自宣通过）

| 问 | 实测回话 | 本窗姿态 |
|---|---|---|
| 量化件是否进仓 | **是**＝目标现面 `9e275c7c`／16,317B／与源件逐字节全等（sha 全串 `9e275c7c5b4843acfb633a09b690f389`）・旧面 `7615d182`／47,198B 已备份 | 已交 |
| 引擎是否真吃到新件（本票唯一失败模式） | **是**＝log 去 ANSI 后现读 `[   0% ] reimport ∣ beholder_walk.png` 与 `[  65% ] reimport ∣ beholder_walk.png` **两枚**（＋`[  96% ] _update_scan_actions ∣ beholder_walk.png`）・⚠ 原行的分段符是真竖线 U+007C・本表内为不撞表格列改写为 U+2223・且原行含 ANSI 颜色转义＝**⛔ 拿本行当逐字**（逐字见 `logs/SPR53WK__swap1.log`）・`.godot/imported/beholder_walk.png-5c31b772….md5` 的 `source_md5` **＝新件全串**・`dest_md5` 换代（`1e82aa56…` → `0e4a2a05ec250e7f2da9e7f6215e7516`）・ctex mtime 22:05:39 新于起程 22:05:19・边车面 `05cf1ee7` 逐字未漂 | 已交（§三） |
| 标准 ENVBASE 回归（票面 §二 逐条） | **全绿**＝E1 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 done 枚=9 且逐段合・DIE `19/19`・ATTACH `png=99 ids=37`・登记闸 `92/86/2/4/0/OK`・零污染五枚皆 0 | 已交（§四） |
| 「探针因换代对不上」是否触发（票面 §二 停报条件） | **未触发**＝像素派生三族多重集 `SMOKE-CELL` 157／`SMOKE-RESIDUE-GRAY` 18／`SMOKE-GSHADOW` 20 **不等项全 0**・`墨量=742`・`非透明=742`・`格径=64`・`α众数=90`・`beholder:512x64=8格`・`相邻全等对=0` 逐字不变 | 已交（§四／§五） |
| 越权面 | **0**＝资源面 420 枚里改动恰 1（`beholder_walk.png(7615d182->9e275c7c)`）／消失 0／新增 0・邻件 10 枚面逐枚全等（含 `beholder_hurt=9622f219`）・`monsters png=99`／`generated 92`／`icon 31`／`边车 92`／remains 3 未动・码面四枚未漂・冻结表 `c0b0aa1d`／OK 39／FAILED 0 | 已交 |
| 红项 | **1 枚未消**＝起窗腿 `^WARNING=1`（`4 ObjectDB instances were leaked at exit`・同趟另有一枚 `^ERROR=2 resources still in use at exit`）・归因见 §六 | 归因已写・**⛔ 本窗自行放行**・候裁 |
| 未解释项 | 0 枚留白（该红逐条上盘・§六.3 还排除了两条假说） | 已交 |

## 二・替换面（唯一授权改点）

| 项 | 改前 | 改后 |
|---|---|---|
| `resources/texture/monsters/beholder_walk.png` | `7615d182`／47,198B／9,036 色（实测） | **`9e275c7c`／16,317B／11 色（实测）** |
| 画幅／位深／色型 | 512×64・8bit・RGBA・α∈{0,255}・非透明像素 15,256 | **逐字段全等**（⛔ 重编码＝逐字节复制自证） |
| 边车 `.png.import` | `05cf1ee7`／970B | `05cf1ee7`／970B（**未漂**＝⛔ 改导入形制）・`importer="texture"`／`compress/mode=0`／`mipmaps/generate=false`／`process/fix_alpha_border=true`／`uid://co40gg0jv3oij` 逐条命中 |
| 旧面备份 | — | `_backup/spr53_pre_beholder_walk_swap1/beholder_walk.png`＝`7615d182`／47,198B ∧ 同目录 `…png.import`＝`05cf1ee7`（㊓・回滚凭据在盘） |
| 源件 | `_tools/spr49_art/ai_relift/out_s53p1_beholder_walk/_strip_beholder_walk_q8.png`（`9e275c7c`／16,317B） | 同左・⛔ 动源件 |

- **差①（口径差・照记・⛔ 回改已判收票面）**＝票面 §一 写「9035 色／10 色」・本窗自解 IHDR＋反滤波实测 **9,036／11**＝两数恰差 1・且两枚都含**全透明索引** `(0,0,0,0)`・故票面口径＝「不含全透明」・本简报口径＝「含全透明」・**两口径同真**・裁归主窗。
- 像素侧的实测差异＝**只有色数**（9,036 → 11）・alpha 掩膜（哪些像素不透明）与画幅**一枚不差**・这是 §五 那把「探针天生看不见」的解释根。

## 三・换代腿实测（`run_swap.sh`・TAG=swap1・另记 1 趟・log `4a95f1ca`／LF192・driver `bc3c70a9`）

```
WD9I|RUN|begin=2026-12-19 22:05:19|headless|--import|WALL=600s|沙箱 APPDATA=D:/Create/Game/test-1/_tools/s53_walk/appdata/SPR53WK_swap1
WD9I|RUN|rc=0（须0＝票面 §二）・毕=12-19 22:05:44・log=16201B/md5-8=4a95f1ca/LF192
WD9I|EQ|源与目标逐字节全等=是・16317 vs 16317B（须「是」＝⛔ 重编码／⛔ 二次压缩）
WD9I|EQ|逐字节全等 rc=0（须0）
WD9I|PIX|beholder_walk.png・512x64・bitdepth=8・colortype=6（6=RGBA）・色数=11・非透明像素=15256/32768
WD9I|PIX|_strip_beholder_walk_q8.png・512x64・bitdepth=8・colortype=6（6=RGBA）・色数=11・非透明像素=15256/32768
WD9I|PIX|形制闸不合枚=0（须0）・源与目标像素字段全等=是
WD9I|PIX|自解 IHDR＋反滤波 rc=0（须0＝两枚皆 512x64/8bit/RGBA ∧ 逐字段全等）・⚠ 色数与非透明像素数是换代前后最可能动的量＝起窗腿 §六c 会把带它们的 beholder 探针行差集列出
WD9I|METRIC|^ERR（方括号）=0・SCRIPT ERROR=0・Parse Error=0・Compile Error=0・Identifier not found=0・failed importing=0（六族须0＝在册硬门）・^ERROR=18・^WARNING=16（⚠ **只报不判**＝在册尺面＝T029 import 腿实测 18／16・落点＝bgm WAVE 非 PCM＋_tools 副本 UID 重复・与本票无关・判据改走下面签名族集合）
WD9I|SIG|本腿族枚=5（行数=34）・基准 import 腿（T029・面 b6cd051a）族枚=5（行数=34）・**本腿新族=0（须恰0）**
WD9I|SIGD|6->6|Can
WD9I|SIGD|6->6|Condition "f.is_null()" is true. Continuing.
WD9I|SIGD|1->1|Detected another project.godot at
WD9I|SIGD|6->6|Format not supported for WAVE file (not PCM). Save WAVE files as uncompressed PCM or IEE
WD9I|SIGD|15->15|UID duplicate detected between
WD9I|SIG|签名族子集闸 rc=0（须0＝换代未造出新错误／新警告族）・逐族计数差只报＝在册教训「数量非签名身份」
WD9I|HARD|边车=05cf1ee7（须恰 05cf1ee7＝「--import」只重生成 .ctex・⛔ 动导入形制）・边车逐字面现读：
WD9I|SIDE|beholder_walk.png-5c31b772b8cff830ccda424f1c999394.ctex 命中枚=2（须≥1＝导入形制四字段＋ctex 指向未漂）
WD9I|HARD|source_md5=9e275c7c5b4843acfb633a09b690f389（须＝新件全串 9e275c7c5b4843acfb633a09b690f389）＝是・dest_md5=0e4a2a05ec250e7f2da9e7f6215e7516（须≠旧值 1e82aa56b30550ed18b1489a1530e2db）＝是
WD9I|HARD|换代两硬证 rc=0（须0＝引擎导入器读到的源面＝新件・产物已换代）・ctex=8500B/面=0e4a2a05・mtime=12-19 22:05:39（须新于起程 2026-12-19 22:05:19）
WD9I|HARD|新于起程的 beholder_walk ctex 枚=1（须≥1＝mtime 硬证）・该枚全部 md5 边车枚=6（⚠ 历史遗留多份・只报）
WD9I|RES|MN9N|SCAN|枚=420・逐桶=resources_texture 22＋resources_texture_bg 16＋resources_texture_generated 184＋resources_texture_monsters 198・png=210・import 边车=210
WD9I|RES|MN9N|CMP|基准枚=420・现读枚=420・逐字节改动枚=1（须0）・消失枚=0（须0）・新增枚=0（须0）
WD9I|RES|MN9N|  |🔴=resources_texture_monsters/beholder_walk.png(7615d182->9e275c7c)
WD9I|RES|MN9N|VERDICT|资源面改动/消失/新增 全 0 = 否・快照面=6a2cb4d7（差④＝本票 ⛔ 动任何 resources 件）・⛔ 自宣通过
WD9I|RES|改动枚=1（须恰1）・消失枚=0（须恰0）・新增枚=0（须恰0）・清单总枚=1・其中 beholder_walk 枚=1（须恰1＝唯一改点）
WD9I|CNT|monsters png=99（须99）・generated png=92（须92）・icon png=31（须31）・generated 边车=92（须92）・全仓 png=210（⚠ 只报）
WD9I|NEIGH2|换代后邻件面＝hurt=9622f219（须 9622f219）・beholder=1dcedf03（须 1dcedf03）・attack=a8de924c（须 a8de924c）・combo=5b44eaa2（须 5b44eaa2）・die=ee230f94（须 ee230f94）・idle=47345bd1（须 47345bd1）・skill=62dd8385（须 62dd8385）
WD9I|GIT|收口后 scripts 枚=0（须恰0＝本票 ⛔ 改码）・resources 枚=1（须恰1＝唯一授权改点）・全仓枚=2
WD9I|FACE2|收口码面 validate=00bfbcfd（须 00bfbcfd）・assets=46c0f1c2（须 46c0f1c2）・game_main=5bb7cc96（须 5bb7cc96）・data=ac37e52d（须 ac37e52d）＝「--import」趟未碰码面
WD9I|FROZEN|表面=c0b0aa1d（须 c0b0aa1d＝十七取）・OK=39（须39）・FAILED=0（须恰0＝表内 39 枚皆 scripts・本票换 png 不动表）・⛔ 刷表
WD9I|真档|新于起程枚=0（须0＝沙箱 APPDATA／LOCALAPPDATA 生效）・沙箱条目=1
```

换代直证的引擎侧原行（取 `logs/SPR53WK__swap1.log`・**已去 ANSI 颜色转义**・原行含 ``\x1b[90m`` 等控制序列 ⇒ 此三段 ⛔ 当逐字・grep 用 `grep -a 'reimport.*beholder_walk.png'`）：

```
[   0% ] reimport | beholder_walk.png
[  65% ] reimport | beholder_walk.png
[  96% ] _update_scan_actions | beholder_walk.png
```

⚠ 该 log 内 **无** `reindex imports` 行（本窗原以为是 65% 那一枚・实测是同名的第二枚 `reimport`＝已就地改正本简报 §一・⛔ 留假引证）。

- **^ERROR／^WARNING 不据数量下断言**＝沿 T029 import 腿在册口径（18 枚 ERROR＝bgm WAVE 非 PCM＋`.sample` 空资源＋`f.is_null()`・16 枚 WARNING＝`_tools` 副本 UID 重复）・本窗把判据改成**签名族集合须 ⊆ 基准面**＋逐条不截断 dump・实测族枚 5=5・逐族计数 6/6・1/1・6/6・15/15 **零漂移**（在册教训「数量非签名身份」＝S53 minotaur 臂简报 §六.1 的沿用）。
- 那 15 枚 UID 重复里确有一枚点名本件：`WARNING: UID duplicate detected between res://resources/texture/monsters/beholder_walk.png and res://_tools/s51_beholder/bak_pre/beholder_walk.png.`＝**换代前既在**（基准腿同族同枚 15→15）・⛔ 本票射程（那是 `_tools` 里的旧备份・不是仓内件）・照记。

## 四・起窗回归腿实测（`leg_walk.sh`・TAG=w1・起窗 1 趟・log `3ef2ffb6`／LF797・driver `5054e418`）

引擎 rc=0・22:08:53 → 22:10:04・guard `1299e040`（`tasklist 全表 304 行内 godot 匹配=0`）・沙箱 APPDATA／LOCALAPPDATA・ENVBASE 八项照挂（⛔ `SMOKE_ACT_TRIG`）。

```
WD9R|GUARD|rc=0（须0）・面=1299e040
WD9R|RUN|begin=2026-12-19 22:08:53|headless|--quit-after 9000|-- --validate|WALL=1080s|⛔ 叠跑
WD9R|RUN|rc=0（须0）・毕=12-19 22:10:04・log=101413B/md5-8=3ef2ffb6/LF797
WD9R|CELL|现读逐字=[SMOKE-CELL] 家=beholder|件=beholder_walk.png|宽=512|高=64|cell=64|cells=8|last=7|fps=8.0|代=64
WD9R|CELL|宽512/高64/cell64/cells8/last7 命中枚=1（须恰1＝量化件画幅与格径未变・⛔ 换代把条带改形）
WD9R|DUP|现读逐字=[SMOKE-CELL] DUP|家=beholder|带=walk|格数=8|格径=64|相邻全等对=0|非相邻全等对=0|列出=无|源=get_image|判=绿
WD9R|DUP|全等对双 0 枚=1（须恰1）・判=绿 枚=1（须恰1＝10 色量化若把相邻格压成同图此处必红＝⛔ 放行）
WD9R|ATTACH|P2 含 beholder:512x64=8格 枚=1（须恰1）
WD9R|ATTACH|[SMOKE-ATTACH] P2 strips=18 rows=beholder:512x64=8格 faerie:512x64=8格 flameskull:128x32=4格 goblin:128x32=4格 imp:128x32=4格 knight:512x64=8格 minotaur:512x64=8格 mush:128x32=4格 ogre:512x64=8格 orc:128x32=4格 plant:128x32=4格 shadow:128x32=4格 skeleton:128x32=4格 slime:512x64=8格 vampire:128x32=4格 wolf:128x32=4格 wraith:128x32=4格 zombie:128x32=4格 cell={ 64: 6, 32: 12 } fps=8.0
WD9R|ATTACH|[SMOKE-ATTACH] P4 png=99 base=21 walk=18 idle=18 die=18 hurt=6 attack=5 combo=5 skill=5 orphans=0 不在名单的基帧=(无) remains=3 配OK=3
WD9R|ATTACH|[SMOKE-ATTACH] done checked=11 declared=11 failed=0 png=99 ids=37
WD9R|ATTACH|P4 含 png=99 枚=1（须1）・done 含 png=99 ids=37 枚=1（须1）
WD9R|REG|现读逐字=[INFO] validate: 资产登记闸：盘上 92 ＝ ①GEN_NAMES 86 ＋ ②字面加载点 2 ＋ ③豁免 4 ＋ 真漏网 0 ・恒等=OK・源码 91 份・表内但盘上无 0
WD9R|REG|解析六字段=92 86 2 4 0 OK 91 0（须 92 86 2 4 0 OK … 0＝本票只换 1 枚件・登记名未动⇒与主对照 rr1 逐字段相同）
WD9R|METRIC|^[ERR]=0（须0）・含[ERR]=0（须0）・SCRIPTERROR=0・ParseError=0・CompileError=0・IdentifierNotFound=0・UNEXECUTED=0・ok=false=0・判=红=0・红=非零=0・红条非零=0・ACT行=0・XICON=0・^ERROR=1・^WARNING=1（须恰0）・素材加载失败=0（须0＝86 名全装载）・seed钉住=1（须恰1）／START-BUFFER rng 不变=1（须≥1）・E1=a67ff557（须 a67ff557）・漂=0（须0）・log LF=797（基准 rr1=795）
WD9R|COUNTER|problems 行枚=1・逐字=[SMOKE] validate problems=0（须恰1 ∧ problems=0＝逐字 [SMOKE] validate problems=0）
WD9R|COUNTER|九段自证 rc=0（0＝段枚9＋逐段合）・done 行枚=9（须 9）
WD9R|  |[SMOKE-DIE] done checked=19 declared=19 failed=0 ids=19
WD9R|ZERO|BREAK-USE=0・四拍留痕=0・break-haz旁路=0・magma旁路=0・CAL-BREAK=0（皆须0）
WD9R|CMP1|rc=0（须0＝FP＋ATT 两族多重集全等 ∧ E1 两腿等且=a67ff557）・产出=a652f8e9/LF12・基准面=d2d8d22c
WD9R|CMP2|rc=0（须0＝FP＋ATT 两族多重集全等 ∧ E1 两腿等且=a67ff557）・产出=c79282ae/LF12・基准面=f69fb189
WD9R|CMP3|rc=0（须0＝CELL／RESIDUE-GRAY／GSHADOW 三族逐条全等＋FP＋ATT）・产出=fe431c32/LF24
WD9R|BEH|基准 beholder 探针行=29・现腿=29・不等项=18（⚠ 只报不判・RESIDUE／RNG／NOGHOST／DIE 族带 rng 状态与实测时刻・跨腿本会抖；墨量／非透明／α众数＝像素派生・入差集须逐条归因上盘）
WD9R|RES|MN9N|CMP|基准枚=420・现读枚=420・逐字节改动枚=0（须0）・消失枚=0（须0）・新增枚=0（须0）
WD9R|RES|资源面对账 rc=0（0＝改动 0 ∧ 消失 0 ∧ 新增 0・差⑤＝本票只换 beholder_walk 一枚・余 419 枚须逐字节不动）・⚠ 取 PIPESTATUS[0]＝⛔ 拿 sed 的 0 当 python 的 0
WD9R|真档|新于起程枚=0（须0＝沙箱有效）・沙箱条目=2
WD9R|GIT|收口后 scripts 枚=0（须恰0）・resources 枚=1（须恰1）・全仓枚=2・⛔ 本窗 commit／push／动 index
WD9R|FROZEN|收口后 表面=c0b0aa1d（须 c0b0aa1d＝十七取后・⛔ 刷表）・OK=39 须・实=39・FAILED=0（须恰0）・清单=（须恰 ＝差②＝本票改 png 不动表）
```

- **票面 §二 的「停报」条件未触发**＝换代后引擎侧所有 beholder 探针行的**像素派生字段**与换代前主对照逐字全等・故本窗未改任何断言（⛔ 自改断言）・腿照常收口。
- 三把尺都是硬门・皆 rc=0；差集只报栏见 §五。

## 五・换代在探针里的「看得见／看不见」分账（照实・⛔ 混为一谈）

起程后含 `beholder` 的 `[SMOKE*]` 探针行：基准 29 枚・现腿 29 枚・**不等项 18**（只报不判栏）。18 枚逐条归因＝三类・**无一类是像素内容**：

| 类 | 落点 | 差在哪 |
|---|---|---|
| 实测时刻 | `[SMOKE-DIE] id=beholder`（0.108s／0.109s・采样时长 0.359s／0.346s）・`[SMOKE-RESIDUE-NOGHOST(-X)]`（0.355s／0.358s） | 墙钟・跨腿本会抖 |
| rng 状态 | `[SMOKE-RESIDUE-RNG] id=beholder`（state／fx 全串）・`[SMOKE-RESIDUE] … rng前后=` | 同 seed=12345 但 rng 消耗序不同（在册：该族 rr1 vs xr1 亦不等） |
| 运行期对象 id | `[SMOKE-RESIDUE-SHARE] 两枚tex=-9223370932595192866 / -9223370932981068248`・`[SMOKE-RESIDUE] tex=` | RID＝运行期句柄・⛔ 内容指纹（且 `同一对象=true` 两腿皆成立） |

**未变（＝换代未伤到主尺的正凭据）**＝`墨量=742`・`格数=8`・`格径=64`・`末帧索引=7`・`非透明=742`・`r==g==b=true`・`α直方图全等=true`・`影件=20x8`・`独色=1`・`α众数=90`・`家族基帧=64x64`・`beholder:512x64=8格`・`相邻全等对=0|非相邻全等对=0`。

⚠ **本窗主动披露的口径限制（不是红）**＝这些探针的取数口是 **alpha 掩膜与格径／格数**・而 §二 实测两枚 png 的 alpha 掩膜**逐像素同位**（15,256 非透明・α∈{0,255}）・色数 9,036→11 全在 RGB 通道里。⇒ **「探针全等」证明的是「主尺未因换代回归」・不是「引擎换上了新像素」**；后者的凭据在 §三 的换代硬证（`source_md5`＝新件全串 ∧ `dest_md5` 换代 ∧ ctex mtime ∧ 边车未漂 ∧ log 里 `reimport | beholder_walk.png`）。两把凭据各处其位・⛔ 拿前者冒充后者。

## 六・红项归因（1 枚・未消・⛔ 本窗自行放行）

**症状**＝起窗腿 `^WARNING=1`（母本在册恰 0 硬闸）・同趟 `^ERROR=1`・两枚同族（引擎退出账）：

```
WARNING: 4 ObjectDB instances were leaked at exit (run with `--verbose` for details).
ERROR: 2 resources still in use at exit (run with --verbose for details).
```

逐字取自 `logs/SPR53WK__w1.log` 第 794／796 行（起窗腿・换代后・同码面同 ENVBASE）。对照：主对照 `SPR53MN__rr1.log` 该两族 **0 枚**、次对照 `xr1` **0 枚**、本窗换代腿 `SPR53WK__swap1.log`（`--import` 趟）**0 枚**（`still in use` 与 `ObjectDB` 命中皆 0）。

**四条坐实**：
1. **数量从来不是稳定签名身份**＝全仓 177 枚带该行的 log・`resources still in use` 数字直方＝`2`×77／`1`×40／`3`×34／`4`×16／`5`×9／`6`×1・**本腿值 2 恰是众数**；且「主尺形制腿」（含 `[SMOKE-META] fingerprint` ∧ 无 `[SMOKE-ACT-TRIG]`）里 **138 枚非零／69 枚零**＝两种结果同形制共存。
2. **同日同形制两侧都有**＝零：`SPR52HL__h52`（20:10）・`SPR53XR__xr1`（20:52）・`SPR53MN__rr1`（21:35）；非零：`SPR52CB__regr26`（17:11）・`SPR51BH__regr1`（12:56）＝**2／4**（与本腿逐字同数）・⛔ 把「本票新引入」当已证结论。
3. **两条假说已被现读排除**＝① 「`--import` 之后必留退出账」假说：T029 是 import（20:45:46）→ 回归腿（20:52:12）＝0/0・本窗同为 import（22:05:44）→ 回归腿（22:10:04）＝2/4・**同形制两结果**⇒ 排除；② 「资源面被写」假说：本腿自己的快照对账改动 0／消失 0／新增 0・真档 0 枚⇒ 排除。
4. **A10 那种「数量并入签名键」的尺偏严问题在册**（S53 minotaur 臂简报 §六.1・主窗已裁「认归因不判红・只报不判」）・本腿沿用了同一条**但母本的 `^WARNING 恰 0` 硬闸仍在**（差⑥＝沿母本未松）⇒ 该红**照实计入 FAIL=1**・⛔ 本窗自行消红。

**唯一能点名「哪一枚资源没放」的办法＝`--verbose` 再跑一趟引擎**＝要花一趟（返工 0/2 未用）・本窗**不自行决定花**＝候裁（问一）。

## 七・腿件卫生与在册自纠（照记・⛔ 藏）

1. 🔴 **`:` 当分隔的闸在绝对路径上必坏**＝`$MON`＝`D:/…` 自带冒号・`run_swap.sh` §七 邻件十枚闸用 `cut -d:` 拆三段 ⇒ 拆成 `f="D"`・面号读到空・**十枚全假红**（swap1 的 `红项FAIL=10` 全由此来）・同形制的顶部「产出已在盘」闸用 `${pair#*:}` ⇒ 被劈成 `Create/…` 相对路径・**恒假通过（空闸）**。已修：邻件闸换 `|` 分隔＋shell 参数展开・覆写闸改直接枚举路径（`run_swap.sh` 现面 `f87facb0`／LF358）・⛔ 追改已跑行为（swap1 那趟的这两处闸确未生效・已在此照记）・真凭据改由 §七.2 的离线复核件与 §三／§四 提供。
2. **离线复核件补位（零额度）**＝`audit_swap.sh`（`6b07a861`／LF138・⛔ 起引擎）用**正确分隔**把同批判据重跑一遍：`红项FAIL=0`・driver `2c8022fe`／LF54・含「邻件 10 枚现读逐枚全等」「ctex 三硬证复现 rc=0」「资源面 420 枚改动恰 1＝beholder_walk」「计数 99/92/31/92/210」「码面四枚未漂」「冻结表 c0b0aa1d／FAILED 0」・并逐字坐实 swap1 那 10 枚红的 `got` 全为空＝同一个错位循环（⛔ 拿归因段当邻件未漂的证据・故另立第二节的直接实测）。
3. **红行枚数 ≠ FAIL 数**＝emoji 探针在本 Git Bash 不可靠（在册 §七.3）⇒ 一律 python 侧计数・且尺件 `leg_line_cmp.py` 自己会印「（🔴须0＝该族读数没变）」这类**图例文字**：w1 driver 🔴 行=10 而 `红项FAIL=1`、neg 夹具 🔴 行=12 而 FAIL=11・主窗独验时请取 `WD9R|VERDICT` 行的「红项FAIL=」字段（该行不在代码段内・竖线安全）。
4. **SELFTEST 产出名只吃判据面 basename・不吃 TAG**＝第二遍正对照撞名 ABORT（⛔ 覆写闸按设计生效）・处置＝把 pre-swap 那份**改名保留**（`SPR53WK__selftest_SPR53MN__rr1_PREFIXSWAP_fail6.txt`・`49100492`）・⛔ 删・⛔ 覆写。
5. **一次性件 `_mkwalk.py`（`e1ffbd84`）用完仍在盘**＝它是 `leg_walk.sh` 的 fork 溯源（母本 `leg_regr.sh` `e477774a` 只读）・本窗 ⛔ 自行删・候裁（问五）。
6. **交件前自检的两处自纠（本简报自身・⛔ 藏）**＝① §三／§四 初稿有 **10 枚代码段行是压缩转写**（用「・」把多行拼成一行・含省略号）⇒ 已全部换成与 `logs/SPR53WK__{swap1,w1}.driver.txt` **逐字节相同**的原行（自检尺＝逐行 `in` 判定・现「代码段行枚 65・逐字不合 0」）・省略号只留在散文里；② §一 原写「`[ 65% ] reindex imports · beholder_walk.png`」＝**假引证**（该 log 内 `reindex` 行枚 0・实测是同名的第二枚 `reimport`）・已就地改正并在 §三 末注明原行带 ANSI 转义・⛔ 当逐字。

## 八・离线件与全部产物面（供主窗独验）

| 件 | 面／LF | 说明 |
|---|---|---|
| `_tools/s53_walk/run_swap.sh` | `f87facb0`／LF358 | 换代＋「--import」腿（已跑・swap1）・现盘面＝含 §七.1 修正版・**实跑那趟的面为修正前**（差⑦＝两处闸坏・已照记） |
| `_tools/s53_walk/leg_walk.sh` | `7a0e82ee`／LF388 | 起窗 ENVBASE 回归腿（母本 fork・前缀 WD9R 竖线）・**实跑面＝现盘面**（修正在起腿前落盘） |
| `_tools/s53_walk/audit_swap.sh` | `6b07a861`／LF138 | 换代腿事后离线复核（⛔ 起引擎＝零额度）・rc=0 |
| `logs/SPR53WK__swap1.log` / `.driver.txt` | `4a95f1ca`／LF192 ・ `bc3c70a9`／LF160 | import 趟 |
| `logs/SPR53WK__w1.log` / `.driver.txt` | `3ef2ffb6`／LF797 ・ `5054e418`／LF161 | 起窗趟 |
| `logs/SPR53WK__cmp_{1,2,3}_w1.txt` | `a652f8e9`／`c79282ae`／`fe431c32` | 三把多重集尺产出（皆 rc=0） |
| `logs/SPR53WK__audit_sw1.driver.txt` | `2c8022fe`／LF54 | 离线复核・FAIL=0 |
| `snap_pre_swap1.json` / `snap_w1.json` | `6a2cb4d7` / `4a5c2427`（各 420 枚） | 两腿各自的起程前自建快照（⛔ 复用别票快照） |
| `logs/SPR53WK__guard_{swap1,w1}.txt` | `a74c1479` / `1299e040` | 起腿前实例闸（godot 匹配皆 0） |
| `logs/SPR53WK__selftest_SPR53WK__neg_probe.txt` | `a3bd546a`／FAIL=11 | 负对照（夹具 `c4dd6b30`・分账＝**5 枚锚定注错全被抓**（CELL 画幅／去重闸／ATTACH P2 格数／problems≠0／done png≠99）＋ 6 枚「换代未做」盘面信号＝该趟跑在换代前・尺非空心亦非假红 |
| `logs/SPR53WK__selftest_SPR53MN__rr1.txt` | `6d33c93d`／FAIL=0 | 正对照（**换代后**重跑・喂已判收的 rr1 log・尺不假红・该文件里唯一的 🔴 行是 `MODE` 标签不是红项） |
| `logs/…rr1_PREFIXSWAP_fail6.txt` | `49100492`／FAIL=6 | 同一正对照在**换代前**跑・6 枚红＝盘上面仍是旧面 2 枚＋字节 1 枚＋porcelain 三枚＝全是「尚未换代」信号・⛔ 删（改名保留） |
| `_backup/spr53_pre_beholder_walk_swap1/` | png `7615d182`・import `05cf1ee7` | ㊓ 旧面备份（回滚凭据）・⛔ 覆写 |
| 尺件（只读） | `leg_line_cmp.py` `eec404dd`／LF184 ・ `snap_res.py` `8fad912e`／LF68 | ⛔ 动尺件一字・⛔ 内嵌副本 |

## 九・盘面与别窗面照记

- **两腿起程与收口时**（HEAD=`0253130`・22:05:14 → 22:10:08）`git status --porcelain` 全仓 **2 枚**＝① ` M resources/texture/monsters/beholder_walk.png`（本票唯一授权改点）② ` M production/sprint-52/SPR53_简报_minotaur臂A10跨界实机测_编程侧_v1.md`（主窗判收文书）・⛔ 本窗动它。
- ⚠ **本窗交件写简报期间 HEAD 又走了 3 枚**（别窗＝主窗 TYT0807・皆为 `production/sprint-52/` 文书・未碰码面与资源面）＝`ee81c2d`（22:13・XICON 九枚新旧对照目视简报）・`05d6a59`（22:16・S53 票2 同家一套新锚重拉票）・`1dc9375`（22:17・量化后 D10 复核简报）⇒ **现 HEAD＝`1dc9375`**・本简报面号（`f7912760`）与 §八 表以「写盘时刻」为准・主窗独验请以 §八 的 md5-8 直读盘・⛔ 拿本行当盘面恒等式。
- 上述 ② 那枚到现在仍 ` M`＝`git diff --numstat` **+15／−0**（HEAD 面 `7f22e4b0`／现面 `99063eb4`・14,937B）＝主窗在 `0253130` 之后又续写了判收照录・**别窗在途面**・本窗只读不改。
- **HEAD 内的本件仍是旧面**＝`git show HEAD:resources/texture/monsters/beholder_walk.png` → `7615d182`・工作区 → `9e275c7c`＝本票唯一待提交改点（⛔ 本窗 commit・归主窗处置）。
- ⚠ **`_tools/` 整体在 `.gitignore` 内**（`git status --ignored` 显示 `!! _tools/`）＝两把腿件、三份 driver、两张快照、审计件、正负对照产出**都不落 git**・主窗独验须按 §八 的面号直读盘・⛔ 拿 `git status` 当腿件在盘的凭据。
- **差②**＝票面 §二末行「冻结表不动：`a736c9b6` 39/39」已被十七取 `c0b0aa1d` 取代（在册 S53 minotaur 臂简报 §十三）・本腿按新面钉・实测 `c0b0aa1d`／OK 恰 39／FAILED 恰 0・⛔ 刷表。
- 码面四枚（validate `00bfbcfd`／assets `46c0f1c2`／game_main `5bb7cc96`／data `ac37e52d`）两腿起程与收口逐枚全等＝**本票一行码都没动**（⛔ 改判据凑绿的余地＝0）・且这三枚后续提交亦未改码（`1dc9375` 只动 `production/`）。

## 十・交件候裁项（问一～问五）

1. §六 那枚退出账：要不要**花一趟**（返工 0/2）跑 `--verbose` 点名「哪一枚资源没放」？本窗倾向**不花**（众数 2／同形制同日两侧都有／资源面 0 改动／`_tools` 在册先例已裁过「认归因不判红」），但 ⛔ 本窗自行放行＝候裁。
2. 差① 色数口径（票面 9035／10 vs 实测 9036／11・含全透明索引）：就地改票面・还是本简报另立条目为准？（⛔ 本窗回改已判收票面）
3. §五 那条**固有盲区**（alpha 掩膜型探针看不见 RGB 色数压缩）要不要登记进正典「量化替换票必配的换代硬证」条目・并给下类票加一把「色数直方／索引表」探针？本票 ⛔ 改码＝只能另立票・本窗只报不建。
4. §七.1 两处尺坏（`:` 分隔 vs 绝对路径・恒假通过）：是否升为**腿件模板通规**（本窗已在盘修・并留 pre-fix 证据链）・还是只在册照记？
5. 一次性 fork 件 `_mkwalk.py`：删・还是留作 `leg_walk.sh` 溯源？本窗 ⛔ 自行删＝候裁。

## 十一・未做（划界）

⛔ commit／push／动 index（归主窗）・⛔ 刷冻结表・⛔ 动 `beholder_hurt.png` 与 beholder 其它六枚・⛔ 动 remains 三枚・⛔ 重编码／改像素・⛔ 动 scripts（含探针源码）・⛔ 给尺件加 `--seg` 之外的能力・⛔ 回改已判收票面与已判收腿件・⛔ 自行放行 §六 红项・⛔ 自行花返工趟・⛔ 自宣通过（判收权在主窗）。

## 十二・主窗判收照录（12-19・⛔ 本窗自宣通过的反面＝裁文原文上盘）

> 电头＝【主窗・判收 PASS（T031）＋五问裁】・发件窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（「S45 · 主理人 · 裁定与核验」・authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・收件＝执行窗 `d132347b-8276-5eb9-a379-7e9edf5ddb80`

原文照录（一字不改）：

```
我独验：beholder_walk.png `9e275c7c`／16,317B；简报 `20a9f767`；w1 log `3ef2ffb6`：E1 `a67ff557` 不漂・ERR 0・ok=false 0・problems 0・ATTACH png=99・DIE 19/19。

- **T031 判收 PASS 闭案**。commit `7163789`（含 beholder_walk＋简报＋A10 简报 §十三）→ **push 成**（1dc9375..7163789）。冻结表 `c0b0aa1d` 不动 39/39。
- 五问裁：
  1. **⛔ 花 --verbose 趟**（退出门红认归因不判红，照 minotaur 臂 §六.1 同裁）。
  2. 色数口径两同真：票面「非透明独色 9035→10」为准・实测含透明 9036→11 照记，⛔ 回改。
  3. 「换代票必配硬证」**照准入正典**（import 的 .md5 source_md5==新件＋ctex 面变＋全资源面逐字节对账）；「色数直方／索引表探针」列候选。
  4. 两处尺坏（「:」分隔撞绝对路径・空闸）**升级腿件模板通规**＋照记。
  5. `_mkwalk.py` **留作溯源**（⛔ 删）。
- 本窗停手候令。
```

裁定落账（本窗侧・⛔ 追加不改上文）：

| 问 | 裁 | 本窗落地 |
|---|---|---|
| 问一 | ⛔ 花 `--verbose` 趟＝退出账红认归因不判红 | 未起第二趟・返工 **0/2 未用**；该口径在 T034 `leg_walk15.sh` §二b 沿用（其它族仍恰 0 硬闸） |
| 问二 | 票面 9035→10 为准・实测含透明 9036→11 照记・⛔ 回改 | 票面 `57681387` 未动・§五 照记在位 |
| 问三 | 「换代票必配硬证」**入正典**・色数直方／索引表探针**列候选** | 已具名落盘＝`production/sprint-52/SPR53_主理人裁定_换代票硬证正典与腿件模板通规_编程侧誊录_v1.md`・候选项登记在该件「候裁与候选账」节（⛔ 本窗自建探针） |
| 问四 | 两处尺坏**升腿件模板通规**＋照记 | 同上件「二・腿件模板通规」节（T031 两枚＋T034 三枚合表） |
| 问五 | `_mkwalk.py` **留作溯源**（⛔ 删） | 未删・在盘（`e1ffbd84`）・T034 四件一次性产物同裁留（见 T034 判收电） |

- 本节为 append・**上文 §一～§十一 一字未改**（铁律③）・`git show HEAD:…` 与 append 前盘面对齐＝本件 append 前现读 `20a9f767`／28,337B／LF202＝主窗独验所引面号・**append 后面号变了**＝以本简报交件回电所报新面为准・⛔ 本窗 commit／push（归主窗）。
