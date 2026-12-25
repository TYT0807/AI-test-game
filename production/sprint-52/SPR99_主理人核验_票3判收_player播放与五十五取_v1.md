# SPR99・主理人核验・票3 判收（player.gd hurt／dash 播放）＋冻结表五十五取・v1（主理人・12-25）

- 来件＝`production/sprint-52/SPR99_简报_票3_player播放_编程侧_v1.md`（**f21da615**／23,205B）。
- 我现读：`scripts/player.gd` **8a93d525**（3,683 行・+175/−2・7 hunk）／`assets.gd` c22a45c3・`game_main.gd` 387ec15d・`hero128_atlas.png` 2d96e35f 未漂（`git status` 只 1 枚 M）。
- 我现读 diff 要点：`HURT_ANIM_SEC := 4.0/12.0`＋`_hurt_t`（:96–101）；递减走 `Game.FIXED_DT`（:814）；优先级块（:823–858）die ＞ swing／attack 在播 ＞ dash ＞ hurt ＞ walk/idle；`if moving and not prio_held:`＋`elif not prio_held and …` 让路腿（后一处同行替换）；置位只在 `take_damage()` 掉血成功支（:3173・与 `_knock` 同段）；`has_animation` 守卫；`SMOKE_ANIM_PROBE` 探针 9 条（:3548–3683）。
- **我自己重跑 S99H**（`bash _tools/spr99/run_s99h.sh`・15:23 起・`logs/s99h_rerun_mainwin.txt`）：**绿・硬红 0**——五趟 E1 全 `a67ff557`・problems=0・三族归零；段枚 11/11/12/11/12（r4stance＝11 照裁②）；r3probe `[SMOKE-ANIM-PLAY] done checked=9 declared=9 failed=0 hurt_n=1 dash_n=1 cut=10`（`fam=hurt n=1 anim=hurt_down`／`fam=dash n=1 anim=dash_down`）；r4stance STANCE leaks=0・checked=7 declared=7；r5f8 FACING8 21/21；尺性红趟数=0；音频 cycle 0.3333s/20f・sfx 22。
- 照记（非真红·已裁）：上一轮 r4stance E1 `9f929281`＝⑥甲 尺性红（prefix 全量逐字节等・多一层 floor=3）；§6b A/B 三趟（现面 1＋HEAD 面 2・同门同码）全绿 ⇒ 与票3 面无关 → 归 ⑥乙 根修（票4）。
- 照记（存量 stale 指针·非本轮造成）：§7.8 `assets.gd:568` 引 `player.gd:507`、§7.10 `game_main.gd` A-H1 组引 `player.gd:2825…` — 起程前即 stale → **候后**（改法＝引句优先，并小票，⛔ 本票动别的件）；行号换算表见简报 §1 备用。
- **判收：票3 PASS**。
- **冻结表五十五取**：五十四取 `61605b41` → **`439b9735`**（39/39 OK；恰漂 1 行 `scripts/player.gd` 80c90eeb→**8a93d525**；备份 `_tools/spr48_scene/pre_五十五取_SPR21-FROZEN_61605b41.md5`）。
- 下一手＝**票4**（`SPR99_主理人令_票4_腿件卫生小票_编程侧_v1.md`）→ 判收 → 五十六取（若有腿件面；冻结表 39 枚 .gd 不动）。
