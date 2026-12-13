# F5 帧数档归并（特效侧并入票E clips 同口径・现算于盘）

## 0 与票E 的对账（两条独立路线必须同数）

| 项 | F5（class 114 `SpriteAnimPackage`） | 票E（class 74／struct 逐 clip） |
|---|---|---|
| 动作包物件数 | 491 | 491 |
| clip 总数 | 4773 | 4773（jsonl 4773 行） |
| 按 unit 名 join | 491 个 unit・其中条数一致 491（100.0%） | — |

- 只在 F5 出现：无・只在票E 出现：无

## 1 两条不同的「帧数」轴（别混）

| 轴 | 计什么 | n | p10 | p50 | p90 | max |
|---|---|---|---|---|---|---|
| unit 侧・每动作包几条 clip | `SpriteAnimPackage._c106` 长度 | 491 | 4 | 8 | 16 | 30 |
| unit 侧・每条 clip 几帧（票E） | `n_frames` | 4773 | 4 | 8 | 14 | 96 |
| **特效侧・每个序列帧组件几帧** | `SpriteFrameAnim.spriteArray` 长度 | 313 | 1 | 6 | 14 | 57 |
| 特效侧・每秒几帧 | `SpriteFrameAnim.speed`（步 6 判读＝float）・16 个值 | 313 | 12.0 | 12.0 | 17.0 | 36.0 |

## 2 同一把尺子的五档（票E §2 档界原样）

| 档 | unit clip 帧数 | 特效 spriteArray 帧数 | unit 每包 clip 条数 |
|---|---|---|---|
| 微≤3 | 404（8.5%） | 62（19.8%） | 40（8.1%） |
| 短4-6 | 1579（33.1%） | 97（31.0%） | 58（11.8%） |
| 中7-12 | 2013（42.2%） | 112（35.8%） | 265（54.0%） |
| 长13-24 | 717（15.0%） | 21（6.7%） | 121（24.6%） |
| 极长25+ | 60（1.3%） | 21（6.7%） | 7（1.4%） |

- 特效侧帧数 ≥ unit 侧 clip 帧数中位（8）的占比 **47.6%**。
- `speed` 取值分布：12.0×232、15.0×18、16.0×14、24.0×8、8.0×7、10.0×7、32.0×6、36.0×5、18.0×4、17.0×4、30.0×2、20.0×2
- `runningType` 取值分布：0×192、1×97、3×21、2×3

## 3 逐组驱动类矩阵（册数×MonoScript 名录・要求③的分工面）

| group | 册 | MB | 粒子物件 | Sprite 物件 | 含驱动类的册数 |
|---|---|---|---|---|---|
| `graphiceffectgroup` | 2814 | 277.8 | 11388 | 89552 | GraphicEffect×2390、LevelRootScaleTool×742、RandomPickGameObject×141、GrabOpaqueTexture×108、SpriteFrameAnim×97、CompositeGraphicEffect×39 |
| `skillreleasegroup` | 569 | 40.0 | 1610 | 13519 | SpriteFrameAnim×86、LevelRootScaleTool×58、GraphicEffect×22、TransformShadow×17、GrabOpaqueTexture×12、RandomPickGameObject×8 |
| `graphiceffecttextureseparatelygroup` | 252 | 28.1 | 0 | 16401 | — |
| `charactereffectgroup` | 156 | 2.8 | 249 | 352 | NetworkSprite×24、SpriteFrameAnim×21、TransformShadow×11、GraphicEffect×1 |
| `buffprefabgroup` | 148 | 4.6 | 155 | 1171 | SpriteFrameAnim×6、LevelRootScaleTool×3、GraphicEffect×2、RandomPickGameObject×1、GrabOpaqueTexture×1、NetworkSprite×1 |
| `battletexteffectgroup` | 1 | 0.1 | 2 | 0 | — |
| `commoneffectspritesgroup` | 1 | 0.1 | 0 | 114 | — |
| `curseprefabgroup` | 1 | 0.0 | 0 | 0 | — |
| `meleffectprefabgroup` | 1 | 0.0 | 1 | 1 | — |

## 4 SpriteFrameAnim 逐组档位

| group | 组件数 | 帧数 p10/p50/p90/max | speed p50/max |
|---|---|---|---|
| `graphiceffectgroup` | 146 | 3/8/25/57 | 12.0/24.0 |
| `skillreleasegroup` | 132 | 0/6/14/39 | 12.0/36.0 |
| `charactereffectgroup` | 26 | 5/6/10/13 | 12.0/24.0 |
| `buffprefabgroup` | 9 | 0/6/6/14 | 12.0/12.0 |

