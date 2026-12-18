# SPR50 交件・三动作接线（validate 乙案＋assets 三槽・双腿＋槽面腿）・编程侧 v1

- 票＝`production/sprint-50/SPR50_实施单_三动作接线_编程侧_v1.md`（面 `b0c647cf`）・依据＝§H509 裁乙。
- 额度＝起窗 **1/1 用满**（双腿一次成绿）＋ 返工 **1/2 用 1**（只补槽面腿・双腿未重跑）。
- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`
- 交件对象＝主理人窗 sessionId `b3c66b12-5d11-5b60-ad3e-12e36661b632`・sessionRef{authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`・sessionId `b3c66b12-5d11-5b60-ad3e-12e36661b632`}
- 判收链＝本窗交件（带 session 全串＋实测数）→ 主理人独验 → 判收 → **主理人刷冻结表＋push**（⛔ 本窗刷表・⛔ 本窗 git 写）

## §零・结论

硬序 ①②③ **全数落地、全数对上票 §三**。两腿各自 `rc=0`・`^[ERR]=0`・`含[ERR]=0`・`problems=0`・`SCRIPT ERROR=0`・`Parse Error=0`・`UNEXECUTED=0`・`红=非零枚=0`・**P4b 红枚 0（乙案生效・§H507 那枚预知红转绿）**・`[SMOKE-ATTACH] P4 png=87 base=21 … attack=1 combo=1 skill=1 orphans=0 不在名单的基帧=(无)`・`done checked=11 declared=11 failed=0 png=87 ids=37`（failed **1→0**）・E1 指纹 `a67ff557` **不漂**。churn 两把尺**未归类=0/0**・HOLD 恒等面两腿全 ✔・C↔P 互证 13 项除两处 by-design 单向臂外全等。

槽面（票 §三 点名面）另件机读＝**PASS**：ogre 三槽存在・帧数 8・fps attack 12.0／combo 16.0／skill 16.0・loop=false・格径 64・帧高 64；**无件家三槽不存在**（不注册槽 60＝63−3）。

🔴 全程唯一红出自**我自己的量具**（第三腿探针），非生产码・非断言・非素材——三处缺陷与处置见 §六。⛔ 未改任何判据凑绿（`Dev.check` 增删枚=0 自证见 §二）。

## §一・面次与改动面（硬序自证）

| 件 | 改前 | 改后 | 尺寸/行 | 本票授权 |
|---|---|---|---|---|
| `scripts/validate.gd` | `b42bd213` | **`8f91886b`** | 185556B／LF3338／CR0 | 票 §一（乙案・仅后缀分类） |
| `scripts/assets.gd` | `78130bb6` | **`ccd34a3a`** | 41525B／LF849／CR0 | 票 §二（新槽） |
| `scripts/game_main.gd` | — | `3578bc3a` 未动 | 560591B／LF10985 | ⛔ |
| `scripts/slug.gd` | — | `0957977b` 未动 | 52688B／LF1285 | 播出入口＝另票（§四） |
| `scripts/data.gd` | — | `ac37e52d` 未动 | 48586B／LF835 | ⛔ 动 |
| `scripts/menu.gd` | — | `e2cf2958` 未动 | 53027B／LF1238 | ⛔ |
| `project.godot` | — | `eed0440a` 未动 | 1280B／LF52 | ⛔ |
| `production/sprint-21/SPR21-FROZEN.md5` | — | `3b6eb057` **未刷** | 2084B／LF39 | ⛔ 主理人刷 |

`git diff --stat`＝`2 files changed, 34 insertions(+), 2 deletions(-)`（assets 19+/0−・validate 17+/2−）。

## §二・① validate.gd 乙案（四处・⛔ 动其它断言・⛔ 动 P4b 判据式本身）

改点全落 `:1510-1514` 后缀分类段与其报表行，**不碰判据式**：

