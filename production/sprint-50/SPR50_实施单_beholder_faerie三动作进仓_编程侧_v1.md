# SPR50・实施单・beholder＋faerie 三动作进仓（6 枚 8 格条带）（编程侧）・v1（主理人・12-18）

- 依据＝判收 PASS：beholder combo（T104 终面 `e5669d28`）／attack（T106 终面 `e4856ee8`）／skill（T107 终面 `9287759f`）；faerie combo（T108 终面 `bd3ec597`）／attack（T109 终面 `24dd037a`）／skill（T110 终面 `6ed2b5a2`）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。
- 序：T015（slime 三动作进仓・png 90→93）落完即本票。

## 一・素材（6 枚 8 格条带・cells 逐格 hstack 行主序 → 512×64 RGBA）

源＝`_tools/spr42_gemini_inbox/ailine/<case>/cells/`（各 q1..q8 64×64）：

| 动作 | 源 case | 目标 | 逐格 md5-8（q1→q8） |
|---|---|---|---|
| beholder combo | `s50_beholder_combo1` | `resources/texture/monsters/beholder_combo.png` | e803f0b8 4cbca86a dbcec34d 17e083d7 e0a81251 fbff9a4c 019df130 6fc30492 |
| beholder attack | `s50_beholder_attack1` | `resources/texture/monsters/beholder_attack.png` | bbdbf39b 90cba440 0e7a2e67 c88f8453 e88b930a 4fe96949 b398c7ea f2c8e395 |
| beholder skill | `s50_beholder_skill1` | `resources/texture/monsters/beholder_skill.png` | 54771928 ec3f701f 4c63ef3a f5ee5bd2 e5d57af4 c18eb903 29dda737 bf48fad7 |
| faerie combo | `s50_faerie_combo1` | `resources/texture/monsters/faerie_combo.png` | d9c1083f 16439b5e 79e1d25b a6efdbfd c9ecfba4 92311e7a ff951171 a39548ac |
| faerie attack | `s50_faerie_attack1` | `resources/texture/monsters/faerie_attack.png` | 86231665 354b1ec5 a34017a5 cfd3e656 c66097c1 26506f75 b4be0693 916d1969 |
| faerie skill | `s50_faerie_skill1` | `resources/texture/monsters/faerie_skill.png` | 0714d275 74309e1c 259f8a6b 726d2957 78f1ee06 85492c22 2cf398b0 6601b23e |

- 拼法照 ogre／minotaur／slime 先例：行主序 hstack → 512×64 RGBA；`--import` 6 枚边车。
- png 93→**99**（T015 落 93 后）；remains 3 不动。
- ⛔ 动其它家任何件・⛔ 重编码／改像素。
- 本票只落素材（assets.gd 三动作槽通用，两家自动接上）。

## 二・期望

- 6 枚条带 512×64 RGBA；逐格 md5 对表 48/48 符；`--import` rc=0、6 枚 `.import` 边车在盘。
- 全套件无新增红：`[ERR]`=0・problems=0・E1 指纹 `a67ff557` 不漂・九段 checked==declared。
- 变面白名单（按现读报）：ATTACH png 93→99；若探针因新 6 png 计数变而红 ⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我刷冻结表＋push（⛔ 你动冻结表／git）。

## 三・收口

- 本票落完 ⇒ 五家（ogre／minotaur／slime／beholder／faerie）三动作素材全部进仓（ogre 3＋minotaur 3＋slime 3＋beholder 3＋faerie 3＝15 枚 + ogre 3）。
