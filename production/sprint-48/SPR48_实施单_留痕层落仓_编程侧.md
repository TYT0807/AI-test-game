# SPR48 实施单・**留痕层落仓＝地面残尸（residue）**（编程侧）・`SPR48-IMPL-RESIDUE`

- 出单＝主理人窗・12-15 **13:33** 现读 `date '+%H:%M'`・锚点全部**本趟现读 `grep -n` 取数**（口径㉑）・写单瞬间盘上四面＝`assets.gd` **`c4c823ee`**／31 983・`slug.gd` **`7535e402`**／48 468・`game_main.gd` **`551489da`**／548 830（🔴 CRLF・CR=LF=10 808）・`validate.gd` **`675eeef7`**／97 789／LF 1 946。
- ⚠ **13:33:16 我巡检当场撞见接架趟落仓・上面两枚面即刻作废**（本文不改・按现读走）：`assets.gd` → **`a3dfec7c`**／32 190・`validate.gd` → **`1735b741`**／97 832・LF 皆**不变**（`assets 719→719`・`validate 1947→1947`）**⇒ 本文引用的行号一律未漂移**・快照 `backup/code/assets.gd.jiepre c4c823ee`／`validate.gd.jiepre 675eeef7` 我 md5sum 全等＝**快照链闭合**・`slug`／`game_main` 未动 ✓。**动手前仍须现场 `grep -n` 复验**。
- 🔴 **本票状态＝已裁・🟢 放行电 14:2x 已到・🟢 首趟 15:0x 已落地・判收见 §七＝机制面收讫・⛔ 返工（两条红项皆我票之过）・剩 §七 尾那条「判据修订趟」＝只动 `validate.gd`**。原两条前置：①「接架票 `3d321211` 我独证收讫」12-15 达成（台账 §H319）、②「接架 **K1′ 补拍趟**先交三个只读实测字段」**12-15 14:15 达成**（六枚齐・`帧=3==条带格数-1` 三条全中・我现读复述于台账 §H324）。⇒ 那组数**同时否掉了本票原有时序常数 0.36**・我已据此把 §二③ 改为**事件驱动**、R7 改为**帧坐标**（⛔ 再按 0.36 实现）。**未收到我放行电之前・⛔ 照本文动任何生产文件・⛔ 自行开工。**
- 设计依据＝`SPR48_设计实稿_留痕层落仓_地面残尸.md`（现 **`bb7c82b7`**／24 181 B／LF 133）・上位正典＝八帧实稿 **`2c88ce39`** §五＋补记 12-15（作者裁定①–④）。**冲突以实稿为准・本文只写"改哪儿、怎么自证"**。
- 改动面＝**两个生产文件**（`assets.gd`＋`game_main.gd`）・零新表・零新存档字段・零新 rng 消费・⛔ 动 `slug.gd`／`data.gd`／任何 png／任何 `.import`。两文件**都已在冻结表的 4 条 FAILED 里**＝本票⛔ 新增第 5 条 FAILED。
- 🟠 **12-15 14:2x 补一句（我原先漏写・现在讲清・免得你自行 placement）**：**机制**只住那两个文件・而 **§三 R1–R7 那些 `[SMOKE-RESIDUE*]` 自证行的生产者＝第三个文件 `scripts/validate.gd`**（沿用在册 die 探针的落法・现读 `validate.gd:1838 var shot_ids := String(OS.get_environment("SMOKE_DIE_SHOT"))…`・新开关 `SMOKE_RESIDUE` 同族同处）・**⛔ 把自证 `print` 塞进 `game_main` 的生产帧循环**（那会破 §三 开头那句「默认关＝现有全部日志面逐字不变」＝churn 门当场红）。⇒ 本票实际动**三面**・`validate.gd` 现面 **`e2e8152e`／99 039 B／LF 1 959（尺＝`bytes.count(b'\n')`・12-15 14:2x 现读・**K1′ 已落**・本文头两处旧面 `675eeef7`／`1735b741` 一并作废）**・它也已在冻结表 FAILED 四条内＝⛔ 新增第 5 条。

## 〇・五条硬前置（🔴 违反任何一条＝不验收）

1. 🔴 **改前必留快照**（新规⑮・方向＝快照 ≤ 被改文件 ≤ 报告）・**三面各一枚**：`_tools/s48_wave2/backup/code/assets.gd.respre`（**现读应等于 `a3dfec7c`／32 190**）・`game_main.gd.respre`（应等于 `551489da`／548 830）・`validate.gd.respre`（应等于 **`e2e8152e`／99 039／LF 1 959**）・⛔ 覆盖既有八枚快照（`.w2pre`／`.rulpre 1ad288ef`／`.rulpre2 78eb05d9`／`.dieshotpre 77698ada`／`.jiepre`×2／**`.k1pre 1735b741`／`.k1post e2e8152e`** 全部留原样）・快照 **mtime 亦须 秒级单调**（我按新规⑮ 逐枚 `stat -c '%y'` 现读、不等即要自证）。
2. 🔴 **标识符与日志一律走 `residue`**・⛔ 用 `trace`：现读 `game_main.gd:1188` 已有 `[SMOKE-TRACE_RANK]`（痕阶＝另一套系统）・其探针变量族是 `_tr_checked`／`_tr_failed`／`_tr_assert`・且 `game_main.gd:443` 有一条"整条探针未跑"的互斥红线正用它当例子。若新前缀写成 `[SMOKE-TRACE…]`，**任何 `grep '\[SMOKE-TRACE'` 都会把痕阶的绿算成留痕的绿**＝口径⑳那族假绿。**作者裁正文命名之前・名字只算我的临时口径・不要写进面向玩家的任何文案**。
3. 🔴 **⛔ 把留痕节点挂进 `entities`**。现读 `game_main.gd:4716 func _enter_room()` 内有换房清场循环（`entities` 里除玩家／浮游炮外全 `queue_free`）・`validate.gd` die 探针段已为同一坑留字（"⛔ 挂 entities：进房清场（`game_main.gd:4733`）…换房时采样中的尸身被成片灭掉（快跑实测 3／7 枚）"）。⇒ 必须新建 `_residue_layer`・`z_index = -8`（现读 `_floor_layer = -10`／`_wall_layer = -9`／`entities` 默认 0／装饰 `-1`）。
4. 🔴 **⛔ 拿尸身当延迟／回调的宿主**（12-15 随 §二③ 改事件驱动而重述）・⛔ 拿 `slug` 当 `safe_delay` 的 owner。现读 `game_state.gd:998 func safe_delay(...)`・`:1007 _safe_delay_timeout` 要 `is_instance_valid(owner) and owner.is_inside_tree()` 才回调；`slug.gd:1203`／`:1235` 已在 0.35 s 释放自己。⇒ 无论走 `safe_delay` 还是**§二③ 现裁的「待入画队列＋逐帧 `is_instance_valid(sp)` 巡检」**・宿主与队列**只能属于 game_main**（在 `on_slug_killed` 里即 `self`）・巡检点挂在 game_main 已有的帧循环里・⛔ 新建定时器。这一条错法**不会报错、不会变红、只是地上什么都没有**＝实稿 §三.5 点名的最坏假绿。
5. 🔴 **零新素材・零新 rng・零新存档字段**：⛔ 往 `resources/` 落任何 png（`knight_remains` 是阶段 B 美术窗的件・⛔ 你代它造）・⛔ 任何 `Game.rng`／`Game.fx_rng` 调用出现在 residue 路径・⛔ 动 `SMOKE_SAVE` 序列化面。

