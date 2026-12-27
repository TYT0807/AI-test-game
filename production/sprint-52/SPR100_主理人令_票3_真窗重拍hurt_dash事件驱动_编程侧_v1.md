# SPR100・主理人令・票3 真窗重拍 hurt／dash 画面证（事件驱动）・编程侧 v1（主理人・12-27）

- 令源＝票2 判收 PASS＋§六-6（`SPR100_主理人核验_票2判收_受击冲刺抢占与冻结五十六取_v1.md`）。
- 现读基：`player.gd` e8c9fb01／`game_main.gd` 387ec15d／冻结表五十六取 `dcafaf6b`。
- 现状：票2 已证 headless `campaign_real` 里 hurt 真播 20 枚（20/20 `swing=true`）・dash 13 枚；**真窗画面证仍缺**（票1 令面② 未达）。
- 做（真窗・**≤2 趟・每趟 ≤60s**・作者授权屏上可见・⛔ 置顶・单实例 guard・沙箱 APPDATA・跑完即退）：
  - env＝票2 `r6real` 同族（`campaign_real`＋`SMOKE_DEATH=1` 那组；用同 env 能产出 `fam=hurt` 行的趟）。
  - **事件驱动抓帧**（§四丙 (b) 定案）：加一枚 SMOKE 门控抓帧开关，例如 `SMOKE_SHOT_ON_ANIM=hurt,dash`——当 `[SMOKE-ANIM-PLAY]` 打出 fam∈{…} 的那一拍（或其后 1–2 拍）用既有 `SMOKE_SHOTS` 同款 save_png 机制落一张定格（落仓库内 `.gdignore` 目录）；⛔ 非 SMOKE 生效；⛔ 改玩法／数值／rng。
    - 或不用新开关：按真窗收据的 t→idle 帧换算铺 `SMOKE_SHOTS` 帧清单——但须先证换算对得上（落点落在 `[SMOKE-ANIM-PLAY]` 那几拍的窗内）。
  - 验收：≥1 帧主角呈 hurt 姿势（`anim=hurt_*` 且 `swing=true` 那一拍）＋≥1 帧 dash；报帧号／t／anim 名／面号；主窗 Read 目视判。
  - 真窗趟的 `[SMOKE-ANIM-PLAY] … swing=` 行照印（`_anim_play_probe` 门控＝`SMOKE != ""`，真窗 SMOKE=1 下已印）。
- ⛔ commit／push／刷冻。额度⑲：起窗次数上限＝2（每趟 ≤60s）；返工额度＝2。交：新面号＋帧清单＋driver 行＋简报（票3）→ 主窗判收。
