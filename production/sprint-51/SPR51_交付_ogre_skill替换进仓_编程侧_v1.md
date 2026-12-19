# SPR51・交付・ogre_skill 替换进仓（粉染修后 8 格）（编程侧）v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-19
状态＝🟡 **待判收**（⛔ 本窗自宣通过）・额度⑲ 实花＝**起窗 1 趟**（本腿一趟收口＝`--import` 1 ＋ `--validate` 1・先后串行 ⛔ 叠跑）・**返工 0 趟**（两枚件皆首跑即绿）・自测期修 **3 处**（见 §六 ⚒・皆在首跑成功之前・三处全为**修向更真／更严**）
依据＝主窗 12-19 电「起工令（T024）ogre_skill 替换进仓（粉染修后 8 格）——排 C1（T022）之后或并行自定」＋实施单 `production/sprint-51/SPR51_实施单_ogre_skill替换进仓_编程侧_v1.md`（`3fb8c554`／1,652 B／LF22）§一 §二
排序自定＝**T024 先于 T022**（电文明许「之后或并行自定」）：T024 只动 `resources/`・T022 只动 `scripts/`・两面不相交；且 T022 当时卡在「玩家位置→格」映射的现读空白（§五 ⚒④ 同源问题）
交件面＝**换后活盘** `resources/texture/monsters/ogre_skill.png` 面 **`dcf52c33`**／41,034 B（前态 `3dd89d18`／41,034 B）・**新件两枚**＝`_tools/s51_ogre/swap_ogre_skill.py` `89ff7fdc`／12,773 B／LF270（行前缀 `OGS|`）＋`_tools/s51_ogre/gate_ogre.sh` `501140e1`／14,443 B／LF173（行前缀 `OGG|`）
禁项遵守＝⛔ 动 `ogre_attack.png`（现读仍 `a91343fe`）・⛔ 动 `ogre_combo.png`（现读仍 `2362dd87`）・⛔ 动其它家任何件（整目录逐枚 md5 前后对账＝变化清单恰 `['ogre_skill.png']`・§二）・⛔ 重编码／改像素（全程无色彩转换／无缩放／位深色型不变 RGBA(6) 位深 8）・⛔ 碰 git（HEAD 仍 `ed9794f`・porcelain 全仓 2 枚・scripts 0 枚）・⛔ commit／push／动 index・⛔ 刷冻结表（`60f17bbb`・OK=39／FAILED=0・前后同）・⛔ 裸跑（`guard_instance.sh` rc=0・tasklist 308 行内 godot 匹配 0）・⛔ 叠跑・⛔ 覆写旧 log（TAG=r1・三件 log 皆 ABORT-if-exists）・⛔ 自改判据凑绿・⛔ 合票・⛔ 自宣通过

## 一・替换一枚（㊓ 前态备份＋原子换名＋整目录对账）

| 项 | 前态 | 后态 |
|---|---|---|
| `resources/texture/monsters/ogre_skill.png` | `3dd89d18`／41,034 B／512×64 RGBA／mtime 12-18 16:22:39 | **`dcf52c33`**／41,034 B／512×64 RGBA 位深8 色型6／chunks IHDR/13・IDAT/40977・IEND/0／mtime 12-19 14:11:17 |
| `…/ogre_skill.png.import`（边车） | `626f396f`／961 B／LF40 | `626f396f`／961 B／LF40（**前后逐字节同**・引擎 14:15:23.181 重写但内容未变＝⛔ 我回改） |
| ㊓ `_tools/s51_ogre/pre/ogre_skill_PRE.png` | — | `3dd89d18`／41,034 B／mtime 14:11:17（与活盘前态逐字节同・⛔ 覆写・备份已在盘即 `fail()` exit 9） |

