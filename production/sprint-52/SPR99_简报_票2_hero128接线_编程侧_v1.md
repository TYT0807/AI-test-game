# SPR99 票2 简报・编程侧 v1（hero128 图集 v3 接线・assets＋探针口径）

- 令面＝`production/sprint-52/SPR99_主理人令_票2_hero128图集v3接线_编程侧_v1.md`（面 `68013f37`）・§A–§D
- 主窗补裁：**⑥ 采甲（临时）**＝E1 须 `a67ff557`，踩红按「前三行 prefix 逐字节等＋层数差 1」判**尺性红**报主窗（prefix 不等即真红・⛔ 拿它当挡箭牌）；根修（乙＝ENVBASE 挂 `SMOKE_TICK_BUDGET`）另并腿件卫生小票・⛔ 票2 内 ⛔ 动 ENVBASE
- 本窗＝编程侧・全 headless（额度⑲＝0）・⛔ commit／push／刷冻（交主窗）

## §0 一句话

v3 图集（`2d96e35f`・768×1024＝6 列 8 行）已接进 `assets.gd` 的 `hero_frames()`：**30 槽 130 帧全属真逐帧**（idle 转 r0 四格・静帧槽归零），探针 S1–S5 与 facing8 B1/B2/B3/C3-b 同步换到 v3 现盘口径；过程中挖出**一把坏尺**（逐格 md5 只在 PNG 侧成立・引擎侧被 `fix_alpha_border` 改过透明像素的 RGB），已入台账并写进探针规矩。

## §1 改了什么（面账・代码／素材脏件恰 3 枚・一趟 md5 取齐＝`logs/s99g_pins.txt`）

| 件 | 前 | 后 | 行 | 说明 |
|---|---|---|---|---|
| `scripts/assets.gd` | `95f77c18`（令面基＝HEAD `4e45019`・864 行）→ `f9854907`（§B 主体） | **`c22a45c3`** | 889（**+25 行**・§B 接线＋台账＋caveat） | §B：`HERO_ATLAS_ROW` 加 `hurt=6`／`dash=7`・`HERO_ATLAS_SPREAD_ROWS=[0..7]`・新 `HERO_ATLAS_ANIMS`（6 族×帧数／fps／loop）・`hero_frames()` 双路径 |
| `scripts/game_main.gd` | `f958f22c`（票1b 交付面＝HEAD・12,733 行） | **`387ec15d`** | 12,734（**+1 行**＝`f8_fams6` 声明・余全同行替换） | §C：hero-atlas 探针 S1–S5 整块 133 行换 v3 口径・facing8 B1/B2/B3/C3-b 换档 |
| `resources/texture/hero128_atlas.png` | `ce6f7409`（PRE） | **`2d96e35f`** | 120,211B | §A：逐字节 copy 来料 v3・`--import` 重生 `.ctex` |
| `resources/texture/hero128_atlas.png.import` | — | **`457f3272`（未变）** | — | 边车参数照令面不动（`mipmaps/generate=false`・`process/fix_alpha_border=true`・uid 不变） |

- ⛔ 未碰：`scripts/player.gd`（面 `80c90eeb` 起程＝收口・hurt／dash 播放属票3）、占位页回退路径（`HERO_FAMS` 4 族／`HERO_ROWS`＝20／`HERO_CELL`／`_hero_placeholder_tex()`／`_hero_disp()` 逐字未动）、ENVBASE、在册尺件（`leg_common_v2.sh`＝`ffdc99fc`／`guard_instance.sh`＝`51cb89e3`）。
- 脏件清单（`git status --porcelain` 现读・HEAD=`4e45019`・共 5 枚＝4 M + 1 ??）：`resources/texture/hero128_atlas.png` M／`scripts/assets.gd` M／`scripts/game_main.gd` M／`production/sprint-52/SPR99_简报_票1b_bg采样_编程侧_v1.md` M（票1b 收口回写・非本票）・本简报 ??；`hero128_atlas.png.import` **不在清单内**（＝与 HEAD 逐字节等・边车真没动）。`_tools/` 全在 `.gitignore:6` 内＝腿件与日志不入 git 账・面号走冻结表。
- 行数纪律：`game_main.gd` 改动只落在 **12,081–12,617**（facing8 段＋hero-atlas 探针块）・净 +1 行（＝`f8_fams6` 声明）・其余全为同行替换 ⇒ 在册件里引到 `game_main.gd:NNNN` 的行号指针：`<12081` 不动、`>12617` 整体 +1（插章式大漂移已避开）。`assets.gd` 净 +25 行＝`git diff --unified=0 HEAD` 现算（+1／+21／−9 在 449–475 行表区・+5／+17／−10 在 577–603 `hero_frames()` 区），本简报里的 `assets.gd:450`／`:464`／`:469`／`:498` 均按**改后现读**重锚。
- 回退路径＝`_tools/spr42_gemini_inbox/ailine/s99_hero_frames/hero128_atlas_PRE_ce6f7409.png`（现读 `ce6f7409`・85,459B・在盘）。

