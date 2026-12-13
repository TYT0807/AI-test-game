# F5 类面矩阵（现算于 `f5_scan.jsonl`・⛔ 手填）

> 扫描：3943/3943 册・err 0・类名只认 TypeTree root 的 inline 字段（`#id`＝CommonString 索引形态、本包无表可解・以一级字段签名代名）。

## 1 各组形态配比（有该类物件的册数／占比）

| group | 册 | MB | 粒子 | 序列帧Sprite | SpriteRenderer | 贴图 | 材质 | Shader | Mesh | MeshFilter/Renderer | SpriteAtlas | MonoBehaviour |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `graphiceffectgroup` | 2814 | 277.8 | 2561/91.0% | 799/28.4% | 233/8.3% | 1004/35.7% | 1532/54.4% | 164/5.8% | 93 | 62/62 | 531/18.9% | 2702/96.0% |
| `skillreleasegroup` | 569 | 40.0 | 385/67.7% | 208/36.6% | 284/49.9% | 257/45.2% | 370/65.0% | 71/12.5% | 11 | 50/51 | 69/12.1% | 559/98.2% |
| `graphiceffecttextureseparatelygroup` | 252 | 28.1 | 0/0.0% | 220/87.3% | 0/0.0% | 248/98.4% | 2/0.8% | 2/0.8% | 0 | 0/0 | 109/43.3% | 0/0.0% |
| `charactereffectgroup` | 156 | 2.8 | 63/40.4% | 34/21.8% | 71/45.5% | 38/24.4% | 75/48.1% | 2/1.3% | 0 | 5/5 | 1/0.6% | 151/96.8% |
| `buffprefabgroup` | 148 | 4.6 | 71/48.0% | 42/28.4% | 27/18.2% | 45/30.4% | 56/37.8% | 4/2.7% | 0 | 1/2 | 8/5.4% | 145/98.0% |
| `battletexteffectgroup` | 1 | 0.1 | 1/100.0% | 0/0.0% | 1/100.0% | 0/0.0% | 1/100.0% | 1/100.0% | 0 | 0/0 | 0/0.0% | 1/100.0% |
| `commoneffectspritesgroup` | 1 | 0.1 | 0/0.0% | 1/100.0% | 0/0.0% | 1/100.0% | 0/0.0% | 0/0.0% | 0 | 0/0 | 1/100.0% | 0/0.0% |
| `curseprefabgroup` | 1 | 0.0 | 0/0.0% | 0/0.0% | 0/0.0% | 0/0.0% | 0/0.0% | 0/0.0% | 0 | 0/0 | 0/0.0% | 1/100.0% |
| `meleffectprefabgroup` | 1 | 0.0 | 1/100.0% | 1/100.0% | 0/0.0% | 1/100.0% | 1/100.0% | 0/0.0% | 0 | 0/0 | 0/0.0% | 1/100.0% |

## 2 物件总量（类→物件数・全 9 组）

| class_id|名 | 物件数 |
|---|---|
| `213|Sprite` | 121110 |
| `1|#1` | 20019 |
| `4|#4` | 19988 |
| `199|ParticleSystemRenderer` | 13410 |
| `198|ParticleSystem` | 13405 |
| `114|#114` | 5487 |
| `115|#115` | 5127 |
| `142|AssetBundle` | 3943 |
| `21|Material` | 2750 |
| `28|#28` | 2052 |
| `212|SpriteRenderer` | 1350 |
| `687078895|SpriteAtlas` | 732 |
| `54|Rigidbody` | 456 |
| `48|Shader` | 362 |
| `75|ConstantForce` | 213 |
| `65|BoxCollider` | 172 |
| `96|TrailRenderer` | 166 |
| `23|MeshRenderer` | 164 |
| `33|MeshFilter` | 160 |
| `135|SphereCollider` | 146 |
| `43|Mesh` | 104 |
| `120|LineRenderer` | 67 |
| `111|Animation` | 38 |
| `82|AudioSource` | 35 |
| `83|AudioClip` | 33 |
| `224|RectTransform` | 31 |

## 3 每册 Sprite 数＝特效序列帧档（与票E clip 帧数同标尺比较）

- `graphiceffectgroup`：p10=0／p50=0／p90=147／max=543・≥2 帧的册 699（24.8%）
- `skillreleasegroup`：p10=0／p50=0／p90=118／max=333・≥2 帧的册 125（22.0%）
- `graphiceffecttextureseparatelygroup`：p10=0／p50=14／p90=183／max=2176・≥2 帧的册 166（65.9%）
- `charactereffectgroup`：p10=0／p50=0／p90=10／max=58・≥2 帧的册 28（17.9%）
- `buffprefabgroup`：p10=0／p50=0／p90=8／max=291・≥2 帧的册 22（14.9%）
- `battletexteffectgroup`：p10=0／p50=0／p90=0／max=0・≥2 帧的册 0（0.0%）
- `commoneffectspritesgroup`：p10=114／p50=114／p90=114／max=114・≥2 帧的册 1（100.0%）
- `curseprefabgroup`：p10=0／p50=0／p90=0／max=0・≥2 帧的册 0（0.0%）
- `meleffectprefabgroup`：p10=1／p50=1／p90=1／max=1・≥2 帧的册 0（0.0%）

