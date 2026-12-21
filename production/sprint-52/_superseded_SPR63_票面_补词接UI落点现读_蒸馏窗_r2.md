# SPR63・票1・S60 补词接 UI 落点现读 v1（蒸馏窗・只读・只报不判）

现读基＝HEAD `0333c3e`・扫描瞬间 `git status --porcelain` 共 2 枚＝本窗 2（＝本件面＋自家备份面）・非本窗 0＝零・⛔ 动 `scripts/`／`resources/`／BOARD／v7／`.import`・⛔ commit／push・⛔ 起引擎・⛔ 判收・⛔ 自裁改・额度⑲ 起窗 1／返工 1（限 2）
依据＝本刀现读算行号（⛔ 认死行号）・36 枚指针逐条坐实（该行现读含预期串）・票源 `production/sprint-52/SPR62_计划_三件排程_v1.md:18`（S62 票3 后置）＋`production/sprint-52/SPR62_主理人裁定_Q4纹样提案与S62结案_v1.md:21`（挪 S63 候设计令＝本令出处）＋`production/sprint-52/SPR60_实施单_三块零显示串补词_编程侧_v1.md:24`（S60 只补词・UI 侧仅接了深渊一块）。

## 一・补词面现状（现读枚数・只报）
- 词俱在盘而可见面为零＝`scripts/data.gd:123` 顶层 **44** 行全带 name（实测 44/44）・`scripts/data.gd:853` 四行 `scripts/data.gd:854`（识敌／拾遗／历境／破关）；现读全 `scripts/`＝4 增益名在非 data 文件命中 **0** 枚・44 招名只撞见 blast／break_point／contact／dash／direct／echo／fan／field／overhead／p1_surge／p1_tide_fan／p1_tide_ring／p2_flame_fan／p2_scald_arc／p2_scald_field／p2_surge／p2_tide_ring_b／p3_boil_combo／p3_boil_fan／p3_boil_ring／parry_strike／ring／sweep／t1_gaze_bolt／t1_sink_dash／t1_void_ring／t2_abyss_arc／t2_abyss_ring／t2_dual_fan／t2_grip_field／t2_void_ring_b／t3_abyss_ring／t3_edge_combo／t3_void_ring／w1_bolt／w1_measure／w1_rule_pulse／w2_fan／w2_mirror_arc／w2_rule_pulse_a／w2_rule_pulse_b／w3_ring／w3_rule_pulse／w3_verdict 共 2384 行／32 枚文件（其中 59 行系注释・余＝weapons 侧 desc「贴身横扫」）＝无一作显示文案用・⛔ 认作已接（另见 §三 撞词）。
- 唯一已接先例＝S60 同批深渊十档名＝`scripts/hud.gd:916`（形＝深渊 t〈档〉・〈名〉・取 name 字段兜底）＝本票形制母本；在册机检只有非空闸＝`scripts/validate.gd:31` 闭集 44 枚＋`scripts/validate.gd:36` 已许 name＋`scripts/validate.gd:597`（三块名非空・缺即 problems++・见 `scripts/validate.gd:621`）＝⛔ 任何渲染断言（现读 零渲染断言）⇒ 接与不接今天都无牙。
- 数据路径分岔＝**32/44** 招名可经三只 codex Boss 的相位语法现读取得（sequence＋declaration・w 10／p 11／t 11・三只互不撞 id）；余 **12 枚**＝contact／direct／fan／ring／dash／sweep／parry_strike／blast／field／echo／overhead／break_point・系通用与玩家反制合同行・不在任何 grammar＝无归属；另 `Data.ENEMIES` 行零攻击字段＝小怪侧接招名须新建 linkage（属改数据面・非纯展示）。

## 二・三个落点候选（各带口径・代价・触面）
| 候 | 落点（现读函数口） | 接什么・怎么接 | 触哪些在册断言 | 代价 |
|---|---|---|---|---|
| ① 图鉴增益行 | `scripts/menu.gd:422` 内・`scripts/menu.gd:485` 之下新增一行 | 4 增益名（逐档名＋达成态）・源＝`scripts/game_state.gd:687` 结果与 `scripts/data.gd:853`（⛔ 新 kind・⛔ 写盘） | `scripts/player.gd:3312` 前缀独占・`scripts/player.gd:3267` 与 `scripts/player.gd:3268` 逐字锁（⛔ 新 Label 以「发现度 · 」起头）・`scripts/player.gd:3295`・`scripts/player.gd:3290`・`scripts/player.gd:3297` | 低・单文件纯展示 |
| ② 器选页 info 串 | `scripts/menu.gd:1167`（`scripts/menu.gd:1194` 那条尾接）・页＝`scripts/menu.gd:1134` | 该把专属 Boss 的本组招名・源＝`scripts/weapons.gd` 的 BOSS_WEAPON 归属表（`scripts/weapons.gd:341`・现读 14 把・归 3 只）→相位语法→name＝覆盖 32/44・变体＝同列改挂图鉴 `scripts/menu.gd:529` 之后 | `scripts/menu.gd:1162` 行印面（rows＝DEFS 长・加字不改枚数）・`scripts/player.gd:3297` 与词族闸只在复盘页＝此处不触；变体触 ① 四条＋分母 | 低中・零新数据 |
| ③ 战斗内挂名 | `scripts/hud.gd:207`（BossPhaseLabel 节点・现读 `scripts/hud.gd:337`）或 `scripts/attack_tell.gd:1` 预告面 | 相位标签追加本相招名・或预告绘制里画招名（现读 scripts/attack_tell.gd 零 Label 零 draw_string） | 🔴 `scripts/validate.gd:5872` 逐字锁「第一相・名」＋`scripts/validate.gd:5027` 名单＋`scripts/validate.gd:6033` 按名取节点＋`scripts/game_main.gd:1176` 容器计数 | 高・须改在册断言＋像素基线重取 |

