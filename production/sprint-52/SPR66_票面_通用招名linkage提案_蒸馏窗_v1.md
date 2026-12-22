# SPR66・票1・12 枚通用招名 linkage 提案现读 v1（蒸馏窗・只读・只提案不判）

- 收：主窗令（S66 票1・只读・≤40 行・⛔ 自裁改・⛔ 动 scripts／resources）。现读基＝HEAD `54a9b4f`・起工前 `git status --porcelain` 0 枚・本窗写点仅 ① 本件 ② 刀 `_tools/spr66/s66_q1_linkage_probe.py` ③ 运行日志（`_tools/` 系 gitignored `.gitignore:6` ⇒ 只读性以写点清单自证・⛔ 拿 git status 当证据）。
- 依据・承前：S63 裁⑴ 准「只接 `production/sprint-52/SPR63_主理人裁定_补词接UI_v1.md:9`」＋留白 12 枚候本票（`production/sprint-52/SPR63_主理人裁定_补词接UI_v1.md:9`）；S63 票面 §一 断言「`Data.ENEMIES` 行零攻击字段」（`production/sprint-52/SPR63_票面_补词接UI落点现读_蒸馏窗_v1.md:9`）——本窗现读**不合**・更正见 §一 ⑵。

## §一 ENEMIES 结构现读（有无攻驱字段）
- ⑴ 块界＝`scripts/data.gd:6`–`scripts/data.gd:118`・37 行・`ai` 十值闭集（`scripts/validate.gd:5` KNOWN_AI）分布＝chase 13／signature 7／boss 4／leap 3／spitter 3／erratic 2／turret 2／bomber 1／echo 1／summon 1（合 37・逐行恰一枚 ai・十值与 KNOWN_AI 全等）。
- ⑵ 🔴 攻驱字段**已有・非零**＝带 `signature: true` 的 7 行各带 attack＋break_attack 一对（现读 7／7 枚・首枚在 `scripts/data.gd:90`・皆 `parry_strike`／`break_point`）⇒ 承前那句现读不合；该字段入库于 `61c0763`・早于 S63 面所在提交 `1fbf928`（`merge-base --is-ancestor` 返 0）⇒ 照记不改（铁律③ append-only・⛔ 回改已验收件）。
- ⑶ 启动闸侧＝`scripts/validate.gd` `_check_enemies()` 只查 tex／atlas／row／ai／hp（156–171）・`scripts/validate.gd:174` `_check_enemy_refs()` 只管 split／summon 引用型 ⇒ ENEMIES 行**无字段白名单**（全函数零「未知字段」串）⇒ 加新字段零启动闸代价；ATTACKS 侧才有白名单（`scripts/validate.gd:31` ATTACK_IDS 44 枚＋ATTACK_FIELDS＋ATTACK_OPTIONAL_FIELDS）。

## §二 12 枚通用招的归属现读（⛔ 转录・逐枚从 scripts/ 全量现读算）
- ⑴ 生产路径真在 id 轴被消费＝4 枚：dash（`scripts/slug.gd:837`／`scripts/slug.gd:844` 在 `_tick_r106_dash`・`scripts/slug.gd:897`／`scripts/slug.gd:908` 在 `_r106_collect_dash_hit`）・blast（`scripts/slug.gd:821`／`scripts/slug.gd:823` 在 `_ai_bomber`）・parry_strike（`scripts/slug.gd:327` 默认值＋答题体 `scripts/answer_director.gd:166`／无面 `scripts/faceless.gd:61`・此二者⛔ ENEMIES 行）・break_point（`scripts/slug.gd:328` 默认值・仅此一处）⇒ 前三枚由 `_ai_*` 体或其共用机直取・末枚只由 `setup` 默认值取。
- ⑵ 只在 class 轴＝4 枚：direct／fan／ring／field 各恰 1 条派发臂（`scripts/boss.gd:286` 起 match class・注释明写 ⛔ 认 id）⇒ 32 枚 Boss 相位行的 class 现读分 8 类（theme_ring 8／fan 5／dash 4／ring 4／combo 3／field 3／parry_strike 3／direct 2）・其中 6 类落在 12 枚通用招上（dash／direct／fan／field／parry_strike／ring）・另 2 类系 Boss 专用（combo／theme_ring）；field 另在 `scripts/attack_tell.gd:162` 走专属画法分支。
- ⑶ 生产路径 0 处＝3 枚：sweep／echo／overhead（全文只进名单与探针：`scripts/boss.gd:590` 特殊名单・`scripts/game_main.gd:1132` SMOKE cases・`scripts/validate.gd:41` 闭集表）⇒ 无任何 `_ai_*` 体取它们。另全 12 枚共 12 处「消费」落在 `_smoke_*`／`_r106_*_assert` 探针与 `validate.gd` 校验侧（按 owner 函数名分流・⛔ 计入生产消费）。
- ⑷ 只当裸 tag＝1 枚：contact（`scripts/slug.gd:537` 的 `_physics_process` 与 `scripts/boss.gd:229` 的 `_tick_warden`・两处皆 `take_damage_from` 第三参・⛔ 经 ATTACKS 行）＋策略断言 `scripts/game_main.gd:1213` ⇒ 伤害路径不读该行。
- ⑸ ⇒ 结论：这 12 枚**不是无归属**・其归属在 class 轴（`scripts/validate.gd:41` ATTACK_CLASS_SHAPES 闭集 14 类＝12 通用＋2 Boss 专用・32 枚相位行的 class 有 6 类落在 12 枚上）而不在 id 轴；「无归属」只在 id 轴成立。

