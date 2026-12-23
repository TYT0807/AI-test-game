# SPR88・票1・玩法说明.md 现盘同步差异表（蒸馏窗・只读票面）・v1

- 收＝`production/sprint-52/SPR88_主理人令_玩法说明同步与清账小票_v1.md`（未入库・作者现读）。
- 现读基＝HEAD `ec1d9d6`・落盘前 `git status --porcelain=-z`＝1 枚＝主理人令件本身（非本窗产物）・`git status --porcelain=-z scripts resources`＝0 枚。
- 写点清单（只读性以此自证・`_tools/` 系 gitignored・⛔ 拿 git status 当 _tools 的证据）＝⑴ 本件；⑵ `_tools/spr88/s88_q1_face_selfcheck.py`（只读自核脚本・不落任何盘面正典）；⑶ 本日志 `_tools/spr88/s88_q1_run_log.txt`。同目录无另窗件・本窗未碰他件・⛔ 动 `玩法说明.md`。
- 引用口径（本窗新立・候裁⑴）＝表内「原句」栏一律以 `≪…≫` 包裹・系逐字取自 `玩法说明.md` 的**子串**（⛔ 整行誊写）・故 `≪…≫` 之内允许出现正文禁用的全角逗号与顿号；`≪…≫` 之外本窗散文仍守 ⛔ 半角双引号／⛔ 全角逗号／⛔ 顿号。行号栏写 `—` 者＝令中点名而文中查无对应原句（详见 §二·补）。
- 面值来源＝盘上数值全部为本窗本轮现读命令（grep -n／sed -n／python 只读）所得・⛔ 转录任何报数或旧快照；本件另经只读自核脚本逐针验（结果见 §七 末行）。
- 额度⑲＝起窗 1・返工 1（首落盘面经自核脚本读出 10 枚原句不合与 4 处禁符・已在盘订正）・限 2；⛔ 自裁・⛔ 判收。

## 一・总判：这份说明停在哪儿

- 面号现读钉＝`玩法说明.md` md5-8 `4b61b80d`・386 行・CRLF 0・tracked・末次改动 `e708452`（2026-12-20）・`git show --numstat` 现读 1 增 1 删。
- 自述已漂＝L1 `≪玩法说明（Sprint 19 收官版）≫`・L5 `≪本文覆盖至 **Sprint 19 收官**≫` 且同句自称「分四节」；现读顶级节 `^## Sprint ` 命中 6 枚＝L191／L263／L291／L314／L344／L365 ⇒ 首行自述与本文结构当场互不相容。
- 工程状态段亦伪＝L261 写 `≪33 个 GDScript 脚本≫` 与 `≪33/33 校验通过≫`・L287／L310／L342／L358／L385 五处写 `≪34≫`；现读 `scripts/*.gd`＝39 枚・`production/sprint-21/SPR21-FROZEN.md5`＝39 行・md5-8 `7c6572a2`（四十八取・39/39）・`production/sprint-7/SPR7-FROZEN-4.md5`＝34 行 ⇒ 文档所引冻结清单连自己那份的行数都不合（L385 写 `≪34/34≫`・实 39）。
- 反证（照旧为真・⛔ 改）＝`project.godot` 现读 `config/features` 含 4.7・渲染器仍 gl_compatibility・主场景仍单枚；L375 深渊 `≪最高 t10≫` 与 L377 `≪t10 合计血量 ×2.0 / 移速 ×1.5 / 伤害 ×1.7≫` 与 `scripts/data.gd:996` 逐字合（见 §二 ⑪）。
- 它能安静漂到 S19 的机制原因＝§五 ⑵（钉死面号而无真值闸）。

## 二・数值与机制差异表

