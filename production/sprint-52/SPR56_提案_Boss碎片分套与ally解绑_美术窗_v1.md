# SPR56 提案・Boss 碎片分套与 ally 解绑（美术窗・只读・本票不落 png）

- 授权：主窗令【S56 票・只读提案】・额度⑲起窗 1／返工 2・日期 2026-12-20・⛔ 动 resources／scripts／冻结表・⛔ commit／push
- 现读锚：prism shard `boss_prism_shard.png` 173B・md5-8 `b7d94b5e`・sha256-8 `711d8df3`（竖置尖纺锤・四阶刻面・bbox 10×12・4 色・半透明 0）。取点全仓 grep 仅三处：登记 `assets.gd:156`＋`ally.gd:28`（modulate 青绿 0.6/1.0/0.9/0.95）＋`boss.gd:141`（票面 :131 系旧行号）；后两者硬取同件・无 per-codex 图（对照 core 已按 T041 走 `CORE_TEXTURES[codex_id]`）。

## 一・两套 shard 参数表（照 SPR55 §四 原案细化・12×12・色 ⊆65 槽・半透明 px 0）

- 熔潮 shard（横置圆角菱・宽 10 高 8・≤4 色）：行宽 y2／y9＝6(x3..x8)・y3／y8＝8(x2..x9)・y4..y7＝10(x1..x10)｜外框 1px `玄边`｜面 `窟灰`｜顶边逐列 topcap 1px `矿壁`(非行端点)｜中线 y5・x2..x9・`焰绸` 1px｜bbox 10×8・不透明色 4＝上限。
- 玄渊 shard（竖置窄条・宽 5 高 12＋中部 1 格 erase・≤3 色）：格 x4..x8・y0..y11｜外框 1px `重墨`｜面 `浓墨`｜topcap y0・x5..x7 `石脉`｜erase (6,6) 1 格（缺损母题・孔自带中心）｜bbox 5×12・不透明色 3＝上限。

## 二・三家剪影正交说明

守望者＝竖置尖纺锤（宽 10 高 12・四阶刻面・亮窗）／熔潮＝横置菱（宽 10 高 8・**朝向与守望者正交**）／玄渊＝竖置窄条（宽 5 高 12・与守望者同朝向但**宽减半＋中心孔＋无刻面＋全板最暗色族**）。三枚剪影以「朝向×宽高比×孔／刻面」三维互异；玄渊与守望者同向而三项全差，一眼可分。

## 三・ally 解绑二选一（推荐＋代价）

- 甲（主窗原案）：prism shard 原样留作 ally 专用（ally.gd 不改・ally 侧零新资源）。**前提**：守望者须同离 prism shard，否则碎片仍守望者＋ally 共取、解绑不成立 ⇒ 守望者 shard 入新套 ⇒ 新套 3 枚・且守望者 shard 规格＝方向级候裁（重画守望者碎片・本票 ⛔ 拟・留槽）。代价：新 3 枚＋一个方向级缺口（出图票被堵）＋ally 侧零改动。
- 乙（主窗原案）：另给 ally 专用 12×12・规格本票拟死＝**现件几何转写**（纺锤四阶刻面・bbox 10×12・4 色・modulate 青绿下零视觉漂移）；prism shard 转为守望者专用（字节不动）；守望者外观不动。代价：新 3 枚（熔潮 shard／玄渊 shard／ally shard）＋ally.gd 改一行取点＋登记 +1。
- 推荐 **乙**：甲的守望者 shard 规格是方向级缺口（出图票闭不了环），乙的三张表本票可全闭（两 shard 照 §四 原案・ally shard＝现件转写・无新审美）；乙下 ally 与守望者外观皆不动（零视觉风险）；资源数两案同为 3 枚，差只在「谁候裁／谁动外观」。

## 四・命名与出图（候裁・⛔ 自裁）

- 命名提案（照 S55 裁 A3 的 codex_id 词头律）：`boss_pyro_shard.png`／`boss_third_shard.png`／`boss_ally_shard.png`。
- 出图另票：本票不落 png；裁后出图票照本票表出三枚 12×12（verify() 范式：IHDR 逐字段／色数／bbox／半透明／65 槽核色／R2 双渲恒等）。进仓（复制入 `resources/`＋`--import`＋`assets.gd` GEN_NAMES＋`boss.gd` shard 改 per-codex 图＋`ally.gd` 换取点）归编程侧另票。

## 五・边界

- ⛔ 动 resources／scripts／冻结表・⛔ commit／push・本票只读提案不落 png。候主窗裁。