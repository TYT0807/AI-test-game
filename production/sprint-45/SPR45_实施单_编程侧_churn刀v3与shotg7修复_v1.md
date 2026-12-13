# SPR45 实施单・编程侧・**churn 刀 v3（四条）＋ shot.gd G7T 修复**・v1

出单刻＝2026-12-09 10:1x・出单人＝主理人（设计侧）・施工人＝编程侧
被改件＝`_tools/s45v5_churn_cmp2.py`＝**`0933243b06bb8e57f7a52feef1684844`**／**12 405 B**／mtime **12-09 09:33:15**（本回合 `md5sum`＋`stat` 现读・四条锚逐条 `count()==1` 已坐实）
现网证书＝`_tools/s45v5_churn_cert2.txt`＝**`0fce1a0d`**／18 582 B／09:33:23

## 〇、为什么现在改（一句话）

v2 的三条裁定我实测到了效果（P3 被前置闸当场作废・P2 4/4 有牙真绿），但**我自己在 12-09 上午裁的「改1＝Δmax_frame>120 进前置闸」这一条，口径下错了**——今天的盘面证据说明 `max_frame` 是实时抖动的派生量，拿它当硬闸会误伤同条件重采。本单**撤换那一条**，换成一条有明确因果的闸。发现并纠正的是我的裁定，不是你的实现。

## 一、🔴 硬前置（三条，先读再动手）

1. **另存新件**：新刀＝`_tools/s45v5_churn_cmp3.py`・新证书＝`_tools/s45v5_churn_cert3.txt`。⛔ 就地覆 `s45v5_churn_cmp2.py`／`_tools/s45v5_churn_cert2.txt`——v2 那两件是「三态裁决」的取证件，覆掉＝我失去反证基线。
2. ⛔ **为改刀重跑 Godot**。四条改动全部可用**已有日志的文本派生副本**验证（第六节给派生法）。唯一需要重跑引擎的是第三节末尾那条「按新闸重采 P1 基线」，那是**取证**、不是改刀自测。
3. ⛔ 改断言口径以外的东西・⛔ 动 `scripts/**`・⛔ 动 `resources/**`・⛔ commit／push・⛔ 刷 `production/sprint-21/SPR21-FROZEN.md5`。

## 二、改1（**撤旧立新**）：前置闸加「收尾指纹」，`max_frame` 降级为强制披露

**证据（本回合现读・逐枚 `grep -c`）**

| 件 | md5-8／B／mtime | `resources still in use` | `at: cleanup (core/object` | `^ERROR:` | `WARNING` | 末行 |
|---|---|---|---|---|---|---|
| `_tools/s45v5_G1.log`（P1 基线） | `edbc9271`／4 177／09:18:08 | **0** | **0** | **0** | **0** | `[SMOKE] t=16.9 floor=1 room=(0,1) …` |
| `_tools/s45v5_postEdit_G1.log`（P1 对岸） | `20261815`／4 450／09:30:01 | 1 | 1 | 1 | 1 | `at: clear (core/io/resource.cpp:822)` |
| `_tools/s45r66_g1.log`（P2 基线） | `5d7ab0d0`／4 582／08:57:08 | 1 | 1 | 1 | 1 | 同上 |
| `_tools/s45v5_postEdit_G1FP.log`（P2 对岸） | `1fd43d52`／4 463／09:31:53 | 1 | 1 | 1 | 1 | 同上 |
| `_tmp/s45_r64_g1_after_swap.log`（P3 基线） | `eec4650a`／3 919／09:12:45 | 1 | 1 | 1 | 1 | 同上 |

⇒ **P1 的基线件缺整个引擎收尾块**＝那一趟的 stderr 没合流、或采集在引擎退出前就断了。这正是「两侧条件不等」，而且**因果明确**。

**要改成**

