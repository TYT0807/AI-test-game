# SPR48・《素材来源台账》v4（153 枚现读・只用四类互不相关的硬事实）

- 出单＝主理人窗・核实日＝2026-12-15・上位正典＝《美术合规与原创规格・增补》`174576bf` §二（本件补的就是它欠的那本台账）。
- 🔴 **复现**＝`python _tools/spr48_scene/hm_source_ledger.py`・本件由脚本整体覆写（⛔ 手改表格・要改口径改脚本）・脚本面 **`a87366ad`**。
- 扫描面＝`resources/texture`（顶层 **11**／`monsters/` **59**／`generated/` **83**＝共 153 枚）。
- git＝ok（add-commit 7 枚・作者 TYT0807・最早＝root `706a8c3`／2026-11-07）・现读 **已入库 123 枚・脏面（未入库或已改动未提交）49 枚**。
- 🪦 **前三版全部作废**＝v1 `84d320af`（"任何文本提过文件名"当证据＝A=153/153 恒真门）・v2 `54316a46`（"脚本提过名字"当产图证据＝同源自证）・v3 `cf805d38`（把 `r2_*` 备份与 `de_gate_selftest` 假件的逐字节撞车也算血缘）。**我账第 17 犯**（把"提过名字"当"证明过关系"）到此收口：v4 只认**进仓台账／交件目录全等／git 事件／代码自述**。

## 〇・结论在前（五句・全为现读）

1. 🔴 **153 枚零 PNG 元数据**（无 `tEXt`／`iTXt`／`zTXt`・无 license 文件・无 readme・无 URL）・授权链只剩**代码注释里的一句自述**。
2. 📢 现读 `scripts/*.gd` 含来源字样的素材注释共 **2 条**：**`scripts/assets.gd`** ▸「var monsters := {}  # CC0 怪物贴图（monsters/，源自 Tiny Creatures）」／**`scripts/data.gd`** ▸「# ---------- 公共素材怪物（Tiny Creatures，CC0） ----------」。⇒ 按自述・`monsters/` 全 59 枚＝**第三方 CC0 包「Tiny Creatures」**・包名之外零信息（无 URL／版本／取得日期／作者名）。
3. ⚔ **自述已与盘面对不上**：现读 **48 枚有进仓台账点名**（`intake_wave1.py`／`land_wave2.py`／`land_zomb.py` 一类・含声明 md5 与前像 md5）・其中 **7 枚动作＝覆盖**＝原 CC0 件已被本仓自产件替换・⛔ 那句注释对这部分已失真。
4. 🔴 **台账声明 md5 与盘面不符＝0 枚**（每一条我手工复算过・⛔ 没复算的不写）・进仓脚本点名但**没记 md5**＝**2 枚**・与交件目录逐字节全等而无台账行＝**0 枚**・与另一枚在册件同面（派生件）＝**0 枚**。前像反向核对（台账声明前像 ⇄ git HEAD 实面）＝✓ **26**／✗ **0**。
5. **103 枚（67%）在仓内拿不出任何作画证据**（仅自述／仅装载／无指认）＝`UNVERIFIED`・按作者 12-15「手工原创像素」裁定・这一族只配当旧代对照、⛔ 进新管线。本件⛔ 删文件⛔ 碰 `resources/`⛔ 动 39 面冻结。

## 一・分级判据（写死在脚本・可证伪）

