# SPR48・主理人核验・验证腿两尺（3200／9000）＝我窗四腿独立复现＋audio 泄漏归因＋两条门形缺口

- 核验人＝主理人窗・12-16 11:0x・对象＝编程侧 `d132347b` 10:46／10:47 交的两腿（`SMOKE_RESIDUE` 全开的在册门尺 3200 ＋ 留痕尺 9000）
- 立场＝**⛔ 采它自报数**：我自己跑了 **4 条腿**（A＝3200・B＝9000・C＝9000 关 `SMOKE_RESIDUE`・D＝3200 加 `--verbose`），命令与面值全在 §〇，逐门自己算。
- 结论在前＝**六门在我两条正测腿里全中、verdict 段与它逐字全等**⇒ 这两腿**可作为 knight 64 代进仓趟的"改前基线"入册**；但**本核验不构成进仓令**（依 ⑭）・且我复现过程中**挖出两条门形缺口＋一枚泄漏的真名**（§五／§六），其中一条是**我自己 12-15 挖的坑**（§七）。

## §〇・盘上现读面链（⑮・⑳・mtime 单调）

| 件 | md5-8 | 字节 | LF | CR | mtime |
|---|---|---|---|---|---|
| `scripts/validate.gd` | `23386713` | 136,551 | 2,619 | 0 | 12-16 10:43:43 |
| `scripts/assets.gd` | `52b6f446` | 37,015 | 800 | 0 | 12-16 09:29:56 |
| `scripts/slug.gd` | `7535e402` | 48,468 | 1,235 | 0 | （未变） |
| `scripts/game_main.gd` | `aad65aef` | 555,880 | 10,927 | 10,927 | （CRLF・未变） |
| `scripts/data.gd` | `ac37e52d` | 48,586 | 835 | 0 | （未变・⛔ 本趟改） |
| 它 `vleg1__r3200.log` | `53dff347` | 56,672 | 536 | 536 | 12-16 10:46:10 |
| 它 `vleg1__r9000.log` | `dd84fc59` | 65,304 | 674 | 674 | 12-16 10:47:28 |
| 我 `hm_vleg_run.sh` | `a887cc90` | 1,365 | 31 | 0 | 12-16 10:55:00 |
| 我腿 A（3200・residue 开） | `fb7b21c9` | 53,466 | 480 | 478 | 12-16 10:55:30 |
| 我腿 B（9000・residue 开） | `e9621312` | 69,171 | 742 | 740 | 12-16 10:56:36 |
| 我腿 C（9000・residue 关） | `f5f884b9` | 39,983 | 474 | 472 | 12-16 10:57:41 |
| 我腿 D（3200・`--verbose`） | `07eb376f` | 137,358 | 1,096 | — | 12-16 11:00:42 |
| 本核验件 | 见文末现读 | | | | |

- 环境＝`APPDATA=LOCALAPPDATA=_tools/spr48_scene/appdata`（我窗沙箱）・`--headless`・**串行四腿 ⛔ 叠跑**・起腿前 `pgrep -fi godot`＝**0 个进程**（作者屏面安全）・退出码四腿全 0（`timeout -k 20 420/600` 未触发＝A 26 s／B 66 s／C 65 s／D 25 s）。
- ⚠ CR 面照旧＝Godot stdout 天然 CRLF，⛔ 拿 CR0 卡日志（12-16 §H361 已自纠）。

## §一・六门（我自己算・A／B 两条正测腿）

| 门 | 我腿 A（3200） | 我腿 B（9000） | 它 r3200 | 它 r9000 |
|---|---|---|---|---|
| `[SMOKE] validate problems=` | **0** | **0** | 0 | 0 |
| done 条数 | **9** | **9** | 9 | 9 |
| 每条 `checked==declared` | **9/9** | **9/9** | 9/9 | 9/9 |
| `failed=` 之和 | **0** | **0** | 0 | 0 |
| `[ERR]` 原始计数 | **0** | **0** | 0 | 0 |
| `ok=false` | **0** | **0** | 0 | 0 |
| E1 指纹 | 见 §三 | 见 §三 | 见 §三 | 见 §三 |

九条 done 的 verdict 段原文（我腿 B・与我腿 A 除尺外逐条同值）＝

