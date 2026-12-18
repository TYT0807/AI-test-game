# SPR50 交件・三动作首件进仓（素材面）＋Boss 参考留档・编程侧 v1

- 票＝`production/sprint-50/SPR50_实施单_三动作首件_进仓接线_编程侧_v1.md`（面 `69f2dc06`）
- 额度＝起窗 **1/1 用满** ＋ 返工 **1/2 用 1**（余 1 留主理人裁）
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`
- 交件对象＝主理人窗 sessionId `b3c66b12-5d11-5b60-ad3e-12e36661b632`・sessionRef{authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`・sessionId `b3c66b12-5d11-5b60-ad3e-12e36661b632`}
- 判收链＝本窗交件（带 session 全串＋实测数）→ 主理人独验 → 判收 → **主理人刷冻结表＋push**（⛔ 本窗刷表・⛔ 本窗 git 写）

## §零・结论

票 §一（三枚 512×64 条带进仓＋边车）与 §二（Boss 参考三件留档）**全数落盘、全数对上面**；全套件 `problems=0`・`^[ERR]=1`・E1 指纹 `a67ff557` 不漂。那 1 枚 `[ERR]` ＝ 起工前已预知并写进腿头注的 **P4b 红**（三枚新 png 的 stem 不在 `Assets.MONSTER_NAMES`），**恰票 §三 预设的处置＝停报・⛔ 自改断言** ⇒ 本件即该停报，随 §H493 回电一并送主窗。

## §一・落点表（三枚条带・`resources/texture/monsters/`）

| 件 | bytes | md5-8 | sha256-8 | 尺寸 | mode |
|---|---|---|---|---|---|
| `ogre_combo.png` | 40186 | `2362dd87` | `5403f269` | 512×64 | RGBA |
| `ogre_attack.png` | 34003 | `a91343fe` | `de032a9a` | 512×64 | RGBA |
| `ogre_skill.png` | 41034 | `3dd89d18` | `23f4a045` | 512×64 | RGBA |

- 拼法＝cells `q1..q8` 行主序 hstack → 512×64 RGBA（与同目录 `ogre_walk.png` 同形制）；格径 64 ⇒ 满足 `assets.gd:189-212` `strip_cell()` 的 `w % h == 0 and w/h >= 2`（512/64＝8）。
- png 枚 84 → **87**・边车枚 84 → **87**（边车由 `--import` 段生成・非本窗手写）。
- ⛔ 未覆写任何既有件（起工前目标三件与其边车皆不在盘＝腿头已核）。

## §二・边车表（`--import` 生成・三枚）

| 件 | bytes | md5-8 | uid | `source_file` | `compress/mode` |
|---|---|---|---|---|---|
| `ogre_combo.png.import` | 961 | `bcb65bae` | `uid://cxnxoutdtgjai` | `res://resources/texture/monsters/ogre_combo.png` | 0 |
| `ogre_attack.png.import` | 964 | `048c17b1` | `uid://ctgqwqf4u2xqw` | `res://resources/texture/monsters/ogre_attack.png` | 0 |
| `ogre_skill.png.import` | 961 | `626f396f` | `uid://d4fv2r8eexwu1` | `res://resources/texture/monsters/ogre_skill.png` | 0 |

三枚皆 `importer="texture"`・`type="CompressedTexture2D"`・`vram_texture=false`・`dest_files` 各指向 `.godot/imported/ogre_X.png-<hash>.ctex`（原文全 dump 见返工 driver §Ⓐ2）。

## §三・自证三重（对终面表 `d7a3955f`・6358B）

| 证 | 结果 | 量具 |
|---|---|---|
| ① 逐格对表（位置键 `cell_qN`・md5-8＋sha256-8＋bytes＋IHDR＋mode **五项**全核） | **24/24 符・不合=0** | `SPR50F3__build.py`（起工腿）＋`SPR50FA__audit.py`（返工重算） |
| ② 内存重拼全画布 raw == 盘上条带 raw | **3/3 全等**（各 131072B） | 返工腿补的第三重（起工腿无此证） |
| ③ 回切逐格 raw RGBA 字节全等 | **24/24・不合=0** | 起工腿＋返工腿各一遍 |

- ③ 用 `tobytes()` 比像素而**不**比重编码 md5：PNG chunk 差异会让逐格 md5 假红（起工前已判明）。
- 返工腿为**只读**件（零写盘・零引擎）：三枚条带已在盘 ⇒ ⛔ 重拼，故只重算不重建。