## 一・改点一：`scripts/assets.gd`＝灰版末帧的唯一生产者

新增两个函数＋一个缓存族・紧挨现册 `func monster_frames(...)`（其装配段现读 `:204`–`:223` 一带・锚句 `var die_strip: Texture2D = _monster_attach(name, "die")`）：

```gdscript
## 留痕层（residue）唯一像素生产者＝把某家 `die` 条带的**末帧**一次性去色＋压暗・按**贴图家**缓存一枚。
## 🔴 末帧索引＝int(宽 / MONSTER_WALK_CELL) - 1・⛔ 写死 3 或 7（4 格／8 格两代都要成立）・⛔ 每帧重算。
func monster_grey_cell(fam: String) -> Texture2D:
	var key := "resid_body_" + fam
	if _cache.has(key):
		return _cache[key]
	var src: Texture2D = _monster_attach(fam, "die")
	if src == null:
		return null
	var img: Image = src.get_image()
	if img == null or img.get_format() != Image.FORMAT_RGBA8:
		return null                       # 🔴 不降级、不 fallback＝让探针直接红、⛔ 拿 white_tex 顶替
	var cell := MONSTER_WALK_CELL
	var last := int(img.get_width()) / cell - 1
	if last < 0:
		return null
	var g := img.get_region(Rect2i(last * cell, 0, cell, img.get_height()))   # 🔴 裁图只准 get_region(Rect2i)・⛔ Image.crop() 只收 (x,y)
	for y in g.get_height():
		for x in g.get_width():
			var c: Color = g.get_pixel(x, y)
			if c.a <= 0.0:
				continue                   # 🔴 透明像素逐字不动（α 与 RGB 都不动）
			var lum := (c.r * 0.299 + c.g * 0.582 + c.b * 0.114) * 0.72
			g.set_pixel(x, y, Color(lum, lum, lum, c.a))
	var t := ImageTexture.create_from_image(g)
	_cache[key] = t
	return t


## elite／大怪档＝`<家>_remains.png` 附件在不在决定一切・⛔ 按 variant id 或 scale 分档（实稿决定四）。
func monster_grey_remains(fam: String) -> Texture2D:
	var key := "resid_remains_" + fam
	if _cache.has(key):
		return _cache[key]
	var src: Texture2D = _monster_attach(fam, "remains")
	if src == null:
		return null
	# 同上一条的去色核・⛔ 复制粘贴第二份（现册净化门槛那行已经复制过 3 份＝S33 教训）⇒ 抽公共私有函数
	...
```

- 🔴 **缓存键必须是贴图家名（`fam`）・⛔ 是 variant id**：现读 `scripts/data.gd` `echo.tex="shadow"`／`dou_zhai.tex="imp"`／`hui_jin.tex="knight"`・而 `slug.gd:136` 取帧就走 `c.get("tex", "goblin")`。⇒ 按 id 建缓存＝**dou_zhai 与 imp 各算一枚同像素的灰版**＝V1 直接红。旁证＝`validate.gd:1849` 那句旧注释「裁定②・`tex≠id` 的家旧写法 `fam=null`＝空洞真」。
- 🔴 **两条路（body／remains）共用一个去色核**・抽成一个私有函数・⛔ 复制第二份像素循环（要机检＝见 §三 N3）。
- ⛔ 用 `shader`／`CanvasItem.material`／`self_modulate` 做"变灰"：现读 `slug.gd:1218` 已有 `sprite.self_modulate = Color(0.6, 0.55, 0.55)`・**那是乘色压暗、不是去色**（`r/g/b` 仍不相等＝V7 必红）・⛔ 照抄它当留痕方案・⛔ 改它（它是"借命"演出的既有行为、不在本票范围）。
- 🔴 `get_image()` 在现册导入设置下拿到的是**导入后**的像（现读 `*.png.import`：`compress/mode=0`・`mipmaps/generate=false`・**`process/fix_alpha_border=true`**）・**它不等于磁盘 png 的像素**。⇒ 任何"和原图比色"的自证都必须以**同一个 `get_image()` 返回值**为源・⛔ 拿文件解码结果当基准（否则你会得到一枚永远追不平的假红）。
- ⛔ 顺手给 walk／idle 也做灰版・⛔ 把 `MONSTER_WALK_CELL`／`MONSTER_TEX_DIR` 改名・⛔ 动 `MONSTER_DIE_*`（那是接架票的地盘）。

## 二・改点二：`scripts/game_main.gd`＝记录、入画、换房重建、换层清空

**① 新容器＋新记录（声明段）**・与现读 `:206 entities.y_sort_enabled = true` 同批创建处：
```gdscript
var _residue_layer: Node2D = null          # z_index = -8・⛔ 挂 entities
var _residue_records: Array = []           # {房, pos, fam, 档, flip}・⛔ 进存档
```
容器内建节点全部 `z_index` 不写（由容器层给）・⛔ 逐节点设材质。

**② 唯一创建点＝`func on_slug_killed(slug)`**（定义现读 `:5560`・调用现读 `slug.gd:1230`）：从 `slug` 只**读**四样东西・读完立刻算成记录・⛔ 保存 `slug` 引用（它 0.35 s 后就是自由对象）：
```gdscript
	var fam := String(Data.enemy(slug.variant).get("tex", slug.variant))
	# 档＝资产驱动（实稿决定四）：有 <fam>_remains.png 走残肢・没有走整具灰版
	var rt := Assets.monster_grey_remains(fam)
	var tex: Texture2D = rt if rt != null else Assets.monster_grey_cell(fam)
```
- ⛔ 为 knight 或任何单一 variant 开分支／白名单・⛔ 读 `slug.scale`（尺度不进留痕）・⛔ 读 `sprite`（`queue_free` 后是悬空读）。
- 三条排除（`jie_shou`／`mini`／boss 类）**靠现有调用链天然成立**（`slug.gd:1192` 的 `jie_shou` 分支在 0.35 s 后直接 `return`・不到 `on_slug_killed`）・⛔ 为此新写 if・**但必须打印计数**（见 §三 `排除:` 字段）＝不然"没留痕"与"留痕被吃掉"在盘上不可分。