```
[SMOKE-CELL]         done checked=5  declared=5  failed=0 条带枚=25 remains逐家=13
[SMOKE-ATTACH]       done checked=9  declared=9  failed=0 png=59 ids=37
[SMOKE-S43-BELL]     done checked=7  declared=7 failed=0 old_name_hits=0 self_consistent=true
[SMOKE-HERO-ATLAS]   done checked=5  declared=5  failed=0 real=15 static=5 degenerate=0
[SMOKE-START-BUFFER] done checked=15 declared=15 cfg_restored_bytes=140/244（只报・随尺）
[SMOKE-DIE]          done checked=13 declared=13 failed=0 ids=13
[SMOKE-GSHADOW]      done checked=13 declared=13 failed=0 ids=13
[SMOKE-S43-AUDIO]    done checked=8 declared=8 failed=0 missing_hits=0（行尾计数器只报）
[SMOKE-RESIDUE]      done 留痕=41/44 灰版枚数=12 家数=12 材质=0 rng=12345→12345 …
```

- 🔴 **最后一条没有三元组**＝不是它写漏，是**这条腿整个不在门形里**（⇒ §六 缺口一・我已在进仓票里裁定本趟补）。
- `[SMOKE-S43-AUDIO]` 那行行尾嵌 `step_plays`／`walk_ticks`／`hz_*` 只报计数器＝**㊒ 的成因**，本轮再证一次（我腿 A `step_plays=8`／B `=4`，与判定无关）。

## §二・verdict 段跨窗对照（㊒・我自己那把刀）

比对键＝探针名 ＋ `checked=`／`declared=`／`failed=` 三段（不比行尾计数器・不比 `t=`／`[SMOKE-NAV]` 一族的实时抖动行）：

| 对照 | 探针集 | verdict 不等条数 |
|---|---|---|
| 我 A ↔ 它 r3200 | 9 ↔ 9・无单边缺项 | **0** |
| 我 B ↔ 它 r9000 | 9 ↔ 9・无单边缺项 | **0** |
| 我 A ↔ 我 B（同 env・不同尺） | 9 ↔ 9 | **0** |

⇒ **判收**＝留痕层这两腿在"断言面"上与我独立复现**完全同值**，且尺长不改变门形。它这趟没动三面之外的东西（`data.gd` 现读仍是 `ac37e52d`）。

## §三・E1 指纹（逐字・但**必须分 env 集**）

- 唯一行集 md5：我 A ＝ 我 B ＝ 它 r3200 ＝ 它 r9000 ＝ **`a67ff557`**（3 行・含 floor=1 那条打印两次・floor=2 一次）・**四腿逐字全等**。
- 我腿 C（同 9000 尺・**关掉 `SMOKE_RESIDUE`**）＝ **`6d800c27`**＝2 行・且是我 A 那套的**严格子集**（`C−A`＝空集・我算过）。
- 我此前 cell 腿日志（env 不含 `SMOKE_RESIDUE`／`SMOKE_DIE`）＝同一个 **`6d800c27`**。
- ⚖ **裁定入正典**＝E1 门只能**在同一个 env 集内**逐字比；跨 env 集出现"少一条"＝**层推进差异、不是漂移**。⇒ 进仓趟交件时 E1 面须报「与同 env 基线全等＋本次到达层数」，⛔ 拿别的 env 组合当漂移报、也 ⛔ 反过来把"子集"当"一致"蒙过去。
- ⚠ 顺带一条实测事实（**不升犯、但入册**）＝同种子同尺下 C 腿 t≈124 还卡在 floor=1 精英房（kills 冻在 31）、B 腿 t≈123 已在 floor=2（kills=94）⇒ **开关本身就是扰动源**，见 §五。

## §四・留痕腿读数面（原样・我给每个数下了定义）

```
[SMOKE-RESIDUE] done 留痕=41 灰版枚数=12 家数=12 材质=0 rng=12345→12345（A・3200）
[SMOKE-RESIDUE] done 留痕=44 灰版枚数=12 家数=12 材质=0 rng=12345→12345（B・9000）
[SMOKE-RESIDUE-KEEP] 记录数=42|到腿死亡总数=47|无档可贴=5|无sp=0|等式=true|入画枚数=41|路径:失效帧=24,即时=1,未回房=1|队列清空=5|换层清空=1|未回房≤清空和=true|换层后记录数=0（A）
[SMOKE-RESIDUE-KEEP] 记录数=45|到腿死亡总数=47|无档可贴=2|无sp=0|等式=true|入画枚数=44|…|换层后记录数=0（B）
[SMOKE-RESIDUE-EXCL] 到达:jie_shou=0,mini=0,boss=0 无档可贴=2 无档家=["rusher"] 无sp=0 …（B）
[SMOKE-CELL] REMAIN|家=knight|条带高=32|remains件=缺位|边长=缺位|回落=是|判=只报|…
[SMOKE-CELL] REMAIN-SUMMARY|逐家=13・无条带家=8(…)・盘上remains枚=0・判红=0・只报=13
```

