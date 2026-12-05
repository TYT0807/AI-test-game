# SPR44 主理人核验 · 痕阶手段族不随换武器（读码发现，附修复口径）

**结论**：`_weapon_family()` 读的是 **0 号槽**，不是手上的武器。玩家捡到第二把武器并切过去之后，痕阶仍按起始武器「朱砂笔」（俗）结算——打乙阶（Boss）**恒 0 伤害，而且没有任何反馈**。这打破了设计实稿写死的安全阀。

本件是读码核验的副产品：我在补玩法说明、逐条核对战斗系统时读出来的。所有行号与引文 2026-12-05 现场 `grep -n` 坐实。

---

## 一、证据链

### 1-1 槽与切换

| 位置 | 事实 |
|---|---|
| `scripts/player.gd:34` | `var weapon_slots: Array = ["zhushan", ""]` |
| `scripts/player.gd:35` | `var slot := 0` |
| `scripts/player.gd:285-286` | `func cur_weapon() -> String:` ／ `return weapon_slots[slot]` |
| `scripts/player.gd:341-348` | `swap_weapon()` 只做 `slot = 1 - slot`，**不重排数组** |
| `scripts/player.gd:314-322` | `give_weapon()` 第一把捡到的武器进 1 号槽，并 `slot = 1` |

全仓没有任何一处重排 `weapon_slots`（交换／反转 grep = 0 命中）。

### 1-2 族从哪来

```
scripts/game_main.gd:5607  func _weapon_family() -> String:
scripts/game_main.gd:5610      return TraceRank.family_of(String(player.weapon_slots[0]))   ← 写死 0 号槽
scripts/game_main.gd:5613  func trace_gate(target: Node, amount: float) -> Dictionary:
```

三个 `take_damage` 都走这道闸，`ok=false` 直接 return：

- `scripts/slug.gd:1053-1056`（注释原文：「不过 gate 视同『不产生命中事件』——无掉血／无数字／无受击闪／无音效」）
- `scripts/boss.gd:838`
- `scripts/faceless.gd:117`

### 1-3 判定表

`scripts/trace_rank.gd:16`　`const FAMILY := {"zhushan": "俗", "wd_cinnifuse": "俗"}`（其余默认「器」）
`scripts/trace_rank.gd:42-47`　俗 × 丙 → 封顶 1；俗 × 乙 → `_void("dissipate")`（**恒 0**）；俗 × 甲 → 恒 0
`scripts/trace_rank.gd` 器一支：除甲阶封顶 1 外**全额**

### 1-4 推演（默认开局）

1. 开局 `["zhushan", ""]`，`slot = 0`，族＝俗 —— 正确。
2. 捡到任意第二把武器 → 进 1 号槽、`slot = 1` → **手上是器**。
3. `_weapon_family()` 仍返回「俗」→ 打 Boss（乙）**恒 0**，静默无反馈。
4. 按 Q 只翻 `slot`，改不了族。

### 1-5 探针为什么盖不住

- `scripts/game_main.gd:1279` 是唯一一条族断言：`_weapon_family() == "俗"`，注释自己写着「**朱砂笔未换**」。
- 探针装配一律把槽归一：`game_main.gd:6813-6814` 置 0 号槽并清空 1 号槽。
- 编程侧自己写过（`_tools/spr42_offface_docs/SPR42_编程侧回执_s512_T7c_V01行为腿.md:149`）：器族行为腿「需换装成器族，会动玩家状态面（`player.gd:34 weapon_slots`），**未动**」。

---

## 二、这打破了哪条硬规

设计实稿 `_tools/spr42_offface_docs/SPR42_设计实稿_M1讳_M2痕阶_M4法物.md:47`（§1.2.1）原文：

> **安全阀（硬性，进 V-05）**：**「器」在任何阶都不得为 0**（甲阶封顶 1.0，不是 0）。⇒ 恒有不变式：**玩家手上永远存在一条 >0 的出伤路径**，⛔ 死局。

现在这条不变式不成立：手上明明是器，结算按俗。同一节还写着「若某武器被归俗后导致『开局唯一武器对某 Boss 恒 0 且该层无任何器可拾』，那算**设计缺陷**，回来报我」——本件正是这一类。

---

## 三、修复口径（给编程侧）

1. `_weapon_family()` 改取**手上的武器**：`TraceRank.family_of(player.cur_weapon())`。
2. 不要动 `trace_rank.gd` 的判定律与四张表，不要动任何武器数值。
3. **必须新增探针腿**（缺了等于没修）：
   - 前置：0 号槽 `zhushan`、1 号槽任一器族武器，`slot = 1`
   - 断言 A：`_weapon_family() == "器"`
   - 断言 B：同一次 `take_damage` 打在乙阶目标上，`gated.ok == true` 且 `amount` 为原值（不是 0、不是 1）
   - 断言 C：`swap_weapon()` 后回到「俗」；再 swap 一次回到「器」
4. 回归：现有 `_tr_*` 全绿；`game_main.gd:1279` 那条前置要么改成不依赖「未换」态，要么补一条「已换」态的孪生断言。
5. 不要顺手改 `RULE_SENTENCE`（见下节）。

---

## 四、待裁（我不自己拍）

`scripts/trace_rank.gd:20` 的 `RULE_SENTENCE`（讲清四族规则的整句）在全仓只被三处**探针断言**引用，没有任何展示位：

- 早期实稿 §1.2.1 说「整个痕阶系统**不需要任何教学文案**……玩家自己撞见」
- 后期核验件 `SPR42_主理人核验_s512_T6.5T7到站.md:117` 却写「可感知性走**既有** `RULE_SENTENCE` 展示位承接」——那个展示位不存在

两条口径互斥。要不要给玩家看这句话，等作者一句话。

---

## 五、复现命令

```
cd /d/Create/Game/test-1
grep -n "weapon_slots\[0\]" scripts/game_main.gd        # → 5610
sed -n '5607,5614p' scripts/game_main.gd
sed -n '314,348p' scripts/player.gd
sed -n '38,56p' scripts/trace_rank.gd
```

---

## 六、影响面（给作者的一句话）

修完之后，普通武器打 Boss 会从「一点不掉血」变成「正常掉血」。这是设计表里本来就写的（器 × 乙 = 全额），当前行为与设计表相反；但它确实会改变手感，所以把这条单独点出来。