- 手法照在册 `swap_goblin.py` 纪律：拷前双断言（源格八枚 md5-8 合单载表 8/8＋皆 64×64 RGBA；活盘目标 md5-8 `3dd89d18`＋bytes 41,034＋形制 512×64 RGBA）→ 前态快照先落盘 → `Image.new("RGBA",(512,64),(0,0,0,0))` ＋ `sheet.paste(cells[i][2], (i*64, 0))` 行主序 hstack → 临时件 IHDR 断言 → **`os.replace` 原子换名**（⛔ truncate 目标）→ 拷后对脸。
- 拼接所得字节＝活盘字节（内存重 save 逐字节对 ⇒ ✅・`OGS|POST|活盘字节＝拼接所得字节 ⇒ ✅`）。
- **整目录对账（唯一动盘件的机械证）**：monsters/ png 前 99 → 后 99・变化枚清单＝**恰 `['ogre_skill.png']`**・其余 **98 枚逐枚前后同值**；`OGS|verdict|形制=✅・回切文件级=8/8・回切像素级=8/8・唯一动盘件=✅・禁动两家未动=✅`。
- 计数四档（前态与后态皆同＝替换非新增）：monsters png **99**・边车 **99**・`*_remains.png` **3**・全仓 png **201**。

## 二・回切自证（两条账・8/8 ＋ 8/8）

把新件切回八枚 64×64・逐枚对两条账：**① 文件字节 md5-8**（切回件 vs 源格件）・**② raw RGBA md5**（像素级・切回 tile vs 源格 tile）。

| 格 | 文件级（切回＝源） | 像素级（新＝源・raw RGBA md5-8） | 与前态该格差像素枚 | 最大单通道差 |
|---|---|---|---|---|
| q1 | ✅ `c0ef6813`＝`c0ef6813` | ✅ `c80f57a0` | 5 | 30 |
| q2 | ✅ `2b35bad4`＝`2b35bad4` | ✅ `db171b01` | 4 | 78 |
| q3 | ✅ `eb8afe74`＝`eb8afe74` | ✅ `459d54f1` | 2 | 40 |
| q4 | ✅ `d60d99da`＝`d60d99da` | ✅ `acafacfe` | 21 | 97 |
| q5 | ✅ `df42812a`＝`df42812a` | ✅ `f73d8f9a` | 39 | 75 |
| q6 | ✅ `2bd1e4d6`＝`2bd1e4d6` | ✅ `291ab169` | 23 | 67 |
| q7 | ✅ `8c9ca3fc`＝`8c9ca3fc` | ✅ `daf3d71f` | 36 | 66 |
| q8 | ✅ `2402b72b`＝`2402b72b` | ✅ `48299b8c` | 17 | 57 |

⇒ **文件级 8/8 ＋ 像素级 8/8**（实施单 §二「逐格 8/8 与 cells 字节等」两条账皆达）。
- 文件级可达的理由＝PIL 13.0.0 对本批 cells 的 PNG 往返**逐字节恒等**（编码器默认参数确定）⇒ 切回件能与源格件**按文件字节**对，不止按像素对（本票比 goblin 那趟多的一道自证）。
- 差像素枚合计 **5+4+2+21+39+23+36+17＝147**＝恰合票面「美术窗修件（rebuilt **147 px**・三阈复扫 0）」⇒ 见 §五 ⚒①。

## 三・门控 1 腿（`--import` 真跑 ＋ 标准 ENVBASE 全套件）

母本＝`_tools/s47_goblin_swap/gate_goblin.sh`（`--import` 段形制）＋`_tools/s51_beholder/SPR51BH__reg_leg.sh`（标准回归腿・`fp9`／九段闸／METRIC 行形制）・两件皆已判收・本窗**只现读⛔ 动**。

**闸**：`guard_instance.sh` rc=0・`tasklist` 全表 308 行内 godot 匹配 **0**＝盘上无实例・沙箱 `APPDATA`／`LOCALAPPDATA` 已导（`_tools/s51_ogre/appdata/SPR51OG_gate`）。

