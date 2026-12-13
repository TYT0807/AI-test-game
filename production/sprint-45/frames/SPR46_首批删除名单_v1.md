# SPR46・首批删除名单 v1（帧表工坊・12-09・执行回合现扫重生）

- 授权链：作者第九轮・票-1 逐字「**准，按这张删**」・裁定件 `production/sprint-46/SPR46_主理人裁定_首批删除授权与正典标注_v1.md`（本件现读全文）・另加第七轮・票-1「直接删、不算废案入册」。
- 🔴 名单**不是**照抄那 98 枚：引用扫描在**本执行回合**重跑（时刻 `2026-12-09 20:20:56`）・语料面与判据逐字取自 `SPR45_主理人核验_废案全量清点census_v1.md` §二／§六。
- 语料：`production/**`＋`scripts/**`＋`scene/**`＋`resources/**`＋`_tools/spr45_relay/**`＋`AGENTS.md`＝**912 件・12,835,015 字符**・本名单件已按自证件排除（0 枚）。
- 盘上：inbox（排除 `__pycache__`／`*.pyc`／`*.import`）**564 枚**・落六族 **188 枚**・三态 ①171／②52／③341。

## 〇、我在四条硬前置之外**自加的一道闸**（判据 B・这是本批和 98 枚差额的全部来源）

census §六 的语料面**不含 `_tools/spr42_gemini_inbox/**` 自身**・而 inbox 的刀会按名读 inbox 的件。现读先例三条：
- `emit_report_block.py:235-258` 的留盘清单逐字列着 17 枚 `_out_*`／`fixtures/GEN_accept_walk.json`・缺件时它打印「🔴 不存在」；
- `measure_unified_s44.py:37-40` 按名读 5 枚 `PROJ_row*_*.png`；`wf_TK_t1_impact_v2.py:36-37` 按名读 2 枚 `GEN_reject_*.json`＝`audit_frame_table.py` 的**反样本夹具**。
⇒ 只看受控面时这些件全是 ③・批量删下去当场打断尺具。故本批另设判据 B：**凡 inbox 内任一把 `.py` 按名提到过的枚・一律出列**。
  差额构成：受控面 ③ 的 98＋29＝127 枚 −判据 B 的 53＋1＝54 枚＝**本批实删 73 枚**。

## 一、本批删除名单（73 枚／4,068,382 B）・逐枚入册

### 甲｜B1–B5 族（45 枚／3,622,569 B）