1. 三枚常量后缀键（紧接 `_AT_SUFFIX_HURT`・与五枚同族同段）：`_AT_SUFFIX_ATTACK := "_attack.png"`／`_COMBO`／`_SKILL`。
2. 三只桶（紧接 `var hurt_pngs`）：`attack_pngs`／`combo_pngs`／`skill_pngs`。
3. 分类链三支 `elif s.ends_with(_AT_SUFFIX_*)` 插在 `else: base_pngs.append(s)` **之前** ⇒ 三枚不再落进 `base_pngs` ⇒ P4b（遍历 `base_pngs` 比对 `MONSTER_NAMES`）自然归零。**P4b 判据式本体逐字未动。**
4. P4 报表 `print` 行加 `attack=/combo=/skill=` 三字段（**本票唯一删改行＝这两行 print・非断言**）。

自证（driver `W3|DIFF|` 段）：

- 删改行原文枚=2 ＝ 上表第 4 点那两行（逐字附在 driver:19-21）・⛔ 断言行、⛔ 四支行。
- `Dev.check` 增删枚=**0**（须0）・`_AT_DECLARED`（=11）增删枚=**0**（须0）⇒ 未立新规、未改判据。
- 新增行内 `0.5`／`32.0` 枚=**0**（须0）＝显示尺度未写死。

## §三・② assets.gd 三动作段（照 hurt 同形・两处＋19/0−）

1. **`MONSTER_ACTION_FPS := {"attack": 12.0, "combo": 16.0, "skill": 16.0}`**（`:118-122`）＝三动作 fps **单一出处**・来源＝终面表 `d7a3955f`（combo T90 row_id5・attack T94 row_id4・skill T95 row_id6・三件皆 loop=false）。
2. **三动作段**（`:279-292`・hurt 段之后、`_cache[key] = f` 之前）：对 `["attack","combo","skill"]` 逐一 `_monster_attach(name, act)` 现读 → `strip_cell()` 现读格径 → 现算 rects → `_add_anim(f, strip, act, rects, MONSTER_ACTION_FPS[act], false)`。**有件才注册、无件＝不注册该槽**（同 hurt 现例）・形制不合＝`push_warning` 不注册（⛔ 单帧回落・⛔ 降级切法・⛔ 写死格数）。

自证：`assets.gd` 内 hurt／walk／idle／die 四支的删改枚=**0**（driver `W3|DIFF|`・+19/0− 即全新增）⇒ 票 §二「⛔ 动 walk/idle/die/hurt 四支逐字」成立。64 代显示尺度沿用既有 `monster_display_scale(cfg_scale, cell)`・⛔ 写死 0.5。

### §三b・两处形制决定（报备候独验）

1. **一个 `for act` 循环＋一份常量表**，而非把 hurt 段复制三份。理由＝三动作在同一段里逐字同形（仅 suffix 与 fps 键不同），复制三份＝在册代码里出现第二、第三份尺度出处，违「单一出处」家规；票面写的是「照 hurt 段同形」＝**形制相同**，未指定必须逐字三份。若主理人认为三份展开更贴票，本窗可在返工 2 内改回・实测数不变。
2. **新增一个公开常量 `MONSTER_ACTION_FPS`**（本票唯一新符号）。票 §二 要求 fps「照终面表」，终面表值在盘上而不在码里 ⇒ 必须落一处；落三处字面量＝第二份尺度表・⛔；读 `_tools/` 尺面＝⛔（票 §三 明令）。故落一张表、由探针反向核「单一出处＝终面表值」（§五 实测 `与终面表不符=0`）。

## §四・③ 双腿实测（`SPR50W__trip_leg.sh`・面 `fdcfb8c9`）

- 腿件 driver＝`_tools/spr50_act3/logs/SPR50W3__trip.driver.txt`（`e574949d`・67030B・LF516）・`begin=12-18 17:25:43 → ALLDONE=17:28:13`・HEAD 起程＝收程＝`6dcbe1d`。
- ctrl 腿 `_tools/spr50_act3/logs/SPR50W3__ctrl.log`（`8c25a8bf`・116289B・LF1059）・**rc=0**・env＝`ENVBASE`（8 项 SMOKE）・`WARNING 行=28`。
- probe 腿 `_tools/spr50_act3/logs/SPR50W3__probe.log`（`d53725b3`・114838B・LF939）・**rc=0**・env＝`ENVBASE + SMOKE_GREY2=1 SMOKE_HURT=1`（与 §H507/§H500 主腿同 env 族）・`WARNING 行=9`。
- 三腿皆先 `guard_instance.sh`（rc=0・`godot 匹配行=0`）＋沙箱 `APPDATA/LOCALAPPDATA`（`logs/SPR50W3__guard_{ctrl,probe,slots}.txt`）・⛔ 裸跑・⛔ 叠跑・⛔ 活窗。

