# SPR42 · 主理人核验 · W8 接线回滚

核验时间：2026-12-02 23:1x ｜ 单：`SPR42_实施单_编程侧_W8回滚.md`
⚠ 本文**不看编程侧自报数**，全部条目由我现场重跑、现场重算、现场目测。日志前缀 `s42_rollback_host_*`（我自己的两件）。

---

## 0. 结论

**回滚成立，可继续用现网。** 六门全过，E1 指纹与回滚前**逐字相同**，截图里那张脸是 G-OLD。
附带抓出一条**卫生问题**（冻结表已陈旧到⛔ 再当证据用），见 §4。

---

## 1. 两处改动（现场 `grep` 坐实，⛔ 引用我上稿的行号）

```
scripts/player.gd:230  sprite.sprite_frames = Assets.w_frames()
scripts/player.gd:496  var next_frames := Assets.w_frames(life_borrow_stage)
```
`grep -n "w8_frames" scripts/player.gd` → **零命中** ⇒ 生产路径上 W8 已彻底断开。

🔴 **死码保留要求（我单里的硬前置）满足**：`scripts/assets.gd` md5 逐字未变
（`282d18ee172f7f57254e85f490088fe7`），故 `:16 const T_W8`、`:276 func w8_frames`、`W8_ROW_* / W8_PAGE_*` 全在册——
重做件的 4 列 × 20 行接线依据还在。⚠ 我上一轮 journal 里抄的是旧 md5，已现场纠正（见 JOURNAL 23:0x 段）。

## 2. 六门实测（我的两件独立运行）

| 门 | 我的实测 | 判 |
|---|---|---|
| validate | `problems=0`（两件各 1 次，均 0） | ✅ |
| 探针 | `[SMOKE-CAL-THEME] done checked=117 declared=117` ｜ `CAL-THEME-S31 12/12` ｜ `OATH-GRANT 43/43` ｜ `PURIFY-COST 28/28` ｜ `START-BUFFER 15/15 cfg_restored_bytes=263` ｜ `S32-SHRINE 19/19` | ✅ 六支全 `checked=declared` 且 >0 |
| `[ERR]` | `0` / `0` | ✅ |
| `ok=false` | `0` / `0` | ✅ |
| E1 指纹 | 与**回滚前**（`s42_t1_verify_host.log`）及编程侧两件（`g1`、`assert1/2`）**逐字相同**：`floor=1 rooms=(-1, 0),(-1, 1),(0, -1),(0, 0),(0, 1),(0, 2),(0, 3),(1, 1),(2, 1) kinds=secret,treasure,shop,start,combat,elite,super_secret,elite,boss` | ✅ 零漂移 |
| churn | 断言行 `diff` **空**（T1 前 vs 回滚后） | ✅ |

两件命令与环境：`SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1`（第一件）
`+ SMOKE_CAL_THEME/ OATH_GRANT/ PURIFY_COST/ START_BUFFER/ S32_SHRINE=1`（第二件，为拿探针数）
`--headless … res://scene/game.tscn --quit-after 3200`。
日志：`D:/Create/Game/_tools/sp_logs/s42_rollback_host_verify1.log`（121 行）／`s42_rollback_host_verify2_probes.log`（588 行）。

⚠ **一条如实报的口径缺陷（是我的，⛔ 编程侧的）**：我第一件跑完时按 `grep -o "done checked=…"` 找探针数，**零命中**，
误以为探针没跑。真实原因是探针数只在挂了对应 `SMOKE_*` 开关时才打印——
⇒ **单里必须写清「要探针数就得开探针旗」**，否则我下次还会误判成「缺证据」。已在此文档把命令拆成两件固化。

## 3. 视觉证据（我目测，⛔ 只转述）

`D:/Create/Game/_tools/s42_rollback_center_x6.png`（22:55，×6 中心裁）与 `s42_rollback_frame_0..8.png`（22:50，1280×720）：
画面里是**折角兜帽 + 胸前一格青焰 + 左侧白色笔杆**的旧页那张脸（= `shardbearer` 系），
⛔ 被打回的「暗圆顶盔 + 蛋形躯干 + 琥珀灯」。与我本地重算的 `_tools/spr42_remake/_p_REF0.png`（同一格的色板映射件）对得上。
⇒ 菜单未遮挡（`CanvasLayer layer=200` 那条前置在此自然满足：拍到的是地牢瓦片与人物，不是菜单）。

## 4. 🔴 卫生问题：冻结表已⛔ 再当「未动」的证据

现场 `md5sum -c production/sprint-21/SPR21-FROZEN.md5` → **20 OK / 15 FAILED**
（FAILED：`assets attack_tell boss data dungeon game_main game_state hud menu pickup player shop_stand slug toxic_cloud validate`）。
该表 mtime **2026-11-27 08:16**，此后 S22–S42 的落地从未刷过它。

后果与裁定：
- ⛔ 任何人（包括我）再说「其余 33 件逐字未动」都是**空话**——这张表今天证不了这句话。
- 本批**不刷**（刷表是收官动作，且只能我手工做）。
- 收官时要做的是：把 34 件的**现值**写成新基线，并**逐件标注它是哪一单改的**；⛔ 无来路的差异一律先查再录。
- 在此之前，「某件没动」的唯一有效证据 = **该单落地前后我自己现场算的两个 md5 相同**（本文 §1 就是这么做的）。

## 5. 回滚之后仍然挂着的事（⛔ 被本核验掩盖）

1. **W8 至今零张游戏内实拍**——被打回的那张脸只活在图集与死码里，这是它被驳回却从未被玩家看见的原因；重做件不需要为它补拍。
2. 重做件（新色板 + 概念图量化 ops 表）在 `SPR42_设计实稿_W8主角重启.md` §3.1/§4.1/§7.2，**等作者点底帧**。
3. 借命三档老化：回滚顺带恢复了三页旧贴图（`w_frames(stage)` 正典），40 行 `W8M-*` 批次继续挂起。
4. S42 背视弱反光 v3：**已随裁定 2 作废**（`RUST_DIM` 退场），⛔ 再拿它当在册口径。
