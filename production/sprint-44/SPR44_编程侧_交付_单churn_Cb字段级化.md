# SPR44 编程侧交付（切片外单·三）· churn **C-b 字段级化**

交付：编程侧　　日期：2026-12-06　　对应单：`SPR44_实施单_编程侧_切片外单_churn_Cb_字段级化.md`（158 行・§〇／§二／§二′／§二″／§三 H-1～H-6／§五 1～7）
时刻区间：19:58:16–20:04:24（逐表自带秒级时刻・锁态・树态＝裁-343 三样齐）
本单⛔ 动 `.gd`：交付全程树态＝**α**（`game_main.gd=e14f67cb`／`player.gd=67a85d80`，由新尺头部现印，⛔ 我手抄）

---

## 〇、交付物与身份（现场复算・非自报）

| 件 | md5／LF／字节／CR | 身份来源 |
|---|---|---|
| **`_tools/spr44_churn_v2.py`**（新尺・本单主体） | `074cc198`／653／27055／0（制表符缩进 1153 处） | 20:04:24 现算 |
| `_tools/spr38_churn.py`（旧尺・**⛔ 动**） | `134faaf75aea1ad6f33b9a6f83362695`／114／4597／0 | 见 §一 |
| `_tmp/spr44_cv2_falsify_200424.txt` | `bc2faa36`／40／7470／0 | H-1 逐字（末行 `VERDICT=EXIT_HAS_TEETH`） |
| `_tmp/spr44_cv2_h5a_null_200424.txt` | `01d4741a`／70／7072／0 | 同树空白组（末行 `SENTINEL rc=1 hard=2 soft=0 cmp=18 thicksum=92 uniqfile=0 uniqrec=0`） |
| `_tmp/spr44_cv2_h5b_cross_200424.txt` | `8c7cbd45`／73／7220／0 | PRE-vs-POST 组（末行 `SENTINEL rc=0 hard=0 soft=5 cmp=18 thicksum=92 uniqfile=0 uniqrec=0`） |
| `_tmp/spr44_cv2_oldruler_null_200307.txt`／`_cross_200307.txt` | 旧尺同两组的逐字输出（真 rc 各＝**1**） | §九-5 |
| `_tmp/spr44_fmtlint.py`（本单顺带的新机检件） | `2764fd97`／168／6779／0 | 见 §十一 |
| **α 交付件被本批追加后的身份**（`SPR44_编程侧_交付_单α_探针隔离缺口.md`・§13.9 版本史那一行指向这里） | 追加**前** `477736aa`／539／67671／0 → 追加**后** `0816344b`／577／75650／0（20:24:45 现算・增行 38＝块 36＋版本史行 1＋分隔空行 1） | 备份＝`_backup/spr44_docwb_200834/`・写后校验见 §九-11 |
| `_tmp/spr44_wbcheck_falsify_202437.txt`（写后校验件自己的反证臂・终版） | `fd7cf3a1`／17／1341／0 | 末行 `SENTINEL bytes=1300 crlf=0 arms=10 bad=0`・`VERDICT=CHECKER_HAS_TEETH` |
| **α 交付件被 裁-428／裁-430 标注改写后的身份**（同一件・第二次动盘） | `5f77e715`／LF 578／78737 B／CR 0 | 写前＝`0816344b`／577／75650 B／CR 0・备份 `_backup/spr44_docwb2_204305/`・时刻 20:52:30・锁 NO-LOCK・树 α・**只增 1 行（版本史）・LF 577→578・CR 仍 0**・`:392`／`:508` 两行的旧读数逐字留在新行内（标注式・非替换式） |
| 标注轮三件 `_tmp/spr44_doc_wb5_gen.py`／`_tmp/spr44_doc_wb5_verify.py`／`_tmp/spr44_doc_payload2.json` | `b1c9a4ad`／LF 177／10335 B／CR 0 ／ `4f6a2c01`／LF 162／8231 B／CR 0 ／ `624f2409`／LF 22／3590 B／CR 0 | 生成件现算值一律从盘上权威表抽列（表头下标定位）・⛔ 手填；校验件的现算值另做**独立再抽**一次比对（不是回读生成件的结论） |
| 校验件自己的反证臂 `_tmp/spr44_wb5_falsify_204829.txt` | `0cb65911`／LF 21／2753 B／CR 0 | 11 臂・点名判据全部命中・正对照 rc=0・`bad=0`・末行 `SENTINEL tail-line-ok rc=0・arms=11 bad=0`・真件未被改动＝True・突变只作用在 `_tmp/_wbprobe5/`（已删）|
| 裁-432 的闩候选件 `_tmp/spr44_beta/delta/slug.gd` | `5d16310a`／LF 1218／47659 B／CR 0 | 基线＝β2 `_tmp/spr44_beta/beta2/slug.gd` `d5952302`／LF 1215／47225 B／CR 0・工作树 α `scripts/slug.gd` `d8762203`／LF 1216／46678 B／CR 0（mtime 19:45:20・run2 还原断言）⇒ **盘上⛔ 被动过**・补丁件 `_tmp/spr44_delta_patch.py` `d1f57c27`／LF 97／6291 B／CR 0・lint 产物 `_tmp/spr44_gd_lint_out_205059.txt` `63e76bd9`／LF 7／454 B／CR 0 |

⚠ 同名早先版本（`*_200022`／`*_200054`／`*_200229`）＝新尺在 19:58–20:02 的**前几版**跑出的证据，按裁-371 **保留不删、不覆盖**；**20:04:24 那一组**才是对现在盘上 `074cc198` 这一版的复现件。
⚠ 写后校验臂的两份早先产物（`spr44_wbcheck_falsify_202415.txt`＝首跑・`_202425.txt`＝二跑）同样保留——它们那两轮报的「探针目录残留＝True」是**真**读数（首跑 `KeyError: '1'` 崩在第 1 臂前、留下 `_wbprobe/202405_1`），终版 `_202437` 才是清干净后的 `残留＝False`。

