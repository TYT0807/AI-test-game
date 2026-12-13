# SPR47 实施单・器选页＋起始武器配装（编程侧落地单）

> 前置：设计已裁——`SPR47_设计实稿_器选页_v1.md`（裁②③）＋`SPR47_设计实稿_器选页_配装补充_v1.md`（作者裁「认・出实施单」）。行号均 2026-12-13 我现盘 `grep -n` 坐实；落地时以**句子锚**为准，行号腐烂不得作为改错处的理由。
> 批 9 锁档未定 ⇒ 本票**零美术面**：图标一律用既有 `Weapons.icon()`，锁定件剪影＝现有图标暗化呈现，⛔ 预产任何新图。

## 一、改动清单（五文件）

### 1. `scripts/game_state.gd`（存档面）
- `META_PATH := "user://meta.cfg"`（:34）体系内**追加式**新字段 `start_weapon`：`load_meta()`（:1031）读、`save_meta()`（:1188）写。
- 🔴 **读取侧核验**（配装补充稿 §二.2）：缺省／非法值／未解锁 ⇒ 回退 `"zhushan"`；核验走 `meta_content_unlocked("weapon", {"id": …})` **唯一真源**，⛔ 自抄解锁判断，⛔ 信文件值。
- 新增读取入口（命名自定，建议 `get_start_weapon()`），器选页与 start_run 共用这一个入口（单源）。

### 2. `scripts/game_main.gd`（注入面）
- `start_run()`（:1856）：run 起始读 `get_start_weapon()` 注入 player 槽 0。
- 🔴 `give_player_weapon()`（:6576）仍是唯一授予入口，**语义不动**；`random_unlocked()`／`DROP_POOL`／商店货架**一字不动**（配装补充稿 §五.1）。

### 3. `scripts/player.gd`（槽位面）
- :41 `var weapon_slots: Array = ["zhushan", ""]` 默认值**保留**（旧档／SMOKE 回退面），起始值改由 start_run 注入。
- 🔴 :373-386 槽位语义（槽 1 空先填槽 1…）**一字不动**。

### 4. `scripts/menu.gd`（器选页面）
- 新 page key（建议 `"weapon_pick"`），走 `show_page(page, back)`（:315）既有页系统，**不新增 CanvasLayer**。
- 主菜单增「器选」按钮，与现有按钮并列（:169-176 一带：深渊/印记/解锁/图鉴/设置）；返回 `show_page("weapon_pick", "main")`。
- 三层（配装补充稿＋v1 §三）：
  - 列表层：DEFS 序全法器；解锁态只读 `Weapons.unlocked_ids()`／`meta_content_unlocked`；**锁定件显名＋剪影（图标暗化）且无动作**（裁③）；
  - 详情层：kind 形态／dmg／interval／`ling_cost()`／`BOSS_WEAPON` 归属＋`surpass_note(id)`／`icon()`——全部既有静态函数，⛔ 新数据；
  - 「设为起手」动作：**仅已解锁件**；当前起手件带标记；动作只写 `start_weapon`（经 game_state 入口），⛔ 直写文件。
- 器纹（裁②）：仅存档字段位，**零视觉零呈现**。

### 5. `scripts/validate.gd`（机检面）
- 增检查两条：①解锁态单源（器选页/配装读取面⛔第二处解锁判断）；②`start_weapon` 非法/未解锁回退 zhushan。
- 断言措辞沿用在册范式（可证伪：给具体观测值）。

## 二、🔴 硬前置与停等条

> 二.3 为追录（2026-12-13・编程侧现盘挖出・主理人裁入单）：票面原文未提，落地必守。

0. **改前基线先行**（主理人 2026-12-13 批准）：动工前先跑一趟改前基线（`SMOKE=1`＋`SMOKE_SEED` 钉死＋`SMOKE_META_FINGERPRINT=1`＋进程级 APPDATA 隔离），取 E1／validate `problems=0`／C08・E04・E05 改前原值留盘。
1. **E1 指纹覆盖面先测**：meta 存档新增字段可能触碰 E1 指纹（开关 `SMOKE_META_FINGERPRINT=1`）。动工前先在改动态测一次 E1；**若新字段致指纹漂移 ⇒ 停等报我裁**，⛔ 擅自改断言。（编程侧预判 E1 实体＝`_smoke_fingerprint()` 只印 floor/rooms/kinds 不覆盖存档字段＝**推断**，仍须改前实测坐实，⛔ 拿推断当实测。）
2. **SMOKE 基线不变条**：器选页零 rng 消费；探针既有授予路径（独立 `give_player_weapon("zhushan")`）不走选择面；改后 SMOKE 汇总计数与改前逐字可比（`SMOKE_SEED` 钉死）。
3. **start_run 三锚点行序约束**（追录）：`game_main.gd` :8930 起探针运行时读自身源码钉住 start_run 体内行序——C08＝`_oath_grant()` 字面调用点全文件**恰 1 处**（:1895）；E04＝grant 行 > `_apply_sigil_contract()` 行（:1891）；E05＝grant 行 < `Game.run_seed = Game.rng.seed` 行（:1898）。⇒ `start_weapon` 注入可插行但**不得新增 `_oath_grant()` 字面量**、**⛔ 触 :1886-1898 seed 赋值段**、注入须零 rng（:1890 明文「只改起始状态、不改 rng 消耗顺序」）。回件须报选定注入落点。

## 三、必跑门控与环境变量

- `SMOKE=1`＋`SMOKE_SEED` 钉死；validate `problems=0`；每探针 `done checked=N declared=N`；`[ERR]`=0；`ok=false`=0；E1 指纹逐字不漂移（若 §二.1 触发停等条则以我裁定为准）。
- 改前 PRE 快照五件：`game_state.gd`／`player.gd`／`menu.gd`／`game_main.gd`／`validate.gd`（整文件字节快照＋md5）。
- 回件包：RUNLOG.md＋门控日志＋PRE 快照＋改后五件指纹。

## 四、回件纪律（同族前科在册）

- 🔴 非注释行**零反引号**（echo 双引号内命令替换前科两次，§H112 累犯记录）；SFX 版本隔离。
- 引擎自生成侧车（.uid／.import mtime）＝预期副作用如实录，⛔ 手写⛔删（§H112 裁④先例）。
- 回报 ≤500 字：五件改后指纹＋门控实测数＋PRE≡改后 cmp 结果（未动文件逐件证明）。

## 五、禁止事项

- ⛔ 改 `random_unlocked()`／`DROP_POOL`／商店货架语义。
- ⛔ 未经 `meta_content_unlocked` 核验即信存档值。
- ⛔ 新增 rng 消费／动 SMOKE 基线／擅改既有断言。
- ⛔ 预产新图标/剪影素材/器纹视觉（候批 9 锁档另票）。
- ⛔ git commit／push（批收官由我统一处置）。

## 六、我的核验面（判收时独立做，⛔ 采信自报）

1. 五件改后指纹＋PRE cmp；2. 门控日志亲跑复现（`problems=0`／`[ERR]`=0／E1 逐字）；3. **改档回退面**：伪造 `meta.cfg` `start_weapon`＝未解锁 id 与非法 id 两态，亲跑须回退 zhushan；4. 器选页目视（截图面走 `menu.start_game()` 前置纪律）。