票 §三 逐条（两腿各自）：

| 期望 | ctrl | probe |
|---|---|---|
| `[ERR]=0` | ✔ `^[ERR]行首=0`・`含[ERR]=0` | ✔ 同 |
| `problems=0` | ✔ `[SMOKE] validate problems=0` | ✔ 同 |
| ATTACH `png=87` | ✔ | ✔ |
| E1 指纹不漂 | ✔ `a67ff557`（指纹行枚=3） | ✔ `a67ff557` |
| P4b 红转 0 | ✔ 枚=0 | ✔ 枚=0 |
| SCRIPT ERROR／Parse Error／UNEXECUTED／载入失败 | ✔ 0／0／0／0 | ✔ 0／0／0／0 |

关键读数（两腿逐字全等・`W3|CMP|` 13 项）：

```
[SMOKE-ATTACH] P4 png=87 base=21 walk=18 idle=18 die=18 hurt=6 attack=1 combo=1 skill=1 orphans=0 不在名单的基帧=(无) remains=3 配OK=3
[SMOKE-ATTACH] done checked=11 declared=11 failed=0 png=87 ids=37
```

对照 §H507 基准（`SPR50F3__gate.log`・`5954ec07`・改前码）：`base 24→21`（三枚出 `base_pngs`）・`不在名单的基帧 → (无)`・`failed 1→0`・三条 P4b 红行（`[ERR] attach: P4b …` ＋ `ERROR: [attach] P4b …`）**消失**＝乙案生效面。

## §五・槽面腿实测（票 §三 点名面・另件机读）

🔴 为何另件：票 §一 明令「⛔ 动其它断言」⇒ ⛔ 照 §H427 hurt 臂那样在 `validate.gd` 立 SMOKE 臂・⛔ 往 validate 立新断言。三槽面改由 `_tools/spr50_act3/SPR50W__slots.gd`（修件面 `e3221951`・10822B／LF202）**在引擎内、断言外**只读量（⛔ 写 `res://`・⛔ 碰生产码）。腿件＝`SPR50WB__slots_leg.sh`（面 `b1555795`）・driver＝`logs/SPR50WB__slots.driver.txt`（`f41023a5`・14437B・LF131・rc=0）・log＝`logs/SPR50W3__slots2.log`（`ffde8466`・7991B・LF73）。

- `W3|MODE|autoload（真生产单例）・_ready 补调=true`・`W3|READY|monster(ogre)非空=true`＝取的是**真生产单例**＋完整初始化（⛔ 手工实例降级）。
- `W3|分母|在册家=21・盘上 attack=1 combo=1 skill=1・有件家集=["ogre"]・隐形件枚=0`＝分母**现读**（`MONSTER_NAMES` ＋ 递归 DirAccess）・⛔ 写死家数／家名／路径（路径亦现读 `MONSTER_TEX_DIR`）。
- `W3|FPS表|现读={ "attack": 12.0, "combo": 16.0, "skill": 16.0 }・键枚=3・与终面表不符=0・判=OK`＝**单一出处**核（`MONSTER_ACTION_FPS` 同等于终面表值）・⛔ 第二份尺度表。
- `W3|票点名|ogre 三槽判OK=3/3（须3）・🔴=(无)`：

```
W3|槽|家=ogre|act=attack|判=OK|帧数=8|盘格数=8|格径=64|帧高=64|fps=12.0|loop=false|条带=512x64
W3|槽|家=ogre|act=combo |判=OK|帧数=8|盘格数=8|格径=64|帧高=64|fps=16.0|loop=false|条带=512x64
W3|槽|家=ogre|act=skill |判=OK|帧数=8|盘格数=8|格径=64|帧高=64|fps=16.0|loop=false|条带=512x64
```

