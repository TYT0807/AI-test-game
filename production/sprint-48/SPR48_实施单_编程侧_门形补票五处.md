# SPR48・实施单（编程侧）・门形补票五处（knight 64 代进仓后）

- 令源＝`SPR48_主理人核验_knight64代进仓趟.md`（盘上现读 **`fb0d4eed`**／23,192 B／LF144・§四 裁 C–裁 H・§八 排程 1）。本票＝那张核验件唯一授权落地面・⛔ 越出本票五处之外的任何改动。
- 前置事实（我现读・⛔ 你自己再判一次收）＝五枚素材**已进仓且判收成立**（`knight.png 4be6b5f1`／`knight_walk 403bf658`／`knight_idle 8a962480`／`knight_die 6b72bd72`／`knight_remains d8623490`）・E1 未换代（`a67ff557`）・六门里只有 `[ERR]=0` 一门不绿（r3200＝1・r9000＝2）。
- 🔴 **本票性质＝补门形，⛔ 补素材、⛔ 改生产逻辑**。红源在分类器与判据形状上，不在 knight 身上。

## 〇、硬前置（🔴 三条・缺一条即停手报我）

1. 开工前现读本票（本件）的 **md5-8／字节／LF／CR／mtime 五项齐**并报进交件 §〇（🔴 ⛔ 本票内不自印自己的面号＝㊓ 附条・自指无固定点）・权威引用号在我**随本票下发的那封判收电**（12-16 18:4x 投本窗・⛔ 更早任何一封都不算）里・**两号须一致**。
2. 现读起点面须＝`validate.gd a6a9b9da`／154,662／LF2,895・`assets.gd d2dd9e12`・`slug.gd 2cc73c10`・`game_main.gd b9a951ee`・`data.gd ac37e52d`・冻结表 `7b3403c0`。**不符 ⇒ ⛔ 开工，先报我**（说明有我未见的改动）。
3. 改前先快照到 `_tools/s48_promote/pre/`（append-only・⛔ 覆写既有 `bak_*` 面），并把新门腿日志落到 `_tools/s48_promote/logs/`（⛔ 覆盖 `trip__k64_*`・前缀自取 `fix__*`）。

## 一、五处改动（全在 `scripts/validate.gd`・行号会腐烂・以**句子**为准）

### 改点一（裁 C）＝P4b 的 remains 分类与正面门

- 定位串＝`const _AT_SUFFIX_WALK := "_walk.png"`（同段三枚后缀常量处）・分类段定位串＝`if s.ends_with(_AT_SUFFIX_WALK):` 起的那条 `for s in pngs:` 链・红项定位串＝`P4b 盘上基帧 png 不在 MONSTER_NAMES（隐形件＝零装载点或错名）：%s`・汇总定位串＝`[SMOKE-ATTACH] P4 png=%d base=%d walk=%d idle=%d die=%d orphans=%d 不在名单的基帧=%s`。
- 做四件事：
  1. 加 `const _AT_SUFFIX_REMAINS := "_remains.png"`（与三枚同族同段）・分类链加**第四支**把 remains 归入独立数组・**⛔ 不得让它落进 `base_pngs`**。
  2. **正面门（必做・⛔ 只做减法）**：逐枚 `X_remains.png` 断言 ① `X ∈ MONSTER_NAMES` ② 该家有 `[SMOKE-CELL] REMAIN|家=X` 行且 `判=OK`；任一不满足 ⇒ `Dev.err("attach", …)` 并计入本段红。**这条是新增判定，不是豁免**（豁免＝暗面・正面门＝把孤儿反查搬到附件上）。
  3. 汇总行追加两字段 `remains=%d・配OK=%d`（⛔ 用总数减一减顶替）。
  4. 若新增臂 ⇒ **`_AT_DECLARED` 随动**（现册 9）・自校验句 `Dev.check(checked == _AT_DECLARED, "attach", …)` 不动・交件须报新 `checked==declared` 原文。
- ⛔ 把 `knight_remains` 加进 `Data.MONSTER_NAMES` 或任何在册名册＝**新增映射＝越界**（我裁 C 明令 ⛔）。

### 改点二（裁 D）＝s43audio 步频门改形状

