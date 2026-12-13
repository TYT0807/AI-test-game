# census v4・第一遍（只交甲桶）｜WF134｜定版 2026-12-09 21:38:03

**本件与第二遍成对**：第一遍的数**不能**直接拿去问作者「乙／丙′ 能不能删」——那些桶里有一部分是被甲桶养着的・甲一落地就变（主理人 21:28 §一）。

## 一、每桶一句可判真伪的定义（⛔ 只列名不给判据）

- **甲**：判据：`name.endswith(".py")` ∧ 受控面 f1＝0 ∧ 词干真引用 f2real＝0 ∧ inbox 内被提到 f3＝0 ∧ 不在 `_prewrite/` ∧ 非「有正本的 BK 备份」　⇒　含义＝**没有任何东西靠它活**・删它不塌任何面・⛔ 依赖其它桶的结论（先手面）
- **乙**：判据：`path.startswith("_tools/spr42_gemini_inbox/_prewrite/")` ∧ f1＝0　⇒　目录即判据・**但桶内逐枚仍分 REAL／GHOST／ZERO**・⛔「整片可删」（主理人 21:27 §五 已坐实乙里有 REAL）
- **丙**：判据：在**上轮点名册 §丁**（path＋md5 双锁命中）∧ f1＝0 ∧（f3＝0 ∨ 全部调用者＝一次性死刀）　⇒　删它必须**同批**连养它的死刀一起删・⛔ 只删被养的面
- **丙′**：判据：不在点名册 ∧ f3>0 ∧ 全部调用者都是一次性死刀　⇒　结构同丙・本批⛔ 向作者申请・只报存在
- **丁**：判据：`BAK` 形如 `*.bak_pre_round*` ∧ **正本在盘**（全仓现扫同名）∧ f1＝0 ∧ f3＝0　⇒　词干命中全部归正本・备份是中途快照＝**结构性假引用**・f2real 因此归零
- **旁**：判据：f1＝0 ∧ f2real＝0 ∧ f3＝0 ∧ 非刀 ∧ 非 BK 备份 ∧ 不在 `_prewrite/`　⇒　**本批不动**・既不计入可删、也不计入不可删・它是「下一批的候选面」・本件只报它的构成
- **留**：判据：f1>0（受控面逐字引到）**或** 在点名册但有活刀引用 **或** f2real>0 **或** f3 有活调用者　⇒　⛔ 本批不碰・其中「唯一调用者在甲桶」的那几枚＝**伪保护**・见第二遍

## 二、第一遍桶账（闭合 581 ＝ 穷举面 581・⛔ 与旧数比）

| 桶 | 枚数 | 字节 | REAL | GHOST | ZERO |
|--|--|--|--|--|--|
| 甲 | 24 | 158,136 | 0 | 24 | 0 |
| 乙 | 16 | 340,791 | 4 | 12 | 0 |
| 丙 | 25 | 140,033 | 25 | 0 | 0 |
| 丙′ | 210 | 3,984,849 | 210 | 0 | 0 |
| 丁 | 39 | 3,498,167 | 0 | 39 | 0 |
| 旁 | 137 | 1,628,291 | 0 | 135 | 2 |
| 留 | 130 | 6,646,356 | 130 | 0 | 0 |

## 三、甲桶逐枚（第一遍唯一可执行面・24 枚／158,136 B）

**先手**栏＝这把甲刀正被别的件当引用源・**先删它＝那几枚的保护当场塌**・共 **17** 把。