---

## 一、§二-1／H-4　旧尺**逐字节未动**（现场复算・带 rc）

```
$ python -c "…hashlib.md5(io.open('_tools/spr38_churn.py','rb').read())…"
spr38_churn.py md5=134faaf75aea1ad6f33b9a6f83362695 LF=114 B=4597 CR=0
H4_VERDICT=UNCHANGED
H4_RC=0
```

改后 md5 ＝ 改前 md5（`134faaf7…`／LF 114／4597 B），与单 §〇 基线表第一行逐字一致。旧尺行为也现跑了一遍作为对照（真退出码见 §九-5）：两组比对都印 `C-b=漂移` 且结论 `0/4 份同名日志三个子门全过 => FAIL`、**rc=1**。

新尺另起一件的理由照单执行：churn 口径跨批复用，就地改会烧毁已落台账的红／绿证据链（裁-311／裁-309）。

---

## 二、§二-2／§2′／§2″／⚠ C-a′ 的实现落点

| 单的要求 | 落点（本件） | 判据效果 |
|---|---|---|
| 键降到字段级 | `:82 RE_REC` 取 `(文件, 通道, 类done/gate, 序号)` → `fields()`（`:117`）逐字 `name=value` | 一个 `frame=` 差 1 只红它自己 |
| §2′-1 独有日志⇒FAIL | `compare()` 的 `uniq_files`（异或，⛔ 交集） | 计入硬项 |
| §2′-2 独有 (车,通道)⇒FAIL | `uniq_recs`（键异或） | 计入硬项 |
| §2′-3 同通道 `done` 条数不同⇒FAIL | **序号并进键**（`seq[key] += 1`） | 条数差＝独有记录 ⇒ 硬项 |
| §2′-4 反证臂含**删行** | 解析后臂（`:24 臂`）＋**原始文件臂**（`del_first_done`） | 两类都跑，见 §四 |
| §2″ 厚度两列 | `每通道最厚留集字段数` ＋ `Σ`（＋平均每对字段数） | 见 §六 |
| ⚠ C-a′ 纳 `expect=`、⛔ 纳 `measured=` | `collect()` 只在断言行上 `find(" expect=")`，截到 ` ok=` 前 | 反证臂 35 专证它 |
| 解析卫生 | `missing_keys={  }` 花括号吃到 `}`；`gap=20—285` 拆 `gap_min`／`gap_max`；无 `=` 的残段并入上一字段（⛔ 丢字） | 反证臂 27／28 专咬这两环 |
| 单源留／剔表 | `POLICY`（`:45`）唯一来源；盘上有而表里没有 ⇒ `UNCLASSIFIED` ⇒ 硬项 | 反证臂 29 咬这条 |

🔴 与 `_tmp/spr44_cbf.py` 的差别照 §2′ 落实：本件比对**两侧全集**（⛔ 交集当全等）、**序号入键**（条数差看得见）、且反证**动的是日志文件字节**（见 §四）——那句「整链有牙」现在才敢写。

---

## 三、§二-3／交付要求 2　留／剔全表（33 项・逐字段带理由・数字全实测）

实测列的三样都由 `--verbose` 现算（`在场`=两侧同键记录里该字段出现的记录数／`盘上漂`=同键逐字不等的次数／`判红`=落进硬项的次数），⛔ 手填（裁-424 同族纪律）。

### 3.1 同树空白组（`_tmp/spr44_alphaB_post` vs `_tmp/spr44_alphaD_null`・20:04:24・NO-LOCK・α 树）

```
   字段          桶   在场记录  盘上实测漂  本件判红  ・ 理由
   checked          留 在场= 13 盘上漂=  0 判红=0
   declared         留 在场= 13 盘上漂=  0 判红=0
   failed           留 在场=  8 盘上漂=  0 判红=0
   self_consistent  留 在场=  8 盘上漂=  0 判红=0
   missing_hits     留 在场=  4 盘上漂=  0 判红=0
   missing_keys     留 在场=  4 盘上漂=  0 判红=0
   old_name_hits    留 在场=  4 盘上漂=  0 判红=0
   cycle            留 在场=  4 盘上漂=  0 判红=0
   time_scale       留 在场=  4 盘上漂=  0 判红=0
   vol_db           留 在场=  4 盘上漂=  0 判红=0
   gap_min          留 在场=  4 盘上漂=  0 判红=0
   suppressed       留 在场=  4 盘上漂=  0 判红=0
   idle_frames      留 在场=  1 盘上漂=  0 判红=0
   d_physics        留 在场=  1 盘上漂=  0 判红=0
   hp               留 在场=  1 盘上漂=  0 判红=0
   max              留 在场=  1 盘上漂=  0 判红=0
   swings_total     留 在场=  1 盘上漂=  0 判红=0
   draws_total      留 在场=  1 盘上漂=  0 判红=0
   entry            留 在场=  5 盘上漂=  0 判红=0
   physics_frame    留 在场=  5 盘上漂=  1 判红=1   ← 🔴 见 §五
   waited_beats     留 在场=  1 盘上漂=  1 判红=1   ← 🔴 见 §五
   room_state       留 在场=  1 盘上漂=  0 判红=0
   gap_max          剔 在场=  4 盘上漂=  2 判红=0
   frame            剔 在场=  4 盘上漂=  4 判红=0
   idle_frame       剔 在场=  5 盘上漂=  5 判红=0
   d_process        剔 在场=  1 盘上漂=  0 判红=0
   walk_ticks       剔 在场=  8 盘上漂=  4 判红=0
   moving_ticks     剔 在场=  4 盘上漂=  1 判红=0
   step_plays       剔 在场=  4 盘上漂=  1 判红=0
   hz_walk          剔 在场=  4 盘上漂=  2 判红=0
   hz_moving        剔 在场=  4 盘上漂=  1 判红=0
   hz_ceiling       存疑 在场=  4 盘上漂=  0 判红=0
   source_line      存疑 在场=  5 盘上漂=  0 判红=0
   盘上有而表里没有（⇒ UNCLASSIFIED・须补表）：无
   表里有而本素材没出现（⇒ 该条理由⛔ 由本素材证明）：无
```

