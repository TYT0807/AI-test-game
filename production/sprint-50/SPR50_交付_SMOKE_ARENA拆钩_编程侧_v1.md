# SPR50・§H525②・SMOKE_ARENA 拆钩（场地探针门另立 env）＋默认节奏复量・编程侧交付 v1

窗＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-18
电令逐字＝§H525②「SMOKE_ARENA 裁：现读 game_main.gd:5489 `_arena_probe_on()` 复用 SMOKE_BOSS（与火力提速一字两用）→ **另立新 env `SMOKE_ARENA`**（⛔ 再复用 SMOKE_BOSS）；且拍数类判据**须在默认节奏复量 1 腿**。」

## §〇・一句话

挂点已拆（`game_main.gd` 两行・**同行替换・LF 11258 不动**・新面 `69b30ea7`）・默认节奏 **1 腿已实测＝PASS**（`SPR51B__pace1.log`・腿侧 awk `PSUM=0`・`rc=0`・探针自报 `🔴枚=0`）・两件三拍拍数与 §H513 加速跑**逐字同**（帧序 101→105→113／146→152→160・距预告 4／6＝表内前摇・距发生 8／8）＝**拍数判据不靠火力×5**・⚠ 新面下的标准 ENVBASE 回归（E1 `a67ff557`）＝**未实测**（§五）・冻结表 `:18` 仍钉 `3bc5cc93`＝**候九取**。

## §一・改动面（一文件两行・⛔ 动 boss.gd／validate.gd／assets.gd）

| 件 | 行 | 改前 | 改后 |
|---|---|---|---|
| `scripts/game_main.gd` | `:5489` | `return OS.get_environment("SMOKE_BOSS") != ""` | `return OS.get_environment("SMOKE_ARENA") != ""  # §H525②・⛔ 复用 SMOKE_BOSS（那枚还驱动 :381 火力×5 提速＝与拍数判据一字两用）` |
| `scripts/game_main.gd` | `:5447` | `## 只读面：…・仅 SMOKE_BOSS 门内调用…` | 同句 `SMOKE_BOSS → SMOKE_ARENA`（注释与闸同步・⛔ 留陈旧注释） |

- 面＝`3bc5cc93` → **`69b30ea7`**・LF **11258 不变**（两枚都是行内替换 ⇒ 下游 `章:行号` 指针不烂）・字节 573,484 → 573,596（+112）。
- 消费面四处调用点不动＝`:5271`（`before` 回读）・`:5282`／`:5303`／`:5326`（三拍印行）・`_arena_probe_on()` 定义 `:5488`。
- **`SMOKE_BOSS` 现读残留（改后全仓）**＝`game_main.gd:380-381`（火力×5 提速・本单 ⛔ 动它）・`boss.gd:140`／`:675`／`:715` 三处**逐条现读＝全是 `print("[SMOKE-BOSS] …")` 情报行・无一处改状态或节奏** ⇒ 拆钩后 Boss 相位链与三拍推进不受影响（此为本单 §二 复量能拿 sov2 当对照的前提）。

## §二・默认节奏 1 腿实测（§H525② 授权额度＝1・实花 1）

跑法＝`PACE=default SCRIPT=res://_tools/spr51_break/SPR51B__live_b.gd SPR51B_BOSS=sov bash _tools/spr51_break/SPR51B__live_leg.sh pace1`
env 现读＝`SMOKE=1 SMOKE_SEED=12345 SMOKE_ARENA=1`・**⛔ 无 `SMOKE_BOSS`**（＝默认节奏）・沙箱 `APPDATA=_tools/spr51_break/appdata`・前置 `guard_instance.sh` rc=0。