| 级 | 采纳条件 | 它**只**证明 | 算原创证据吗 |
|---|---|---|---|
| **L0** | `intake*`／`land*`／`swap*`／`wire*` 脚本里有一行同时含**该 PNG 名**与一个 **8 位 hex 声明**・且声明＝现读 md5 | 谁搬的・从哪个源件・动作（覆盖／全新增）・进仓前像 | ✅ 强（且能指出被覆盖的原件） |
| **L0-** | 有声明行但**无一一条**＝现读 md5 | **台账与盘面漂移**＝红项（要么交件后被改、要么台账写错） | ⛔ 立刻复核 |
| **L1** | 与 `_tools/**` 下**交件目录**（`out_*`／`spr4x_art`／`_artgen`／`spr45_relay`）某枚**逐字节全等**・且无 L0 行 | 本仓确有同内容交付件・但进仓事件没留台账 | ⚠ 半强（须补台账） |
| **L1b** | 被进仓脚本（`intake*`／`land*`／`swap*`／`wire*`／`paste*`）点名为目标・但该行**没有 md5 声明** | 进仓事件发生过・值没记 | ⚠ 半强（补声明才算闭合） |
| **L1c** | 与 `resources/texture` 内**另一枚**逐字节全等 | 它是**派生件**（同一张图的两个副本）・不是独立素材 | ⛔ 来源随原件・不重复计数 |
| **L2** | 仅落在被代码自述为第三方包的目录内 | 一句注释的宣称 | ⛔ 不算 |
| **L3** | 仅被 `.gd`／`.tscn`／`.tres`／`.cfg` 以完整文件名引用 | 游戏用了它 | ⛔ 不算 |
| **L4** | 以上皆无 | 什么都不证明 | ⛔ `UNVERIFIED` |

- 🔴 **明确排除**（v3 的教训）・一律不算证据：`r2_*` 隔离副本、`de_gate_selftest`／`shots`／`backup`／`_pre`／`snapshot` 目录、`.json` census（`lineage_v2.json` 等 5 份各含 106–113 枚文件名）・一切 `.md`（含我自己的票）・`production/**`。
- ⚠ **L4 不等于"没在用"**：装载多用动态拼名（形如 `res://…/generated/%%s.png`）・本表"装载面"只数**完整文件名字面**命中・故 L4 行会标"目录级装载 N"。它证明的是**来源不明**、不是"孤儿文件"。
- ⚠ L0／L1 亦**不自动**＝原创：若源件本身是描摹／解包件，台账只钉住"我们搬过一次"。⇒ L0／L1 仍须目视抽验（每目录首末各一枚＋最长边最大一枚）。

## 二・逐枚台账（153 行）