- a) `observed()` 里新增四项计数（上面那四个 pattern，逐字照抄），进 COND 行的 `obs{…}`。
- b) `gate()` 里新增一条硬闸：**这四项计数「两侧同有同无」**（⛔ 比数值大小，⛔ 判红内容）——任一侧 >0 而另一侧全 0 ⇒ `bad.append(...)` ⇒ `BASELINE_INVALID`。理由句必须写「一侧缺引擎收尾块＝该件不是完整趟或 stderr 未合流，覆盖度不可比」。
- c) `max_frame` 与**逐 tag 行数差**从「判定项」改为「**披露项**」：新增一行 `DRIFT|base_max_frame=…|post_max_frame=…|Δ=…|tag_count_diff=…`，⛔ 计入有牙面、⛔ 参与 VERDICT 三态。
  反证（为什么⛔ 硬闸）：P2 两侧 1 184 vs 1 186（Δ=2）；P1 两侧 1 185 vs 1 064（Δ=121）。而 `max_frame` 的来源行是 `[SMOKE-S43-AUDIO] … idle_frame=1185 physics_frame=500`——`idle_frame` 记的是**战斗何时结束进入 idle**，跟击杀节奏（实时）绑定，同代码重采也会偏几十帧。拿它当闸＝把「行为变了」和「跑得偏了」混成一锅，还会误伤合规重采。
- d) 顺带在 DRIFT 行里打「`[SMOKE-NAV]` 行数」两侧值（P1 基线 2 行 vs 对岸 1 行）——钉了 `SMOKE_SEED=12345` 仍有导航行数差，这是**非确定性信号**，值得长期看得见，但今天不由这把刀定性。

**验收判据（可证伪）**

- P1 重跑后 ⇒ `VERDICT=BASELINE_INVALID`・不合格原因含「收尾块」字样・**⛔ 出现四类内容比对行**（原来是 `CHURN_NOSOURCE`）。
- P2 重跑后 ⇒ 仍 `CHURN_CLEAN`・`有牙面=4/4`・比对行仍 17 条且逐行值与 cert2 `:87–:182` 段一致。
- P3 重跑后 ⇒ 仍 `BASELINE_INVALID`（原因仍是探针集合不等，⛔ 被新闸抢先后写成收尾块）。

## 三、改2：`inferred` 侧不再免检

**锚**（现文件内唯一）：`if a["prov"].startswith("measured") and b["prov"].startswith("measured"):`

现状：env／seed／`--quit-after` 三项**只在两侧都是 measured 时才比**。P2 的基线是老窗件（`provenance=inferred`），于是它的 seed 和 quit-after **今天没有任何人能证**，却直接过了闸拿到 CLEAN。

**要改成**：⛔ 取消这层豁免式沉默。一侧 inferred 时：
- COND 行必须打 `unverified=[seed,quit_after]`；
- VERDICT 后缀强制降级为 `CHURN_*（unverified-cond）`；
- 若日志正文里能反推出 seed 行（现有 `observed()` 已能取到 `roundtrip=`/`persist=` 之类），**无条件比对**，不等即 INVALID；反推不到 ⇒ 记 `seed_obs=absent`，⛔ 把 absence 当 equality。

**验收**：P2 重跑 ⇒ 仍 `CHURN_CLEAN` 但行尾带 `（unverified-cond）`・COND 行带 `unverified=[seed,quit_after]`；我据此在核验件里写「P2 的条件由日志观测托着、不由声明托着」。

## 四、改3：docstring 与实现对齐

**锚**（唯一）：`"SCRIPT ERROR 条数(附加)"`

现状：头注释 `:19–:22` 说比对域是**四类**（A validate／B done／C `[ERR]`+`ok=false`／D fingerprint），但 `cmp_maps()` 实际往 **C 类**里塞了第三项 `SCRIPT ERROR`，`sourced_classes()` 按 `r[0]=="C"` 统计 ⇒ 它已经在有牙面分母里。文档说三类、代码算四类，**这是口径债，不是 bug**。