## §三 敌→招 的推断落点（能从哪一处推断）
- ⑴ 数据侧零推断源：ENEMIES 行只有 `ai` 与 ai_keep／ai_range／ai_cd／ai_burst／ai_spread 一类行为参数・无 class／shape／tell 字段 ⇒ 从数据推不出招。
- ⑵ 唯一推断源＝`scripts/slug.gd:487` 的 match ai 派发（十个 `_ai_*` 体・首 `scripts/slug.gd:744`–`scripts/slug.gd:746`・末 `scripts/slug.gd:1170`–`scripts/slug.gd:1184`）；逐体现读算如下（own＝体直取 ATTACKS 行的 id・dash 经共用机 `scripts/slug.gd:832` 中转）。
| ai（枚数） | 现读行为 | 可推断的通用招 |
|---|---|---|
| bomber 1 | 直取 ATTACKS 行＋起 tell＋`explode` | blast（唯一真取） |
| leap 3／boss 4 | 同走 `scripts/slug.gd:832` 共用机（boss 另经 `scripts/slug.gd:1186` 发裸弹＋召唤） | dash（经共用机・本体不直取） |
| signature 7 | 走 `scripts/slug.gd:911`–`scripts/slug.gd:963` 起的族机・取的是变量下标 | parry_strike＋break_point（`scripts/slug.gd:327`／`scripts/slug.gd:328` 两枚默认值） |
| chase 13／erratic 2／spitter 3／turret 2 | 只走位；spitter／turret 经 `scripts/slug.gd:736` 发裸弹；接触伤在 `scripts/slug.gd:537` 的 `_physics_process` 走裸 tag | contact（tag・⛔ 经行）・direct／fan（形似而已・无行可取） |
| echo 1／summon 1 | echo 走专表 `scripts/data.gd:826`・summon 只召不攻 | echo／无（皆⛔ 触 ATTACKS 行） |

## §四 两个 linkage 方案（触面・代价・风险・候裁）
| 方案 | 触面 | 代价 | 风险 |
|---|---|---|---|
| A 改数据面（ENEMIES 行补 attack／break_attack） | `scripts/data.gd:6` ENEMIES 37 行＋`scripts/slug.gd` 的 `_ai_*` 体与 `setup` 读取闸 | 低：启动闸零代价（§一 ⑶） | 🔴 高：`scripts/slug.gd:316` 的读取闸只在 signature 分支内跑 ⇒ 非 signature 敌即使有字段也**无人消费**（死字段）；要真生效须改 `_ai_*` 体＝动 scripts＝本票⛔ |
| B 仅 UI 层派生（照 S63 票2② 先例） | 只动 `scripts/menu.gd:1208`–`scripts/menu.gd:1228` 一类展示面 | 低：零新数据（`scripts/menu.gd:1208`–`scripts/menu.gd:1228` 先例＝`scripts/weapons.gd:341`–`scripts/weapons.gd:356` 归属表 14 把×三相 grammar×ATTACKS 取 name） | 🔴 高：小怪侧须另立一张 ai→class 派生表＝第二名册（两套账必漂移・违 ⛔ 新起第二名册）；且器选页 info 串那条先例的注释明写 ⛔ 硬挂无归属的通用招名 ⇒ 落该面须主理人另裁 |

## §五 红线与候裁
- 红线（现读在册・⛔ 越）：S63 裁⑴ ⛔ 硬挂无归属的通用招名／裁⑶ ⛔ 新起 SMOKE 段／裁⑸ ⛔ 动 `production/sprint-52/SPR63_主理人裁定_补词接UI_v1.md:13` 逐字锁；11 段基线 `_tools/_template/leg_common_v2.sh:53`；撞词 3 枚（横扫／破绽／触碰）系常用词；`scripts/validate.gd:41` 闭集与 `scripts/validate.gd:31` 不得改。
- 候裁（本窗⛔ 自裁・四条）：⑴ 走 A 还是 B 还是皆不做（12 枚照旧留白）；⑵ 若走 B・派生表落在哪一面（⛔ 器选页 info 串・须另裁）；⑶ §一 ⑵ 那句更正要不要另立勘误件；⑷ 若走 A・`_ai_*` 体的消费改造是否另票（本票⛔ 动 scripts）。

## §六 边界・写盘
- 不可观测项：⛔ 起引擎跑腿（本令只读）⇒ 「若走 A／B 会怎样」皆未实测・只到静态现读为止；`Data.ENEMIES.size()` 等运行期印数未取（启动自检会印・本窗不跑）。终盘＝`scripts/`／`resources/`／冻结参照集／BOARD／v7 零字节写・未 commit／push・未起引擎・额度⑲ 起窗 1／返工 0（限 2）・⛔ 判收（判收权在主理人）・面号见回电。