- `W3|票点名|无件家三槽不存在＝不注册槽=60・须=槽格63−有件槽3=60（⛔ 单帧回落即红）`＝正反双向皆量（无件家 `has_animation==false`・盘上有件而未注册＝红・盘上有件而家不在册＝隐形件红）。
- `W3|SUM|槽格=63（须=在册家×3=63）・判OK=63・判红=0・有件槽枚=3`・`W3|VERDICT|PASS`・`rc=0`。
- 交叉证（非写死 8）：帧数＝条带宽/格径现算（`512/64=8`）・`格径=64==帧高=64`＝切格走在册 `strip_cell`・⛔ 另算一遍（槽面直接取 `Assets.monster_frames(fam)` 真实返回值）。
- 卫生：`SCRIPTERROR=0`・`ParseError=0`・`^[ERR]=0`・`ABORT 枚=0`・真存档内新于起程的文件枚=**0**・收工六码面＝起程面（本腿零写盘）。

## §六・量具缺陷全披露（本票唯一红・皆已坐实・非生产码）

**缺陷一＝API 名臆造**（`SPR50W__slots.gd.defect1`・面 `cc7ea1d2`・原日志 `logs/SPR50W3__slots.log`・`bd42b55f`・rc=1）：

```
SCRIPT ERROR: Invalid call. Nonexistent function 'list_begin' in base 'DirAccess'.
   at: _scan (res://_tools/spr50_act3/SPR50W__slots.gd:101)
```

本 build（4.7.2 steam）**无** `DirAccess.list_begin()`／`list_end()`。后果链＝遍历抛错 → `disk` 空 → **空分母被读成「盘上无件」** → ogre 三个真注册槽反被判「🔴注册与盘不符（注册=true・盘上件=false）」= 判红 3 枚・VERDICT=FAIL。修法＝改在册名 `list_dir_begin()`／`list_dir_end()`，形制出处＝**同仓同 build 已跑绿件** `scripts/validate.gd:891-909`（`_collect_load_stems_in`）与 `:908`，⛔ 自创 API、⛔ 猜方法名。

**缺陷二＝把假设当实测**：原 MODE 标签写死「_ready 已跑」，而同一份日志里 `monster(ogre)非空=false` 即其反证——`-s` 的 `_initialize()` 期 autoload 在册但 `_ready()` 未跑（`monsters`／`white_tex` 到 `assets.gd:164-179` 才填）。修法＝改「先量后判」：`monster("ogre")==null` 即显式补调 `_ready()`（幂等・只 load 素材）并打 `W3|MODE|…・_ready 补调=true` 披露；补调后仍空则 `W3|ABORT`＋rc=2。
・影响评估（如实）：三动作槽走 `_monster_attach`（`ResourceLoader.exists`+`load`），**本不依赖 `_ready`**，且 ogre 有 walk 条带，故缺陷二未污染槽面判定本身；但它污染了「分母可信度」这一层，故必须修＋披露。

**新立一道 fail-loud 闸（防同类坑第三次）**：探针内 `三 suffix 枚合计=0 ⇒ W3|ABORT・rc=2`（§H507 判收已证盘上有 3 件 ⇒ 0 只能是枚举失效）・⛔ 空分母当「无件」读、⛔ 拿未执行当通过。

**返工内的自拦**：第一次 WB 起程被本件**自己的** `--check-only` 前置闸拦下——修件两处 GDScript 类型推断错（`var dtotal := disk[...]size()+…`／`var want_noslot := total - dtotal`＝Variant 不可 `:=` 推断）・`logs/SPR50WB__checkonly.abort1.txt`（611B・`Parse Error: Cannot infer the type … :76/:125`）。⇒ **测量腿未起・未花额度**，中止件改名留证（`SPR50WB__slots.driver.abort1.txt`／`SPR50WB__checkonly.abort1.txt`）・⛔ 覆写旧 log；修好后再起一次＝返工 **1/2**。

## §七・断言覆盖缺口（只报事实・⛔ 自改断言・候裁）

三新类落进分类链后，两处既有闸的射程**不含**它们（本窗按票 §一「⛔ 动其它断言」未改，只如实报）：

