# census v4・第二遍（甲删后重算・纯内存模拟）｜WF134｜定版 2026-12-09 21:38:03

**前提**：第一遍甲桶 **24 枚／158,136 B** 已在内存里从引用面剔除（三来源＝受控面 f1／词干 f2real／inbox 内 `.py` 提及 f3 中・只有 f3 会变）・**盘上未删任何字节**（本件只写自己那四个出口件）。

## 一、两遍对照（⛔ 拿第一遍的数去问作者）

| 桶 | 第一遍枚数 | 第二遍枚数 | 差 | 第二遍 REAL／GHOST／ZERO | 第二遍字节 |
|--|--|--|--|--|--|
| 甲 | 24 | 0 | -24 | 0／0／0 | 0 |
| 乙 | 16 | 16 | +0 | 3／13／0 | 340,791 |
| 丙 | 25 | 25 | +0 | 25／0／0 | 140,033 |
| 丙′ | 210 | 201 | -9 | 201／0／0 | 3,765,089 |
| 丁 | 39 | 39 | +0 | 0／39／0 | 3,498,167 |
| 旁 | 137 | 146 | +9 | 0／144／2 | 1,848,051 |
| 留 | 130 | 130 | +0 | 130／0／0 | 6,646,356 |

闭合：第二遍 557 ＝ 穷举面 581 − 甲 24 ✅・桶迁移 **9** 枚・因甲而活 **10** 枚。

## 二、因甲桶而活的件（＝第一遍被误当"有引用"保护的伪保护面）