## §四・`--import` 与 18 枚 ERROR 归因

- `--import` **rc=0**・16:22:42→16:23:00（18s）・log 45709B/LF600。
- 该 log 内 `ERROR|FAILED` ＝ **18 枚**，去重后全为音频存量：`Format not supported for WAVE file (not PCM)` ×6・`Condition "f.is_null()" is true` ×6・`Can't save empty resource … bgm_{overworld,outlaw,finale}.wav-*.sample` ×6。
- **与本票无关的独立证**：涉 `ogre`/`.png` 枚＝**0**；三枚新边车触错枚＝**0**；同项目 8 份既往 import 腿日志（`s47_closeout`／`s47_goblin_swap` base+post／`s47_wire17` base+r2+r3+post／`s47_wire4` base）同类枚**皆为 18** ⇒ 18＝长期存量基线，非本票引入。

## §五・全套件实测数（`SMOKE` 全家桶・同 §H500 主腿 env 族）

- 唯一变量＝新增 3 枚 png＋3 边车（⛔ 未动 scripts／未动既有 resources）。
- `RUN rc=0`・16:23:01→16:24:10（69s）・gate log 112176B/md5-8 `5954ec07`/LF900。
- 绝对闸：`problems=[SMOKE] validate problems=0` ✓・`^[ERR]`＝1・含 `[ERR]`＝1・`SCRIPT ERROR`＝0 ✓・`Parse Error`＝0 ✓・`UNEXECUTED`＝0 ✓・`SPR50-BG. rule=` 载入失败＝0 ✓・`红=非零`＝0 ✓。
- E1 指纹＝**`a67ff557`**（与 §H500 主腿／基线**同值不漂**）・指纹行 3 枚。
- `[SMOKE-ATTACH] done checked=11 declared=11 failed=1 png=87 ids=37`。
- `[SMOKE-ATTACH] P4 png=87 base=24 walk=18 idle=18 die=18 hurt=6 orphans=0 不在名单的基帧=ogre_attack, ogre_combo, ogre_skill remains=3 配OK=3`。
- `[ERR]` 按臂计数＝`1 attach`（其余臂零红）。
- HOLD 参考面（vs §H500 主腿 `SPR50BG__gate.log`）：本腿盘上多 3 枚 png＝**不同口径**，起工腿已标注「⛔ 本腿不拿此当判据」；主证仍是上面那批绝对闸＋E1 不漂。

## §六・唯一红＝P4b・预知红兑现（票 §三 停报项）

原文（返工腿以修好量具重印・起工腿此段被 `sed` 引号缺陷吃空）：

```
[ERR] attach: P4b 盘上基帧 png 不在 MONSTER_NAMES（隐形件＝零装载点或错名）：ogre_attack, ogre_combo, ogre_skill
ERROR: [attach] P4b 盘上基帧 png 不在 MONSTER_NAMES（隐形件＝零装载点或错名）：ogre_attack, ogre_combo, ogre_skill
```

- 归因＝`scripts/validate.gd:1510-1567` 的 ATTACH 后缀分类只认 `_walk/_idle/_die/_remains/_hurt`，`ogre_combo/ogre_attack/ogre_skill` 三者落进 `base_pngs`，再被 `:1647-1655` 的 P4b 拿去对 `Assets.MONSTER_NAMES` ⇒ 必红。
- 起工腿**开工前**已把这条写进腿头注（「预知红…必出 `[ERR]`・本腿照跑照量照归因」），故这不是新发现，是兑现。
- **处置＝照票 §三 停报**：⛔ 自改断言・⛔ 改判据凑绿・⛔ 动 `assets.gd`／`validate.gd`（两件皆在 ⛔ 动名单，且 `assets.gd` 冻结面须走 §H498 手续）。修与不修、怎么修，候主理人裁（提案见 §十一）。

## §七・零面漂证（返工补测＋量具缺陷全披露）

起工腿**没测成**「84 枚既有件零面漂」——量具坏，非数据坏。三处缺陷与修法：