**③ 入画时机＝事件驱动（12-15 14:2x 我改裁定・🔴 原「0.36 秒」作废・错在我票）**：**⛔ 任何挂钟秒数当基准**。做法＝`on_slug_killed` 里把该笔压入**待入画队列**（记 `sp` 引用・只 `is_instance_valid()` 判、⛔ 解引用・⛔ 保存 `slug` 引用），在 `game_main._process`（或既有 `_physics_process`）里逐帧巡检・**`sp` 失效的当帧立即入画**・`入画=失效帧`；⛔ 新增秒数常数・⛔ 用 `safe_delay(0.36,…)`。
- 兜底只许一条：同趟内队列里最老一笔的 `absframe` 跨度 **≥ 60 帧**仍未失效 ⇒ 照旧入画、`入画=兜底`・**该枚必须如实计红**（60 帧＝我在册 `_DIE_DEADLINE 0.90 s` 的帧数换算上界・不是新常数；若 `absframe` 取不到，交件时直说、由我另裁、⛔ 自换成秒）。⚠ 前置 4 那句「owner 必须是 game_main」在新写法下**仍然成立**（队列与巡检都在 game_main・⛔ 挂 `entities`・⛔ 让尸身当任何回调宿主）。
- 🔴 **改这条的证据（K1′ 补拍趟实测・两侧同 13 枚 id 集・我现读自证）**：同一次「尸身 `sp` 失效」・**活窗 `0.099／0.115／0.115／0.115／0.117／0.119×2／0.120×3／0.121／0.310(zombie)` ⇄ headless `0.329／0.330×3／0.340／0.344×6／0.345／0.877(echo)`**＝**同事件两侧差 2.9×・同侧家与家差 2.6×**；而 `当时格号` **26/26 全＝3（＝条带末格）**・`退出因` **26/26 全＝`sp失效`**。⇒ 三条结论：① **末格在失效前确实到过**（两侧都成立・K1′ 的坐标选对了）・② **稳定不变的量是「帧／格号」，不是秒**（0.36 只在 headless 侧贴合・在玩家真正在玩的活窗里尸身 0.10–0.12 s 就凉了・固定 0.36 会留 **0.24 s 空窗**＝地上既没尸也没痕）・③ `echo` 的 0.877 与 `zombie` 的 0.310 **各自只在一侧出现**＝单侧取数必错・**判收要两侧各一趟**（本票 §三 的 N 腿按此办）。
- ⚠ 旧修订（「0.36 暂按面值实现・若活窗明显早于 0.36 由我裁是否改事件驱动」）**已由这条裁定取代**・留字只为一件事：**这个坑是我票里踩的、⛔ 摊给编程侧、⛔ 它自取新秒数顶上**。

**④ 换房**＝`_enter_room()`（现读 `:4716`）里**先清 `_residue_layer` 全部子节点、再把 `房 == 新 coord` 的记录逐条立即重建**（⛔ 套延迟・尸早凉了）。
**⑤ 换层**＝`next_floor()`（现读 `:5010`）・插入点钉在现读 `:5025 Game.floor_num = nf` 之后、`:5027 _clear_calamity_effects()` **之前**・清**记录**＋清节点。
- 🔴 **⛔ 顺手挪现读 `:5028` 那句 `_calamity = ""   # 核验 #5：…`**：S33 的 W3 至今默认裁语＝"现状不动"・本票是 `next_floor` 唯一改动者・并次约束自动满足（实稿 §七）。⚠ 那条串在 `game_main.gd` 里现读有 **52 处**匹配・**任何拿 `_calamity = ""` 做朴素子串断言的自证都是无效的**・要证就得给出行号＋注释原文。

## 三・机检面（🔴 新规⑱：每条都是「日志字段名＝实测值（须期望）」）・全部 gate 在 `SMOKE_RESIDUE=1`

**默认关＝不设环境变量时 residue 探针一行不打・现有全部日志面逐字不变**（沿用 `SMOKE_CAL_THEME`／`SMOKE_OATH_GRANT`／`SMOKE_S32_SHRINE` 那套开关族）。

