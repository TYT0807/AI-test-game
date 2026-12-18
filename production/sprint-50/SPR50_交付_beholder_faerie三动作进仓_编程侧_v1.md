# SPR50・作者直轮令 T018・beholder＋faerie 三动作进仓（6 枚条带）・编程侧交付 v1

- 执行窗 session ID＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（本窗＝编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`
- 工令＝主窗起工令（T018・排 T015 之后）・票面＝实施单 `production/sprint-50/SPR50_实施单_beholder_faerie三动作进仓_编程侧_v1.md`・现读 `982b01f8`／2,867B／LF35（与工令所给一致）
- 起工基线＝HEAD `5bb3639`（T015 判收件・23:04）・⛔ 本窗 commit／push／动 index・⛔ 刷冻结表
- ⛔ 本窗自宣通过＝本件只交实测数，判收权在主窗

## 〇・接线现读（实施单「assets.gd 三动作槽已通用」一句的核）

| 闸 | 现读 | 结论 |
|---|---|---|
| `MONSTER_NAMES` | `scripts/assets.gd:104–108`：`faerie` 在 :105、`beholder` 在 :107 | 两家皆在册名单＝自动接上 |
| 三动作槽循环 | `scripts/assets.gd:283` `for act in ["attack", "combo", "skill"]` → :284 `_monster_attach(name, String(act))` → :290 `_add_anim(..., MONSTER_ACTION_FPS[act], false)` | 逐名拼 `<家>_<动作>.png`・⛔ 每家专属分支 |
| 帧率单一出处 | `scripts/assets.gd:122` `MONSTER_ACTION_FPS := {"attack":12.0,"combo":16.0,"skill":16.0}` | 不需为两家新添 |
| 码面 | 七面 `game_main bd14b0ca・weapons 7e29ae46・boss cac2c26b・validate dc8c33a3・assets ccd34a3a・data ac37e52d・menu e2cf2958` 与工令钉面逐字合・`git status --porcelain scripts/`＝0 | 🔴 本票零码改＝纯素材投放 |

**运行时接线已证**（回归 1 腿 `[SMOKE-ATTACH] P2` 原文）：`beholder:512x64=8格`、`faerie:512x64=8格` 已入 rows 列——512×64＝8 格这一族由 T015 的 4 家（knight/ogre/minotaur/slime）增至 **6 家**。

## 一・逐格对表（48/48・⛔ 集合命中充数）

源＝`_tools/spr42_gemini_inbox/ailine/<case>/cells/<家>_<动作>_qN_64.png`・六 case：`s50_beholder_{combo,attack,skill}1`／`s50_faerie_{combo,attack,skill}1`。键＝目标名去后缀（本票表首列是 `beholder combo` 双词＝⛔ 按首列取键），位置键 `cell_q1..q8`，三项全核（md5-8 ＋ 64×64 ＋ RGBA）。

| 段 | q1（源 md5-8／B／sha256-8） | q8 | 逐格 |
|---|---|---|---|
| beholder_combo | `e803f0b8`／3,406B／`04cbf744` | `6fc30492`／3,438B／`eb85e823` | 8/8 ✓ |
| beholder_attack | `bbdbf39b`／3,500B／`45fe239b` | `f2c8e395`／3,523B／`5753925d` | 8/8 ✓ |
| beholder_skill | `54771928`／3,628B／`275945da` | `bf48fad7`／3,546B／`8de548f1` | 8/8 ✓ |
| faerie_combo | `d9c1083f`／2,617B／`bb39ebee` | `a39548ac`／3,109B／`60baa466` | 8/8 ✓ |
| faerie_attack | `86231665`／2,506B／`394a0a6d` | `916d1969`／2,380B／`c4725483` | 8/8 ✓ |
| faerie_skill | `0714d275`／2,281B／`6ed93ae2` | `6601b23e`／2,232B／`9a3ab445` | 8/8 ✓ |

`BF|对表|48 格逐格＝48/48 符・不合=0（须0）・基准＝实施单 982b01f8`・逐格行 48 条在册＝`_tools/s50_bf/logs/SPR50BF__build.txt`（`92bf3b1e`／6,054B／LF66）。

## 二・拼件与回切（六枚 512×64 RGBA・像素级自证）

拼法＝行主序逐格 hstack・⛔ 缩放／重编码／改像素（照 ogre／minotaur／slime 先例）：

| 目标（`resources/texture/monsters/`） | md5-8 | 字节 | sha256-8 | 形制 |
|---|---|---|---|---|
| `beholder_combo.png` | `5b44eaa2` | 26,468 | `fd00ff24` | 512×64 RGBA |
| `beholder_attack.png` | `a8de924c` | 25,597 | `91413e10` | 512×64 RGBA |
| `beholder_skill.png` | `62dd8385` | 30,496 | `43a95cc1` | 512×64 RGBA |
| `faerie_combo.png` | `a7355b5d` | 24,168 | `9afb8256` | 512×64 RGBA |
| `faerie_attack.png` | `58c57442` | 17,017 | `40f5912f` | 512×64 RGBA |
| `faerie_skill.png` | `d1f8b834` | 17,221 | `424481c8` | 512×64 RGBA |

回切＝条带 `crop(k*64,0,(k+1)*64,64).tobytes()` 对源格 `convert('RGBA').tobytes()` **raw 字节全等**：`BF|回切|48 格 raw RGBA 字节全等＝48/48・不合=0`。拼件前六枚目标与其边车皆不在盘（`BF|闸|六枚目标与其边车皆不在盘 ✓`＝⛔ 覆写）。import 之后另跑只读复验件 `_tools/s50_bf/SPR50BF__verify.py`（`49ef72e6`／4,260B／LF86）＝六段各自「格对表＋回切全核＝8/8」・`BFV|SUM|🔴枚=0`（输出 `logs/SPR50BF__verify.txt`／`005e4533`／1,414B／LF15）。

## 三・盘上位移（四口独立尺坐实 ⛔ 未动既有件）

四口互不依赖＝快照名册差／mtime／git porcelain／计数，全部现读盘：

1. **快照口**（md5-8＋basename 名册差）：起腿前 `logs/SPR50BF__pre.txt`（`9e718e0d`／LF192）・import 后 `logs/SPR50BF__imp_post.txt`（`3138a196`／LF198）→ `BFI|SNAP|pre=192 post=198・新增=6（须6＝六枚边车）・消失=0（须0）・既有面漂=0（须0・含六枚新 png 未被 import 改写）`。
2. **六枚边车面**（皆 40 行・importer=texture・`type="CompressedTexture2D"`・`compress/mode=0`＝无损・`mipmaps/generate=false`・`detect_3d/compress_to=1`）：`beholder_combo.png.import 954c91cd`・`beholder_attack 944fa86e`・`beholder_skill ff5f7b04`・`faerie_combo fad8481f`・`faerie_attack 5843e4de`・`faerie_skill 46e90a85`。新 uid 六枚＝`cjgdiyioqfmmk／m5io44ccuhmc／bnhsjosvte6gk／btagjl4uvgwek／dlbx73o7jy071／udf62mgpc3i`。与先例 `slime_combo.png.import` 逐行比＝**36/40 行逐字同**，4 行差异全为文件名派生项（`uid`／`path`／`source_file`／`dest_files`）＝无参数漂移。
3. **mtime 口**：阈值取 `2026-12-18 23:04:00`＝HEAD `5bb3639` 之后（⛔ 用 import 起腿时刻当阈值＝T015 自曝②同族坑・本票已修进尺内）・`logs/SPR50BF__mtime.txt`（`06755f7f`／LF12）＝恰 12 枚、非本票件 0・实测落笔时刻＝六 png `23:05:03–04`（build 腿）、六边车 `23:06:18`（import 腿）。
4. **git／计数口**：`git status --porcelain resources/`＝恰 12 枚且逐名等于白名单・`scripts/`＝0・`git ls-files -m resources`＝0・全仓 porcelain＝**12**（🔴 本次无 T005 那类散落边车）。计数＝monsters png 93→**99**・边车 93→**99**・`*_remains.png`＝3（未动）・全仓 png 195→**201**。缓存侧：`.godot/imported/` 内六枚新 `.ctex`＋六枚 `.md5` 皆 23:06 新落（该目录不入 git）。

## 四・回归实测（三腿・逐腿 guard rc=0・⛔ 叠跑＝串行）

尺⛔ 另立＝逐字照在册 ctrl 臂（同 ENVBASE 族・同 `--quit-after`・同 `-- --validate`・同 `fp9`），紧基准＝`_tools/spr50_act3/logs/SPR50W3__ctrl.log`（E1 `a67ff557`）。

| 腿 | 件（面） | 日志（面） | 判据实测 |
|---|---|---|---|
| `--import` | `_tools/s50_bf/SPR50BF__imp_leg.sh`（`125688d0`／LF93） | `SPR50BF__import.log`（`9e080f85`／13,516B／LF163） | rc=**0**・ERROR/FAILED 枚=18・两家名入 ERROR 枚=**0**・真档新件=0・§三 四口全绿 |
| 回归 1 腿（9000 拍） | `SPR50BF__reg_leg.sh`（`7eef590e`／LF116） | `SPR50BF__regpost.log`（`4579a006`／117,053B／LF1,082） | `RG|VERDICT|PASS`・`^[ERR]`=0・含[ERR]=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・`ok=false`=0・`红=非零`=0・`problems=0`・**E1 `a67ff557`・漂=0・指纹逐条不等=0**・seed 钉住 `rng=12345→12345` ×2・done 段枚=9 不符枚=0・`P4 png=99 base=21 walk=18 idle=18 die=18 hurt=6 attack=5 combo=5 skill=5 orphans=0 不在名单的基帧=(无) remains=3 配OK=3`・真档新件=0 |
| 留痕层臂（T004 复验・RULER=3200・TAG=post） | `SPR50BF__tier_leg.sh`（`d527fbe9`／LF108） | `SPR50BFT__post.log`（`d1345ec1`／111,102B／LF794） | `SP50T|VERDICT|PASS`・E1 `a67ff557` 漂=0・`TIER done checked=72 declared=72 failed=0・家集=18・档R=3・档B=15・不入痕=11・等值false行=0・双档数=0・形制不符=0・像素不符=0`・GATE `true=18/false=0`・`T7 png总增量==0=true（基准 201・现读 201）`・`T1 档R==盘上 _remains.png 枚=true（3/3）`・GREY2 `done 9/9 failed=0・分母枚=3`・done 段枚=11 不符枚=0・真档新件=0 |

回归 1 腿白名单闸（本票唯一改点・⛔ 松闸＝只加名不减判据）：`EXP12`＝本票六 png＋六边车逐名排序全等・`RES_N=12` 与 `GOT12` 双条同判，不合即 `exit 6` 不起腿。

## 五・噪声逐条归因（⛔ 未解释项）

1. **import 日志内 ERROR/FAILED=18 枚**＝BGM 一族，与 ogre（`925216c3`／45,709B）、minotaur（`af4fe703`）两票逐字同族：6 枚「WAVE 而非 PCM」＋6 枚 `f.is_null()`＋6 枚空 `bgm_*.sample`。本票两家名出现在 import 日志 27 次＝全为进度行，入 ERROR/FAILED 行 0 次。
2. **回归腿 WARNING=23 枚**：全部 `[S47-XICON-FALLBACK]`（book 8／clock 3／bomb 3／face 2／cards 2／boots 2／ears 1／dot 1／diamond 1）＝在册 UI 图标回退族，与素材无关・`ObjectDB instances leaked at exit`=0。
3. **留痕层臂 `^ERROR`=1 枚**＝`ERROR: 1 resources still in use at exit`（引擎退出期登记残留，在册各腿皆有）・`SCRIPT ERROR`=0。
4. **行数量差 LF1,082 vs T015 腿 LF1,095＝净 −13 枚**：按探针前缀族直方图逐族闭合（尺口已落盘＝`logs/SPR50BF__famdelta.txt`／`09feee81`・族数 40）＝`_其它 −8（249→241）`、`SMOKE-STALL −6（35→29）`、`SMOKE-DOOR −2（41→39）`、`SMOKE −1（128→127）`、`SMOKE-NAV −1（16→15）`、`WARNING −1（24→23）`、`SMOKE-E +6（33→39）`＝合计 −13✓。此七族皆**自动驾驶路径深度族**（同一钉住 seed 下的走位抖动），与素材无关；其余 **33 族枚数全等**，含全部面向素材的探针：`SMOKE-CELL=157・SMOKE-ATTACH=49・SMOKE-RESIDUE=62・SMOKE-RESIDUE-GRAY=18・SMOKE-RESIDUE-SHARE=18・SMOKE-RESIDUE-RNG=38・SMOKE-RESIDUE-NOGHOST=38・SMOKE-META=3・SMOKE-START-BUFFER=17`。E1 指纹不等枚=0 已独立坐实「跑到的世界没变」。
5. **P4 位移属预期白名单内**：`png 93→99`、`attack/combo/skill 3→5`、`配OK=3／remains=3／base=21／walk=18／idle=18／die=18／hurt=6／ids 面` 逐字未变；`orphans=0`・`不在名单的基帧=(无)`。工令所设「ATTACH/png 计数类探针因新 6 png 而红 ⇒ 停报」条款**未触发**——计数按在册口径自然增长且 `problems=0`，⛔ 自改断言。

## 六・自曝（本窗自己的工序瑕疵）

1. **预快照计数尺口写坏一次**：核「六枚 png 已在盘、边车 0」时用了 `grep -c -E '^(beholder|faerie)_'`，命中 22（在册的 `beholder_idle.png`／`faerie_*_remains.png` 等同期前缀件全被算进来）。改为锚定式 `^  (beholder|faerie)_(combo|attack|skill)\.png$` → 6 png／0 边车（与 §三 一致）。瑕疵在**尺本身**，不是结果——落件闸（`EXP12` 逐名全等）从未因此放松。
2. **一条长链式命令因引号未过 bash**（内嵌 `sed 's@.*key=\([a-z_]*\).*@\1@'` 的括号触发 `unexpected EOF`），拆成两条短命令并改单引号后跑通。⛔ 未因此跳查任何判据。
3. **T015 自曝②已修进尺**：mtime 阈值本票直接钉 `T0YARD=2026-12-18 23:04:00`（HEAD 之后），未再出现「只抓到边车、漏掉 png」的旧坑。
4. 本轮另生过一枚与在册 `SPR50BF__md5check.txt`（`9eda7444`）内容全等的重复 scratch（`SPR50BF__frozen.txt`），已删自产件收口；在册件 ⛔ 未动。

## 七・卫生与候裁

- ⛔ commit／push／动 index＝本窗一律未碰。**候主窗 `git add` 的 12 枚未入仓 resources**：`resources/texture/monsters/{beholder,faerie}_{combo,attack,skill}.png` ＋ 同名 `.png.import`，另加本交付件。全仓 porcelain 恰 12＋本件＝无散落件（与 T005 的 boss_ref 三枚边车情形不同，本次无需追认）。
- 冻结表未动：`production/sprint-21/SPR21-FROZEN.md5` 面仍 `bf2feca8`／39 行・表内 png 条目 0・`md5sum -c` rc=0・OK=39・FAILED=0（输出在册 `logs/SPR50BF__md5check.txt`／`9eda7444`／914B／LF39）。
- ⛔ 动 scripts/、⛔ 动 data.gd、⛔ 动其它家任何件、⛔ 重编码／改像素：三腿 FACE 段 7 面全等・`scripts/` porcelain=0・`git ls-files -m resources`=0・回切 48/48 raw 字节全等＝四项各自独立坐实。
- 沙箱隔离：三腿各用独立 APPDATA（`appdata_imp/SPR50BF-imp`／`appdata_reg/SPR50BF_reg`／`appdata_tier2/SPR50BFT_post`），每腿 `guard_instance.sh` rc=0 才起，真存档 `C:/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1` 新于起程的文件枚=**0**（三腿各测）。每腿新 TAG・⛔ 覆写旧 log（覆写闸在 `tee` 建件之前判）。
- 额度⑲：本票起窗用 1 趟／返工 0 次（三腿一次到位）。

## 八・复现

```bash
cd /d/Create/Game/test-1
python _tools/s50_bf/SPR50BF__build.py                      # §一 §二・⛔ 目标已在盘即 exit 3
bash _tools/s50_bf/SPR50BF__imp_leg.sh                      # §三・四口自证（须先有 logs/SPR50BF__pre.txt）
python _tools/s50_bf/SPR50BF__verify.py                     # §二・只读复验，退出码＝🔴枚（须 0）
TAG=post2 bash _tools/s50_bf/SPR50BF__reg_leg.sh            # 回归 1 腿（⛔ 同 TAG 重跑＝覆写闸拦）
TAG=post2 RULER=3200 VFACE=dc8c33a3 bash _tools/s50_bf/SPR50BF__tier_leg.sh   # 留痕层臂
md5sum -c production/sprint-21/SPR21-FROZEN.md5             # 冻结表 39/39 OK
```