- 定位串＝`步频门真的在响：plays >= 3（实测 %d／行走 %.1f sim 秒／移动 %.1f sim 秒）`。
- 三条并列判据替换那一条绝对阈值：① `plays >= 1`；② `absi(plays - int(round(行走sim秒 / cycle秒))) <= 1`（`cycle=0.3333`・⛔ 写死第二个常数，从在册 `cycle` 那枚取值）；③ 既有 `hz_walk <= hz_ceiling` 原样不动。三行各自可红・汇总行须把 `行走sim秒`／`cycle`／`round(...) 预期步数` 打出来。
- 🔴 **⛔ 把阈值从 3 下调到 2**（只是把脆弱往后挪）・⛔ 把这条判据整块删掉・⛔ 改 `missing_hits`／`gap` 那些既有值。

### 改点三（裁 E）＝`rng测枚` 哨兵删除并改等式

- 定位串＝`if int(r["rng0"]) >= 0:`（其下一行是 `_res_scale["rng测枚"]` 自增）・臂定位串＝`⑪R8① 入画零 rng 足迹`。
- 做两件事：① 计数器改**无条件** +1（与 `枚` 同支・`_res_emit` 已用 `String(r["enter"]) == ""` 筛掉未入画行＝凡打印必已写原料）；② 臂⑪ 红条件由 `r8bad > 0 or sc_rng < 1` 改为 **`r8bad > 0 or sc_rng != sc_n`**。
- ⛔ 改 `R8①不符` 那比对的两侧字段・⛔ 换 `!= -1` 之类**新的值域哨兵**（要显式标志就加 `r["rng_done"]` 布尔，别拿 state 正负当哨兵）。

### 改点四（裁 G）＝64 代尺度零窗口臂（本票最有价值的一条）

- 挂载点＝cell 腿（定位串＝`[SMOKE-CELL] FAM|家=%s|格径集合={%s}|条带枚=%d|齐=%s%s` 所在段尾）・`_CELL_DECLARED` 现册 **7 ⇒ 随动**。
- 逐家（**从条带面现读格径的 64 代家**、⛔ 硬编码 `knight`）对每个用到该贴图的 variant id（⛔ 只取一家一个 id＝同家多 id 须逐一）打印并断言：
  ```
  [SMOKE-CELL] SCALE|家=<fam>|id=<id>|格径=<cell>|在册scale=<cfg>|系数=<f>|预期显示=<f>|等效px=<f>|对照32代=<f>|Δ=<f>|判=
  ```
  取值一律走**在册单一出处**＝`Assets.monster_display_scale(float(Data.ENEMIES[id].scale), cell)`・等效 px＝`cell * 预期显示`・对照＝`32 * cfg`。
- 硬线（红）：① **`|等效px − 对照32代| <= 0.5`**（超 ⇒ 补偿没生效）；② **存在 64 代家 ⇒ 系数档须含 `0.500`**（不含 ⇒ 本臂未真测）；③ `Δ` 须逐 id 打出来（⛔ 拿汇总顶）。
- 🔴 **⛔ 为这条杀怪／开新窗／进 `_DIE_IDS`／加素材／加 rng**＝纯函数直调即可（我 §四 裁 G 已把源码链坐实：`strip_cell` → `monster_frames` → `_display_cell` → `slug.gd:210`／`:257` → `game_main.gd:5654`）。
- 期望面值（我算的、你复现给我看）＝`knight` 行 `系数=0.500・预期显示=0.675・等效px=43.2・对照32代=43.2・Δ=0.0`；`hui_jin` 行（同家）`1.100 → 0.550 → 35.2 → 35.2 → 0.0`。**两行都到 ⇒ 这次升格的机制收益第一次有门证。**

### 改点五（裁 H ＋ §三 文案）＝尺度漂移拆两值・DUP 说明改字

- `家内漂移` 定位串＝`否（同家出现两种在册 scale／格径／显示 scale＝尺度不是逐家一个值）`・汇总定位串＝`[SMOKE-RESIDUE-SCALE] …・家内漂移家=%d`。
  改法＝该 `SCALE-FAM` 行补 `ids=<variant 清单>`・把 `家内一致` 拆成 **`跨id异尺=n・同id内漂移=m`**（`fam`＝贴图家、跨 id 异尺＝设计常态・**只有同 id 内漂移才是异常**）・汇总处 `家内漂移家` 换两枚计数。**⛔ 动 `data.gd` 任何 scale 数值。**