| 腿 | 日志行（字段名＝期望） | 判据（我能独证、不看实现） |
|---|---|---|
| **R1 逐枚** | `[SMOKE-RESIDUE] fam=<家>\|档=<body\|remains>\|tex=<对象id>\|末帧索引=<i>\|格数=<n>\|墨量=<p>\|房=<cx>,<cy>\|入画=<即时\|失效帧\|兜底>\|拍=<absframe>` | 每条死亡一条行・`档` 只许两值・`格数` 与当趟条带宽度自洽（4 格代→索引 3・8 格代→索引 7）・**`墨量`＝该格 α>8 的像素枚数（我给的期望下限 12・低于则如实报不当门・⛔ 拿现册 `末帧可见=Y` 当"这一格有内容"＝4 枚像素也满足它）**・`入画`＝当场死为 `失效帧`／回房重建为 `即时`・**`入画=兜底` 枚数须＝0（>0 即红・⛔ 解释成"环境慢"）**・`拍`＝入画那一帧的 `absframe`（只打不判、供 R7 作差） |
| **R2 聚合** | `[SMOKE-RESIDUE] done 留痕=N 灰版枚数=M 家数=F 材质=0 rng=<s>→<s> state=<b>→<b> fx=<c>→<c> 排除:jie_shou=0,mini=0,boss=0` | 🔴 **`M ≤ F ≤ 12`（knight 条带入架后 ≤13）・⛔ 拿 `_DIE_IDS.size()`=13 当分母**・`M == F`・`材质=0`・排除三项**必须各打印**（缺项＝该条不可判＝红）・🔴 **12-15 改判：三对 rng 值（`rng=`／`state=`／`fx=`）全部降级为只报不判**（原判据「箭头两侧逐字全等」测量面套在整次 `_die()` 上＝不可判、红在我票・详 §七 裁定一）・**「留痕零 rng」这条硬线由 R8 差分腿承当** |
| **R3 共用性** | `[SMOKE-RESIDUE-SHARE] fam=<家>\|两枚tex=<id1>,<id2>\|同一对象=<true\|false>` | 同家两具必须 `true`・异家必须 `false`・**同层只出现一枚时该行写 `不适用`、⛔ 写 true 冒充绿** |
| **R4 去色** | `[SMOKE-RESIDUE-GRAY] fam=<家>\|非透明=<p>\|r==g==b=<true\|false>\|α直方图全等=<true\|false>\|源=get_image` | 两个布尔都必须 `true`・`p > 0`（`p=0`＝你贴了张全透明的纸） |
| **R5 回房复原** | `[SMOKE-RESIDUE-RT] 房=<cx>,<cy>\|去房前=<n>\|回房后=<n>\|逐字复原=<true\|false>\|pos漂移=<k>` | 三值全等・`pos漂移=0` |
| **R6 换层清空** | `[SMOKE-RESIDUE-CLR] 层=<f>→<f+1>\|换层前在册=<n>\|换层后=<0>` | 换层后必须 `0`・且下一层首个 R1 行的 `房` 必须属于新层 |
| **R7 不重影（🔴 12-15 二次改判据＝行内自派路径、⛔ 拿 `-1` 参与算术）** | `[SMOKE-RESIDUE-NOGHOST] id=<家>\|路径=<失效帧\|即时\|未回房>\|失效拍=<absframe\|NA>\|入画拍=<absframe\|NA>\|拍差=<k\|NA>\|失效时格号=<i\|NA>\|条带格数=<n>\|尸身最后有效帧时刻=<s>(只报不判)\|退出因=<sp失效\|slug失效\|deadline\|回房即时\|未回房>` | 🔴 **12-15 裁定（原三值域作废・错在我票）**：`退出因` 实际值域**五枚**＝`sp失效／slug失效／deadline／回房即时／未回房`・**⛔ 出现「不适用」**。① **`路径=失效帧` 的行**才判 `拍差 ∈ {0,1}` 与 `失效时格号 == 条带格数-1`（⛔ 写死 3）；② **`路径=即时`（回房重建）的行**＝我 §二④ 的正常语义（**你 §75 甲 那条不算缺陷、按现状**）、判 `退出因=回房即时`・`失效拍`/`拍差`/`失效时格号` **必须写 `NA`**（⛔ 用 `-1` 顶・`-1 - -1 = 0` 会被 `拍差 ∈ {0,1}` 判成**绿**＝你 §75 自曝的那枚假绿、修它＝改行形、准了）；③ **`路径=未回房`（300 拍内没回到本房）**＝探针窗口选不到、不是机制错・`退出因=未回房`・判据挪到 R8 的记录等式、⛔ 记 PASS 也 ⛔ 记红（**只报**）・且**必须与 `队列清空`／`换层清空` 计数器对得上**；④ 任何数值字段**参与比较前先验它 `>= 0`**、`-1` 只许出现在 `NA` 位置；⑤ 本腿**活窗与 headless 各跑一趟同 id 集**・`拍差` 两侧都要交（单侧不算） |
| **R8 零 rng／留存（🔴 12-15 新增・承 V4 与作者裁定①）** | 两跑同 `SMOKE_SEED`：`SMOKE_RESIDUE=1` ⇄ **不设**（关）・各出 `[SMOKE-RESIDUE] done` 与全腿 `[SMOKE]`／`[SMOKE-P]` 断言面 | ① **零 rng 的硬判据＝差分**：两跑**剔掉 `[SMOKE-RESIDUE*` 行后**、断言面（`done checked=`／`[SMOKE-DIE]`／`[SMOKE-GSHADOW]`／`[SMOKE-ATTACH]` 各集）**逐行 diff=0**・且 `[SMOKE] t=` 行里的 `kills=`／`hp=`／`floor=`／`room=` 序列**逐字全等**（headless 跑、⛔ 活窗跑这条＝抖动面混入）・差异只在留痕行 ⇒ 留痕**没吃掉任何一次 roll**；② **留存等式（作者裁定①「单层⛔封顶・全部留存」的唯一可机检形式）**：`留痕记录数 == 到腿死亡总数 − 无档可贴 − 无sp`・逐腿成立・⛔ 拿 `入画枚数` 当留存数（未回房的记录本就该在册而不在屏）；③ 换层后记录数＝0（与 R6 同条・不许两处口径漂移） |

### 阴性对照（🔴 新规㉒・⛔ 拿合成假 png 顶替）
- **N1（真缺陷回放）**＝把 `monster_grey_cell()` 的去色步骤**临时注掉**、拿**同一张真 `get_image()` 末帧**（未去色的原帧）喂 R4・期望 **R4 真红**（`r==g==b=false`）・测完**必须还原并把还原后的面报我**（＝本轮 §H316 那个范例的做法：拦的是历史上真发生过的缺陷）。⛔ 为此新建任何假 png 文件。
- **N2（防 id 驱动）**＝阶段 B 落仓**之前**跑一趟・期望 `fam=knight|档=body`（在册无 `knight_remains`）；**之后**再跑一趟・期望 `档=remains`。**这两趟的期望不同是设计、不是漂移**・⛔ 拿后一趟判前一趟、⛔ 为对齐两趟去写 id 白名单。
- **N3（防复制粘贴）**＝两条去色路（body／remains）的核必须同源：交件给一句 `difflib` 独证・⛔ 出现第二份像素循环体。

## 四・必须跑的门控（一趟不许省）

- 起窗纪律：`--quit-after 3200`・外层 `timeout -k 20 420`・APPDATA 沙箱（跑前后 `before==after` 要原样贴）・⛔ 两扇同开・⛔ 手工留窗・主场景 `res://scene/game.tscn`・菜单是 `CanvasLayer layer=200`，**截图／交互前先 `menu.start_game()`**。
- 门控七件套：validate `problems=0`・每探针 `done checked=N declared=N`（三探针计数**不得**因本票漂移）・`[ERR]`=0・`ok=false`=0・**E1 指纹逐字不漂移**（开关是 `SMOKE_META_FINGERPRINT=1`）・churn 只比断言行・`md5sum -c production/sprint-21/SPR21-FROZEN.md5` 期望**仍恰 4 条 FAILED**（表面 `7b3403c0` 未动＝⛔ 自刷・收官由我刷）。
- 🔴 **churn 必钉 `SMOKE_SEED`**（不钉会产生上百行假差异）・残留实时抖动行不比对：`[SMOKE-NAV]`／`[SMOKE-CAM]`／`[SMOKE-E]`／`[SMOKE-LOOP]`／`[SMOKE-STALL]` 与时间戳・汇总计数⛔ 用 `awk -F:` 配绝对路径（盘符冒号会切错字段・恒得 0）。
- 截图腿（只在 R4／R7 机检过后跑）・目录 `_tools/s48_wave2/shots_residue/`・⛔ 写进 `shots_c/`、⛔ 动 `shots_c_v1_noT/`（那是 K0 阴性基准件・六枚面号在册）・路径走接架 K4 定的 `globalize_path("res://…")` 口径・⛔ 再写硬编码绝对路径。

## 五・禁止事项（见到即判不返工直接退件）

1. ⛔ 改设计・⛔ 改 §三 任何期望值／字段名来"让门过"（口径：你报假红我裁、你改断言我判你越权）・发现判据自伤或不可判**如实报我**。
2. ⛔ 动 `slug.gd`／`data.gd`／任何 png／`.import`／`resources/`・⛔ 动 0.35 s 强释窗与三条 die 节拍常数・⛔ 动 `MONSTER_DIE_*`（接架票地盘）。
3. ⛔ `git commit`／`git push`・⛔ 自刷冻结表・⛔ 新建第二枚定时任务。
4. ⛔ 用「跑绿了」三字交件：交件必须逐字段贴 R1–R7 原文行＋N1 还原后的面＋三对 rng 原值＋`md5sum -c` 原文末 5 行＋`tasklist` 原行。
5. ⛔ 把留痕做成可拾取／可计数换奖励／参与任何判定（作者裁定④＋八帧实稿 §五.6 写死）。