| # | 行号 | 原句（逐字子串） | 现状（盘上现读） | 建议改句 |
|---|---|---|---|---|
| ① | 19 | `≪6 秒无限弹匣，冷却 22 秒≫` | `scripts/player.gd:21` `const SKILL_CD := 14.0`・`scripts/player.gd:22` `const SKILL_DUR := 6.0`；`scripts/player.gd:1109`–`:1112` 两条注释＝SPR44 裁-141「弹幕侧不再有弹匣」・裁-169「技能期间蓝耗为 0」 | 冷却 22 → **14 秒**；「无限弹匣」整语作废・改「技能 6 秒内灵光零耗」 |
| ② | 28 | `≪层数无上限≫` | `scripts/game_main.gd:62` `const CAMPAIGN_FLOORS := 12` | 主线 12 层封顶・深渊／无尽另计；「无上限」须限定为非主线 |
| ③ | 32 | `≪**弹药荒**（弹匣减半）≫` | 灾祸四键现读＝frail／frenzy／scarce_ling／scarce_ore（`scripts/game_main.gd:2244`）・文案现名含「灵光枯竭」（`scripts/game_main.gd:2281`–`:2282`） | 第四枚名与口径按现读改・⛔ 保留「弹药荒／弹匣减半」旧名（键↔文案逐枚配对本窗未坐实・见 §六） |
| ④ | 32 | `≪**虚弱**（生命上限 -20%）≫` | 基线 `_calamity_frail_ratio := 0.2`（`scripts/game_main.gd:201`）・按主题变档（`scripts/game_main.gd:2255` 一带）・文案按实值现印 | 补一句「-20% 为基线・随主题变档且 HUD 印实值」 |
| ⑤ | 44 | `≪内含大宝箱 + 遗物 + 一把残响≫` | 秘密房掉落现读 `drop_pickup` 第三枚传参 diamond 数量 8（`scripts/game_main.gd:5105`） | 「一把残响」→「8 颗残响」 |
| ⑥ | 91 | `≪六种词缀头顶都有图标≫` | `scripts/data.gd:626` `const AFFIXES` 现读 **7 键**＝swift／armored／volatile／death／ranged／shielded／**mender（治疗）** | 「六种」→「七种」・并补治疗一枚 |
| ⑦ | 102 | `≪升级（14 种，带稀有度）≫` | `scripts/upgrades.gd:4` `const POOL` 现读 **17 条**＝14 条无 meta＋3 条 meta（`scripts/upgrades.gd:21`／`:23`／`:25`） | 标题改「升级（基础 14・全池 17）」 |
| ⑧ | 130 | `≪遗物（10 种）≫` | `scripts/relics.gd:8` `const POOL` 现读 **12 条**＝10 无 meta＋2 meta（`scripts/relics.gd:20`／`:22`） | 改「遗物（基础 10・全池 12）」 |
| ⑨ | 149 | `≪4 武器**永远默认可用**≫` | `scripts/weapons.gd:46`–`:334` `const DEFS` 现读 **29 把**・kind 六族＝projectile／melee／spear／shieldbash／throw／wand | 「4 武器」只在「起手即可用」意义下成立；须另起一节交代 29 把全池与器选页（见 §四 ⑵） |
| ⑩ | 40 | `≪刷一只精英怪（食人魔/盾骑士/牛头人/眼魔），掉遗物≫` | `scripts/data.gd:620`–`:621` 现读有 ELITE_BY_FLOOR 与 ELITE_FALLBACK＝beholder・四枚名单与本句是否逐层相合本窗未比对 | 精英池按盘上现读逐层列（本窗只坐实回退一枚） |
| ⑪ | 375／377 | `≪最高 t10≫`／`≪t10 合计血量 ×2.0 / 移速 ×1.5 / 伤害 ×1.7≫` | `scripts/data.gd:985` `const ABYSS_MAX_TIER := 10`・`scripts/data.gd:996` t10＝渊底 hp 2.00／speed 1.50／dmg 1.70 | 数值**照旧为真**・只补十档专名（探渊…渊底） |
| ⑫ | 381 | `≪三位 Boss 的血量走独立公式，不随深渊档缩放≫` | 🔴 已假：三枚血量式皆乘 `Game.main.abyss_hp_mult`＝`scripts/boss.gd:128`／`scripts/boss2.gd:29`／`scripts/boss3.gd:33`；`scripts/boss.gd:126` 注释自书「Sprint 21 收口批：折入深渊档乘子」；乘子赋值在 `scripts/game_main.gd:2082` | 删该「已知限制」条・或改写成「Boss 血量已折入深渊档乘子」 |
| ⑬ | 157 | `≪28 种敌人共用 8 个 AI 函数≫` | `scripts/data.gd:6`–`:118` `const ENEMIES` 现读 **37 行**；AI 函数枚数本窗未现读数 | 「28 种」→「37 种」・「8 个 AI 函数」须现读后再定（⛔ 凭记忆填） |
| ⑭ | 369 | `≪74 条≫`／`≪敌人 29≫` | `scripts/data.gd:877`–`:966` `const FLAVOR` 现读 **82 条**＝enemies 37／relics 12／suffixes 8／themes 8／bosses 7／shrine 10 | 改 82 条・敌人 37・其余五桶枚数逐字未变 |
| ⑮ | 9 | `≪14 个动作全部可重绑定≫` | `scripts/assets.gd:687` `const ACTION_DEFS` 现读 **19 枚** | 14 → 19・键位说明须补 5 枚 |

