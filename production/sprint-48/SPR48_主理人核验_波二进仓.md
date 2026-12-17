# SPR48・主理人核验（波二进仓）・独立复现结论＝**通过・附一条必改红项（红在探针名单，不在美术件）**

- 核验对象＝`SPR48_进仓票_编程侧_波二齐套.md`（面 **e7fb25b7**・9 912 B・LF 66）落地结果。
- 纪律＝本件全部数字来自**我窗自己读盘＋自己跑门控**：驱动 `_tools/spr48_scene/s48_w2_verify.py`（⛔ 复用编程侧 `gate_wave2.sh`・APPDATA 隔离在 `_tools/spr48_scene/w2_verify/appdata`・`SMOKE_SEED=12345`・`--quit-after 3200`・四腿 A／B／N／D・计数一律 python 值形匹配以避开 `awk -F:` 盘符冒号坑）。我**没有**先看编程侧自报就下结论。
- 我看到的落盘时刻（现读 mtime）：美术件 20:47:21・`assets.gd`／`slug.gd` 20:48:23・`validate.gd` 20:49:36・import 20:48・编程侧 post 门控 20:53–20:55。

## §一・文件腿＝20/20 全中

- 票 §一 表内 20 枚（五基帧＋13 条带＋`shadow_walk`／`shadow_idle` 覆盖）逐枚现读 md5-8＋字节：**不符＝0**。五基帧 `ff0b8bb8`／`905648f2`／`e13b080d`／`643116d3`／`b6cb9dcb` 全合。
- `resources/texture/ground_shadow.png`＝**025672bf／119**・IHDR **20×8** RGBA・＝在册旧 `shadow.png` 逐字节复制 ✓・且**不在** `monsters/` 内 ✓（§〇步3 未被违反）・`ground_shadow.png.import` 由 Godot 自产 ✓。
- `monsters/` 内 `.import` 更新 20 枚（13 新增＋7 覆盖重导）✓・`vamp_*` 旧名残留 **0** 枚 ✓（改名落仓已执行）・`_tools/s48_wave2/backup/art/` 与 `backup/code/*.gd.w2pre` 改前原件在盘 ✓。

## §二・代码腿＝两处最小改动坐实

- `scripts/assets.gd:14`＝`const T_GROUND_SHADOW := preload("res://resources/texture/ground_shadow.png")` ✓
- `scripts/slug.gd:118`＝`_shadow.texture = Assets.T_GROUND_SHADOW` ✓・`_shadow.position=(0,12)`／`z_index=-1`／`:403` 与 `:459` 两处 `_bob` 缩放**未动** ✓・顺序未反（先落件后改码）✓
- D2 判定式（现读句子）＝`sht != null and not same_base and sw == 20 and shh == 8 and ncol == 1 and amode == 90`・⛔ 路径字面量入判定式（`String(sht.get_path())` 只在 print）✓・另有 `_GS_DECLARED == _DIE_IDS.size()` 自洽行 ✓

## §三・我窗四腿实测（原文在 `_tools/spr48_scene/w2_verify/logs/`）

| 腿 | env | rc | problems | [ERR] | ok=false | done 行 | checked≠declared | failed≠0 | UNEXECUTED | E1 行数／聚合 |
|---|---|---|---|---|---|---|---|---|---|---|
| A | SMOKE＋SEED＋META_FINGERPRINT＋ATTACH | 0 | **0** | **0** | **0** | 4 | **0** | **0** | 0 | 1／`c2969180` |
| B | A＋OATH_GRANT | 0 | **0** | **0** | **0** | 5 | **0** | **0** | 0 | **9**／`f9934a28` |
| N | 关开关（门关自证） | 0 | **0** | **0** | **0** | 3 | **0** | **0** | 0 | 1／`c2969180` |
| D | B＋SMOKE_DIE | 0 | 0 | 🔴 **4** | 0 | 6 | 🔴 **1** | 🔴 **1** | 🔴 **1** | 1／`c2969180` |