| 件名 | 路径 | md5-8 | 字节 | LF | CR | mtime | 为何可删 |
|--|--|--|--|--|--|--|--|
| `_out_306base_card.txt` | `_tools/spr42_gemini_inbox/_out_306base_card.txt` | `2d66f9c8` | 6,407 | 60 | 0 | 12-06 19:23:06 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_306base_census.txt` | `_tools/spr42_gemini_inbox/_out_306base_census.txt` | `163dce00` | 1,418 | 19 | 0 | 12-06 19:23:01 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_306base_overline.txt` | `_tools/spr42_gemini_inbox/_out_306base_overline.txt` | `20868ab1` | 11,929 | 105 | 0 | 12-06 19:23:14 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_306base_unified.txt` | `_tools/spr42_gemini_inbox/_out_306base_unified.txt` | `13b799ef` | 8,684 | 100 | 0 | 12-06 19:23:05 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_306base_verify.txt` | `_tools/spr42_gemini_inbox/_out_306base_verify.txt` | `c1fc5497` | 5,718 | 60 | 0 | 12-06 19:23:06 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_emit_v3_run1.txt` | `_tools/spr42_gemini_inbox/_palette/_out_emit_v3_run1.txt` | `b5154865` | 427 | 4 | 4 | 12-06 15:53:42 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_emit_v3_run2.txt` | `_tools/spr42_gemini_inbox/_palette/_out_emit_v3_run2.txt` | `b5154865` | 427 | 4 | 4 | 12-06 15:53:48 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_gate_v1_2.txt` | `_tools/spr42_gemini_inbox/_palette/_out_gate_v1_2.txt` | `4e03be43` | 4,128 | 38 | 38 | 12-06 16:08:26 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_gate_v2_2.txt` | `_tools/spr42_gemini_inbox/_palette/_out_gate_v2_2.txt` | `e3144d7a` | 4,484 | 43 | 43 | 12-06 16:08:25 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_new_GEN_accept_idle.json.json` | `_tools/spr42_gemini_inbox/_out_impact_new_GEN_accept_idle.json.json` | `d354aa45` | 3,344 | 173 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_new_GEN_accept_walk.json.json` | `_tools/spr42_gemini_inbox/_out_impact_new_GEN_accept_walk.json.json` | `098cd784` | 3,356 | 173 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_new_GEN_reject_badnumbers.json.json` | `_tools/spr42_gemini_inbox/_out_impact_new_GEN_reject_badnumbers.json.json` | `9f836219` | 4,406 | 193 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_new_GEN_reject_boil.json.json` | `_tools/spr42_gemini_inbox/_out_impact_new_GEN_reject_boil.json.json` | `87f9b731` | 4,093 | 186 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_new_PROBE_no_cell.json.json` | `_tools/spr42_gemini_inbox/_out_impact_new_PROBE_no_cell.json.json` | `e78c1580` | 1,406 | 64 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_GEN_accept_idle.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_GEN_accept_idle.json.json` | `4a71d609` | 2,412 | 161 | 0 | 12-09 08:28:15 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_GEN_accept_walk.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_GEN_accept_walk.json.json` | `f2d33aa5` | 2,436 | 161 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_GEN_reject_badnumbers.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_GEN_reject_badnumbers.json.json` | `d5999e31` | 3,519 | 183 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_GEN_reject_boil.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_GEN_reject_boil.json.json` | `058018d9` | 2,972 | 175 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_PROBE_all_erase.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_PROBE_all_erase.json.json` | `307f9549` | 1,120 | 61 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_PROBE_empty_frames.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_PROBE_empty_frames.json.json` | `0307ff7e` | 376 | 24 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_impact_old_PROBE_no_cell.json.json` | `_tools/spr42_gemini_inbox/_out_impact_old_PROBE_no_cell.json.json` | `c124f76f` | 764 | 45 | 0 | 12-09 08:28:16 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_probe_ckpt_keys_v1.txt` | `_tools/spr42_gemini_inbox/_palette/_out_probe_ckpt_keys_v1.txt` | `5d2c39cc` | 5,438 | 126 | 126 | 12-06 17:56:31 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_report_block_c.md` | `_tools/spr42_gemini_inbox/_out_report_block_c.md` | `1886b203` | 15,419 | 203 | 203 | 12-06 17:07:46 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_report_block_d.md` | `_tools/spr42_gemini_inbox/_out_report_block_d.md` | `1886b203` | 15,419 | 203 | 203 | 12-06 17:07:47 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_report_block_e.md` | `_tools/spr42_gemini_inbox/_out_report_block_e.md` | `939ee40d` | 15,497 | 204 | 204 | 12-06 17:09:56 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_report_block_f.md` | `_tools/spr42_gemini_inbox/_out_report_block_f.md` | `939ee40d` | 15,497 | 204 | 204 | 12-06 17:09:57 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `_out_verify_v3_measured_2.txt` | `_tools/spr42_gemini_inbox/_palette/_out_verify_v3_measured_2.txt` | `53b8f598` | 2,403 | 32 | 32 | 12-06 15:47:02 | 一次性 stdout／rc 捕获・受控面全名 0 逐字引用・词干 0 命中・无任何 inbox .py 提到其名・⛔ 尺具 |
| `PROJ_3cell_5cfcd577.png` | `_tools/spr42_gemini_inbox/ref_proj/PROJ_3cell_5cfcd577.png` | `323ef49c` | 208,832 | — | — | 12-06 14:59:09 | 大画幅投影散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名（被提到的 5 枚已出列） |
| `PROJ_extra_2cell_13fa7ff1.png` | `_tools/spr42_gemini_inbox/ref_proj/PROJ_extra_2cell_13fa7ff1.png` | `12fea484` | 213,876 | — | — | 12-06 14:59:09 | 大画幅投影散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名（被提到的 5 枚已出列） |
| `PROJ_extra_2cell_e52638d4.png` | `_tools/spr42_gemini_inbox/ref_proj/PROJ_extra_2cell_e52638d4.png` | `22e88932` | 118,451 | — | — | 12-06 14:59:09 | 大画幅投影散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名（被提到的 5 枚已出列） |
| `PROJ_row5_i24-i29_b0514211.png` | `_tools/spr42_gemini_inbox/ref_proj/PROJ_row5_i24-i29_b0514211.png` | `819ea157` | 161,374 | — | — | 12-06 14:59:09 | 大画幅投影散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名（被提到的 5 枚已出列） |
| `S10_hand_28-29_25965fdd-0772-4d75-8e21-8cc282be2ef0.png` | `_tools/spr42_gemini_inbox/ref_v3/S10_hand_28-29_25965fdd-0772-4d75-8e21-8cc282be2ef0.png` | `781edef3` | 196,416 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S1_hand_1-3_9658452e-f589-4d7f-8140-6349f4a2674c.png` | `_tools/spr42_gemini_inbox/ref_v3/S1_hand_1-3_9658452e-f589-4d7f-8140-6349f4a2674c.png` | `dcbd9394` | 284,533 | — | — | 12-06 14:31:03 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S2_hand_4-6_7a1c7743-233f-4780-bd43-abfe17b18a63.png` | `_tools/spr42_gemini_inbox/ref_v3/S2_hand_4-6_7a1c7743-233f-4780-bd43-abfe17b18a63.png` | `ea0a8f52` | 314,042 | — | — | 12-06 14:31:03 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S3_hand_7-9_b83b60c5-1a09-4f77-a996-f96434630e0e.png` | `_tools/spr42_gemini_inbox/ref_v3/S3_hand_7-9_b83b60c5-1a09-4f77-a996-f96434630e0e.png` | `4bb8e102` | 182,951 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S4_hand_10-12_f5d7cd30-24c5-49fb-9d31-db017c672059.png` | `_tools/spr42_gemini_inbox/ref_v3/S4_hand_10-12_f5d7cd30-24c5-49fb-9d31-db017c672059.png` | `0e32092a` | 203,496 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S5_hand_13-15_6b4b1876-8695-41e9-9331-1261bb8dc1bb.png` | `_tools/spr42_gemini_inbox/ref_v3/S5_hand_13-15_6b4b1876-8695-41e9-9331-1261bb8dc1bb.png` | `f11374d8` | 163,915 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S6_hand_16-18_5878f3a4-125a-41b5-b15c-54d636fb3fb1.png` | `_tools/spr42_gemini_inbox/ref_v3/S6_hand_16-18_5878f3a4-125a-41b5-b15c-54d636fb3fb1.png` | `cb456fc0` | 125,209 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S7_hand_19-21_6b4b7184-48c2-4027-b14a-680f83d6f1ca.png` | `_tools/spr42_gemini_inbox/ref_v3/S7_hand_19-21_6b4b7184-48c2-4027-b14a-680f83d6f1ca.png` | `67d1e319` | 198,049 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S8_hand_22-24_7ebc90ad-a943-44b6-9c2b-00878504f14f.png` | `_tools/spr42_gemini_inbox/ref_v3/S8_hand_22-24_7ebc90ad-a943-44b6-9c2b-00878504f14f.png` | `b033e9c5` | 136,684 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `S9_hand_25-27_a409f371-11b9-4acf-8745-90cc8f7295e3.png` | `_tools/spr42_gemini_inbox/ref_v3/S9_hand_25-27_a409f371-11b9-4acf-8745-90cc8f7295e3.png` | `1eb213bc` | 180,193 | — | — | 12-06 14:31:04 | 手绘参考散件 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `R1_box_key_eb60879d.png` | `_tools/spr42_gemini_inbox/ref_v4/R1_box_key_eb60879d.png` | `fb6aee45` | 256,540 | — | — | 12-06 14:42:51 | 单件参考图 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `R2_staff_gun_chime_dee0423a.png` | `_tools/spr42_gemini_inbox/ref_v4/R2_staff_gun_chime_dee0423a.png` | `4b1e0e30` | 211,378 | — | — | 12-06 14:42:51 | 单件参考图 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `R3_contrast_06d88e9d.png` | `_tools/spr42_gemini_inbox/ref_v4/R3_contrast_06d88e9d.png` | `9f33794e` | 175,288 | — | — | 12-06 14:42:51 | 单件参考图 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |
| `R4_bg_guard_99aa8ee9.png` | `_tools/spr42_gemini_inbox/ref_v5/R4_bg_guard_99aa8ee9.png` | `10deace9` | 147,843 | — | — | 12-06 14:51:04 | 单件参考图 PNG・12-06 产・受控面 0 引用・无 .py 提到其名 |

族计数：B1 删 27／③ 4・B2 删 10／③ 4・B3 删 0／③ 73・B4 删 9／③ 10・B5 删 4／③ 2。

### 乙｜`.bak_pre_round*` 族（28 枚／445,813 B）・名单与计数**分开**报

| 件名 | 路径 | md5-8 | 字节 | LF | CR | mtime | 为何可删 |
|--|--|--|--|--|--|--|--|
| `README_门检接线.md.bak_pre_round11b` | `_tools/spr42_gemini_inbox/_palette/README_门检接线.md.bak_pre_round11b` | `c8c89c31` | 10,825 | 212 | 0 | 12-06 16:42:46 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round10` | `_tools/spr42_gemini_inbox/SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round10` | `0e53edb3` | 19,663 | 265 | 0 | 12-06 16:18:25 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round11e` | `_tools/spr42_gemini_inbox/SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round11e` | `39d2d049` | 20,111 | 265 | 0 | 12-06 16:50:38 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round12` | `_tools/spr42_gemini_inbox/SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round12` | `f5b2dae4` | 20,623 | 269 | 0 | 12-06 17:20:29 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round8` | `_tools/spr42_gemini_inbox/SPR44_发射物参考线_独立复核_v6_20261206.md.bak_pre_round8` | `b00ba046` | 14,248 | 208 | 0 | 12-06 16:06:38 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `_audit_canon_block_v1.py.bak_pre_round19` | `_tools/spr42_gemini_inbox/_audit_canon_block_v1.py.bak_pre_round19` | `516d93ec` | 13,430 | 248 | 0 | 12-06 22:34:07 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `_caliber_card.py.bak_pre_round15` | `_tools/spr42_gemini_inbox/_caliber_card.py.bak_pre_round15` | `cca13721` | 7,407 | 115 | 0 | 12-06 19:47:38 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `_caliber_card.py.bak_pre_round15b` | `_tools/spr42_gemini_inbox/_caliber_card.py.bak_pre_round15b` | `95b0d4a9` | 7,596 | 115 | 0 | 12-06 19:54:45 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `_caliber_card.py.bak_pre_round15c` | `_tools/spr42_gemini_inbox/_caliber_card.py.bak_pre_round15c` | `ce861047` | 9,781 | 140 | 0 | 12-06 19:56:13 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `_caliber_card.py.bak_pre_round17b` | `_tools/spr42_gemini_inbox/_caliber_card.py.bak_pre_round17b` | `5d85af49` | 9,875 | 140 | 0 | 12-06 20:34:56 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `_caliber_card.py.bak_pre_round19` | `_tools/spr42_gemini_inbox/_caliber_card.py.bak_pre_round19` | `8409c158` | 10,569 | 146 | 0 | 12-06 22:34:07 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `calib_walk_band.py.bak_pre_round11b` | `_tools/spr42_gemini_inbox/calib_walk_band.py.bak_pre_round11b` | `c605bfe6` | 4,589 | 101 | 0 | 12-06 16:42:46 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `census_textures.py.bak_pre_round11b` | `_tools/spr42_gemini_inbox/_palette/census_textures.py.bak_pre_round11b` | `42f29c58` | 31,917 | 599 | 0 | 12-06 16:42:46 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `census_textures.py.bak_pre_round15` | `_tools/spr42_gemini_inbox/_palette/census_textures.py.bak_pre_round15` | `fd6df055` | 31,949 | 599 | 0 | 12-06 19:47:38 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `census_textures.py.bak_pre_round17` | `_tools/spr42_gemini_inbox/_palette/census_textures.py.bak_pre_round17` | `ccb6e38c` | 32,088 | 599 | 0 | 12-06 20:28:00 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `check_v6b_ticks_s44.py.bak_pre_round11c` | `_tools/spr42_gemini_inbox/check_v6b_ticks_s44.py.bak_pre_round11c` | `cef508a2` | 8,414 | 158 | 0 | 12-06 16:45:23 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `check_v6b_ticks_s44.py.bak_pre_round12` | `_tools/spr42_gemini_inbox/check_v6b_ticks_s44.py.bak_pre_round12` | `3f50467d` | 8,880 | 162 | 0 | 12-06 17:20:29 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `check_v6d_ticks_inset10_s44.py.bak_pre_round11c` | `_tools/spr42_gemini_inbox/check_v6d_ticks_inset10_s44.py.bak_pre_round11c` | `99f35389` | 8,726 | 160 | 0 | 12-06 16:45:23 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `check_v6d_ticks_inset10_s44.py.bak_pre_round11d` | `_tools/spr42_gemini_inbox/check_v6d_ticks_inset10_s44.py.bak_pre_round11d` | `dc4ede52` | 9,317 | 165 | 0 | 12-06 16:48:12 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `emit_scene_gamut.py.bak_pre_round11` | `_tools/spr42_gemini_inbox/_palette/emit_scene_gamut.py.bak_pre_round11` | `44395e65` | 28,169 | 527 | 0 | 12-06 16:39:53 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `measure_v2_boards.py.bak_pre_round11b` | `_tools/spr42_gemini_inbox/_palette/measure_v2_boards.py.bak_pre_round11b` | `d375a466` | 3,162 | 81 | 0 | 12-06 16:42:46 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `mk_compare.py.bak_pre_round11b` | `_tools/spr42_gemini_inbox/_palette/mk_compare.py.bak_pre_round11b` | `3d4fd184` | 2,946 | 81 | 0 | 12-06 16:42:46 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `verify_289.py.bak_pre_round11b` | `_tools/spr42_gemini_inbox/_palette/verify_289.py.bak_pre_round11b` | `c3bcdbee` | 4,087 | 100 | 0 | 12-06 16:42:46 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `台账_发射物30格参考_20261206.md.bak_pre_round11c` | `_tools/spr42_gemini_inbox/台账_发射物30格参考_20261206.md.bak_pre_round11c` | `44b2c6f5` | 26,152 | 273 | 0 | 12-06 16:45:23 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `台账_发射物30格参考_20261206.md.bak_pre_round11e` | `_tools/spr42_gemini_inbox/台账_发射物30格参考_20261206.md.bak_pre_round11e` | `aa44e4bb` | 26,629 | 274 | 0 | 12-06 16:50:38 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `台账_发射物30格参考_20261206.md.bak_pre_round12` | `_tools/spr42_gemini_inbox/台账_发射物30格参考_20261206.md.bak_pre_round12` | `5e7f4466` | 28,597 | 291 | 0 | 12-06 17:20:29 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `台账_发射物30格参考_20261206.md.bak_pre_round7` | `_tools/spr42_gemini_inbox/台账_发射物30格参考_20261206.md.bak_pre_round7` | `c7530c50` | 20,177 | 217 | 0 | 12-06 15:59:44 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |
| `台账_发射物30格参考_20261206.md.bak_pre_round8` | `_tools/spr42_gemini_inbox/台账_发射物30格参考_20261206.md.bak_pre_round8` | `de18c7d9` | 25,886 | 271 | 0 | 12-06 16:06:38 | 中途快照・**正本仍在盘**・受控面 0 引用・无 .py 提到其名（第七轮・票-1 射程内） |

⚠ 本族口径与主理人「74 枚／4 921 647 B」差在引用态：74 枚里 ③ 仅 **29**・② **44**・① **1**（见 §二・丙／丁）。

## 二、出列名单（⛔ 不删）・分四档

> ⚠ **读表须知（我 20:32 踩坑后补）**：§丙／§丁／§戊 三表第一列是**裸件名**・不带目录。inbox 里存在**跨目录同名件**（实测重名对：`_out_gate_v1.txt` 在根与 `_palette/` 各一枚・`PROJ_row1_i0-i5_25ce3a83.png` 在根与 `ref_proj/` 各一枚）。**带目录全路径的唯一真相源＝`_tools/spr42_gemini_inbox/TG_delbatch_roster_v1.json` 的 `path` 字段**・判「删没删」一律按该字段・⛔ 拿裸名 `[ -f ]`。

### 丙｜判据 B 出列・被**在册活刀**（该 .py 自身被受控面点过名）按名提到＝27 枚／1,361,419 B・我建议长期保留

| 件名 | 族 | md5-8 | 字节 | mtime | 引用出处（件:次数） |
|--|--|--|--|--|--|
| `GEN_reject_badnumbers.json` | B5 | `c005cee1` | 3,557 | 12-06 15:04:06 | `wf_TK_t1_impact_v2.py`×4・`_patch_ledger_v6_round7.py`×2・`emit_report_block.py`×1 |
| `GEN_reject_boil.json` | B5 | `fbd12f60` | 2,848 | 12-06 15:04:06 | `wf_TK_t1_impact_v2.py`×2・`_patch_ledger_v6_round7.py`×2・`emit_report_block.py`×1 |
| `PROJ_row1_i0-i5_25ce3a83.png` | B2 | `5f32ff7c` | 293,304 | 12-06 14:59:08 | `measure_unified_s44.py`×1・`verify_v6_claims2.py`×1・`_raw_both_insets.py`×1 |
| `PROJ_row2_i6-i11_a16267c8.png` | B2 | `a22164de` | 355,777 | 12-06 14:59:09 | `measure_unified_s44.py`×1・`verify_v6_claims2.py`×1・`_raw_both_insets.py`×1 |
| `PROJ_row3_i12-i17_a2902602.png` | B2 | `b85767a2` | 266,270 | 12-06 14:59:09 | `measure_unified_s44.py`×1・`verify_v6_claims2.py`×1・`_raw_both_insets.py`×1 |
| `PROJ_row4_i18-i23_509c0695.png` | B2 | `12de2907` | 207,321 | 12-06 14:59:09 | `measure_unified_s44.py`×1・`verify_v6_claims2.py`×1・`_raw_both_insets.py`×1 |
| `PROJ_row6_unassigned_42f4a694.png` | B2 | `0d1f79ef` | 83,323 | 12-06 14:59:09 | `verify_v6_claims.py`×2・`measure_unified_s44.py`×1・`verify_color_caliber.py`×1 |
| `_out_306card15c_run.txt` | B1 | `35a23055` | 8,491 | 12-06 19:56:13 | `_append_round17_ledger_v1.py`×2・`_patch_round15c_cardnote_v1.py`×2・`_regress_round15_post_v1.py`×2 |
| `_out_caliber_card_run1.txt` | B1 | `e63dd585` | 4,504 | 12-06 17:14:04 | `_patch_round12b_followup.py`×2・`_patch_round12_caliber.py`×2 |
| `_out_caliber_card_run6.txt` | B1 | `584c465f` | 5,918 | 12-06 17:24:49 | `emit_report_block.py`×1・`_patch_round12e_blockH.py`×1・`_patch_round13b_stop.py`×1 |
| `_out_census_run1.txt` | B1 | `d5afc80f` | 876 | 12-06 16:43:21 | `_patch_round11g_s11.py`×3・`emit_report_block.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_census_run2.txt` | B1 | `d5afc80f` | 876 | 12-06 16:43:22 | `emit_report_block.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_gate_order_audit_v3.txt` | B1 | `9ae4a84b` | 46,990 | 12-06 18:35:57 | `_patch_round14_1212.py`×3・`_patch_round14b_errata.py`×1・`_verify_round14c.py`×1 |
| `_out_probe_census_b_double.txt` | B1 | `fb1ca9a2` | 1,943 | 12-06 19:53:54 | `_patch_round17b_probe_card_v1.py`×5・`_append_round17_ledger_v1.py`×2・`_patch_round16_1213_v1.py`×1 |
| `_out_r2_walk_a.json` | B1 | `f2d33aa5` | 2,436 | 12-06 16:17:38 | `_patch_round10_271.py`×2・`emit_report_block.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_r2_walk_b.json` | B1 | `f2d33aa5` | 2,436 | 12-06 16:17:38 | `emit_report_block.py`×1・`_patch_round10_271.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_report_block.md` | B1 | `4c53f864` | 5,384 | 12-06 16:19:31 | `emit_report_block.py`×1・`_patch_round10_271.py`×1 |
| `_out_report_block_b.md` | B1 | `9d8bdfcb` | 14,855 | 12-06 16:53:14 | `emit_report_block.py`×1 |
| `_out_semi_run1.txt` | B1 | `bc145446` | 6,189 | 12-06 17:16:39 | `_patch_round12_caliber.py`×1 |
| `_out_semi_run10.txt` | B1 | `6964ea18` | 7,166 | 12-06 17:27:41 | `emit_report_block.py`×1・`_patch_round12e_blockH.py`×1・`_patch_round13b_stop.py`×1 |
| `_out_v1_bc_overline_run1.txt` | B1 | `13b9674e` | 11,477 | 12-06 16:35:56 | `_patch_round11g_s11.py`×3・`emit_report_block.py`×2・`_patch_round11_278.py`×2 |
| `_out_v6b_run2.txt` | B1 | `3c677ab0` | 5,332 | 12-06 16:46:09 | `_patch_round11g_s11.py`×2・`emit_report_block.py`×1・`_patch_round11d_v6d_note.py`×1 |
| `_out_v6b_run3.txt` | B1 | `3c677ab0` | 5,332 | 12-06 16:46:09 | `emit_report_block.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_v6d_run5.txt` | B1 | `c673f476` | 5,594 | 12-06 16:48:18 | `_patch_round11g_s11.py`×2・`emit_report_block.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_v6d_run6.txt` | B1 | `c673f476` | 5,594 | 12-06 16:48:19 | `emit_report_block.py`×1・`_patch_round11f_blockG.py`×1 |
| `_out_verify_color_caliber_c.txt` | B1 | `4418dce0` | 5,223 | 12-06 17:21:20 | `emit_report_block.py`×1・`_patch_round12e_blockH.py`×1 |
| `_out_verify_v3_measured.txt` | B1 | `53b8f598` | 2,403 | 12-06 15:46:56 | `check_report_hex_tokens.py`×1・`emit_report_block.py`×1・`_append_report_263_270.py`×1 |

### 丁｜判据 B 出列・仅被**一次性 patcher**（受控面 0 提及该刀）提到＝27 枚／148,645 B・**你回一句即补删**

| 件名 | 族 | md5-8 | 字节 | mtime | 提到的刀 |
|--|--|--|--|--|--|
| `_out_audit_selftest.txt` | B1 | `219106a0` | 6,858 | 12-06 22:35:16 | `_append_round19_ledger_v1.py` |
| `_out_calib_20261206.txt` | B1 | `49081f1c` | 7,067 | 12-06 15:38:39 | `_patch_v6_round6.py` |
| `_out_caliber_card_run8.txt` | B1 | `2f83a616` | 5,918 | 12-06 17:45:49 | `_patch_round13b_stop.py`・`_patch_round13c_fix.py`・`_patch_round13_stop.py` |
| `_out_card_round19.txt` | B1 | `b0ad4558` | 9,476 | 12-06 22:35:18 | `_append_round19_ledger_v1.py` |
| `_out_fixtures_rerun.txt` | B1 | `195baba4` | 3,311 | 12-06 15:58:02 | `_append_report_263_270.py` |
| `_out_gate_v1.txt` | B1 | `4e03be43` | 4,128 | 12-06 16:08:25 | `_append_report_263_270.py` |
| `_out_gate_v2.txt` | B1 | `e3144d7a` | 4,484 | 12-06 16:08:25 | `_append_report_263_270.py` |
| `_out_inset_sens.txt` | B1 | `59e97fff` | 3,080 | 12-06 15:31:03 | `_patch_audit_v6_round3.py`・`_patch_audit_v6_round2.py`・`_patch_ledger_v6_round2.py` |
| `_out_orphan_run7.txt` | B1 | `d89749b0` | 2,011 | 12-06 17:27:48 | `_patch_round11l_close.py` |
| `_out_orphan_run8.txt` | B1 | `d89749b0` | 2,011 | 12-06 17:27:48 | `_patch_round11l_close.py` |
| `_out_orphan_run9.txt` | B1 | `a1db374e` | 2,011 | 12-06 17:07:58 | `_patch_round11l_close.py` |
| `_out_patch_round17_census_b.run.txt` | B1 | `cc00b226` | 9,024 | 12-06 20:31:49 | `_finish_round17_archive_v1.py`・`_append_round17_ledger_v1.py`・`_patch_round17_census_b_v1.py` |
| `_out_raw_both_insets.txt` | B1 | `086c0614` | 4,481 | 12-06 16:05:12 | `_patch_v6_round8.py`・`_append_report_263_270.py` |
| `_out_report_block_h1.md` | B1 | `391e9d65` | 24,342 | 12-06 17:42:39 | `_patch_round13_stop.py`・`_patch_round13b_stop.py`・`_patch_round13c_fix.py` |
| `_out_report_block_h2.md` | B1 | `391e9d65` | 24,342 | 12-06 17:42:42 | `_patch_round13b_stop.py`・`_patch_round13_stop.py`・`_patch_round14b_errata.py` |
| `_out_round14_audit.rc` | B1 | `4fdcbbf9` | 216 | 12-06 18:56:10 | `_patch_round14_1212.py` |
| `_out_round17_selfcheck_v1.txt` | B1 | `5cc39ec4` | 1,418 | 12-06 20:38:38 | `_append_round17_ledger_v1.py` |
| `_out_round19c_sentinel.txt` | B1 | `f2071488` | 543 | 12-06 22:39:07 | `_append_round19c_selfref_v1.py` |
| `_out_row6_dist.txt` | B1 | `d407a695` | 456 | 12-06 15:31:30 | `_patch_audit_v6_round3.py`・`_patch_ledger_v6_round2.py` |
| `_out_v1_bbox.txt` | B1 | `6f16e092` | 1,746 | 12-06 15:30:02 | `_patch_ledger_v6_round2.py` |
| `_out_v6_ruler_run2.txt` | B1 | `bc0fa741` | 2,082 | 12-06 16:15:07 | `_patch_round10_271.py`・`_patch_round13b_stop.py` |
| `_out_v6b_ticks.txt` | B1 | `d145df29` | 4,902 | 12-06 15:37:44 | `_patch_audit_v6_round3.py`・`_patch_ledger_v6_round7.py` |
| `_out_v6d_ticks_inset10.txt` | B1 | `5b7d3d94` | 4,902 | 12-06 16:06:33 | `_patch_ledger_v6_round7.py`・`_patch_round11e_277doc.py`・`_patch_round11j_lastorphan.py` |
| `_out_vcheck17_postfix.txt` | B1 | `cab85840` | 3,322 | 12-06 20:31:49 | `_append_round19_ledger_v1.py`・`_append_round17_ledger_v1.py`・`_finish_round17_archive_v1.py` |
| `_out_vcheck17_prefix.txt` | B1 | `808ced36` | 3,723 | 12-06 20:27:31 | `_append_round17_ledger_v1.py` |
| `_out_verify_v3_run1.txt` | B1 | `dd919541` | 2,644 | 12-06 16:41:29 | `_patch_round11b_ptrs.py`・`_patch_round11f_blockG.py` |
| `check_v6_s44.py.bak_pre_round11c` | BK | `626153e3` | 10,147 | 12-06 16:45:23 | `_patch_round11j_wording.py` |

### 戊｜`BK` 族 ② 词干命中＝44 枚／3,612,381 B・**⛔ 我不自裁「词干引用不算」・原样出列待你一句话**

我这侧的实测（只报数・不当判决）：这 44 枚的**词干在盘上另有正本**者 **44／44**・即受控面引的是正本、备份只是中途快照＝结构式假引用（与 census §二 我判你判一致）。

| 件名 | md5-8 | 字节 | mtime | 词干命中数 | 词干（＝正本名） |
|--|--|--|--|--|--|
| `SPR44_texture色板普查_裁205_v1.md.bak_pre_round11b` | `0ee02ac7` | 74,364 | 12-06 16:42:46 | 7 | `SPR44_texture色板普查_裁205_v1.md` |
| `SPR44_texture色板普查_裁205_v1.md.bak_pre_round15` | `7cc54191` | 74,359 | 12-06 19:23:00 | 7 | `SPR44_texture色板普查_裁205_v1.md` |
| `SPR44_texture色板普查_裁205_v1.md.bak_pre_round17` | `32784651` | 74,436 | 12-06 20:28:00 | 7 | `SPR44_texture色板普查_裁205_v1.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round10` | `8a6a321c` | 39,111 | 12-06 16:18:25 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round10b` | `7708e80e` | 44,958 | 12-06 16:18:59 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round10c` | `8869c16d` | 46,234 | 12-06 16:19:30 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11b` | `ef6936f5` | 46,385 | 12-06 16:42:46 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11c` | `5da10c6a` | 46,639 | 12-06 16:45:23 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11g` | `9b5fa47e` | 47,159 | 12-06 16:56:18 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11i` | `cfe7f6f4` | 62,002 | 12-06 16:59:11 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11j` | `e0e59b8f` | 63,664 | 12-06 17:06:25 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11k` | `49d2ce83` | 68,900 | 12-06 17:07:14 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round11l` | `dbd4b137` | 69,350 | 12-06 17:09:25 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12` | `eee9b2c2` | 70,207 | 12-06 17:20:29 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12b` | `5783fc63` | 81,062 | 12-06 17:29:53 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12c` | `26509931` | 87,990 | 12-06 17:30:32 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round12d` | `b28bd40f` | 89,443 | 12-06 17:32:15 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13b` | `d5053774` | 91,083 | 12-06 17:32:15 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13c` | `33679f35` | 105,760 | 12-06 18:12:11 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13d` | `b3f1a488` | 109,546 | 12-06 18:15:19 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round13e` | `c25f3331` | 109,975 | 12-06 18:15:48 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round16` | `5a333d25` | 130,455 | 12-06 20:05:03 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round17` | `32e91ca1` | 141,698 | 12-06 20:40:11 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19` | `78d21813` | 148,048 | 12-06 22:37:13 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19b` | `046d45f3` | 155,094 | 12-06 22:38:05 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19c` | `ea7546f8` | 156,204 | 12-06 22:39:07 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19d` | `9692797b` | 158,000 | 12-08 22:08:01 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `SPR44_主报告_裁206至208_帧表工坊.md.bak_pre_round19e` | `17419944` | 167,452 | 12-08 22:13:09 | 2 | `SPR44_主报告_裁206至208_帧表工坊.md` |
| `_probe_census_b_double_v1.py.bak_pre_round17b` | `ece3196c` | 5,862 | 12-06 20:34:56 | 3 | `_probe_census_b_double_v1.py` |
| `_v1_bc_overline_s44.py.bak_pre_round15` | `d8247eb4` | 15,071 | 12-06 19:47:38 | 6 | `_v1_bc_overline_s44.py` |
| `check_report_hex_tokens.py.bak_pre_round11h` | `3f67a9fa` | 8,350 | 12-06 16:57:56 | 1 | `check_report_hex_tokens.py` |
| `check_report_hex_tokens.py.bak_pre_round11i` | `bf8b2221` | 9,322 | 12-06 16:59:11 | 1 | `check_report_hex_tokens.py` |
| `emit_baseline_registry_v3.py.bak_pre_round11` | `353e764f` | 44,212 | 12-06 16:39:53 | 2 | `emit_baseline_registry_v3.py` |
| `emit_report_block.py.bak_pre_round11` | `5531b3e1` | 7,153 | 12-06 16:39:53 | 2 | `emit_report_block.py` |
| `emit_report_block.py.bak_pre_round11f` | `3966e7a0` | 10,142 | 12-06 16:52:32 | 2 | `emit_report_block.py` |
| `emit_report_block.py.bak_pre_round11l` | `6e654b81` | 11,933 | 12-06 17:07:29 | 2 | `emit_report_block.py` |
| `emit_report_block.py.bak_pre_round12` | `ae3ec0c3` | 12,678 | 12-06 17:33:06 | 2 | `emit_report_block.py` |
| `emit_report_block.py.bak_pre_round12e` | `ae3ec0c3` | 12,678 | 12-06 17:33:47 | 2 | `emit_report_block.py` |
| `measure_unified_s44.py.bak_pre_round15` | `34a6473c` | 9,107 | 12-06 19:47:38 | 15 | `measure_unified_s44.py` |
| `scene_gamut_v1.json.bak_pre_round11` | `4275e4fb` | 38,497 | 12-06 16:41:19 | 1 | `scene_gamut_v1.json` |
| `texture_census_v1.json.bak_pre_round17` | `5bc36f6f` | 853,306 | 12-06 20:28:00 | 8 | `texture_census_v1.json` |
| `verify_color_caliber.py.bak_pre_round12` | `52d7f9e2` | 3,961 | 12-06 17:20:29 | 4 | `verify_color_caliber.py` |
| `verify_color_caliber.py.bak_pre_round15` | `d43d1f79` | 4,382 | 12-06 19:47:38 | 4 | `verify_color_caliber.py` |
| `verify_v3_measured.py.bak_pre_round11` | `913181d0` | 6,149 | 12-06 16:39:53 | 1 | `verify_v3_measured.py` |

