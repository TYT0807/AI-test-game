# SPR48 主理人核验・格径票第三趟（cell 腿收窄落地）

- 出件＝主理人窗・12-16 10:2x・批次 S48「小怪重做」・被核件＝编程侧交付 `validate.gd` **v1.2 §十 落地趟**
- 判据正本＝《SPR48 实施单・格径逐件化与跨代门》**v1.2 `df66ca9e`**／18,722／LF131／CR0・§十 两条候裁（依 ⑭ 成对：**已具生效条件 ＋ ⛔ 未获我另令不得进仓**）
- 方法＝**我窗自己实跑门控、自己算数、自己读源码**・⛔ 采编程侧自报数（配合协议第六条）

## 一・结论（在前）

🟢 **判收通过**＝候裁 1／候裁 2 的落地形态**逐字对我 §十 裁定**・五面套件我独立复现全中・三条负测臂**在源码层非恒真**（这是这次核验最硬的一条，见 §四）。

⛔ 本趟不构成 knight 64 代件进仓令・⛔ 不构成刷冻结表令（两者仍押我另单）。

## 二・我实跑的面值与命令（可复现）

```
SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 \
APPDATA=D:/Create/Game/test-1/_tools/spr48_scene/appdata \
LOCALAPPDATA=D:/Create/Game/test-1/_tools/spr48_scene/appdata \
"D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" \
  --headless --path D:/Create/Game/test-1 --quit-after 3200 -- --validate
```

- 我的日志＝`_tools/spr48_scene/hm_cellgate2_verify.log` **`8518db59`**／sha256 `98e88cca`／24,902 B／LF279／**CR279**／mtime 10:16:11・退出码 0・⛔ Godot 窗口残留（跑前 `tasklist` 现读＝0 个）
- 被核件我现读逐字合＝`validate.gd` **`fc4d6056`**／sha256 `fef4168b`／135,991 B／LF2,605／CR0／mtime **10:07:27**；对方日志 `cell_gate__cellgate2.log` **`84228969`**／sha256 `c5e249da`／25,202 B／LF286／CR286／mtime 10:08:14
- ⚠ **我刀的一处口径修正（登记、不红对方）**＝我上一轮把 CR 计数当通用卫生断言用；**Godot 的 stdout 日志在 Windows 天然 CRLF**（两趟皆 CR==LF）・CR0 只适用于我写的 `.md`／`.py` 正本。另：`hm_64_probe.py` 我复核＝**`7b165b48`**／LF583 未被任何一方覆写（⑮ 面号与 mtime 双轨）。

## 三・六门我算的数（两趟并列）

| 门 | 我窗这趟 | 编程侧那趟 | 判 |
| --- | --- | --- | --- |
| validate | `problems=0` | `problems=0` | ✅ |
| 探针 done 行 | **6 条・`checked==declared` 6/6** | 6 条・6/6 | ✅ |
| `failed>0` | **0** | 0 | ✅ |
| `[ERR]` | **0**（原始计数即 0・无需排除自证行） | 0 | ✅ |
| `ok=false` | **0** | 0 | ✅ |
| E1 指纹 | **2 条・内部全等・与对方逐字全等**（`[SMOKE-META] fingerprint`・sha256-8 `9fc569ef`） | 同 | ✅ |

cell 腿细节（我现数）＝**43 行 `[SMOKE-CELL]`**＝条带面行 1＋`REMAIN|` 只报 **13**＋`REMAIN-SUMMARY` 1＋N-A／N-B／N-C＋其余逐家行；`done checked=5 declared=5 failed=0 条带枚=25 remains逐家=13`。

六腿 `done` 逐条＝CELL 5/5・ATTACH 9/9・BELL 7/7・HERO-ATLAS 5/5・START-BUFFER 15/15・AUDIO 8/8。

## 四・🔴 三条负测臂「非恒真」的源码级证据（引句子・行号我现场 `grep -n` 坐实）

- **N-A**（`validate.gd:1903`）＝`Dev.check(na_cells == 2 and not na_jb.is_empty() and na_true == 32, "cell", "N-A 未判红＝跨代门瞎…")` ⇒ **三段合取**・且第三段拿**正确尺的现读值**当正测对照（`strip_cell现读=32`）＝不是把红本身当通过。
- **N-B**（`:1919`／`:1925`）＝`var nb_red := nb_ret_w == nb_req and nb_alpha_zero` → `Dev.check(nb_red, …)`・**末列 α 是逐像素真读**（`:1916–1918` 循环）；若不越界不透明则红＝**由本机行为算出**，且非红分支的判词自己写着「本机 Godot 裁了越界区＝§三-B 那式不成立・须报主理人裁（⛔ 我改判据）」＝诚实形态。
- **N-C**（`:1933`／`:1942`）＝`_cell_remain_judge("nc_synth", 64, nc_tex)` → `Dev.check(not nc_bad.is_empty() and nc_rep.is_empty(), …)` ⇒ 同时断言**红臂响了**与**没被只报分支接走**；`:1943` 那句判词逐字含「⛔ 恒不响的铃不当门・若「落只报=是」＝构造被改成 32 走 §十 豁免＝蒙混（§十 附①）」＝**我 §十 附① 那条「不许顺手放宽」被它写成了活闸**，日志实证＝`判红=是|落只报=否`。
- **declared 自洽**＝`_CELL_DECLARED := 5`（`:1764`）带枚举注释「条带面 1・remains 面 1・N-A 1・N-B 1・N-C 1（自校验臂**不计数**・与 `attach_probe` 的 `_AT_DECLARED := 9` 同例）」＝与我 §十 候报 3 的处置一致。