## §2 §A・图集置换与导入

- 逐字节 copy ⇒ `resources/texture/hero128_atlas.png` = **`2d96e35f`**（＝令面来料现读钉・与 `hero128_atlas_v3.png` 同 md5）。
- `--import` 前后全库 `.import` 快照对照＝`logs/s99g_import_before.txt`／`logs/s99g_import_after.txt`（引擎输出＝`logs/s99g_import.log`）：只有目标图集的 `.ctex` 重生，其余边车面不动。
- 产物＝`.godot/imported/hero128_atlas.png-6a8e6c70c4f881f2198b8bbde214b91a.ctex`（80,804B・12-25 13:45）＝运行时真吃到图集的前置条件（S99G 起程有 `[ -f $CTEX ]` 钉）。
- 边车回归闸（承票1b）：全库 `.import` 254 枚・`mipmaps/generate=true` 恰 **8** 枚且全是 `floor_*`，图集边车不在其中。

## §3 §B・`assets.gd` 接线

- 行表（`assets.gd:450`）：`idle {"_":0}`／`walk {down:1, up:2, downright/right/upright:3}`／`attack {"_":4}`／`die {"_":5}`／**`hurt {"_":6}`**／**`dash {"_":7}`**。
- `HERO_ATLAS_SPREAD_ROWS := [0, 1, 2, 3, 4, 5, 6, 7]`（`assets.gd:464`）＝**八行全逐帧**・含 idle 行 0（令面 🔴 明列）。
- `HERO_ATLAS_ANIMS := {idle 4@3.0 loop・walk 6@18.0 loop・attack 4@12.0・die 4@6.0・hurt 4@12.0・dash 4@16.0}`（`assets.gd:469`）＝**照令面写死**、⛔ 从 `HERO_ATLAS_ROW` 反推。
- `_hero_atlas_frames()`（`assets.gd:498`）＝每帧一个 `AtlasTexture`・只有 `atlas`＋`region`・⛔ 复制像素／⛔ margin 冒充位移；`spread` 行逐格取 c0..，非 spread 行恒 c0。
- 双路径：有图集＝6 族×5 朝向＝**30 槽**（且 `_cache["hero_ph"]` 记图集臂）；无图集＝逐字照旧 4 族×5 朝向＝**20 槽**（⛔ 扩 30 页）＝有意不对称。
- 台账两刀（同行替换・`logs/s99g_assets_ledger.txt`／`s99g_assets_ledger2.txt`）：① v3 行登记（八行全逐帧・静帧行数＝0）・作废「只剩 r0＝idle」旧话；② 逐格 md5 尺的适用范围 caveat（见 §4）。

## §4 §B 尺子事故＝逐格 md5 只在 PNG 侧成立（⛔ 拿它判帧身份）

**症状**：`logs/probe_vs_json.txt` 把引擎侧 48 格逐格 md5 与已判收的 `hero128_atlas_v3.json`（`a752b5b4`）`regions` 对表 ⇒ `MD5_MISMATCH=38`＝**每个非全透格都不等**，唯 10 枚全透格（`fcd6bcb5`）相等 ⇒ 一度像「§A 拷错图／导入坏了」。

**定因（三条独立实测・非推断）**：

| 口径 | 源 PNG | 引擎 `get_image()` | 等？ |
|---|---|---|---|
| 全 RGBA 字节流 | 3,145,728B | 3,145,728B・`fmt=5` | **等** |
| alpha 通道单独 md5 | `36c8ea5a…` | `36c8ea5a…` | **等** |
| 实心像素（`a>0`）RGB 流 md5 | `b6cbc5da…` | `b6cbc5da…` | **等**（`opaque=101006` 两边同） |
| `a==0` 但 RGB 非零的像素枚数 | 1,421 | **115,191** | **不等** |