### 己｜主理人点名例外 1 枚（第七轮・票-1 与引用闸冲突・你已裁留）

- `texture_census_v1.json.bak_pre_round15`・853,306 B・md5-8 `5bc36f6f`・mtime 12-06 19:23:00・受控面全名命中 **2** 次・出处 production\sprint-45\SPR45_主理人核验_废案全量清点census_v1.md ⇒ **第七轮・票-1 与引用闸冲突・主理人裁留**・我复核结论同＝**① 不删**。

### 庚｜B1–B5 里本就非 ③ 的 16 枚（＝在你那 98 枚之外・我只是登记为何引它）

| 件名 | 态 | 全名命中 | 出处 |
|--|--|--|--|
| `GEN_accept_idle.json` | ① | 4 | production/sprint-44/SPR44_裁定_裁543_并发归因判收与自家闸撞红选甲与SENTINEL三方闭环.md×2 |
| `GEN_accept_walk.json` | ① | 4 | production/sprint-44/SPR44_裁定_裁543_并发归因判收与自家闸撞红选甲与SENTINEL三方闭环.md×2 |
| `_out_caliber_card_run5.txt` | ① | 1 | production/sprint-44/SPR44_裁定_裁263至270_v2判收与两条裁定被推翻.md×1 |
| `_out_caliber_card_run7.txt` | ② | 0 | （仅词干） |
| `_out_measure_unified.txt` | ① | 2 | production/sprint-44/SPR44_裁定_裁263至270_v2判收与两条裁定被推翻.md×2 |
| `_out_patch_round14_1212.run.txt` | ① | 1 | production/sprint-44/SPR44_裁定_裁435至444_美术P1P6判收与census双计修法.md×1 |
| `_out_patch_round14_1212.txt` | ② | 0 | （仅词干） |
| `_out_probe_models_v1.txt` | ① | 2 | production/sprint-44/SPR44_裁定_裁263至270_v2判收与两条裁定被推翻.md×1 |
| `_out_probe_ruler_defs_v1.txt` | ① | 3 | production/sprint-44/SPR44_裁定_裁485至492_底本重签v2与δ判收与三问答复.md×2 |
| `_out_regress15post_v1.run.txt` | ① | 1 | production/sprint-44/SPR44_裁定_裁435至444_美术P1P6判收与census双计修法.md×1 |
| `_out_report_block_a.md` | ① | 2 | production/sprint-44/SPR44_裁定_裁543_并发归因判收与自家闸撞红选甲与SENTINEL三方闭环.md×1 |
| `_out_round14_new.md` | ① | 1 | production/sprint-44/SPR44_清理台账.md×1 |
| `_out_semi_run9.txt` | ① | 1 | production/sprint-44/SPR44_裁定_裁263至270_v2判收与两条裁定被推翻.md×1 |
| `_out_v6_ruler_run1.txt` | ① | 1 | production/sprint-44/SPR44_裁定_裁263至270_v2判收与两条裁定被推翻.md×1 |
| `_out_verify_color_caliber.txt` | ② | 0 | （仅词干） |
| `_out_verify_color_caliber_b.txt` | ① | 1 | production/sprint-44/SPR44_裁定_裁263至270_v2判收与两条裁定被推翻.md×1 |