**要改成**：把头注释那句写成「C 类三项：`[ERR]` 条数／`ok=false` 条数／`SCRIPT ERROR` 条数（第三项随改1 再加『收尾四计数』为披露项・⛔ 入 C）」，⛔ 反向把代码改成三类（SCRIPT ERROR 有牙已实测有效，撤掉是倒退）。

## 五、改4：出口码聚合别再用一个 max 概括

**锚**（唯一）：`return max(rcs) if rcs else 9`

现状：`INVALID=3 > DIRTY=1`，所以「三向里两向红一向作废」和「三向全作废」出口都是 `3`，看退出码的人分不清。

**要改成**：退出码保留 `max(rcs)`（⛔ 换语义），但**必须**在出口刻前新增一行
`SUMMARY|clean=…|nosource=…|dirty=…|invalid=…|drift=…|unverified=…`
并让总判定行按优先级出话：存在 INVALID ⇒ `总判定=有向作废・⛔ 当作全绿`；否则存在 DIRTY ⇒ `总判定=红`；否则存在 NOSOURCE 或 unverified ⇒ `总判定=不可判`；否则全 CLEAN 且无 drift ⇒ `总判定=绿`。

## 六、必跑四臂（改刀自证・⛔ 重跑引擎）

派生法：读原日志全文 → 只做文本变换 → 写成 `_tmp/s45v5_arm_*.log` → 用新刀跑。

| 臂 | 构造 | 期望 |
|---|---|---|
| **E 收尾闸** | 取 `_tools/s45r66_g1.log`（有收尾块），删掉末尾 4 行引擎退出行（`ERROR:`／`at: cleanup`／`ERROR: N resources`／`at: clear`），拿它当基线 ⇄ `_tools/s45v5_postEdit_G1FP.log` | `BASELINE_INVALID`・原因句含「收尾块」・**⛔ 出现内容比对行** |
| **F C 类有牙** | 任一 post 副本里插一行 `[ERR] BOGUS-ARM` | C 类该行 `NEQ`・反证臂 C=True |
| **G 聚合** | pairs.csv 里同时放一对 CLEAN 与一对必 INVALID | `SUMMARY` 行 `clean=1・invalid=1`・总判定=有向作废・退出码=3 |
| **H 回归** | 原 P2 对（现成件、⛔ 改内容） | 仍 4/4 有牙・17 行比对逐字不变・`CHURN_CLEAN（unverified-cond）` |

## 七、按新闸重采 P1 基线（取证・这一条要跑引擎）

要求：与产出 `_tools/s45v5_postEdit_G1.log` **同一调用串、同一 env**（cert2 的 COND 行声明为 `SMOKE,SMOKE_FACING8,SMOKE_SEED=12345`／`--quit-after 1200`），**唯一允许的差别**＝把 stderr 合流进同一份日志（`2>&1` 或等价），输出改名 `_tools/s45v5_G1_rerun.log`。⛔ 改 env・⛔ 改 `--quit-after`・⛔ 拿本单当调用串的唯一权威（本单故意不复述具体串，复述＝造死指针）。
跑完拿 `s45v5_G1_rerun.log ⇄ s45v5_postEdit_G1.log` 再走一次 P1：期望前置闸**过**，然后 D 类因两侧都无 fingerprint 而 `NO-SOURCE` ⇒ `CHURN_NOSOURCE`（这次是真不可判，不是采集残缺）。

## 八、交回我什么（⛔ 只交结论）

1. `_tools/s45v5_churn_cmp3.py` 全文（我逐字读，不只看 diff）＋ `md5sum`／字节／mtime；
2. `_tools/s45v5_churn_cert3.txt` 全文（含每向 COND 行・DRIFT 行・四臂输出・`SUMMARY` 行）；
3. 重采的 `_tools/s45v5_G1_rerun.log` ＋ 它的调用条件逐字（env 集合・`--quit-after`・命令）；
4. 一句话自陈：四条里有没有哪条你实现时觉得口径不对——**如实报，⛔ 擅自改断言**，裁定权在我。

## 九、顺带修一个已炸的采集器（同一批交付里）