1. **P4a 孤儿双查**（`validate.gd:1634-1654`）只覆盖 walk/idle/die/hurt ⇒ 若将来出现 `xxx_attack.png` 而 `xxx` 不在 `MONSTER_NAMES`，**这条**不再报孤儿（改点三之前它会被当 base 帧由 **P4b** 抓到・故 §H507 才有那枚红）。当前盘上隐形件枚=**0**（§五 现读证），不构成现红，但**保护网变窄**＝这是乙案的代价面。
2. **⑥ FAM 齐门**（`validate.gd:2175`）用的是写死四支 `["walk","idle","die","hurt"]` ⇒ 三新槽不在其逐家齐套射程内（新槽缺注册不会被该门抓到）。
3. 附带面（**无风险・已证**）：`strip_rows`（`:2020-2042`）只扫 walk/die ⇒ `条带枚=36` 不变；⑧ SCALE（`:2213`）由 walk/die 条带高推 ⇒ `64代家=6` 不变；全仓唯一 `get_animation_names()` 调用＝hero `f8`（`game_main.gd:10409/10421`・期望恰 20）⇒ 怪物侧新增三槽不触任何计数断言（实测 `problems=0` 已证）；`slug.gd:_frames_for`（`:133-137`）与 `_display_cell`（`:143-149`・只读 "walk"）逐字不读这三槽 ⇒ **运行期行为零变化**（播出入口＝§九 另票）。

若主窗愿为这三类立门，建议走另票（新增 P4c 型后缀齐套闸），⛔ 本窗自改。

## §八・churn 归因与恒等面（⛔ 未解释项）

**紧基准（主证・唯一变量＝本票两件代码）・判腿 vs `SPR50F3__gate.log`（`5954ec07`）**：面 196／本腿 195／逐字同 190／只基准 6／只本腿 5／**未归类=0/0（须0）**。逐行归因（driver:223 起）：
- 只基准 2 行＝P4b 两条红行消失（`[ERR] attach: P4b …`＋`ERROR: [attach] P4b …`）＝§H510 解红面。
- 只基准 1 ＋ 只本腿 1＝P4 报表行（加三字段・base 24→21・不在名单→(无)）・⛔ 更宽的差异。
- 只基准 1 ＋ 只本腿 1＝ATTACH `done failed 1→0`（png=87／ids=37／checked=declared=11 须持）。
- 只基准 1 ＋ 只本腿 1＝`[SMOKE-RESIDUE]`（state/fx 哈希＋留痕枚 62→64＝在册实时抖动族・判定字段 checked=17 declared=17 failed=0 恒等）。
- 只基准 1 ＋ 只本腿 1＝`[SMOKE-S43-AUDIO]`（walk_sec/step_plays/walk_ticks 抖动・checked=9 declared=9 failed=0 恒等）。
- 只本腿 1＝`ERROR: 3 resources still in use at exit`（退出噪声族・历轮带 0~4・⛔ 门红・非本票判据面）。

**票点名基准（次级・跨两批）・SPR49B2R 系四族白名单**：对照腿 面 171／本腿 171／逐字同 139／只基准 32／只本腿 32／**未归类=0/0**；判腿 面 195／本腿 195／逐字同 163／只基准 32／只本腿 32／**未归类=0/0**。🔴 该基准自 §H493 起已跨升格批＋§H500＋§H507＋§H510 共两批以上，32/32 皆落在四族白名单（升格批 54／在册抖动族 4／§H507＋§H510 6／退出噪声 1・归因在起腿**前**先算好，非事后凑）⇒ **主证取紧基准**，票名基准仅作旁证。

**HOLD 恒等面（两腿各一份・全 ✔）**：`[SMOKE-ATTACH] done` 枚=1・`[SMOKE-CELL] done` 枚=1・`SCALE-SUMMARY` 枚=1・`[SMOKE-DIE] done` 枚=1・`[SMOKE-GSHADOW] done` 枚=1・`[SMOKE-CELL] FAM` 枚=18・`DUP` 枚=72・`[SMOKE-RESIDUE] done` 枚=1・（判腿另 `RESIDUE-GREY2` 枚=1・`HURT` 枚=1）・错误计数全 0・红=非零枚=0。

**C↔P 互证（`W3|CMP|` 13 项）**：11 项两腿逐字全等＝`problems=`／DIE／GSHADOW／CELL done／SCALE-SUMMARY／DUP 72／ATTACH done／P4 行／P2 行／`[ERR]` 0/0／`^ERROR` 0/0；2 项 by-design 单向臂＝`RESIDUE-GREY2` 0/1・`HURT` 0/1（ctrl 须0・probe 须≥1）。