PRE-vs-POST 组（`alphaB_post` vs `betaB_post2`）同一张表只在三行上不同：`physics_frame 盘上漂=0`、`source_line 盘上漂=5（判红 0・计位移）`、`d_process 盘上漂=1`。逐字在 `_tmp/spr44_cv2_h5b_cross_200424.txt:33-69`。

### 3.2 每条理由的落点（本件 `POLICY` 内逐字，摘关键几条）

- `gap_min` 留：`gap=MIN—MAX` 前段，恒 20 且它本身是判据＝`scripts/game_main.gd:533`。
- `suppressed` 留：判据位＝`game_main.gd:533` 要求 `_step_suppressed == 0`，累加在 `player.gd:761`；**单 §二-3 未列，按盘上补**。
- `cycle` 留：整段逐字（`/20f` 是图集帧数，改资产即变）——⛔ 只比 `0.3333` 那一段（§九-4）。
- `walk_ticks` 剔：链路 `_physics_process:581→_update_anim:646→moving:680→_tick_footsteps:723→:754`，门槛读 `sprite.animation`／`is_playing()`（`player.gd:698,710,718`）＝播放推进在渲染墙。
- `hz_*` 剔：`game_main.gd:512`／`:513` 分子分母双漂；`hz_ceiling`（`:514`＝1/cycle）只由常量导出 ⇒ 转『存疑』并列两口径。
- 单 §二-3 起点表覆盖 16 项，本件按盘上补到 **33 项**（补的 17 项：`missing_keys`／`old_name_hits`／`vol_db`／`suppressed`／`idle_frames`／`d_physics`／`hp`／`max`／`swings_total`／`draws_total`／`entry`／`waited_beats`／`room_state`／`idle_frame`／`d_process`／`step_plays`／`source_line`）。**⛔ 表不全不是我的选择**：本件对表里没有的字段判 `UNCLASSIFIED`⇒FAIL（反证臂 29 咬这条），所以漏项只能以「补进表＋写明依据」收口。

---

## 四、H-1／交付要求 3　反证臂**逐字**实测（35 臂・含正对照行・含落地数）

```
反证臂（裁-370／单 §三 H-1）・素材 _tmp/spr44_alphaB_post・done+gate 记录 18 条・时刻 20:04:24
本素材里出现过的『留』字段 22 个（逐字段各造一次错）：checked cycle d_physics declared draws_total entry failed gap_min hp idle_frames max missing_hits missing_keys old_name_hits physics_frame room_state self_consistent suppressed swings_total time_scale vol_db waited_beats
  1 正对照 A vs A（不造错・须全绿）   须全绿 ⇒ ✅ 符合期望 ｜ 命中=0 落地=0 硬项=0 存疑=0 位移=0 fa=0 旧口径判漂文件=0
  2 改值・留集(解析后) checked→T     须硬项>0 ⇒ ✅ ｜ 命中=13 落地=13 硬项=13
  3 改值・留集(解析后) cycle→T       须硬项>0 ⇒ ✅ ｜ 命中=4 落地=4 硬项=4
 …（4–23 同一形状，逐字段 22 臂全 ✅：d_physics 1／declared 13／draws_total 1／entry 5／failed 8／gap_min 4／hp 1／idle_frames 1／max 1／missing_hits 4／missing_keys 4／old_name_hits 4／physics_frame 5／room_state 1／self_consistent 8／suppressed 4／swings_total 1／time_scale 4／vol_db 4／waited_beats 1）
 24 删行(解析后)・删一条 done         ✅ ｜ 命中=1 落地=1 硬项=1
 25 条数(解析后)・复制一条 done        ✅ ｜ 命中=1 落地=1 硬项=1
 26 字段单缺・删掉留集 self_consistent  ✅ ｜ 命中=1 落地=1 硬项=1
 27 解析环・cycle 的 20f→21f          ✅ ｜ 命中=4 落地=4 硬项=4
 28 解析环・missing_keys 两空格→空格x   ✅ ｜ 命中=4 落地=4 硬项=4
 29 未分类字段・注入 brand_new_field    ✅ ｜ 命中=1 落地=1 硬项=1
 30 独有日志・head 侧多一个文件名        ✅ ｜ 命中=1 落地=1 硬项=1
 31 删行(原始文件)・删一条 done         ✅ ｜ 命中=1 落地=1 硬项=1 旧口径判漂文件=1
 32 条数(原始文件)・原样复制一条 done    ✅ ｜ 命中=1 落地=1 硬项=1 旧口径判漂文件=0
 33 字段单缺(原始文件)・删 suppressed= 整段 ✅ ｜ 命中=4 落地=4 硬项=4 旧口径判漂文件=4
 34 改值(原始文件)・checked +1          ✅ ｜ 命中=13 落地=13 硬项=13 旧口径判漂文件=4
 35 C-a′(原始文件)・expect +1        须 C-a′ 漂・C-a 同 ⇒ ✅ ｜ 命中=233 落地=195 硬项=0 fa=2
原始文件臂产物已清理：5 个目录（_tmp\_cv2_probe）
臂数=35・不符=0・留集字段臂=22・其中原始文件臂=5
VERDICT=EXIT_HAS_TEETH
```

