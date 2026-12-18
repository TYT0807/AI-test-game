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