| 件 | 第一遍桶 | 第二遍桶 | 原调用者（全在甲桶） | 现分类 |
|--|--|--|--|--|
| 件 | 第一遍桶 | 第二遍桶 | 原调用者（全在甲桶） | 现分类 |
|--|--|--|--|--|
| `_tools/spr42_gemini_inbox/PROMPT_GEMINI_重掷件_v4.md` | 丙′ | 旁 | `build_reroll_v4.py` | GHOST |
| `_tools/spr42_gemini_inbox/PROMPT_GEMINI_重掷件_v5_R4.md` | 丙′ | 旁 | `build_reroll_v5_R4.py` | GHOST |
| `_tools/spr42_gemini_inbox/SEND_F-ο-v2_取证方案_v1.md` | 丙′ | 旁 | `wf_TK_v6_delbatch_writeroom_v1.py` | GHOST |
| `_tools/spr42_gemini_inbox/SPR45_die_f0_postquant_run_v1.log` | 丙′ | 旁 | `wf_PIPE_c0_postquant_v1.py` | GHOST |
| `_tools/spr42_gemini_inbox/SPR45_die行_c0_发单件_v1.md` | 丙′ | 旁 | `_patch_doc_v2_1.py` | GHOST |
| `_tools/spr42_gemini_inbox/SPR45_点单回件_die行回炉_发单件_v2.md` | 丙′ | 旁 | `_patch_doc_v2_1.py` | GHOST |
| `_tools/spr42_gemini_inbox/TG_delbatch_inner_deps_v1.json` | 丙′ | 旁 | `wf_TK_v6_delbatch_innerdeps_v1.py`、`wf_TK_v6_delbatch_roster_v1.py`、`wf_TK_v6_delbatch_rwtriage_v1.py`、`wf_TK_v6_delbatch_writeroom_v1.py` | GHOST |
| `_tools/spr42_gemini_inbox/TG_delbatch_rwtriage_v1.json` | 丙′ | 旁 | `wf_TK_v6_delbatch_roster_v1.py`、`wf_TK_v6_delbatch_rwtriage_v1.py` | GHOST |
| `_tools/spr42_gemini_inbox/TG_delbatch_scan_v1.json` | 丙′ | 旁 | `wf_TK_v6_delbatch_innerdeps_v1.py`、`wf_TK_v6_delbatch_roster_v1.py`、`wf_TK_v6_delbatch_rwtriage_v1.py`、`wf_TK_v6_delbatch_scan_v1.py`、`wf_TK_v6_delbatch_writeroom_v1.py` | GHOST |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_5eb9ed5d/_tools/spr42_gemini_inbox/SEND_F-ο-v2_取证方案_v1.md` | 乙 | 乙 | `wf_TK_v6_delbatch_writeroom_v1.py` | GHOST |

**因甲而活件在本趟的落点（前 10）**：`PROMPT_GEMINI_重掷件_v4.md`→旁；`PROMPT_GEMINI_重掷件_v5_R4.md`→旁；`SEND_F-ο-v2_取证方案_v1.md`→旁；`SPR45_die_f0_postquant_run_v1.log`→旁；`SPR45_die行_c0_发单件_v1.md`→旁；`SPR45_点单回件_die行回炉_发单件_v2.md`→旁；`TG_delbatch_inner_deps_v1.json`→旁；`TG_delbatch_rwtriage_v1.json`→旁；`TG_delbatch_scan_v1.json`→旁；`SEND_F-ο-v2_取证方案_v1.md`→乙


## 三、乙桶（`_prewrite/` 备份林・甲删后逐枚）

目录账：`_prewrite/` 在盘 **21 枚／1,145,082 B**・乙桶（f1＝0 者）**16 枚／340,791 B**・另 0 枚有受控面逐字引用・按桶序落「留」。⛔「备份林整片可删」这句话・逐枚分类如下。

| 件 | 类 | md5-8 | 字节 | mtime | f1 | f2 | f2real | f3（提到的刀） | 幽灵（账件台） | 因甲／活源 |
|--|--|--|--|--|--|--|--|--|--|--|
| `_tools/spr42_gemini_inbox/_prewrite/BAK_5eb9ed5d/_tools/spr42_gemini_inbox/SEND_F-ο-v2_取证方案_v1.md` | GHOST | 5eb9ed5d | 6,555 | 2026-12-07 17:51:05 | 0 | 0 | 0 | — | 3 | 因甲而活（甲删即塌）・原调用者 `wf_TK_v6_delbatch_writeroom_v1.py` |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_crfix/production/sprint-44/SPR44_主理人核验_Aprime收口与churn尺失效.md` | REAL | aef4c789 | 264,398 | 2026-12-07 21:16:40 | 8 | 0 | 0 | — | 5 | 另有活源・受控面 f1＝8／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_pre_s39/production/sprint-44/SPR44_主理人核验_Aprime收口与churn尺失效.md` | REAL | 5b51f87e | 237,006 | 2026-12-07 20:45:24 | 8 | 0 | 0 | — | 5 | 另有活源・受控面 f1＝8／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/_tools/spr44_scene/logs/s44_frozen39_sidecar_v1.csv` | GHOST | f42dfafb | 3,878 | 2026-12-07 21:33:57 | 0 | 0 | 0 | — | 4 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/_tools/spr44_scene/logs/s44_frozen39_sidecar_v1.csv.import` | GHOST | cd694f4e | 286 | 2026-12-08 18:12:24 | 0 | 0 | 0 | — | 1 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/production/sprint-43/SPR43_实施单_编程侧_真八向.md` | REAL | e875fede | 6,996 | 2026-12-08 08:38:04 | 2 | 0 | 0 | — | 3 | 另有活源・受控面 f1＝2／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/production/sprint-43/SPR43_设计实稿_真八向.md` | REAL | 8beb1b94 | 10,783 | 2026-12-08 08:38:04 | 1 | 0 | 0 | — | 4 | 另有活源・受控面 f1＝1／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/production/sprint-43/SPR43_验证口径_真八向.md` | REAL | af9a77d8 | 6,897 | 2026-12-08 08:38:04 | 0 | 0 | 0 | `hero_page_offline_v1.py`×1 | 5 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 `hero_page_offline_v1.py` |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/production/sprint-44/SPR44_主理人核验_Aprime收口与churn尺失效.md` | REAL | 70d13878 | 285,108 | 2026-12-07 21:28:55 | 8 | 0 | 0 | — | 5 | 另有活源・受控面 f1＝8／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/production/sprint-44/SPR44_刀③_AGENTS附款_文本块_v1.md` | GHOST | aad6767a | 11,063 | 2026-12-07 22:14:07 | 0 | 0 | 0 | — | 3 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/BAK_s50/production/sprint-44/SPR44_收官实施单_三刀.md` | GHOST | b1ebad44 | 10,124 | 2026-12-07 21:32:18 | 0 | 0 | 0 | — | 3 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r15_17a1d2a5.bin` | GHOST | 17a1d2a5 | 26,841 | 2026-12-08 18:14:34 | 0 | 0 | 0 | — | 19 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r18tbl_1b0f76fc.bin` | GHOST | 1b0f76fc | 27,102 | 2026-12-08 18:27:39 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r21_17a1d2a5.bin` | GHOST | 17a1d2a5 | 26,841 | 2026-12-08 18:54:42 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r21_fc5c164f.bin` | GHOST | fc5c164f | 27,662 | 2026-12-08 18:54:42 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r21b_d6594992.bin` | GHOST | d6594992 | 27,959 | 2026-12-08 18:55:47 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r22_5a889268.bin` | GHOST | 5a889268 | 27,958 | 2026-12-08 19:58:52 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_s45r29_98a5a6a1.bin` | GHOST | 98a5a6a1 | 28,033 | 2026-12-08 20:15:44 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_出厂色板唯一表_v2.md@pre_tappend_f65038aa.bin` | GHOST | f65038aa | 26,841 | 2026-12-07 18:29:28 | 0 | 0 | 0 | — | 3 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_刀4执行台账_v1.md@pre_tappend_3ad22bd9.bin` | REAL | 3ad22bd9 | 42,412 | 2026-12-07 20:44:10 | 0 | 0 | 0 | `knife42_note_fix2_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_prewrite/SPR44_刀4执行台账_v1.md@pre_tappend_561d956c.bin` | REAL | 561d956c | 40,339 | 2026-12-07 20:42:08 | 0 | 0 | 0 | `knife42_ledger_note_append_v1.py`×1、`knife42_note_fix2_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |

## 四、丙′桶（只靠一次性死刀活・甲删后逐枚）

甲删后 **201 枚／3,765,089 B**・REAL 201／GHOST 0／ZERO 0。

| 件 | 类 | md5-8 | 字节 | mtime | f1 | f2 | f2real | f3（提到的刀） | 幽灵（账件台） | 因甲／活源 |
|--|--|--|--|--|--|--|--|--|--|--|
| `_tools/spr42_gemini_inbox/PROMPT_GEMINI_整发件_v3.md` | REAL | aaf674c3 | 29,203 | 2026-12-06 14:21:47 | 0 | 0 | 0 | `build_v3_blocks.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/PROMPT_GEMINI_补空件_v6.md` | REAL | 26b77aa8 | 7,847 | 2026-12-06 15:13:31 | 0 | 0 | 0 | `build_ref_v6.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/SEND_补空件v6_待发送.md` | REAL | 47321fea | 10,171 | 2026-12-06 15:13:19 | 0 | 0 | 0 | `build_ref_v6.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/SPR44_刀4执行台账_v1.md` | REAL | 44bad7da | 43,371 | 2026-12-07 20:44:10 | 0 | 0 | 0 | `knife42_ledger_note_append_v1.py`×2、`knife42_note_fix2_v1.py`×3 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/SPR45_废案清点_census_v1.json` | REAL | 750f59a0 | 190,757 | 2026-12-09 18:38:26 | 0 | 0 | 0 | `wf_TK_v5_feian_census_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/SPR45_废案清点_表体_v1.md` | REAL | 4ee80712 | 60,076 | 2026-12-09 18:38:26 | 0 | 0 | 0 | `wf_TK_v5_feian_census_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/TG_delbatch_apply_out_v1.json` | REAL | 91577fa6 | 4,727 | 2026-12-09 20:25:49 | 0 | 0 | 0 | `wf_TK_v6_delbatch_apply_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/WF128_hatglow_crop_v1.png` | REAL | 6e5042d3 | 27,267 | 2026-12-09 18:45:31 | 0 | 0 | 0 | `wf_TK_v13_resign_WF128name.py`×2 | 5 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_append_round17_ledger_v1.py` | REAL | b5dd92bf | 12,211 | 2026-12-06 20:40:05 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_append_round19_ledger_v1.py` | REAL | 305aff89 | 11,748 | 2026-12-06 22:36:55 | 0 | 0 | 0 | `_append_round19_ledger_v1.py`×2、`_append_round19b_sumbscope_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_append_round19b_sumbscope_v1.py` | REAL | 3eac38bc | 4,550 | 2026-12-06 22:38:01 | 0 | 0 | 0 | `_append_round19b_sumbscope_v1.py`×1、`_append_round19c_selfref_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_append_round19c_selfref_v1.py` | REAL | 377e5fd3 | 6,793 | 2026-12-06 22:39:02 | 0 | 0 | 0 | `_append_round19c_selfref_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_capture_306_base_v1.py` | REAL | e807cb38 | 6,374 | 2026-12-06 19:22:55 | 0 | 0 | 0 | `_capture_306_base_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_check_fmt_arity_v1.py` | REAL | e5dc8a9d | 8,480 | 2026-12-07 10:44:18 | 0 | 0 | 0 | `_check_fmt_arity_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_dbg_canon_v1.py` | REAL | 50abf2fb | 5,034 | 2026-12-06 19:44:08 | 0 | 0 | 0 | `_dbg_canon_v1.py`×1、`_patch_round15_306.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_derive_ticks_inset10.py` | REAL | 0555a685 | 2,289 | 2026-12-06 15:56:57 | 0 | 0 | 0 | `_append_report_263_270.py`×1、`_derive_ticks_inset10.py`×2、`_patch_ledger_v6_round7.py`×2、`_patch_round12_caliber.py`×1、`_patch_v6_round8.py`×1、`check_v6d_ticks_inset10_s44.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_gate_order_audit.py` | REAL | 0105fd82 | 9,667 | 2026-12-06 18:23:32 | 0 | 0 | 0 | `_gate_order_audit.py`×3、`_gate_order_audit_v2.py`×2、`_gate_order_audit_v3.py`×1、`_gate_order_audit_v3_1.py`×1、`_patch_round14_1212.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_gate_order_audit_v2.py` | REAL | a588ab31 | 15,116 | 2026-12-06 18:25:17 | 0 | 0 | 0 | `_gate_order_audit_v2.py`×1、`_gate_order_audit_v3.py`×2、`_gate_order_audit_v3_1.py`×2、`_patch_round14_1212.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_gate_order_audit_v3.py` | REAL | 1bd0f30e | 22,100 | 2026-12-06 18:35:49 | 0 | 0 | 0 | `_gate_order_audit_v3.py`×1、`_gate_order_audit_v3_1.py`×1、`_mk_ruler_v3_1.py`×2、`_patch_round14_1212.py`×4、`_patch_round14b_errata.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_gate_order_audit_v3_1.py` | REAL | a0325107 | 27,883 | 2026-12-06 19:05:47 | 0 | 0 | 0 | `_mk_ruler_v3_1.py`×1、`_patch_round14b_errata.py`×2、`_regress_round15_post_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_md_table_check.py` | REAL | 91e0c3b5 | 3,032 | 2026-12-06 18:16:22 | 0 | 0 | 0 | `_gate_order_audit_v3.py`×1、`_gate_order_audit_v3_1.py`×1、`_md_table_check.py`×2、`_patch_round13e_pipe.py`×3、`_patch_round14_1212.py`×2、`_patch_round14b_errata.py`×2、`_verify_round14c.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_mk_ruler_v3_1.py` | REAL | 2e2bbdf5 | 19,388 | 2026-12-06 19:05:41 | 0 | 0 | 0 | `_mk_ruler_v3_1.py`×1、`_patch_round14b_errata.py`×4 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_note_994_censusB_v1.md` | REAL | b5bb51f8 | 2,538 | 2026-12-06 22:34:07 | 0 | 0 | 0 | `_append_round19_ledger_v1.py`×2、`_patch_round19_corrections_v1.py`×5 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_306card15c_run.txt` | REAL | 35a23055 | 8,491 | 2026-12-06 19:56:13 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×2、`_patch_round15c_cardnote_v1.py`×2、`_regress_round15_post_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_caliber_card_run1.txt` | REAL | e63dd585 | 4,504 | 2026-12-06 17:14:04 | 0 | 0 | 0 | `_patch_round12_caliber.py`×2、`_patch_round12b_followup.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_caliber_card_run5.txt` | REAL | 584c465f | 5,918 | 2026-12-06 17:24:49 | 0 | 0 | 0 | `_patch_round12b_followup.py`×2、`_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`emit_report_block.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_caliber_card_run6.txt` | REAL | 584c465f | 5,918 | 2026-12-06 17:24:49 | 0 | 0 | 0 | `_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_caliber_card_run7.txt` | REAL | 2f83a616 | 5,918 | 2026-12-06 17:45:49 | 0 | 0 | 0 | `_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1、`_patch_round14_1212.py`×1、`_patch_round14b_errata.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_census_run1.txt` | REAL | d5afc80f | 876 | 2026-12-06 16:43:21 | 0 | 0 | 0 | `_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×3、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_census_run2.txt` | REAL | d5afc80f | 876 | 2026-12-06 16:43:22 | 0 | 0 | 0 | `_patch_round11f_blockG.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_gate_order_audit_v3.txt` | REAL | 9ae4a84b | 46,990 | 2026-12-06 18:35:57 | 0 | 0 | 0 | `_patch_round14_1212.py`×3、`_patch_round14b_errata.py`×1、`_verify_round14c.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_measure_unified.txt` | REAL | 5099c7fe | 8,229 | 2026-12-06 15:56:04 | 0 | 0 | 0 | `_append_report_263_270.py`×3、`_patch_ledger_v6_round7.py`×3、`_patch_round10_271.py`×1、`_patch_round12_caliber.py`×2、`_patch_round12b_followup.py`×1、`_patch_round12c_resid.py`×1、`emit_report_block.py`×2 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_probe_census_b_double.txt` | REAL | fb1ca9a2 | 1,943 | 2026-12-06 19:53:54 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×2、`_patch_round16_1213_v1.py`×1、`_patch_round17b_probe_card_v1.py`×5、`_probe_census_b_double_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_r2_walk_a.json` | REAL | f2d33aa5 | 2,436 | 2026-12-06 16:17:38 | 0 | 0 | 0 | `_patch_round10_271.py`×2、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_r2_walk_b.json` | REAL | f2d33aa5 | 2,436 | 2026-12-06 16:17:38 | 0 | 0 | 0 | `_patch_round10_271.py`×1、`_patch_round11f_blockG.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_regress15post_v1.run.txt` | REAL | 90cba3c7 | 5,466 | 2026-12-06 20:36:32 | 0 | 0 | 0 | `_patch_round16_1213_v1.py`×1、`_regress_round15_post_v1.py`×2、`_rollback_round16_v1.py`×2 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_report_block.md` | REAL | 4c53f864 | 5,384 | 2026-12-06 16:19:31 | 0 | 0 | 0 | `_patch_round10_271.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_report_block_a.md` | REAL | 9d8bdfcb | 14,855 | 2026-12-06 16:53:13 | 0 | 1 | 1 | `_patch_round11g_s11.py`×3、`emit_report_block.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝1／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_report_block_b.md` | REAL | 9d8bdfcb | 14,855 | 2026-12-06 16:53:14 | 0 | 0 | 0 | `emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_round14_new.md` | REAL | 3284abe4 | 119,813 | 2026-12-06 18:49:16 | 0 | 0 | 0 | `_gate_order_audit_v3_1.py`×2、`_mk_ruler_v3_1.py`×2、`_patch_round14_1212.py`×2、`_patch_round14b_errata.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_semi_run1.txt` | REAL | bc145446 | 6,189 | 2026-12-06 17:16:39 | 0 | 0 | 0 | `_patch_round12_caliber.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_semi_run10.txt` | REAL | 6964ea18 | 7,166 | 2026-12-06 17:27:41 | 0 | 0 | 0 | `_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round14b_errata.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_semi_run9.txt` | REAL | 6964ea18 | 7,166 | 2026-12-06 17:27:39 | 0 | 0 | 0 | `_patch_round12b_followup.py`×3、`_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round14_1212.py`×1、`_patch_round14b_errata.py`×1、`emit_report_block.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v1_bc_overline_run1.txt` | REAL | 13b9674e | 11,477 | 2026-12-06 16:35:56 | 0 | 0 | 0 | `_patch_round11_278.py`×2、`_patch_round11g_s11.py`×3、`emit_report_block.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6_ruler_run1.txt` | REAL | bc0fa741 | 2,082 | 2026-12-06 16:15:04 | 0 | 0 | 0 | `_patch_round10_271.py`×2、`_patch_round12_caliber.py`×1、`_patch_round13b_stop.py`×1、`emit_report_block.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6b_run2.txt` | REAL | 3c677ab0 | 5,332 | 2026-12-06 16:46:09 | 0 | 0 | 0 | `_patch_round11d_v6d_note.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×2、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6b_run3.txt` | REAL | 3c677ab0 | 5,332 | 2026-12-06 16:46:09 | 0 | 0 | 0 | `_patch_round11f_blockG.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6d_run5.txt` | REAL | c673f476 | 5,594 | 2026-12-06 16:48:18 | 0 | 0 | 0 | `_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×2、`_patch_round11j_lastorphan.py`×1、`_patch_round11j_wording.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6d_run6.txt` | REAL | c673f476 | 5,594 | 2026-12-06 16:48:19 | 0 | 0 | 0 | `_patch_round11f_blockG.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_verify_color_caliber_c.txt` | REAL | 4418dce0 | 5,223 | 2026-12-06 17:21:20 | 0 | 0 | 0 | `_patch_round12e_blockH.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/SPR44_场景色域规格_裁208_v1_校准报告.md` | REAL | 6c3859a5 | 6,608 | 2026-12-06 17:54:24 | 0 | 0 | 0 | `calibrate_scene_gamut_v11.py`×2 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_out_gate_v2.txt` | REAL | e3144d7a | 4,484 | 2026-12-06 16:08:25 | 0 | 0 | 0 | `_append_report_263_270.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_out_probe_models_v1.txt` | REAL | 00303155 | 6,462 | 2026-12-06 17:53:58 | 0 | 0 | 0 | `_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_out_verify_v3_measured.txt` | REAL | 53b8f598 | 2,403 | 2026-12-06 15:46:56 | 0 | 0 | 0 | `_append_report_263_270.py`×1、`_patch_round10_271.py`×1、`check_report_hex_tokens.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_patch_registry_v3_264.py` | REAL | 4d45d595 | 19,080 | 2026-12-06 15:53:36 | 0 | 0 | 0 | `_append_report_263_270.py`×2、`_patch_registry_v3_264.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_ckpt_keys_v1.out.json` | REAL | e9ce6e8c | 5,436 | 2026-12-06 17:56:31 | 0 | 0 | 0 | `_probe_ckpt_keys_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_ckpt_keys_v1.py` | REAL | 4330c7c5 | 5,049 | 2026-12-06 17:55:44 | 0 | 0 | 0 | `build_scene_tables_v2.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_ckpt_zip_v1.out.json` | REAL | ab69531b | 4,645 | 2026-12-06 18:03:12 | 0 | 0 | 0 | `_probe_ckpt_zip_v1.py`×1、`build_scene_tables_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_ckpt_zip_v1.py` | REAL | e9eba0b6 | 3,531 | 2026-12-06 18:02:42 | 0 | 0 | 0 | `build_scene_tables_v2.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_models_v1.out.json` | REAL | 67210d1a | 6,460 | 2026-12-06 17:53:58 | 0 | 0 | 0 | `_probe_models_v1.py`×2、`calibrate_scene_gamut_v11.py`×2、`_patch_round13b_stop.py`×3、`_patch_round13c_fix.py`×1、`build_scene_tables_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_models_v1.py` | REAL | 9e879446 | 7,669 | 2026-12-06 17:52:19 | 0 | 0 | 0 | `_probe_ckpt_keys_v1.py`×1、`_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1、`build_scene_tables_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/_probe_rc.txt` | REAL | ccbcc4e4 | 5 | 2026-12-06 17:50:53 | 0 | 0 | 0 | `_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/after_v2.json` | REAL | 63b3b425 | 12,257 | 2026-12-06 14:18:34 | 0 | 0 | 0 | `_patch_round11b_ptrs.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/calibrate_scene_gamut_v11.py` | REAL | 6d8fc45f | 14,958 | 2026-12-06 17:54:24 | 0 | 0 | 0 | `calibrate_scene_gamut_v11.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/check_jump.py` | REAL | 39df54e3 | 2,991 | 2026-12-06 14:12:37 | 0 | 0 | 0 | `check_jump.py`×1、`verify_289.py`×1、`_patch_report.py`×3 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/emit_baseline_registry.py` | REAL | e020a0c4 | 41,647 | 2026-12-06 14:00:02 | 0 | 1 | 1 | `emit_baseline_registry.py`×3 | 13 | 另有活源・受控面 f1＝0／词干真引用 f2real＝1／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/emit_baseline_registry_v3.py.bak_pre_round11` | REAL | 353e764f | 44,212 | 2026-12-06 16:39:53 | 0 | 1 | 0 | `_patch_round11i_selfout_and_mark.py`×1、`_patch_round11j_wording.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/emit_scene_gamut.py` | REAL | 0d6d9f88 | 28,341 | 2026-12-06 16:40:34 | 0 | 0 | 0 | `emit_scene_gamut.py`×4、`_patch_report.py`×1、`_patch_round11_278.py`×4、`_patch_round13_stop.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/measure_v2_boards.py` | REAL | 1e21ad5b | 3,177 | 2026-12-06 16:42:46 | 0 | 0 | 0 | `measure_v2_boards.py`×1、`_patch_report.py`×1、`_patch_round11b_ptrs.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/mk_compare.py` | REAL | 82269bb1 | 3,052 | 2026-12-06 16:42:46 | 0 | 0 | 0 | `mk_compare.py`×1、`_patch_round11b_ptrs.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/pick_T.py` | REAL | 2928f493 | 4,049 | 2026-12-06 14:11:55 | 0 | 0 | 0 | `pick_T.py`×1、`_patch_report.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/probe_r194_205.py` | REAL | e08db3f6 | 13,717 | 2026-12-06 14:06:21 | 0 | 0 | 0 | `probe_r194_205.py`×2、`_patch_report.py`×1 | 13 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/scene_gamut_v1.json.bak_pre_round11` | REAL | 4275e4fb | 38,497 | 2026-12-06 16:41:19 | 0 | 0 | 0 | `_patch_round11i_selfout_and_mark.py`×1、`_patch_round11j_lastorphan.py`×1、`_patch_round11j_wording.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/scene_gamut_v1_1.json` | REAL | b4ecf32a | 14,347 | 2026-12-06 17:54:24 | 0 | 0 | 0 | `calibrate_scene_gamut_v11.py`×3、`build_scene_tables_v2.py`×3 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/verify_289.py` | REAL | 41d93bd6 | 4,172 | 2026-12-06 16:42:46 | 0 | 0 | 0 | `_append_report_263_270.py`×2、`_patch_report.py`×2、`_patch_round11b_ptrs.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/verify_v3_measured.py` | REAL | 33101a70 | 6,947 | 2026-12-06 16:40:34 | 0 | 0 | 0 | `_append_report_263_270.py`×3、`verify_v3_measured.py`×1、`_patch_round10_271.py`×1、`_patch_round11_278.py`×4、`_patch_round11f_blockG.py`×4、`_patch_round11g_s11.py`×3、`_patch_round11i_selfout_and_mark.py`×3、`_patch_round11j_wording.py`×1、`_patch_round12_caliber.py`×1、`_semi_defect_audit_s44.py`×1、`check_report_hex_tokens.py`×1、`emit_report_block.py`×3 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/verify_v3_measured.py.bak_pre_round11` | REAL | 913181d0 | 6,149 | 2026-12-06 16:39:53 | 0 | 0 | 0 | `_patch_round11i_selfout_and_mark.py`×1、`_patch_round11j_wording.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_palette/why_quant_sticks.py` | REAL | 84c57224 | 5,208 | 2026-12-06 14:16:15 | 0 | 0 | 0 | `why_quant_sticks.py`×1、`_patch_report.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_audit_v6_round2.py` | REAL | 57c56e1a | 6,918 | 2026-12-06 15:33:16 | 0 | 0 | 0 | `_patch_audit_v6_round2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_audit_v6_round3.py` | REAL | 26c95c21 | 5,234 | 2026-12-06 15:36:17 | 0 | 0 | 0 | `_patch_audit_v6_round3.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_ledger_v6.py` | REAL | 5ae14e21 | 6,795 | 2026-12-06 15:26:11 | 0 | 0 | 0 | `_patch_ledger_v6.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_ledger_v6_round2.py` | REAL | 42b0c35a | 9,843 | 2026-12-06 15:32:18 | 0 | 0 | 0 | `_patch_audit_v6_round2.py`×1、`_patch_ledger_v6_round2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_ledger_v6_round4.py` | REAL | 2d1f1383 | 3,789 | 2026-12-06 15:36:58 | 0 | 0 | 0 | `_patch_ledger_v6_round4.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_ledger_v6_round7.py` | REAL | aa8ffe26 | 12,672 | 2026-12-06 16:00:42 | 0 | 0 | 0 | `_append_report_263_270.py`×2、`_patch_ledger_v6_round7.py`×1、`_patch_round11c_277.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_report.py` | REAL | 18d419f9 | 10,249 | 2026-12-06 15:17:27 | 0 | 0 | 0 | `_patch_report.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round10_271.py` | REAL | f2629bce | 10,012 | 2026-12-06 16:18:20 | 0 | 0 | 0 | `_patch_round10_271.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round10b.py` | REAL | 5136c8a6 | 3,856 | 2026-12-06 16:18:59 | 0 | 0 | 0 | `_patch_round10b.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round10c.py` | REAL | dc691011 | 1,693 | 2026-12-06 16:19:15 | 0 | 0 | 0 | `_patch_round10c.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11_278.py` | REAL | 01561500 | 13,232 | 2026-12-06 16:40:28 | 0 | 0 | 0 | `_patch_round11_278.py`×1、`_patch_round11b_ptrs.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×1、`emit_report_block.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11b_ptrs.py` | REAL | 03dbaec5 | 6,625 | 2026-12-06 16:42:40 | 0 | 0 | 0 | `_patch_round11b_ptrs.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11c_277.py` | REAL | 4948a821 | 9,797 | 2026-12-06 16:45:38 | 0 | 0 | 0 | `_patch_round11c_277.py`×2、`_patch_round11d_v6d_note.py`×1、`_patch_round11e_277doc.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×2、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11d_v6d_note.py` | REAL | c0aae4fa | 3,035 | 2026-12-06 16:46:28 | 0 | 0 | 0 | `_patch_round11d_v6d_note.py`×1、`_patch_round11e_277doc.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×3、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11e_277doc.py` | REAL | 6d51af5e | 8,502 | 2026-12-06 16:50:34 | 0 | 0 | 0 | `_patch_round11e_277doc.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×2、`_patch_round11j_lastorphan.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11f_blockG.py` | REAL | 090873b8 | 4,589 | 2026-12-06 16:52:25 | 0 | 0 | 0 | `_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11g_s11.py` | REAL | 9b92e7c0 | 18,264 | 2026-12-06 16:59:17 | 0 | 0 | 0 | `_patch_round11g_s11.py`×1、`_patch_round11j_wording.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11h_gate.py` | REAL | 24426668 | 4,753 | 2026-12-06 16:57:37 | 0 | 0 | 0 | `_patch_round11h_gate.py`×2、`_patch_round11j_wording.py`×1、`check_report_hex_tokens.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11i_selfout_and_mark.py` | REAL | 2a3cdcbd | 7,607 | 2026-12-06 16:59:00 | 0 | 0 | 0 | `_patch_round11i_selfout_and_mark.py`×1、`_patch_round11j_wording.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11j_lastorphan.py` | REAL | 7fa96686 | 5,015 | 2026-12-06 17:06:39 | 0 | 0 | 0 | `_patch_round11j_lastorphan.py`×1、`_patch_round11j_wording.py`×1、`_patch_round11k_linepin.py`×2、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11j_wording.py` | REAL | 5e9ead8e | 10,709 | 2026-12-06 17:06:22 | 0 | 0 | 0 | `_patch_round11j_lastorphan.py`×1、`_patch_round11j_wording.py`×2、`_patch_round11k_linepin.py`×3、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round11k_linepin.py` | REAL | e1a1a7fd | 3,606 | 2026-12-06 17:07:11 | 0 | 0 | 0 | `_patch_round11k_linepin.py`×2、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round12b_followup.py` | REAL | 13ed3399 | 11,026 | 2026-12-06 17:29:16 | 0 | 0 | 0 | `_patch_round12b_followup.py`×1、`_patch_round12c_resid.py`×1、`_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round12c_resid.py` | REAL | 9b52bc11 | 4,929 | 2026-12-06 17:30:20 | 0 | 0 | 0 | `_patch_round12c_resid.py`×2、`_patch_round12d_residfix.py`×1、`_patch_round12e_blockH.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round12d_residfix.py` | REAL | 5d31dc45 | 5,280 | 2026-12-06 17:32:03 | 0 | 0 | 0 | `_patch_round12d_residfix.py`×2、`_patch_round12e_blockH.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round12e_blockH.py` | REAL | 62a4aace | 5,576 | 2026-12-06 17:42:26 | 0 | 0 | 0 | `_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round13_stop.py` | REAL | d70ca5e1 | 17,955 | 2026-12-06 17:53:33 | 0 | 0 | 0 | `_gate_order_audit_v3.py`×1、`_gate_order_audit_v3_1.py`×1、`_patch_round13_stop.py`×2、`_patch_round13b_stop.py`×3、`_patch_round14b_errata.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round13b_stop.py` | REAL | 7e855fe5 | 27,869 | 2026-12-06 18:11:43 | 0 | 0 | 0 | `_patch_round13b_stop.py`×2、`_patch_round13c_fix.py`×2、`_patch_round13d_extra.py`×3 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round13c_fix.py` | REAL | 73ee3a21 | 15,176 | 2026-12-06 18:14:56 | 0 | 0 | 0 | `_patch_round13c_fix.py`×1、`_patch_round13d_extra.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round13d_extra.py` | REAL | afbcfb60 | 3,837 | 2026-12-06 18:15:45 | 0 | 0 | 0 | `_patch_round13d_extra.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round13e_pipe.py` | REAL | 130c0233 | 3,007 | 2026-12-06 18:16:40 | 0 | 0 | 0 | `_patch_round13e_pipe.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round14_1212.py` | REAL | 236b19ed | 29,966 | 2026-12-06 18:55:54 | 0 | 0 | 0 | `_gate_order_audit_v3_1.py`×2、`_mk_ruler_v3_1.py`×9、`_patch_round14_1212.py`×1、`_patch_round14b_errata.py`×1、`_regress_round15_post_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round14b_errata.py` | REAL | 29515e14 | 21,442 | 2026-12-06 19:15:29 | 0 | 0 | 0 | `_patch_round14b_errata.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round15_306.py` | REAL | e532e489 | 37,484 | 2026-12-06 19:47:12 | 0 | 0 | 0 | `_dbg_canon_v1.py`×2、`_patch_round15b_card_v1.py`×1、`_patch_round16_1213_v1.py`×3、`_regress_round15_post_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round15b_card_v1.py` | REAL | f5125ac8 | 17,966 | 2026-12-06 19:54:10 | 0 | 0 | 0 | `_patch_round16_1213_v1.py`×2、`_regress_round15_post_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round15c_cardnote_v1.py` | REAL | 4a62b6cd | 9,971 | 2026-12-06 19:56:01 | 0 | 0 | 0 | `_patch_round16_1213_v1.py`×2、`_regress_round15_post_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round16_1213_v1.py` | REAL | 86ce9df1 | 28,008 | 2026-12-06 20:07:16 | 0 | 0 | 0 | `_patch_round16_1213_v1.py`×2、`_rollback_round16_v1.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_round17b_probe_card_v1.py` | REAL | 05b4e250 | 15,102 | 2026-12-06 20:34:48 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×2、`_patch_round17b_probe_card_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_v6_round5.py` | REAL | d88adc93 | 4,889 | 2026-12-06 15:38:13 | 0 | 0 | 0 | `_patch_round11c_277.py`×1、`_patch_v6_round5.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_v6_round6.py` | REAL | 728a5c68 | 6,485 | 2026-12-06 15:39:45 | 0 | 0 | 0 | `_patch_v6_round6.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_patch_v6_round8.py` | REAL | 6d72e17c | 13,476 | 2026-12-06 16:07:38 | 0 | 0 | 0 | `_append_report_263_270.py`×2、`_patch_v6_round8.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_probe_census_b_double_v1.py` | REAL | 35c216f2 | 7,157 | 2026-12-06 20:34:56 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×2、`_patch_round15b_card_v1.py`×1、`_patch_round15c_cardnote_v1.py`×3、`_patch_round16_1213_v1.py`×2、`_patch_round17b_probe_card_v1.py`×3、`_probe_census_b_double_v1.py`×1、`_regress_round15_post_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_probe_d013690d_trace_v2.py` | REAL | 681ca170 | 3,050 | 2026-12-07 21:12:24 | 0 | 0 | 0 | `_probe_d013690d_trace_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_raw_both_insets.py` | REAL | 7c08fa00 | 4,072 | 2026-12-06 16:05:03 | 0 | 0 | 0 | `_append_report_263_270.py`×3、`_patch_v6_round8.py`×5、`_raw_both_insets.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_regress_round15_post_v1.py` | REAL | 1cb992d4 | 11,765 | 2026-12-06 19:58:31 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×1、`_patch_round16_1213_v1.py`×4 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_rollback_round16_v1.py` | REAL | d97117b3 | 5,479 | 2026-12-06 20:06:21 | 0 | 0 | 0 | `_patch_round16_1213_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_row6_dist.py` | REAL | 0ed454a0 | 1,973 | 2026-12-06 15:31:25 | 0 | 0 | 0 | `_patch_audit_v6_round2.py`×1、`_patch_audit_v6_round3.py`×2、`_patch_ledger_v6_round2.py`×2、`_patch_ledger_v6_round7.py`×1、`_patch_v6_round6.py`×1、`_row6_dist.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_ruler_defs_ack_round17c_v1.md` | REAL | 0a533a7a | 10,947 | 2026-12-06 21:46:20 | 0 | 0 | 0 | `_append_round19b_sumbscope_v1.py`×1、`_append_round19c_selfref_v1.py`×2 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_selftest_poison.txt` | REAL | c6bf0237 | 384 | 2026-12-06 22:35:15 | 0 | 0 | 0 | `_audit_canon_block_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_semi_defect_audit_s44.py` | REAL | 94a05e72 | 10,738 | 2026-12-06 17:27:29 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×1、`_gate_order_audit_v3.py`×1、`_gate_order_audit_v3_1.py`×1、`_patch_round12_caliber.py`×1、`_patch_round12b_followup.py`×4、`_patch_round12c_resid.py`×2、`_patch_round12e_blockH.py`×5、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round14_1212.py`×1、`_patch_round14b_errata.py`×2、`_semi_defect_audit_s44.py`×2、`emit_report_block.py`×3 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_sweep_band.py` | REAL | 75bee252 | 2,841 | 2026-12-06 15:10:21 | 0 | 0 | 0 | `_patch_report.py`×2、`_sweep_band.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_t1_snapshot/audit_frame_table_BEFORE.py` | REAL | 61616c81 | 13,157 | 2026-12-06 15:39:45 | 0 | 0 | 0 | `wf_TK_t1_impact_v1.py`×2、`wf_TK_t1_impact_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_v1_bbox.py` | REAL | 3807d1a7 | 2,440 | 2026-12-06 15:29:52 | 0 | 0 | 0 | `_patch_ledger_v6_round2.py`×1、`_patch_v6_round6.py`×1、`_v1_bbox.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_verify_round14c.py` | REAL | d2d41240 | 6,554 | 2026-12-06 19:18:51 | 0 | 0 | 0 | `_patch_round16_1213_v1.py`×5、`_regress_round15_post_v1.py`×4、`_rollback_round16_v1.py`×4 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/art_s45r45_band_slices_eyepage_v1.html` | REAL | 4a5a4728 | 1,104,408 | 2026-12-09 08:27:50 | 0 | 0 | 0 | `wf_TK_band_slices_eyepage_v1.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/art_s45r45_cstrip_v1.png` | REAL | a23509ed | 90,599 | 2026-12-09 08:35:13 | 0 | 0 | 0 | `art_s45r45_strip_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/art_s45r45_estrip_v1.png` | REAL | e9dd3352 | 75,977 | 2026-12-09 08:35:13 | 0 | 0 | 0 | `art_s45r45_strip_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/art_s45r45_strip_v1.py` | REAL | 7c075e7a | 2,252 | 2026-12-09 08:34:53 | 0 | 0 | 0 | `art_s45r45_strip_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/art_s45r45_v3b_eye_v2.py` | REAL | 9e6b2c42 | 3,676 | 2026-12-09 08:57:57 | 0 | 0 | 0 | `art_s45r45_v3b_eye_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/build_ref_v6.py` | REAL | e1ca87d8 | 8,630 | 2026-12-06 15:03:22 | 0 | 0 | 0 | `build_ref_v6.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/build_v3_blocks.py` | REAL | b756fe30 | 14,726 | 2026-12-06 14:21:41 | 0 | 0 | 0 | `build_v3_blocks.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/calib_walk_band.py` | REAL | 1d6ca5f3 | 4,703 | 2026-12-06 16:42:46 | 0 | 0 | 0 | `_patch_report.py`×2、`_patch_round11b_ptrs.py`×2、`_patch_v6_round6.py`×3、`audit_frame_table_BEFORE.py`×3、`calib_walk_band.py`×1、`mk_test_fixtures.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_batch_v3_s44.py` | REAL | c0faf236 | 10,371 | 2026-12-06 14:31:41 | 0 | 0 | 0 | `check_batch_v3_s44.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_batch_v3b_s44.py` | REAL | 78eb5c33 | 12,527 | 2026-12-06 14:33:45 | 0 | 0 | 0 | `check_batch_v3b_s44.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_ref_images_s44.py` | REAL | 8a2a26b0 | 6,602 | 2026-12-06 14:07:35 | 0 | 0 | 0 | `check_ref_images_s44.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_ref_strokes_s44.py` | REAL | 8cb78fc3 | 4,763 | 2026-12-06 14:08:50 | 0 | 0 | 0 | `check_ref_strokes_s44.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_report_hex_tokens.py` | REAL | a50b707f | 9,672 | 2026-12-06 16:59:11 | 0 | 0 | 0 | `_patch_round10_271.py`×2、`_patch_round10b.py`×3、`_patch_round11_278.py`×2、`_patch_round11f_blockG.py`×2、`_patch_round11g_s11.py`×2、`_patch_round11h_gate.py`×2、`_patch_round11i_selfout_and_mark.py`×1、`_patch_round11j_lastorphan.py`×1、`_patch_round11j_wording.py`×4、`_patch_round11k_linepin.py`×4、`_patch_round11l_close.py`×2、`_patch_round12b_followup.py`×1、`_patch_round12e_blockH.py`×1、`_semi_defect_audit_s44.py`×1、`check_report_hex_tokens.py`×3、`emit_report_block.py`×3 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_reroll_s44.py` | REAL | ceaf0d3f | 9,084 | 2026-12-06 14:14:08 | 0 | 0 | 0 | `check_reroll_s44.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_v3c_s44.py` | REAL | 6995c939 | 7,183 | 2026-12-06 14:35:08 | 0 | 0 | 0 | `check_v3c_s44.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_v6b_ticks_s44.py` | REAL | ca64d2c7 | 8,929 | 2026-12-06 17:20:29 | 0 | 0 | 0 | `_derive_ticks_inset10.py`×6、`_patch_audit_v6_round3.py`×6、`_patch_ledger_v6_round4.py`×2、`_patch_ledger_v6_round7.py`×2、`_patch_round11c_277.py`×2、`_patch_round11d_v6d_note.py`×2、`_patch_round11e_277doc.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round11g_s11.py`×2、`_patch_round11j_wording.py`×2、`_patch_round12_caliber.py`×5、`_patch_round12b_followup.py`×1、`_patch_v6_round5.py`×3、`_patch_v6_round6.py`×2、`_patch_v6_round8.py`×1、`check_v6b_ticks_s44.py`×1、`check_v6d_ticks_inset10_s44.py`×3、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_v6d_ticks_inset10_s44.py` | REAL | a5e6f8bd | 9,595 | 2026-12-06 16:48:12 | 0 | 0 | 0 | `_append_report_263_270.py`×4、`_derive_ticks_inset10.py`×2、`_patch_ledger_v6_round7.py`×4、`_patch_round11c_277.py`×10、`_patch_round11d_v6d_note.py`×3、`_patch_round11e_277doc.py`×7、`_patch_round11g_s11.py`×3、`_patch_round11j_wording.py`×2、`_patch_v6_round8.py`×3、`check_v6d_ticks_inset10_s44.py`×1、`emit_report_block.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/emit_report_block.py.bak_pre_round12` | REAL | ae3ec0c3 | 12,678 | 2026-12-06 17:33:06 | 0 | 0 | 0 | `_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×2、`_patch_round13b_stop.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/emit_report_block.py.bak_pre_round12e` | REAL | ae3ec0c3 | 12,678 | 2026-12-06 17:33:47 | 0 | 0 | 0 | `_patch_round12e_blockH.py`×1、`_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/GEN_accept_idle.json` | REAL | d8329ed3 | 9,078 | 2026-12-06 15:12:07 | 0 | 0 | 0 | `_append_report_263_270.py`×1、`_patch_ledger_v6_round7.py`×2、`_patch_report.py`×1、`emit_report_block.py`×1、`wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×2 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/GEN_accept_walk.json` | REAL | b27ead5e | 9,081 | 2026-12-06 15:12:07 | 0 | 0 | 0 | `_patch_ledger_v6_round7.py`×2、`_patch_report.py`×1、`_patch_round10_271.py`×1、`_patch_round11f_blockG.py`×1、`_patch_round12e_blockH.py`×2、`emit_report_block.py`×2、`wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×2 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/GEN_reject_badnumbers.json` | REAL | c005cee1 | 3,557 | 2026-12-06 15:04:06 | 0 | 0 | 0 | `_patch_ledger_v6_round7.py`×2、`_patch_report.py`×1、`emit_report_block.py`×1、`wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×4 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/GEN_reject_boil.json` | REAL | fbd12f60 | 2,848 | 2026-12-06 15:04:06 | 0 | 0 | 0 | `_append_report_263_270.py`×1、`_patch_ledger_v6_round7.py`×2、`_patch_report.py`×1、`emit_report_block.py`×1、`wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/probe_TK/PROBE_all_erase.json` | REAL | 88d8b2e9 | 373 | 2026-12-08 21:56:47 | 0 | 0 | 0 | `wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/probe_TK/PROBE_cell_inflation.json` | REAL | 4dd96cb1 | 5,898 | 2026-12-09 08:32:11 | 0 | 0 | 0 | `wf_TK_t1_impact_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/probe_TK/PROBE_empty_frames.json` | REAL | ec9f57f3 | 78 | 2026-12-08 21:48:57 | 0 | 0 | 0 | `wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/fixtures/probe_TK/PROBE_no_cell.json` | REAL | 1863be9a | 240 | 2026-12-08 21:48:57 | 0 | 0 | 0 | `wf_TK_t1_impact_v1.py`×1、`wf_TK_t1_impact_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v2_rows45_ref_v1.png` | REAL | b804d6ad | 45,005 | 2026-12-09 08:57:40 | 0 | 0 | 0 | `wf_TK_v3b_die_rebuild_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3b_Ewindow_v1.png` | REAL | 1d047daa | 77,595 | 2026-12-09 08:58:00 | 0 | 0 | 0 | `art_s45r45_v3b_eye_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3b_die_altfit_v1.png` | REAL | fb512e14 | 48,583 | 2026-12-09 09:01:16 | 0 | 0 | 0 | `wf_TK_v3b_die_altfit_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3b_die_row_v1.png` | REAL | dd78c6a2 | 19,377 | 2026-12-09 08:57:40 | 0 | 0 | 0 | `wf_TK_v3b_die_rebuild_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3b_die_row_wu_x4_v1.png` | REAL | 03d9bae0 | 26,657 | 2026-12-09 09:11:14 | 0 | 0 | 0 | `wf_TK_v3b_die_altfit_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3b_die_row_x4_v1.png` | REAL | bd9d7855 | 29,802 | 2026-12-09 08:58:00 | 0 | 0 | 0 | `art_s45r45_v3b_eye_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3b_rows45_x2_v1.png` | REAL | b2b79aea | 49,647 | 2026-12-09 08:58:00 | 0 | 0 | 0 | `art_s45r45_v3b_eye_v2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/hero/art_s45r45_v3c_rows45_x2_v1.png` | REAL | 274bfe29 | 62,652 | 2026-12-09 09:11:14 | 0 | 0 | 0 | `wf_TK_v3b_die_altfit_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/inventory_refs.py` | REAL | 7d8a4f82 | 4,601 | 2026-12-06 14:54:58 | 0 | 0 | 0 | `_patch_audit_v6_round2.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/knife42_ledger_note_append_v1.py` | REAL | c19fc5ff | 7,492 | 2026-12-07 20:42:01 | 0 | 0 | 0 | `knife42_note_fix2_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/knife42_note_fix2_v1.py` | REAL | dcb71c64 | 9,352 | 2026-12-07 20:44:15 | 0 | 0 | 0 | `knife42_note_fix2_v1.py`×2 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/logs/WF130_v31_patch.txt` | REAL | d81d38a5 | 2,606 | 2026-12-09 21:13:12 | 0 | 0 | 0 | `wf_TK_v15_v31_patch_WF130.py`×1 | 1 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/logs/WF132_v31_closure.txt` | REAL | c03f1da7 | 374 | 2026-12-09 21:14:39 | 0 | 0 | 0 | `wf_TK_v17_v31_closure_WF132.py`×1 | 1 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/mk_test_fixtures.py` | REAL | 35565a66 | 4,495 | 2026-12-06 15:12:07 | 0 | 0 | 0 | `_patch_report.py`×1、`mk_test_fixtures.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/scene/build_scene_tables_v2.py` | REAL | 185ea998 | 37,026 | 2026-12-06 18:03:43 | 0 | 0 | 0 | `_patch_round13c_fix.py`×2、`build_scene_tables_v2.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/th_path_audit_v1.py` | REAL | c1c2cd40 | 7,977 | 2026-12-08 20:23:47 | 0 | 0 | 0 | `th_path_audit_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/ti_l1_gate_check_v1.py` | REAL | d91e3360 | 3,649 | 2026-12-08 20:24:36 | 0 | 0 | 0 | `ti_l1_gate_check_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/verify_v6_claims.py` | REAL | 5e7dd3cf | 3,473 | 2026-12-06 15:20:41 | 0 | 0 | 0 | `_patch_ledger_v6.py`×1、`_patch_ledger_v6_round2.py`×2、`_patch_round12_caliber.py`×1、`_patch_v6_round6.py`×2、`verify_v6_claims.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/verify_v6_claims2.py` | REAL | d51457c3 | 3,034 | 2026-12-06 15:21:16 | 0 | 0 | 0 | `_patch_ledger_v6.py`×1、`_patch_ledger_v6_round2.py`×2、`_patch_v6_round6.py`×2、`verify_v6_claims2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_alpha_mask_identity_v1.py` | REAL | be6e23b8 | 2,893 | 2026-12-08 22:09:19 | 0 | 0 | 0 | `wf_TK_alpha_mask_identity_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_band_slices_eyepage_v1.py` | REAL | 32f1bf50 | 5,741 | 2026-12-09 08:27:26 | 0 | 0 | 0 | `wf_TK_band_slices_eyepage_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_concept_hue_probe_v1.py` | REAL | ebe92f62 | 4,018 | 2026-12-08 22:11:32 | 0 | 0 | 0 | `wf_TK_concept_hue_probe_v1.py`×2、`wf_TK_r4_slice_census_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_frame_dup_census_v1.py` | REAL | 7efdced3 | 6,989 | 2026-12-08 22:06:06 | 0 | 0 | 0 | `wf_TK_frame_dup_census_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_r4_insert_test_v1.py` | REAL | 7d04c351 | 4,496 | 2026-12-09 08:41:26 | 0 | 0 | 0 | `wf_TK_r4_insert_test_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_r4_slice_census_v1.py` | REAL | 9d6c5d8e | 9,117 | 2026-12-09 08:34:09 | 0 | 0 | 0 | `art_s45r45_strip_v1.py`×1、`wf_TK_r4_slice_census_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_t1_impact_v1.py` | REAL | 94d277d5 | 3,431 | 2026-12-09 08:28:06 | 0 | 0 | 0 | `wf_TK_t1_impact_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_t1_impact_v2.py` | REAL | e211673e | 10,996 | 2026-12-09 08:32:06 | 0 | 0 | 0 | `wf_TK_t1_impact_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v10_hue_diff_WF125b.py` | REAL | cd993651 | 3,081 | 2026-12-09 20:52:47 | 0 | 0 | 0 | `wf_TK_v10_hue_diff_WF125b.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v11_bbox_noise_floor_WF126.py` | REAL | d911c52e | 4,442 | 2026-12-09 20:54:20 | 0 | 0 | 0 | `wf_TK_v11_bbox_noise_floor_WF126.py`×1 | 4 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v13_resign_WF128name.py` | REAL | d3284f17 | 2,113 | 2026-12-09 21:02:24 | 0 | 0 | 0 | `wf_TK_v13_resign_WF128name.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v15_v31_patch_WF130.py` | REAL | 37e1173b | 10,922 | 2026-12-09 21:13:07 | 0 | 0 | 0 | `wf_TK_v15_v31_patch_WF130.py`×1 | 1 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v17_v31_closure_WF132.py` | REAL | 09bbfb95 | 6,673 | 2026-12-09 21:14:35 | 0 | 0 | 0 | `wf_TK_v17_v31_closure_WF132.py`×1 | 1 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v3b_die_altfit_v1.py` | REAL | b311f1b8 | 6,925 | 2026-12-09 09:01:09 | 0 | 2 | 2 | `wf_TK_v3b_die_altfit_v1.py`×1、`wf_TK_v3b_die_altfit_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝2／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v3b_die_altfit_v2.py` | REAL | 6e15ae12 | 15,038 | 2026-12-09 09:10:41 | 0 | 0 | 0 | `wf_TK_v3b_die_altfit_v2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v3b_die_rebuild_out_v1.txt` | REAL | 335e6357 | 9,185 | 2026-12-09 08:57:40 | 0 | 0 | 0 | `wf_TK_v3b_die_rebuild_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v3b_die_rebuild_v1.py` | REAL | 57602fd5 | 23,578 | 2026-12-09 08:57:30 | 0 | 2 | 2 | `wf_TK_v3b_die_rebuild_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝2／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v5_blue_declare_out_v1.txt` | REAL | 4fb11f2b | 3,355 | 2026-12-09 18:33:23 | 0 | 0 | 0 | `wf_TK_v5_blue_declare_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v5_blue_declare_v1.py` | REAL | eb241ee0 | 10,494 | 2026-12-09 18:33:17 | 0 | 0 | 0 | `wf_TK_v5_blue_declare_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v5_eye_row_pair_v1.py` | REAL | f5217294 | 3,162 | 2026-12-09 17:11:55 | 0 | 0 | 0 | `wf_TK_v5_eye_row_pair_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v5_feian_census_v1.py` | REAL | 23017e31 | 20,810 | 2026-12-09 18:38:48 | 0 | 0 | 0 | `wf_TK_v5_feian_census_v1.py`×1 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v6_delbatch_apply_v1.py` | REAL | ccd8740a | 5,639 | 2026-12-09 20:25:30 | 0 | 0 | 0 | `wf_TK_v6_delbatch_apply_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/wf_TK_v7_census_v2_WF123.py` | REAL | d07dd6da | 19,354 | 2026-12-09 20:43:25 | 0 | 0 | 0 | `wf_TK_v7_census_v2_WF123.py`×2 | 3 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |

## 五、丁桶（BK 族②・甲删后逐枚）

甲删后 **39 枚／3,498,167 B**・REAL 0／GHOST 39／ZERO 0。

| 件 | 类 | md5-8 | 字节 | mtime | f1 | f2 | f2real | f3（提到的刀） | 幽灵（账件台） | 因甲／活源 |
|--|--|--|--|--|--|--|--|--|--|--|
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round10` | GHOST | 8a6a321c | 39,111 | 2026-12-06 16:18:25 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round10b` | GHOST | 7708e80e | 44,958 | 2026-12-06 16:18:59 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round10c` | GHOST | 8869c16d | 46,234 | 2026-12-06 16:19:30 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11b` | GHOST | ef6936f5 | 46,385 | 2026-12-06 16:42:46 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11c` | GHOST | 5da10c6a | 46,639 | 2026-12-06 16:45:23 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11g` | GHOST | 9b5fa47e | 47,159 | 2026-12-06 16:56:18 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11i` | GHOST | cfe7f6f4 | 62,002 | 2026-12-06 16:59:11 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11j` | GHOST | e0e59b8f | 63,664 | 2026-12-06 17:06:25 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11k` | GHOST | 49d2ce83 | 68,900 | 2026-12-06 17:07:14 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11l` | GHOST | dbd4b137 | 69,350 | 2026-12-06 17:09:25 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12` | GHOST | eee9b2c2 | 70,207 | 2026-12-06 17:20:29 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12b` | GHOST | 5783fc63 | 81,062 | 2026-12-06 17:29:53 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12c` | GHOST | 26509931 | 87,990 | 2026-12-06 17:30:32 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12d` | GHOST | b28bd40f | 89,443 | 2026-12-06 17:32:15 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13b` | GHOST | d5053774 | 91,083 | 2026-12-06 17:32:15 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13c` | GHOST | 33679f35 | 105,760 | 2026-12-06 18:12:11 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13d` | GHOST | b3f1a488 | 109,546 | 2026-12-06 18:15:19 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13e` | GHOST | c25f3331 | 109,975 | 2026-12-06 18:15:48 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round16` | GHOST | 5a333d25 | 130,455 | 2026-12-06 20:05:03 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round17` | GHOST | 32e91ca1 | 141,698 | 2026-12-06 20:40:11 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19` | GHOST | 78d21813 | 148,048 | 2026-12-06 22:37:13 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19b` | GHOST | 046d45f3 | 155,094 | 2026-12-06 22:38:05 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19c` | GHOST | ea7546f8 | 156,204 | 2026-12-06 22:39:07 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19d` | GHOST | 9692797b | 158,000 | 2026-12-08 22:08:01 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19e` | GHOST | 17419944 | 167,452 | 2026-12-08 22:13:09 | 0 | 2 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_palette/SPR44_texture色板普查_裁205_v1.md.bak_pre_round11b` | GHOST | 0ee02ac7 | 74,364 | 2026-12-06 16:42:46 | 0 | 1 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_palette/SPR44_texture色板普查_裁205_v1.md.bak_pre_round15` | GHOST | 7cc54191 | 74,359 | 2026-12-06 19:23:00 | 0 | 1 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_palette/SPR44_texture色板普查_裁205_v1.md.bak_pre_round17` | GHOST | 32784651 | 74,436 | 2026-12-06 20:28:00 | 0 | 1 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_palette/texture_census_v1.json.bak_pre_round17` | GHOST | 5bc36f6f | 853,306 | 2026-12-06 20:28:00 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_probe_census_b_double_v1.py.bak_pre_round17b` | GHOST | ece3196c | 5,862 | 2026-12-06 20:34:56 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/_v1_bc_overline_s44.py.bak_pre_round15` | GHOST | d8247eb4 | 15,071 | 2026-12-06 19:47:38 | 0 | 1 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/check_report_hex_tokens.py.bak_pre_round11h` | GHOST | 3f67a9fa | 8,350 | 2026-12-06 16:57:56 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/check_report_hex_tokens.py.bak_pre_round11i` | GHOST | bf8b2221 | 9,322 | 2026-12-06 16:59:11 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/emit_report_block.py.bak_pre_round11` | GHOST | 5531b3e1 | 7,153 | 2026-12-06 16:39:53 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/emit_report_block.py.bak_pre_round11f` | GHOST | 3966e7a0 | 10,142 | 2026-12-06 16:52:32 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/emit_report_block.py.bak_pre_round11l` | GHOST | 6e654b81 | 11,933 | 2026-12-06 17:07:29 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/measure_unified_s44.py.bak_pre_round15` | GHOST | 34a6473c | 9,107 | 2026-12-06 19:47:38 | 0 | 1 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/verify_color_caliber.py.bak_pre_round12` | GHOST | 52d7f9e2 | 3,961 | 2026-12-06 17:20:29 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |
| `_tools/spr42_gemini_inbox/verify_color_caliber.py.bak_pre_round15` | GHOST | d43d1f79 | 4,382 | 2026-12-06 19:47:38 | 0 | 0 | 0 | — | 2 | 仅账件提名（GHOST）・不拦删 |