## 二·补・令中点名而文中查无原句（两枚）

- 起手朱砂笔 ling_cost 2→1・dmg 1.0→1.5：现读 `scripts/weapons.gd:49` 该键 ling_cost＝1・`scripts/weapons.gd:51` dmg＝1.5・两行旁注各书来源＝SPR77 甲-1 与 SPR87 票1（后者旁注裁定件 `ae513e5`）；但 `玩法说明.md` 现读**无武器数值节**（L149 只声称「4 武器」）⇒ 差异无落点・只能随 §四 ⑵ 的新章一并补写。
- ogre dmg 4→2：现读 `scripts/data.gd:69` ogre 行 dmg＝2・hp 52.0・speed 26.0；`玩法说明.md` 全文「食人魔」仅 L40／L86 两处命中・两处皆无数值格 ⇒ 同上・无原句可订・列此以免被当作漏项。

## 三・名称差异表（原创命名口径）

| # | 行号 | 原句（旧名） | 现读正名 | 落点 |
|---|---|---|---|---|
| ① | 106 | `≪散射弹≫` | 分光 | `scripts/upgrades.gd:7` |
| ② | 106 | `≪炸弹补给≫` | 雷火补给 | `scripts/upgrades.gd:10` |
| ③ | 106 | `≪浮游炮升级≫` | 悬铃调音 | `scripts/upgrades.gd:11` |
| ④ | 106 | `≪弹道加速≫` | 投射轨迹加速 | `scripts/upgrades.gd:14` |
| ⑤ | 107 | `≪淬毒弹头≫` | 淬毒锋镝 | `scripts/upgrades.gd:17` |
| ⑥ | 132 | `≪弹射弹壳≫` | 折影 | `scripts/relics.gd:11` |
| ⑦ | 132 | `≪巨型弹头≫` | 巨魄 | `scripts/relics.gd:13` |
| ⑧ | 132 | `≪加长弹匣≫` | 深膛 | `scripts/relics.gd:14` |
| ⑨ | 132 | `≪双浮游炮≫` | 双悬铃 | `scripts/relics.gd:17` |
| ⑩ | 202 | `≪毒云冻结弹≫` | 毒云凝霜符 | `scripts/data.gd:732` |
| ⑪ | 213 | `≪狙击+拆弹≫` | 点射+破械 | `scripts/data.gd:651` |
| ⑫ | 全篇 | `≪子弹≫` | 光霰 | 文案现读 `scripts/upgrades.gd:5`（光霰伤害 +30%）；`玩法说明.md` 现读「光霰」＝0 命中 |
| ⑬ | 全篇 | `≪炸弹≫` | 雷火 | 文案现读 `scripts/upgrades.gd:10`；`玩法说明.md` 现读「雷火」＝0 命中 |
| ⑭ | — | （盘上现读含混） | `scripts/weapons.gd:188` 的 name 值现读夹英文 token（半 slack 铳）・`scripts/weapons.gd:197` 的 name 值现读用繁体「燼」 | 若按原创命名口径统一须另票裁字・本窗 ⛔ 自裁 |
| ⑮ | 91 | `≪迅捷（+38% 速度）≫`／`≪甲壳（受伤 ×0.62）≫`／`≪远程（每 2.2 秒射一发）≫`／`≪亡语（死亡分裂 2 只幼体）≫` | 四枚数值现读逐字合＝swift speed 1.38／armored taken 0.62／ranged shoot_cd 2.2／death split 2（`scripts/data.gd:626`–`:634`） | **SAME**・只缺第七枚治疗（并 §二 ⑥） |

