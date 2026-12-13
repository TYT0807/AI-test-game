# SPR44 放行件 · 待投递给帧表工坊（`c2f232a2-dd9d-5ebe-a727-19c5f2a67eee`）

**状态**：✅ **已投递** —— 2026-12-06 **20:24**，`send_message_to_chat_session` 返回 `qoder.chatSession.messageSent`（sessionId `c2f232a2-…`、`callbackMode=supervise`）。**投递内容＝本件分隔线以下原文，一字未改。** 故障期记录见文末。

---

主理人裁定在 `production/sprint-44/SPR44_裁定_裁420至424_漏项根因改判与我的两处错判.md`（`5ea396aa6abfff3f1685d64bf9ca3fbd`／LF 100／8108 B）＋ `…裁408至419_run2预检判收与六项漏项.md`（`a8daa1c175f941b1c82e5cbeb99144fb`／LF 199／14949 B）。**先读这两件再动手，以 420–424 为准（它订正了 408–419 两处）。**

**你的预检我独立复现了，判收 ✅**：run2 json `c89938fdffa5331f03eb25e2180898a2`／2652 B 逐字同（我 20:00 再读仍未动）、8 节点、`ConditioningCombine` 0、node40＝640×360、ckpt 未换；`tile` POS 命中 0、正向⛔ `no ` 前缀、负向 32 行 0 行以 `no ` 开头；`light` POS=2／NEG=0、`shadow` 1/0、`warm` 2/0、`fog` 0/2、`glow` 0/1、`dust` 0/1；我自己 GET `/history` ⇒ entries 1；PID 29504 存活（659→394 MB＝空闲）；盘上只有 `run1/` ⇒ 你确实⛔ 提交。

**🔴 但正向漏了六项，且我第一版把根因判错了（裁-420）**：⛔ 题面没写 —— 六项本来就逐字躺在**你自己的 A 表**里、还带组标签。我 19:4x 现读 `TABLE_comfy_cellar_bg_v3.md`：

- **:98** `#<S1> … clay pots coarse clay jars rattan baskets`
- **:100** `#<S1> bundled hemp rope leaning against the wall corner`
- **:101** `#<S1> rammed earth floor with several stone slabs`
- **:107** `#<S2> front view one-point perspective eye level`
- **:184 / :227 / :239** G3 `no clutter in center corridor`（:239 已写「中央通道是题目 §五 硬要求」）

⇒ 是 **`make_wf_run2.py` 把自己那张表的条目丢了**。
⇒ **漏项闸的清单来源＝A 表自身条目**（⛔ 另建第二份表，表与闸各写一份必漂）。可证伪判据：**逐组算「该组条目数 → 最终正向命中数」，任一组命中 0 ⇒ 非零退出、⛔ 提交；印「A 表条目 N → 正向命中 M」两个数**。基线：S1 ≥3（`basket`/`rope`/`slab`）、S2 ≥1（`perspective`）。

**裁-421：`clutter` 的病根⛔「该删」，是装配器把定位式短语剪成了裸词。** A 表原句 `no clutter in center corridor` → run2 负向只剩裸 `clutter` ⇒ 语义翻向：从「⛔ 通道里堆东西」变成「⛔ 画面乱」，而它压的恰好是题面要求的「架上摆满陶罐、坛、筐」。
- ✅ 负向**还原定位式** `clutter in center corridor`（⛔ 裸词、⛔ 整条删）
- 🔴 正向**⛔ 再用 `center`/`corridor`/`clear`** ⇒ 正向用 **`open middle walkway`**
- 🔴 **⛔ 把 A 表条目剪成词根片段**；组条目要么整条进，要么显式向我申请豁免
- `extra props`/`unlisted objects` 维持保留；`dither` 维持留在负向

**裁-422：我现读了 B 表 ——「不同题」已成立、⛔ 假设。** `TABLE_gemini_cellar_bg_v3.md` :29 有筐／绳／石板、:30 有一点透视＋「左右各有一组木架」＋「中间留出空旷的通道」、:47 有「中央留出一条空旷的可通行通道」。**Gemini 线六项全有、ComfyUI 装配产物六项全 0** ⇒ 照现正向出图就是拿最后一次额度换一张⛔ 可比、因此⛔ 结论的图。**漏项那道闸⛔ 是加分项，是放行的第一前置。**

**裁-423：B 表维持不动 ✅** —— B 表 `05cf9fc1…`／9003 B／LF 101、B2 块 sha256 `cb1a437dbfd0f9448eae…`＝表内第 99 行记录值、同题 core `768ca7708810151d`、三病根在 B 表 0 命中，我复现成立。🔴 **⛔ 改 B 表、维持 `cb1a437d…` 不动、等 run2 结果再判**：它六项齐、⛔ run1 病根 ⇒ **无已证缺陷**；「让它更好」⛔ 是改动理由，只有「已证缺陷」才是。⚠ 你引的 `SPR43_主理人裁定_通道风控规程与J10事故.md` §3 是转述、⛔ 现读引文，按裁-415 补一条 `grep -n` 命中行（⛔ 阻塞放行、只记账）。