`_tools/s45v5_shot.gd`（6 313 B／09:34:47）在 `_tools/s45v5_shot_run1.log`（3 127 B／09:35:09）里**当场报错**，G7T 机读表**一行都没出**——本回合现读 `grep -c '^\[G7T\] '` ⇒ **0**，`G7T-SUM／REAL／STATIC` 三种汇总行也全缺（`grep -n` 零命中）。日志 `:24` 原文逐字：

```
SCRIPT ERROR: Invalid call. Nonexistent function 'get_animation_fps' in base 'SpriteFrames'.
```
紧跟 `at: _tree_read (res://_tools/s45v5_shot.gd:161)`・backtrace `_tree_read:161 ← _run:113 ← _wait:20`。

修法**只改一个标识符**：`:161` 的 `sf.get_animation_fps(an)` ⇒ `sf.get_animation_speed(an)`。
依据（本回合现读・生产代码里真实在用的 API）：`grep -h 'get_animation_' scripts/*.gd` ⇒ `get_animation_speed(` 4 处、`get_animation_loop(` 4 处、`has_animation(` 4 处、`get_frame_count(` 4 处。同行的 `sf.get_animation_loop(an)` **本来就是对的**，⛔ 顺手改它。
验收：重跑 shot 采集 ⇒ `[G7T]` 行数＝**20**・`[G7T-SUM] slots=20 … real=13 static=7`（与 `game_main.gd` 现役断言 `n_real == 13 and n_static == 7 and n_real + n_static == 20` 同口径）・`SCRIPT ERROR` 计数＝**0**。

## 十、后置（等 v5 全绿才动・先登个备忘）

**S45 收官第 4 刀＝证据升格**：建 `production/sprint-45/cd/`（本回合现读＝**尚不存在**），把本批被正档引用的取证件**拷贝**进去并登身份表。本回合逐枚现读 13/13 在盘：

`_tools/`：`s45v5_churn_cert2.txt 0fce1a0d/18582`・`s45v5_churn_cmp2.py 0933243b/12405`・`s45v5_postEdit_G1.log 20261815/4450`・`s45v5_postEdit_G1FP.log 1fd43d52/4463`・`s45v5_G7_slots.csv db6bedb7/5320`・`s45v5_save.log 0a17f471/8213`・`s45r68_master_g1.log d395125a/7791`・`spr38_g_fp12345.log 9e64f9ab/3250`・`s45r66_g1.log 5d7ab0d0/4582`・`s45v5_G1.log edbc9271/4177`・`s45v5_shot_run1.log`（3127 B／09:35:09）
`_tmp/`：`s45_r73_die_traj.py 6df78c92/3265`・`s45_r70_v3c.py 97c70e75/10843`・`s45_r64_g1_after_swap.log eec4650a/3919`

分工照旧：**拷贝是你的手，登表与判存在是我的闸**；`cp` 之后必须逐枚复核「目标 md5 == 源 md5」，⛔ 只报「已拷」。

---

## 补一（v1.1・10:0x・我追加・原因是我发单后自己实测出的新缺陷）

**本单 md5 因此变化：v1.0 `cbf9eb9d`／11 540 B → v1.1 出口值请现场 `md5sum` 读，⛔ 在本文件里写死自己的 hash**（写死＝下一个改它的人必然对不上，且我 12-09 已经因为「正档里的自陈身份值腐烂」记过账）。台账 §六十六 里登的是 v1.1 中途值 `1d9dfc73`，其后我又就地订正过一次（把「只有一张有人」改成 die 序列内部就不锚・见补一第 2 条），所以那个值**已经腐烂**，以现读为准。

### 为什么补：实拍 10 张我现在只认它「证明能跑能画」，⛔ 认它作像素级验收

我按作者的令**目视了全幅**（`spr45v5_die_f0.png`＝`bc69d8fd`／45 653 B）：**主角画对了**——斗笠／红绸／白幡红三角／深色身体四件套齐全，与图集同一个人；128 图集确实进了实机。这一步是好消息，接线没画错人。