## 六・我这边等价的下一趟

放行时序（12-15 14:2x 终版）＝**接架收讫（✅）→ K1′ 补拍趟（✅ 六枚齐・我 §H324 独证）→ 我用那组数出留痕入画时机（✅ 裁定＝事件驱动・0.36 作废）→ 本票起头（🟢 放行电已发）**。⛔ 与本票并行的还有 knight 升格令（`_DIE_IDS` 13→14＋`_GS_DECLARED` 升格）・**但两票改的面相交（`assets.gd`／`validate.gd`）⇒ 按口径⑪ 串行・先本票、升格令候我判收后再发**。本票交件我判收后・才谈「留痕是否参与判定」那条作者留的钩子位（另裁）・⛔ 任何窗提前替它写接口。


## 七・12-15 15:2x 判收与五条裁定（🔴 两条红项**全是我票的坑**・⛔ 摊给你）

判收＝**机制面收讫・⛔ 返工**（我独立复现・非读你的表）：R1 枚数 **32／34**・`档=body` 全行・**末格墨量我另起一把盘上刀 `_tools/spr48_scene/hm_res_ink.py` `7b2ee9c0` 逐家复算＝12/12 与你日志的 `墨量=`／`非透明=` 逐字全等**（goblin 40・wraith 49・orc 23・imp 19・skeleton 45・plant 25・wolf 19・mush 42・flameskull 7・vampire 14・shadow 6・zombie 4）・`材质=0`・`兜底=0`・`seed 12345→12345`・R3 12/12 同一对象・R4 12/12 `r==g==b=true` 且 `α直方图全等=true`・R5 `28/28 逐字复原=true pos漂移=0`・R6 `33→0`／`36→0`・V1 锚在数据里直接可见（NOGHOST 用 variant id・R1 用贴图家名・同一拍成对＝`dou_zhai558`⇄`imp558`・`echo710`⇄`shadow710`）・**账目我自己算过并闭合**：head `34 − 1(无档) − 1(未入画) = 32` ✓・活窗 `42 − 6 − 2 = 34` ✓＝⛔ 静默丢弃。门侧我另读 `gate_wave2__post2_resg.log`：四腿 `SMOKE-RESIDUE 行=0/0/0/0`（默认关＝生产日志面零污染）・`problems=0`／`[ERR]=0`／`ok=false=0`／`SCRIPT ERROR=0`・E1 三指纹对基线 `diff=0`・今日 mtime 仅三面・冻结表 `7b3403c0` 未自刷・`HEAD=77da3ec／index=0`・美术聚合跑前＝跑后。

1. **裁定一＝R2／V4「钩窗内漂移枚=26 须=0」这条红是我判据自伤・⛔ 记你缺陷。** 我核过 `slug.gd` 仍 `7535e402`（未动）・`_die()` 体内无 rng・但 `on_slug_killed` **第 1 行**就是 `Game.sfx("die", Game.fx_rng.randf_range(0.9, 1.15), -6.0)`、创建点在第 4 行——我把钩窗套在整次 `_die()` 两端＝量到的是既有生产行为。你的 `n4_static_scope.py` 与摘钩对照指同一结论・照办。**处置**＝钩窗判据作废・三对 rng 值降级只报（已写进 §三 R2）・硬线改由 **§三 R8① 差分**承当（同种子 ON⇄OFF・剔留痕行后断言面与 `kills=`／`hp=` 序列逐行 diff=0）・⛔ 为此在生产面加任何测量代码（差分不需要）。
2. **裁定二＝§75 甲「重建抢跑」不是缺陷・按现状**：`_residue_rebuild` 对 `房 == coord` 的记录无条件 `_residue_place(..., "即时")` 正是我 §二④ 要的（玩家离场再回来、尸早凉了、痕必须在）。**要改的是我的 R7、不是你的代码**＝新增行内 `路径=` 字段・`退出因` 值域**三枚改五枚**（＋`回房即时`／`未回房`）・`路径=即时` 行的 `失效拍`／`拍差`／`失效时格号` 写 **`NA`**、⛔ 用 `-1` 顶。
3. **裁定三＝你自曝的那枚假绿我收下并钉死**：`拍差 = frame - dead` 在 `dead=-1 且 frame=-1` 时打印 0＝**会被 `{0,1}` 判成绿**（head skeleton・活窗 wraith／mush 三行今天靠另两条打红才没漏）。**随 R7 行形一并修**＝① 任何数值参与比较前先验 `>= 0`・② `路径=未回房` 只报不判・但必须与 `队列清空`／`换层清空` 计数对账・③ 留存面改用 R8② 的等式（`记录数 == 死亡 − 无档 − 无sp`）・⛔ 拿入画枚数当留存数。
4. **裁定四＝尺偏离批准・登记为两把尺**：留痕腿 `--quit-after 9000`／外层 `600 s` **准**（3200 拍跑不完「离场 → 回房 → 重建」这条链）・在册门四腿仍按票尺 `3200`／`420`（你正是这么跑的）。⛔ 拿 9000 那把去跑在册门、⛔ 拿 3200 那把判留痕腿「没跑到」。
5. **裁定五＝`remains` 档你只跑了「前」半边、批准**：盘上 `resources/texture/monsters/` **根本没有 knight die**（现读只有 `knight.png`／`_idle`／`_walk`・`knight_die.png` 只在美术窗 `out_w3kn5/`）⇒「后」半边（`档=remains`）今天不可测・你 ⛔ 造假日测是对的。**它并入升格趟**：两枚落仓后 knight 走 `scale 1.35` 的 elite 档・期望 `fam=knight|档=remains`・⛔ 整具（作者裁定③）。

### 下一趟（＝返工面只有 `validate.gd`・⛔ 动 `game_main.gd`／`assets.gd`）
- 改点＝§三 R7 行形（加 `路径=`・`NA` 化）・R2 摘掉 rng 硬判・新增 R8 两判（差分＋留存等式）・三条 R7 红因按新行形重写。快照先落 `.respre3`（现读 `validate.gd 6a0da51c`）・⛔ 覆写既有 `.respre`／`.respre2`／`.k1pre`／`.k1post`。
- 期望＝两腿跑毕 **`[ERR] residue:` 红项枚=0**・`未回房` 与 `即时` 两类行**必须仍在册**（只报不判＝不是删行）・在册门四腿与 E1 指纹对现基线 `diff=0`・默认关自证那条（`SMOKE-RESIDUE 行=0`）不许掉。
- 🟢 **knight 升格令另发**（本节生效即起、按口径⑪ 串行・⛔ 与本趟同轮）。