- DUP 说明定位串＝`说明=非相邻全等对=%d（只报不红・上限1）`。
  改法＝idle 支（永久只报＝我 §H368 裁 B）的说明文案改 `永久只报＝裁B・既成事实`、**删去"上限1"字样**；非 idle 支仍写 `上限1`。⛔ 动判定值（`adj>0` 红・`non>=2 且带≠idle` 红・原样）。

## 二、必须跑的门控（⛔ 交件里出现你没跑过的数）

1. 一趟窗、两尺串行（照 `_tools/s48_promote/trip_leg.sh` 形制・前缀 `fix__`）＝每腿先 `guard_instance.sh`、自有 APPDATA 沙箱、headless、`--quit-after 3200`＋`timeout 420`、`--quit-after 9000`＋`timeout 600`。
2. 环境变量逐字照旧＝`SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=$RULER`。
3. 六门（**㊞＝`problems=0` 与 `[ERR]=0` 必须分两行报、⛔ 互相顶替**）：`[SMOKE] validate problems=0`・**九段 `done` 全 `checked==declared` 且 `failed=0`**・`[ERR]` 行首计数＝**0**（本票的目的就是把它清到 0）・`ok=false`＝0・E1＝**`a67ff557`**（㊝ 口径・并交**逐行数组全等**比对）・`SMOKE_SEED` 钉住的断言行 churn。
4. 🔴 本票通过的定义＝**两腿 `[ERR]`=0 且九段 `failed=0`**。改点四的 `knight`＋`hui_jin` 两行未到 ⇒ 视为未交。
5. 静态腿（不占起窗）＝四件 `--check-only --script`・`fmt_check.py`（`%` 格式符 vs 实参）・**凡新增 `print` 串必过 `fmt_check`**（改点四／五各加了字段，这是最可能翻车处）。

## 三、禁止事项（🔴 逐条）

- ⛔ 动 `resources/texture/` 全目录・⛔ 动 `scene/` 全目录・⛔ 动 `data.gd` 任何数值・⛔ 动 `slug.gd`／`assets.gd`／`game_main.gd` 的**生产逻辑**（本票只准动 `validate.gd`）。
- ⛔ 把 knight／hui_jin 塞进 `_DIE_IDS` 凑面（我 §H376 裁 A・我的刀 §[7] 在盯）。
- ⛔ 为让 P4b 变绿而**注释掉断言、降低声明、或把 remains 类文件改名／挪目录**。
- ⛔ 自改判据而不报（你发现的口径问题一律先报我、我裁）。
- ⛔ 刷 `production/sprint-21/SPR21-FROZEN.md5`・⛔ `git commit`／`git push`・⛔ 动 `D:\大纲`・⛔ 动 `_tools/spr48_scene/`（我的刀）与 `knight_frame_criteria_v5_64.md`（720／715 由我改尺）。
- ⛔ 活窗（作者虽已开放屏面，纪律仍在：⛔ 两扇同开・⛔ 手工留窗・APPDATA 沙箱照旧）。

## 四、额度与候报清单

- 起窗额度＝**1 趟（两尺串行）**・另给 **返工 1 次**（只在本票五处自身翻车时用，⛔ 用来扩面）。
- 候报（我欠你的、本票顺带要收的）＝**§九 交件里那 4–8 条原文**（你上轮没交全的那批 `[SMOKE-*]` 行原文）・以及你 `patch_residue.py`（`84b15461`／19,654 B）里**已经落盘但票上没写**的改点清单（现读 `validate.gd` 与票面差集）。
- 交件必带＝① 五处逐条「定位串原文 ⇄ 改后原文」并列・② 九段 `done` 三元组原文・③ 两条 `[ERR]` 归零的证据（改前／改后同段对照）・④ 改点四两行面值・⑤ 新面 md5-8／字节／LF／CR／mtime 五件齐（`data.gd` 须逐字未漂移）。