**腿 1・`--import`**（14:15:08→14:15:27・⛔ 叠跑・本腿先）
- **rc=0**（实施单 §二期望②）・log `logs/SPR51OG__importr1.log` `9aa6d0f4`／19,395 B／LF237・ERROR 行 18・reimport 行 75。
- 18 条 ERROR 逐条归因（⛔ 未解释项）＝6 条 WAVE-not-PCM ＋ 6 条 `f.is_null()` ＋ 6 条空资源（皆 `bgm_*`・指向 `production/sprint-41/audio_preview/`）＝**在册既有类**（goblin 那趟同形・⛔ 本票所能解释范围外即停报・此处无）。
- `ogre_skill` 当日重导件现读＝`.godot/imported/ogre_skill.png-a81db36e511751a356c5c09c044d3d9e.ctex`（33,026 B）＋`.md5`（91 B）＠14:15 ⇒ 该贴图**确在本腿被重导**。
- 源字节未被引擎动：重导后 `ogre_skill.png` 现面仍 **`dcf52c33`**。
- 边车前后 `626f396f` → `626f396f`＝同（文本 ⛔ 动 ✓）。

**腿 2・标准 ENVBASE 全套件**（14:15:28→14:16:38・`RULER=9000`・`--quit-after 9000 -- --validate`・rc=0）
- log `logs/SPR51OG__fullr1.log` `9b841b40`／117,450 B／LF1067・driver `logs/SPR51OG__gater1.driver.txt` `fb427337`／7,132 B／LF40・guard `logs/SPR51OG__guard_r1.txt` `c24c4859`／194 B／LF2。
- ENV（⛔ `SMOKE_ACT_TRIG`）＝`SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=9000`。

| 期望（实施单 §二） | 实测 | 判 |
|---|---|---|
| ③ `[ERR]`=0 | `^[ERR]` 行首 **0**・含 `[ERR]` **0**・`SCRIPT ERROR` **0**・`Parse Error` **0**・`UNEXECUTED` **0**・`红=非零` **0**・`ok=false` **0**・`判=红` **0**・ACT 行 **0**・红条非零 **0**・seed 钉住 2 | ✅ |
| ③ `problems=0` | problems 行枚=1・逐字 `[SMOKE] validate problems=0` | ✅ |
| ③ E1 `a67ff557` 不漂 | **E1=`a67ff557`**・漂=**0** | ✅ |
| ③ 九段 checked==declared | 段枚=**9**・不符枚=**0**・自证 rc=**0**・done 行枚=**9**（⛔ +ACT） | ✅ |
| ③ ATTACH `png=99` | P4 逐字 `png=99 base=21 walk=18 idle=18 die=18 hurt=6 attack=5 combo=5 skill=5 orphans=0 不在名单的基帧=(无) remains=3 配OK=3`・done `checked=11 declared=11 failed=0 png=99 ids=37`・P4 含 `png=99` 枚=**1** | ✅ |
| ④ png 99 不变・remains 3 不动 | 盘上 png 99／边车 99／remains **3**／全仓 png 201・P4 `remains=3` 命中 1・P2 `ogre:512x64=8格` ✅（换件后仍 8 格） | ✅ |
| 沙箱有效 | 真档 `…/app_userdata/test_1` 内新于起程文件 **0** 枚・沙箱条目 3 | ✅ |

- `^ERROR` **1** 枚・原文（:1066）`ERROR: 2 resources still in use at exit (run with --verbose for details).`＝**在册既有项**（`SPR51BH__regr1.log`／`SPR51D__regd1.log`／`SPR51D__regd2.log` 三腿各 1 枚・现读坐实）⇒ 非本票新增・非未解释项。
- `WARNING` **22** 枚（非门・只情报）＝`[SN-XICON-FALLBACK]` 21（key=clock×5・diamond×3・cards×3・book×3・face×2・ears×2・bomb×2・boots×1）＋`ObjectDB instances were leaked at exit` 1；对照 beholder r1＝5+1=6・die d1=9・d2=5 ⇒ **同族**・枚数随每跑取 icon 次数抖。族抖枚属在册已记现象（S51-2 交付 §一 补正：跨票腿 8 族抖枚・`SMOKE-DOOR`／`SMOKE-STALL`／`SMOKE-RESIDUE` 等）⇒ ⛔ 本腿不据 WARNING 下任何断言。