---
- 面链（12-15 15:2x 现读）・票自面 `0eb7b6d7 → ca0e4aca → `**（本节末面见下）**・实稿 `37dbb689 → 71f208ec`／22 743／LF131・`assets.gd 4a12c7af`／34 876／LF775・`game_main.gd aad65aef`／555 880／LF=CR=10 927・`validate.gd 6a0da51c`／117 042／LF2 325・`slug.gd 7535e402` 未动・我的刀 `hm_res_ink.py 7b2ee9c0`・两腿 `res_head__R2h.log e278a64c`／`res_window__R2w.log b27db1bd`・阴性腿 `res_head__R1n.log`／`res_head__R4c.log`・门 `gate_wave2__post2_resg.log`／27 936・冻结表 `7b3403c0`（OK35／FAILED4）・`HEAD 77da3ec`／index=0


## §八・12-15 16:33・✅ **A 趟（`SPR48-IMPL-RESIDUE-A`）判收＝收讫・⛔ 再落一刀 A′（仍只 `validate.gd`）**＋⚖ **三条不适配判据全在我账上（第 6／7 犯）・⛔ 摊给编程侧**＋🔴 双影归机制面并入升格趟＋📌 作者亲裁「12 家全补」已发美术新票

- 🔴 **硬前置**：A′ ⛔ 动 `game_main.gd`／`assets.gd`／`slug.gd`／任何 png・⛔ 动 `_DIE_IDS`／`_GS_DECLARED`・⛔ 往 `resources/` 落任何件（knight 升格令**仍押**）・⛔ 自刷冻结表・⛔ git 写。快照 `.respre4` ＝现面 **`d296870a`**／121 531／LF2 390・⛔ 覆写 `.respre3`／`3b`／`3c`。
- ✅ **我不读你的表・自己复现（另起刀）**：盘上新刀 **`_tools/spr48_scene/hm_res_a.py` `e6a674b9`**／10799 B（纯标准库・只解析 log・⛔ 起窗）跑 a4h／a4w 两腿＝主行 26・`路径=` **26/26 全在**・分档我数 ⇄ KEEP 写**逐枚全等**（headless `24/1/1`・活窗 `23/1/2`）・留存等式我**自算** `33 == 34−1−0` ✓／`38 == 44−6−0` ✓・`未回房 ≤ 队列清空+换层清空` ✓・`换层后记录数=0` 且与 EXCL 同值（两侧独立同值 ✓）・**参与比较的数值位负数枚=0**（含 `-9` 哨兵）・`[ERR] residue:` a4h=**5**／a4w=**0**＝与你 §79／§84 逐枚同形；链我 md5 现读＝`.respre3 6a0da51c → .respre3b 86e4d5f8 → .respre3c b963a305 → 现面 d296870a` 单调且逐枚对上（你 §78 把 `.respre3b` 面写成 `b963a305`＝**笔误**・盘面无误・⛔ 为此改历史行・下次引用带正确面即可）。
- ⚖ **裁定六＝a4h 那 4 枚 `失效时格号=2 ≠ 条带格数-1=3` 的 R7 红・判据在我账上**：这 4 行 `退出因=deadline`・`队列拍龄=60`・`采样时长 0.713–0.719 s`＝「空转上限触发**前一拍**的尸身读数」・语义上不是入画当帧・末格不变式只该裁**真事件行**。**改法（A′）**＝判 `失效时格号` 前加 `退出因 ∈ {sp失效, slug失效}` 前置・`deadline`／`回房即时`／`未回房` 三类该字段**只报**（⛔ 删字段・⛔ 改读数・⛔ 为凑绿打 NA）。
- ⚖ **裁定七＝`R1 入画=兜底 枚须=0` 是尺敏感红・改按尺分档**：同面同种子实测＝3200 尺 **0**／9000 尺 headless **4**／9000 尺活窗 **0**。**改法**＝在册门尺（`--quit-after 3200`）`兜底 枚` **须=0**・留痕腿尺（`9000`）**只报＋逐枚列家名与该腿尺**（⛔ 把 9000 尺的红当缺陷・⛔ 拿 3200 尺绿去否 9000 尺红＝两把尺各自说话・口径⑪㉑）；同因不双计（与裁定六同源）。
- ⚖ **裁定八＝R8① 差分的构造是我写错的（第 7 犯）・按新构造重跑**：我原口径两腿**都开着探针**⇒ OFF 腿每条击杀空转 300 拍、26 枚只走完 10 枚、腿被截断（你 §83 L2／L3 已钉到 `validate.gd:2156` 那句）・拿它比 `kills=` 序列必然不等＝**观测器自己污染了被测量**。**新构造（A′ 实测项）**＝🔴 两腿 **`SMOKE_RESIDUE` 都关**（纯生产自动驾驶）・`SMOKE=1 SMOKE_SEED=12345`・**3200 尺**・headless・ON＝现面／OFF＝sidecar 摘创建点（跑毕逐字还原并现读 `aad65aef`）；🆕 **另加噪声地板腿＝同面同种子连跑两趟 ON⇄ON**。判据＝地板 `diff=0` **且** ON⇄OFF `diff=0` ⇒ R8① 绿；🔴 **地板 ≠0 ⇒ 这条差分在本项目不可测**（种子不足以决定全链）・R8① 按你 §83 **丙案降级为参考腿**・硬线由静态（10 个新增函数体零 rng／零 `time_scale`／零存档令牌）＋逐枚三对值只报承当（我如实记进实稿决定五・⛔ 你替我圆）。抽取面另补你 L1 发现的两类探针红（那 20 枚不带 `[SMOKE-RESIDUE` 字面）・⛔ `t=`／`skill=` 进比对（口径㉓）・交件给「比对行数＋diff 枚」两个数。
- ⚖ **裁定九＝KEEP 行 `%d` 模板泄漏（你 OP9 引入・OP10 同行自纠・Δ字节=0）与 `res_head__a3b` 腿作废（误停驱动）：均收下不记红**＝自曝＋留档不采正是我要的形态；另登记一条＝`res_diff.py` 重写前未另留 `.bak`（口径⑥）・A′ 起自改在册工具一律先落 `.bak`。
- 🔴 **裁定十＝「双影」是机制面真缺陷・⛔ 不入 A′・并入 knight 升格趟**：`deadline` 行＝**尸身还活着就把痕贴上**（约 0.3–0.4 s 双影・小家看不出来、knight 那种大体型看得出来）。解法方向（归我裁、动 `game_main.gd`）＝`_residue_tick()` 用**自己的 tick 计数**（每次 `_process` ＋1）・⛔ 拿 `Engine.get_frames_drawn()` 差值当量纲（它与条带的时间驱动推进不成定比＝你 §84 钉到的根）・⛔ 秒常数・上限 `_RESIDUE_WAIT_MAX_TICKS := 90`・上限触发时 sp 仍活则**照贴**并打 `退出因=deadline 双影=1`（⛔ 静默丢弃・⛔ 无界等待）。
- 📌 **作者亲裁（12-15・判断栏）＝地面残尸 12 家全补专用件**＝新美术票 `SPR48-ART-REMAINS12`（`production/sprint-48/SPR48_实施单_十二家残尸件_美术侧.md` **97719a3c**／5139 B）已发美术窗 `cab1d4db`・与我两面不相交可并行；**进仓＋探针期望翻转（`档=body → 档=remains` 成 12 家常态・`无档可贴` 只留 rusher・R2 的 `0<M≤F≤12` 上界随动）＝你后续一趟**・判据改写我先在实稿落字（⛔ 你替我改）。
- 🧾 **A′ 范围（一趟・只 `validate.gd`）**＝裁定六（格号判据前置）＋裁定七（兜底按尺分档）＋裁定八（差分腿重构＋噪声地板腿・含抽取面补两类红）・返工额度＝**判据 1 轮／起窗上限 4 趟 headless（两腿差分＋地板一对＋在册门 a5g 一轮）・两条分开记（口径⑲）**・交件落 `_tools/s48_wave2/backup/ledger_add_86.md`（编号续）・⛔ 改既有行。
- 面链：票 `5f6e22e8 → `**（本节末面见下）**・实稿 `bb7c82b7 → `**见下**・新美术票 `97719a3c`・我的刀 `hm_res_a.py e6a674b9`・`validate.gd d296870a`／121 531／LF2 390・`game_main aad65aef`／`assets 4a12c7af`／`slug 7535e402` 三面 ⛔ 未动（A 趟足迹只在 `validate.gd` ✓）・冻结表 `7b3403c0`（OK35／FAILED4・⛔ 未自刷）・a4 出物 `res_head__a4h.log`／`res_window__a4w.log`／`res_head__a4on.log`／`res_head__a4off.log`／`gate_wave2__post2_a4g.log`／`ledger_add_78.md`。