## 六、丙桶（点名册 §丁 ∩ 现扫零真引用・甲删后逐枚）

甲删后 **25 枚／140,033 B**・REAL 25／GHOST 0／ZERO 0。

| 件 | 类 | md5-8 | 字节 | mtime | f1 | f2 | f2real | f3（提到的刀） | 幽灵（账件台） | 因甲／活源 |
|--|--|--|--|--|--|--|--|--|--|--|
| `_tools/spr42_gemini_inbox/_out_audit_selftest.txt` | REAL | 219106a0 | 6,858 | 2026-12-06 22:35:16 | 0 | 0 | 0 | `_append_round19_ledger_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_calib_20261206.txt` | REAL | 49081f1c | 7,067 | 2026-12-06 15:38:39 | 0 | 0 | 0 | `_patch_v6_round6.py`×3 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_caliber_card_run8.txt` | REAL | 2f83a616 | 5,918 | 2026-12-06 17:45:49 | 0 | 0 | 0 | `_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1、`_patch_round14b_errata.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_card_round19.txt` | REAL | b0ad4558 | 9,476 | 2026-12-06 22:35:18 | 0 | 0 | 0 | `_append_round19_ledger_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_fixtures_rerun.txt` | REAL | 195baba4 | 3,311 | 2026-12-06 15:58:02 | 0 | 0 | 0 | `_append_report_263_270.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_inset_sens.txt` | REAL | 59e97fff | 3,080 | 2026-12-06 15:31:03 | 0 | 0 | 0 | `_patch_audit_v6_round2.py`×1、`_patch_audit_v6_round3.py`×2、`_patch_ledger_v6_round2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_orphan_run7.txt` | REAL | d89749b0 | 2,011 | 2026-12-06 17:27:48 | 0 | 0 | 0 | `_patch_round11l_close.py`×3 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_orphan_run8.txt` | REAL | d89749b0 | 2,011 | 2026-12-06 17:27:48 | 0 | 0 | 0 | `_patch_round11l_close.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_orphan_run9.txt` | REAL | a1db374e | 2,011 | 2026-12-06 17:07:58 | 0 | 0 | 0 | `_patch_round11l_close.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_patch_round17_census_b.run.txt` | REAL | cc00b226 | 9,024 | 2026-12-06 20:31:49 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×1、`_finish_round17_archive_v1.py`×2、`_patch_round17_census_b_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_raw_both_insets.txt` | REAL | 086c0614 | 4,481 | 2026-12-06 16:05:12 | 0 | 0 | 0 | `_append_report_263_270.py`×1、`_patch_v6_round8.py`×4 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_report_block_h1.md` | REAL | 391e9d65 | 24,342 | 2026-12-06 17:42:39 | 0 | 0 | 0 | `_patch_round13_stop.py`×2、`_patch_round13b_stop.py`×1、`_patch_round13c_fix.py`×1、`_patch_round14_1212.py`×1、`_patch_round14b_errata.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_report_block_h2.md` | REAL | 391e9d65 | 24,342 | 2026-12-06 17:42:42 | 0 | 0 | 0 | `_patch_round13_stop.py`×1、`_patch_round13b_stop.py`×1、`_patch_round14b_errata.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_round14_audit.rc` | REAL | 4fdcbbf9 | 216 | 2026-12-06 18:56:10 | 0 | 0 | 0 | `_patch_round14_1212.py`×3 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_round17_selfcheck_v1.txt` | REAL | 5cc39ec4 | 1,418 | 2026-12-06 20:38:38 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×2 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_round19c_sentinel.txt` | REAL | f2071488 | 543 | 2026-12-06 22:39:07 | 0 | 0 | 0 | `_append_round19c_selfref_v1.py`×3 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_row6_dist.txt` | REAL | d407a695 | 456 | 2026-12-06 15:31:30 | 0 | 0 | 0 | `_patch_audit_v6_round3.py`×2、`_patch_ledger_v6_round2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v1_bbox.txt` | REAL | 6f16e092 | 1,746 | 2026-12-06 15:30:02 | 0 | 0 | 0 | `_patch_ledger_v6_round2.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6_ruler_run2.txt` | REAL | bc0fa741 | 2,082 | 2026-12-06 16:15:07 | 0 | 0 | 0 | `_patch_round10_271.py`×1、`_patch_round13b_stop.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6b_ticks.txt` | REAL | d145df29 | 4,902 | 2026-12-06 15:37:44 | 0 | 0 | 0 | `_patch_audit_v6_round3.py`×1、`_patch_ledger_v6_round7.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_v6d_ticks_inset10.txt` | REAL | 5b7d3d94 | 4,902 | 2026-12-06 16:06:33 | 0 | 0 | 0 | `_append_report_263_270.py`×1、`_patch_ledger_v6_round7.py`×2、`_patch_round11e_277doc.py`×2、`_patch_round11g_s11.py`×1、`_patch_round11j_lastorphan.py`×2、`_patch_round11j_wording.py`×1、`_patch_v6_round8.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_vcheck17_postfix.txt` | REAL | cab85840 | 3,322 | 2026-12-06 20:31:49 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×1、`_append_round19_ledger_v1.py`×2、`_finish_round17_archive_v1.py`×1、`_patch_round17_census_b_v1.py`×1、`_patch_round19_corrections_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_vcheck17_prefix.txt` | REAL | 808ced36 | 3,723 | 2026-12-06 20:27:31 | 0 | 0 | 0 | `_append_round17_ledger_v1.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/_out_verify_v3_run1.txt` | REAL | dd919541 | 2,644 | 2026-12-06 16:41:29 | 0 | 0 | 0 | `_patch_round11b_ptrs.py`×2、`_patch_round11f_blockG.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |
| `_tools/spr42_gemini_inbox/check_v6_s44.py.bak_pre_round11c` | REAL | 626153e3 | 10,147 | 2026-12-06 16:45:23 | 0 | 0 | 0 | `_patch_round11j_wording.py`×1 | 2 | 另有活源・受控面 f1＝0／词干真引用 f2real＝0／仍在册的刀 无 |

