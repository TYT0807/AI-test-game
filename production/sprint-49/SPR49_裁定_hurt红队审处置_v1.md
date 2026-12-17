# SPR49・裁定・hurt 红队审处置＋射程勘定（v1）（主理人・12-17 §H431）

- 依据＝`SPR49_红队审_hurt槽实稿_v1.md`（29,710B・蒸馏窗・现读面 `0b5d6471`）＋我现读坐实。**实稿已按本裁改 v1.1（`2b31119d`/7,4xx B）**。
- 总判＝**阻断级 0**；仍开 7 条逐条下裁，全部采纳（无驳回）；编程侧补丁令随电发（补丁趟·并入 S49 批1 返工）。

## 一・逐条裁

| # | 裁 | 落地 |
|---|---|---|
| **H2** 图集 8 家进不到 hurt | **射程勘定**：本批只覆 `monster_frames()` 条带腿（hurt 有件家）；图集 `atlas:"slug"` 8 家（`slug_frames` 无 idle）**不在本批射程**・⛔ 当漏实现报；另批才议 | 实稿 §一 已加射程条 |
| **H3** FAM/DUP band 表无 hurt | **采纳**＝两门 band 表加 `"hurt"`＋`SMOKE-HURT` 增一臂「该家 hurt 格径 == walk 格径（现读）」 | 编程侧补丁（P1） |
| **H5** `_hurt_on` 无复位面 | **采纳**＝`setup()` 与三处重绑（借命 :206／签名 :246／setup 尾 :268）补 `_hurt_on = false` | 编程侧补丁（P3）＋实稿 §二.4 已改 |
| **C1** hitstop 截断 | **终裁＝`animation_finished` 腿**：复位源＝该节点 `animation_finished`（anim=="hurt"）；⛔ 在 take_damage 处起 SceneTree 计时器（冻结期照走＝截尾） | 编程侧补丁（P2）＋实稿 §二.3／§三／§四.3 已改 |
| **C2** 入口枚举 | **采纳**＝实稿 §二.1/2 改按入口枚举（slug.take_damage 接／boss.gd·faceless 不接（无 SpriteFrames）／DOT 腿不接；`variant=="boss"` 守图集 boss）；doc-only | 实稿已改 |
| **C4** 13 裸常量 | **采纳**＝改现读导出式，两分母分写（定格 idle 风险面 18−5=13・探针断言面 21−5=16） | 实稿已改 |
| **U2** 标题过度承诺 | **采纳**＝§二 标题改「每条给观测面」 | 实稿已改 |
| H1/H4/C3/C5 | 文档补句（has_animation 守卫／第三态形制不合／死优先正解句／阴性备案） | 实稿已改 |

## 二・编程侧补丁令（S49 批1 返工 1 次内・⛔ 另计额度冒）

- **P1（validate.gd）**：⑥ FAM 门 band 循环 `["walk","idle","die"]` → 加 `"hurt"`；DUP 门 band 循环同；`hurt_probe` 增一臂：逐家（hurt 有件家）`hurt 格径 == 该家 walk 格径`（均现读 `strip_cell`・⛔ 写死）——混代即红。期望：今日无红（5 家 hurt 256×64==walk ✓；knight hurt 512×64==walk ✓・批2 进仓时自然纳入）。`SMOKE-HURT done checked/declared` 随新臂现读报。
- **P2（slug.gd）**：复位源改 `animation_finished`——`take_damage` 尾**删掉** `create_timer(hdur…).timeout.connect(...)`（`_hurt_on = true` 置位仍留 take_damage 四条件处）；`_sync_locomotion` 的 hurt 分支首次 `play("hurt")` 时接一次 `sprite.animation_finished`（回调：`if anim_name == "hurt": _hurt_on = false`；⛔ 重复连接）——hitstop 冻结时动画不许走→信号不到→冻满再续播＝整段播完。
- **P3（slug.gd）**：`setup()` 与三处重绑各补 `_hurt_on = false`（H5）。
- 补丁后：pre 备份、静态腿、双腿复跑（同 env 族+SMOKE_HURT=1 probe）；期望＝两腿 [ERR]=0・problems=0・R2 18/18・DIE/GSHADOW 19/19・GREY2 9/9・ATTACH png=83・SMOKE-HURT failed=0（checked/declared 现读报）・指纹 f8f948ff；churn 对本批双腿，差异只落 SMOKE-HURT 臂计数行与预期。
- **并入判收**：批1 原交件（若已到）＋补丁复跑同判＝批1 收口；返工 1/2 折。