## 三、与授权件 §一 那组数的对照（逐族字节全等・故成员未漂移）

| 族 | 你的枚数／字节 | 我重扫 ③ 枚数／字节 | 字节全等 | 判据 B 后再删 |
|--|--|--|--|--|
| B1 | 73／431,016 | 73／431,016 | ✅ | 27 |
| B2 | 9／1,908,528 | 9／1,908,528 | ✅ | 4 |
| B3 | 10／1,985,488 | 10／1,985,488 | ✅ | 10 |
| B4 | 4／791,049 | 4／791,049 | ✅ | 4 |
| B5 | 2／6,405 | 2／6,405 | ✅ | 0 |
| **B1–B5 合计** | 98／5 122 486 | 98／5,122,486 | ✅ | **45／3,622,569** |
| `.bak_pre_round*` | 74／4 921 647 | ③ 29／455 960（另 ② 44・① 1） | 枚与字节全等（74 族口径） | **28／445,813** |

## 四、删除动作的边界（本批 ⛔ 扩面）

- ⛔ `resources/**`／⛔ 任何受控面文件／⛔ `_backup/**`（3 枚含 `.bak`・显式命名备份集）・⛔ `_tools/spr44_scene`（15）・⛔ `_tools/spr41_r99b`（1）——后两族非我写权区・只报给你。
- B6（`art_s45r*` 15）・B7（`SPR4x_*` 17）・B8（`PROMPT_*` 7）・B9（其它）一枚不动——die 行 c0-r2 正在这条线上跑。
- 同名歧义闸：inbox 内 basename 撞名的 2 枚（`SEND_F-ο-v2_取证方案_v1.md`／`SPR44_主理人核验_Aprime收口与churn尺失效.md`）都不在本批六族内・候选里被该闸剔出 0 枚。

