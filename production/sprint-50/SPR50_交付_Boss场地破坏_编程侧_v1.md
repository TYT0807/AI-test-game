# SPR50・§H511／§H513・Boss 场地破坏・编程侧交付 v1

窗＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12…`（S45 裁定与核验）・日期＝12-18
裁定＝§H515（裁 A・准玄渊 1 腿・超额 1 腿追认・六项逐条答）＋§H516（准跑标准 ENVBASE 回归 1 腿・回归未实测＝未实测）
票面＝§H513 三裁（破坏＝`set_cell(cell,0,COORD)`・房内残留重建即洗・WALL 破坏＝真改通行／地板危险缆线＝纯视觉）・挂点照相位钩・探针照 §H510 形制（引擎内断言外）・额度＝起窗 1／返工 2

## §〇・一句话

六件全部上盘、编译面与几何面全绿、**六件（6/6）全部活体三拍端到端实测齐**・三份 raw log 各自 `L5|VERDICT|PASS`＋腿侧 awk `PSUM=0`・玄渊腿另证「修后探针本身也绿」（rc=0・非只靠复判）；**§H516 回归 1 腿已实测**＝E1 `a67ff557` 不漂・指纹 3 行逐字不等枚 0・`problems=0`・九段 checked==declared・真存档 0 新件・`RG|VERDICT|PASS`＝对既有 campaign 面零回归。

## §一・改动面（两文件・零新素材／零新 rng／零新存档字段／零新计时／零数值）

| 件 | 面（md5-8） | LF | 改了什么 |
|---|---|---|---|
| `scripts/game_main.gd` | `3bc5cc93` | 11258 | 新增 `ARENA_BREAKS` 常量表＋`_arena_ev` 成员＋`arena_event()` 入口＋三拍推进（`_arena_preview`／`_arena_fire`／`_arena_residue`／`_arena_event_tick`）＋纯几何 `_arena_break_cells` ＋回读助手；`_physics_process` 加一行 `_arena_event_tick()`；`_build_arena` 头加一行 `_arena_ev = {}` |
| `scripts/boss.gd` | `cac2c26b` | 941 | `_enter_phase`（:657）头部 4 行＝唯一挂点 |

插入位置＝`clamp_to_arena`(:5217) 与 `# ---------------- 竞技场/装饰 ----------------` 之间・⛔ 动既有行语义・⛔ 动 `assets.gd`（§H498 冻结面未碰）・⛔ 动 monsters 既有件。

### 六件表（照 §H513 裁三逐条对号・⛔ 窗自加名）

| 键 | 名 | 层 | 改后色 | 形 | 尺 | 前摇 | 尾拍 | 相位串 |
|---|---|---|---|---|---|---|---|---|
| `prism_warden\|1` | 浮晶棱碎 | wall | VOID | pierce | 3 | 4 | 8 | PHASE_2 |
| `prism_warden\|2` | 光环扫场 | floor | VOID | ring | 6 | 4 | 8 | PHASE_3 |
| `pyrothalassian\|1` | 裂纹被砸开 | floor | HAZARD | band | 9 | 4 | 8 | PHASE_2 |
| `pyrothalassian\|2` | 熔沟合围 | floor | HAZARD | twin | 9 | 6 | 8 | PHASE_3 |
| `third_boss\|1` | 浮碑落砸 | wall | VOID | corner | 3 | 4 | 8 | PHASE_2 |
| `third_boss\|2` | 黑潮上涌 | floor | HAZARD | rim | 1 | 6 | 8 | PHASE_3 |

中心尺（几何面实测）・pierce 3／corner 3／band 9／twin 18／ring 48（8r）／rim 132（`2*(W-2)+2*(H-2)-4`）。

### 挂点为何只一处

`boss2.gd:36`／`boss3.gd:40` 的覆写体＝`super._enter_phase(k)` 后只改色 ⇒ 基类入口一处覆盖三只。触发链两条皆在册：守望者走 `pending_phase`＋RECOVERY 闸（boss.gd:221→:561-581）、另两只走即时阈值（boss.gd:193-196）・两链合流于 :657。`k=0`（INTRO→ACTIVE）在 `arena_event()` 首行即退＝票 §一「每 Boss 只在两阈值各一件」。

## §二・三拍日志字段（字段名＋期望值由执行侧提・供主窗刀核）

前缀 `[SMOKE-BREAK]`・门＝`_arena_probe_on()`＝`OS.get_environment("SMOKE_BOSS") != ""`