| 件 | 类 | md5-8 | 字节 | mtime | f1 | f2 | f2real | f3（提到的刀） | 先手 |
|--|--|--|--|--|--|--|--|--|--|
| `_tools/spr42_gemini_inbox/_patch_Tgate_v1_1.py` | GHOST | 71f3dd84 | 7,108 | 2026-12-09 18:08:01 | 0 | 0 | 0 | — | 🔴 是・养了 1 枚：`wf_TK_v5_die_rework_Tgate_v1.py` |
| `_tools/spr42_gemini_inbox/_patch_Tgate_v1_2.py` | GHOST | 1eabcb28 | 4,984 | 2026-12-09 18:21:10 | 0 | 0 | 0 | — | 🔴 是・养了 1 枚：`wf_TK_v5_die_rework_Tgate_v1.py` |
| `_tools/spr42_gemini_inbox/_patch_Tgate_v1_3.py` | GHOST | cca196da | 4,897 | 2026-12-09 18:23:52 | 0 | 0 | 0 | — | 🔴 是・养了 2 枚：`project_baseline_v3.json`、`wf_TK_v5_die_rework_Tgate_v1.py` |
| `_tools/spr42_gemini_inbox/_patch_doc_v2_1.py` | GHOST | 8b8b3463 | 8,055 | 2026-12-09 18:11:30 | 0 | 0 | 0 | — | 🔴 是・养了 4 枚：`SPR45_cd_行12_内联件_v1.md`、`SPR45_die行_c0_发单件_v1.md`、`SPR45_点单回件_die行回炉_发单件_v2.md`、`wf_TK_v5_die_rework_Tgate_v1.py` |
| `_tools/spr42_gemini_inbox/_probe_d013690d_trace_v1.py` | GHOST | 444a9ca2 | 3,526 | 2026-12-07 21:11:22 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/_why_r6c1.py` | GHOST | 80f17868 | 943 | 2026-12-06 15:56:24 | 0 | 0 | 0 | — | 🔴 是・养了 1 枚：`PROJ_row6_unassigned_42f4a694.png` |
| `_tools/spr42_gemini_inbox/audit_canon57_v1.py` | GHOST | fa01a0f3 | 9,617 | 2026-12-07 20:38:42 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/build_reroll_v4.py` | GHOST | 97582621 | 8,486 | 2026-12-06 14:37:30 | 0 | 0 | 0 | — | 🔴 是・养了 3 枚：`PROMPT_GEMINI_重掷件_v4.md`、`check_batch_v3b_s44.py`、`check_v3c_s44.py` |
| `_tools/spr42_gemini_inbox/build_reroll_v5_R4.py` | GHOST | 7710f252 | 3,555 | 2026-12-06 14:44:50 | 0 | 0 | 0 | — | 🔴 是・养了 1 枚：`PROMPT_GEMINI_重掷件_v5_R4.md` |
| `_tools/spr42_gemini_inbox/check_v4_s44.py` | GHOST | 566d5a19 | 8,226 | 2026-12-06 14:43:45 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/check_v5_s44.py` | GHOST | 13a9b240 | 7,833 | 2026-12-06 14:52:37 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/check_v5b_s44.py` | GHOST | 2dd78d93 | 3,403 | 2026-12-06 14:54:28 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/gate_note_fix2_capture_v1.py` | GHOST | 18973217 | 5,218 | 2026-12-07 20:45:29 | 0 | 0 | 0 | — | 🔴 是・养了 4 枚：`SPR44_刀4执行台账_v1.md`、`SPR44_刀4执行台账_v1.md@pre_tappend_3ad22bd9.bin`、`SPR44_刀4执行台账_v1.md@pre_tappend_561d956c.bin`、`knife42_note_fix2_v1.py` |
| `_tools/spr42_gemini_inbox/knife42_logfix3_v1.py` | GHOST | 14829093 | 5,050 | 2026-12-07 20:44:40 | 0 | 0 | 0 | — | 🔴 是・养了 2 枚：`knife42_ledger_note_append_v1.py`、`knife42_note_fix2_v1.py` |
| `_tools/spr42_gemini_inbox/log_note_fix1_v1.py` | GHOST | eef9a083 | 2,534 | 2026-12-07 20:42:28 | 0 | 0 | 0 | — | 🔴 是・养了 2 枚：`SPR44_刀4执行台账_v1.md`、`knife42_ledger_note_append_v1.py` |
| `_tools/spr42_gemini_inbox/scan_transcript_imgs.py` | GHOST | 646aedf4 | 1,461 | 2026-12-06 14:55:26 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/tf_recompute_v1.py` | GHOST | 091c6f4c | 23,467 | 2026-12-08 20:19:24 | 0 | 0 | 0 | — | 🔴 是・养了 2 枚：`pngio.py`、`project_baseline_v3.json` |
| `_tools/spr42_gemini_inbox/tg_hash_label_audit_v1.py` | GHOST | fb006840 | 6,178 | 2026-12-08 20:25:27 | 0 | 0 | 0 | — | 🔴 是・养了 0 枚：否 |
| `_tools/spr42_gemini_inbox/wf_PIPE_c0_postquant_v1.py` | GHOST | 7dc96761 | 13,791 | 2026-12-09 18:43:23 | 0 | 0 | 0 | — | 🔴 是・养了 2 枚：`SPR45_die_f0_postquant_run_v1.log`、`wf_TK_v5_die_rework_Tgate_v1.py` |
| `_tools/spr42_gemini_inbox/wf_TK_v6_delbatch_innerdeps_v1.py` | GHOST | 39d369b6 | 2,907 | 2026-12-09 20:22:13 | 0 | 0 | 0 | — | 🔴 是・养了 4 枚：`GEN_accept_idle.json`、`TG_delbatch_inner_deps_v1.json`、`TG_delbatch_scan_v1.json`、`emit_report_block.py` |
| `_tools/spr42_gemini_inbox/wf_TK_v6_delbatch_roster_v1.py` | GHOST | 9020d2ab | 3,275 | 2026-12-09 20:23:10 | 0 | 0 | 0 | — | 🔴 是・养了 6 枚：`TG_delbatch_inner_deps_v1.json`、`TG_delbatch_rwtriage_v1.json`、`TG_delbatch_scan_v1.json`、`emit_report_block.py`… |
| `_tools/spr42_gemini_inbox/wf_TK_v6_delbatch_rwtriage_v1.py` | GHOST | bc083d54 | 3,368 | 2026-12-09 20:22:34 | 0 | 0 | 0 | — | 🔴 是・养了 3 枚：`TG_delbatch_inner_deps_v1.json`、`TG_delbatch_rwtriage_v1.json`、`TG_delbatch_scan_v1.json` |
| `_tools/spr42_gemini_inbox/wf_TK_v6_delbatch_scan_v1.py` | GHOST | ecd04877 | 7,967 | 2026-12-09 20:20:43 | 0 | 0 | 0 | — | 🔴 是・养了 1 枚：`TG_delbatch_scan_v1.json` |
| `_tools/spr42_gemini_inbox/wf_TK_v6_delbatch_writeroom_v1.py` | GHOST | 2a156887 | 12,287 | 2026-12-09 20:24:32 | 0 | 0 | 0 | — | 🔴 是・养了 12 枚：`GEN_accept_walk.json`、`SEND_F-ο-v2_取证方案_v1.md`、`SEND_F-ο-v2_取证方案_v1.md`、`SPR44_主理人核验_Aprime收口与churn尺失效.md`… |