| # | 缺陷 | 后果 | 修法与补测结果 |
|---|---|---|---|
| ① | 起工腿快照用 `md5sum "$MD"/*.png \| sed 's@.*/@@'`，而 md5sum 输出是「哈希␣␣路径」，贪婪 `sed` 连哈希一起删 | 四份快照件「列有哈希=0」⇒ `snapdiff` 报 `既有=0・新增=0`（假空） | 改 `cd "$MD" && md5sum …`（名字已是 basename）；**起工前快照改由 git 重建**（`git show HEAD:<path> \| md5sum`）⇒ `png 面=既有=84・面漂=0・消失=0・新增=3`・`边车面=既有=84・面漂=0・消失=0・新增=3` |
| ② | 4 处 `sed 's@^@  \|'` 漏尾 `@`（driver 内 `unterminated` 报错 6 枚） | `[ERR]` 原文／`^ERROR` 原文／边车 `source_file=` 三段被吃空（**计数本身有效**） | 返工腿重印（见 §六・§二），计数与原文双出 |
| ③ | 返工第一跑没剥 GNU md5sum 在 Windows 给二进制件加的 `*` 模式符（`hash *name`） | `snapdiff` 把 84 枚全判成「面漂＋消失」＝**假红**；`od -c` 坐实两侧哈希逐字同（`0007d22e…` 等） | 第二跑以 `awk '{n=$2; sub(/^[*\\]/,"",n); …}'` 归一 ⇒ 全绿；raw 留档作缺陷证 |

- 零面漂的**独立第二证**（不依赖我的快照量具）：`git ls-files -m resources/texture/monsters` ＝ **0 枚**・`git status --porcelain` 该目录只有 **6 枚 `??`**（三 png＋三边车）、零 ` M `。
- 该 git 证的合法性前提也测了：`git diff --name-only f570aa7 HEAD -- resources/texture/monsters` ＝ **0 枚** ⇒ HEAD 内 84 枚内容＝起工前内容，基准未换。
- 返工两份 driver **留档不覆**：`SPR50FA__audit.driver.txt`（15204B・第一跑・含缺陷③假红）／`SPR50FA2__audit.driver.txt`（13562B・LF207・md5-8 `79d90d89`・第二跑・全绿）。第二跑自拒覆写也测到了：重跑第一份 driver 名 ⇒ `rc=3・⛔ 覆写`。

## §八・§二・Boss 参考三件留档（`production/sprint-50/boss_ref/`・⛔ resources）

| 家 | trial | 源面 | 落盘面 | 票面 | 判定 |
|---|---|---|---|---|---|
| prism | T84 | `2a1ec6a9` | `2a1ec6a9` | `2a1ec6a9` | ✓ |
| molten | T87 | `439ad822` | `439ad822` | `439ad822` | ✓ |
| abyss | T89 | `dc6ebc73` | `dc6ebc73` | `dc6ebc73` | ✓ |

- 三件皆 1024×1536・RGB・sha256-8 分别 `754b683c`／`08cd3f5f`／`7528e13f`；bytes 2924870／2780577／2804025。
- 留档枚＝**3** ✓・留档内边车枚＝**0** ✓（留档不是仓）・`resources` 内 `*RAW_gen_TRIAL*` 枚＝**0** ✓（⛔ 进 resources）。
- 拷贝用 `cp -n`（⛔ 覆写）＋落盘后逐件复面。

## §九・卫生与禁项自证

- `scripts` 新于起程＝**0**・`resources` 新于起程＝**6**（＝三 png＋三边车，清单逐枚对上）・真档 `app_userdata/test_1` 新于起程＝**0**。
- 六码面（`game_main` `3578bc3a`／`validate` `b42bd213`／`slug` `0957977b`／`assets` `78130bb6`／`data` `ac37e52d`／`menu` `e2cf2958`）起工与收工**零漂** ⇒ 本票零写码。
- `project.godot` ＝ `eed0440a`（未动）・冻结表**未刷**（现面 `3b6eb057` 系主窗所刷・见 §十）・`godot` 进程收工＝**0**・沙箱＝`_tools/s49_hurt/appdata/SPR50F3`（`guard_instance.sh` rc=0・⛔ 裸跑・⛔ 叠跑皆守住）。
- ⛔ git 写：本窗全程零 `git add/commit/push`；`git` 只用于只读取证。

## §十・过期基准归因（起工腿两条期望值已不合现盘・⛔ 自改判据・只报事实）

