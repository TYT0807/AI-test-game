# SPR41 主理人裁定 R109 — churn 双 canonical current 总裁（s392）与 S2 规范化形定稿（s393）

> 值守窗呈请两件（R106 churn 收口尺 ／ s387·s391 S2 口径）的总裁。裁定＝终局，⛔ 再转作者。
> 本件全部盘上数为裁定趟现读（2026-11-26 夜，`D:/Create/Game/test-1`），标注【实测】/【推断】。

## §A 现读台账（裁定依据，全部【实测】）

- 落点更正：churn 三面在 `_tools/spr41_r106/runtime/`（值守窗写作 `runtime/…`，缺前缀；路径其余逐字存在）。
- 顶层 current 面 `churn_current/`：`spr38_g_melee.log` md5=`90c71060e2…`（全值 `90c71060e25cccc85c667dbaa921453d`）；shieldbash W1 行 interval 分布 `{0.300:34, 0.254:70, 0.089:58}`（另 melee/spear 带 0.084/0.183/0.240）。
- 嵌套面 `churn_current/20261126T141556Z/`：同文件 md5=`d22f25554b…`；shieldbash `{0.300:78, 0.105:44}`。
- 基准面 `churn_baseline/`：shieldbash `{0.300:75, 0.105:42}`，W1 总行 169（含 melee/spear）。值守窗表里「baseline 117」是只数 shieldbash 一形，与本读数不冲突。
- 两把 audit：22:05 那份对顶层面 ⇒ `合计断言行=218 ①=213 ②=2 ③=211 VERDICT=MISMATCH`；22:22 那份（`churn_compare/20261126T141556Z/`）对嵌套面 ⇒ `①=7 ②=3 ③=5`，末行仍 `VERDICT=MISMATCH`。
- 嵌套 compare 腿：`production_scripts.before.md5 ⇄ after.md5` diff rc=0；`current_integrity.txt=CURRENT-INTEGRITY=COMPLETE faces=10/10`；嵌套 `suite.summary.txt` 自报 `production_scripts_unchanged=true godot_residual=false`，且**无** invalid 腿；顶层 summary 另记两条 `*.seed12345-invalid.log` 重跑账。
- ⚠️ **md5 与 commit 时间线矛盾**（这是 A 题的真形状）：最近 commit `9e301ef` ＝ 2026-11-25 17:56；而 `scripts/player.gd` mtime ＝ 2026-11-26 21:22、`game_main.gd` ＝ 21:36，且 `git status --porcelain scripts` 现读 8 枚 M ＋ 未追踪 `attack_tell.gd`。⇒ **两个 current 面都是在未提交工作树上采的**；「commit 早于采集」既不能证脏也不能证净。值守窗「顶层面是在改 scripts 的窗口里跑的」这句方向对，但**证据不是 commit 时刻**——两面同罪同源，区别只在有无完整性申报。
- E1：`fingerprint floor=1` 三档，baseline ⇄ 嵌套面**逐字等**（【实测】六行全文比对）；顶层面 fp12345 亦等，但其 fp777/fp42 有效腿晚写（22:04–22:05），该面指纹不做逐字判定（【推断】，不作依据）。
- ERR：baseline 与嵌套面全部 `.log` `[ERR]`=0（【实测】）。「基线既有 ERR 同码」一条在本代次为**空集**。
- s387 门槛句 4 枚现读坐实：`:2075 _s32_baseline_ids`／`:2105 _s32_pref_pool_ids`／`:4389 _shrine_offers_for`／`:4454 _scl_offers_unwidened`；生产＝`_shrine_offers_for`。下一行：三枚裸 `continue`，`:4390` 带行尾注释 ⇒ 「条件行＋下一控制流行」直比 distinct=2（【实测】值守窗这条成立）；剥行尾注释后四枚等（【实测】其等式成立）。
- ±2 raw 段 md5 四枚全异：s387 证件值 `cf127dfa9d/0c268b4243/f93d287ecb/d9f0075556` ≠ 值守窗报的 `f0bd63a4a0/0ee91cc2cc/16a167db68/ae090c1e13`（【实测】两组皆四枚全异，具体值以各刀当趟现读为准，⛔ 任何一方抄对方）。
- s387 造错臂现读（`s387_r106c_purify_oracle_sync.py:269-276`）：`fixture=[production_snippet]*4` ⇒ control 恒真＝AGENTS §5 常量自比较（【实测】值守窗这条成立）。
- 受保护尺 `s20_churn_whitelist_verify.py`：`BASE/AFTER/OUT` 为模块级变量（:29-31），无 argv；verdict 硬编码 `total==24 and d1==2 and d3==0`（:195）、rc `total==24`（:201）。既有调用面走 importlib 覆写三变量（见 `churn_compare/20261126T141556Z/verifier.invocation.txt`），criteria 未动。
- 实施单 R106C :224 原文要求 S2「四段逐字等」＋臂「内存把生产侧 `== ""` 改 `!= ""` ⇒ 期望不等=True」。

## §B 呈请 A 总裁（三条逐条）