## 四・「无新增红」的断言面（用在册新尺・只读现成日志・⛔ 起引擎）

尺＝`_tools/s51_beholder/leg_line_cmp.py`（S51-2 交付件・现读自证面 **`eec404dd`**／9,204 B／LF184・⛔ 本窗动它・只运行）
对照＝基准 `SPR51BH__regr1.log`（beholder r1・同 ENVBASE・同 `RULER=9000`・同 seed 12345）vs 现腿 `SPR51OG__fullr1.log`：

- **硬门不等＝0**・覆盖族＝2・`LLC|VERDICT|合（覆盖>0 ＋ 逐族多重集全等 ＋ E1 两腿相等＝a67ff557）`・**rc=0**。
- **FP 族** 3/3・不等项 **0**・子标签种枚 2/2・分布 `floor=1×2・floor=2×1` 全等。
- **ATT 族** 49/49・不等项 **0**・子标签种枚 10/10・分布 `P1×1・P2×1・P3×1・P4×1・P5×38・P6×1・P7×3・P7结论×1・P8×1・done×1` 全等 ⇒ **含 `ogre:512x64=8格` 那一行**：换件后 ATTACH 族读数与 beholder 换代前**逐字同**（多重集口径・与行序无关）。
- **E1** 两腿皆 `a67ff557`（且皆等于须值）。
- 情报④（逐行口径可信度自证）：两族逐行位置不等枚 **0**・行序全等 **是**・行数相等 **是** ⇒ 这两族本次逐行对照亦不会假红；整件行数 **841 vs 1066（净 +225）** ⇒ ⛔ 据整件逐行下结论（同 S51-2 §一 补正：假红全来自族外行数漂移后的错位配对）。

## 五・自曝与附带发现（四件・全留盘可复核；⛔ 未解释项・⛔ 自裁）

- ⚒① **147 px 落在八格・不只 5–8 格**：票面记「ogre_skill 5–8 格亮品红碎斑（135 px）」，但实测**八格皆与前态有差**（5／4／2／21／39／23／36／17＝147）。总数恰合「rebuilt 147 px」，但**分布**与「只 5–8 格被修」不合 ⇒ 前 4 格亦被重编过（改动很小但非零）。旁证（只读现成盘）：`.godot/imported/` 里 `ogre_skill_q1..q8` **每格各存两份 ctex**（两套不同内容哈希・如 q1 `9716e205…` 4,822 B 与 `f3c071bf…` 4,802 B・字节数不同＝源字节不同）⇒ cells 源件确曾被重建过一次。如实报・分布归因（美术窗是否整批重导）**⛔ 本窗自裁**。
- ⚒② **「135 px 亮品红碎斑」未受核**：我在前态件与新件上各试三种品红阈值（高 R 高 B 低 G／含容差／仅亮品红），命中**皆 0** ⇒ 无法复现该数。可能口径不同（阈值／是否含暗品红／是否按 tile 计）。⛔ 自裁 ⇒ 报主窗「**未受核**」（照裁 F 口径）。
- 🔴 ⚒③ **㊓ 备份件被引擎导入・且边车备份被引擎生成件覆盖**（本票最该记的一条）：`_tools/s51_ogre/pre/ogre_skill_PRE.png` 位于 `res://` 下，`--import` 腿把它一并导进 `.godot/imported/`（`ogre_skill_PRE.png-1b4eaeac….ctex` 33,602 B ＋ `.md5` 91 B ＠14:15），并**为它生成了一份边车**，覆盖了我 swap 件在 14:11 写下的那份「活盘边车备份」——现读坐实：`pre/ogre_skill_PRE.png.import` mtime 14:11 → **14:15:23.228**・966 B・`63fe7237`・内容 `source_file="res://_tools/s51_ogre/pre/ogre_skill_PRE.png"`、`uid="uid://d4fv2r8eexwu1"`（＝引擎生成件・⛔ 我那份拷贝）。
  - **影响面（已核・可收口）**：**png 备份完好**（`3dd89d18`／41,034 B／mtime 14:11:17 未变＝㊓ 本体成立）；活盘边车的前后证据**不依赖**那份备份（gate PRE 段现读 `626f396f` → IMPORT 段现读 `626f396f`・同）⇒ §三 结论不受影响。
  - **不进仓**：`git check-ignore -v` 坐实 `.gitignore:6:_tools/`・`.gitignore:2:.godot/` ⇒ 两者皆受忽略；porcelain 全仓仍 **2 枚**（` M resources/texture/monsters/ogre_skill.png` ＋ `?? production/sprint-51/SPR51_实施单_…v1.md`）未因副作用增枚。
  - **同类副作用在册**：goblin 那趟 RUNLOG 已记同形（㊓ 备份落在 `res://` 下就会被导）。⇒ 若主窗要杜绝，㊓ 备份须落 `res://` **外**（如仓外临时目录）；⛔ 本窗自改纪律・报主窗裁。