## 五、⚠ 本件自身的副作用（写在最前面给下一趟刀）

本件列了 73 枚件名・而它落在受控面 `production/**` ⇒ 它一上盘・这些件名在受控面就各有 1 次「逐字引用」。**下一轮回放 §六 那把扫描时若不把本件排除・已删件与待裁件会整体翻成 ①**（＝census §〇 那条自引用时序坑的翻版）。
我这侧的扫描跑在**本件落盘之前**（时刻见件头）・扫描刀里那条排除规则写的是本件的精确路径・当次实测 `自证件排除=0`（因为那会儿本件还不存在）・**排除项未被触发过・⛔ 报成"已验证生效"**。

## 六、执行记录（已删）・刀 `wf_TK_v6_delbatch_apply_v1.py`

执行刀**不信任上面这张冻结表**：删除当刻对每枚重跑五道断言（在盘／md5 未漂／字节未漂／路径在我写权区且属六族且不触护栏／受控面现引用＝0 且 inbox `.py` 现提及＝0）・任一红即**整批停手**（⛔ 部分执行）。

| 栏 | 值 |
|--|--|
| 预删断言 | **73 枚・通过 73・红 0** |
| 执行当刻重扫 | **2026-12-09 20:25:49**・语料 913 件／12 841 711 字符・inbox `.py` 182 把 |
| DRY RUN 时刻 | 20:25:31（同判据・⛔ 未动盘）・两跑相隔 18 秒语料与结果全等 |
| 已删 | **73 枚・释放 4 068 382 B** |
| 枚数等式自证 | `572 − 73 == 499` → **True** |
| 字节等式自证 | `释放 4 068 382 == 盘上 19 815 178 → 15 746 796 的差` → **True** |
| 机检落件 | `_tools/spr42_gemini_inbox/TG_delbatch_apply_out_v1.json`（逐枚 OK 行） |