但同一批件**不能当锚**，两条实测：

1. 🔴 **采集器没记主角的屏幕落点**。`_tools/s45v5_shot_run1.log` 里 `[SHOT]` 行只有图集格（`region_of_hero=die_upright f0 region=(0,640,128,128) 格=r5 c0 flip_h=true`），**没有任何屏幕坐标**。⇒ 我只能在 1280×720 里自己找人。
2. 🔴 **die 序列内部就不锚**。我按 `die_f0` 里人所在的框 `(880,470,1020,620)` 现数**框内暗像素（灰度<45）**：`idle_a=0／idle_b=0／attack_f0=0／attack_f1=34／die_f0=430／die_f1=219／die_f2=0／die_f3=0` ⇒ **f0/f1 有人、f2/f3 同框已无人**（拼图 `_tmp/s45_r87c_hero_zoom.png` 目视同结论）。
   ⛔ 别指望自己找人：我用「最暗密集团」滑窗（64×64・步长 32）扫全画面，十张里八张命中 **(1128,132)** 或 **(40,132)**、计数 886–999——那是**小地图面板与左侧 buff 面板**，HUD 的暗像素密度高于角色。⇒ **补1 是硬前置，不是便利项**：没有 `screen_rect`，这批件永远进不了像素级验收，任何人都只能靠肉眼在 1280×720 里猜。
3. 🔴 **整幅帧差饱和**：`idle_a ⇄ die_f0` 三通道绝对差>48 的像素占比 **51.0 %**；8 px 模糊后仍 **39.5 %**（⇒ ⛔ 细纹抖动，是真有内容变了）；灰度位移扫描最优落在 **(dx,dy)=(0,0)**（23.3 %）⇒ **不是整体平移**，是画面内容／敌人在动。
   （我第一把尺想用「图集识别色」找人，**失败**：`_tmp/s45_r87_ingame.py` 现算 bbox 铺满 1267×707・命中 3.3 万～5.2 万・白幡类抽出 **0 色**——我的 `min(c)>150` 阈值对这张图集根本不成立。根因＝场景底色／血迹／灯笼共用同一批暖红调・**颜色不是主角的独占特征**。这条失败记在我账上，⛔ 你回去调阈值。）

### 要你补的三条（都只动 `_tools/s45v5_shot.gd`・⛔ 动 `scripts/**`）

- **补1 屏幕落点必须进 `[SHOT]` 行**：加 `screen_rect=(x,y,w,h)`，取法用现成的画布变换（`sprite.get_canvas_transform()` 作用在 sprite 的包围盒上，或 `get_global_transform_with_canvas()`）。**判据**：同一趟四帧的 `screen_rect` 中心差 ≤ 2 px（人不动的前提）。
- **补2 采集前把世界冻住**：`get_tree().paused = true`（或等价：清场／空房），并让菜单层先 `menu.start_game()`（既有事实：菜单是 `CanvasLayer layer=200`，不先起游戏截图全是菜单）。**判据**：连续两帧除主角格以外**背景区差像素占比 = 0**。
- **补3 一个动画连拍 N 格**：现在 `die_f0/f1/f2` 三张其实是**同一格**（`region=(0,640,128,128)`）、`f3` 才换格 ⇒ 逐帧推进没生效。要么显式 `set_frame_and_progress(i, ...)` 逐格定帧，要么在日志里如实写「f0..f2 同格」。**判据**：`[SHOT]` 行的 `region=` 序列与 `[G7T]` 表里该动画的 `region_list` **逐格一致**（修好 `get_animation_speed` 之后这张表才有对账对象）。

### 这三条为什么值得动

S45 收官要交的「G5／G6 实拍」如果只交「有人、看着像」，那它进不了验收条款——**判据必须能证伪**（「比别处长」⛔・「这一处停住」✅）。补完之后，「die 第 3 格比第 1 格低 ≥18 px」这种话才能在**实机帧**上判，而不只是在我手裁的图集格上判。