- ⚒④ **本票未触碰的 T022 同源空白（情报・非本票射程）**：全仓 `scripts/` 与 `_tools/spr51_break/*.gd` 内 `local_to_map`／`map_to_local` 命中 **0** ⇒ 现无「玩家位置→格」映射可借。T022（C1 破坏产物代价）若要判「玩家是否站在破坏产物格上」须先解这一空白。本票 ⛔ 越界处理・只报。

## 六・自测期修 3 处（皆在首跑成功之前・全为修向更真／更严）

- ⚒a `swap_ogre_skill.py` 表头路径打印误写 `CELLD`（`NameError` 崩溃・首跑即撞）⇒ 改 `CELLDIR`。
- ⚒b 回切判定 `f_ok` 残留一段形近误写（引用了不存在的属性）⇒ 收为 `f_ok = (m8b(cb) == CELL8[i])`（＝文件级账的正身）。
- ⚒c `ok_face` 原判据 `md5of(DST)[:8] == m8b(ab)` 是**空心**（拿同一份文件比自己）⇒ 换为「活盘字节 == 内存重 save 字节 ＋ IHDR 形制合」（真断言）。
- 三处皆 ⛔ 计入「为凑绿改判据」：a／b 是修崩溃与误写，c 是**把空心换成有内容**。引擎趟数如实报＝**2 趟**（`--import` 1 ＋ `--validate` 1）・swap 件 `run` 模式**真跑 1 次**（`logs/swap__r1.log` `b1b7cf66`／5,414 B／LF45）。

## 七・未做与待裁（⛔ 自宣通过）

1. **判收权在主窗**：本窗只交实测数与面号・⛔ 自宣通过。
2. ⛔ commit／push／刷冻结表／动 index（照电令「我十四取」）：HEAD 仍 `ed9794f`・冻结表 `60f17bbb`（OK=39／FAILED=0・前后同・实施单 §二「冻结表只含 scripts → 预计不动」已现读核）。
3. §五 ⚒①（147 px 分布）／⚒②（135 px 品红未受核）／⚒③（㊓ 备份落点是否要移出 `res://`）三件**待主窗裁**；⚒③ 若裁「要移」，属纪律变更・⛔ 本窗自改。
4. 新尺 `leg_line_cmp.py` 本票**只运行未接入任何腿**（gate 腿未接它）；接不接、接哪条腿＝主窗裁（照 S51-2 §四 1）。
5. T022（C1 破坏产物代价）尚未动工・`scripts/game_main.gd` 现面仍 `8d528c5a`／562,701 B／LF11261（porcelain scripts **0** 枚坐实）；本窗做完 T024 交件即候令。