⇒ 病因＝边车 `process/fix_alpha_border=true`＋导入期把透明像素的 RGB 往外扩张：**看得见的像素一个字节没动**，动的是「看不见但占 md5」的透明像素 RGB。证据件＝`_tools/spr99/_mk_delta.py`（`aa2717ca`）・`_tools/spr99/_mk_alphadiag.py`（`ca406e16`）・`logs/probe_hero30.txt` 的 `PROBE3 DELTA` 行。

**处置**（⛔ 改素材／⛔ 改边车参数・令面明禁）：
1. 台账 caveat 落 `assets.gd`（同行替换・`hit_alpha_note=2`）＝「⛔ 探针拿逐格 md5 判帧身份（只判 region 几何＋非全透・可视像素未被换＝实心 RGB 流 md5 等）」；
2. §C 探针 S1–S5 一律走 `region` 几何＋非全透，⛔ 任何 md5 参与判定；
3. 帧身份的正典依据＝现读 json `regions`（PNG 侧口径）・已在 `assets.gd` v3 台账行注明。

## §5 §C・`game_main.gd` 探针换档

**hero-atlas 探针（`game_main.gd:12485..12617`・133 行整块同行替换・`logs/s99g_hero_probe.txt`）**：`_HA_DECLARED` 保持 **5**（⛔ 加判据条数）。

| 段 | v3 口径 |
|---|---|
| S1 | 在册＋**768×1024**＝6 列 8 行（旧 `512×768` 判据作废） |
| S2 | **30 槽 130 帧**全为 128×128 region・且图集臂已入缓存（`Assets._cache.has("hero_ph")`）・取图失败退回 32px 占位⇒判红不静默 |
| S3 | 两类分级＝**真 30／静 0**（旧「真 15／静 5」作废）・静帧槽逐字点名登记不计入绿 |
| S4 | 名单制退化判红・`_HA_REAL_SLOTS` **写死 30 名**＋`_HA_STATIC_SLOTS: Array[String] = []`（空表＝故意的）・补「名单内槽缺帧（<2 帧）」一腿＝少注册一族从 0 条退化变成判红 |
| S5 | 尺自检（R-45-65）：v3 起盘上**没有**真实同图槽可当对照物 ⇒ 同图对照物改**合成**（`ctl_a.region == ctl_b.region`）・另加**负向**合成对照（`ctl_a != ctl_c`）・异图对照物仍走活体 `walk_right` c0/c1・三者须真真真 |

**facing8 探针（`SMOKE_FACING8` 门后跑・`game_main.gd:381`）**：`f8_fams6`（`:12082`）、B1 帧数期望 `f8_nwant`（`:12086`）、B2 fps／loop 期望 `f8_spec`（`:12103`）、C3-b 用格 `cr.x > 5 or cr.y > 7`（`:12251`）＋`f8_frames_b == 130`（`:12265`）全部换 v3；`f8_fams` 仍 **4**、`F8_DECLARED` 仍 **21**（⛔ 改判据凑绿）。

## §6 S99G＝票2 验收腿 → **绿・硬红枚=0**（14:23:09–14:26:31・全 headless・三趟）

腿件＝`_tools/spr99/run_s99g.sh`（面 `647ca0e7`）・回执＝`logs/s99g_driver.txt`（面 `e8079348`）・起程钉＝`logs/s99g_pins.txt`（面 `1baa4a2e`）

| 闸 | r1 | r2 | r3f8（+`SMOKE_FACING8=1`） |
|---|---|---|---|
| 引擎 rc／log 面 | 0／`7f161183`（125,602B） | 0／`30c1982b`（125,950B） | 0／`0e8205f0`（127,785B） |
| E1（`lg_fp9`） | **`a67ff557`** ✓ | **`a67ff557`** ✓ | **`a67ff557`** ✓ |
| validate problems | 0 ✓ | 0 ✓ | 0 ✓ |
| `^[ERR]`／`ok=false`／`^[WARNING]` | 0／0／0 ✓ | 0／0／0 ✓ | 0／0／0 ✓ |
| HERO-ATLAS done | `checked=5 declared=5 failed=0 real=30 static=0 degenerate=0 static_names=`（空）・等式枚 1 ✓ | 同 ✓ | 同 ✓ |
| `[ERR] hero-atlas` | 0 ✓ | 0 ✓ | 0 ✓ |
| FACING8 done | 未跑（门未开・只登记） | 未跑（只登记） | `checked=21 declared=21 failed=0 a2_changes=0` ✓・`[ERR] facing8`=0 ✓ |
| done 段枚 | 11 | 11（集合与 r1 **逐字节等**＝`s99g_done_r1.txt`=`s99g_done_r2.txt`=`a9ec0ce8`） | 12（＝11＋FACING8）・r3 段集 `a3a1ac1c` |
| 音频门 | `sfx_keys=22` ✓ | ✓ | ✓ |

