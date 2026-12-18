# SPR50・作者直轮令・`game_main`／`weapons` 行尾归一 LF ＋ ENVBASE 回归 1 腿・编程侧交付 v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-18・腿时刻＝21:56:33→21:57:38
令＝「收官备料：game_main／weapons 两件 worktree 行尾归一 LF＋ENVBASE 回归 1 腿」・四道＝①改前备 `.bak`（㊓）②逐字节仅去 CR・⛔ 动任何其它字节・写前断言长度差＝原 CR 数・`replace(b'\r\n',b'\n')` 逐字节等 ③报改后 md5-8／字节／LF ④跑标准 ENVBASE 回归 1 腿（E1 `a67ff557` 不漂・`problems=0`・`[ERR]`=0・九段 `checked==declared`・`ok=false`=0）
额度⑲＝起窗 1 趟／返工 2 次・实花＝起窗 **1** 趟（`reg4`）・返工 0・⛔ 另计额度冒
禁项遵守＝⛔ 刷冻结表（十取归主窗）・⛔ commit・⛔ push・⛔ 动 index

## §一・改前坐实（本窗现读＝与主窗 21:5x 现量逐字合）

| 件 | md5-8 | 字节 | CR | LF | CRLF | 裸 LF（前无 CR） | lone CR |
|---|---|---|---|---|---|---|---|
| `scripts/game_main.gd` | `69b30ea7` | 573,596 | 11,258 | 11,258 | 11,258 | **0** | **0** |
| `scripts/weapons.gd` | `b80ef59d` | 18,317 | 419 | 419 | 419 | **0** | **0** |

⇒ 两件＝**纯 CRLF**（CR 数＝CRLF 数＝LF 数・无混行尾）・末字节 `\n`・面与主窗所量逐字合＝可动工。
仓侧现读＝`git ls-files --eol` 两件 `i/lf w/crlf attr/text=auto eol=lf`・`.gitattributes` 全文一行 `* text=auto eol=lf`・`core.autocrlf=true` ⇒ 正如令所断：**盘面 md5（冻结表所记）≠ 仓内 blob**。

## §二・备份（㊓・先备后改）

落点＝`_tools/s53_eol/tmp/`（照在盘先例 `_tools/s48_promote/tmp/SPR48*_pre_*_<面>.bak` 形制・`_tools/` 在 gitignore・⛔ 污染 porcelain）

| 备份件 | 面 | 字节 | 断言 |
|---|---|---|---|
| `SPR53_game_main.gd_pre_69b30ea7.bak` | `69b30ea7` | 573,596 | `bak == 改前字节串` ＝ **True** |
| `SPR53_weapons.gd_pre_b80ef59d.bak` | `b80ef59d` | 18,317 | 同上 ＝ **True** |

## §三・转换件与写前／写后断言

件＝`_tools/s53_eol/SPR53__eol_norm.py`（面 `f135f5f9`・幂等＝已归一则 SKIP）・`python _tools/s53_eol/SPR53__eol_norm.py`・**rc=0・`S53|SUM|🔴枚=0（须0）`**

1. 改前面须逐字等于令面（不合即 `ABORT` 停手并报）・
2. 纯 CRLF 闸＝`CR 枚 == CRLF 枚` 且 `裸 LF == 0`（否则＝混行尾・⛔ 自改判据凑绿）・
3. `new = old.replace(b'\r\n', b'\n')`・
4. `len(old) - len(new) == 原 CR 枚`（＝长度差恰为 CR 数）・
5. `new.count(b'\r') == 0`・
6. 🔴 **往返闸**＝`new.replace(b'\n', b'\r\n') == old`（逐字节＝唯一差异就是 CR・⛔ 动到其它字节）・
7. 行数不漂 `new.count(b'\n') == LF 原值`・
8. 写后重读盘上件：`往返等改前=True`・`盘上==内存新件=True`。

## §四・报告项（③ 改后面・预期 md5 变＝已变）

| 件 | 改后面／字节 | **改后 md5-8／字节／LF／CR** | 字节差＝原 CR |
|---|---|---|---|
| `scripts/game_main.gd` | `69b30ea7`／573,596 | **`bd14b0ca`／562,338／LF 11,258／CR 0** | 11,258 ✔ |
| `scripts/weapons.gd` | `b80ef59d`／18,317 | **`7e29ae46`／17,898／LF 419／CR 0** | 419 ✔ |

- 🔴 **独立第二把尺对上**＝改后盘上件**全 md5** 与仓内 blob 全 md5 逐字等：`game_main bd14b0ca8097401cfecc692f82e8b68e == git show :scripts/game_main.gd`・`weapons 7e29ae463a8b6cddff5f936c460b6ec1 == git show :scripts/weapons.gd` ⇒ worktree 与 blob **完全相同**＝「仅去 CR」由仓外侧独立坐实（⛔ 只靠本窗自报）・`git ls-files --eol` 现＝`i/lf w/lf`。

## §五・git 侧现状（只读定性・⛔ 我不动 index）

