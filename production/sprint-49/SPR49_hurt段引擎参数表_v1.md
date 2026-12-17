# SPR49・hurt 段引擎参数表 v1（帧表窗・12-17・S49 开批令②・五家复核＋引擎消费口径＋knight 模板）

- 令源＝S49 开批（12-17・令②）；设计依据＝`production/sprint-49/SPR49_设计实稿_受击反应接线_hurt槽_v1.md`（B 4,211／md5-8 `cf7f6155`／sha256-8 `719d9e1c`／LF29／CR0）；编程侧实施单＝`SPR49_实施单_hurt段进仓与接线_编程侧_v1.md`（§H427・B 5,125／md5-8 `d2808e16`／sha256-8 `d621ef42`／LF58／CR0）。
- 🔴 **面号异常如实报**：实施单抬头引设计实稿面 `9d411e7d`；盘上设计实稿现读＝`cf7f6155`（全仓 grep `9d411e7d` 零命中）⇒ 实施单引面为 stale 或误写，候主理人订正；本件按 `cf7f6155`（与 S49 开批电同面）动工・⛔ 猜补。
- 执行窗 session 全串＝`c2f232a2-dd9d-5ebe-a727-19c5f2a67eee`。
- 复核对象＝`_tools/spr48_art/w4_ai_batch/out_w4b_v24/<家>/ailine_frame_table_<家>_hurt.json` 五件；目视＝同目录五件 `hurt_board_8x.png` 逐帧看过（规矩①・先目视后下尺）。

## 一・五家复核判卡（表件面号现读・LF 全 CR0）

| 家 | 表件面 | 格数 | row_id | loop 现读/应然 | fps 字段现读/引擎口径 | d10 min（邻接） | 目视同造物 |
|---|---|---|---|---|---|---|---|
| ogre | `d44eb18b` | 4 | 2 ✓ | 🔴 true／false | 8.0／12.0 | 0.5720 | 是 |
| minotaur | `8670ca36` | 4 | 2 ✓ | 🔴 true／false | 8.0／12.0 | 0.3775 | 是 |
| beholder | `0e5cd24f` | 4 | 2 ✓ | 🔴 true／false | 8.0／12.0 | 0.5122 | 是 |
| slime | `6d5a9d75` | 4 | 2 ✓ | 🔴 true／false | 8.0／12.0 | 0.4381 | 是 |
| faerie | `b2e4b492` | 4 | 2 ✓ | 🔴 true／false | 8.0／12.0 | 0.5144 | 是 |

共同合规项：`unit`／`line=ai-1`／`cell=64`／`ptu=100`／`anchor_px=[32,32]` ✓；`cell_no` 0..3 严格升序无空洞 ✓；逐帧 `tight`／`opaque_px`／`offset`／`pivot=[32,32]` 齐 ✓；provenance 四键（stage1_sheet 四格 file／bytes／md5-8／sha256-8・raw・prompt・note）合 v2 §三加项 ✓；d10 `verdict=REPORT_ONLY` ✓（hurt 档未锁）。源切格件五家各 4 枚 `hurt_q1..4_64.png` 在盘 ✓。

🔴 **形制违例（五件共性・报候裁・⛔ 本窗自改源件）**：
1. `loop=true`＋`loop_point={first:0,last:3}`——设计实稿 §二.5 与《AILINE_帧表形制_v1》均钉 hurt **非循环**（`loop=false`・`loop_point=null`）。
2. `fps=8.0`＝美术自报字段——引擎口径＝格数×3＝12.0（`scripts/assets.gd:116-117` `MONSTER_DIE_CELLS_PER_SECOND:=3.0` 现读・:248 die 同款口径・实施单 §二 同法）。表字段不进引擎（attach 时推导），但按「⛔ 美术自报 fps」该字段应改 12.0。
3. d10 对集含 `c3⇄c0（回环接缝）`——非循环对集应仅相邻（D10 定义 §一.5）。本窗邻接重算 min 与表报 min 逐家同（接缝非任何家 min）。
4. d10 `threshold_min=0.51`（hurt）・die 表 `0.26`（ogre/minotaur/beholder/slime 四件有 die 表者）均**盘上未锁**（档表：hurt／die＝未锁 REPORT_ONLY）⇒ 来源候主理人询。
5. die 表 `loop=false` 而 `loop_point` 非 null（形制 v1 要求 null）×4 件。