- **E1 指纹逐字不漂移＝通过**：我腿 A 对 s47 基线 `smoke_goblin__A_post.log`・腿 B 对 `smoke_goblin__B_post.log`（9 行档）・**逐行不中＝0**・聚合 md5 两侧全等（`c2969180`／`f9934a28`）⇒ 换 21 枚美术件＋改两处贴图取件，**逻辑面零位移**。
  - ⚠ **口径补注（12-14 深夜・详 `SPR48_主理人核验_齐套自报与目视腿.md` §二）**：本表两枚是我尺＝`md5(join(rows))`；编程侧尺多一个尾换行 ⇒ 同一批行的值为 `0fc7391c`（1 行档）／`81dd50bb`（9 行档）。**两把尺都对、彼此不等值**・今后一律写「值＠尺」・裸号 ⛔ 跨窗比对。
- **门关自证＝通过**：腿 N 的 `SMOKE-ATTACH`／`SMOKE-DIE`／`SMOKE-GSHADOW` 行枚全＝0 ⇒ 探针确由开关守门。
- **churn（落仓前 vs 落仓后・同钉 SEED＝12345・只比断言行）＝22 行差异・全部可指认、无一条意外**：
  - `P2 strips 9→13`（＋flameskull／mush／vampire／wolf・全 `128x32=4格`）・`P3 idles 9→13 base_ok=13 bad=(无)`・`P4 png 45→58 base=21 walk 9→13 idle 9→13 die 6→11 orphans=0 不在名单的基帧=(无)`（🔴 P4b 仍 `(无)`＝§〇步3 未被违反）・`done … png=45→58 checked=declared=9 failed=0` 两侧同值。
  - 🔴 **最有价值的一行**：`P5|id=echo|tex=shadow|…|die_is_idle=true→false` 与 `P5|id=jing_tong|tex=shadow|…|true→false` ＝**影件解耦后新 `shadow_die` 条带自动到达两个 tex 消费者的机器证据**（票 §二.5 的口头断言，今日在盘上兑现）・`多帧 25→29`。
- **D1 13 行**：12 行 `die源=strip|帧数=4|末帧可见=Y|fps=12.0|循环=false|子件=3`・采样两拍全中（t≈0.10→帧 1・t≈0.30→帧 3・`采到帧序=[0,1,2,3]`）・`flameskull` 行＝strip ✓・**zombie 负例行＝`die源=idle|帧数=1`** ✓（本批未入 zombie 条带・回退链正确）・`[SMOKE-DIE] done checked=13 declared=13 failed=1`。
- **D2 12 行全绿**：逐行 `影子件==家族基帧=false|影件=20x8|独色=1|α众数=90|家族基帧=32x32|影件资源=res://resources/texture/ground_shadow.png` ⇒ 五家基帧换成 32×32 彩色件之后，脚下影子仍是那枚 20×8 单色 (0,0,0,90)・**解耦成立**。

## §四・🔴 唯一红项＝`shadow` 不是敌人 id（**我票的错**）・裁定两条