| 件 | 三拍 | 帧序 | 距预告（须≥表内 pre） | 距发生（须≥8） | 格数 | 改前枚和 | 回填 | 可走变化 | 逐色闭合 |
|---|---|---|---|---|---|---|---|---|---|
| `pyrothalassian\|1` 裂纹被砸开 | 预告/发生/残留 各 1 | 101→105→113 | **4** ≥ 4 | **8** | 9 | 9 | 0 | 0（地板件＝纯视觉） | T |
| `pyrothalassian\|2` 熔沟合围 | 预告/发生/残留 各 1 | 146→152→160 | **6** ≥ 6 | **8** | 18 | 18 | 0 | 0 | T |

- 收口＝`L5|PARSE|SUM|件=2 盘快照=4 🔴=0`・`PSUM=0`・`VERDICT=PASS・rc=0`・`拍=落空` 枚=0・探针自报 `L5|SUM|物理帧=198・🔴枚=0`＋`L5|VERDICT|PASS`。
- 负测同腿三件在新钩下全绿＝INTRO 后 ACTIVE 期 `_arena_ev` 空=true・非 Boss 房（`kind2=combat`）调件后空=true・换房后 `VOID=0 TRIM=0`（裁二「重建即洗」）・wall=131。
- 前摇档位覆盖＝pyro 两件一次跑齐表内**两个不同 pre 值（4 与 6）**・另四件（prism 4/4・third 4/6）走同一条 `_arena_event_tick` 物理帧计数・未在新钩下重跑（⛔ 谎称全覆盖・见 §五）。

## §三・与 §H513 加速跑的逐字对照（⛔ 另立一把尺＝同 `live_leg` awk・只换 env）

`diff`（`SPR51B__sov2.log` vs `SPR51B__pace1.log`）全文差异只四族・逐条归因：

| 族 | sov2 | pace1 | 归因 |
|---|---|---|---|
| `[SMOKE-BOSS]`（精确串） | 4 枚（warden spawn 1＋phase enter 3） | **0 枚** | 三处 print 仍挂 `SMOKE_BOSS`＝本腿没带该 env・**这行零枚正是「默认节奏真生效」的自证** |
| `[SMOKE-BOSS2]` | 1 | 1 | 该 print 无门（sovereign 换 Boss 情报）・两腿同 |
| `[SMOKE-BREAK]` | 6 | 6 | **件侧三拍逐字同**・`L5|盘|` 四快照（基准/件1后/件2后/换房后）含帧号 100/145/190/198 与 wall/VOID/HAZARD/CABLE/TRIM 计数**逐字等值** |
| `[SMOKE] t=4.6` vs `t=4.7` | — | — | 墙钟秒行・情报项非闸（默认节奏慢 0.1 s＝与「火力×5 不改物理帧计数」一致） |
| sov2 尾部 `L5|🔴|` 2 枚＋`VERDICT|FAIL`＋退出噪声 4 行 | 有 | 无 | 两条红＝§H515⑦ 已登记的**探针自误闸**（当时面已不在盘）・pace1 用现面 `27774648` 跑＝探针自报绿；退出噪声（`4 ObjectDB leaked`／`2 resources still in use`）＝引擎收尾计数族・在本腿未出现＝非新增亦非判据 |

⇒ 结论＝**拍数类判据（距预告／距发生／帧序）与 `SMOKE_BOSS` 火力提速无关**・拆钩后场地门自成一档。

## §四・顺带补实一件旧欠（§H515⑦／交付 v1 §四③）

§四③ 曾自陈「修后的探针没再跑过腿・绿由 awk 复判给出」。pace1 是修后现面 `SPR51B__live_b.gd 27774648` 的**第一次真实起腿**＝该条欠账补实（raw 里 `L5|SUM|🔴枚=0`＋`L5|VERDICT|PASS`・⛔ 只靠复判）。
⚠ 同时自陈一处出处不精确：交付 v1 §三 熔潮行记面 `27774648` 配 `sov2` log・而 sov2 raw 里两条红的字面（`产出了件号表没有的色`）在现面**已不存在**＝sov2 实由修前面号产出・我在 §三 把「现面」当「产出面」记了（照铁律③ ⛔ 回改旧文・订正登此）。