目视（五板逐帧）：画风走偏＝**否**（硬边像素・无灯／文字／徽章／机器人块／暖色光源）；同一造物＝**是**（四帧同体・「受挫→回稳」动线可读：ogre 后仰-站直-蹲缩-回正；minotaur 同节律；beholder 冲击波-散刺-收刺-放射；slime 倾-溅滴-压扁-回立；faerie 后仰-斜倾-蹲缩-回立）。附报：slime c0 含淡黄冲击星爆＝打击表现元件、非身份光源；faerie c0 含淡色 shock 短线同性质。

🔴 **跨线身份（方向级⇒上报主理人・⛔ 本窗自裁）**：faerie AI 线四帧＝粉紫四翼＋斗笠形顶＋红绸带＋米白躯；与波三程序化 faerie 正典（矿灰翼场＋青墨斑环＋红躯柱・见波三交件登记 §四身份元件逐枚）色池与形素相异。两线是否同一造物＝设计裁定面。其余四家 AI 线形素（ogre 褐肤巨＋暗肩甲、minotaur 棕毛骨角红目、beholder 浮眼骨刺、slime 青绿_blob 红目）本批无跨线对照件，不判。

## 二・引擎参数表（消费口径・引擎五件全推导・⛔ 表字段直传）

| 参数 | 值 | 推导 |
|---|---|---|
| 格数 | 4 | 五家 hurt_q1..4_64.png 现读各 4 格・条带 256×64（§H428 五家四格） |
| strip_cell | 64 | 格径现读 |
| fps | **12.0** | ＝格数×3＝4×`MONSTER_DIE_CELLS_PER_SECOND`(3.0・assets.gd:117)；实施单 §二 `_add_anim(..., float(hrects.size())*MONSTER_DIE_CELLS_PER_SECOND, false)` |
| 总时长 | **1/3 s ≈0.3333 s** | ＝格数/fps＝4/12・恒等式、与格数无关（设计实稿 §三） |
| loop | **false** | 设计实稿 §二.5・实施单 §二 末参 |
| loop_point | **null** | 形制 v1 §一 |
| row_id | 2 | AI 线新口径（0=idle・1=run・2=hurt・3=die）・⛔ 与程序化线混行号 |
| pivot | [32,32] | 形制 v1 钉死 |
| ptu | 100 | motion_ledger §⑥.3 |
| offset 消费 | 紧框图按质心摆到 锚+offset | 形制 v1 §二.1・逐帧 offset＝质心−锚・整数 px |
| 播放 | 播一遍停末帧→回原态 | 复位源＝计时器到期（实施单 §三.2）・⛔ `animation_finished` 作复位源 |

## 三・缺件回落规则（设计实稿 §二.5＋实施单 §二／§四）

1. 无件家＝**不注册 hurt 槽**：`assets.monster_frames()` 第四段 `_monster_attach(name,"hurt")` 现读为 null ⇒ `has_animation("hurt")==false` ⇒ 触发面自然跳过＝行为零变化。
2. ⛔ 单帧回落・⛔ 沿用 idle 帧（设计实稿 §二.5 12-17 自纠驳回：会让无件家被打时定格 idle 0.3 s＝可见回归；die 单帧回落因「死必须有帧可播」、hurt 无此约束）。
3. 有件而形制不合 ⇒ `push_warning` 且不注册（实施单 §二）。
4. 现注册状态（本件时点）：五家 hurt 正典格＝盘上 scratch `_tools/perfectpixel_eval/out_w4/<家>/_strip_hurt.png`・md5-8 现读与实施单 §一 表逐字合（beholder `6f993d92`／faerie `e2683e0d`／minotaur `1b852846`／ogre `bf22b691`／slime `d173dc36`・256×64 ✓）；⛔ resources/（进仓装配趟未跑・实施单生效条件＝候电令）⇒ 引擎侧现 `has_animation("hurt")` 全 false。
5. knight＝无件 ⇒ 按条 1 不注册（knight hurt 美术窗在产・另批・模板见 §四）。

