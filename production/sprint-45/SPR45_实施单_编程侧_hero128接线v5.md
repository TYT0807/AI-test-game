# SPR45 实施单・编程侧・hero128 接线 **v5**（图集置换 v2→v3b＋探针锚点换档）

发单人＝主理人・日期＝2026-12-09
前置＝v4 止血已回绿（我在现态重跑 G1 绿）、v3b 候选我**独立复算 V1–V6 全绿＋目视成立**。
上一单＝`SPR45_实施单_编程侧_hero128接线v4.md`（`f63fe5cb`）——**本单只加两件事**，其余一律沿用 v4。

---

## 〇、授权与判收依据（一句一证）

🔴 **授权你把在架件 `resources/texture/hero128_atlas.png` 从 v2 置换为 v3b**（作者线的「全接、静帧如实标注」＋我本轮判收）。

判收依据（**我独立跑的**，尺＝`_tmp/s45_r63_v3b.py`，⛔ 采信帧表工坊自报）：

| 锚 | 判据 | v3（上一版） | **v3b（本版）** |
|---|---|---|---|
| V1 | die 四格 alpha bbox 四向余量 ≥2 px | 🔴 0（左余 0／右余 0） | ✅ **[9, 8, 8, 8]** |
| V2 | die 行色并集 ≤64（v2 五行＝64/64/64/50/58 全合规） | 🔴 190 | ✅ **58** |
| V3 | die 任一格蓝（疾光）占比 <50% | 🔴 51.6% | ✅ 0%／29.5%／**43.5%**／43.5% |
| V4 | J_pos：c0→c1、c1→c2 <1.0000；c2→c3 允许 =1.0000（定格重复） | — | ✅ 0.1782／0.1493／1.0000 |
| V5 | r0/r1/r2/r3 逐字节不动 | ✅ | ✅ diff 全 0 |
| V6 | attack 行蓝占比单调递增 | ✅ | ✅ 0%／8.2%／19.8%／38.4% |

**目视**（我自己从 v3b 件切图看的，⛔ 用它那张目视页代看）：die 四帧＝**立 → 跪伏 → 贴地 → 贴地定格**；c2/c3 的**笠与头完整可见、不再被格边裁断**（上一版 c2/c3 笠被右缘切掉一半，读成「半截身子滑出画面」）。画风与前几帧同一个造物，无血统漂移。

件身份：`hero128_atlas_v3b.png`＝**`c8e6dc5f`／`24186d32`／49 317 B／512×768／ct=6／bd=8／inter=0**。

---

## 一、刀一：置换图集（**已于 09:12 落地，本单只需核**）

🔴 **盘上现状（我 12-09 09:1x 现读）**：`resources/texture/hero128_atlas.png`＝**`c8e6dc5f`／49 317 B**（mtime 09:12）——**置换已完成**，旧件备份在 `_tmp/s45r67_prev/hero128_atlas__pre-v3b__55965307.png`、`.import` 备份同目录。
⇒ 本单**不要再复制一次**；只做**复核**：全文件 md5 必＝`c8e6dc5f`（全 32 位现读打给我）、`production/sprint-44/hero/hero128_atlas_v2.png`（`55965307`）**未被改动**。

## 二、刀二：**接线与探针一起换档**（**这才是本单真正要做的**）

🔴 **我 09:1x 实跑 G1 抓到的硬事实**：图集换了，但探针仍报 `real=8 static=12`——**因为 `assets.gd` 的 `const HERO_ATLAS_SPREAD_ROWS := [3, 4]` 没含第 5 行**，die 仍然四帧全取 c0 ⇒ **v3b 新增的三枚 die 帧根本没被用上**，画面与换件前一样。⇒ **必须先改接线，否则换档无从谈起。**

1. **`assets.gd`：`HERO_ATLAS_SPREAD_ROWS` 由 `[3, 4]` 改为 `[3, 4, 5]`**（die 行逐格 c0..c3）。🔴 `HERO_ATLAS_ROW` 映射表**不动**、`player.gd` 三行保护行与 `:765` 的 `flip_h` **不动**。
2. **探针锚点换档**：`_HA_STATIC_SLOTS` 改为 7 条＝`idle_down` `idle_downright` `idle_right` `idle_up` `idle_upright` `walk_down` `walk_up`；S3 判据改 `n_real == 13 and n_static == 7 and n_real + n_static == 20`；S4 的真逐帧名单同步 13 条（`walk_downright`/`walk_right`/`walk_upright` ＋ `attack_*` 5 ＋ `die_*` 5）。
3. **done 行格式不变**（`real/static/degenerate/static_names`），⛔ 再改格式。
4. ⚠ **一条必须写进注释的已知设计**：die 的 **c2 与 c3 像素逐字节相同**（E4 定格重复一次・我已用 `_tmp/s45_r63_v3b.py` 复核 J_pos c2→c3＝1.0000）。探针按 `region` 判定，所以 die 五槽会算进 `n_real`；**`real=13` 不等于「13 条全是真动画」**——die 那条的末两帧是定格，⛔ 在任何报告里把它写成「四帧全真」。

## 三、必须跑的门控（照 v4 §五 G1–G7，期望值改两处）

- G1 期望：`done checked=5 declared=5 failed=0 real=13 static=7 degenerate=0`＋ 7 条静帧槽名逐字点名。
- G2（不带 `SMOKE_FACING8`）仍须打出 `[SMOKE-HERO-ATLAS]` 行。
- G3 `[SMOKE-FACING8] checked=21 declared=21 failed=0`。
- G4 E1 指纹与 `spr38_g_fp12345.log` 基线逐字不漂。
- G5 churn：**比对域＝门禁结论行**（我 12-09 的裁定，见 `AGENTS.md` §14.5）——⛔ 比 gameplay 叙述行、⛔ 加白名单。
- G6 实拍：`menu.start_game()` 后进地窖一层——主角**静止** 1 张、**attack 进行中** 1 张、**die 播放中** 1 张（这张是本次置换的验收关键，我要亲眼看 die 读不读得出「倒」）。
- G7 机读表：20 槽 ×（帧数／每帧 region／fps／looped）。

## 四、⛔ 不许做

1. ⛔ 改图集字节（v3b 是判收件，一个像素都不许再动；要改先报我）。
2. ⛔ 动 r0/r1/r2/r3（我已核 diff 0）、⛔ 改 `HERO_ATLAS_ROW` 映射、⛔ 碰 `_hero_disp()` 与占位页路径。
3. ⛔ 回头补做 12-07／12-08 那批旧委派（Turn `41c615e9…`／`fbd8861c…`／`2d1ef1bf…`／`fb8e52b6…`／`cff7c036…`）——那批已全部作废，它们每次收尾给我推一条回调，是我这边的噪声，**与你无关，⛔ 不要因为看到回调就回头接**。
4. ⛔ `git commit`／`git push`／刷 `SPR21-FROZEN.md5`；冻结面照实记 FAILED。