## 四、旁桶到底是什么（主理人 21:28 §三 追问）

- 第一遍旁＝**137 枚／1,628,291 B**・分类 **REAL 0／GHOST 135／ZERO 2**。
- 判据（可反查）：旁＝`f1＝0 ∧ f2real＝0 ∧ f3＝0 ∧ 非.py ∧ 非BK备份 ∧ 不在_prewrite`。所以旁桶里**结构上不可能有 REAL**（REAL 的定义就是这三项之一非零）・上一版那个「旁 REAL 0」不是发现，是**同义反复**・我在桶序里没给它任何判决权。
- 那 101（本趟实算 2）枚 ZERO 在四问里**什么都不是**：既不在可删面、也不在不可删面・因为删除授权是**按点名册**发的・旁不在册。旁桶的用途只有一个＝**下一批的候选面**。
- 旁按后缀构成：`.import` 48、`.txt` 38、`.md` 20、`.png` 15、`.json` 13、`.log` 2、`.bak_prepatch` 1。
- 结论一句话：**旁＝本批不动**・要动它得另开一批授权・我不会把它混进今天这四问。

## 五、甲桶之外我**不**在本遍请求任何删除

- 乙／丙／丙′／丁／留 五桶在第一遍只是**分类**・⛔ 作可删面・理由见 §一 与第二遍件。
- ⛔ 合成一个总数（主理人 21:09 §四-4 律）・四问各自成问。