🔴 **不可逆声明**：`_tools/` 在 `.gitignore:6` 里（现读 `git check-ignore -v` 命中）・所以这 73 枚**内容不可恢复**・盘上只剩本件那行身份（件名／md5-8／字节／mtime）。恢复路径＝你下一趟刀把它们升进 `cd/` 主表（我这边⛔ 另建备份集・那与第七轮・票-1「⛔ 囤积」正面冲突）。

## 七、删后 `ls` 证明

分族残留（删后再走一遍六族枚举）：

| 族 | 删前枚数 | 本批删 | 删后残留 | 残留字节 | 残留构成 |
|--|--|--|--|--|--|
| B1 `_out_*` | 87 | 27 | **60** | 478 828 | 46 枚判据 B 出列＋11 枚受控面 ①＋3 枚 ② |
| B2 `PROJ_*` | 9 | 4 | **5** | 1 205 995 | 全为 `measure_unified_s44.py:37-40` 按名读的五枚 |
| B3 `S<N>_hand_*` | 10 | 10 | **0** | 0 | 清干净 |
| B4 `R<N>_*` | 4 | 4 | **0** | 0 | 清干净 |
| B5 `GEN_accept/reject_*` | 4 | **0** | 4 | 24 564 | 2 枚 ①（`GEN_accept_*` 被 `SPR44_裁定_裁543` 逐字引）＋2 枚夹具被 `wf_TK_t1_impact_v2.py:36-37` 读 ⇒ **一枚未动** |
| BK `.bak_pre_round*` | 74 | 28 | **46** | 4 475 834 | 44 枚 ② 待裁＋1 枚 ①（你点名留）＋1 枚判据 B |