| 项 | 起工腿期望 | 现盘实测 | 归因 |
|---|---|---|---|
| 冻结表面 | `1c7e5fcd` | **`3b6eb057`** | 主窗提交 `f8855ce`（12-18 15:08）「S50 背景接线（裁甲）判收：game_main `3578bc3a`＋**冻结表六取 `3b6eb057`（39/39）**＋S50 文档入库」⇒ 与本窗 §H500 交件面逐字对得上，是主理人合法刷表，非违规 |
| `git HEAD` | `f570aa7` | **`1ab9dfa`** | `f8855ce`（判收）＋`1ab9dfa`（16:03 文档批：蒸馏残余缺口建议／补槽提案／重拉复验终面＋票面余四票入库） |
| tracked 改动 | 「只 `scripts/game_main.gd`」 | `production/sprint-50/SPR50_重拉复验表终面_v1.md` | `game_main.gd` 已被 `f8855ce` 提交入库 ⇒ 旧期望过期；现该件 tracked-modified＝**主窗在改**，⛔ 本窗不碰 |
| 冻结表内本票三枚 | — | **0 枚**（未收） | 待主理人判收后刷；表内 `game_main` 行现为 `3578bc3ac1ef119feb3dd7ebf07f22c5` |
| 未跟踪枚 | — | 9・其中本票新增 **7** | 7＝三 png＋三边车＋`production/sprint-50/boss_ref/`（git 把整目录记一枚 `??`） |

## §十一・接线另票提案（⛔ 本票未做・候裁）

票 §一明令「接线（attack／combo／skill 播放入口）另票」⇒ 本窗**一行播放代码都没动**。要让那 1 枚 P4b 红转绿，需主理人在接线票里二选一（或另裁）：

- **甲・登记 stem**：把 `ogre_combo`／`ogre_attack`／`ogre_skill` 加进 `Assets.MONSTER_NAMES`，并给三者配 `row_id`／fps／loop（终面表已给：combo `row_id=5`・fps 16.0・loop=false／attack `row_id=4`・fps 12.0・loop=false／skill `row_id=6`・fps 16.0・loop=false）。动的是 `assets.gd`（⛔ 冻结面・须走 §H498 手续）。
- **乙・加后缀类**：在 `validate.gd:1510-1514`／`:1566` 的后缀分类里立 `_combo`／`_attack`／`_skill` 三类，使它们不再落进 `base_pngs`。动的是 `validate.gd`（判据件・⛔ 自改断言禁区，须主理人明示授权）。
- 另注：64 格代条带需 `monster_display_scale` 的 0.5 补偿（`assets.gd:189-212` 明载「⛔ 写死」），接线票须自带该换算；且 `SPR50_动作名册扩编方案_v1.md`（`b06bb6c6`）§三已定「attack／combo／skill＝特例不立・名册扩编另票」「本批只立单段」——本窗这三枚正是**单段 8 格**，与该名册方案不冲突，但**名册扩编本身仍归那张票**，⛔ 本窗挪用。

## §十二・待裁项（承接・非本票新账）

1. E1 口径：本窗实测恒 `a67ff557`，票面曾引 `f8f948ff` ⇒ 候主理人定口径（只报不改）。
2. §H500 的实机目视验收与冻结表是否已终态（`f8855ce` 似已判收・候确认）。
3. 批2 余项：knight idle 8 格／`knight_hurt.png` 留撤／§H446 措辞／回环对夹具。
4. ogre 单帧 ~7ms 在 0.90 deadline 下的余量。

## §十三・面次台账

| 件 | 面 |
|---|---|
| 票 | `69f2dc06` |
| 终面表 | `d7a3955f`（6358B） |
| 起工腿 driver／gate／build／import | `3ec751de`／`5954ec07`（112176B・LF900）／`234a7e21`（1140B）／45709B・LF600 |
| 返工腿 driver 第一跑／第二跑 | `SPR50FA__audit.driver.txt`（15204B・缺陷③假红留档）／**`79d90d89`**（13562B・LF207・全绿） |
| 三枚条带 | `2362dd87`／`a91343fe`／`3dd89d18` |
| 三枚边车 | `bcb65bae`／`048c17b1`／`626f396f` |
| Boss 参考三件 | `2a1ec6a9`／`439ad822`／`dc6ebc73` |
| 六码面（零漂） | `3578bc3a`／`b42bd213`／`0957977b`／`78130bb6`／`ac37e52d`／`e2cf2958` |
| `project.godot` | `eed0440a` |
| 冻结表（主窗刷・本窗未动） | `3b6eb057` |

- 另披露：本票**第一次起腿在动工前即死**（外层重定向目标 `_tools/spr50_first3/logs/` 当时尚不存在 ⇒ `No such file or directory`・rc=1）。当场核了零效果（monsters 仍 84・目标三件不在盘・无引擎起过），`mkdir -p logs` 后重跑；该次**未计入起窗额度**（起窗 1/1 记在成功那跑上）。