# SPR44 实施单 · 编程侧 · 切片外单：HUD 血条接错信号，永不更新

出单：主理人　　日期：2026-12-05　　批次：S44
性质：**现网既有 bug**，与本批任何裁定无关。主理人独立核验时发现。
优先级：**高于** `_split_cluster` 那张单——这是玩家每次受伤都会看到的错。

---

## 〇、bug 是什么

**主理人实测**：

```
player_hp_changed      emit 次数: 0
```

| 位置 | 原文 |
|---|---|
| `scripts/game_state.gd:4` | `signal player_hp_changed(hp: int, max_hp: int)` ——**声明** |
| `scripts/hud.gd:292-295` | `Game.player_hp_changed.connect(func(hp, max_hp): _hp_bar.max_value = max_hp; _hp_bar.value = hp; _hp_label.text = "生命 %d/%d" …)` ——**连接** |
| 全仓 `player_hp_changed.emit` | **0 次** |
| `scripts/player.gd:7` | `signal hp_changed(hp: int, max_hp: int)` ——主角**自己**的信号 |
| `scripts/player.gd:260` / `:2842` / `:2856` | `hp_changed.emit(hp, max_hp)` ——**正常在发** |

**⇒ HUD 连的是 `Game.player_hp_changed`，主角发的是 `player.hp_changed`。两个不同的信号，接错了。**

**后果**：`_hp_bar` 与 `_hp_label` 只在 `hud.gd:310-312` 被初始化一次（`生命 3/3` / `max_value = 3` / `value = 3`），此后**永不更新**。玩家受伤、回血、掉血上限，血条和数字都不动。

`rg -n "_hp_bar" scripts/hud.gd` 全部出现处：`18`（声明）/ `117-121`（构造）/ `293-294`（死回调）/ `311-312`（一次性初始化）。`hud._process` 轮询了 `_skill_bar` 与 `_mana_bar`，**没有轮询 `_hp_bar`**。

---

## 一、怎么修

两条路，**由主理人裁**：

### 方案甲（推荐）：把 HUD 接到正确的信号
`hud.gd:292` 改为连主角的 `hp_changed`。
⚠ 但 `_ready` 时主角可能还没生成，须确认连接时机；若顺序不保证，退回方案乙。

### 方案乙：`_hp_bar` 也走 `_process` 轮询
与 `_skill_bar`（`hud.gd:800-802`）、`_mana_bar`（`hud.gd:804-806`）**同一套路**。
✅ 优点：不依赖信号时序，与既有两种条一致。
⚠ 缺点：三个条三种写法会显得不齐——但现状已经是两种了。

**主理人倾向方案乙**，理由：本批刚给 `_mana_bar` 落了轮询，血条跟上是最低改动；且方案甲有连接时序风险，而血条坏了很久都没被发现，说明时序本身就不稳。

---

## 二、必须跑的门控

```bash
# 环境变量：SMOKE=1 必开；churn 对比时 SMOKE_SEED 必钉
```

**新增断言（🔴 硬前置）**：

| 断言 | 内容 |
|---|---|
| A-H1 | 主角受伤后，`_hp_bar.value` **小于**受伤前 |
| A-H2 | 主角回血后，`_hp_bar.value` **大于**回血前 |
| A-H3 | `_hp_label.text` 与实际 `hp`/`max_hp` **逐字一致** |
| A-H4 | `max_hp` 变化时，`_hp_bar.max_value` 同步变化 |

⚠ **A-H1 是防复发的关键**：只验「血条显示 3/3」是假绿——它现在就是 3/3。

---

## 三、如实回报

1. 选了甲还是乙，**为什么**。
2. 改后 `rg -n "_hp_bar" scripts/hud.gd` 的**全部出现处**。
3. A-H1～A-H4 的**实测值**（受伤前/后、回血前/后的实际数值）。
4. 一张截图：血条**不满**的状态（证明它真的在动）。

---

## 四、排队

⏸ 本单**排在切片一收官之后**，与 `_split_cluster` 单同批。
理由：`hud.gd` 正在被切片一改（已加 `_mana_bar`），并行改会让两批改动混在同一次门控里。

⚠ 但**如果编程侧认为方案乙可以在切片一的收尾里顺手做**（同一文件、同一机制、两行），**允许并入**，只要回报里单独列出。