- `git status --porcelain` 现仍列两枚 ` M scripts/game_main.gd`／` M scripts/weapons.gd`，但＝**索引 stat 缓存假脏**：`git ls-files --debug scripts/weapons.gd` 记 `size: 18317`（旧值）・盘上 17,898。
- 内容级三口全空＝`git diff --raw` 无输出・`git diff --stat` 空・`git diff --quiet` **rc=0**・且 `git hash-object`（带属性过滤与 `--no-filters` 两种）皆 == 索引 blob sha（`59a0a99f…`／`1a389158…`）。
- ⇒ 结论＝**零内容改动**・`M` 只是 stat-cache 未刷新・刷法（`git update-index --refresh` 或 `git add`）**归您**（⛔ 本窗动 git）。

## §六・④ ENVBASE 回归 1 腿实测＝`RG|VERDICT|PASS`

尺＝⛔ 另立一把＝逐字照 §H510 ctrl 臂（同 `ENVBASE` 九项・同 `--quit-after 9000`・同 `-- --validate`・同 `fp9`・紧基准 `_tools/spr50_act3/logs/SPR50W3__ctrl.log`＝`8c25a8bf`／LF1059）・腿件 `_tools/spr51_break/SPR51B__reg_leg.sh` 面 `b5451640 → 1d1b2eda`（只**收紧**：面钉换本票面・对枚 6→7・新增 `ok=false` 口进 METRIC 与 VERDICT・⛔ 动既有判据一字）。

| 口 | 期望 | 实测 |
|---|---|---|
| 面号自证 | 7 枚全合 | `game_main bd14b0ca`・`weapons 7e29ae46`・`boss cac2c26b`・`validate 8f91886b`・`assets ccd34a3a`・`data ac37e52d`・`menu e2cf2958` ✔ |
| E1 指纹 | `a67ff557` 不漂 | **`a67ff557`・漂=0**・指纹 3 行逐字对照不等枚 **0** |
| validate | `problems=0` | `[SMOKE] validate problems=0`（枚=1）・脚本编译扫描 39/39（LF 件照样编） |
| 九段计数 | `checked==declared`・`failed=0` | 段枚=9・不符枚=**0**（CELL 8/8・ATTACH 11/11 png=87・S43-BELL 7/7・HERO-ATLAS 5/5・START-BUFFER 15/15・DIE 19/19・GSHADOW 19/19・S43-AUDIO 9/9・RESIDUE 17/17） |
| 错误面 | 全 0 | `^[ERR]`=0・含 `[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・`红=非零枚`=0・**`ok=false` 枚=0**（令之第 4 口）・`seed钉住`=2 |
| 卫生 | 0 | 真档内新于起程文件枚=0・`resources` porcelain=0・沙箱 `appdata_reg`・`[SMOKE-BREAK]`=0・`拍=落空`=0 |
| 收口 | — | raw `SPR51B__reg4.log`＝**`6e24b2e1`／941 LF／109,084 B**・`rc=0`・`RG|VERDICT|PASS`・driver `SPR51B__reg4.driver.txt` |

## §七・噪声逐条归因（⛔ 未解释项）

- 行数 941（基准 1059／reg3 943）＝差全在 `[S47-XICON-FALLBACK]` 回落**栈**（每枚带 7 行调用栈＋`at:`＋backtrace 头）。族集对照（基准 vs reg4）＝**reg4 独有族=[]（零新族）**・只每键次数抖（`book 7→1`／`cards 3→0`／`dot 1→3`／`ears 1→3`／`diamond 1→2`…）＝自动驾驶走到哪一屏的 UI 回落噪声・与 §H516 已归因同族。`WARNING: ObjectDB instances leaked` 基准 1＝reg4 1。
- `^ERROR` 1 枚＝`ERROR: 2 resources still in use at exit`＝引擎退出期计数族（基准 2／reg3 1／reg4 2）。
- `[SMOKE-RESIDUE] state=2670981940372460203→509254516667648290`・`留痕=60`・`排除 mini=6`：起始值三腿逐字同而尾态各异（基准 …-8338…／reg3 …+8121…／reg4 …+5092…）＝9000 拍切在战斗不同点的墙钟噪声・**行尾归一不改语义**（E1 与九段全合即此证）。

## §八・卫生与候裁

- ⛔ 刷冻结表＝表内 `:18 game_main 69b30ea7…`・`:39 weapons b80ef59d…` 两枚**现为陈旧面**（worktree 已 `bd14b0ca`／`7e29ae46`）＝**候您十取**・本窗 ⛔ 动表・⛔ commit・⛔ push・⛔ 动 index。
- 落件＝三枚新件全在 `_tools/s53_eol/`（gitignore 内）・raw/parse 分件照旧、`reg4` 新 TAG ⛔ 覆写（`reg2`／`reg3`／`reg4` 并存）、每腿先 `guard_instance.sh` rc=0、沙箱 APPDATA。
- 本票只动两枚件的**行尾字节**・零内容改动（§四 双向尺坐实）＝冻结面「内容」未变、盘面号变了。
- 另：留痕层《灰版纹理按怪种共享》票候您转・本窗 ⛔ 未获电令不得动工（本件只办行尾＋回归）。
- 复现＝`python _tools/s53_eol/SPR53__eol_norm.py`・`TAG=<新名> bash _tools/spr51_break/SPR51B__reg_leg.sh`
- ⛔ 本窗自宣通过・判收权在主理人（新规②）。