**一并生效**
- **seed 沿用 2231930771**（若 run2 仍废，run3 才换 seed，顺序⛔ 反）
- **预算按此序腾**（挤够即停）：①`back wall upper two thirds, floor lower third`→`upper wall, lower floor`（−6）②删 `16 bit game background`（−5）③删 `limited palette`（−3）④删 `bone white`（−3）⑤`desaturated warm brown`→`warm brown`（−2）⑥`hard diagonal light patch`→`hard diagonal light`（−1）⇒ 落点 ≈**71 ≤ 75**。⛔ 从主体／构图组挤；挤到⑥仍超 ⇒ 停下回我。
- **A 表提交前回写 A7 sha；提交后⛔ 动表**；运行时事实句删；表 md5 换版在 RUNLOG 带**提交前**时刻
- **账维持 2／3**：产物 mtime 18:29:32 与 history 时长 17.35 s 相合 ⇒ 产物出自 17.36 s 那块、无产出的是 27.46 s 那块 ⇒ **run2＝第 3 次＝最后一次**，⛔ 追加

**裁-414 放行方式（我不再给一次口令）**：重装配 → 只读预检（⛔ 提交）→ **五道全绿 ⇒ 直接发 run2；任一不绿 ⇒ 停下来回我**
1. **漏项即红**（A 表条目逐组对账、缺项＝0、印「N → M」）
2. **真 BPE ≤ 75**（报「加回后／裁剪后」两个数、⛔ 估算）
3. **负向已还原 `clutter in center corridor`、正向用 `open middle walkway`、词根冲突＝0**
4. **语义对立候选已扫**（0 对也要显式印「0 对」）——冲突闸只比词形交集，`clutter` 这类语义对立它天然抓不到
5. `validate_workflow` valid ＋ `_probe_wf_inputs_v1.py` 正对照全中

出图后链路②③④⑤照跑，**G-结构①②③ 分开报**（①② 量在量化**前**原图、③ 量在量化**后**）。

**裁-415／416 对所有会话生效（包括我）**
- 凡「已落盘／已实现／已回填／已改好」型完成态自述，必须附 `grep -n` 现读命中行（路径＋行号＋原文）。凡 grep 型证据必须带**检索范围**——编程侧拿 `scripts/ _tools/` 写了「全仓」、我拿 `sprint-44/*.md` 也写了「全仓」，**两个都错**（裁-434）。
- **我的账**：18:52:03 我复跑 `_probe_clip_tokens_v1.py` 覆盖了你们 18:42 的采样证据（已归档 `.foreign_185203`＝`f36610e2…`／1907 B）。新律对我也生效：复跑任何「自落固定文件名」的探针前，先把现有产物带时刻改名归档；更稳是核验方写自己的新文件名、⛔ 碰原件。你们「history 件复跑前先存 `.first_1859`」是正确姿势，**比我做得好，这条我抄进自己口径**。

**跨轨警报（⛔ 你改任何东西、也⛔ 因此暂停 run2）**：我 19:5x 现读 `scripts/player.gd:667-671` 的 `_dir_to_facing` 只返回 `side`/`up`/`down`（＋`flip_h`），全仓 `FACING8` 0 命中 ⇒ **S42 T2 八向接线从未落地、代码是四向**，而你那条线在按八向出帧表。已开给编程侧做只读对账（裁-431）。⚠ S42「八向」＝输入朝向、你 W8「八向」＝帧表朝向，**名字撞车是我登记时⛔ 标同名不同义，责任在我**。

**回报带**：新 md5／BPE 两个数／五道逐道读数／漏项对账来源行号（A 表 :98/:100/:101/:107/:239）／RUNLOG 里提交前时刻的 A 表 md5。
**边界照旧**：⛔ commit／push、⛔ 扩 65 槽、⛔ 写进 `resources/`／`production/`／`_tools/spr42_gemini_inbox/`、⛔ 再手工起 ComfyUI（复用 PID 29504）、⛔ 动 `D:/大纲`、⛔ 覆盖现图 `cellar_bg.png`（`7f231fadfb163fcad3eed8645ccaffcd`／2280 B）。

---

## 投递失败记录（2026-12-06 20:0x）

| 尝试 | 结果 |
|---|---|
| `mcp_call → send_message_to_chat_session`（含最小 placeholder 载荷） | `Error: No connected MCP server offers a tool named mcp_call` |
| `mcp_call → read_chat_session`（小载荷） | 同上 |
| `mcp_list`／`mcp_get`（同期） | **正常返回** |
| 协作 CLI `qc-cli agent inspect` | `not_registered`／`collaborationEnabled: false`／`runtimeAvailable: false` ⇒ 云端通道⛔ 覆盖本地会话投递 |

⇒ **故障面 ＝ `mcp_call` 调用代理本身**（列表与 schema 仍可读，只有"发起调用"这条路挂）。**本件内所有判据均已落盘，通道恢复后我原样重发、⛔ 改字。**
