# SPR48 实施单・**die 时长守恒接架**（编程侧）・`SPR48-IMPL-DIE-FPS`

- 出单＝主理人窗・**12-14 23:40 起草・12-15 12:06 锚点全数复验**（中间跨约 12.5 h 机时・`date -Iseconds` 现读）・期间代码四面逐字未动＝`assets` **`c4c823ee`**／`slug` **`7535e402`**／`validate` **`77698ada`**／`game_main` **`551489da`**（与巡检基线相符）・⛔ 任何人照行号动手前仍须现场 `grep -n`・作者已批方向＝**循环体 8 帧**（批①・见 §H303／《八帧循环与地面残尸》）。
- 🔴 **本票状态＝已裁・未发**。**放行条件＝目视补拍趟收讫**（口径⑪＝两条变面链不得并行：补拍趟动 `validate.gd`＋`knife_dieshot.py`、本趟动 `assets.gd`＋`validate.gd` D1・并行＝同一文件两条链同时变面、churn 无法归因）。作者未批新活窗时段前・⛔ 任何窗照本文开工。
- 改动面＝**两个文件各一处**・零新表・零新状态・零新 rng・⛔ 动 `slug.gd`／`data.gd`／任何 png。

## 一・为什么必须有这一趟（现读事实链・三环）

1. **fps 只有一个全局来源**＝`scripts/assets.gd:115 const MONSTER_DIE_FPS := 12.0`・全仓引用**仅 2 处**（`:115` 定义＋`:217` 使用・现读 `grep -rn`）⇒ 没有 per-family 通道・⛔ 交件方自调。
2. **格数是按条带宽自动解析的**＝`assets.gd:214` `for i in maxi(1, int(die_strip.get_width()) / MONSTER_WALK_CELL)`・`:217 _add_anim(f, die_strip, "die", drects, MONSTER_DIE_FPS, false)` ⇒ 美术交 **8 格**（256×32）而常量不动＝**8÷12＝0.667 s**・而 `slug.gd` 现读 的强释窗是 **0.35 s**（现读＝**两处**・仅 die 路径活性句 1 处／含无动画死亡路径 2 处：`:1203` 紧接 `sprite.play("die")`・`:1235` 走 `death_cloud`／`split` 子代那条）⇒ **f4～f7 永远播不出来**＝实稿 §三 点名的最坏假绿在接架层复活。
3. **判据本身写死成两个字面值**＝`scripts/validate.gd:1926`（D1 正例末行）`return src == "strip" and n == 4 and vis and is_equal_approx(fps, 12.0) and not lp` ⇒ 8 格必红＝**引擎能演、门控不认**。

### 一之三・裁定的理由要换一条（我自己先前那枚说得不准）
- 旧记（knight 票 §2.3・我 12-14 写）＝「⛔ 9／10 格・因为 9÷24＝0.375 s＞0.35 s 演不完」。**接架之后这句不再成立**：fps 改成守恒推导后・9 格→27 fps→仍是 0.333 s・**演得出**。
- 新政格数仍然只认 **4 或 8**、真正的理由是**单格可读时长**＝0.333 s ÷ 8＝**41.7 ms／格**（像素剪影在 32 px 上能被眼睛分开的下限附近）・9 格＝37 ms／格＝**开始糊成一片**。⇒ 下面 §二.2 的判据把这条写成**格数白名单**、时长守恒写成**耦合校验**（两者都要、缺一即可被绕）。
- ⛔ 现在为此再改 knight 票面（阶段 B 放行时会连 §2.3 一并落＝同一节只变一次面）・此处先落纸为凭。

## 二・改点（两处・锚以句子为准・行号＝12-14 23:39 现读・⛔ 当长期指针）

**① `scripts/assets.gd`（die 条带装配段）**
```gdscript
# 旧（:115）
const MONSTER_DIE_FPS := 12.0
# 新
const MONSTER_DIE_CELLS_PER_SECOND := 3.0   # 时长守恒：每 1/3 秒一格 ⇒ fps = 格数 × 3・4格→12・8格→24
```
```gdscript
# 旧（:217）
		_add_anim(f, die_strip, "die", drects, MONSTER_DIE_FPS, false)
# 新
		_add_anim(f, die_strip, "die", drects, float(drects.size()) * MONSTER_DIE_CELLS_PER_SECOND, false)
```
- 🔴 **必须用「格数 × 3.0」而不是「格数 ÷ (1.0/3.0)」**：后者在 GDScript 里 4 格算出 `12.000000000000002`・会把 `[SMOKE-DIE] ... fps=%s` 打印面推成假差异・churn 与 E1 聚合都不该为一次浮点尾数付账。守恒定在 **3.0** 是刻意的（整数倍率＝逐位精确）。
- ⛔ 保留旧常量名做别名・⛔ 顺手把 `MONSTER_WALK_FPS := 8.0` 一起"统一风格"（walk 侧**零代码改动**＝8 格＠8 fps＝1.0 s 天然成立・现读 `assets.gd:113`）。