- 段名集对在册基准（`_tools/spr98/logs/s98a_envbase.log`）＝**11 枚・缺=空・新=空**：ATTACH／BOSSGRAM／CELL／DIE／GSHADOW／HERO-ATLAS／HITCIRCLE／RESIDUE／S43-AUDIO／S43-BELL／START-BUFFER 一条没少（⛔ 拿「E1 绿」当全绿）。
- **⑥ 裁（采甲）未触发**：三趟 E1 全等 `a67ff557`，没踩红 ⇒ 无需「prefix 逐字节等＋层数差 1」判尺性红・腿件里那套采甲取证分支（`s99g_e1_prefix_*.txt`）本轮没产出＝**空跑过但没用到**（保留给下次踩红）；根修（乙）仍走另开的腿件卫生小票。
- 起程钉（一趟 md5・⛔ 拿没测过的面交简报）：`assets.gd=c22a45c3`／`game_main.gd=387ec15d`／`player.gd=80c90eeb`／`hero128_atlas.png=2d96e35f`／`.png.import=457f3272`／`leg_common_v2.sh=ffdc99fc`／`guard_instance.sh=51cb89e3` ＝ 七枚全等・且跑前跑后 `cmp` 等（＝实测面≡交付面）。
- 静态闸：§B 锚 10 枚不符=0・`HERO_ATLAS_ROW` 声明枚=1・`HERO_ATLAS_SPREAD_ROWS:=[0,1,2,3,4,5,6,7]`・边车 `generate=true` 恰 8 枚且非 `floor_` 命中=0。
- 净零：新落盘图 added=0・`.ctex=1f92286b`（80,804B）・边车收口面仍 `457f3272`（跑动中没被引擎改写）。
- 实例闸三趟 rc=0（`godot 匹配行=0`・⛔ 叠跑）・进程前后计数均 0（跑完即退）。
- **⛔ 本腿不含真窗证据**：hurt／dash 是否真播＝票3；`img_mips`／rd 侧 mipmap 属票1b（未回潮＝8 枚边车不多不少）。

## §7 如实披露（⛔ 藏）

1. **`--check-only` 不能用来验 `game_main.gd`**：该模式不实例化 autoload，`:231` 报 `Identifier not found: Game`＝模式限制、非本轮回归（`assets.gd` check-only 干净）。真判据走 S99G 引擎趟。
2. **腿件自己踩了两个坑（都在起程 HALT・⛔ 未进引擎・未改交付面）**：① `SPREAD_ROWS` 锚点没算逗号后的空格 ⇒ 假红（现改成「去空格后逐字等 `[0,1,2,3,4,5,6,7]`」＋10 枚 ASCII 固定串锚）；② `local trip="$1" T="…${trip}…"` 在同一语句里引用未赋值变量（`set -u`）⇒ 崩・且 trip 前缀拼成 `rr1`。误产出的证据已按纪律归档不覆写：`logs/s99g_rr1.log.prev-20261225-142306`／`s99g_rr2.log.prev-20261225-142306`／`s99g_guard_r{1,2}.txt.prev-20261225-142306`／`s99g_stdout.txt.prev-aborted-tripname`（修后件面 `647ca0e7` 才是 §6 跑绿的那份）。
3. **复判件里的 `declared5=False` 是它自己的 off-by-one**（`_mk_hero_probe_c.py:68` 读 `chk[START+3]`，实际在 `:12488`＝`chk[START-1+3]`）；正文真值现读＝`const _HA_DECLARED := 5`（`game_main.gd:12488`）。S99G 的 `checked=5 declared=5` 等式是独立另一把尺，不受该报告行影响。
4. **walk 6@18.0 ≡ 旧 4@12.0 同周期**（0.3333s）⇒ `_walk_cycle_len()` 的「帧数÷fps」自动跟，步声／STANCE／AUDIO 门预期不破；S99G 里 STANCE 段只登记不判（该门不在 ENVBASE），步频真值要真窗才算得实——⛔ 拿本腿绿当效果量。
5. **§D 未含「真窗实拍」**：本腿全 headless（额度⑲＝0），画面是否真吃到 hurt／dash 两行属票3（播放接线）范围。

## §8 额度自计