- 症状四条同源：`[ERR] slug: 未知敌人：shadow（已回退地精）`・`[ERR] data: 未知敌人 id：shadow`・`[ERR] die: D1 shadow：spawn_slug 后末子节点不是本 id`＋`[SMOKE-DIE] id=shadow|UNEXECUTED`⇒`failed=1`・`[ERR] gshadow: 自校验失败: checked(12) != declared(13)`（D2 因 `_die_one` 早退少跑一行＝**假红**，非解耦失败）。编程侧 post 腿与我腿**逐字同红**（`smoke_wave2_post__D_w2post.log` 同四条），非环境抖动。
- 根因＝我票 §三 写「波二五家各杀一只」时用了**美术家族名**，而 `shadow` 在 `data.gd` 里只是 **tex 键**（`data.gd:85 "echo"→tex:"shadow"`・`:105 "jing_tong"→tex:"shadow"`），`Data.ENEMIES` 无 `shadow` 条目。编程侧按名 spawn 是照票执行・⛔ 记你账。
- **裁定①**＝`validate.gd` 的 `_DIE_IDS` 里 `"shadow"` **改为 `"echo"`**（回响・常规池单位・`tex:"shadow"`・hp 8）。⛔ 用 `jing_tong`（它是 `CAMPAIGN_SIGNATURES` 第 9 层的签名单位・把例行门控绑到签名演出上不值）・⛔ 直接删掉该行（那会让波二第五家彻底无 D1 覆盖）・名单仍 13 id・`_DIE_DECLARED`／`_GS_DECLARED` 仍 13／13。
- **裁定②**＝D2 里 `var fam: Texture2D = Assets.monster(mid)` 改为**先按 tex 解析**：`Assets.monster(String(Data.ENEMIES.get(mid, {}).get("tex", mid)))`。理由＝`echo` 名下 `Assets.monster("echo")` 返回 null，「影子件≠家族基帧」会变成**空洞真**（拿 null 比永远不等）；按 tex 解析后该行比的是**新 `shadow.png`（32×32・`b6cb9dcb`）**＝正是 §〇 风险最高的那一族，这一行反而成为 D2 全表最强证据。⛔ 为此新增断言行・⛔ 在判定式里出现资源路径字面量・⛔ 动 20x8／独色 1／α 众数 90 三个基准值。
- 附带口径记账（我账）：`validate problems=0` **不覆盖探针 `Dev.err`**（腿 D `problems=0` 而 `[ERR]=4`）⇒ 探针腿的红只能由 `[ERR]` 计数与 `checked≠declared` 抓到。今后核验一律两值并列报，⛔ 拿 `problems=0` 单值宣布绿。

## §四·补・两条裁定落地后我的独立复跑＝**全绿**（21:0x・validate 新面 `6241dcac`）

- 我窗第二把腿 D 刀 `_tools/spr48_scene/s48_legD_rerun.py`（同口径・SEED 钉 12345・`--quit-after 3200`・APPDATA 隔离）・日志 `w2_verify/logs/verify_D2rerun.log`（32 880 B／`2302a8bf`）。
- **红项四条全消**：`[ERR]` **4→0**・`UNEXECUTED` **1→0**・`checked≠declared` **1→0**・`failed≠0` **1→0**・`problems=0`・`ok=false=0`・`SCRIPT ERROR=0`・rc=0。
- **裁定①坐实**：`[SMOKE-DIE] done checked=13 declared=13 **failed=0** ids=13`・`echo` 行原文＝`die源=strip|帧数=4|末帧可见=Y|子件=3|t0.10帧=1@0.110s|t0.30帧=3@0.303s|采到帧序=[0, 1, 2, 3]|fps=12.0|循环=false`＝与另十二行同形；`zombie` 行仍 `die源=idle|帧数=1|fps=5.0|循环=true`＝**负例腿在落仓前仍是期望态**（这条同时证伪我早先的担心：`_DIE_FALLBACK_IDS` 非空时负例腿照常跑）。
- **裁定②坐实**：`[SMOKE-GSHADOW] done checked=**13** declared=13 failed=0`（12→13＝早退行回来）・`echo` 行 `家族基帧=32x32`・**null 枚＝0**・13 行逐行 `影子件==家族基帧=false／影件=20x8／独色=1／α众数=90`。
- 🔴 **逻辑面零位移再证**：本趟腿 D 的 E1 九行聚合＝**`f9934a28`**＝与裁定前那趟腿 B **逐字同值** ⇒ 两条探针名单／解析改动的确只在探针侧，未触任何游戏逻辑（我此前只证过"换美术件不漂"，今日补上"改探针不漂"）。
- 顺带坐实的落仓前基线（供补录票对齐）：`P1 names=21 loaded=21 miss=(无)`・`P2 strips=13`（含 `zombie:128x32=4格`＝旧代条带在册）・`P3 idles=13 base_ok=13 bad=(无)`・`P4 png=58 base=21 walk=13 idle=13 die=11 orphans=0 不在名单的基帧=(无)`・`P5|id=zombie`／`P5|id=fu_dai` 皆 `die_is_idle=true`・`P5 ids=37 多帧=29`・`P6 white_fallback_hits=0`。
- ⚠ **我票第三处自错（已改在补录票面上）**：我原写「落仓后 P2 会新增 `zombie_die` 一行」＝**错**——现读 `validate.gd:1558` 是 `for s in walk_pngs`（P2 腿只裁 `*_walk.png`・三分类在 `:1544`–`1552`），die 条带进的是 **P4 `die` 张数（11→12）与 P5 两行 `die_is_idle` 翻转**，不是 P2。若照我原票验收，编程侧会在 P2 上等一条永远不会出现的行＝**假红**（这正是我复现而不是采信的价值）。