`rc=0`（本件规定：`bad==0 ⇒ 0`）。三样齐断言逐臂自带：**命中>0**（⛔ 空转）・**落地>0**（no-op 即判空转）・**正对照先跑且必须全绿**（臂 1）。臂 32 **原样复制**一行，⛔ 顺手改值——否则「条数臂」会被偷换成「改值臂」。臂 35 同时证明旧口径 `C-a` 对 `expect=` **结构性失明**（`fa` 只翻第 2 位）。

原始文件臂的产物落 `_tmp/_cv2_probe/<时刻>/`（⛔ 冒充真实日志），跑完自动删目录（本轮 5 个），`_tmp/_cv2_probe` 根也已清空删除。

---

## 五、H-2　`physics_frame` 对照组：留在集里（照单），但**它的前提在盘上不成立**

1. H-2 要求的逐字印出：`POLICY:65` `("physics_frame", "留", "🔴 H-2 对照组：盘上 done 行 0 命中，只在 gate entry= 行 ⇒ 本件把 gate 行纳进集")`，且 `--verbose` 表里 `physics_frame 留`。✅ 这条做到了。
2. 🔴 但单 §二-3 给的理由「同树两跑 **8/8** 完全相同」与盘上不符，现场 grep：

```
$ grep -c "physics_frame=" _tmp/spr44_alphaB_post/*.log
spr44_base.log:1  spr44_cal.log:1  spr44_ling.log:2  spr44_melee.log:1     ← 共 5 条，⛔ 8 条
$ grep -h "physics_frame=" _tmp/spr44_alphaB_post/*.log | grep -c "] done"   → 0
$ grep -h "physics_frame=" _tmp/spr44_alphaB_post/*.log | grep -c "] gate"   → 5
$ grep -n "physics_frame" scripts/game_main.gd
496:  [SMOKE-S43-AUDIO] gate entry=… physics_frame=…（print）
9668: [SMOKE-LING]      gate entry=… physics_frame=…（print）
```

⇒ `physics_frame=` **只存在于 `gate` 行**（旧尺的 `RE_DONE` 只收 done 行，所以旧尺从来没比过它）；而且**同树两跑它确实漂**：`SMOKE-LING/gate#1 physics_frame: '525' → '534'`、`waited_beats: '524' → '533'`（§六 逐字），只有 AUDIO 的 4 条 gate 恒 `500`。

3. 后果：只要 `physics_frame=留` 逐字保留，**同树空白对照就结构性不可能全绿**（每跑一次 LING 都漂）。我**没有**擅自把 LING 的这两格剔掉（⛔ 改判据），改成把事实印出来交你裁：见 §十 甲／乙。

---

## 六、H-3／交付要求 4　两口径并排读数（各组一份）

### 6.1 同树空白组（α 第 1 跑 vs α 第 2 跑）・20:04:24・NO-LOCK・α

```
| 日志 | 旧・整行集合级 | 新・字段级留集 | 留集漂 | 存疑漂 | 记录数 base/head | C-a | C-a′ | C-c |
| spr44_base.log  | 漂 | 同      | 0 | 0 | 3/3 | 同 | 同 | ERR 0/0・okf 0/0・SE 0/0・vp 0/0 |
| spr44_cal.log   | 漂 | 同      | 0 | 0 | 5/5 | 同 | 同 | ERR 0/0・okf 0/0・SE 0/0・vp 0/0 |
| spr44_ling.log  | 漂 | 🔴 漂   | 2 | 0 | 6/6 | 同 | 同 | ERR 0/0・okf 0/0・SE 0/0・vp 0/0 |
| spr44_melee.log | 漂 | 同      | 0 | 0 | 4/4 | 同 | 同 | ERR 0/0・okf 0/0・SE 0/0・vp 0/0 |

🔴 留集字段漂 2 处：
   spr44_ling.log SMOKE-LING/gate#1  physics_frame: '525' → '534'
   spr44_ling.log SMOKE-LING/gate#1  waited_beats:  '524' → '533'
== churn v2 结论：硬项 2（独有文件 0・独有记录 0・留集漂 2・未分类 0・重名 0・字段单缺 0）・软项 0・旧口径判漂文件 4/4・C-a=同 C-a′=同 ⇒ FAIL
```

### 6.2 PRE-vs-POST 组（α 未打补丁 vs β 已打补丁）・20:04:24・NO-LOCK・树态 α（＝比对的是**日志**，⛔ 树）

```
| 日志 | 旧・整行集合级 | 新・字段级留集 | 留集漂 | 存疑漂 | 记录数 base/head | C-a | C-a′ | C-c |
| spr44_base.log  | 漂 | 同 | 0 | 1 | 3/3 | 同 | 漂 | ERR 0/0・okf 0/0・SE 0/0・vp 0/0 |
| spr44_cal.log   | 漂 | 同 | 0 | 1 | 5/5 | 同 | 漂 | … |
| spr44_ling.log  | 漂 | 同 | 0 | 2 | 6/6 | 同 | 漂 | … |
| spr44_melee.log | 漂 | 同 | 0 | 1 | 4/4 | 同 | 漂 | … |

⚠ 位移型 source_line 漂 5 处＝代码行号挪了，⛔ 行为变化：
   base/cal/melee  SMOKE-S43-AUDIO/gate#1  source_line: 596 → 599
   ling            SMOKE-LING/gate#1       source_line: 9651 → 9655
== churn v2 结论：硬项 0・软项 5（位移 5）・旧口径判漂文件 4/4・C-a=同 C-a′=漂 ⇒ PASS
```