- ✅ **基线数我钉死**（进仓票 §三 已按此写）：`档=body`＝A **67**／B **70**（唯一档・`remains` 全缺位）・`灰版枚数=家数=12`（`材质=0`＝⛔ 逐实例材质守住）・`换层后记录数=0`（作者裁①「清的唯一时机＝`next_floor`」在机检层成立）・`只报=13・判红=0・盘上 remains 枚=0`。
- ✅ **`留痕=` 是入画枚数、不是留存数**：R8② 的等式用 `_res_seen.size()`＝记录数（A 42・B 45），`42 = 47−5−0`／`45 = 47−2−0` 两条都**真等**（我按 `validate.gd:2307` 那式自己算过）⇒ 裁①「全部留存・单层封顶」的对账面是活的。
- ⚠ `无档家=["rusher"]`＝有一只不在 13 家名册里的东西会死（精英变体族）⇒ **不红**（它走"无档可贴"分支），但登记进总表待我看它是否该有档。
- ✅ 数盘相符＝`resources/texture/monsters/*.png`＝**59**（`*_walk.png` **13**／`*_die.png` **12**／`*_idle.png` **13**／`*_remains.png` **0**）・knight 现册只有 `knight.png`／`knight_idle.png`／`knight_walk.png` 三枚 ⇒ 进仓票 §一 那张表的"新增 2・覆盖 3・59→61"与 §三④「条带枚 25→26」都从这数推出（**knight 是 13 家里唯一没有 die 横条的**）。

## §五・`ERROR: 2 resources still in use at exit`＝已闭・真名到手

- **我腿 D（`--verbose`）逐字**＝
  ```
  Resource still in use: res://resources/audio/sfx_footstep.wav (AudioStreamWAV)
  Resource still in use: res://resources/audio/bgm_outlaw.mp3 (AudioStreamMP3)
  Leaked instance: AudioStreamWAV / AudioStreamMP3 / AudioStreamPlaybackWAV / AudioStreamPlaybackMP3（各 refcount 1）
  WARNING: 4 ObjectDB instances were leaked at exit
  ERROR: 2 resources still in use at exit.
  ```
  ⇒ **与留痕层、与 `resources/texture/` 一律无关**（`Resource still in use: res://resources/texture` 在我四腿 **0 命中**）・**本批不治**、⛔ 任何人往留痕层挂 `queue_free` "治"它。
- **非确定性表**＝我 A(3200)＝**出**・D(3200)＝**出**・B(9000)＝**不出**・C(9000)＝**不出**；它 r3200＝不出・r9000＝出。⇒ 六腿 3 出，既不是尺长的函数、也不是 `SMOKE_RESIDUE` 的函数（最可能＝退出那一拍音源在不在播）。
- 🆕 **新口径 ㊖＝归因「N resources still in use」只准用 `--verbose` 读资源名・⛔ 用"开关对照腿"推因果**。我原设计的对照腿（C）已被我自己否掉：**C 与 B 同种子同尺却轨迹分叉**（§三末条）＝env 本身是扰动源，对照"干净"证明不了任何因果。这条推翻的是**我自己在进仓票 10:5x 版里写的方法**（不是编程侧的账）。
- **门形不动**＝该 ERROR 走 Godot 自身 stderr、**不带 `[ERR]` 标签**，所以在册 `[ERR]`=0 门照旧绿（我四腿 `[ERR]` 原始计数全 0）；⛔ 把它塞进 `[ERR]` 门・⛔ 因它判红。

## §六・复现过程中挖出的两条门形缺口（均已裁进进仓票）