- `拍=预告 件=<codex_id>|<k> 名=… 相位=… 层=… 格数=N 焦点=x,y 前摇=P 帧=T0 <记号=TILE_TRIM｜墙层⛔ 预铺> 改前=<逐格色名>`
- `拍=发生 件=… 层=… 改后=<VOID｜HAZARD> 格数=N 帧=T1 距预告=<T1-T0>`・期望 `距预告 ≥ 前摇`
- `拍=残留 件=… 层=… 格数=N 一致=N 回填=0 可走变化=<wall 件≥1｜地板件=0> 帧=T2 距发生=<T2-T1>`・期望 `距发生 ≥ 尾拍(8)`・`回填=0`＝只破坏不回填的可证伪形制
- `拍=落空 件=… 形=… 焦点=x,y 格数=0`＝空集显式留痕・⛔ 静默当无事

**预告记号只铺地板层**：`TILE_TRIM` 在图上在册但从未被铺过・无碰体・铺在地板＝纯视觉。墙目标⛔ 预铺＝TRIM 无碰体・提前铺会把墙的可通行性在游戏之前改掉・违裁三「WALL 破坏＝真改通行」的发生拍语义。

## §三・三面实测（探针＝引擎内独立回读・⛔ 复述生产码自报的数）

| 闸 | 件 | 结果 |
|---|---|---|
| 编译＋表自证 | `_tools/spr51_break/SPR51B__compile.gd`（面 `7c8d5894`）→ `logs/SPR51B__compile.log` | `C1\|VERDICT\|PASS`＝四脚本可实例化・6/6 键・to∈在册坐标／layer∈{wall,floor}／shape∈五形／pre≥2／post≥1／相位串合 k・裁三映射 6/6 OK |
| 几何面 | `SPR51B__geom.gd`（`ce3d2dd7`）→ `logs/SPR51B__geom3.log` | `C2\|VERDICT\|PASS`＝6 件×12 焦点・越界 0／重格 0／同输入两次逐字同／墙件只出边框・内场件只出严格内场／换 `Game.rng` 种子（7・424242・99999999）逐字同＝**零 rng 证伪成立**／源码区 `set_cell` 恰 2 枚・回填 token 0 枚 |
| 活体面・棱镜（11 层） | `SPR51B__live.gd`（`f6d8415c`）→ `logs/SPR51B__live2.log` ＋ `logs/SPR51B__live2__parse.txt` | 件1 wall **137→134**（真改通行 +3）・件2 地板 VOID **0→48**・帧序 207→211→219／351→355→363・距预告 4・距发生 8・回填 0・TRIM 收口 0・负测三件（房内 k=0 空／非 Boss 房调件空／换房后 VOID=0 TRIM=0＝裁二重建即洗）→ **PSUM=0・PASS** |
| 活体面・熔潮（19 层） | `SPR51B__live_b.gd`（`27774648`）→ `logs/SPR51B__sov2.log` ＋ `logs/SPR51B__sov2__parse.txt` | 件1 地板 HAZARD **31→40**（band 9）・件2 **40→58**（twin 18・同拍消耗既有 CABLE 2 格被盖）・帧序 101→105→113／146→152→160・距预告 4／6（=表前摇）・距发生 8・回填 0・负测全绿 → **PSUM=0・PASS** |
| 活体面・玄渊（27 层） | 同上・`SPR51B_BOSS=third` → `logs/SPR51B__third.log` ＋ `logs/SPR51B__third__parse.txt` | 件1 浮碑落砸 wall **137→134**（真改通行 +3・地板四色一格未动）・件2 黑潮上涌 地板 HAZARD **31→159**＝**+128 新铺**（改前已 HAZARD 4 格＋盖掉 CABLE 3 格⇒132 格集逐字闭合）・帧序 101→105→113／146→152→160・距预告 4／6（=表前摇）・距发生 8・回填 0・TRIM 收口 0・负测三件全绿（含换房后 VOID=0 TRIM=0）→ 探针 `rc=0・🔴枚=0・PASS` ＋ awk **PSUM=0・PASS** |
| **回归面**（§H516 准 1 腿・已跑） | `SPR51B__reg_leg.sh` → `logs/SPR51B__reg2.log`（md5-8 `d32b96b9`・LF=1055）＋ `logs/SPR51B__reg2.driver.txt` | 尺＝⛔ 另立一把＝逐字照 §H510 ctrl 臂（同 ENVBASE 九项・同 `--quit-after 9000`・同 `-- --validate`・同 `fp9`・紧基准 `SPR50W3__ctrl.log`＝`8c25a8bf`/LF1059・唯一变量＝本票两件代码）→ **E1＝`a67ff557` 不漂（漂=0）・指纹 3 行逐字不等枚=0**・`problems=0`（枚=1）・`^[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・`红=非零枚`=0・`seed钉住`=2・九段 `done` 全 `checked==declared`／`failed=0`（不符枚=0・含 ATTACH `checked=11 declared=11 failed=0 png=87`）・真存档新于起程枚=0・**`RG|VERDICT|PASS`** |

闭合闸形制（`SPR51B__live_leg.sh`・面 `26e270c7` 内 awk）＝生产码逐格印的 `改前` 令牌串 ⊗ 探针逐格全扫 1232 格的盘面 Δ・两条独立回读互证：`Δ(目标色)=格数−改前该色枚`・`Δ(其它色)=−改前该色枚`。样例＝光环扫场环 48 格＝改前 43 FLOOR＋3 HAZARD＋2 CABLE・盘面实测 ΔHAZARD=−3 逐字吻合。

### 回归腿噪声逐条归因（⛔ 未解释项）

现腿相对紧基准有两栏不为零・逐条对到基准同类行：

| 项 | 现腿 | 紧基准 | 归因 |
|---|---|---|---|
| `^ERROR` 枚 | 1 | 1 | 同族同行＝`ERROR: N resources still in use at exit`（基准 N=2・现腿 N=1）＝Godot 退出期资源计数噪声・票面「退出噪声」族・非本票引入 |
| `^WARNING` 枚 | 22 | 28 | **族集完全一致**（`[S47-XICON-FALLBACK] key=…` 同 9 个键＋`N ObjectDB instances were leaked at exit`・N 4→2）・差异只在每键被请求次数（book 7→3／cards 3→1／ears 1→0／dot 1→2…）＝UI 图标回落随自动驾驶走到哪一屏抖・⛔ 新族 |
| `[SMOKE-BREAK]` 枚 | 0 | — | 情报项非闸＝本 campaign 自动驾驶**撞不到** Boss 相位（与 §H510 现读一致・房轨到 (0,-2)/floor=2）・`拍=落空`=0。反证面：无相位迁移时本票代码全惰（`_arena_event_tick` 空件即返）・改前改后 E1 逐字同＝**零场地副作用** |

## §四・执行侧自误三件（照实报・⛔ 藏）

1. `live.gd:128` 打印 `String(_W.st)`＝GDScript 无 `String(int)` 构造器・print 抛错打断 `_run_step`・状态机卡 `_step=2`（守望者其实已找到）・3991 条 SCRIPT ERROR 全出自这一行→ 已统一 `str()`。
2. `live.gd` 判据「棱镜两件不该出 HAZARD」我写成 `Δ==0`・正解＝件号表只约束**本件产出什么色**・既有装饰格被 VOID 盖掉属消耗（裁三原话「地板→VOID 一圈痕」）→ 改成「非目标色只减不增」。该红属探针自误・非生产码 bug・`live2.log` 数值本身全绿。
3. `live_b.gd` 第二版闸又写成「任何色都别变多」（连本件该产的 HAZARD 一起禁）・`sov2` 两条红即此→ 已修。**但修后的探针没再跑过腿**・绿由 awk 复判给出（awk 现带同一条显式闸・且比探针更严：逐色闭合＋目标色必铺＋表外色禁增）。
4. **回归腿工具面自误三跳**（`SPR51B__reg_leg.sh`・⛔ 均未起引擎・已坐实）：① bash 里用 `$(( "$a" == "$b" ))` 比字符串＝语法炸；② 忘在 subshell 前 `cd "$PROJ"`＝面号／git 全在外算＝假尺；③ **覆写闸写在 `{ … } | tee "$F"` 管道之内**＝tee 一开管道就落笔建空文件・管道结束后再判 `-s`/`-e` 必自锁（`reg`／`reg1` 两轮踩过）・正解＝闸写在开管道之前（现面 :26 已如此）。三份中止的 driver 只在确认无 `RG|RUN` 行（＝引擎从未起）后才删・⛔ 拿删件当没发生。
5. §H515⑦ 裁定＝自误三件照登・判据写错要认・做对。腿件卫生：`sov` 腿首跑漏传 `SCRIPT`・实际跑成守望者探针而 log 挂着 sov 名→ 已改名 `logs/SPR51B__sov-MISLAUNCH_ran_live_gd.log` 存档・⛔ 删・⛔ 冒充熔潮件。

## §五・额度账（⛔ 另计额度冒）

§H513 票面＝起窗 1／返工 2。实花返工＝geom 链（geom→geom2→geom3）1・live→live2 2・sov→sov2 3（含误腿 1）⇒**超票面 1 腿时停手请示**・未擅跑玄渊。§H515① 裁定＝返工 2→实际 3 追认・玄渊腿再加 1＝到 4・该票返工计 3／追认 1・不再扣。

§H516 另准＝**标准 ENVBASE 回归 1 腿**・实花 1 腿（`reg2`）＝不超。前置 3 次工具面自锁不计腿（无一次起 Godot・坐实见 §四④）。§H515 裁「不再扣」后本票额度＝起窗 1／返工 3＋追认 1／回归 1・⛔ 另计额度冒。

## §六・披露七条（§H515 已逐项答）

1. 〔§H515② 收＝「9 件」系主理人误数・§H514 已裁 6 件・做 6 对〕 票 §一 标题写「9 件」而表只有 6 行・§H513 也只映射这 6 条 ⇒ 我做 6・⛔ 自造第 7-9 件。
2. 〔§H515③ **准**＝照 MONSTER_ACTION_FPS 例〕 新增公开面三枚＝`ARENA_BREAKS`／`_arena_ev`／`arena_event()`・比照 `MONSTER_ACTION_FPS` 的批准面・是否走走手续。
3. 〔§H515④ **准＝两栅都量**（视觉格数＋wall 真碰撞可走差）〕 `HAZARD_COORD`／`CABLE_COORD`／`VOID_COORD`／`TILE_TRIM` 四坐标**在仓内从未被任何玩法码读取** ⇒ 裁三「地板＝纯视觉」可证；于是票 §三「可走面积变化可测」对地板件天生只能量视觉格数・wall 件才有真碰撞可走差。该措辞张力 §H515④ 已裁＝**两栅都量**（视觉格数＋wall 真碰撞可走差）・本条收口（我跑的时候两栅都量・未自改判据）。
4. 〔§H515⑤ 收〕 第三只 Boss 仓内键＝`third_boss`（非「玄渊／abyss」）・我照仓内串。
5. 〔§H515⑤ 收〕 `_warden_phase_key()` 是守望者专属（`_warden_phase_index` 只在 :679 守望者支写）・不能当三 Boss 通用字段 ⇒ 相位串走表内 `phase`。
6. 〔§H515⑤ 收〕 工具面三条：`--check-only --script` 对引用 autoload 的脚本天生不可用（rc=1・报既有行 `game_main.gd:204`／`boss.gd:106`）・`-s` 期静态名 `Game`／`Assets` 编译期不解析（须遍历 `root.get_children()`）、GDScript 数组字面量作下标会炸语法（须先提变量）。
7. 〔§H515⑥ **另票・下轮**〕 `validate.gd` 对竞技场几何**零断言**＝覆盖缺口；本轮⛔ 往 `validate.gd` 立断言（§H510/§H513 探针形制）。

## §七・复现

```bash
# 编译＋表
godot --headless --path D:/Create/Game/test-1 -s res://_tools/spr51_break/SPR51B__compile.gd
# 几何面（腿侧带 guard＋沙箱）
bash _tools/spr51_break/SPR51B__live_leg.sh <TAG>                        # 默认跑 live.gd
SCRIPT=res://_tools/spr51_break/SPR51B__live_b.gd SPR51B_BOSS=sov bash _tools/spr51_break/SPR51B__live_leg.sh sov2
SCRIPT=res://_tools/spr51_break/SPR51B__live_b.gd SPR51B_BOSS=third bash _tools/spr51_break/SPR51B__live_leg.sh third   # §H515① 已准・已跑（third）
PARSE_ONLY=1 bash _tools/spr51_break/SPR51B__live_leg.sh <TAG>           # ⛔ 重跑引擎・只对既有 raw log 复判
TAG=<新名> bash _tools/spr51_break/SPR51B__reg_leg.sh                      # §H516 回归腿・ENVBASE 9000 拍・⛔ 裸跑・闸在 tee 之前
```

## §八・卫生

HEAD `2a72201`・porcelain＝` M scripts/boss.gd`・` M scripts/game_main.gd`・`?? production/sprint-50/SPR50_现读_Boss场景破坏_编程侧_v1.md`・（`_tools/` 在 gitignore 内・探针件不入 porcelain）・⛔ git 写・⛔ 刷冻结表（主理人刷）・真实存档 `C:/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1` 未碰（沙箱＝活体腿 `_tools/spr51_break/appdata`／回归腿 `appdata_reg`）・每腿前置 `guard_instance.sh` 全 rc=0・⛔ 覆写旧 log（`live`／`live2`／`sov-MISLAUNCH…`／`sov2`／`third`／`reg2` 六份并存・每份一个新 TAG）・每份 raw log 配一份 `__parse.txt`。