厚度两列（裁-350・两组同值）：`SMOKE-S43-AUDIO#done 11`／`SMOKE-S43-BELL#done 5`／`SMOKE-HP#done 4`／`SMOKE-LING#done 4`／`SMOKE-LING#gate 4`／`SMOKE-MELEE#done 4`／`SMOKE-CAL-THEME#done 2`／`SMOKE-CAL-THEME-S31#done 2`／`SMOKE-S43-AUDIO#gate 2`；`Σ=92`・可比记录 18 对 ⇒ 平均每对 **5.1** 个字段。⛔ 按「1 条全等＝1 件事」计。

⚠ 口径扩张要挑明：新尺把 **gate 行**也收进比对集（旧尺只收 done），所以「新多比了 5 条记录」是**扩张**、⛔ 静默——它正是 `physics_frame`／`source_line` 被看见的原因。

---

## 七、H-5／交付要求 5　α 的 C-b 红**归谁**（给数）

| 组 | 旧尺（整行） | 新尺（字段级留集） | 新尺多出的证据 |
|---|---|---|---|
| 同树空白 | 4/4 文件漂・rc=1 | 硬项 **2**（都在 `SMOKE-LING/gate#1`） | 旧尺 4/4 漂里 **3 个文件**（base／cal／melee）新尺判**同**；剩下的 2 处红全落在 ling 的 gate 行＝§十 待裁项 |
| PRE-vs-POST | 4/4 文件漂・rc=1 | 硬项 **0**・软项 5（全是 `source_line` 位移） | β 改动**没有**动任何一个留集字段值 |

**结论（数・由 §3.1 那张表现算，⛔ 形容词）**：
- 跨树盘上漂合计 **26 处**＝『剔』**21**（`idle_frame` 5／`frame` 4／`walk_ticks` 4／`gap_max` 2／`hz_walk` 2／`moving_ticks` 1／`step_plays` 1／`hz_moving` 1／`d_process` 1）＋『存疑・位移』**5**（`source_line`），而『留』＝**0**（在场 92 个字段实例全等）。
- 同树空白组同口径＝『剔』**20**＋『留』**2**（＝`physics_frame`／`waited_beats` 各 1・同一 gate 记录）。
⇒ 跨树那批红**归尺子**（粒度错：26 处里 21 处是渲染墙派生、5 处是行号位移，**没有一处**落在 C-b 的本职判据字段上）。空白组剩下的 **2** 处⛔ 归 β（同树两跑都漂）也⛔ 归改动——它归 §五 那条口径矛盾（LING gate 上这两格是渲染墙派生，却按 H-2 钉在『留』）。⇒ 按单 §三 H-5 的措辞：**新尺把空白组从 4/4 文件降到 1/4 文件、2 个字段**；剩下 2 个字段是口径待裁项，我回话给你，⛔ 自裁。

---

## 八、交付要求 6　`moving_ticks` 存疑的处置结果：**补到了注入函数 ⇒ 归『剔』**

补证链（全部现场 `grep -n`，20:03 复算）：

| 环节 | 证据 |
|---|---|
| 计数点 | `scripts/player.gd:749` `_step_moving_ticks += 1`（在 `_tick_footsteps(moving)` 体内・`:746`） |
| 唯一门槛 | `scripts/player.gd:680` `var moving := velocity.length() > 8.0` |
| `moving` 所在函数被谁喂 delta | `scripts/player.gd:646` `_update_anim(delta)`，由 `scripts/player.gd:581 func _physics_process(delta)` 调用 |
| `velocity` 怎么来的 | `scripts/player.gd:634` `velocity = velocity.move_toward(target_vel + _knock, ACCEL * 60.0 * delta * terrain_accel_mult)` ← **raw `delta`** |
| 决策侧（单里没坐实的那一步） | `scripts/player.gd:629` `input_vec = _autopilot_move(delta)` → `scripts/player.gd:2778 func _autopilot_move(delta)`，内部 `_door_wait += delta`（`:2790`）／`_wander_t -= delta`（`:2799`）＝**同样 raw delta** |
| 既有口径声明（裁-312 要求的『零新增』类grep） | `scripts/player.gd:198` 「🔴 E6：新增计时一律走 `Game.FIXED_DT`，⛔ raw `delta`（实测喂进 `_update_anim()` 的 delta=0.03333＝1/60×`Engine.time_scale`2.0，≠FIXED_DT 0.016667）」——**这条已把『喂进 `_update_anim` 的是 raw delta』写成项目事实** |

⇒ `moving_ticks` 与 `walk_ticks` **同一个根**（raw-delta 决定的速度阈值），⛔ 拍定累计量。盘上实测也一致：同树两跑 `moving_ticks 在场=4 漂=1`、`step_plays 在场=4 漂=1`。处置：**剔**，理由逐字写进 `POLICY:73`。本单⛔ 动 `.gd`，故**只改尺子侧的桶**；要不要把 `_tick_footsteps` 改走 `FIXED_DT` 是另一张单（已列 §十）。

---

## 九、交付要求 7　如实报（本单过程中新发现的缺陷／假红／口径漏洞）