## 四・欠漏项清单（盘上有・文档零字）

| # | 系统 | 盘上落点（现读） | `玩法说明.md` 现读命中数 |
|---|---|---|---|
| ⑴ | **灵光资源**（每发扣 ling_cost・蓝条・拾取回复） | `scripts/hud.gd:1071` 现印「灵光 %d/%d」・`scripts/pickup.gd:23` `const LING_GAIN := 16.0`・`scripts/pickup.gd:155` 按 LING_GAIN 乘 mult 回蓝・`scripts/weapons.gd:49` 每发吃 ling_cost | 「灵光」＝**0** ⇒ L32 那条灾祸在本文里无从指代 |
| ⑵ | **器（武器）全池与归属** | `scripts/weapons.gd:46`–`:334` DEFS 29 把・`scripts/weapons.gd:349` Boss 掉落专名归属行 | 「器选」＝0・无武器一节 |
| ⑶ | **近战／长矛／盾击／投掷／法杖** 五 kind | 同 DEFS 的 kind 字段现读六族 | 文档只描述投射物玩法 |
| ⑷ | **图鉴 8 枚新敌** | `scripts/data.gd:6`–`:118` 现读新增专名＝借寿鬼／香灰童／斗债鬼／吞声鬼／灰烬匠／镜童／负袋鬼／蔓傀（另现读有巨岩虫／幼体／回响系条目） | 房型表 L38–L47 现读 10 行・敌人节表现读 26 条 |
| ⑸ | **房型 12 类** | `scripts/validate.gd:7` `const KNOWN_ROOM_KINDS` 现读 12 枚（含 answer 与 signature）・`scripts/data.gd:790` `const ROOM_META` 含 super_secret | 房型表现读 10 行・「答案」＝0 命中 |
| ⑹ | **深渊档十档专名** | `scripts/data.gd:986`–`:997` 每档带 name・t1 探渊 1.10/1.05/1.07 至 t10 渊底 | 「深渊」有 5 处命中・但均为乘子说明・无档名表 |
| ⑺ | **印记 9 枚** | `scripts/data.gd:709`–`:718` `const SIGILS` 现读 9 键・专名一律以「印记」结尾 | 「痕阶」＝0 命中・印记节无 9 枚清册 |
| ⑻ | **精英房预算封顶** | `scripts/game_main.gd:5066` 现读把 `_room_budget` 收到 8（f1） | 精英房一节无预算账 |
| ⑼ | **主动遗物 4 枚的 cd／持续** | `scripts/data.gd:725`–`:734` `const ACTIVE_RELICS`＝环绕护盾 9.0／2.5・冲刺闪避 6.0・齐射爆发 12.0・毒云凝霜符 10.0／4.0 | L202 只列名与一枚 10 秒冷却・无逐枚清册 |
| ⑽ | **楼层精英／Boss 分配表** | `scripts/data.gd:620`–`:623` ELITE_BY_FLOOR／ELITE_FALLBACK／BOSS_BY_FLOOR 三表现读在盘 | 文档按「第 N 层 Boss」叙述・未指到表 |

## 五・改稿硬前置与风险

