# SPR50・实施单・slime 三动作进仓（combo／attack／skill）（编程侧）・v1（主理人・12-18）

- 依据＝三动作判收 PASS：combo 终面 summary `e6a2baa9`（T101 重锚）／attack 终面 `aa44a10c`（T102 正形・band v2）／skill 终面 `63011f7f`（T105 重锚，§H573）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・素材（3 枚 8 格条带・cells 逐格 hstack 行主序 → 512×64 RGBA）

源＝`_tools/spr42_gemini_inbox/ailine/<case>/cells/`（各 q1..q8 64×64）：

| 动作 | 源 case | 目标 | 逐格 md5-8（q1→q8） |
|---|---|---|---|
| combo | `s50_slime_combo1` | `resources/texture/monsters/slime_combo.png` | c48708fe eb538146 2ba981b6 3caf0540 cdd0b5a1 97f108e7 3ccc063b 2035083e |
| attack | `s50_slime_attack1` | `resources/texture/monsters/slime_attack.png` | 2f872d4c 1dba02fe 0b8ec7df 6ba4a38b bfbcf44a a078bd36 91606ad9 fc0e412e |
| skill | `s50_slime_skill1` | `resources/texture/monsters/slime_skill.png` | a2ae61f6 710d0ef9 53a91281 19ad25a1 5deb6435 7592266f bd7600f0 3dc50e92 |

- 拼法照 ogre／minotaur 先例：行主序 hstack → 512×64 RGBA；`--import` 三枚边车。
- png 90→**93**（T005 落 90 后）；remains 3 不动。
- ⛔ 动其它家任何件・⛔ 重编码／改像素。
- 本票只落素材（assets.gd 三动作槽已通用，slime 家自动接上）。

## 二・期望

- 3 枚条带 512×64 RGBA；逐格 md5 对表 24/24 符；`--import` rc=0、3 枚 `.import` 边车在盘。
- 全套件（同 env 族）无新增红：`[ERR]`=0・problems=0・E1 指纹 `a67ff557` 不漂・九段 checked==declared。
- 变面白名单（按现读报）：ATTACH png 90→93；若探针因新 3 png 计数变而红 ⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我刷冻结表＋push（⛔ 你动冻结表／git）。

## 三・序

- T005（minotaur 三动作进仓）落完即本票；beholder／faerie 三动作到齐另票。