1. **单 §二-3 的 `physics_frame=` 行依据过期**（写「同树两跑 8/8 完全相同」）：盘上只有 5 条 gate 行带它，且 LING 那条同树就漂（§五 的 grep）。⇒ 该行的**理由**要改，**处置**（留）我照单没动。
2. **单 §二-3 起点表漏 17 个盘上字段**（§3.2 列了名单）。本件的 `UNCLASSIFIED⇒FAIL` 会把这些漏项**当场咬红**（反证臂 29 证明这条闸有牙），所以是「补表」⛔「绕过」。
3. **单 §一-1 那句「α 的 C-b 跨树报 3/4 漂」实测是 4/4**：`python _tools/spr38_churn.py _tmp/spr44_alphaB_post _tmp/spr44_betaB_post2` → 4 份日志每份都印 `C-b=漂移`、结论 `0/4 … => FAIL`、rc=1（逐字 `_tmp/spr44_cv2_oldruler_cross_200307.txt`）。
4. **`_tmp/spr44_cbf.py` 另两处缺陷**（除单已坐实的交集／取末条）：
   - `:104 main()` 恒 `return 0` ⇒ **出口⛔ 接判定**（裁-370 同族）：它的 `rc=0` 只能证明「跑到了」，⛔ 证明「判绿」。
   - `:22 RE_PAIR` 的值式只吃 `\d+\.\d+｜\d+｜true｜false｜-?\d+(—\d+)?` ⇒ `cycle=0.3333s/20f` 被截成 `0.3333`，**图集帧数 `/20f` 从来⛔ 进它的比对集**。本件靠「花括号吃到 `}`＋残段并入上一字段」修掉（反证臂 27 咬这条）。
5. **我自己的一次 rc 误读（已纠）**：第一次跑旧尺写成 `python … | tr -d '\r' > file; echo $?`，拿到的是**管道末位 `tr` 的 rc＝0**，⛔ 是 python 的。已用 `${PIPESTATUS[0]}`／直接重定向重测 ⇒ 两组真 rc 都＝**1**（`_tmp/spr44_cv2_oldruler_{null,cross}_200307.txt`）。早先那两份带错 rc 说法的 `*_200245.txt` 已删（它们只存 stdout，正文没错，但为了不让人顺着我的错 rc 读）。
6. **`spr44_beta_run2_summary_191306.txt` 的两处遗留**（⛔ 我改已交付证据，只登记）：
   - stage W 的 churn 差异行被编排件按 ~150 字符截断 ⇒ 尾部 `gap=`／`frame=`／`self_consistent` 没进汇总（现在 §六 用新尺逐字补齐）。
   - `:181` 仍写「主判 N=15／复核 N=21」＝裁-403 之前的旧标注（权威表已按主判 **N=21** 出，见 §十二）。
7. **`spr44_base.log` 的 `C-a=同(0/0)` 是空对照**（那份日志没有 `[SMOKE*] #N` 断言行）。旧尺／新尺都把它读成「同」。⛔ 我改判据，登记为待裁：建议「`0/0 ⇒ 记 UNTESTED`」。
8. **格式串崩溃伪装成判定**这一类，本单起用新机检件堵（§十一），并给 `spr44_beta_reemit.py` 加了崩溃闸（`VERDICT=CRASH・rc=3`），⛔ 再让 `TypeError` 的 rc=1 冒充「不支持回落」的结论 rc。
9. **落 α 交付件那一轮，我自己的追加件连着两次落错**（第三次撞 §13.15-A 同一形状＝机检件的出口接了一个自己算错的判定），逐条：
   - `_tmp/spr44_doc_wb2.py`（`46277058`／98／4234／0・mtime 20:13:51＝**跑过的那版**）把新块接在 **EOF** ⇒ §13.14–13.17 落在 `### 13.9 本件版本史` 之后，与本件既有体例（§13.10–13.13 都在版本史之前）打架。写后自证打印 `VERDICT=APPEND_ONLY・rc=0`＝**它对「落错位置」全盲**（它只验「⛔ 改上文」，没验「落在哪」）。已从备份整件还原（还原后＝`477736aa`／539・与写前逐字节相同），盘上⛔ 留该版（写后身份 `866fb85a`／572 只存活在本件与回话里）。
   - `_tmp/spr44_doc_wb3.py`（`df95f0b6`／138／6594／0・mtime 20:16:40）落点改对（版本史之前），但它的**回读自证行按 EOF 偏移切非空行投影** ⇒ 打印 `🔴`・rc=1＝**假红**（判据错、写没错）。我用独立一次算术复核证明了这一点（非空行 409→436・被删／被改的原有非空行 **0**・新增 27 行逐字＝当时那版块 26 行＋版本史行），然后仍选择**再还原一次**（回 `477736aa`）＋修偏移另落第四版，⛔ 拿「内容反正对」把 rc=1 混过去。
   - 终版 `_tmp/spr44_doc_wb4.py`（`4d0ea575`／146／6930／0）＝**整件逐行重构比对**（`nl == before[:i_head] + block + [""] + before[i_head:i_row+1] + [NEW_ROW] + before[i_row+1:]`）・`落点＝第 528–563 行`・`整件回读逐行比对＝PASS`・`VERDICT=APPEND_ONLY`・rc=**0**（20:22 现跑）。⚠ 它打印的「版本史新行＝第 537 行」是**标签算错**（用了插块前的下标・真值 `:574`＝grep 现算），同一类洞第 4 次，登记在册。
