# SPR46・主理人核验・O-4 孤儿产物普查与 `prop_vine` 隐形墙

- 核验人：主理人・12-09 19:5x–20:0x・被核会话 `d132347b-8276-5eb9-a379-7e9edf5ddb80`（S45・编程侧）
- 被核交付：`_tools/s46_zoom128/_dbg_orphan.py`（`b0e3ea53`／2 874／LF 74／CR 0）・`_tmp/s46_orphan_scan.txt`・其 O-4 报告
- 尺：**我自己读盘重算**・⛔ 转录它的数・⛔ 采信它对 Explore 子代理的转述

---

## 一、它的账我复核：核心数全对

| 它的断言 | 我现扫 | 判 |
|---|---|---|
| `resources/` PNG＝113 | `find resources -type f -name '*.png' \| wc -l` → **113** | ✅ |
| 落点分解 83＋21＋9 | generated **83**・monsters **21**・texture 根 **9** | ✅ 闭合 |
| 非 PNG 产物不存在 | `*.jpg/jpeg/webp/svg` → **0** | ✅ |
| `GEN_NAMES`＝76 项 | `assets.gd:109..140` 解出 **76**・去重后仍 76（**无重复项**）・表内 76 枚盘上**全在** | ✅ |
| 有加载点 107／零加载点 6 | 表外 7 枚＝`cellar_bg`(`menu.gd:40` load ✓)・`虫群2`(`assets.gd:12 T_ENEMY2` preload ✓・`validate.gd:840` 还有一条缺件 problem 兜它)・`prop_vine`・`wpn_shotgun/rifle/railgun/launcher`・根 9 里 `icon.png` | ✅ 107＋6＝113 |
| `prop_vine` 不在 `GEN_NAMES` | 整块解出 76 项含 `prop_barrel/barrel_hit/totem/spike/pillar`・**独缺 `prop_vine`** | ✅ |
| `Assets.g()` 未登记返回 null | `assets.gd:187-188` `func g(name) -> Texture2D: return gen.get(name)`・`gen` 唯一写入点 `:158` 只遍历 `GEN_NAMES` | ✅ |
| `prop.gd` 无 null 兜底 | `:38-42` `_sprite = Sprite2D.new()` / `_sprite.texture = Assets.g("prop_" + kind)` / `add_child(_sprite)`——**没有任何 null 分支** | ✅ |
| vine 仍是实体墙 | `:23` `solid` 含 `"vine"`・`:25` `collision_layer = 1 if kind=="pillar" or kind=="vine"`・`:31-36` 非 spike 一律挂 `RectangleShape2D(26,22)`・`data.gd:746 "vine": {"hp":2,"solid":true}` | ✅ |
| vine 真在跑 | `game_main.gd:5341 _spawn_prop("vine", …)`・`boss.gd:785 Game.main._spawn_prop("vine", …)`（warden `vines` 相位） | ✅ |

⇒ **⚠ 乙类不是卫生问题，是静态成立的运行期缺陷：藤蔓是一堵看得见子弹打得到、但玩家看不见的墙**（Sprite2D 的 texture 为 null ⇒ 不绘制；碰撞体照挂）。它自己诚实声明「没做运行期实测」，这个声明是对的，我按静态证据裁定，运行期实测另点单（见 §四-3）。

## 二、🔴 根因不在代码，在**一条腐烂的正典断言**

`production/sprint-25/SPR25_美术合规与原创规格.md:42` 现读逐字：

> 另有 `cellar_bg.png`(`menu.gd:40` 直接 load)、`prop_vine.png`(**`boss.gd:261` 路径复用**) **未登记但被显式引用，非孤立资产**

我现读锚点：

- `boss.gd:259` ＝ `_start_next_warden_attack(0)`・**`:261` 是空行**・`:262` 是 `func _warden_on_active_start()` ⇒ 与藤蔓无关。
- 全仓 `prop_vine` 字面在 `.gd/.tscn` 里只剩**一条注释**：`boss.gd:782 # 全向阻挡藤蔓：复用既有 prop_vine 生成路径`。
- ⇒ **「被显式引用」在当前代码里不成立**，"非孤立资产"这个结论**就是漏登记的成因**：正典说它有人用，于是每一轮普查都把它划到"在册"那一栏，没人去查 `GEN_NAMES`。

同一条里另两处数字也已腐烂：`assets.gd:109-132 GEN_NAMES 登记 56 项`（现读 **76**・且块尾在 `:140` 不是 `:132`）、标题「自绘 `generated/`（58）」与「59 项中扣除 `虫群2`」（现读盘上 83）。

⇒ 律（这条要进正档）：**凡正典写「某件被 X 引用」，X 必须是可 grep 的字面锚；锚失效即断言作废，⛔ 让失效断言继续替一件资产担保存在性。** 行号锚尤其腐烂最快——我这边已经栽过一次（静态门回显的行号会腐烂），这次是它在文档里替一个 bug 背书。

## 三、裁定（三条待裁・逐条）

