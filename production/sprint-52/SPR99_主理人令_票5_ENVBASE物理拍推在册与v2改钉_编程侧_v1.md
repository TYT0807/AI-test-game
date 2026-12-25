# SPR99・主理人令・票5 ENVBASE 物理拍预算推在册（N=1500）＋v2 改钉（c91e3ea4）・编程侧 v1（主理人・12-25）

- 令源＝票4 判收 PASS＋§7-3／§7-8 裁（`SPR99_主理人核验_票4判收_腿件卫生与§7裁_v1.md`）。
- 现读基：v2 **c91e3ea4**；产品面不动（player 8a93d525／assets c22a45c3／game_main 387ec15d／atlas 2d96e35f）。⛔ 动 `scripts/*.gd`。
- 额度⑲：起窗次数上限＝0（全 headless）；返工额度＝2。

## A・WANT_V2 改钉（10 枚现役腿）

- 10 枚钉着旧 v2 面 `ffdc99fc` 的腿：`spr98/run_s98a／s98b／s98c`、`spr99/run_s99a／s99b／s99e／s99f／s99g／s99h／s99j` → 钉改 **c91e3ea4**（只改钉值那一处；s99j 有 3 处 ffdc99fc 逐处看，只改面钉、⛔ 动它自证文本里引的旧面）。
- 改后：headless 那几枚抽 1–2 枚真跑复核起程钉过；真窗腿（s98c／s99b／s99f）只改钉 ⛔ 重跑（不烧窗）。

## B・`SMOKE_TICK_BUDGET=1500` 进现役 ENVBASE 腿族（5 枚）

- 现役 `^ENVBASE=` 行 5 枚：`spr98/run_s98a`、`spr99/run_s99a／s99e／s99g／s99h` → ENVBASE 串尾追加 `SMOKE_TICK_BUDGET=1500`（⛔ 动 89 枚历史腿的 ENVBASE）。
- **先验门后变体**（在试验/改后腿上各一趟，全 headless）：ENVBASE 裸／`+SMOKE_FACING8=1`／`+SMOKE_STANCE=1`／`+SMOKE_ANIM_PROBE=1` 在 N=1500 下：done 段齐（裸＝11；门后＝12）・E1 `a67ff557`・门后探针过（FACING8 21/21／STANCE leaks=0・checked=7 declared=7／ANIM-PLAY 9/9）。
  - 若某变体在 N=1500 下吃不满（段缺／探针未跑完）→ 该腿另取 N（自报值＋证据；主窗裁），⛔ 硬塞 1500。
- ⛔ 改 `FPBASE`／`lg_e1_chk` 口径／r1-r2 段枚预期（仍 11）；⛔ 动 RULER=9000 语义（甲闸只管自己那拍 quit）。

## 验与交

- 改后抽跑：`run_s99h.sh`（或 `run_s99g.sh`）至少一枚全绿（E1 `a67ff557`・problems=0・done 段齐・`[SMOKE-BUDGET]` 收据在盘・同码双跑同指纹）；每趟墙钟应 ∼50s 档（game_time≡50.000）。
- 交：改后各腿新面号＋ENVBASE 行原文（改前/改后）＋抽跑 driver 行＋简报（票5）；⛔ commit／push／刷冻。
