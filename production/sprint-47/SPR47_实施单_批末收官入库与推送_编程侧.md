# SPR47・实施单・批末收官入库与推送・编程侧（v1・作者授权链齐）

> 授权：作者判断栏 12-13 22:4x 对「批末 git 收官」原话＝「**你看着来，我不想参与这个……看你的东西我觉得其实没什么问题，可以直接过**」＋新立常设口径「流程类一律主理人自决」。⇒ 本票为终局排程，⛔ 再候作者示下。**执行权在编程侧**：git 全部操作由你跑；主理人持票不代跑。

## 一・盘面基准（主理人 22:4x 现读・你动手前同趟复跑 `git status --porcelain=v1` 重锚）

- HEAD＝**d292062**「S46: project.godot 固化 960x540 基准」——**§H153 的 project.godot 双值账已由该提交结案**（盘 eed0440a 960×540＝新基线・status 中已无 project.godot）。收官队列该项**注销**。
- 现读变更面＝**45 M ＋ 13 D ＋ 198 ?? ・index 空**（`git diff --cached` 0 行）：
  - `scripts/` **14 枚 M**：assets／crate／game_main／game_state／hud／menu／pickup／player／prop／secret_wall／slug／turret／validate／weapons。
  - `resources/texture/` **22 M**（cellar_bg.png＋21 枚怪物基帧）＋ **12 ??**（hero128_atlas.png+import／bell_ghost_B.png+import／goblin_walk+idle／imp_walk+idle 四组 png+import）。
  - `production/` M 7・D 13（W8 退役件）・?? 186（sprint-44×110・sprint-41×63・sprint-40×5・sprint-43×4・sprint-42/45/46/47 各整目录 1 枚）。
  - 根面 M 3：AGENTS.md（+288 行级）・README.md（4 行）・production/sprint-21/SPR21-FROZEN.md5（46 行）。

## 二・commit 域与切分（点名 additions・⛔ `git add -A` ⛔ `git add .`）

**C1・生产码与在册件**：`scripts/` 14 枚逐名＋`resources/texture/` 34 枚逐名（M 22＋?? 12）。message 头建议「S45-S47 生产落地：hero128 接线 v5・goblin/imp 条带换版・器选页配装面・附门控更新」。
**C2・台账与文档**：`production/` 全域（含 13 枚 D 用 `git add -u production/sprint-42/` 一类**限定路径**登记删除＋sprint-40..47 各目录逐名 add）＋`README.md`＋`production/sprint-21/SPR21-FROZEN.md5`。
**C3・AGENTS.md 单独一枚**：它是作者权属法典、本次 +288 行非本批任何票产物。照收入库（盘＝正典原则）但**独占一个 commit**，message 注明「author-owned AGENTS.md snapshot at closeout——content not authored by batch」。⛔ 与 C1/C2 混载。
- ⛔ 射程外：`.godot/`、`_tools/`、`_backup/`（gitignore 已拦・⛔ `-f` 强加）・Roaming 存档域。
- 13 枚 W8 删除＝S43 裁定既成事实的镜像入库，RUNLOG 一行记账即可，⛔ 重开删除合理性讨论。

## 三・commit 前门控（硬前置 🔴・全趟 log 落 `_tools/s47_goblin_swap/logs/` 或收官专目录）

1. `--headless --path . --import` 真跑、rc 落盘（裁③前置闸——「cache 没变」⛔ 单腿定罪）。
2. validate `problems=0`・每探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0。
3. E1 指纹：`SMOKE_META_FINGERPRINT=1`・三档 ALL_MATCH。
4. smoke 存盘腿 `SMOKE_SAVE=1` 必带 `--quit-after 3200`（帧数不足即假绿・历史坑）。
5. churn 若跑：**`SMOKE_SEED` 必钉**、只比断言行、⛔ 对 `[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳行裁决。
6. 交件同页交**「scripts 14 枚 M 逐枚一句话清账」**（每枚改了什么、对应哪张票哪条线）——旧票 §五 欠账，随本票一并还。

## 四・push 规程（判连通只走 git 协议握手・⛔ HTTP 码）

```
git -c http.version=HTTP/1.1 push <一次性内联URL> HEAD:refs/heads/main \
    --force-with-lease=refs/heads/main:<push前 ls-remote 实测远端tip>
```
- 期望远端 tip **push 前现查**（`ls-remote`），⛔ 抄旧会话记忆。
- 内联 URL 趟不刷新本地 `refs/remotes/origin/main` ⇒ 收官对账一律 `ls-remote`，⛔ 按 `ahead` 计数判队列。
- 新证据沿用：默认 HTTP/2 会被中途复位（`Recv failure: Connection was reset`），HTTP/1.1 一次即通。
- ⛔ `--no-verify` ⛔ `--force`（无 lease）⛔ push 到 main 之外任何 ref。

## 五・收官序列与回执

1. 门控趟 → 2. C1/C2/C3 三枚 commit → 3. push＋ls-remote 对账 → 4. **回调主理人** → 5. 我复核冻结表（OK30／FAILED9 口径）并按需刷新一枚 + README 一行 → 6. 你补收官小 commit（同样点名 add）→ 7. 终 push。
- 交付＝RUNLOG append-only・每步命令原文＋rc・六字段指纹・逐节回件号。
- 门控任腿红：停、报我裁（改口径／改断言／改实现三选一权属在我），⛔ 自修断言。
- push 失败非红：按握手输出诊断网络形状重试至多一轮，仍败则报「环境阻塞」态，⛔ 记代码账。

## 六・禁止汇总

⛔ 任何 `-A`/`.` 级 add ⛔ AGENTS.md 内容改动（连排版都不许，C3 只快照）⛔ 动 `SPR21-FROZEN.md5` 内容（刷新=主理人权，你只提交我刷后的盘态）⛔ `git clean`/`reset`/`checkout .` 类抹工作树操作 ⛔ 未跑第三节门控即 commit ⛔ 拿 mtime 当"未动过"证据（裁②口径：md5 对预登记基线）。