## §五・未实测与候裁（⛔ 预判当绿）

1. 🔴 **标准 ENVBASE 回归（9000 拍・E1 `a67ff557`）在新面 `69b30ea7` 下＝未实测**・本单 ⛔ 擅自起腿（§H516 的回归额度已花在 `reg2`・那是 `3bc5cc93` 面）。要钉这条＝请裁 1 腿・`_tools/spr51_break/SPR51B__reg_leg.sh` 面钉已更新为 `69b30ea7`（面 `b5451640`）・授权后即可跑。
2. 🔴 **冻结表 `production/sprint-21/SPR21-FROZEN.md5:18` 仍钉 `3bc5cc932db25d1addcfb99bec8017d3`**・现面已漂＝**候主理人九取**（⛔ 本窗刷表）。腿侧把表里的串现读出来自证漂＝`SPR52A__leg.sh` 新增 `S52A|TBL|表钉 game_main=3bc5cc93・现面=69b30ea7・合=N＝§H525② 已裁漂・候九取`。
3. 另四件（prism｜1・2／third｜1・2）在新钩下的活体复量＝未跑・需 2 腿（一 Boss 一腿）・候裁。
4. `SPR51B__live_leg.sh` 现面 `91aa56fd`＝新增 `PACE` 开关（`smoke` 缺省＝与旧三份 log 同尺／`default`＝⛔ SMOKE_BOSS＋SMOKE_ARENA=1）・awk 判据 ⛔ 未动一字。

## §六・卫生与自误（⛔ 未解释项）

- ⛔ git 写・⛔ 刷冻结表・⛔ 动 `assets.gd`／`validate.gd`（现面 `ccd34a3a`／`8f91886b` 未碰）・⛔ 铺枪・⛔ 叠跑（每腿先 guard）・⛔ 覆写旧 log（`pace1` 新名・`sov2`／`third`／`live2`／`reg2` 并存）。
- 真存档检查＝`find C:/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1 -type f -newermt 20:47:00` **枚=0**（pace1＋geom4 两腿之后）。
- 🔴 **自误一条＝本窗早前踩的 ⛔ 裸跑（照实报）**：12-18 **20:41** 我为快速验编译，直接 CLI 起过 `godot --headless -s res://_tools/spr52_arena/SPR52A__geom.gd`（修 GDScript 三处类型推断那轮）・**没套沙箱 `APPDATA`** ⇒ 作者真 `app_userdata/test_1/logs/` 里落下 5 枚引擎日志（`godot.log` 70 B＋4 枚 744/355 B 轮转・内容＝那轮的 Parse Error 转储）。**未写任何存档件**（`settings.cfg` 12-09／`codex.cfg` 12-02 时间未变・该目录内新于 18:00 的文件只有这 5 枚 log）。后续 `geom2/3/4`、`pace1` 全部走沙箱（对照＝`_tools/spr52_arena/appdata/…/logs/godot.log` 20:43／20:47）。是否清掉那 5 枚引擎日志＝请一句话（⛔ 我擅自删作者档目录里的件）。

## §七・复现

```bash
cd D:/Create/Game/test-1
# ① 几何甲案腿（现面已含 SMOKE_ARENA）
bash _tools/spr52_arena/SPR52A__leg.sh <新TAG>
# ② 默认节奏复量（⛔ SMOKE_BOSS・尺不换）
PACE=default SCRIPT=res://_tools/spr51_break/SPR51B__live_b.gd SPR51B_BOSS=sov \
  bash _tools/spr51_break/SPR51B__live_leg.sh <新TAG>
# 对照＝加速跑（与 §H513 旧 log 同尺）
PACE=smoke bash _tools/spr51_break/SPR51B__live_leg.sh <新TAG>
```

## §八・§H529 判收后追加实测（12-18 20:52–20:55・编程侧窗）・append 不改 §〇–§七