## 七、桶迁移全表

| 件 | 第一遍 | 第二遍 | 因甲而活 |
|--|--|--|--|
| 件 | 第一遍 | 第二遍 | 因甲而活 |
|--|--|--|--|
| `_tools/spr42_gemini_inbox/PROMPT_GEMINI_重掷件_v4.md` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/PROMPT_GEMINI_重掷件_v5_R4.md` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/SEND_F-ο-v2_取证方案_v1.md` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/SPR45_die_f0_postquant_run_v1.log` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/SPR45_die行_c0_发单件_v1.md` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/SPR45_点单回件_die行回炉_发单件_v2.md` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/TG_delbatch_inner_deps_v1.json` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/TG_delbatch_rwtriage_v1.json` | 丙′ | 旁 | 是 |
| `_tools/spr42_gemini_inbox/TG_delbatch_scan_v1.json` | 丙′ | 旁 | 是 |

## 八、⚠ 会不会再塌一轮（收敛探针・**预报**・⛔ 当名单）

| 轮 | 甲 | 乙 | 丙 | 丙′ | 丁 | 旁 | 留 |
|--|--|--|--|--|--|--|--|
| 0 | 24 | 16 | 25 | 210 | 39 | 137 | 130 |
| 1 | 0 | 16 | 25 | 201 | 39 | 146 | 130 |

轮 0＝第一遍实测・轮 ≥1＝**在模拟面上再删一轮新出的零引用刀**・只用来告诉作者「答完甲之后还有没有第二批」・⛔ 入本批请求。

## 九、给作者的问题顺序（⛔ 一次问四问）

1. **只问甲**：第一遍甲桶 24 枚・零引用・删它不塌任何面（先手 17 把尤其如此）。
2. 甲落地后**重扫一遍盘面**再问乙／丙／丙′／丁・口径以第二遍件为准（第二遍是模拟・真正的第二批名单必须等甲真删完现扫）。
3. 旁（137 枚）本批⛔ 问・它不在点名册也不在四问里。