| 路径 | md5-8 | IHDR | git 状态 | 首入库（commit／日期／subject） | 级别 | 证据（现读） | 装载面 |
|---|---|---|---|---|---|---|---|
| `resources/texture/bell_ghost_B.png` | e6ced766 | 12x30 | 入库无改动 | 2ec5a8e／2026-12-13／S45-S47 生产落地：hero128 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/generated/boss_prism_core.png` | fccb1e55 | 24x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/boss_prism_death_shard.png` | 8fa6523a | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/boss_prism_shard.png` | b7d94b5e | 12x12 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/cellar_bg.png` | e02568f0 | 320x180 | 入库无改动 | bf2010b／2026-11-07／Sprint 13 阶段一：A 抉择圣所 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/generated/chest_closed.png` | 32997077 | 20x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/chest_open.png` | 0d31a7bf | 20x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/door_closed.png` | 2488f051 | 32x28 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/door_open.png` | 47db7ccd | 32x28 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_armor.png` | ee30aa7f | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_boom.png` | ad0025d9 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_death.png` | 86d30bea | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_mender.png` | 987a87d5 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_ranged.png` | 647d7176 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_shield.png` | 8f1ca34d | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_affix_swift.png` | fe4b0a63 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_chain.png` | fcac2433 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_codex.png` | 8eb33820 | 16x16 | 入库无改动 | 7ea947b／2026-11-07／Sprint 13 阶段二：C 地窖图鉴 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_crit.png` | 39b572ea | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_dice.png` | 8523b6fe | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_guard.png` | cc412fd4 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_mod_barren.png` | 73fa7f6f | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_mod_glass.png` | 01abd335 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_mod_overload.png` | 2ac33c06 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_mod_rage.png` | 1685e65e | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_mod_silent.png` | 1cc356fa | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_mod_swarm.png` | 5c78f2ab | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_pierce.png` | 0ec66d04 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_resonance.png` | 289bdebe | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_suffix.png` | 82904f8c | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/icon_venom.png` | 25f272c0 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/merchant_0.png` | 28e394b2 | 32x40 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/merchant_1.png` | 0c03f64b | 32x40 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/merchant_2.png` | 2d20de90 | 32x40 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/pedestal.png` | ad157e0e | 16x22 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/prop_barrel.png` | 75cd2770 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/prop_barrel_hit.png` | d49af37f | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/prop_pillar.png` | 91525c78 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/prop_spike.png` | c5aa0c49 | 32x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/prop_totem.png` | 23e185ea | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/prop_vine.png` | f309af65 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/generated/relic_bigbullet.png` | e402ccaf | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_bounce.png` | 47b2730c | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_drone.png` | cb70b987 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_eye.png` | c5501826 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_fang.png` | a4cb6074 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_frost.png` | 71e15258 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_heart.png` | b39cb745 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_mag.png` | 01f00817 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_radar.png` | ea8dd35f | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/relic_thorn.png` | 18607aef | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/secret_wall.png` | ef796222 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/stairs.png` | 0381d731 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_arc.png` | b3329bdc | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_beat.png` | e236757a | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_dial.png` | 11c060d5 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_fang.png` | e4e84ac0 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_hammer.png` | 0b4712e4 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_key.png` | 063a8536 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_latch.png` | d24719ba | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_ledger.png` | d4a0b521 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_quiet.png` | 5f9d932a | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_rake.png` | 96f80f23 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_ring.png` | be7ce843 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_seam.png` | 666768a8 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_silt.png` | 8b9bba8b | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_slack.png` | e1d94513 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_bw_tide.png` | 7b78156c | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_fushe.png` | 56768808 | 32x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_guanglei.png` | 285b6017 | 32x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_launcher.png` | 98d26a49 | 32x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_liechi.png` | aa534dc9 | 32x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_ml_cleaver.png` | d7aaf2f9 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_ml_needle.png` | 82205762 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_railgun.png` | e6785606 | 32x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_rifle.png` | 874a419f | 32x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_sh_bulwark.png` | df8f9983 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_shotgun.png` | 9e22cd0b | 32x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_sp_thorn.png` | cdb7a9e6 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_swarm.png` | afbba697 | 16x16 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_th_kunai.png` | db8061ad | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_wd_whisper.png` | 04fecb04 | 16x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/wpn_zhushan.png` | 00c5513a | 32x16 | 入库无改动 | 5d8feb1／2026-11-22／S33—S41 工作树快照：累积面一次性 | **L4 无指认＝UNVERIFIED** | ⚠ 目录级装载 3（多为动态拼名・在用但来源未记） | 0 |
| `resources/texture/generated/虫群2.png` | 70e07de2 | 96x192 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 2 | 2 |
| `resources/texture/ground_shadow.png` | 025672bf | 20x8 | 未入库 | 未入库 | **L1b 进仓脚本点名・无 md5 声明（事件在・值未记）** | `_tools/s48_wave2/land_wave2.py` ▸「GS = PROJ + "resources/texture/ground_shadow.png"」 | 1 |
| `resources/texture/hero128_atlas.png` | ce6f7409 | 512x768 | 入库无改动 | 2ec5a8e／2026-12-13／S45-S47 生产落地：hero128 | **L1b 进仓脚本点名・无 md5 声明（事件在・值未记）** | `_tools/s47_r5/paste_atlas_r5.py` ▸「ATLAS = os.path.join(ROOT, "resources", "texture", "hero12」 | 1 |
| `resources/texture/icon.png` | 5786de5f | 512x512 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/jie_shou_overlay.png` | 6c9b98ca | 32x32 | 入库无改动 | 61c0763／2026-12-04／S42/S43 现状落盘：美术线作废停摆 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/monsters/beholder.png` | a9edd623 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/demon.png` | 6d05cd75 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/dragon.png` | e40151de | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/faerie.png` | 8f4d025f | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/flameskull.png` | e13b080d | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2fs/flameskull_prop_c.png`／动作 覆盖／前像 `c0dd992c`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/flameskull_die.png` | 820ba815 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2fs5/flameskull_die.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/flameskull_idle.png` | 13168020 | 32x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2fs5/flameskull_idle.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/flameskull_walk.png` | b90f08b3 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2fs5/flameskull_walk.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/goblin.png` | c92d955d | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `goblin_s3_a.png`／动作 —／前像 `7416c4aa`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/goblin_die.png` | 783a9b71 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `goblin_die.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/goblin_idle.png` | 43debb45 | 32x32 | 已改动未提交 | 2ec5a8e／2026-12-13／S45-S47 生产落地：hero128 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `goblin_idle.png`／动作 —／前像 `fdd5a83f`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/goblin_walk.png` | de6c899b | 128x32 | 已改动未提交 | 2ec5a8e／2026-12-13／S45-S47 生产落地：hero128 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `goblin_walk.png`／动作 —／前像 `5f3b1e2f`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/imp.png` | 128ddf72 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `imp_s3_b.png`／动作 —／前像 `fe15496a`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/imp_die.png` | ce770d96 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `imp_die.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/imp_idle.png` | d14723c8 | 32x32 | 已改动未提交 | 2ec5a8e／2026-12-13／S45-S47 生产落地：hero128 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `imp_idle.png`／动作 —／前像 `781fbcb6`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/imp_walk.png` | 5844d16c | 128x32 | 已改动未提交 | 2ec5a8e／2026-12-13／S45-S47 生产落地：hero128 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `imp_walk.png`／动作 —／前像 `5215ab00`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/knight.png` | b8f833a8 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/knight_idle.png` | 294554b8 | 32x32 | 入库无改动 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/knight_walk.png` | 12281538 | 128x32 | 入库无改动 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/minotaur.png` | 31826a0a | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/mush.png` | 905648f2 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2mush/mush_prop_b.png`／动作 覆盖／前像 `d37c22a2`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/mush_die.png` | 922e3e3d | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2mush5/mush_die.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/mush_idle.png` | f965c81a | 32x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2mush5/mush_idle.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/mush_walk.png` | c26f450f | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2mush5/mush_walk.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/ogre.png` | 886a74ef | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/orc.png` | 90a25083 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `orc_s3_a.png`／动作 —／前像 `5824031e`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/orc_die.png` | 9956a0fa | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `orc_die.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/orc_idle.png` | 7d5f672b | 32x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `orc_idle.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/orc_walk.png` | 2421fe70 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `orc_walk.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/plant.png` | b1f4cbef | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `plant_s3_a.png`／动作 —／前像 `09a1a9e9`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/plant_die.png` | 541e011c | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `plant_die.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/plant_idle.png` | d2768b8b | 32x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `plant_idle.png`／动作 —／前像 `41210ab6`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/plant_walk.png` | 369d6127 | 128x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `plant_walk.png`／动作 —／前像 `d53884ab`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/shadow.png` | b6cb9dcb | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2shadow/shadow_prop_b.png`／动作 覆盖／前像 `025672bf`／前像核对 ✓（git HEAD 全等） | 1 |
| `resources/texture/monsters/shadow_die.png` | ad569af4 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2shadow5/shadow_die.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/shadow_idle.png` | e73d5d6c | 32x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2shadow5/shadow_idle.png`／动作 覆盖／前像 `e4b44b8d`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/shadow_walk.png` | c1fc73fb | 128x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2shadow5/shadow_walk.png`／动作 覆盖／前像 `ada2d5cd`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/skeleton.png` | 1cbd5385 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `skeleton_s3_a.png`／动作 —／前像 `0c4f5602`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/skeleton_die.png` | b88e94f3 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `skeleton_die.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/skeleton_idle.png` | 6631a8c7 | 32x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `skeleton_idle.png`／动作 —／前像 `3b8a2a6b`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/skeleton_king.png` | 42586584 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/skeleton_walk.png` | 11e2fee8 | 128x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `skeleton_walk.png`／动作 —／前像 `967d13b8`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/slime.png` | 5e1efd10 | 32x32 | 入库无改动 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L2 仅代码自述（第三方包・仓内无原件）** | 自述见 §二·补 | 0 |
| `resources/texture/monsters/vampire.png` | 643116d3 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2vamp/vampire_prop_c.png`／动作 覆盖／前像 `19756e0d`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/vampire_die.png` | 56fc794f | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2vamp5/vamp_die.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/vampire_idle.png` | 643116d3 | 32x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2vamp5/vamp_idle.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/vampire_walk.png` | c108068c | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2vamp5/vamp_walk.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/wolf.png` | ff0b8bb8 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2/wolf_prop_b.png`／动作 覆盖／前像 `fcdc7d31`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/wolf_die.png` | a639b4d3 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2m5/wolf_die.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/wolf_idle.png` | 5e0d902e | 32x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2m5/wolf_idle.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/wolf_walk.png` | a53c8a52 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_wave2.py` ▸ 源 `out_w2m5/wolf_walk.png`／动作 全新增／前像 `—` | 0 |
| `resources/texture/monsters/wraith.png` | decfe971 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `wraith_s3_a.png`／动作 —／前像 `b814d89e`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/wraith_die.png` | 07e4d939 | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `wraith_die.png`／动作 NEW／前像 `—` | 0 |
| `resources/texture/monsters/wraith_idle.png` | 9dc8e33b | 32x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `wraith_idle.png`／动作 —／前像 `c790076e`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/wraith_walk.png` | ccbd0f08 | 128x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave1/intake_wave1.py` ▸ 源 `wraith_walk.png`／动作 —／前像 `5737d4b6`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/zombie.png` | 75e08ab5 | 32x32 | 已改动未提交 | 706a8c3／2026-11-07／Sprint 10-11 冻结基线（30 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_zomb.py` ▸ 源 `out_w2zomb/zombie_prop_b.png`／动作 —／前像 `6f23bdf6`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/zombie_die.png` | b5f49bad | 128x32 | 未入库 | 未入库 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_zomb.py` ▸ 源 `out_w2zomb5/zombie_die.png`／动作 —／前像 `—` | 0 |
| `resources/texture/monsters/zombie_idle.png` | 5dc4b3cd | 32x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_zomb.py` ▸ 源 `out_w2zomb5/zombie_idle.png`／动作 —／前像 `ac2dfd60`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/monsters/zombie_walk.png` | 5d00b497 | 128x32 | 已改动未提交 | 77da3ec／2026-12-14／小怪走动时拖着静止图滑行：六家补 4 帧 | **L0 进仓台账点名＋声明 md5 现读全等** | `_tools/s48_wave2/land_zomb.py` ▸ 源 `out_w2zomb5/zombie_walk.png`／动作 —／前像 `fa2bb08a`／前像核对 ✓（git HEAD 全等） | 0 |
| `resources/texture/wraithswarm.png` | 9910b7c6 | 96x192 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/动态瓦片.png` | 14ca9c33 | 64x96 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/浮游炮.png` | 3a0d293a | 384x32 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/爆炸特效.png` | 38eeba29 | 240x48 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/瓦片.png` | fabc85c1 | 64x64 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 1 | 1 |
| `resources/texture/道具ui.png` | 5b0c316e | 64x80 | 入库无改动 | 未入库 | **L3 仅装载引用** | 装载面 1 | 1 |

## 二·补・代码内自述来源（现读全文・逐字）

- `scripts/assets.gd` ▸「var monsters := {}  # CC0 怪物贴图（monsters/，源自 Tiny Creatures）」
- `scripts/data.gd` ▸「# ---------- 公共素材怪物（Tiny Creatures，CC0） ----------」

## 三・按前缀聚合（替换单位＝条带 8 格・不是单文件）

| 前缀 | 枚数 | L0 | L0- | L1 | L1b | L1c | L2 | L3 | L4 |
|---|---|---|---|---|---|---|---|---|---|
| `wpn` | 30 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 30 |
| `icon` | 23 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 22 |
| `relic` | 10 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 10 |
| `prop` | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 5 |
| `skeleton` | 5 | 4 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `flameskull` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `goblin` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `imp` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `mush` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `orc` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `plant` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `shadow` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `vampire` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `wolf` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `wraith` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `zombie` | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `boss` | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| `knight` | 3 | 0 | 0 | 0 | 0 | 0 | 3 | 0 | 0 |
| `merchant` | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 3 |
| `chest` | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| `door` | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 2 |
| `beholder` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `bell` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `cellar` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `demon` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `dragon` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `faerie` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `ground` | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| `hero` | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| `jie` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `minotaur` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `ogre` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `pedestal` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| `secret` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| `slime` | 1 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| `stairs` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| `wraithswarm` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `动态瓦片` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `浮游炮` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `爆炸特效` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `瓦片` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `虫群` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |
| `道具ui` | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 |

- 📐 IHDR 现读分布（宽x高・前 12 档）＝`16x16`×56・`32x32`×41・`128x32`×25・`32x16`×9・`32x40`×3・`20x16`×2・`32x28`×2・`96x192`×2・`12x30`×1・`24x32`×1・`12x12`×1・`320x180`×1・⛔ 拿"32 格"当"我们的"（32 只是已降级旧代口径・尺寸不证明来源）。

## 四・"覆盖"清单（自述为 CC0・现读已是本仓件・节选 12）

- `resources/texture/monsters/flameskull.png`（台账动作＝覆盖／前像另在 git）
- `resources/texture/monsters/mush.png`（台账动作＝覆盖／前像另在 git）
- `resources/texture/monsters/shadow.png`（台账动作＝覆盖／前像另在 git）
- `resources/texture/monsters/shadow_idle.png`（台账动作＝覆盖／前像另在 git）
- `resources/texture/monsters/shadow_walk.png`（台账动作＝覆盖／前像另在 git）
- `resources/texture/monsters/vampire.png`（台账动作＝覆盖／前像另在 git）
- `resources/texture/monsters/wolf.png`（台账动作＝覆盖／前像另在 git）

⇒ 事实＝**`monsters/` 目录已部分是自产件、部分是 CC0 包件・而 `assets.gd` 一句概而论之**＝正典与盘面漂移（与口径㉑"⛔ 拿母题名当色板授权"同族・一句声明覆盖不了逐枚事实）。🔴 该改注释、还是该回滚文件＝**方向级**・我另出裁问（走判断栏）、⛔ 由编程侧顺手改注释了事。

## 五・处置（我的裁定・⛔ 不等裁）

1. **L0 48 枚**＝承认本仓血缘・逐枚补"作画会话＋交件票号"两栏才算闭合。
2. **L0- 0 枚**＝若 >0 我立即手算复核（先疑我刀・再定盘面的罪）・确证即红给编程侧。
2·补. 🧪 **前像反向核对**（我加的一刀・独立于美术窗自报）＝把台账声明的"进仓前像 md5"与 **git HEAD 里那枚的实际 md5** 逐枚对齐：现读 **✓ 26 枚／✗ 0 枚**。✗ 者＝台账写的前像根本不是仓里上一版（要么记错、要么中间还有一次没记的改动）。
3. **L1 0 枚**＝补进仓台账行（谁搬的没记＝事件缺失）・⛔ 在补记前不得写"程序化原创"。**L1b 2 枚**＝同理只差一条 md5 声明・**L1c 0 枚**＝派生件・来源结论随原件・⛔ 在别处当"另一份素材"重复计入。
4. **L2 11 枚**＝按第三方 CC0 处理：CC0 可用・**但包名／版本／取得日期未记＝不可复核**・我不替作者认定它来自哪个包。
5. **L3＋L4 92 枚**＝`UNVERIFIED`・进《待替换清单》・按 §三 前缀分组。
6. 🔴 任何窗把本件引为"来源已清"＝**误用**・本件证明的是"哪些还没清"。
7. 下一步（不阻塞试点）＝《敌名表》20 家原创命名 → 八帧实稿 `2c88ce39` 补记 64 格 → 候试点两件过盲测。

<!-- 生成器=hm_source_ledger.py v4 a87366ad・共 153 枚・L0=48 L0-=0 L1=0 L2=11 L3=12 L4=80・脏面=49・元数据块=0 -->