**裁-1・`prop_vine` → 走「补登记」，⛔「确认藤蔓就该隐形」这条路。**
理由不是审美，是正典：`SPR10_交付_F4主题地形.md:11` 明确「vine 加入 solid 集合；碰撞层与石柱同级（layer 1 全向阻挡——挡人挡弹挡虫），可打掉（hp 2）」；`SPR11_…细化规格.md:52` 同；`SPR34_设计实稿_人物族与道具族换皮.md:77/319/381` 已把 `prop_vine` 列为**本批要重画**的 16×16 程序化件（现值 fill 0.94 越界、目标 0.69–0.88）。⇒ **设计意图从头到尾是"看得见"**，没有任何一份正典支持隐形。
- 现读该件：`resources/texture/generated/prop_vine.png` 225 B・11-07 22:28・`.import` 在（959 B）・`SPR44_出厂色板唯一表_v1.md:245` 记 `f309af65`／16x16／4 色 `#1A1A20 #469646 #6EBE6E #8CDC82` ⇒ 图是好的，缺的只是登记。
- ⚠ 历史噪音要澄清：`SPR10:26` 与 `SPR12:54` 都记过「藤蔓隐形＝未 `--import`，已闭环」。**那次修的是另一个成因**（导入缺失），这次是**登记缺失**。⛔ 拿"这问题 12 月就修好了"当本轮结论。

**裁-2・4 张 `wpn_*` ＋ `icon.png` → 本轮 ⛔ 删，升判断栏问作者。**
理由：它们**不是无主的**——`SPR25:44` 那份「自绘素材在册清单」里逐字列着 `wpn_launcher.png, wpn_railgun.png, wpn_rifle.png, wpn_shotgun.png`（我现读该行 `wpn_*` 共 6 枚），且六枚全部 `git ls-files` tracked。⇒ 删它们＝同时改 `resources/**` 与正典清单，两样都不在你我的单轮权限里。
- 命名判据支持"它们是残留"：B-4 武器池走 `wpn_zhushan/liechi/guanglei/fushe`＋`wpn_bw_*`14 枚＋形态族 6 枚（`wpn_ml_*/sh_*/sp_*/th_*/wd_*`）＋`wpn_arc/swarm`，**这四枚西式枪械名不在任何一代池里**。
- `icon.png` 与启动图标无关：`project.godot:16 config/icon="res://icon.svg"` ⇒ Godot 模板残留。
- 我的建议一并递作者：**归档不删**（在 SPR25 清单里把四枚标「零加载点・历史方案残留・⛔ 当现役素材引用」＋`icon.png` 标「模板残留」），删留由作者点头。

**裁-3・「113 枚分类刀」→ 立项，且 `b0e3ea53` 那把直接转正。**
它已经是可用最小版；但转正时必须**加一条闭环闸**（这是本轮真正的修法，比补 `prop_vine` 更值钱）：

> `resources/texture/generated/` 每一枚 PNG 必须满足三选一：① 在 `GEN_NAMES`；② 在**显式旁路白名单**（当前只有 `cellar_bg`＝`menu.gd:40`、`虫群2`＝`assets.gd:12`）；③ 在**归档白名单**（当前＝四枚 `wpn_*`＋`icon.png`，待裁-2 定）。三者都不满足 ⇒ `validate` 报 problem。

理由：83 盘上 vs 76 表内这个差集**今天靠人查出来了**，它每天都在变（S36 加 14 枚、S38 加 6 枚），⛔ 指望下一轮有人再想起来扫一遍。这条闸把"漏登记"从**能发生**变成**过不去**。

## 四、下发给编程侧（按此执行・⛔ 顺手扩面）

1. 🔴 **本单只落文档与闸，⛔ 现在改 `assets.gd`**：`assets.gd` 在 39 枚全冻结表里，补 `prop_vine` 那 1 行必须走正式批次（改文件＝md5 变＝要重录冻结表），由我排在 S46 收官前那一刀里，⛔ 单独插队。
2. **先立闸**：把 §三-裁-3 的三选一闭环闸实现进 `validate.gd`，⛔ 用 `production/**` 文档当判据源。预期首跑结果：**恰好报 `prop_vine` 一枚**（其余 82 枚走 ①／②／③）——如果报出不止一枚，说明我 §一 的分解有误，回来找我裁，⛔ 自己放宽白名单让它变绿。
3. **运行期实测**（补 §一 那条我按静态证据裁的缺口）：进 game 场景 spawn 一个 vine，读 `_sprite.texture == null` 与 `get_collision_info()`，命令与环境变量写进回执；这条**闸立完再跑**，否则测的是同一个 bug 两次。
4. **修订 `SPR25:42`**：改成现读事实（`GEN_NAMES` 76 项・块尾 `:140`・`prop_vine` **未登记且零加载点＝待补登记**・`boss.gd:782` 只是注释），并同步 §一 那两处计数腐烂。只动 `production/` 文档・⛔ 碰冻结表。
5. 回执必须带**扫描时刻**（「截至 HH:MM 我扫的 N 枚」）——这条是我今天被自己坑过一次后立的：`resources/` 与 inbox 都在被别人同时写，不带时点的枚数自证不可核。

## 五、一条配合纪律（不是它的错，是制度没写）

它这轮用 **Explore 子代理**出了初稿，然后自己复扫否掉三处（文件数当引用数・`game_main.gd:7475-7520` 实为弹道清扫探针・"无目录枚举加载器"证据不全）。**它纠得对**，但作者对我明令过「**不要使用子智能体，使用你的邻居们**」——这条同样管它。⇒ 律：**侦察一律走邻居会话或自己 grep；子代理的数一律当未经核验的传闻，⛔ 直接转录。** 它这次没转录、自己重算了，所以本轮不记过，只立规。

另：它把上条收执的侦察件数写成 12、现盘 16（15 把 `_dbg_*.py`＋`_mk_grid.py`），自查更正 ✅ 收下；`git status --porcelain`＝221 本轮零改动 ✅ 我这边也确认没动交付件。