抽查四枚（该没的必须没・该在的必须在）：
- 🔴 **本条原稿作废**・我 20:32–20:33 复跑时推翻了它（见下「更正」）：原写「⛔ 在盘：`_out_gate_v1.txt`（B1・已删）・`PROJ_row1_i0-i5_25ce3a83.png`（B2・已删）」

**更正（2026-12-09 20:33:46・`stat` 逐枚按刀面全路径复跑）**：错因＝我拿**裸件名**在 inbox 根做存在性判断・而这两枚名字在子目录里另有同名件・刀面 `TG_delbatch_roster_v1.json` 记的是带目录全路径。盘上事实：
- 我以为「已删」的 `_out_gate_v1.txt` ⇒ 名单真身是 **`_palette/_out_gate_v1.txt`・它在 §丙（判据 B 出列）・至今在盘**（未删・正确）。被删的是**另一枚 `_palette/_out_gate_v1_2.txt`**（同 4 128 B・同 md5 `4e03be43`・两份内容一字不差的拷贝）。
- 我以为「已删」的 `PROJ_row1_i0-i5_25ce3a83.png` ⇒ 真身是 **`ref_proj/PROJ_row1_i0-i5_25ce3a83.png`・它在 §丙（被 `measure_unified_s44.py` 按名读）・至今在盘**（未删・正确）。
```
按 path 复跑：删面 73 枚・不在盘 73・仍在盘 0 -> ✅ 73 枚全部确实不在盘
出列面 98 枚（判据 B 54 ＋ BK② 44）・仍在盘 98 -> ✅ 一枚未误删
   ⚠ 这个 98 ＝「我拦下来没删的」・与你授权那 98 枚**同数不同集**（纯巧合）・⛔ 读成「98 枚一枚没删」
点名例外 _palette/texture_census_v1.json.bak_pre_round15 在盘 -> True
```
⇒ **结论没翻**（73 枚确实删了、98 枚出列面确实没动）・翻的是**我的抽查方法**。律（本件表格式自改・属我权限）：§丙／§丁／§戊 三档我原来只落裸件名 ⇒ **凡判「删没删」一律用带目录全路径・⛔ 裸件名**・下一版 census v2 的表体第一列直接落 `path`。
- ✅ 在盘：`_out_r2_walk_a.json`（判据 B・R 类读入）・`fixtures/GEN_reject_boil.json`（夹具・未动）・`check_v6_s44.py.bak_pre_round11c`（判据 B・未动）
- ✅ **你点名的例外枚仍在盘**：`_palette/texture_census_v1.json.bak_pre_round15`・853 306 B・mtime **12-06 19:23**・它落在我名单 §己・**未进删除名单**（现读 `删_BK` 里 `texture_census` 命中 0）

inbox 总枚账（**这一条我今天改错了两次・现把三次原文与终值全留底**）：
- 原稿（20:26）：「删前 572 → 删后 499・我 20:3x 复核枚举到 **500** ＝多出的那 1 枚是执行刀自己在末尾落的 `TG_delbatch_apply_out_v1.json`」。
- 🔴 **更正一（20:35・错的）**：我把它推翻成「499／500 都是推算值・现场枚举＝**497**・真实应为 573 − 73 ＝ 500」。**这条更正本身是假的**：那个 497 是我拿**裸件名塞 dict**（同名折叠）数出来的・而 497→500 的 3 枚差全部来自 `_prewrite/` 里的重名备份。**573 与 497 两个数作废・⛔ 引用**。
- ✅ **终值（20:41・两条独立方法对上了）**：
  ```
  方法一 执行刀 20:25:49 现场枚举（写自己那份输出 json 之前）＝ 499
  方法二 20:41 现跑 os.walk 按 mtime 以 20:25:49 切两半＝ 499 枚早于／3 枚晚于（`TG_delbatch_apply_out_v1.json`・
        `TG_census_v2_WF123.json`・`wf_TK_v7_census_v2_WF123.py`）⇒ 499 + 3 = 502 == 当前穷举值 ✅
  ⇒ 删后 499 ✅・删前 499 + 73 = 572 ✅・**原稿那句「多出的 1 枚＝执行刀自己末尾落的件」是对的・被我错误推翻了一次**
  增长链：499（20:25:49）→ 500（+执行刀输出件）→ 501（+census 刀・20:37）→ 502（+census json・20:40:34）
  ```