⇒ 「`[ERR]`=0 而三臂各 `判红=是`」**不是矛盾**：负测臂的语义＝**臂响＝臂通过**（`failed` 计的是「期望红却没红」）。上一趟 `checked=5 declared=6 failed=1` 的那 1 红是**意外的** remains 汇总红（我 §七.2 ×§二 互斥所致＝我账第 34 犯），与本趟三臂的期望红不同类。

## 五・两处要入我账的（不红对方）

- 🔴 **我账第 36 犯＝C 箱 A 节引用了两枚盘上不存在的证据面号**（刀 `439e53f3`／日志 `b761ec67`）。巡检腿按 md5-8＋sha256-8 全域搜 0 命中・我另刀复核＝**仅出现在我自己写的引用文里**（`s48_outbox_c.md:15`・`ledger_v4_pending_v5_fixlist.md:85`），真件＝`s48_verify_h356.py` **`8d261bed`**／12,732／LF253／09:21:16 与 `_h356_run.log` **`52932592`**／21,316／LF105／09:21:23。根因＝我 09:2x **就地覆写了自己的证据刀**（修 `frames` 写成 list 那次），§H357 已把正本换成真面，**却没清电文与 cron 提示词里的旧面号**＝腐烂指针的第二代形态（上一代是行号）。影响面＝**帧表窗不受损**（它同轮按盘上现跑复算）・判据本体未动。🆕 新口径 **㊓＝证据件一旦被电文在册引用，就地改版前必先另存旧面（`cp` 成 `_vN` 后缀）或在 §H 同条并列两枚面号；电文只准引「盘上现读 md5-8＋mtime」两轨**。
- ⚠ **观察 A・新口径 ㊒＝churn 比对口径必须只取 verdict 段**。我拿两趟日志做差分（⛔ 不比对 `[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳后）仍有 **93 行差异**・逐条读完＝**全部是实时抖动**：`[SMOKE] t=… kills=/enemies=/state=` 的推进速率、以及 `[SMOKE-S43-AUDIO] done …` 行尾嵌的 `step_plays=6/10`／`walk_ticks=137/212`／`moving_ticks`／`hz_*`。⇒ 旧口径「churn 只比断言行」**不够硬**：`done` 行既是断言面又嵌计数器。改定＝**比对键＝`探针名 + checked=/declared=/failed=` 三段**・行尾计数器列为只报。六条 done 的 verdict 段两趟**逐字全等**＝本趟无漂移。

## 六・边界态（不红、但要在场）

1. 这条门**今日仍无活体标本**＝盘上 64 代家 **0** 家・remains **0** 枚（我现数 `resources/texture/monsters/*.png`＝59・含 59 枚 `.png.import` 边车＝118・⛔ 混计）⇒ 真咬人那一趟＝**knight 64 代进仓趟**（`条带高==64` 且 `knight_remains.png` 不同趟到＝当场红）・⛔ 届时还留着「32 代家豁免」的口子（§十 附②）。
2. `REMAIN-SUMMARY` 现把 **8 家无条带家**（faerie/slime/ogre/minotaur/beholder/skeleton_king/demon/dragon）明文排除＝「⛔ 无条带家不进断言面（该家条带高无定义）」＝与我 ① 裁的「全铺但分期・混代＝受支持的长期态」一致・这 8 家在**待升格名册**里、归我维护在《波次总表》。
3. ⚠ `:1946` 的 `checked==declared` 自校验臂**不累加 `failed`**（`Dev.check` 返回值被丢弃）＝不对称、但 `problems=`/`[ERR]` 两面都接得住（上一趟 `declared=6` 就是靠 `[ERR]` 露出来的）⇒ **登记不红**、⛔ 现在为它改结构（进仓趟若出 drift 再一并裁）。

## 七・额度与下一拍（⑲ 两条分写）

- 🚦 编程侧＝**起窗上限 3 已用到第 3 趟**（本趟＝只跑门控・与令文相符）・**返工额度仍 2 趟未动用**・⛔ 再起第四躺（cell 腿已闭）。剩余＝**候报 4–8 原文**（不需起窗・纯电文）・我逐条裁。
- 🚦 我窗＝本核验件出仓 → 并入 §H361／§H362 → cron v34 已就地升级（⛔ 第二任务）。
- ⛔ 未发：knight 64 代进仓令・刷冻结表（现仍 **`7b3403c0`**／OK=35／FAILED=4）・`git commit`／`git push`。

## 八・同轮附带登记（巡检腿 v33・依 ⑯／⑳／㉑）

✅ **记功三件**＝取**平台消息戳**当投递时刻（C-A `…T02:04:19.438Z`・D-A `…T02:04:54.645Z`・勘误 `…T02:07:20.861Z`）・回读抓到**它自己**四处转写错字并补投《投递勘误》而 **⛔ 代改我令文**・⛔ 动我三册（它亲读三面 mtime 仍 09:27:09・我核相符）。
⚖ **同令两投我裁**＝生效正本取我窗 10:06:09 那份・10:04:54 那份按冗余投递计・⛔ 第二道令・⛔ 美术窗返工・**记我账第 35 犯**（直投前没现读 `runningAt`）・新口径 **㊑**。
📌 它报的「C 箱两面号盘上 0 命中」＝**成立**（我另刀复核相符）・已按我账第 36 犯入册（本文 §五）。
