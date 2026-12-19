# SPR51・实施单・ogre_skill 替换进仓（粉染修后 8 格）（编程侧）・v1（主理人・12-19）

- 依据：美术窗三动作自查发现 ogre_skill 5–8 格亮品红碎斑（135 px）；我裁修（T023）→ 美术窗修件（rebuilt 147 px・三阈复扫 0）→ 我裁甲（余暗品红＝地面冲击 VFX 本体）→ 本票替换进仓。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**（令＝下一封电）。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・替换一枚（512×64 RGBA・替换非新增）

| 目标 | 现面 | 源 |
|---|---|---|
| `resources/texture/monsters/ogre_skill.png` | `3dd89d18` | cells `_tools/spr42_gemini_inbox/ailine/s50_skill1/cells/ogre_skill_q1..q8_64.png` 行主序 hstack |

- 逐格 md5-8（q1→q8）：c0ef6813 2b35bad4 eb8afe74 d60d99da df42812a 2bd1e4d6 8c9ca3fc 2402b72b
- 改前先备旧一枚（㊓）。`--import` 刷新该枚边车；png 99 不变・remains 3 不动。
- ⛔ 动 `ogre_attack.png`（a91343fe）／`ogre_combo.png`（2362dd87）／其它家任何件・⛔ 重编码／改像素。

## 二・期望

- 新 ogre_skill.png 512×64；逐格 8/8 与 cells 字节等（回切自证）；`--import` rc=0。
- 全套件无新增红：`[ERR]`=0・problems=0・E1 指纹 `a67ff557` 不漂・九段 checked==declared・ATTACH png=99。
- 若探针因 ogre_skill 换代而对不上 ⇒ **停报我**（⛔ 自改断言）。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我刷冻结表＋commit＋push（冻结表只含 scripts → 预计不动，仍现读 39/39 核）。