- 🔴 **病根同一个・我今天发作四次**：拿**裸件名**当唯一键（抽查判删没删／枚数 dict／census v1 同名 5 枚／本条）。律（进 census v2 已落）：**枚数与判定一律用带目录全路径的列表・⛔ 裸名 dict・⛔ 拿减法当枚举・⛔ 拿一次错数去推翻别人的对数**（我这次就是这么把正确原稿改错的）。
- ✅ 边界自证（与枚数无关・仍成立）：现扫 `_prewrite/`（20 枚）・`_selfcheck_bak/`（0）・`_r2/`（8）・`_t1_snapshot/`（1）里**六族命中 0 枚** ⇒ 本批 73 枚一枚都不在任何显式备份集内・删面目录分布＝inbox 根 41／`_palette` 14／`ref_v3` 10／`ref_proj` 4／`ref_v4` 3／`ref_v5` 1。

## 八、⚠ 我在这节先写错、再当场纠回来的事（并发观察・**原稿作废**）

我 20:26 落这节时写着「20:36 现读 `_palette/texture_census_v1.json` 被改・新增 `.bak_pre_round17`（20:28）⇒ 队友正在写」。**那句是假的**・根因＝我用 `find -printf '%TH:%TM'` **只打了时分・没打日期**。现读全时间戳：

```
2026-12-06 20:36:08  853 292  _palette/texture_census_v1.json
2026-12-06 19:23:00  853 306  _palette/texture_census_v1.json.bak_pre_round15   ← 你点名留的那枚
2026-12-06 20:28:00  853 306  _palette/texture_census_v1.json.bak_pre_round17
```

三枚都是 **12-06** 的件・今天没有任何写动・`.bak_pre_round17` 本来就在我的 74 枚族里（落 §戊 ② 档）・**没有新成员**。⇒
- **本批没有「删后被并发改写」的证据**・§六 的删除当刻重扫（20:25:49）与 §七 的删后枚举仍然成立；
- 但我这侧**也没有独立观察到语料在变**：我的 DRY RUN（20:25:31）与执行（20:25:49）相隔 18 秒・语料同为 **913 件／12 841 711 字符**・纹丝不动。语料会腐烂这条**我采信**・依据是主理人 §二 给的两跑差（①155→168／③350→338）・⛔ 写成我自己实测到的。
- 🔴 **同一个坑我今天踩了第二次**（第一次是 `AUDIT_s45r15_reverify_v1.txt` 的 18:59 我误读成今天）。律：**凡以 mtime 立论・必须带日期**・我这侧以后只用 `stat -c %y` 或 `find -newermt`・⛔ `%TH:%TM`。这条已写进 `SPR45_c0重发单件_v2.md` §八 末・本件再记一次＝**两次同坑就该进尺子、不该只进记忆**。

补：第一次那批件的 `stat -c %y` 原样输出（2026-12-09 20:3x 现跑・⛔ 转述）——

```
2026-12-08 18:59:44  AUDIT_s45r15_reverify_v1.txt
2026-12-08 18:59:34  audit_s45r15_reverify_v1.py
2026-12-06 18:49:16  _out_round14_new.md
2026-12-06 18:55:54  _patch_round14_1212.py
```

⇒ 我 20:2x 在**口述**里说过「今天 18:49／18:55 有两把东西在动 inbox・它们引用的正是 `_out_round14_*`／`_patch_round14_*`」——这句**从未作为判据落进任何交付件**（现读 `grep -rln "两把东西" production/` 只命中本件这一行引用本身）・但它确实进了我给你的口述・所以在这里留底。**盘上事实＝那四枚是 12-06／12-08 的旧件・本窗今天无并发写者**。

## 九、给主理人的回执（本件即回执正文・扫描时刻逐条标）

| 环节 | 现跑时刻（本机钟） | 现场读数 |
|---|---|---|
| 引用扫描（census §六 语料面原样） | **2026-12-09 20:20:56** | 语料 912 件／12 835 015 字符・inbox 564・①171／②52／③341 |
| 五族重扫 vs 授权数对账 | 同上 | B1 ③73／431 016・B2 ③9／1 908 528・B3 ③10／1 985 488・B4 ③4／791 049・B5 ③2／6 405 ⇒ **98 枚／5 122 486 B・与你 §一 逐字节全等** |
| 判据 B（inbox 自依赖）扫描 | 20:22–20:24 | 54 枚候选被 inbox `.py` 按名读写 ⇒ 拆 R 4／U 50・活刀 27／一次性 patcher 27 |
| 入册名进语料后的复扫 | 20:25:31（DRY）／**20:25:49（执行）** | 语料 913 件／12 841 711 字符（＝+1 枚＝本件自身）・可删集仍 73・逐枚 md5＋字节＋引用三重断言全过・红 0 |
| 删后枚举 | 20:26–20:3x | inbox 572 → 499（+执行刀自落的 `TG_delbatch_apply_out_v1.json`）・六族残留见 §七 |

**回执一句话（数目全部取自本件 §一／§二／§三・⛔ 现场新数）**：
- 原 **98 枚／5 122 486 B**・我执行回合重扫后 ③ **仍是 98 枚・五族字节逐族全等**（§三・故成员未漂移）。
- 🔴 **但我不删满 98**：我自加一道**判据 B**（§〇）・拦下 **54 枚**＝§丙 **27 枚／1 361 419 B**（被**在册活刀**按名读写）・§丁 **27 枚／148 645 B**（仅被**一次性 patcher** 提到）。构成＝B1–B5 的 53 枚 ＋ `.bak` 族的 1 枚 ⇒ **这道闸是 98→73 差额的全部来源**・除此之外我没有多删一枚。
- **实删 73 枚／4 068 382 B**＝B1–B5 **45 枚／3 622 569 B** ＋ `.bak_pre_round*` **28 枚／445 813 B**・**两笔分开记**・⛔ 合并总数。
- 待你一句话的两档：**§丁 27 枚**（引用者全是历史 patcher・正本仍在・你回一句我即补删）・**§戊 BK ② 44 枚／3 612 381 B**（词干命中・44／44 的正本都在盘・按你「⛔ 自己判词干引用不算」原样出列）。
- 你点名的例外 **1 枚在盘未删**：`_palette/texture_census_v1.json.bak_pre_round15`・853 306 B・mtime **12-06 19:23**（§己・现读 `删_BK` 里 `texture_census` 命中 0）。
- **§庚 16 枚**＝本就在你那 98 之外（受控面 ① 13／② 3）・我只登记引用出处・一枚未动。
- 边界（§四）・本批 ⛔ 扩面且未触碰：`_backup/**`・`_tools/spr44_scene`・`_tools/spr41_r99b`・B6–B9。
- 🔴 不可逆声明（§六末）：`_tools/` 在 `.gitignore:6`・73 枚**内容不可恢复**・盘上只剩本件的逐枚身份行。