## §九・卫生与禁项自证

- 两腿＋槽面腿：`scripts` 新于起程枚=**0**・`resources` 新于起程枚=**0**・`git porcelain resources/` 枚=**0**（⛔ 动 resources）・`git porcelain scripts/` 枚=**2**＝`M scripts/assets.gd`＋`M scripts/validate.gd`（⛔ 第三件）・真存档内新于起程枚=**0**・`godot 进程枚=0`。
- git 写自证＝全程**零** `add`/`commit`/`push`・HEAD 起程=收程=`6dcbe1d`（⛔ 本窗 push）。冻结表 `3b6eb057` **未刷**（⛔ 主理人刷）。
- ⛔ 裸跑（三腿皆沙箱）・⛔ 叠跑（三腿皆先 guard・rc=0）・⛔ 活窗・⛔ 覆写旧 log（`SPR50W3__` / `SPR50WB__` 两套新名）・⛔ 改判据凑绿・⛔ 截图当判据・⛔ 未获电令动工・⛔ 自改常数（无一处自造常数・fps 全部来自终面表）・⛔ 新计时体系・⛔ `_process` 轮询补帧・⛔ 覆盖 die・⛔ 回调内碰 sprite 状态・⛔ 动 `D:/大纲`・⛔ 窗自加名・⛔ 重生成/重拷素材（素材面 §H509 已判收・本票零动）。
- 额度对账：起窗 1（双腿一次成绿）・返工 1（补槽面腿）・**余 1 留主理人裁**。check-only 自拦那次**未起测量腿・未计额度**（如实报，由主窗裁定是否计）。

## §十・留待下票（⛔ 本票未做）

- 播出入口＝`slug.gd` 触发面（何时播 attack/combo/skill）＝票 §四 明定设计票另出・本票只落「槽＋门」・`slug.gd` 面 `0957977b` 逐字未动。
- 三新类的齐套门（§七 缺口 1/2）＝候另票。
- 实机目视归作者（§H509 ④）。
- **§H511 Boss 场景破坏票**（面 `905e0ade`・上位要点 `23971912`）＝按令「先做完 §H510 接线，再开这张；开前先报现读」⇒ 本窗**未动工**，接令后先只读现读两问（tilemap 可变格接口？Boss 房是否每房重建？）回主窗，⛔ 未获电令不得动工。

## §十一・面次台账（本票新增量具・`_tools/` 系・不入冻结表）

| 件 | 面 | 尺寸 | 备注 |
|---|---|---|---|
| `_tools/spr50_act3/SPR50W__trip_leg.sh` | `fdcfb8c9` | 25108B | 双腿＋槽面腿 driver |
| `_tools/spr50_act3/SPR50W__slots.gd.defect1` | `cc7ea1d2` | 7947B／LF160 | **缺陷件留证**（⛔ 改掉了事） |
| `_tools/spr50_act3/SPR50W__slots.gd` | `e3221951` | 10822B／LF202 | 修件・check-only rc=0 |
| `_tools/spr50_act3/SPR50WB__slots_leg.sh` | `b1555795` | 11525B | 补腿件（只补槽面） |
| `logs/SPR50W3__ctrl.log` | `8c25a8bf` | 116289B／LF1059 | rc=0 |
| `logs/SPR50W3__probe.log` | `d53725b3` | 114838B／LF939 | rc=0 |
| `logs/SPR50W3__trip.driver.txt` | `e574949d` | 67030B／LF516 | 双腿分析 |
| `logs/SPR50W3__slots.log` | `bd42b55f` | 8187B／LF79 | **缺陷一原日志**・rc=1 |
| `logs/SPR50W3__slots2.log` | `ffde8466` | 7991B／LF73 | 修件后・rc=0・VERDICT=PASS |
| `logs/SPR50WB__slots.driver.txt` | `f41023a5` | 14437B／LF131 | 补腿分析・rc=0 |
| `logs/SPR50WB__slots.driver.abort1.txt`／`SPR50WB__checkonly.abort1.txt` | — | 2545B／611B | check-only 自拦留证 |
