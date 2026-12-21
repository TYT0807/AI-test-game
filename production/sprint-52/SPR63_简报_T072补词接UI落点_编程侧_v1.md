# SPR63・简报・T072 补词接 UI（① 图鉴增益行＋② 器选页 info 串）・编程侧

- 票＝S63 **票2・T072**（依 `production/sprint-52/SPR63_主理人裁定_补词接UI_v1.md`＝面 **5ac1d803**・commit **1fbf928**＝本腿基线 HEAD・票面现读 **d2bd83a6**）。
- 改面**一枚**＝`scripts/menu.gd`・新面 **897caa0b**（32 字 `897caa0b8e655eceef6b9d3fcc09b24a`）・冻结表二十七取所记改前 `e2cf2958417c8b4eb64e5463f5939283`・`git diff --numstat`＝**34 增／0 删**・行枚 **1238→1272**（⛔ 回改在册行＝零删行是硬证）。
- 额度⑲ 申报＝**起窗 1 趟额度腿**（标准 ENVBASE・RULER=9000／WALL=1080s）＋**短趟 2 次**（编译闸 59,354B・器选页 58,965B・皆 RULERC=300／WALLC=300・⛔ 跑尺口径依在册 T045 §〇f／T056／T059／T060）。🔴 **待裁**＝器选页短趟是母本 T060 没有的新短趟类，若主窗判它**亦占**额度⑲，则本腿实占 2／限 1 已超——我方 ⛔ 自认合规，请一句裁。返工：⛔ 引擎趟（静态尺自纠 3 次・见 §二）・纯 shell＋只读。
- 洁净：⛔ commit／push／动 index／刷冻结表（判收后二十八取在主窗）・⛔ 裸跑（三趟各过实例闸・guard 面 **51cb89e3** 未漂・各趟 `godot 匹配行=0` 放行）・⛔ 叠跑・⛔ 覆写旧 log（TAG=t1・DRY 预检另落 TAG=dry1）・冻结表 **d68418b5** 未漂・`md5sum -c`＝**OK=38／FAILED=1**・FAILED 恰＝`scripts/menu.gd`・`git status --porcelain`＝**两行**＝` M scripts/menu.gd` ＋ 本简报自身（`??`・T069 简报已随 69c5661 上盘・不再未跟踪）。
- 本件面号**不落散文**（写进去就自漂＝G8 反例）・请现读 `production/sprint-52/SPR63_简报_T072补词接UI落点_编程侧_v1.md`。

## 一、落点与形制（两处・零新数据・零新段）
| 候 | 落点（现读行号・本刀现读） | 形制 | 源 |
|---|---|---|---|
| ① 图鉴增益行 | `_build_codex` 内・独立「发现度」行之下（`scripts/menu.gd:493` 注块・`scripts/menu.gd:506` 落码）・`Label.new` 枚 **5→6**（恰 +1） | 新前缀词族 **「已得增益 · 」**＋名以「／」连・仅列已达成档 | `Game.codex_boons()` 键序 × `Data.CODEX_BOONS` 的 `name`（现读名＝识敌／拾遗／历境／破关＝票面 §一 逐字合） |
| ② 器选页 info 串 | `_add_weapon_pick_row` 内・`· %s 专属` 那行之后尾接（`scripts/menu.gd:1228` 落码）・`row.add_child` 枚 **5→5**／`Label.new` 枚 **3→3** | `info += " · 本组招 " ＋ …`（尾接文本・⛔ 新行・⛔ 新 Label） | `Weapons.BOSS_WEAPON`（现读 **14 把**・去重 boss＝prism_warden／pyrothalassian／third_boss）→ `Data.BOSS_PHASE_GRAMMARS` 三相 `sequence ∪ declaration` 去重 → `Data.ATTACKS[*].name` |

- 母本形制＝S60 同批深渊十档名（`scripts/hud.gd:916`・取 name 字段兜底）・⛔ 手抄名（menu.gd 内 57 枚在册显示名做字面比对＝**零命中**）・⛔ 新 kind／⛔ 起第 7 段／⛔ 调 `mark_codex`／⛔ 写 `Game.codex[`／⛔ 评价词（建议／最优／优先／划算）＝新增 34 行内**零命中**。
- 覆盖＝**32/44**（w10／p11／t11・去重后合计恰 32）・12 枚通用与玩家反制 id **一枚不接**（裁⑴ 留白）・非 Boss 归属的 **15/29** 把器选行无尾接（静态推演）。

