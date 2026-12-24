# SPR92・主理人令・票1 玩法说明「新章补写」（S20–S87 增补）・编程侧 v1（主理人・12-24）

- 依据＝SPR88 票1 票面 §三「欠漏 10 项」＋§二 两枚无锚项（朱砂笔 ling_cost/dmg、ogre dmg）；作者「先想想还有什么然后动手」。
- 现读基：`玩法说明.md` 507ac2c7（386 行）；三处钉：leg_t041.sh:98、leg_bossgram.sh:69、leg_t045.sh:105 皆钉 507ac2c7。

## 做

- 在 `玩法说明.md` 文末**新增一章**「Sprint 20–87 增补」（⛔ 改既有历史段；S40 doctrine 活声称位同步）——覆盖票面 §三 10 项欠漏＋两枚无锚：
  1) 灵光资源（mana_max 100・LING_GAIN 16・耗灵 ling_cost・HUD「灵光」）
  2) 器池 29 把与六 kind（projectile/melee/spear/shieldbash/throw/wand）＋朱砂笔 ling_cost 1 / dmg 1.5 / interval 0.30
  3) 房型 12 类（含 answer 房）
  4) 深渊十档专名（探渊…渊底）
  5) 印记 9 枚
  6) 精英房预算封顶 8（f1）
  7) 主动遗物 cd/dur
  8) ELITE_BY_FLOOR／BOSS_BY_FLOOR 口径
  9) 8 枚新敌（借寿鬼等）
  10) ogre dmg 2（及厚甲 0.85 身份）
- 每个数值以盘上现读为准（自报行号）；⛔ 编造，⛔ 改代码。
- 改后同轮改钉：leg_t041.sh:98、leg_bossgram.sh:69、leg_t045.sh:105 → 新面号；自报新面与 `git diff` 仅新增该章。

## 验收

- 两腿（t041、bossgram）复跑绿（或 DRY 通过）；`bash -n`；简报 `SPR92_简报_玩法说明新章_编程侧_v1.md`（面号同一次 md5sum）；⛔ 刷冻／commit／push。