10. **写前断言为什么必须钉「锚序」**：wb2 那一版只断言两个锚各自唯一，⛔ 断言「块在版本史之前」⇒ 一个纯位置错误能拿 rc=0。本件把它写进 `fails`：`head-anchor`／`row-anchor` 各须＝1・`h_head[0] < h_row[0]`・行锚必须是表格最后一行（`before[i_row+1].strip()==""`）・块首行必须是 `### ` 标题。
11. **写后校验模板件（`cjk-ledger-doc-writeback` 自带）对「中段整段追加」有四处伪红**，我另落了参数化副本 `_tmp/check_after_write2.py`（`0cc2dd0c`／150／7581／0）并给它自己跑了 **10 臂反证**（`_tmp/spr44_wbcheck_falsify_202437.txt`＝`fd7cf3a1`／17／1341・`VERDICT=CHECKER_HAS_TEETH`・`bad=0`）。四处＝① `LINECOUNT` 硬 bound＝增 20 行（本批 38 行・整段追加必超）；② `UNRENDERED-FMT` 把反引号里**逐字引用的缺陷串**（`%d`／`%.1f`・现算 7 处豁免命中）当未渲染模板；③「⛔ 改上文」跑在含空行的整行 diff 上 ⇒ EOF 空行挪位被报成 `replace`；④ `TABLE-SPLIT`／`DOUBLE-BLANK` 按**绝对行号**比集合 ⇒ 中段插入把尾部原有空行整体下移，模板件对本批真报了 `:576/:577/:578` 三条伪红。收紧点⛔ 放宽判据：非空行只要被删／被改一条仍立刻红（臂 2／3 命中 `NOT-APPEND-ONLY`），表内插空行／新增块里造双空行仍命中（臂 7／8）。终跑＝`CHECK-GREEN・touched=38・空行抖动 0・豁免命中=7`（20:24・`--expect 38 --max-gain 40`）。
12. **标注轮我自己的三处缺陷**（全部由**我自己的反证臂**抓出・11 臂产物 `_tmp/spr44_wb5_falsify_204829.txt`）：
    - **反证臂自己会假绿**：第 6 臂原本写 `ls[irow].rsplit(" |", 1)[0] + " |"` 想「砍掉一列」，但 `rsplit(" |",1)` 命中的是**行尾**那一处 ⇒ 拼回去＝原串・**空突变**，而该臂当时报 `实rc=0`＝「期望红却绿」。这一形状与 §九-9 的 wb3 假红是同一族的**反面**（那次是判据错报红，这次是突变没生效报绿）・都是「臂没咬到它就宣称咬到了」。处置＝改成按竖线切列再并列，并给每臂加**触发门数**列，把「一条臂同红几个门」照实印出来（⛔ 单门证明）・产物 §表第三列。
    - **把投影下标当文件行号印**（第三次撞指针卫生那条）：校验件第一轮印「标注式改写 `:301`／`:388`」，真落点是 `:392`／`:508`（`grep -n` 现坐实）。原因是我把 diff 跑在**非空行投影**上（为了躲 EOF 空行抖动）・投影序号⛔ 等于文件行号。处置＝投影时并带一张 `An_ln`/`Bn_ln` 映射表，打印一律走映射。
    - **`list.count(前缀)` 当子串数**：δ 补丁件用 `b.count("\t\t\tGame.hitstop_t = (Game")` 想数「置位体没被改」，而 `b` 是**行列表**・`.count()` 走整行相等 ⇒ 恒 0・把一条正确的补丁判成 `BODY-DRIFT`（假红第 4 次・同一形状＝判据自己错）。处置＝改成整行逐字常量比对（`a.count(BODY)!=1 or b.count(BODY)!=1`）・并加印「非注释代码行差异＝恰好 1 行」这一条独立证明。
    - ⚠ 顺带记一条**没写歪**的：第一轮标注尝试（把「（全仓零命中）」挪位、把 `）` 位置改了）被校验件以 `NOT-ANNOTATION-ONLY` 拒掉・rc=1・文档还原回 `0816344b`，改成「续在单元格里」才落 ⇒ 那条门**真有牙**（上一轮的假红这一轮没复犯）。
13. **裁-432 我只交了能静态做完的那一半**（不是偷懒，是靶不在盘上）：闩的改判对象是 **β 树**的 `if Game.hitstop_t > 0.0:`（β2 `:1099`），而**工作树已在 19:45:20 还原成 α**（α 侧那一行根本不存在・是 `steps ∈ {4,6}` 那套）⇒ 就地翻闩要么空转、要么等于把整个 β 变更悄悄搬进工作树＝动你钉的收官基线。所以落**候选件** `_tmp/spr44_beta/delta/slug.gd`（β2＋闩・相对 β2 非注释代码行**只改 1 行**・`if Game.hitstop_t <= 0.0:`・注释里带「首击定档 vs α 的最后一次定档」那条已知语义差・⛔ 行号〔裁-302〕）・过 `_tmp/spr44_gd_lint.py` 三件 FLAG=0。**剩下那一半要 δ 排期**：H-3 断言（`hitstop_t` 未耗尽时再喂一发子弹命中 boss・断言其值逐字不变）＋反证臂（闩写坏成 `> 0.0` 必须转红・带正对照）都要跑 headless 车・而 headless 臂的时机被你排在 β 收官之后（恒绿尺复位跑同因由）。⇒ 未裁清单加一条**己**（见 §十）。

---

## 十、未裁清单（要你裁的，我⛔ 自裁）

| # | 待裁项 | 两个选项 |
|---|---|---|
| 甲 | `physics_frame`／`waited_beats` 在 **LING gate** 上同树就漂 | **甲-1** 按通道分桶：AUDIO gate 留作对照组，LING gate 这两格转『剔』（附 `player.gd` raw-delta 链证据）／**甲-2** 桶⛔ 动，把同树空白组的期望写成「≤2 处・逐条点名・每次跑都认」 |
| 乙 | `hz_ceiling` 由『剔』转『存疑』是否接受（实测恒 `3.00`・漂 0） | 接受（对照组）／驳回（按单原表剔） |
| 丙 | `source_line` 位移（跨树 5 处）计软项⛔ 计红，是否要另印「位移方向」 | 现口径／加印 |
| 丁 | `C-a` 的 `0/0` 空对照是否改判 `UNTESTED` | 改（另立单，⛔ 动旧尺）／不改 |
| 戊 | `_tick_footsteps` 是否改走 `Game.FIXED_DT`（本单⛔ 动 `.gd`） | 另立产品侧单／维持现状（则 §十-甲 必须选一个） |