- 返工额度＝2（本票内）：已用 **0**（§A/§B/§C 各一次落地・未收口前不占返工）；起程 HALT 两次＝腿件自修，⛔ 计作交件返工。
- 起窗额度⑲＝0 ⇒ 全程 headless・无新 `dungeon_shot*.png`（S99G 净零闸盯）。
- 未动 ENVBASE・未动在册尺件／复判件（`rejudge_s99f_v2.sh` 的 `WANT_GMAIN=8bb75091` 遇现面 HALT＝主窗裁⑦「准照记」的正确行为）。

## §9 证据清单（路径・面号现读）

| 件 | 面 | 用途 |
|---|---|---|
| `logs/s99g_pins.txt` | 一趟 md5 | §1 面账（三件新面同源） |
| `logs/s99g_import_before.txt`／`_after.txt`／`s99g_import.log` | — | §A 导入前后边车对照 |
| `logs/probe_hero30.txt` | — | §B/§4 引擎侧 48 格普查＋DELTA 行 |
| `logs/probe_vs_json.txt` | — | §4 引擎侧 vs json `regions` 对表（MD5_MISMATCH=38） |
| `_tools/spr99/_probe_hero30.gd` | `344268af` | 普查件（双路径・含 RULERCHECK 自证） |
| `_tools/spr99/_mk_probe_vs_json.py` | `53d9138a` | 对表件 |
| `_tools/spr99/_mk_delta.py`／`_mk_alphadiag.py` | `aa2717ca`／`ca406e16` | §4 定因两把尺 |
| `_tools/spr99/_mk_ledger_v3.py`／`_mk_ledger_caveat.py` | `0be58232`／`bf174300` | §3 台账两刀（同行替换） |
| `_tools/spr99/_hero_probe_v3_block.txt` | `425b9d01` | §C 新块正文（恰 133 行・⛔ 内联在补丁件里） |
| `_tools/spr99/_mk_hero_probe_c.py` | `fb7a99d6` | §C 施工件（断言锚＋一次性写盘） |
| `logs/s99g_hero_probe.txt` | — | §C 施工回执（FACE_BEFORE/AFTER・行数等） |
| `logs/s99g_assets_ledger.txt`／`s99g_assets_ledger2.txt` | — | §3/§4 台账回执 |
| `_tools/spr99/run_s99g.sh` | `647ca0e7` | S99G 验收腿（三趟・§6 跑绿的那份） |
| `logs/s99g_driver.txt` | `e8079348` | S99G 硬闸回执（`VERDICT|绿・硬红枚=0`） |
| `logs/s99g_r1.log`／`s99g_r2.log`／`s99g_r3f8.log` | `7f161183`／`30c1982b`／`0e8205f0` | 三趟引擎原 log（⛔ 剪贴・含 done 行） |
| `logs/s99g_done_r1.txt`＝`s99g_done_r2.txt`／`s99g_done_r3f8.txt` | `a9ec0ce8`（两趟逐字节等）／`a3a1ac1c` | done 段集合互比 |
| `logs/s99g_pins.txt`／`logs/s99g_deliver_faces.txt`／`logs/s99g_deliver_faces2.txt` | `1baa4a2e`／记面件（自面不在自身内）／记面件（同） | 起程钉（14:20）＋交付面（14:26・简报旧面 `67b3333c`）＋**收口终趟面**（14:28・13 枚全 32 位） |
| 归档（⛔ 未覆写・非本轮证据） | — | `logs/s99g_*.{prev-20261225-142040,prev-20261225-142112,prev-20261225-142306}`／`logs/s99g_stdout.txt.prev-aborted-tripname` |

## §10 交件套件（三样・路径）

1. **简报**＝`D:/Create/Game/test-1/production/sprint-52/SPR99_简报_票2_hero128接线_编程侧_v1.md`（本件・终面由主窗现读；§6 的 `logs/s99g_deliver_faces.txt` 那趟取面早于 §6/§7/§9 回写）
2. **面**（一趟 md5・`logs/s99g_deliver_faces.txt`）＝`scripts/assets.gd` **`c22a45c3`**／`scripts/game_main.gd` **`387ec15d`**／`resources/texture/hero128_atlas.png` **`2d96e35f`**（边车 `457f3272` 未变・`player.gd` `80c90eeb` 未动）
3. **日志**＝`D:/Create/Game/test-1/_tools/spr99/logs/s99g_driver.txt`（`e8079348`・`S99G|VERDICT|绿・硬红枚=0`）＋三趟原 log `s99g_r1.log`／`s99g_r2.log`／`s99g_r3f8.log`

结论＝票2 §A–§D 全绿、返工额度 0/2・待主窗判收 → 刷冻结表五十四取。