### A-① canonical current ＝ 嵌套面 `churn_current/20261126T141556Z/`；顶层面降为见证，不重跑
- **取**值守窗案②形（按命名件＋完整性申报），**不取**「mtime 最新」（会奖励最脏的一腿），也**不判作废重跑**。
- 判据三条（当趟现读）：嵌套腿有 `CURRENT-INTEGRITY=COMPLETE faces=10/10`、`production_scripts before⇄after rc=0`、summary 自报 unchanged/no-residual 且无 invalid 腿；顶层腿三者皆无，且带两条 seed12345-invalid 重跑账。
- 🔴 **附带条件（必落）**：canonical 认定必须同时登记「两面皆采自未提交工作树（tip `9e301ef`，8 枚 M）」这一事实格；R106 churn 语义据此限定为「**工作树态 ⇄ 工作树态**的前后差」，⛔ 表述成「相对已提交代码的回归」。待 T-3 路生产码 commit 落地后，第 6 条须另起一代 baseline（新 seal），本代结论不外推。
- 顶层面处置：留盘作见证（含其 `0.254/0.089` 值集），⛔ 删除、⛔ 改名（§7 证据卫生），呈请面点名「非 canonical，原因=integrity 缺失＋invalid 腿」。

### A-② R106 专用收口尺四条
1. **断言字段掩码后零漂移** —— **附条件取**。判据改写字段级：`done checked=N declared=N`、`validate problems=0`、`ok=false`=0 三类断言字段两侧逐字等；实时抖动键（shots/window/moving_window/blocks/released/ticks/dt/ms/frame/len）掩除。整行逐字形**降级为披露字段**（本代 W1 每帧重打、行数天然增，整行形必红＝假红，S40-R20 结论二在册）。
2. **W1 唯一值集合不新增（次数差只申报）** —— **取**，且必须补半条：**已知值集不得置换**。值守窗实测正是全形——顶层面不是「+0.254/+0.089」而是**丢了 0.105**（{0.300,0.105}→{0.300,0.254,0.089}），只判「不新增」会放走「旧档被顶掉」那一形。正对照（canonical 形）＝嵌套面 shieldbash 值集 ⊆ baseline 且 {0.300,0.105} 两值俱在。
3. **E1 三档逐字** —— **取**，但**先修执行序缺陷**：上一轮 `SPR41_编程侧呈请_R101` §F 有条目「fp777/fp42 首跑误用 seed=12345 ⇒ **rc=0 假绿**」，即「拿错种子当通过」在前趟真实发生过。处方＝每档先现读 `SMOKE_SEED` 生效（summary 的 face/seed 行 ⇄ 命令行一致）再判逐字；不一致 ⇒ 当场 ABORT 出红，⛔ 事后补跑洗进同一份终态件（顶层面那两条 `-invalid.log` 就是这形的残骸）。
4. **基线既有 ERR 同码** —— **附条件取**：本代次基线 `[ERR]`=0（§A 实测），故该格退化为「current 面 `[ERR]`=0」；「同码」逻辑保留为通用条款，但申报格必须现算基线 ERR 码集并打印，⛔ 预设基线有 ERR。
- 总评：四条**整体批准用于 R106 这一代**，前提是 A-① 的 canonical 认定落地；否则第 2 条无法判（值守窗已自陈此点）。

### A-③ 受保护尺 vs 另立只读比较刀
- **取另立**，**维持第 6 条 RED 直至新刀闭合**，⛔ 改 `s20_churn_whitelist_verify.py`（PROTECT 窗所有，硬编码 `total==24/d1==2/d3==0` 是 s19 代次的账，与本代 218 行不同代，改它＝拿放宽判据凑绿）。
- 新刀形态（沿用既有 importlib 覆写 BASE/AFTER/OUT 的调用面，criteria 自立、⛔ 继承 24 常数）：靶＝`churn_baseline ⇄ churn_current/20261126T141556Z`；输出＝§B-A-② 四条逐格 + 顶层面差异作披露格 + canonical 认定格（含未提交工作树事实）。
- **[S41-W1] 不比逐行序列**：该行 interval/stance_t 由 `_interval()`÷射速实时派生（player.gd:753 现读），每帧重打、行数随运行时长变——它是**观测行不是状态行**。白名单保留它的**值集面**（kind/interval 档位），⛔ 出现次数、⛔ 行序入判据。
- 号段：本刀占 **s392**（R106C 切片 s386—s399 内，首趟先现读实施单段界，⛔ 与 s387—s391 已占位冲突）。

## §C 呈请 B 总裁

### B-0 定性
实施单 :224 的「±2 段逐字等」**不收**——它把「门槛判定同步」偷换成「邻接语句同步」，四处职责不同（池枚举×2、出卡×2），邻接体天然不等；强求逼生产做无关重构。**方向取主窗的改口径案**，但其字面形跑不出绿（§A 实测 distinct=2），按下述定稿。