## 二、静态自证件（⛔ 跑引擎・`_tools/spr63/t072_static.py`＝面 **ccd0d95d**・13,058B・真 LF 266・CR=0）
- 出形＝**18 条判据行**（S1…S18・S5 双枚）＋**7 投负控行**（N1…N7）＋1 枚机读行 `STATIC|DEFS|n=29`・末行 `STATIC|VERDICT|红=0・负控漏抓=0・共 26 查・基线 HEAD=1fbf928`・rc=0。
- 判据要点：改动文件枚恰 1／删行恰 0／新行内 ⛔ 含锁字「发现度 · 」（注释行另计）・`menu.gd` 内 `"发现度 · ` 字面枚 **1→1**（player.gd:3267/3268 逐字锁面未扩）・新词族「已得增益 · 」「本组招 」HEAD 枚=0→盘上恰 1 枚字面行（`menu.gd:506`／`menu.gd:1228`）・全 `scripts/` 的 `[SMOKE-` print 点枚 **359→359** 且段名集合逐字等（⛔ 新起段＝裁⑶）・`_build_weapon_pick` 函数体与 HEAD **逐字等**（在册印面 `page rows=%d usable=%d current=%s` 未动）・`CODEX_BOONS` 键序即取名口・分母仍单源 `Data.CODEX_BOONS.size()`。
- 🔴 **刀痕如实留**＝首跑自红 **3 枚**，全是我这把尺自己的缺陷，⛔ 一条按“改判据凑绿”处置：S9 把印面 print 锁在 `_add_weapon_pick_row` 体内（实际在调用者 `_build_weapon_pick`・`scripts/menu.gd:1180`）⇒ 改成整文件枚＋函数体逐字等（比原口径更强）；S14 用裸子串（`fan/ring/dash/field` 命中 `p1_tide_fan`／`t1_void_ring`／`t1_sink_dash`／`p2_scald_field`）＝**G7 反例**・改精确集合命中并把假阳样本打进输出行；S15 取窗口 900 字节漏进下一块 `OATH_CONDITIONS`（多读 4 枚誓约名）⇒ 改按 `const` 块切。三处都是**收紧**，⛔ 放宽。
- 负控（G2）＝锁字起头的新 Label／注释提锁字／多一枚 `[SMOKE-ZZTEST]` 段名／器选页多接一行（rows 计数 (5,3)→(6,4)）／通用 id「sweep」混进归属集／注释剔字面／DEFS 键枚多一枚——7 投全抓住（漏抓＝本件空心＝整件作废）。

## 三、额度腿实测（`_tools/spr63/logs/SPR63T72__t1.log`＝面 **29ffc173**・117,636B・LF 902・driver **943a5106**・134 行）
- 腿件 `_tools/spr63/leg_t072.sh`＝面 **c780d95c**・20,856B・真 LF 295・CR=0・`bash -n` OK・`DRY=1 TAG=dry1` 预检先跑一遍全过・实跑 **rc=0／VERDICT 绿／硬红枚=0**。
- 尺＝**`leg_common_v2.sh`（面 a551cc9d）**（依 53428bb 裁⑦ 新腿用 v2）・钉区起程／收口各现读一次全合：v2 `a551cc9d`・guard `51cb89e3`・LEG46 `b31b6b06`・LEG51 `a08e9d4e`・BASE1 `65d1f926`・冻结 `d68418b5`・裁定 `5ac1d803`・票面 `d2bd83a6`・静态件 `ccd0d95d`（收口＝起程・⛔ 腿内自改尺）。
- 游戏侧（起工令原文四项）＝E1 双路 **a67ff557／a67ff557 同值且不漂**・`validate problems=0`・零族 **^[ERR]=0／ok=false=0／^[WARNING]=0**・done **11 段全绿**（逐段对 BASE1 现读 checked／declared 全等・failed=0・含 HITCIRCLE 6/6・BOSSGRAM 18/18・ATTACH png=99 ids=37・DIE 19/19・CELL 8/8・START-BUFFER 15/15）。
- 引擎侧（v2 §十一・🔴 与游戏侧四门同硬・⛔ 独跑）＝三趟（额度腿／编译闸／器选页）`lg_engine_chk` **rc=0・红=0**・双路（python 分类 ⇄ grep 族总减命中）同值・白名单命中全吃在册四条式・未动 `LG_FAIL0`。
- 族账＝DET 桶 **495→495（+0）**・逐族 21 项差全 0（含 `[SMOKE-WPICK]` **2→2**＝只多一条在册函数内的文本、⛔ 新印面）・OTHER **21→21（+0）**・RUN 桶 **363→360（−3）**（`[SMOKE]`−19／`[SMOKE-STALL]`+33／`[SMOKE-DOOR]`−16／`[SMOKE-NAV]`−8／`[SMOKE-E]`+7／`[SMOKE-P]`+1＝负载漂・与 BASE1 对读归因・⛔ 判据）・G9 退出账**枚=0（只报不判）**。