- ⑴ **两枚 md5 钉拦改稿**：`_tools/spr55/leg_t041.sh:98` 的钉面值列表里含 玩法说明.md 对应 4b61b80d・`_tools/spr55/leg_bossgram.sh:69` 另有 DOCWANT 同值；两腿皆「面号不合即红」⇒ 任何改稿必须**同轮**改这两钉・否则回归红。
- ⑵ **无闸看护＝漂移的机制原因**：`_tools/spr38_report_selfaudit.py:23`–`:25` 的 DOCS 名单只有值守报告与交付件・`FROZEN_SITES`（同文件 `:40`）现读指向别处；`_tools` 下顶层 `*.py` 现读对「玩法说明」零命中 ⇒ 这文件被两枚腿**钉死面号**・却没有任何内容真值闸。钉而无核＝它能安静停在 S19 的原因。
- ⑶ **有先例可循**：`_tools/spr40_b/s40_m4_F_register.md:219` 记 玩法说明.md（增 3 删 3）系 S40 文档面同步批 R17／R18 的在册产物；`production/sprint-40` 的 R17 裁定件立「活声称位须同步・历史行不动」doctrine ⇒ 本表按该 doctrine 把差异分成「活声称」（§二／§三）与「历史叙述」（各 `## Sprint …` 段・⛔ 回改）。
- ⑷ **素材声明那句另有一道闸**：`_tools/spr43_audio/bak/AUDIO_GATE_204121.md:71`／`:128` 的 G-A6 要求 L136 `≪全部为本项目原创生成≫` 对每件资产为真；现读 `resources/texture/monsters/` 下 .png 99 枚・其中含 beholder 系 12 枚・真伪须目视＋台账另判・本窗 ⛔ 判。
- ⑸ **一次性重写代价**：本表数值 15＋名称 15＋欠漏 10＝若一次做完等于原地重写整份说明・与 ⛔ 回改已验收件的精神冲突；建议拆「数值与名称订正（活声称位）」＋「新章补写（灵光／器池／房型／深渊档名）」两票。

## 六・未核清单（本窗没现读・⛔ 转录・⛔ 臆断）

- 灾祸四键与四条文案的**逐枚配对**本窗只坐实「灵光枯竭」与 frail 基线两处・scarce_ore 与 frenzy 的现读文案串未逐枚取（§二 ③ 因此只给方向不给改句）。
- `scripts/meta.gd` 的解锁节点数／结晶公式・图鉴被动阈值・圣所 10 条数值・主题 8 种效果・挑战因子 6 种・残响共鸣机制・地窖碎片公式——本窗逐条未取现读面值・只确认其在盘上存在。
- 「敌人血量每层 +55%」（L28）现读未坐实；`mag_cap_mult` 在 `scripts/*.gd` 现读仍有 10 处命中・弹匣退役后是否死字段未判。
- L161–L182 那枚 21 项探针名单与现盘 `SMOKE_*` 环境变量全量差集未清（属另票范畴）。
- `scripts/data.gd` 里 AFFIXES 余四枚专名、SIGILS 九枚全名、ENEMIES 37 行逐行 hp／dmg、AI 函数枚数（§二 ⑬）未逐字上表。

## 七・候裁・边界・自核

- 候裁⑴＝`≪…≫` 逐字引用口径（本窗新立・为使原句栏可放带全角标点的原文而不破正文标点纪律）。
- 候裁⑵＝本票 ⛔ 起渲染刀（主窗指令为「先用 Write 落盘」）・面值以本窗现读命令为证；改以 `_tools/spr88/s88_q1_face_selfcheck.py` 做**只读**逐针验（CR／TAB／禁符・`≪…≫` 逐字合盘・圆括号与反引号配平・表列・指针文件存在与行号上界・绝对路径泄漏）・该脚本不落任何正典面。是否接受此形制候主理人裁。
- 候裁⑶＝改稿拆票方案（§五 ⑸）。
- 候裁⑷＝L136 素材声明是否与改稿并票（§五 ⑷）。
- 候裁⑸＝`scripts/weapons.gd:188`／`:197` 两枚专名含混是否另立勘误票。
- 边界＝本票只读・未动 `玩法说明.md`／`scripts`／`resources`／冻结参照集／BOARD／v7・未 commit／push・未起引擎・未跑腿・⛔ 判收（判收权在主理人）。
- 自核＝本件终面经自核脚本复跑至全绿（面值见 §末行与本窗日志）・首落盘的红项已逐条订正并在额度⑲ 记返工 1。