## 四・knight hurt 帧表模板（美术窗填件口径・本窗只给骨架 ⛔ 代填）

- 口径：八格 512×64（§H428 knight 家内 idle/walk/die 皆八格）・fps=24.0（=8×3）・总时长 1/3 s・loop=false・loop_point=null・row_id=2・cell=64・ptu=100・anchor [32,32]。
- 骨架（占位字段由美术窗 builder 填；⛔ 本窗产 knight 件）：

```json
{
 "unit": "knight",
 "line": "ai-1",
 "cell": 64,
 "ptu": 100,
 "anchor_px": [32, 32],
 "provenance": {
  "stage1_sheet": "<8× {file,bytes,md5-8,sha256-8}・knight_hurt_q1..8_64.png>",
  "raw": {"tag": "<TRIAL 号>", "file": "<RAW 名>", "bytes": 0, "md5-8": "", "sha256-8": "", "IHDR": "<WxH>"},
  "prompt": {"file": "<P_*.txt>", "sha256-8": "", "bytes": 0},
  "note": "<五段链 provenance 照 v2 §三＋driver 谱系>"
 },
 "anims": [{
  "anim": "hurt",
  "row_id": 2,
  "fps": 24.0,
  "loop": false,
  "loop_point": null,
  "frames": [
   {"cell_no": 0, "tight": {"x": 0, "y": 0, "w": 0, "h": 0}, "opaque_px": 0, "offset": [0, 0], "pivot": [32, 32]}
  ]
 }],
 "d10": {
  "band": "hurt",
  "align": "质心对齐（round-half-up・锚(32,32)・整数px）",
  "threshold_min": null,
  "measured_min": null,
  "measured_mean": null,
  "verdict": "REPORT_ONLY",
  "pairs": []
 }
}
```
（frames 实填 8 条・cell_no 0..7；d10.pairs 实填邻接 7 对・⛔ 接缝。）
- 填件三纪律：①tight＝归一格内紧框、offset＝质心−锚（round-half-up 整数 px）、pivot 钉 [32,32]；②cell_no 严格升序 0..7 无空洞；③d10 对集＝仅相邻 7 对、`threshold_min=null`（未锁档）、`verdict=REPORT_ONLY`。

## 五・异常与上报汇总（候主理人裁定面）

1. `loop=true` ×5＋`loop_point` 非 null ×5（形制级・本窗参数表按应然值出・源件改否候裁）。
2. fps 字段 8.0 ×5（hurt）・8.0 ×4（die 有件者）＝自报口径；引擎不消费表字段，但按设计实稿 §二.5「⛔ 美术自报 fps」字段应改格数×3。
3. d10 `threshold_min` 0.51（hurt）／0.26（die）盘上未锁 ⇒ 来源询。
4. 实施单抬头设计实稿面 `9d411e7d` ≠ 盘上 `cf7f6155`（grep 零命中）。
5. faerie AI 线 vs 程序化 faerie 跨线身份分歧 ⇒ 方向级上报。
6. die 表 `loop=false` 而 `loop_point` 非 null ×4。
7. faerie 目录无 die 表（事实登记・本批 hurt-only）。
8. slime c0／faerie c0 冲击星爆与 shock 短线＝打击表现元件附报（⛔ 光源）。

## 六・复现与边界

- 复核＝本窗内联现读（python・未落新脚本）；目视＝五件 `hurt_board_8x.png`；md5 交叉＝`_tools/perfectpixel_eval/out_w4/<家>/_strip_hurt.png` 现读对实施单 §一 表。
- ⛔ resources／scripts／scene／D:\大纲 零写入・⛔ commit／push・⛔ 刷冻结表・⛔ 覆写旧 log・⛔ 改 out_w4b_v24 源件（只读）・⛔ 改实施单／设计实稿（生产面・候主理人）。
- 本件为新文件：写前目录现读＝设计实稿＋实施单两枚・无撞；阈值定义件（同批令①）面号见其件头。