电令逐字＝§H529「两项判收 PASS。①**冻结表九取已办** `6eeb16e3→0266dec8`・commit `3d9f3a0` 已推。②**准 1 腿** 新面下标准 ENVBASE 回归（验 E1 `a67ff557`）。③**准 2 腿** prism/third 在 SMOKE_ARENA 新钩下活体复量。④**准删** 作者 `app_userdata` 下那 5 枚引擎 log（只这 5 枚・⛔ 动其他）。NEG 支形制偏离收。」

### §八1・九取面坐实（本窗现读）

commit `3d9f3a0`（20:51）・`production/sprint-21/SPR21-FROZEN.md5` 现面 **`0266dec8`／39 行**・表内 `:18` 钉 `69b30ea7e011b604f49be00ead31d81b` ＝ **盘上 game_main 现面同值＝表与码合**・`porcelain` 枚=0（本窗工作件已随该 commit 入库）・`validate 8f91886b`／`boss cac2c26b`／`assets ccd34a3a` 三枚未动。腿件登记＝`SPR52A__leg.sh` `40c23230 → 7bb34e4a`（FROZEN 面钉更新为九取面）・`SPR51B__reg_leg.sh` `b5451640`・`SPR51B__live_leg.sh` `91aa56fd` 未再动。

### §八2・② 标准 ENVBASE 回归 1 腿＝PASS（准 1 实花 1）

`TAG=reg3 bash _tools/spr51_break/SPR51B__reg_leg.sh`・raw `SPR51B__reg3.log` 面 **`e86aab04`／943 LF／109,430 B**・`RG|VERDICT|PASS`・`rc=0`