## 三・公共代价与红线（最易漏的先说）
- 段账基线＝`_tools/spr57/logs/SPR57T46__t1.log`（面 `65d1f926`）・`_tools/_template/leg_common_v2.sh:158` 要求基准 done 段枚＝**11**（见 `production/sprint-52/SPR60_实施单_三块零显示串补词_编程侧_v1.md:24`）⇒ 若为补词新增 SMOKE 段或改任一段 checked 数＝现读 7 只在册腿须换基准（另票）；只改显示不加断言＝段账不动・代价最小但补词面无机检兜住（⛔ 本窗自宣安全）。
- 词族与文案红线＝新 Label 前缀 ⛔ 撞既有「发现度 · ／连绩 · ／本局誓约／上局复盘」（T1 词族纪律）・⛔ 评价词「建议／最优／优先／划算」（`scripts/player.gd:3297` 逐 Label 扫）・⛔ 调 mark_codex 或写 Game.codex（`scripts/player.gd:3290` 深拷贝逐字比）・⛔ 起第 7 段须先入 CODEX_KINDS（现读 6 段・触分母与 P0 自激红线）。
- 撞词实测＝招名 blast／break_point／contact／dash／direct／echo／fan／field／overhead／p1_surge／p1_tide_fan／p1_tide_ring／p2_flame_fan／p2_scald_arc／p2_scald_field／p2_surge／p2_tide_ring_b／p3_boil_combo／p3_boil_fan／p3_boil_ring／parry_strike／ring／sweep／t1_gaze_bolt／t1_sink_dash／t1_void_ring／t2_abyss_arc／t2_abyss_ring／t2_dual_fan／t2_grip_field／t2_void_ring_b／t3_abyss_ring／t3_edge_combo／t3_void_ring／w1_bolt／w1_measure／w1_rule_pulse／w2_fan／w2_mirror_arc／w2_rule_pulse_a／w2_rule_pulse_b／w3_ring／w3_rule_pulse／w3_verdict 系常用词・已在注释或武器 desc 里出现（现读 2384 行／32 枚文件）・若接成可按名检索或按名匹配的 UI＝同名两义混・⛔ 改武器文案（属他人面）。

## 四・招名归属计数（现读・供取舍）
| 组 | 枚数 | UI 数据路径 |
|---|---|---|
| 守望者 w1／w2／w3 | 10 | 有・相位语法 |
| 熔潮 p1／p2／p3 | 11 | 有・相位语法 |
| 玄渊 t1／t2／t3 | 11 | 有・相位语法 |
| 通用与玩家反制 | 12 | 🔴 无归属（不在语法・ENEMIES 无攻击字段） |
| 增益名 | 4 | 有・`scripts/game_state.gd:687` 已派生 |

## 五・推荐・候裁・边界（⛔ 自裁・⛔ 排序）
- 推荐＝先 ①（4 枚全接・最低代价）＋次 ②（32/44・走既有归属表零新数据）・③ 不做；12 枚无归属招名＝留 data 侧不接或另立 linkage 票・⛔ 为凑 44 枚硬挂相位标签。
- 候裁＝⑴ 是否接受「只接 32/44」＋12 枚留白（或另票建 ENEMIES→ATTACKS linkage）；⑵ 新前缀词族定名（本窗 ⛔ 自定名）；⑶ 是否要求自带渲染断言（＝触 11 段基线・须换基准・现读 7 腿）；⑷ ② 落点选器选页还是图鉴页（两页触面不同・见 §二）；⑸ ③ 若要开＝需先裁可否动 `scripts/validate.gd:5872` 那条逐字锁。
- 边界＝本件只读勘察・⛔ 动 `scripts/`／⛔ 起引擎／⛔ 跑腿（未实测渲染）・行号俱本刀现读・面值随盘漂・复跑若变即说明盘已动・⛔ 判收。
- 写盘＝本件＋`_tools/spr63_ui/` 两件（本刀＋运行日志）・`_tools/` 系 gitignored（`.gitignore:6`）⇒ 只读性以本条写点清单自证・⛔ 拿 `git status` 当 `_tools/` 的证据；本轮闸前自红 2 次（缺必含串・未落面・盘未动）・额度⑲ 返工计 1／限 2。
