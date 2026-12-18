# SPR50・实施单・三动作播放入口（slug.gd 触发面）（编程侧）・v1（主理人・12-18）

- 底稿＝蒸馏窗票面 `production/sprint-50/SPR50_票面_三动作播放入口_v1.md`（`f221a6e4`／22,259B／111 LF）＋我六裁（§二）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**（令＝下一封电）。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・范围

- 运行期唯一改点＝`scripts/slug.gd`（现面 `0957977b`）：三枚运行态闩 `_act_on`／`_act_name`／`_act_seq`；`_sync_locomotion`（:155）增一态（hurt 之后、target 之前）；`_on_act_finished()` 0 参回调（各槽自名匹配才清）；置闩三处（接触 :446／minotaur windup :745／beholder `_fire_burst` 拍 :696）；hurt 置闩同侧清 `_act_on`／`_act_name`（⛔ 清 `_act_seq`）；复位面四处（setup／借命／签名／setup 尾，与 `_hurt_on` 同侧）。
- 探针＝`scripts/validate.gd`（现面 `dc8c33a3`）新只读腿 `[SMOKE-ACT-TRIG]`・开关 **`SMOKE_ACT_TRIG=1`**・在册计数另立名（`_ACT_DECLARED` 一类・⛔ 与 `_RES_DECLARED` 18 混用・数值你按实现自定并报我）；`scripts/game_main.gd`（现面 `bd14b0ca`）探针挂载两行（照 :266 形制）。
- ⛔ 动 `assets.gd`／`data.gd`／`resources/`／metrics／jsonl／冻结表／git。

## 二・六裁（对票面 §八）

1. **minotaur skill 绑点＝甲**：windup 起点（:745）；尾 3 拍跨进 active＝披露容忍（0.05 s，⛔ 改 tell_frames／fps）。
2. **combo 语义来源＝甲**：敌体奇偶计数 `_act_seq`（照 :874 先例；⛔ 引 `Game.combo`；⛔ 进存档）。
3. **beholder 奇偶＝甲**：远程爆发同样奇偶（第 2 次爆发播 combo）；接触腿照常走 attack 计。
4. **运行期开关＝甲**：无开关，照 hurt 段直接生效（回归面依 E1 指纹＋churn）。
5. **射程＝只五家**（ogre／minotaur／slime／beholder／faerie）；knight 等扩出另票、须先补素材。
6. **显示尺度＝照现读**（三动作件格径 64＝walk 同・`monster_display_scale` 现读承担）；⛔ 另立常量。

## 三・验收与期望

- 验收＝票面 §五 **A1–A9 逐条照落**（日志字段名＋期望值＋边界态）；A5 抢占死锁专测、A9 hitstop 子案只准记 `判=不适用・_smoke 旁路`（⛔ 记绿）。
- 期望：新腿 `done checked==declared failed=0`；标准 ENVBASE 回归 1 腿 E1 指纹 `a67ff557` 不漂・`problems=0`・`^[ERR]`=0・`ok=false`=0・九段 checked==declared；`Game.to_dict()` 键集恒 18 枚（三闩不在内）。
- 变面白名单（按现读报）：slug.gd／validate.gd／game_main.gd 三面 md5 变；若探针因新行为红 ⇒ 停报我（⛔ 自改断言）。
- 交件带 session 全串＋实测数（改前／改后 md5／字节／LF＋回归 raw log md5）→ 我独验 → 判收 → 我刷冻结表＋commit＋push。

## 四・禁项

- 照票面 §七 全列（⛔ 新 rng／⛔ SceneTree 计时器承载动画窗／⛔ 新存档字段／⛔ 改数值・`*_frames`／⛔ 单帧回落／⛔ 第二份名册／⛔ 在 `_sync_locomotion` 外另起调度点／⛔ `_process` 轮询补帧／⛔ 覆盖 die・hurt）。