## §九・12-16 10:34・🔴 **作者判断栏改裁＝留痕的显示 scale「继承该怪在册值」（覆盖 12-15 20:44 的「统一 1.0」）・新立条款 R9–R11・🚦 ⛔ 为此单起窗＝并入 knight 64 代进仓趟**
- ⚖ **裁定本体（正本＝《留痕层落仓》实稿补记 `b2d8978d`／30 793／LF152・八帧实稿 `1d8abe49` 那条 ⏳ 未裁项已就地闭合）**＝地面那具痕**按该怪在册 `scale` 显示**（knight 现册 **1.35**⇒ 屏上 64×0.5×1.35＝43 px），结清我《留痕层四裁与跨代陷阱》§一.2 那笔「elite 死亡末帧 → 留痕出现那一拍剪影线性缩约 26%」的唯一残留代价。🔴 **决定四「两档 ⛔ 由 scale 驱动」一字不改**＝**分档**只看「`<家>_remains.png` 在不在」（现读证据：旧探针那句 `slug.scale.x > 1.4` 会让 knight 1.35 恰好漏网）・**显示**才看 scale・一句话＝**⛔ 用 scale 分档・必用 scale 画**・⛔ 任何窗拿这句改裁去翻决定四。
- 🔴 **改点一＝`game_main.gd`（三处・逐处给现读锚点・动手前必现场 `grep -n` 复验）**
  1. **`:5577` 函数头注释那句「⛔ 读 `slug.scale`（尺度不进留痕）」改写**＝「分档 ⛔ 用 scale（决定四）・显示必取 `Data.ENEMIES[vid].scale`（作者 12-16 改裁）」・⛔ 留着旧句（下一个人会照旧句把新代码当越权删掉）。
  2. **`:5607–5614` 的 `rec := {…}` 里加一枚** `"scale": float(cfg.get("scale", 1.0))`・`cfg` 在 **`:5583`** 已取到＝**零新查表・零新 rng・零新存档字段**（痕仍只在内存里、`records` 不是存档）。
  3. **`_residue_place()`（`:5642–5652`）在 `s.flip_h` 之后加一行** `s.scale = Vector2.ONE * float(r["scale"])`・并把 **`:5649`** 那句注释里的「⛔ `scale`」摘掉、**⛔ `material`／`shader`（V3）与 ⛔ `AtlasTexture` 两条原样留着**。
- 🔴 **两条我钉死的坑（见到即退件）**
  - ⛔ **取瞬时 transform**：`slug.gd:1125／:1127／:1132` 受击会把 **`sprite.scale`** 沿打击轴压扁 **0.8**、0.08 s 后还原；`:403／:459` 影子的 `scale` 还在按 `sin(_bob*6)` 逐帧呼吸。⇒ 读 `slug.scale`／`sp.scale` ＝**把那一拍的抖动固化在地上**（＝隐性随机源・破「零 rng」）・**必读 `Data.ENEMIES[vid].scale` 静态在册值**。
  - ⛔ **把 scale 混进灰版缓存 key**：`assets.gd:224–279` 那枚灰版是**按贴图家共享**的一枚（本票核心命题＝灰版纹理按怪种共享）。⇒ 缓存键 **只许 `fam`**・⛔ 变成「家 × scale」（同家两只不同 scale 会各存一枚・`[SMOKE-RESIDUE-SHARE] 同一对象=` 当场红＝`:2505`／`:2514` 那两行现成门会咬你・⛔ 为让它绿而改判据）。
- 📏 **机检面（🔴 ⑱＝每条都是「日志字段名＝实测值（须期望）」・全 gate 在既有 `SMOKE_RESIDUE=1`・⛔ 新开关）**
  - **R9 逐枚等值**＝现读 `validate.gd:2203` 那行 `[SMOKE-RESIDUE] fam=…|档=…|…|入画=…|拍=%d%s`（尾部 `%s`＝可选段）**在该行内补 `|显示scale=%.3f`**・判＝**每枚 `显示scale` 逐字 == `Data.ENEMIES[该 vid].scale`**・任一枚不等＝`_res_red("R9 …")`。⛔ 只在汇总行报个平均／众数。
  - **R10 双阴性对照（⛔ 恒真）**＝① 家集里必有 **scale=1.0** 者（现读 10 只）⇒ `显示scale=1.000` **须出现 ≥1 枚**；② 必有 **非 1.0** 者（现读 24 只非 canonical）⇒ **须出现 ≥1 枚 `显示scale != 1.000`**。两条**分别**成判・⛔ 合成一条「有不等于 1 的就行」。判词里自陈「若本机到腿只剩 1.0 那档＝构造面不足、须报主理人裁、⛔ 我改判据」（沿 N-B 的诚实形态）。
  - **R11 值域闸（钉「写死数字」与「瞬时污染」两种偷懒）**＝本趟所有 `显示scale` 的集合 **⊆ `data.gd` 现读 scale 值域**（＝上面那 17 个值）・越域（含 **0.8**、含任何 `1.35×0.8` 之类派生值）＝红・并另打一行 `[SMOKE-RESIDUE-SCALE] 枚=N・值域外=K・非1.0枚=M`（⛔ 只报不给判＝R11 是硬线）。
  - `declared` 随动＝留痕腿那组 `_RES_*` 声明数按你既有写法 ＋3・`checked==declared` 同门（⛔ 学 `:1946` 那种返回值丢弃的不对称写法・我在《格径票第三趟核验》§六已登记）。
