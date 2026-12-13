# F5 依赖图与挂载面（现算于盘）

> 依据＝每册 SerializedFile 的 class 142 物件三字段（`m_AssetBundleName`／`m_Dependencies`／`m_Container`）・CAB→路径由 7056 册 block-info 索引（`f5_cabindex.jsonl`）・依赖不是同名推断・是包内声明。

## 1 每组依赖度

| group | 册 | 零依赖册 | 平均依赖数 | container 资产条数 | 指向 unit 图集的依赖 |
|---|---|---|---|---|---|
| `graphiceffectgroup` | 2814 | 87 | 3.01 | 2814 | 5 |
| `skillreleasegroup` | 569 | 51 | 3.29 | 569 | 8 |
| `unit-family` | 533 | 495 | 0.18 | 1985 | 15 |
| `graphiceffecttextureseparatelygroup` | 252 | 242 | 0.06 | 1406 | 0 |
| `charactereffectgroup` | 156 | 45 | 1.88 | 156 | 0 |
| `buffprefabgroup` | 148 | 59 | 1.50 | 148 | 2 |
| `battletexteffectgroup` | 1 | 0 | 4.00 | 26 | 0 |
| `commoneffectspritesgroup` | 1 | 1 | 0.00 | 71 | 0 |
| `curseprefabgroup` | 1 | 1 | 0.00 | 6 | 0 |
| `meleffectprefabgroup` | 1 | 0 | 1.00 | 17 | 0 |

## 2 组×组依赖矩阵（谁吃谁的资源）

- `battletexteffectgroup` → commonatlasspritegroup×1、graphiceffecttextureseparatelygroup×1、shadergroup×1、materialsgroup×1
- `buffprefabgroup` → materialsgroup×81、graphiceffecttextureseparatelygroup×51、(flat)×51、meshgroup×10、shadergroup×8、commonatlasspritegroup×7、commonmaterialsgroup×5、commoneffectspritesgroup×4、animationcontollergroup×2、unitspritesgroup×2、colorrampgroup×1
- `charactereffectgroup` → graphiceffecttextureseparatelygroup×86、materialsgroup×84、(flat)×66、commoneffectspritesgroup×25、commonatlasspritegroup×16、shadergroup×10、scenedestroyprefabgroup×4、meshgroup×3
- `graphiceffectgroup` → materialsgroup×3245、graphiceffecttextureseparatelygroup×2031、(flat)×1206、commonmaterialsgroup×686、meshgroup×579、shadergroup×427、colorrampgroup×135、commoneffectspritesgroup×117、commonatlasspritegroup×20、animationcontollergroup×12、modelgroup×8、unitspritesgroup×5、uispritesgroup×3、fontgroup×1
- `graphiceffecttextureseparatelygroup` → graphiceffecttextureseparatelygroup×14、(flat)×1
- `meleffectprefabgroup` → (flat)×1
- `skillreleasegroup` → materialsgroup×737、graphiceffecttextureseparatelygroup×404、(flat)×303、shadergroup×142、commonmaterialsgroup×75、commonatlasspritegroup×73、meshgroup×63、colorrampgroup×32、commoneffectspritesgroup×23、modelgroup×8、unitspritesgroup×8、animationcontollergroup×1、scriptableobjectgroup×1
- `unit-family` → graphiceffecttextureseparatelygroup×36、materialsgroup×29、unitspritesgroup×15、shadergroup×11、(flat)×3、commoneffectspritesgroup×1

> 上表每组只列 Top 14・**「特效组 → `spriteassetgroup`」的精确边数（未截断）＝ 0 条**（分母＝特效组扫描到依赖面的 3943 册）・同口径「→ `unitspritesgroup`」＝ 15 条。
## 3 被依赖榜（共享池）

- 组级：materialsgroup×4177、graphiceffecttextureseparatelygroup×2623、(flat)×1631、commonmaterialsgroup×766、meshgroup×655、shadergroup×599、commoneffectspritesgroup×170、colorrampgroup×168、commonatlasspritegroup×117、unitspritesgroup×30、modelgroup×16、animationcontollergroup×15
- 单册 Top：`6e011a79bce6288486edf5075f11b578_unitybuiltinshaders_42348e6d6e10c798758b4f4915898703.bundle`×1631、`commonmaterialsgroup_assets_all.bundle`×766、`spritecutout.mat_9fb4f8d878704900cf27e8a6c201e93f.bundle`×701、`spriteoneone.mat_2903a3f04ff06e67863c5813aa74f7d9.bundle`×588、`spritecutoutwithambientcolor.mat_cb7e72510421050af756e5bf61565b02.bundle`×287、`uniteffect_3.spriteatlas_527a1a4d2d24be0746ab0b31168bea57.bundle`×211、`emissivecolor.mat_8598f1335d765389bc45ce71ad23f11e.bundle`×179、`commoneffectspritesgroup_assets_all_48c7b42c4696fc5a5b3a96a579d45bcc.bundle`×170、`colorrampgroup_assets_all.bundle`×168、`additiveemissivecolor.mat_681b99e7ecac017b10cf54e392ae923c.bundle`×152
- `(flat)` 目标实际是：`6e011a79bce6288486edf5075f11b578_unitybuiltinshaders_42348e6d6e10c798758b4f4915898703.bundle`×1631

## 4 命名挂载（特效地址里能否找到 unit 核名）

| group | 命中 unit 核名 | 未命中 | 唯一 owner | Top owner |
|---|---|---|---|---|
| `graphiceffecttextureseparatelygroup` | 13 | 239 | 13 | unit_arab_fatstatue.spriteatlas×1、unit_pet_25boy.psd×1、unit_pet_cat.psd×1、unit_pet_ghost.png×1、unit_pet_livingcat.psd×1、unit_pet_realnursingbot.psd×1 |
| `graphiceffectgroup` | 1 | 2813 | 1 | unit_hero_sakaritransformed_changeeffect.prefab×1 |
| `battletexteffectgroup` | 0 | 1 | 0 |  |
| `buffprefabgroup` | 0 | 148 | 0 |  |
| `charactereffectgroup` | 0 | 156 | 0 |  |
| `commoneffectspritesgroup` | 0 | 1 | 0 |  |
| `curseprefabgroup` | 0 | 1 | 0 |  |
| `meleffectprefabgroup` | 0 | 1 | 0 |  |
| `skillreleasegroup` | 0 | 569 | 0 |  |

（命中总数 14・unit 核名共 533 个）・口径＝地址路径分段等于 `f2_units.jsonl` 的 core・或核名作为子串出现在路径里・**只是命名线索・挂载机制看 §1/§2 与脚本字段**