---

## 十一、顺带交的机检件 `_tmp/spr44_fmtlint.py`（`2764fd97`／168／6779）

- 判据：`ast` 里每个 `"…" % (…)` 的**说明符个数**＝右操作数顶层元素个数；`%d` 拿到字符串常量（含经名字绑定的常量）另判 `TYPE`；孤立 `%` 判 `STRAY`。非空转计数：`SITE`／`VISITED`，`VISITED==0 ⇒ rc=3`。
- 反证（`--falsify`）4 臂＝元数少 1／元数多 1／`%d` 拿名字绑定的字符串（＝reemit 真 bug 形状）／孤立 `%`（＝本件自己咬到的形状）⇒ `ALL_DETECTED`。
- 真咬验证：对修复前的 reemit 副本复跑，命中 `TYPE …:262 第 10 个说明符 %d 拿到字符串 '主判'（经名字 key）`・rc=1。
- 本单自查：`python _tmp/spr44_fmtlint.py _tools/spr44_churn_v2.py` → **43 个百分号站点・可疑 0 处・PASS**（20:04:24）。

---

## 十二、β 收官侧的三件配套（同批已落，供你对台账）

| 件 | 身份 | 尾哨兵 |
|---|---|---|
| `_tmp/spr44_beta_v07table_194610.txt`（**权威** stage-S 表・主判 N=21） | `45e6991b`／86／6363／CR 0 | `SENTINEL tail-line-ok rc=1 bytes=6363 uniq_red=0 sha8=aaf2ece2` |
| `_tmp/spr44_beta_run2_summary_191306.txt`（β 编排收官） | `d2834ac6`／162／12913／CR 0 | `SENTINEL tail-line-ok rc=0 bytes=12913 aborted=0 sha8=d561eac8` |
| `_tmp/spr44_ruler_rerun_194741.txt`（恒绿尺复位跑） | `334f20d2`／59／4230／CR 0 | `SENTINEL tail-line-ok rc=0 bytes=4230 arms=13 bad=0 sahteeth=0 sha8=5a16f374` |

β 树落树后 `finally` 一律还原 α，收官断言 7/7 文件 md5＝α 基线（19:45:20）、锁已放（NO-LOCK）。三桶红频回落判定按裁-403／裁-405：**主判 N=21・rc=1＝本表⛔ 支持「统计显著的回落」**。措辞自查：表内 `已收敛` 命中 **4 处＝`:59`／`:62`／`:76`／`:80`，逐处都是 `⛔ 写「已收敛」` 的禁令形式**（`:76` 是那条硬规本身），**没有任何一处把它当结论写**——`grep -c 已收敛` 的 4 这个数字⛔ 读成「写了 4 次已收敛」。判定依据栏逐字＝「判定依据只能＝机理证据（H-1 两档／H-3 复位盘点）」。

---

## 十三、复现命令（逐条独立跑・退出码自己取）

```bash
python -W error::SyntaxWarning -m py_compile _tools/spr44_churn_v2.py
python _tmp/spr44_fmtlint.py _tools/spr44_churn_v2.py            # rc=0・43 站点
python _tools/spr44_churn_v2.py _tmp/spr44_alphaB_post --falsify # rc=0・臂数=35・不符=0
python _tools/spr44_churn_v2.py _tmp/spr44_alphaB_post _tmp/spr44_alphaD_null --verbose   # rc=1・hard=2
python _tools/spr44_churn_v2.py _tmp/spr44_alphaB_post _tmp/spr44_betaB_post2 --verbose   # rc=0・hard=0・soft=5
python _tools/spr38_churn.py _tmp/spr44_alphaB_post _tmp/spr44_betaB_post2                 # rc=1（旧尺・⛔ 动它）
```

三组素材的 `SMOKE_SEED` 都钉在 12345（H-6・`grep -h -m1 seed` 于 `spr44_alphaB_post`／`spr44_alphaD_null`／`spr44_betaB_post2` 各印 `[SMOKE] seed=12345`）⇒ ⛔ 钉种子产生的上百行假差异这一条排除。

---

## 十四、未完成项与风险／给测试工程师

- **未完成**：§十 五项待裁（甲尤其关键，它决定空白组能不能全绿）；churn v2 尚未接进 β 编排件（run2 stage W 仍调旧尺——本单⛔ 改已交付证据，接线的活等你裁完另指点）。
- **风险**：留集表 33 项与盘上字段是**绑死**的（`UNCLASSIFIED⇒FAIL`）——将来 done／gate 行加新字段，本尺会**红着**要求补表，这是设计意图，⛔ 当 bug 修。
- **运行条件**：只需 `_tmp/` 里已有的日志目录，⛔ 跑 Godot、⛔ 动树；任何时刻可重跑，产物写**新文件名**（裁-371）。
- **临时件处置**：探针目录 `_tmp/_wbprobe/`＝本批 10 臂跑完逐臂 `rmtree`・终轮断言「残留＝False」（`spr44_wbcheck_falsify_202437.txt` 尾行）；`_tmp/spr44_doc_wb2.py`／`wb3.py`（两版有洞的追加件）＋ 3 份 `spr44_wbcheck_falsify_2024{15,25,37}.txt` 按裁-371 **保留**作证据、⛔ 删；`_tmp/spr44_doc_block.md`（已整块落进 α 交付件的 scratch）・`_tmp/wb.py`・`_tmp/check_after_write.py`（模板件）属本批 scratch，登记在 α 交付件 §13.17 的清单里，**收官时随 `_tmp/` 一并点名**，⛔ 现在删（`_tmp/` 全留是既有规矩）。