| 尺 | 期望 | 实测 |
|---|---|---|
| E1 指纹 | `a67ff557` 不漂 | **`a67ff557`・漂=0**・指纹 3 行逐字对照不等枚 **0** |
| validate | `problems=0` | `[SMOKE] validate problems=0`（枚=1）・九段 `done` 全 `checked==declared`／`failed=0`・不符枚=0（含 ATTACH `checked=11 declared=11 png=87`） |
| 错误面 | 全 0 | `^[ERR]`=0・含 `[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・`红=非零枚`=0・`seed钉住`=2 |
| 卫生 | 0 | 真档内新于起程文件枚=0・`resources` porcelain=0・`[SMOKE-BREAK]` 枚=0（本 campaign 撞不到相位＝反证：新钩下无 env 即全惰） |

🔴 **行数漂 1055 → 943 逐条归因（⛔ 未解释项）**＝① `WARNING` 22→11，全是 `[S47-XICON-FALLBACK]` 回落**栈**（每枚带 7 行调用栈＋`at:`＋backtrace 头＝11×10≈110 行）・族集与 §H516 已归因的完全一致（同 9 键），差在每键被请求次数＝UI 图标回落随自动驾驶走到哪一屏抖；② 尾态 `RESIDUE state=2670981940372460203→…` 第二值三腿各异（基准 `…-8338237367003557755`／reg2 `…-3521617056593396525`／reg3 `8121647676521744578`）而**起始值三腿逐字同**・末条 `[SMOKE] t=123.5 floor=2 room=(0,-2)` 同、`kills 98→105`・`enemies 5→0` ⇒ 9000 拍预算切在战斗不同点＝墙钟相关噪声（基线腿自身已如此）、⛔ 本票引入；③ `^ERROR` 1 枚＝`ERROR: 1 resources still in use at exit`＝退出族（基准 2・reg2 1・reg3 1）。

### §八3・③ prism／third 新钩活体复量 2 腿＝全 PASS（准 2 实花 2）

节奏选 `PACE=smoke`＝**与各自旧控件同节奏**（唯一变量＝多一个 `SMOKE_ARENA=1`）・默认节奏已由 §二 `pace1` 钉住（⛔ 拿加速拍子当默认节奏・两者各归各）。

| 腿 | raw 面／LF | 件1（wall） | 件2（地板） | 盘快照对照旧控件 | 收口 |
|---|---|---|---|---|---|
| `prism3` | `d4911fc5`／189 | `prism_warden\|1` 帧序 **207→211→219**・距预告 4（≥4）・距发生 8・格数 3・可走变化 **+3**・回填 0・闭合 T | `\|2` 帧序 **351→355→363**・距预告 4・距发生 8・格数 48・改前枚和 48・可走变化 0・闭合 T | `live2` vs `prism3` 四枚 `L5|盘|`：**wall 137→134→134→137／VOID 0/0/48/0／HAZARD 31/31/28/20／TRIM 0／帧 100/255/400/408 逐字同**・唯一差异＝现面多印一列 `地板CABLE`（=19/19/17/16・§八4） | `PSUM=0`・`rc=0`・`VERDICT=PASS`・落空 0 |
| `third2` | `09a65d94`／82 | `third_boss\|1` 浮碑落砸 帧序 **101→105→113**・距预告 4・距发生 8・格数 3・可走变化 **+3**・回填 0 | `\|2` 黑潮上涌 帧序 **146→152→160**・距预告 6・距发生 8・格数 **132**＝表内 rim 尺・改前枚和 132・可走变化 0 | `third` vs `third2` 四枚盘快照 **diff 全空＝逐字同**・三拍字段逐字同 | `PSUM=0`・`rc=0`・`VERDICT=PASS` |

⇒ 六件表在 `SMOKE_ARENA` 新钩下**全部有活体实测**（pyro 两件走默认节奏・prism／third 四件走加速节奏＋新钩）・三拍拍数与拆钩前控件逐字同＝拆钩零行为改变。

### §八4・同类出处不精确补记（承 §四・⛔ 只报不修）

`SPR51B__live.gd` 同 `live_b.gd` 一例：§三（交付 v1）prism 行记面 `f6d8415c`＝**交付时现面**・而 `live2.log` 里 `L5|盘|` 行**无 `地板CABLE` 列**＝该 log 由更早的产出面跑成（现面已加该列）・我在 §三 把「现面」当「产出面」记了。订正登此・⛔ 回改旧文（铁律③）。

### §八5・④ 删件记录（准删・只这 5 枚）

`C:/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1/logs/` 内 5 枚引擎日志＝**先证后删**：4 枚轮转件逐枚 grep 命中 `SPR52A__geom.gd`（枚=2/4/4/4・＝本窗 20:41 裸跑那轮的 Parse Error 转储）＋ `godot.log`（70 B・仅版本头）；`rm -f` 逐名点删（⛔ 通配）・删后该目录**余 0 枚**（该目录本就只有这 5 枚・⛔ 动其它）・真档根目录新于今日 18:00 的文件枚=0・`settings.cfg`（12-09）／`codex.cfg`（12-02）未碰。

### §八6・额度与卫生收口

- 额度＝§H529② 准 1 腿实花 1（`reg3`）・③ 准 2 腿实花 2（`prism3`／`third2`）・④ 删件 1 次・⛔ 另计额度冒・⛔ 为省一步重跑双腿（`geom` 腿未再跑＝① 已判收・无必要）。
- 每腿先 `guard_instance.sh` 全 rc=0（godot 匹配 0）・沙箱 `appdata`／`appdata_reg`・⛔ 覆写旧 log（`live2`／`sov2`／`third`／`pace1`／`reg2`／`prism3`／`third2`／`reg3` 并存）・⛔ git 写・⛔ 刷冻结表・每份 raw log 配 `__parse.txt`（`reg3` 配 `.driver.txt`）。
- 本件现面由本刀 append 后不可自含・由链台账与回电现读登记（照 §八1 谱系自陈）・⛔ 本窗自宣通过・判收权在主理人（新规②）。

