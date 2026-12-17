# SPR49・裁定・批2 DUP 门回环邻接仅 loop 带（编程侧）・v1（主理人・12-17 §H446）

- 依据＝批2（knight hurt 进仓）双腿实测（我亲读）：SMOKE-HURT 45/45・png=84・R2 18/18・DIE/GSHADOW 19/19・GREY2 9/9・指纹 f8f948ff 全绿；**唯两腿各 1 枚 `[ERR]`**＝`[SMOKE-CELL] DUP|家=knight|带=hurt|格数=8|相邻全等对=1|非相邻全等对=0|列出=f0≡f7|判=红`。
- 定性：knight/hurt 是**非循环**带（§H429 已披露 `f0≡f7＝静相首末`・loop=false）——非循环不回环 ⇒ f7→f0 不是相邻。门把回环邻接无条件计＝门语义错配（同 §H417 R7／§H421 G2 先例：在册口径随动・非放宽凑绿）。

## 裁

- `validate.gd` DUP 门（:2240 区）：`if b - a == 1 or (a == 0 and b == n2 - 1): adj += 1` → 改为：
  - 线性相邻 `b - a == 1` ⇒ `adj += 1`（不变）；
  - 回环对 `(a == 0 and b == n2 - 1)` ⇒ **仅当该带 `get_animation_loop(band)==true` 才 `adj += 1`**，否则 `non += 1`（用 `Assets.monster_frames(fam2).get_animation_loop(String(band2))` 现读＝与 SMOKE-HURT :1869 同款读法）。
- 修后期望：`knight/hurt` `相邻全等对=0・非相邻全等对=1` → 判=**只报**（走「非相邻全等对=1・只报不红」支）・两腿 `[ERR]=0`；其余带（loop 的 walk/idle 等）语义逐字不变。
- 程序照例：改前 pre 备份（㊓）→ 静态腿 → 双腿复跑（同 env 族・`SMOKE_HURT=1` probe）→ 交件（附 SPR49B2 本轮实测数＋修复后实测数＋session 全串）。
- 额度：本修复＋复跑＝**批2 返工 1/2**（起窗不折）。

## 投递记录

- 12-17 19:2x 本裁定电首投被平台拦：「由其他会话委派的任务必须直接执行，不能继续向其他会话转发消息」（本执行轮系美术窗委派态）。候主窗直投补发。