### B-1 规范化定义（可执行文本，照此落刀）
```
NORM(seg) := 对片段每一行 L：
  1) 切分：L_first = L[:i]，其中 i 为本行第一个 '#' 的下标；若整行 strip() 以 '#' 开头则 L_first := ""（纯注释行剔除）。
     GDScript 字符串字面量内的 '#' 不构成注释——本门槛句族无字符串，直接首个 '#' 切分即可；
     若未来某行含字符串字面量，该片段一律判「不可规范」并出声，⛔ 静默切。
  2) 行首锚去空白：L_n := trim(L_first)，左侧去掉制表符/空格缩进。
  3) 内部空白归一：连续空白压成一个空格；'(' ')' ',' ':' '=' '!' 两侧不留空格（即 "==" → "=" 不动，仅去这些符号旁多余空格）。
  4) 丢弃空行。
  结果 = 剩余非空行的有序列表（tuple of str）。
EQ4 := NORM(seg1) == NORM(seg2) == NORM(seg3) == NORM(seg4)
SEG := 门槛句本身 + 其后紧邻的第一条「可执行控制流行」（关键字 ∈ {continue, return, break}，取到关键字为止，等价于步骤 1 剥注释）。
      ⛔ 把门槛句之前的 ±2 行纳入 SEG——raw ±2 段只作披露字段。
```
- 判定形：`EQ4 == True` ⇒ S2 OK；同时打印 `raw_four_equal`（预期 False）与四枚 raw md5（现算）作披露，⛔ 参与判红。
- 函数集合闸保留：occurrences==4 且函数集 == {_s32_baseline_ids, _s32_pref_pool_ids, _shrine_offers_for, _scl_offers_unwidened}（S1 已有，S2 复用其枚举结果，⛔ 第二套普查）。

### B-2 造错臂改造（必换）
- ⛔ `fixture=[production_snippet]*4`（s387:270 现读＝常量自比较，不计证据）。改为**双臂皆打在盘上四枚的内存副本**：
  - 正对照：`NORM(盘上四枚)` EQ4 == True。
  - 臂一（门槛句向）：把 `_shrine_offers_for` 那枚的 `== ""` 改 `!= ""` ⇒ EQ4 == False。
  - 臂二（控制流向）：把那枚的 `continue` 改 `break` ⇒ EQ4 == False。
  - 臂三（可选加分，建议加）：把那枚控制流行的行尾注释挪进行首独立注释行 ⇒ EQ4 仍 True（证明尺吃的是语义不是排版）。
- 三臂的 expected 值互不相同处只有翻转臂，正对照臂防「尺恒假」——两向都钉，才算有牙。

### B-3 重跑范围（点名）
- **需重跑**：`s387`（S2 站点换代后整刀重跑，trip 递增、⛔ 覆盖 `s387_r106c_purify_oracle_sync1.txt`）、`s391`（静态收口刀，其 CERT 账引 s387 终态串，须指向新最大绿态趟）。
- **不需重跑**：`s386`（seal，DONE issues=0）、`s388`／`s389`／`s390`（各自站点不含 S2）。
- **不需要 Godot 整机 / ⛔ 起链**：S2 属静态门；本轮改动面＝一把只读刀的判据文本。GODOT 仍如实登 UNEXECUTED，⛔ 借机把运行项混进本车。
- 号段纪律：s387 换代**不新占号**（同族续趟），⛔ 用新 s 号冒充新车；裁语出处＝本件 §C。

### B-4 附带瑕疵（一并修，属本裁授权面，⛔ 另开呈请）
`s387:269` 取段用 `lines[production["index"] - 2 : production["index"] + 3]` **未 clamp**，而同族 `s2_snippets` 用了 `max(0, …)`；门槛句落在函数第 1—2 行时会静默截头。统一走 `max(0, idx-2)`。

## §D 坑入账（下轮拟并入 AGENTS §7，本车只登记不落 AGENTS）
1. **同一逻辑名挂多面时，canonical 必须由「完整性申报件」认定，⛔ 由 mtime 认定**——mtime 最新恰是最脏一腿的形状（A-①）。
2. **「唯一值集合不新增」须配「已知值集不得置换」双向半条**——只判新增会放走「旧档被顶掉」（顶层面丢 0.105 实证）。
3. **规范化等式须把「剥行尾注释」写进定义文本**——「条件行＋下一控制流行」这种省略式措辞下一车必再红一次（distinct=2 实测）。
4. **正对照与造错臂须同靶（都在盘上实例的内存副本）**——`[x]*4` fixture 是 §5 常量自比较的新伪装形，它会随臂一起报 caught=True。
5. **commit 时刻早于日志时刻⛔ 用作「采集期代码未动」的证据**——未提交工作树使该推理两头皆空；须以 before/after md5 快照 + integrity 件为准（§A 时间线矛盾条）。

## §E 一句话给作者
churn 第 6 条现在**仍是红**，但红得有确定含义了：认 22:17 那条完整腿作对照面，四条收口尺批准（第二条加了「不许丢档」的反向半条，第三条要求种子先验生效）；净化门槛那道同步闸从「四段逐字」改成「门槛句＋下一控制流行剥注释后四枚等」，造错臂换成打盘上真四枚，s387/s391 各续一趟即可转绿，不用跑引擎。
