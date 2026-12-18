# SPR50・实施单・三动作首件进仓（combo/attack/skill）＋Boss 参考留档（编程侧）・v1（主理人・12-18 §H507）

- 依据＝§H496／§H497 判收（combo T90／attack T94／skill T95）＋§H483 终面表（d7a3955f）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・⛔ 未获电令不得动工。
- 额度⑲：起窗 1／返工 2。

## 一・素材（3 枚 8 格条带・从 cells 逐格 hstack 行主序・512×64）

- 源＝`_tools/spr42_gemini_inbox/ailine/{s50_combo1,s50_attack1,s50_skill1}/cells/`（各 q1..q8 64×64）；拼成 512×64 单行条带→ 逐格核 md5 对终面表（d7a3955f）。
- 目标：`resources/texture/monsters/ogre_combo.png`／`ogre_attack.png`／`ogre_skill.png`＋`--import` 边车。png 84→**87**。
- **接线另票**（本票只落素材）——`monster_frames` 现只注册 walk/idle/die/hurt 四槽；attack/combo/skill 的播放入口（`slug.gd` 触发面）未设计，待设计票。

## 二・Boss 参考三件（留档・⛔ resources）

- prism T84 `2a1ec6a9`／molten T87 `439ad822`／abyss T89 `dc6ebc73`（1024×1536）→ `production/sprint-50/boss_ref/`（文档区留档依据＋路径表）・⛔ 进 `resources/`（参考不改 SPR41 正典，§H464③）。

## 三・期望

- 3 枚条带 512×64・逐格 md5 对终面表 24/24 符；`--import` rc=0；全套件无新增红（[ERR]=0・problems=0・E1 指纹不漂）；**若 ATTACH/png 计数类探针因新 3 png 而红 ⇒ 停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数→我独验→判收→我刷冻结表＋push。