1. **留痕腿不在门形里**＝`[SMOKE-RESIDUE] done` 无 `checked=／declared=／failed=`、该段 `Dev.check` 次数＝**0**（红只能靠 `Dev.err("residue")` 从 `problems=`／`[ERR]` 露）。后果＝① 在册门「每探针 done 全 checked=declared」对它**无从判定**；② **㊒ 的 churn 比对键对它是一空段＝留痕腿在漂移比对面上失明**——本轮 §二 那张"0 不等"表就**没盖住留痕腿**（我自己算出来的盲区，如实写在这）。裁定＝进仓趟补三元组（按 cell 腿 `_CELL_DECLARED` 同例）。
2. **「留痕零 rng」今天没有活门**＝`validate.gd:2279` 注释写「12-15 裁定一＝这条硬判作废…硬线**移交 R8① 差分腿**」，但 R8 只有 ②／③（`:2307/:2315/:2317`）、**① 不存在**，我四腿里 `R8`／`差分` 的打印 **0 命中**＝**移交目标从未落地**。⇒ 这是我 12-15 自己挖的坑（我账第 40 犯的同源第二处），与「注释 ≠ 判据」那族同型。裁定＝进仓趟落 R8①，且**取留痕层自己的零 rng 自证**（`_residue_place`／建记录前后各读一次 `Game.rng.state`、同枚行打 `rng前后=`），⛔ 用「层数／kills」这类被实时性污染的量做差分（㊖）。
   - ⛔ 反向误判＝拿 `钩窗枚=26 钩窗内漂移枚=26`（四腿皆 26/26）说"留痕在吃 rng"＝不成立，`validate.gd:2279-2280` 已写死那条只报不判（钩窗套整次 `_die()`＝量到 `on_slug_killed` 之上的既有消费）。

## §七・判收与额度

- ✅ **判收＝通过（限"改前基线"用途）**＝六门全中・verdict 段跨窗逐字全等・E1 同 env 集全等・留痕读数面我自算相符。**这两腿因此就是 knight 进仓趟 churn 对照的"改前"那一侧**（进仓票 §三 的期望翻转全部以本轮实测数为基准值）。
- ⚖ **我采的是自己的数**＝§一／§二／§四／§五 每一条都是我从盘上现读数出来的；它自报的"3200=0 ERROR／9000=1"我**没沿用**（我三腿里是 3200=1／9000=0）。
- 🚦 **编程侧额度未动一格**＝起窗 **3 满**・验证腿 **1／1 已用毕（本轮我复现完即闭合）・⛔ 再为验证腿起窗**・返工 **2 未动**。剩欠＝无（候报 4–8 已于 10:39 裁讫）。
- ⛔ 本核验**不构成** knight 64 代进仓令・⛔ 不构成刷冻结表令（现仍 `7b3403c0`／OK=35／FAILED=4）・⛔ `git commit`／`git push`・⛔ 动 `resources/`／`scene/`。发令＝我另电・电里点进仓票现读面（**12-16 11:0x＝`a78a4bdd`／17,404／LF90／CR0**）。

## §八・我账（本批 39 之后）

- **#40**＝进仓票 10:5x 初稿把 §〇 裁定一「格径逐家化」写成**待建前置**，并用它推出一条吓人的静默故障（「512×64 进仓而常量 32 ⇒ 16 格半张图且不报错」）；现读 `assets.gd 52b6f446`＝`strip_cell()` **已在册**（`:194`・消费点 `:218/:233/:259`）・`MONSTER_WALK_CELL` **零代码消费点**（只在三行注释里）⇒ **前提已闭、故障不会发生**，我把一条"已具备"写成了"待落"。根因＝我拿**格径票开工前**的记忆当现读，没在写票前先 grep 一遍生产者侧。处置＝票 §〇 裁定一改「只验不改＋复验判据」、标题与性质行同步改「跨代门复验」、硬前置 2 改指 `slug.gd:198/:245` 与 `grep monster_display_scale = 0`。
- 另**记 ㊖**（方法作废・见 §五）・**㊒ 的盲区补条**（留痕腿不在比对面上・见 §六.1）。

<!-- 核验件＝主理人亲撰亲跑・我四腿日志 A/B/C/D 面号见 §〇・所有行号我窗 12-16 10:55–11:05 现场 grep 坐实（assets.gd:114/:115/:117/:194/:199/:218/:233/:259・slug.gd:177/:198/:245・validate.gd:1816/:2267/:2279/:2297/:2307/:2313/:2317） -->