- 🧱 **边界态（登记・本批不治）**＝中心锚点放大 ⇒ knight 那具向四边各扩约 **5.6 屏 px**、可能压邻格与墙缘；⛔ 现在为它改 placement／偏移补偿（那会把「pos 与死亡瞬间逐字相等」这条既有不变量弄脏）・押到可玩后目视我另裁。🔴 **新挂前置（归我、不归你）**＝canonical `scale` 只许 **{0.5,1.0,1.5,2.0,2.5}**・现册 **37 只有 scale 者 24 只非 canonical**・⇒ **knight 升格趟要同时定它的目标值（我建议 1.5・已列我候裁、要作者点头）・⛔ 你自择・⛔ 拿「1.35 已进留痕」当理由拒绝随动**。
- 🚦 **额度与时序（⑲ 两条分写・依 ⑭ 成对）**＝本节**已具生效条件**、但 **⛔ 未获我进仓令不得动工・⛔ 为本节单起一趟**：knight 侧只有那**一趟**＝idle＋walk＋die＋`knight_remains` 64 代进仓＋探针期望翻转（`档=body → 档=remains`）＋**§九 三处改点**＋`715` 入尺 `FLOOR`・一次交齐・令到我另发。你现役额度仍是 **cell 腿已闭・起窗 3 已用满・⛔ 第四躺・返工 2 趟未动用**（§H362）。
- 📄 **面链（⑮ 单调・㊓ 只引现读两轨）**＝票 `a89e5233`／34 759／LF168／12-15 16:33:52 → **本节后现读**・实稿 `bb7c82b7 → ea3c76cc →`**`b2d8978d`**／30 793／LF152／10:33:43・八帧 `50cba329 →`**`1d8abe49`**／17 275／LF109／10:33:43・`game_main` 现读 **`aad65aef`**／555,880／LF10,927（CRLF）・`assets` 现读 **`52b6f446`**／37,015／LF800／mtime 09:29:56（⛔ 皆动）〔🟡 我这一行首稿照抄了 §八 旧链里的 `4a12c7af`＝**没现读**・按 ㊓ 就地自纠・未扩散〕・`validate.gd` **`fc4d6056`**／135 991／LF2 605／mtime 10:07:27・冻结表 **`7b3403c0`**／OK35／FAILED4（⛔ 自刷）。
- 🔴 **§九 补（12-16 10:53・我窗自纠・进仓令到件前生效）＝「显示 scale 继承在册值」今天是**半句**：64 代那一趟还有「0.5 降显」，只搬 `cfg.scale` 会把地面那具顶成**尸身的两倍**。现读事实＝`assets.gd:114 MONSTER_WALK_CELL := 32`・`slug.gd:198／:245` 皆 `Vector2.ONE * float(_cfg["scale"])`＝**降显一行未落**⇒ 本批今天不出错，但改点三照字面落就是给换代埋一颗静默雷（与 §H359「32 格件按 64 切＝只剩半张图且不报错」同类）。
- 🔴 **改点四＝单一尺度源（⛔ 两处各写各的）**
  1. 系数只许有**一个出处**：`Assets` 侧出 `static func monster_display_scale(cfg_scale: float, cell: int) -> float`（＝`cfg_scale * (32.0 / float(cell))`・`cell <= 0` 返回 `cfg_scale`），**`slug.gd:198／:245` 与本腿 `_residue_place` 同读它**。⛔ 在 `game_main.gd` 再写一份 `0.5`・⛔ **写死 0.5**（混代＝作者裁①认可的长期态・32 代家一律要 1.0・写死会让全场小怪当场缩半）。
  2. `rec` 除 `"scale"` 外再加 **`"cell": int(d["tex"].get_height())`**（`d` 在 `:5595／:5597` 已到手＝灰版单枚件高＝该家实际格径・零新查表・零新 rng）。⛔ 拿 `MONSTER_WALK_CELL` 常量当格径（那正是「拿常量重切源条带」的老坑）。
  3. 改点三那行随之定为 **`s.scale = Vector2.ONE * Assets.monster_display_scale(float(r["scale"]), int(r["cell"]))`**・函数头注释同步改「显示必取**在册 scale × 格径系数**・⛔ 裸 scale・⛔ 瞬时 transform」。
- 📏 **机检面随动（⑱＝字段名＋期望值）**＝**R9** 那行补 **`系数=%.3f`**（同枚・判＝`显示scale == 在册scale × 系数` 逐枚成立）・**R12 对偶判据（新）**＝同一只怪死亡当帧 **`显示scale` 逐字 == `slug.scale.x`（节点级・⛔ 比 `sprite.scale`・受击压扁写在 sprite 级）**，任一枚不等＝红（这条同时咬住「漏乘系数」与「乘两次」两种偷懒＝**非恒真**）・**R11 口径修订**＝⛔ 拿**乘完系数的积**去卡 `data.gd` 值域（64 代家必假红），改成两段＝**`在册scale ⊆ data.gd 现读值域`** ＋ **`系数 ∈ {1.0, 0.5}`（＝32／该家格径）**・`[SMOKE-RESIDUE-SCALE]` 那行加打 `格径=%d・系数=%.3f`。
- 🧱 **我撤一条自己挂的候裁（⛔ 送判断栏）**＝§九 原「新挂前置」与 §H364 末行那句「knight 目标 scale 我建议 **1.5**」**面值作废**：现读 `game_main.gd:67 ZOOM := 3.0`＝四档 ZOOM 阶梯只存在于 SPR47 §23／§25 的推演里、代码没有；而 `矿屑语汇:87` 那条「装置像素／源 texel＝2×scale」的前提（降显已落＋窗宽 1280 档）今天都还没成立 ⇒ **1.5 是我凭 §H329 记忆写的、不是现读推的**。处置＝knight **本批照留 1.35**（`rec` 里就是 1.35・R9／R11／R12 全按现值跑）・canonical 收敛押到「格径 64 ＋ 0.5 降显 ＋ `scale` 收敛」那张票（矿屑语汇 §五 步骤 5）立完尺再定目标值。
