# SPR50・实施单・minotaur 三动作进仓（combo／attack／skill）（编程侧）・v1（主理人・12-18 22:18）

- 依据＝三动作判收 PASS：combo 终面 summary `b83e2271`（T97 重锚）／attack 终面 `a40b3d5d`（T99 正形）／skill 终面 `094d24f8`（T100 v2 修链重锚，§H545）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・素材（3 枚 8 格条带・cells 逐格 hstack 行主序 → 512×64 RGBA）

源＝`_tools/spr42_gemini_inbox/ailine/<case>/cells/`（各 q1..q8 64×64）：

| 动作 | 源 case | 目标 | 逐格 md5-8（q1→q8） |
|---|---|---|---|
| combo | `s50_minotaur_combo1` | `resources/texture/monsters/minotaur_combo.png` | 2400d35a eea57adb 0991032a fb9def3a 534b322b b5a3bde1 954b7b65 00c82c11 |
| attack | `s50_minotaur_attack1` | `resources/texture/monsters/minotaur_attack.png` | 77c0e17d e64bc724 80614349 2e982d02 281836f2 7ea63c39 3adab690 e95fc7ff |
| skill | `s50_minotaur_skill1` | `resources/texture/monsters/minotaur_skill.png` | 7653d780 84f0c8e9 03c82b66 d1c3e29e 5bdd6fad 12ffa170 e1ec72b2 b51d1fbd |

- 拼法照 ogre 先例（`SPR50_实施单_三动作首件_进仓接线_编程侧_v1.md`）：行主序 hstack → 512×64；`--import` 三枚边车。
- png 87→**90**；remains 3 不动。
- ⛔ 动其它家任何件（ogre 三枚／knight 五枚／其余 64 代件）・⛔ 重编码／改像素（逐字节取 cells）。
- 本票只落素材（接线＝`assets.gd` 槽已通用：`for act in ["attack","combo","skill"]` 读 `<fam>_act.png`，minotaur 家自动接上；若现读发现并非通用 ⇒ 停报我）。

## 二・期望

- 3 枚条带 512×64 RGBA；逐格 md5 对表 24/24 符；`--import` rc=0、3 枚 `.import` 边车在盘。
- 全套件（同 env 族）无新增红：`[ERR]`=0・problems=0・E1 指纹 `a67ff557` 不漂・九段 checked==declared。
- 变面白名单（按现读报）：ATTACH png 87→90；若 SMOKE-HURT／ATTACH／DIE 等探针因新 3 png 计数变而红 ⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我刷冻结表＋push（⛔ 你动冻结表／git）。

## 三・序

- 与留痕层机检腿票（`SPR50_实施单_留痕层档位定义与机检腿_v1.md`）各自独立成趟；先后你自定（同批两趟）。