## 四、② 的现跑面与射程（⛔ 额度腿不建器选页＝在册钩子）
- 在册 ENVBASE 趟**从不**建器选页（BASE1 与本腿 log 皆无 `page rows=` 行・只有 `[SMOKE-WPICK] start_weapon=` 2 枚）；`show_page("weapon_pick")` 只在 `scripts/menu.gd:1261` 的「设为起手」按钮路径上＝headless 到不了。⇒ ② 由**器选页短趟** exercised＝在册 ENVBASE ＋ `SMOKE_MENU=1 SMOKE_MENU_PAGE=weapon_pick`（`scripts/menu.gd:68-72` 在册钩子・⛔ 新起段＝裁⑶・⛔ 自创 env：〇b 已断言在册 ENVBASE 内无 `SMOKE_MENU`）。
- 实测（log 面 **7ebbd5b4**）＝rc=0・四关键字（`SCRIPT ERROR`／`Parse Error`／`Compile Error`／`Failed to load`）**全 0**・`^[ERR]=0`・引擎族红=0・在册印面 **`[SMOKE-WPICK] page rows=29 usable=29 current=zhushan`**・`rows=29` 与静态件机读的 `Weapons.DEFS` 顶层键枚 **29** 相等＝**rows 枚未因尾接文本而变**（S8 的运行时旁证）。
- **射程止于此**＝招名文本本身**零渲染断言**（在册亦无・票面 §一 已报「接与不接今天都无牙」）・⛔ 本腿主张「玩家看到了招名」。静态推演样本（⛔ 当渲染证）：`黑泥栓（third_boss）` → `… · 本组招 渊视／虚环弹／沉渊冲／合扇／…`・尾接长度 **35～40 字**（14 把全测）。
- 🔴 **一条设计风险请主窗裁**＝`desc_l` 是 `custom_minimum_size=(280,0)` ＋ `AUTOWRAP_WORD_SMART`（`scripts/menu.gd:1234-1235`・在册未动）⇒ 尾接后该 14 把的行**文字换行变高**（行枚仍 29・ScrollContainer 内可滚），⛔ 我在此自加截断／折叠／tooltip；若要收成「本相 N 枚 ＋ 展开」另立票。

## 五、① 的现跑面（在册 S24 块自带 teeth）
- 额度腿内 `Game.main.menu.show_page("codex")` 被 player.gd 真调 **9 次**（`scripts/player.gd:3204…3294`）・印面 `[SMOKE-CODEX-BOON]` **11 枚** ⇒ ① 的 Label 每趟都真构建。
- 在册逐字锁未被波及＝本腿 log 内 **`[ERR] streak` 行枚=0**（`player.gd:3267/3268` 的「发现度 · 1/4 档」／「2/4 档」・`:3295` 空判「0 达成 → 不创建」・`:3290` `Game.codex` 深拷贝逐字比・`:3297` 评价词逐 Label 扫・`_scan_codex_label` 取首个前缀匹配＝新前缀「已得增益 · 」不撞）＋零族 `^[ERR]=0`・引擎族红=0。⚠ 这些是**在册断言没被我改坏**，⛔ 读作「① 显示正确」——① 的显示面同样零渲染断言。

## 六、写盘点与候处
- 写盘＝`scripts/menu.gd`（生产码・唯一）＋`production/sprint-52/` 本简报＋`_tools/spr63/`（腿件／静态件／`logs/` 十二枚＝t1 九枚＋dry1 预检三枚・另有首跑草稿 `t072_static_run1.txt` 已删／`appdata/` 沙箱）・⚠ `_tools/` 系 gitignored（`.gitignore:6`）⇒ 只读性以本条写点清单自证・⛔ 拿 `git status` 当 `_tools/` 的证据。
- 顺令一件（⛔ 越票自查到、已得明令）＝依 commit **69c5661** 核验件 §表「README 第一步示例段换 v2 ＝ **准**（一行字・⛔ 动 v1 描述段）」，已把 `_tools/_template/README.md` 第 31 行示例改 `. "$PROJ/_tools/_template/leg_common_v2.sh"`・新面 **039ba9ee**（9,642B・真 LF 142・CR=0・⛔ v1 描述段与 §自测段四条 `leg_common.sh` 提及一律未动）⇒ 请随并票**重钉 README 面**（旧 `2c77b3ea` 自此作废）。我 ⛔ 回改已判收的 T069 简报（`e41b79b3`）去记这一行，改在此处报。
- 候处＝⑴ 器选页短趟的额度⑲ 归类（见抬头 🔴）；⑵ 行高换行是否要收成折叠（§四 末条）；⑶ 12 枚通用招名的 linkage 是否另立票；⑷ 若主窗要像素证据＝须先裁可否立渲染断言（触 11 段基准・现读在册腿件数见票面 §三）；⑸ 冻结表二十八取与 commit／push 均在主窗・我方 ⛔ 触碰。
- ⛔ 本件自宣通过＝以上全是**实测数与射程声明**，判收权在主窗（`b3c66b12-5d11-5b60-ad3e-12e36661b632`）。