## 4 脚本类名录（MonoScript `m_ClassName|m_AssemblyName`・盘上现读）

- 全量唯一脚本类 **840** 个・装配分布：GameLogic×5107、UnityEngine.UI×9、Mirror×4、Unity.TextMeshPro×3、Mirror.Components×3、Assembly-CSharp-firstpass×1

**graphiceffectgroup**（唯一 172）：`GraphicEffect`×2390、`LevelRootScaleTool`×742、`RandomPickGameObject`×141、`GrabOpaqueTexture`×108、`SpriteFrameAnim`×97、`LevelRootPosTool`×40、`CompositeGraphicEffect`×39、`LineRendererGraphicEffect`×17、`ParticleEx_Audio`×17、`HilldingWarriorRageSwitchingGraphicEffect`×14
**skillreleasegroup**（唯一 351）：`SpriteFrameAnim`×86、`LevelRootScaleTool`×58、`DefaultArrowRelease`×34、`DefaultBulletRelease`×23、`GraphicEffect`×22、`KatherineFireBallRelease`×19、`TransformShadow`×17、`GrabOpaqueTexture`×12、`RandomPickGameObject`×8、`DrillingMonkeyRelease`×8
**graphiceffecttextureseparatelygroup**（唯一 0）：
**charactereffectgroup**（唯一 153）：`NetworkSprite`×24、`SpriteFrameAnim`×21、`TransformShadow`×11、`YamatoJadeGhost`×3、`SelfRotation`×2、`CE_ZeroElement`×2、`Tengo2TengoStoneRelease`×2、`CE_Amber`×1、`CE_AncientSpiritStone`×1、`CE_AngryPufferFish`×1
**buffprefabgroup**（唯一 155）：`SpriteFrameAnim`×6、`LevelRootScaleTool`×3、`BaseDamageUpDebuff`×3、`StoneEyeMoonArrayBuff`×2、`GraphicEffect`×2、`PenhaligonDeBuff`×2、`AccumulateConfusedDebuff`×1、`AdiraAlwaysPowerAttackBuff`×1、`GrabOpaqueTexture`×1、`RandomPickGameObject`×1
**battletexteffectgroup**（唯一 13）：`Conduction_BattleTextEffect`×1、`LeftSprite_BattleTextEffect`×1、`PileHeal_BattleTextEffect`×1、`Heal_BattleTextEffect`×1、`PlumBlossom_BattleTextEffect`×1、`HolyLight_BattleTextEffect`×1、`Crit_BattleTextEffect`×1、`Burn_BattleTextEffect`×1、`Poison_BattleTextEffect`×1、`BillboardShaderScaleSetter`×1
**commoneffectspritesgroup**（唯一 0）：
**curseprefabgroup**（唯一 6）：`CurseHeartthrob`×1、`CurseBlind`×1、`CurseTransform`×1、`CurseScourge`×1、`CurseTimeAcceleration`×1、`CurseVulnerability`×1
**meleffectprefabgroup**（唯一 17）：`MelLowestTraitRequireLess`×1、`Trail_Disciple`×1、`MelCharacterEffectLoseEffect`×1、`MelGivesTrait`×1、`Trail_Dwarf`×1、`Trail_FireIce`×1、`MelUpgradeAllEquipedItem`×1、`Trail_Gold`×1、`MelMergeItemAlwaysSuccess`×1、`MelGivesExtraTrait`×1

## 5 未解类名的字段签名（`f5_class_census.json`・供判类）

- `#128`：`?,m_LineSpacing,m_DefaultMaterial,m_FontSize,m_Texture,m_AsciiStartOffset,m_Tracking,m_CharacterSpacing,m_CharacterPadding,m_ConvertCase,m_CharacterRects,m_KerningValues,m_PixelScale,m_FontData`×1
- `#115`：`?,m_ExecutionOrder,m_PropertiesHash,m_ClassName,m_Namespace,m_AssemblyName`×3559
- `#114`：`?,?,?,?,graphicEffectName,SetToLevelScaleOnLeap,enableRecordOriginalData,isBeingDestroy,ManualControlPS,ManualControlSpriteFrameAnims,SpriteFrameAnimFadeTime,onLeap,onDown`×2516
- `#74`：`?,m_Legacy,m_Compressed,m_UseHighQualityCurve,m_RotationCurves,m_CompressedRotationCurves,m_EulerCurves,m_PositionCurves,m_ScaleCurves,m_FloatCurves,m_PPtrCurves,m_SampleRate,m_WrapMode,m_Bounds`×17
- `#28`：`?,m_ForcedFallbackFormat,m_DownscaleFallback,m_IsAlphaChannelOptional,m_Width,m_Height,m_CompleteImageSize,m_MipsStripped,m_TextureFormat,m_MipCount,m_IsReadable,m_IsPreProcessed,m_IgnoreMipmapLimit,m_MipmapLimitGroupName`×1594
- `#4`：`?,m_LocalRotation,m_LocalPosition,m_LocalScale,m_Children,m_Father`×3687
- `#1`：`m_Component,m_Layer,?,m_Tag,m_IsActive`×3690