**② `scripts/validate.gd` D1 正例判据（末行・现读 :1926）**
```gdscript
# 旧
	return src == "strip" and n == 4 and vis and is_equal_approx(fps, 12.0) and not lp
# 新
	return src == "strip" and (n == 4 or n == 8) and vis \
		and abs(float(n) / fps - (1.0 / 3.0)) <= 0.02 and not lp
```
- 语义＝**格数白名单**（在册正典循环体只有 4 与 8 两种）・**时长守恒**（`n÷fps` 必须落在 `0.333 ± 0.02 s`）・末帧可见・不循环。`8@12`（演不完）与 `4@24`（看不清）都撞守恒项・`9@27` 撞白名单＝**两种塌陷同时挡住**。
- ⛔ 动同一函数内的这些位（现读坐实・都不该变）：`vis` 已是 `seen.has(maxi(0, n - 1))`＝**与格数无关、不需要改**・`_DIE_FALLBACK_IDS := []`（恒空＝票 §二 5 的期望态）・`_DIE_BEAT1 := 0.10`／`_DIE_BEAT2 := 0.30`／`_DIE_DEADLINE := 0.90`・`_DIE_IDS`（13 枚）・`_DIE_DECLARED := 13`・`_GS_DECLARED := 13`（与 `_DIE_IDS.size()` 有 D2 自洽闸）。

## 三・门控（四腿・每腿都要交**实测数**、⛔ 抄本票数值）

- **A・回归面（最关键）**：改前改后各跑一趟 `SMOKE=1 SMOKE_DIE=1`・**全 13 枚 `[SMOKE-DIE]` 行的 `帧数=`／`fps=`／`采到帧序=` 逐字不动**（现架＝12 枚 `*_die.png` 全 **128×32＝4 格**・`dou_zhai`→`tex:"imp"`／`echo`→`tex:"shadow"` 是复用不是缺件・现读 `data.gd:92`）⇒ 波二六家与波一七家的读数**逐字节不变＝本趟不追溯打回任何已收讫件**。探针自洽＝`done checked=13 declared=13`。
- **B・全套门**：validate `problems=0`・每个探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0（值形匹配剔自述行）・E1 指纹 `SMOKE_META_FINGERPRINT=1` 三档不漂移・存盘腿 `--quit-after 3200`・churn **必钉 `SMOKE_SEED`** 且只比断言行。
- **C・耦合真负测（证明判据在量时长、不是恒真）**：把 `MONSTER_DIE_CELLS_PER_SECOND` **临时**改 `1.5`（4 格→fps 6・`abs(4/6−0.333)=0.383`）⇒ D1 **13 枚全红**＝交红行原文・复原 `3.0` ⇒ 回全绿。⛔ 把中间态提交・⛔ 留盘过夜・本腿只许在复原后报"已复原＋复原面"。
- **D・白名单腿**：本票内**不强造** 9 格条带（那要落 `resources/`＝无票变面）。白名单的可证伪面**由阶段 B 承担**＝knight 若交非 4／8 格・`(n == 4 or n == 8)` 必红・届时交那一行红原文。⛔ 为"先看到它红"而伪造美术件。
- 新件面自证：两文件改完各自报 `md5-8／字节／LF／CR`（`assets.gd` 与 `validate.gd` 本就在冻结表 FAILED=4 里・⛔ 自刷 `SPR21-FROZEN.md5`・收官由我手工刷）。

## 四・禁止

⛔ 在本票里并入 S33 圣所池改动・⛔ 并进地面残尸清理链（那是另一张单・且它必须与既有 `next_floor` 换层链**一次改完**）・⛔ 给 knight 造 die 条带或任何 png・⛔ 改 `slug.gd` 的 0.35 s 强释窗（**两处都要原样**＝`:1203` die 分支／`:1235` 无动画死亡路径・那是玩家手感红线）・⛔ 改 `_DIE_IDS`／`_DIE_DECLARED`／`_GS_DECLARED`・⛔ git 操作（候我另电）・⛔ 自起非 headless 实窗（要先报「预计时刻＋时长＋窗尺寸」候回执・我不自批时段）。

## 五・交件格式

电文首行写「**前提现读证据**」・给**双时刻**（腿跑时刻／改码时刻・`date` 现读）・A 腿的 13 枚改前改后并排表・C 腿红行原文・两文件新面・异常原样贴。我窗独立复现（自写刀・⛔ 采信你的 `problems=0`）后才裁收讫；收讫当轮我再发**阶段 B 起工令**并把 §2.3 的格数理由一并落进 knight 票。

<!-- 票=主理人亲撰・九处锚（assets.gd:113/115/214/217、validate.gd:113/1752-1761/1926、slug.gd:1203/1235、data.gd:92）＝12-15 12:06 grep -n 复验全数命中・⛔ 当长期指针・以句子为准 -->
