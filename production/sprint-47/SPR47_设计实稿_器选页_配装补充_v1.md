# SPR47 设计实稿・器选页・起始武器配装补充 v1

> 状态：候作者裁（裁毕即出实施单）。本稿承接 `SPR47_设计实稿_器选页_v1.md` §五 裁①＝**可配装（预选起手）**——v1 纪律明载「B 涉玩法级改动，必须另立设计」，本件即彼设计。裁②＝器纹纯占位、裁③＝显名＋剪影，已录 v1 §五。
> 事实源：全部我现盘核（引句＋行号以现盘为准）。

## 一、起手流程现态（我现盘核）

1. `player.gd:41`：`var weapon_slots: Array = ["zhushan", ""]`——槽 0 **硬编码** zhushan，槽 1 空。
2. `menu.gd:1119` `start_game()` → `Game.main.start_run()`；`game_main.gd:6576` `give_player_weapon(id)` 为唯一授予入口。
3. `weapons.gd` DROP_POOL 注「不含起始武器 zhushan」；`unlocked_ids()`（:398）走 `Game.meta_content_unlocked("weapon",…)` 为解锁态**唯一真源**。
4. `player.gd:373-386` 槽位语义：槽 1 空先填槽 1，再空槽 0，否则按 slot 覆写——**既有不动**。

## 二、配装设计

| # | 条款 | 内容 |
|---|---|---|
| 1 | 入口 | 器选页列表层对**已解锁**件增「设为起手」动作；当前起手件带标记；锁定件显名＋剪影（裁③）且**无动作** |
| 2 | 存档 | meta.cfg 追加 `start_weapon` 字段（追加式）；**读取侧核验**：缺省/非法值/未解锁 ⇒ 回退 `"zhushan"`——⛔ 信文件值（防改档越权解锁） |
| 3 | 起手注入 | `start_run` 读 `start_weapon` 注入 player 槽 0；`player.gd:41` 硬编码常量改为 run 起始注入（实施面＝编程侧） |
| 4 | 语义不变条（设计默认） | a) 预选**只**影响起手槽 0；掉落/商店货架 `random_unlocked()` 共用入口语义**不变**；b) **无新平衡代价**——解锁条件本身即门槛（法器全数经 meta 解锁）；c) 预选件局内再掉落 ⇒ 走既有 give 槽位逻辑入槽 1，`:373-386` 语义不动；d) **零 rng 消费**——SMOKE 基线不动（探针独立授予 zhushan 不走选择面，实施单须保此条） |
| 5 | 器纹 | 纯占位（裁②）：meta.cfg 只留字段位，本版零视觉零呈现 |

## 三、与既有纪律关系

- **单源纪律**：解锁态只读 `meta_content_unlocked`/`unlocked_ids()`，器选页与配装读取侧⛔自抄判断（TraceRank「⛔ 第二处重算」先例同向）。
- **存档纪律**：追加式字段＋坏档忽略先例（merchant_ledger schema1 范式）。
- **美术纪律**：不预产新图标；器选页图标走既有 `icon()` 与 D1-D7 在册档（批 9 锁档候目视基准，若需新件另票）。
- **探针纪律**：F8-B5 等既有断言面零触碰；SMOKE 基线不变条入实施单🔴硬前置。

## 四、实施路径（候裁后）

裁毕 → 实施单（menu.gd 器选页 page key＋「设为起手」动作／meta.cfg `start_weapon` 追加＋读取核验／start_run 槽 0 注入／validate 增「解锁态单源＋回退 zhushan」检查／SMOKE 基线不变条🔴）→ 编程侧落地 → 我独立核验（含改档回退面：伪造 start_weapon 为未解锁 id 须回退 zhushan）。

## 五、禁止事项

- ⛔ 掉落/商店语义变更（`random_unlocked()` 不动）。
- ⛔ 未经 `meta_content_unlocked` 核验即信存档值。
- ⛔ 新增 rng 消费或动 SMOKE 基线。
- ⛔ 器纹视觉预产（候批 9 锁档另票）。
- ⛔ 本稿未裁先施工。