## §五・我票面另两处错（已更正・不影响判定）

1. 齐套票 §三「P3 idle 张数由波一档增至 **12**」＝**错**：落仓前实测 **9**（波一 6 家＋盘上早已存在的 `knight_idle`／`zombie_idle` 两件前波资产我漏算），落仓后 **13**。P3 只打印张数不硬断言张数 ⇒ 无假红・已在补录票 §三 按 13 记。
2. 前置里我把总表面钉在 **312d3168**，现面＝**ca180925**（我此后追记了作者裁批丙行、zombie M5 收讫行、§H289 更正行）・要核的「双带裁批行／D1 复算行」逐字未改・已另电知会「以句子为准・⛔ 拿面号当锁」。

## §六・本批未闭项（挂账）

- 目视两瞬图（任一怪脚下影子特写・shadow 怪 walk 四帧）尚未交我 ⇒ 进仓判定在**数面腿已闭**、目视腿候图。
- zombie 四件＝`SPR48_进仓票_编程侧_波二补录_zombie.md`・**面 `9137487d` → `b2514580`（吸收 §四 两条裁定）→ `e69d49f0`／11 125 B／LF 64**（再吸收 ①§四·补 复跑全绿＝前置 1b 已闭、②P2 腿只枚举 `*_walk.png` 这条我票自错的更正、③前波资产 mtime 逐件坐实）。🔴 生效前置只剩一条＝编程侧齐套票 §四 自报交件到手并经我核。
- 🔴 **新挂账（我账・我窗自跑・⛔ 占美术窗与编程侧）**：波二 20＋4 枚落仓**改变了在架 21 基帧面**，而六条带的 M1 交叉腿当初一律对**换装前的旧架**算 ⇒ 落仓后须补一趟「波二六条带 × 换装在架」复测。三对先点名（旧架值）：`vampire die_f2 ↔ mush 0.6220`・`flameskull die_f1 ↔ shadow 0.6041`・`zombie die_f0 ↔ vampire 0.5689`（近线・分母已换）。已裁过的两对（`mush walk_f2 ↔ beholder 0.6306`・`fs die_f1/f2 ↔ faerie/slime`）目标件不在波二六家内＝不受此挂账影响。
- 冻结表（`production/sprint-21/SPR21-FROZEN.md5`）＝收官由我手工刷・本批 `assets.gd`／`slug.gd`／`validate.gd` 三面已变，⛔ 编程侧自刷。
- 波三九家门票未发（knight 单张残尸型试点＋其余八家一批）・含 faerie／slime 对 fs `die_f1`／`die_f2` mask ＋波二六定稿的 M1 复测锁。

<!-- 核验=主理人亲跑・四腿日志与 summary 在 _tools/spr48_scene/w2_verify/logs/・churn 对照=编程侧 pre 腿日志(同钉 SEED 12345) ⇄ 我 A 腿・E1 基线=_tools/s47_goblin_swap/logs/smoke_goblin__{A,B}_post.log -->
