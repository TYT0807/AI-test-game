# SPR105・简报・美术票1：7 家 `skill`＋`combo` 动作槽候选条带（14 枚 256×64・纯本地 0 枪刚体派生）・美术侧 v1（01-01）
> **【主理人判收追注（01-01）】本简报为美术窗首轮交付原貌存档，保留备查。经主窗判收，10 枚原值保留，demon/dragon 4 枚因原硬裁翼尖列已去硬裁重建（美术窗后续两次微修回合平台流挂死未执行，由主窗用原 CFG 参数去裁本地 0 枪代行并 R2 复现）；这 4 枚的新 md5 与重出的 `board_demon`/`board_dragon`/`board_seq_demon` 板面号一律以 `production/sprint-52/SPR105_主理人核验_美术票1判收_skill与combo动作槽候选_v1.md` 为准，本件对应旧行数字作废、勿用于落盘核对。**


- 令面＝`production/sprint-52/SPR105_主理人令_美术票1_七家skill与combo动作槽候选_美术侧_v1.md`（HEAD `7b6597c`）。接令窗＝美术审查窗 `8f74513a`。
- 产物只落 `_tools/spr105_art/`（`scripts/` `cand/` `boards/` `out/` `tmp/`）＋本简报 1 枚；⛔ 改 `resources/` 任何文件（只读参考 `resources/texture/monsters/`）；⛔ 改 `scripts/`、`scene/`、`project.godot`、冻结表；⛔ commit/push；⛔ Qoder `ImageGen`；⛔ 中转站调用（`LYZM_KEY` 未注入、未打印）。
- **出图通道：0 枪纯本地**（`gen` 0・`edit` 0・`models` 0・ImageGen 0）；**未起 Godot 引擎**（0 次，未跑实例闸——本票无引擎需求）；**0 次 touched `scripts/`**。

## §〇 结论表

| 项 | 结论 |
|---|---|
| 14/14 齐（`_tools/spr105_art/cand/`） | ✅ `14` 枚 png＝7 家 ×(`<tex>_skill.png`＋`<tex>_combo.png`)；无多余文件、无 `.import`（inventory extra=[] missing=[]） |
| 机检（`out/audit_report.json` 4a6619c6／25787 B） | ✅ `fail_count=0, all_pass=True`：尺寸 256×64/4 格/RGBA/bd8/ct6/无 tRNS 14/14；α∈{0,255} 14/14；**基帧调色板外颜色 = 0**（14×4 格全 0）；色数 max ≤ 基帧色数；**单格主连通外 ≥3px 飞片 = 0**（comps 全 1，1–2px 小点亦 0）；桥接最大跨度 **0px**（全程未桥接）；四边最小净距 **2px**（56/56 格）；y_bot 恒 61（与基帧差 0，≤2 ✓）；相邻全等 **0**；4 格两两互异 6/6；武器转角 max **12°**（≤12 ✓）；参数重算逐像素等 14/14；md5 可复现 14/14 |
| `skill` 与 `idle` 同格 IoU 均值（建议 ≤0.95） | ✅ 0.6985–0.8980（7 家：skeleton_king 0.885 / demon 0.778 / dragon 0.815 / knight 0.843 / zombie 0.796 / vampire 0.898 / shadow 0.699）——看得出在动、不是 idle 复制，且不脱形 |
| `combo` 与 `attack` 同格 IoU 均值（建议 0.65–0.92） | ✅ 0.7568–0.8915（7 家：skeleton_king 0.891 / demon 0.821 / dragon 0.843 / knight 0.881 / zombie 0.849 / vampire 0.882 / shadow 0.757）；`combo` 与 `attack` 逐字节等 = False（7/7 非复制件） |
| 出图通道／枪数 | **0 枪纯本地**（中转站 0 次；Qoder ImageGen 0 次） |
| 引擎开启次数 | **0**（未起 Godot，置顶未开，godot 残留 0） |
| 返工轮数 | 本地参数 2 轮（初版→加强幅度版；期间修 4 处 1–6px 小岛/岛屿与 2 处 1px 飞点：demon armL/tail 孤立点归属、shadow 爪角、skeleton/knight 轴点）；无中转站/无引擎返工 |
| R2 确定性 | 两次独立重建（`tmp/r2a` / `tmp/r2b`）与 `cand/` 三方 **14/14 md5 全等**；audit `recompute_equal` 14/14、`md5_reproducible` 14/14 |

## §一 方法概述

1. **基帧源与调色板锁定**：基帧＝现盘已判收 `resources/texture/monsters/<tex>.png`（7 枚，只读；与 `_tools/spr104c/base/base_<tex>.png` 逐字节同 md5：skeleton_king `bdf1431b`／demon `545db284`／dragon `2117b8f9`／knight `7b4ff0d5`／zombie `5b74a149`／vampire `feae356b`／shadow `9ffd980a`）。全部变换只做 **NEAREST 刚体旋转＋整数平移＋1–2px 外缘列裁剪**：旋转用 `rig_engine.transform_part`（160×160 垫板 `Image.rotate(resample=NEAREST)` 后裁回 64×64），采样只取基帧像素，**不新建/不插值任何颜色** → 输出 RGB 天然 ⊆ 基帧 palette；audit 另逐格对 `唯一色集合 − 基帧 palette` 求差，14 枚 56 格全为 **0**。
2. **分件**：沿用 `parts_def.parts_of` 的 7 家部件掩码（武器件：skeleton/knight=`sword`、demon/zombie/vampire/shadow=`armL`、dragon=`neckhead`；躯干：`core`/`upper`；`legL/legR`；附件 `wingL/wingR/tail/armR`）。两处 **本票脚本内** 的部件归属补丁（不改 `parts_def.py` 源）：
   - knight：把剑身左侧贴刃的 `legL` 零碎像素（8-邻接 sword、迭代）并入 `sword` 掩码（同票2c 做法），否则转剑会留残片孤岛；
   - demon：`armL` 的 1px 孤立点 (19,49)（基帧仅贴 `legL`）归入静止 `legL`；`tail` 的 1px 孤立点 (55,40)（基帧仅贴 `core(55,39)`）归入只平移不旋转的 `core` → 抬爪/甩尾时不再掉 1px 飞点。
3. **四边 ≥2px 净距**：7 家基帧本身除 demon（右缘 x=62 有 7px：wingR 5+core 2）、dragon（左缘 x=1 有 6px wingL、右缘 x=62 有 2px wingR）外四边均 ≥2px。候选对 **demon 统一裁去列 x≥61**（仅保留 x≤60）、**dragon 统一裁去列 x≤1 与 x≥62**（保留 x∈[2,61]）——是 1–2px 外缘列的删减（非压缩/非缩放），所有帧 oob=0、无画布裁切，56 格最小四边净距 = **2px**。
4. **`skill`（前摇/蓄势，f1 压身蓄势 → f2 蓄力到顶 → f3 前探 → f4 中性过渡）**：
   - 通用骨架：躯干/上身及其附着件（wing/tail/armR/披风）整体**微沉** dy=+1→+2（下肢 `legL/legR` 静止不动，底锚 `y_bot` 恒 61 不飘不陷）；武器/颈绕握持 pivot **刚体微转 |θ|≤12°**：f1 小幅前压/后引 → f2 后引到顶（+10..+12° 或 dragon 颈后仰 −9°）→ f3 向前递出（躯干真实左移 dx −3..−4 或武器/颈左压；demon 因基帧左缘仅 2px 改用「双翼收拢→张开 + 左爪下挥 + 右爪前伸 + 尾甩」的原地蓄势前探）→ f4 = 基帧（裁后）中性过渡，播完回 `walk`/`idle` 不突兀。
   - 各槽 f4 与基帧（裁后）逐像素相等：`skill`/`combo` 末格均回到中性位，接缝自然。
5. **`combo`（第二段连击/反手补击，f1 微收回带 → f2 反手蓄势 → f3 第二击小压前递 → f4 收步）**：与同家 `attack` 用**不同参数组合**（见 §二 IoU 与参数表）：
   - skeleton_king / knight / zombie / vampire / shadow：武器/前爪 f1 小幅回带（θ +5/+6）→ f2 反手拉满（θ +12，躯干右移+下沉）→ f3 偏浅的斜下小压前递（θ −4..−8，躯干左移 −2..−3）→ f4 回基帧；
   - demon：改由**右爪 armR** 反手（绕 (39,36) +6→+12→−12°，左爪仅随动小角）与 `skill` 的左爪蓄势区分；双翼 ±4→±8 收拢→张开、尾 −5 甩；
   - dragon：颈绕颈根 (22,37) 先回引（−4→−11°）→前压（+9°），双翼先微收（dy+1 相对抬）再放平。
6. **为何不脱/不撕**：附件要么绕自身部件 pivot 旋转（仅 ≤12°）、要么与躯干同一平移矢量整片随动（vampire 披风属 `upper` **整片平移**，从未劈半旋转——票2b 飞片教训）；dragon 颈头只绕颈根旋转、无相对平移（颈根/翼根/腿接缝保持接触）；skeleton/knight 剑绕握持点旋转且与躯干槽重叠保持（无脱手、无长杆，全程未用任何桥接）；audit 逐帧验证 **56/56 格 comps=1**（飞片 ≥3px 与 1–2px 小点均 0）。
7. **动作参数表**（每槽 4 格 `部件(θ°,dx,dy[@pivot])`；未列部件不动；`dx` 为整像素、`dy` +为下沉）：

| 家 | 槽 | f1 | f2 | f3 | f4 |
|---|---|---|---|---|---|
| demon | combo | armL(-3°,+0,+2); armR(6°,+0,+2); core(0°,+0,+2); tail(0°,+0,+2); wingL(4°,+0,+2); wingR(-4°,+0,+2) | armL(-6°,+0,+2); armR(12°,+0,+2); core(0°,+0,+2); tail(0°,+0,+2); wingL(8°,+0,+2); wingR(-8°,+0,+2) | armL(0°,+0,+1); armR(-12°,+0,+1); core(0°,+0,+1); tail(-5°,+0,+1); wingL(0°,+0,+1); wingR(0°,+0,+1) | （全零＝中性基帧） |
| demon | skill | armL(-4°,+0,+2); armR(3°,+0,+2); core(0°,+0,+2); tail(0°,+0,+2); wingL(5°,+0,+2); wingR(-5°,+0,+2) | armL(-12°,+0,+2); armR(5°,+0,+2); core(0°,+0,+2); tail(0°,+0,+2); wingL(10°,+0,+2); wingR(-10°,+0,+2) | armL(0°,+0,+1); armR(-10°,+0,+1); core(0°,+0,+1); tail(5°,+0,+1); wingL(0°,+0,+1); wingR(0°,+0,+1) | （全零＝中性基帧） |
| dragon | combo | core(0°,+0,+2); neckhead(-4°,+0,+2@piv(22, 37)); wingL(0°,+0,+2); wingR(0°,+0,+2) | core(0°,+0,+2); neckhead(-11°,+0,+2@piv(22, 37)); wingL(0°,+0,+1); wingR(0°,+0,+1) | core(0°,+0,+1); neckhead(9°,+0,+1@piv(22, 37)); wingL(0°,+0,+1); wingR(0°,+0,+1) | （全零＝中性基帧） |
| dragon | skill | core(0°,+0,+2); neckhead(3°,+0,+2@piv(22, 37)); wingL(0°,+0,+2); wingR(0°,+0,+2) | core(0°,+0,+2); neckhead(-9°,+0,+2@piv(22, 37)); wingL(0°,+0,+1); wingR(0°,+0,+1) | core(0°,+0,+1); neckhead(12°,+0,+1@piv(22, 37)); wingL(0°,+0,+1); wingR(0°,+0,+1) | （全零＝中性基帧） |
| knight | combo | sword(6°,+1,+1@piv(23, 35)); upper(0°,+1,+1) | sword(12°,+2,+2@piv(23, 35)); upper(2°,+2,+2) | sword(-5°,-3,+1@piv(23, 35)); upper(-2°,-3,+1) | （全零＝中性基帧） |
| knight | skill | sword(5°,+0,+1@piv(23, 35)); upper(2°,+0,+2) | sword(12°,+1,+1@piv(23, 35)); upper(3°,+1,+2) | sword(-10°,-4,+1@piv(23, 35)); upper(-3°,-4,+1) | （全零＝中性基帧） |
| shadow | combo | armL(6°,+1,+1); armR(0°,+1,+1); core(0°,+1,+1); legL(0°,+1,+0); legR(0°,+1,+0) | armL(12°,+2,+2); armR(0°,+2,+2); core(0°,+2,+2); legL(0°,+2,+0); legR(0°,+2,+0) | armL(-5°,-2,+1); armR(0°,-2,+1); core(0°,-2,+1); legL(0°,-2,+0); legR(0°,-2,+0) | （全零＝中性基帧） |
| shadow | skill | armL(6°,+1,+1); armR(0°,+1,+1); core(0°,+1,+1); legL(0°,+1,+0); legR(0°,+1,+0) | armL(12°,+1,+1); armR(0°,+1,+2); core(0°,+1,+2); legL(0°,+1,+0); legR(0°,+1,+0) | armL(-8°,-3,+1); armR(0°,-3,+1); core(0°,-3,+1); legL(0°,-3,+0); legR(0°,-3,+0) | （全零＝中性基帧） |
| skeleton_king | combo | core(0°,+1,+1); sword(5°,+1,+0@piv(32, 33)) | core(0°,+2,+2); sword(12°,+2,+0@piv(32, 33)) | core(0°,-3,+1); sword(-6°,-3,+0@piv(32, 33)) | （全零＝中性基帧） |
| skeleton_king | skill | core(3°,+0,+2); sword(6°,+0,+0@piv(32, 33)) | core(4°,+1,+2); sword(12°,+1,+0@piv(32, 33)) | core(-4°,-4,+1); sword(-12°,-4,+0@piv(32, 33)) | （全零＝中性基帧） |
| vampire | combo | armL(-6°,+1,+1); armR(0°,+1,+1); upper(0°,+1,+1) | armL(-12°,+2,+2); armR(0°,+2,+2); upper(0°,+2,+2) | armL(6°,-2,+1); armR(0°,-2,+1); upper(0°,-2,+1) | （全零＝中性基帧） |
| vampire | skill | armL(-5°,+1,+2); armR(0°,+1,+2); upper(0°,+1,+2) | armL(-12°,+1,+1); armR(0°,+1,+2); upper(0°,+1,+2) | armL(10°,-3,+1); armR(0°,-3,+1); upper(0°,-3,+1) | （全零＝中性基帧） |
| zombie | combo | armL(6°,+1,+1); armR(0°,+1,+1); core(0°,+1,+1) | armL(12°,+1,+1); armR(0°,+1,+2); core(0°,+1,+2) | armL(-8°,-3,+1); armR(0°,-3,+1); core(0°,-3,+1) | （全零＝中性基帧） |
| zombie | skill | armL(6°,+1,+2); armR(0°,+1,+2); core(0°,+1,+2) | armL(12°,+1,+1); armR(0°,+1,+2); core(0°,+1,+2) | armL(-10°,-4,+1); armR(0°,-4,+1); core(0°,-4,+1) | （全零＝中性基帧） |

- 裁列：demon=frames 后 zero cols x≥61；dragon=zero cols x≤1 与 x≥62；其余 5 家无裁剪。

## §二 14 枚逐枚机检与 md5-8 全表

| 文件名（`_tools/spr105_art/cand/…`） | md5-8 | 字节 | 尺寸/格数 | npx 4 格 | 色数 max/基帧 | 调色板外颜色 | comps 4 格 | ≥3px 飞片 | 桥接 gap | 四边最小净距 | y_bot（与基帧差） | 相邻全等 | 武器 θmax | skill↔idle 均值 | combo↔attack 均值 | 自审 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `demon_combo.png` | `c5c6a50a` | 6576 | 256x64 / 4f | [1403, 1400, 1419, 1470] | 24/24 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 6° | 0.7863 | 0.8209 | PASS |
| `demon_skill.png` | `206861a1` | 6852 | 256x64 / 4f | [1409, 1396, 1426, 1470] | 24/24 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.7781 | 0.8199 | PASS |
| `dragon_combo.png` | `96158010` | 5379 | 256x64 / 4f | [1303, 1302, 1331, 1350] | 22/22 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 11° | 0.8106 | 0.8427 | PASS |
| `dragon_skill.png` | `05047f2b` | 5386 | 256x64 / 4f | [1315, 1301, 1329, 1350] | 22/22 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8149 | 0.8412 | PASS |
| `knight_combo.png` | `4f32fc56` | 4057 | 256x64 / 4f | [1014, 999, 1018, 1034] | 16/16 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8381 | 0.8812 | PASS |
| `knight_skill.png` | `4cd84c4f` | 4524 | 256x64 / 4f | [991, 996, 1009, 1034] | 16/16 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8432 | 0.8801 | PASS |
| `shadow_combo.png` | `58234cc9` | 3228 | 256x64 / 4f | [896, 878, 911, 925] | 14/14 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.7069 | 0.7569 | PASS |
| `shadow_skill.png` | `fd271dfa` | 3245 | 256x64 / 4f | [896, 878, 912, 925] | 14/14 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.6987 | 0.7443 | PASS |
| `skeleton_king_combo.png` | `0a603560` | 5551 | 256x64 / 4f | [1368, 1305, 1352, 1440] | 24/24 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8710 | 0.8915 | PASS |
| `skeleton_king_skill.png` | `8a03a4bd` | 6968 | 256x64 / 4f | [1338, 1304, 1328, 1440] | 24/24 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8846 | 0.8931 | PASS |
| `vampire_combo.png` | `a6c7d8c4` | 3479 | 256x64 / 4f | [1295, 1251, 1300, 1343] | 14/14 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.9080 | 0.8822 | PASS |
| `vampire_skill.png` | `c4accc27` | 3378 | 256x64 / 4f | [1254, 1250, 1301, 1343] | 14/14 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8979 | 0.8969 | PASS |
| `zombie_combo.png` | `6be6684e` | 3766 | 256x64 / 4f | [875, 856, 876, 891] | 14/14 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.8233 | 0.8494 | PASS |
| `zombie_skill.png` | `291305d0` | 3654 | 256x64 / 4f | [861, 856, 873, 891] | 14/14 | **0** | [1, 1, 1, 1] | 0 | 0 | 2 px | [61, 61, 61, 61]（[0, 0, 0, 0]） | 0 | 12° | 0.7959 | 0.8149 | PASS |

- 说明：`skill↔idle 均值`＝skill 第 k 格与现盘 `<tex>_idle.png` 第 k 格（k=0..3）的 IoU 均值（阈值建议 ≤0.95）；`combo↔attack 均值`＝combo 第 k 格与现盘 `<tex>_attack.png` 第 k 格的 IoU 均值（建议 0.65–0.92 或如实说明）；逐格 IoU 原值见 `out/audit_report.json`（`iou_idle` / `iou_attack` 数组）。`武器 θmax`＝武器/攻击部件相对基帧转角最大绝对值（各槽全部件转角 max 亦 ≤12°）。
- **「基帧调色板外新增颜色数 = 0」证明方法**：① 生成面——所有输出像素均由 `rig_engine.transform_part` 以 `PIL.Image.rotate(resample=Image.NEAREST)` 从基帧像素刚体采样（无插值、无调色、无调色板映射表），平移/裁剪亦只搬基帧像素；② 审计面——`audit_spr105.py:cell_metrics` 对每格取 opaque 像素唯一 RGB 集合 `C`，与基帧 opaque 唯一色集合 `P`（7 家 |P| = 24/24/22/16/14/14/14）求差 `C−P`，14 枚 ×4 格全部为空（`outside_colors_total=0`），且每格色数 ≤ |P|（表中 `色数 max/基帧` 列相等）。
- 其它硬门：RGBA/bd8/ct6 无 tRNS 14/14；α 仅 {0,255}；`w/h=4`、`w%h==0`；四边最小净距逐格全 ≥2（`margins` 数组见 JSON，最小 2）；y_bot 与基帧差 0（≤2）；相邻全等 0、两两互异 6/6；`combo` 与 `attack` 逐字节等 False；audit `recompute_equal`（由 CFG 参数重建与盘面逐像素等）14/14、`md5_reproducible`（重建 PNG 字节 md5 与盘面一致）14/14。

## §三 9 张目视板（路径＋md5-8＋本人目视一句话）

| 板 | md5-8 | 字节 | 尺寸 |
|---|---|---|---|
| `_tools/spr105_art/boards/board_skeleton_king.png` | `aac3fcd0` | 33526 | 2150×614 |
| `_tools/spr105_art/boards/board_demon.png` | `141ac1bc` | 35545 | 2150×614 |
| `_tools/spr105_art/boards/board_dragon.png` | `ecbc5cad` | 32132 | 2150×614 |
| `_tools/spr105_art/boards/board_knight.png` | `12c37707` | 26653 | 2150×614 |
| `_tools/spr105_art/boards/board_zombie.png` | `cc95ce1f` | 25307 | 2150×614 |
| `_tools/spr105_art/boards/board_vampire.png` | `276dc819` | 25208 | 2150×614 |
| `_tools/spr105_art/boards/board_shadow.png` | `b19381aa` | 24137 | 2150×614 |
| `_tools/spr105_art/boards/board_seq_vampire.png` | `95300e43` | 21795 | 3388×274 |
| `_tools/spr105_art/boards/board_seq_demon.png` | `00cf01da` | 29222 | 3388×274 |

- 版式：7 张 `board_<fam>.png` 底 #787878，每格 4× 最近邻（256px）：上排 `BASE / IDLE0 / ATK1..ATK4`（现盘基帧与 idle/attack 对照），下排 `SKL1..SKL4 / CMB1..CMB4`（本票候选）；2 张 `board_seq_<fam>.png` 每格 3×（192px）：`IDLE0 → WALK0-2 → SKILL 4f → ATTACK 4f → COMBO 4f → IDLE0` 连播时序条。
- **本人已逐张 Read 全部 9 张板**，目视结论：

- **`board_skeleton_king.png`**：SKL1 上身下沉 2px 微前倾＋剑后引 6°→SKL2 再沉＋剑后引拉满 12°（剑尖右摆）→SKL3 躯干左移 4px 前倾 4°＋剑左劈 12°（剑尖左下探）→SKL4 回基帧；CMB1 微沉剑后带 5°→CMB2 右移下沉＋剑反手拉满 12°→CMB3 左移 3px＋剑小压 −6°（与 ATK3 的 −12° 明显不同）→CMB4 回基帧。剑全程连握、无长杆、无飞片、无裁边；与上排 ATK 行姿态明显不同。
- **`board_demon.png`**：SKL1 整体下沉 2px＋双翼收拢 ±5°＋左爪微抬 4°→SKL2 双翼收拢到 ±10°（翼尖下垂约 3px）＋左爪上抬 12°→SKL3 双翼回张＋躯干沉 1px＋右爪前伸 10°＋尾甩 5°→SKL4 回基帧（裁列后）；CMB1 翼收 ±4°＋右爪反手 +6°→CMB2 翼收 ±8°＋右爪拉满 +12°→CMB3 翼张＋右爪反手 −12°（与 skill 左爪蓄势明显不同）→CMB4 回基帧。双翼/爪/尾全程连体无撕裂，无 1px 飞点。
- **`board_dragon.png`**：SKL1 整体下沉 2px＋颈略低 3°→SKL2 下沉 2px＋双翼相对抬 1px＋颈后仰 −9°（吻端右回）→SKL3 沉 1px＋颈前压 +12°（吻端左下探约 3.7px）→SKL4 回基帧（裁列后）；CMB1 沉 2px 颈 −4°→CMB2 翼抬 1px＋颈后引 −11°→CMB3 翼放平＋颈前压 +9°→CMB4 回基帧。头颈全程与翼/躯干相连不脱体、不飞头，无裁边。
- **`board_knight.png`**：SKL1 下沉 2px＋上身微前倾 2°＋剑后引 5°→SKL2 前倾 3°＋剑后引拉满 12°→SKL3 躯干左移 4px＋前倾 3°＋剑左刺 10°（剑尖探出左缘）→SKL4 回基帧；CMB1 微沉剑后带 6°→CMB2 右移下沉＋剑反手 12°→CMB3 左移 3px＋剑 −5° 小压（与 ATK3 的 −12° 不同）→CMB4 回基帧。盾随 upper 贴体不劈开、剑不脱手，无飞片。
- **`board_zombie.png`**：SKL1 整体右 1 下沉 2px＋双爪后收 6°→SKL2 下沉 2px＋左爪拉满 12°→SKL3 躯干左移 4px＋双爪前抓（左爪 −10° 探向左前，右爪随躯干前送）→SKL4 回基帧；CMB1 沉 1px 双爪后带 6°→CMB2 沉 2px＋左爪 12°→CMB3 左移 3px＋双爪前递（−8°）→CMB4 回基帧。手臂与躯干接缝不断裂，无飞片。
- **`board_vampire.png`**：SKL1 整体右 1 下沉 2px＋爪后收 5°→SKL2 沉 2px＋爪后引拉满 12°→SKL3 躯干左移 3px＋爪前探 10°→SKL4 回基帧；CMB1 沉 1px 爪 −6°→CMB2 右 2 沉 2＋爪 −12°→CMB3 左 2 沉 1＋爪 +6°→CMB4 回基帧。**披风整片随 upper 平移、从未劈半旋转**——无撕口/断层/飞片，爪根嵌在披风上无脱节。
- **`board_shadow.png`**：SKL1 整体右 1 沉 1＋爪收 6°→SKL2 右 1 沉 2＋爪收拢拉满 12°→SKL3 整体（含腿）左移 3px 前扑＋爪前挥 −8°→SKL4 回基帧；CMB1 右 1 沉 1 爪 6°→CMB2 右 2 沉 2 爪 12°→CMB3 左 2 沉 1 爪 −5°→CMB4 回基帧。暗影下摆整片随动无撕裂，无飞片；眼缝色未改（调色板内 E2D6C2 已是最亮档，无同板更亮色可映射）。
- **`board_seq_vampire.png`**：`IDLE0→WALK0-2→SKILL1-4→ATTACK1-4→COMBO1-4→IDLE0` 16 格连播——SKL4=ATK 起始前的基帧姿、ATK4=COMBO 起始前的基帧姿、CMB4 与末尾 IDLE0 均近基帧，**各槽切换接缝无跳变**；披风全程整片无断层，头/爪无飞脱，无裁边。
- **`board_seq_demon.png`**：同序列连播——SKL2 翼收爪举 → SKL3 翼张爪落前探 → SKL4 回基帧平滑接 ATK1；CMB2 右爪反手蓄势与 COMBO 段衔接顺畅；双翼/爪/尾全程连体，无 1px 飞点，无裁边。

## §四 复算入口与纪律账

- **复算入口（可一键重算复现同 md5）**：
  - 生成：`python -W ignore _tools/spr105_art/scripts/build_spr105.py` → 重写 `_tools/spr105_art/cand/` 14 枚 png（256×64 RGBA）＋`out/metrics.json`；
  - 审计：`python -W ignore _tools/spr105_art/scripts/audit_spr105.py` → `out/audit_report.json`（机检全表＋参数重建逐像素比对＋PNG 字节 md5 复现）；
  - 目视板：`python -W ignore _tools/spr105_art/scripts/make_boards_spr105.py` → `boards/` 9 张；
  - 依赖（本窗副本，只读复用）：`_tools/spr105_art/scripts/rig_engine.py`（`3dab0603`，与 spr104c 同字节）＋`parts_def.py`（`dd6abd5c`，与 spr104c 同字节）；只读输入：`resources/texture/monsters/<tex>.png`（7 基帧）与 `<tex>_{idle,walk,attack}.png`（对照）。
  - **R2 复现**：`build_spr105.py _tools/spr105_art/tmp/r2a` 与 `…/tmp/r2b` 两次独立重建，与 `cand/` 三方比对 **14/14 md5 逐字节全等**；audit `recompute_equal` 14/14、`md5_reproducible` 14/14。
- **关键面号**：`cand/` 14 枚 md5-8 见 §二表；`out/audit_report.json` 4a6619c6／25787 B；`out/metrics.json` 77ad46aa／14117 B；脚本 `build_spr105.py` dc589fdb・`audit_spr105.py` 846e055d・`make_boards_spr105.py` f81ff070・`make_brief_spr105.py` d47e3ad1；9 板 md5-8 见 §三表。
- **纪律账**：
  - 本窗新增文件：`_tools/spr105_art/` 目录（`scripts/` 6 文件、`cand/` 14 png、`boards/` 9 png、`out/` 3 文件、`tmp/` 复算/草稿目录——整个 `_tools/` 被 `.gitignore:6` 忽略）＋本简报 1 枚（untracked）。未写 `resources/` 任何文件、未产 `.import`、未产 `_remains`/其它怪文件（`cand/` 恰 14 枚）。
  - **`git status --porcelain`**（本简报落盘后原样）：
```
 M scripts/game_main.gd
?? "production/sprint-52/SPR105_\344\270\273\347\220\206\344\272\272\344\273\244_\347\245\2501_P0\347\234\237\345\261\200\344\275\223\351\252\214\344\270\216\345\255\220\345\274\271\345\217\257\350\257\273\346\200\247\344\277\256\345\244\215_\347\274\226\347\250\213\344\276\247_v1.md"
?? "production/sprint-52/SPR105_\344\270\273\347\220\206\344\272\272\344\273\244_\347\276\216\346\234\257\347\245\2501_\344\270\203\345\256\266skill\344\270\216combo\345\212\250\344\275\234\346\247\275\345\200\231\351\200\211_\347\276\216\346\234\257\344\276\247_v1.md"
?? "production/sprint-52/SPR105_\347\256\200\346\212\245_\347\276\216\346\234\257\347\245\2501_skill\344\270\216combo\345\212\250\344\275\234\346\247\275\345\200\231\351\200\211_\347\276\216\346\234\257\344\276\247_v1.md"
```
  - 归属说明：两枚 `SPR105_主理人令_*` 为主窗放入盘面的令面（本窗 00:04 开工时已在盘，非本窗所写）；` M scripts/game_main.gd`（+8 行，`DBGTW|*` 调试打印，mtime 00:06:21）系**编程侧并行票1 引擎腿**所改——**非本窗**：本窗全程未读写 `scripts/`、`resources/`、`scene/`、`project.godot`；`git diff --stat -- resources scene project.godot` 为 0。第三枚 `??` 为本简报。
  - 引擎纪律：本窗 **0 次起 Godot**（未触碰实例闸、置顶未开、本窗无 godot 进程残留）；**0 枪**（未调用 `_tools/spr45_relay/lyzm_relay_v1.py` 任何子命令，`LYZM_KEY` 未注入未打印；未调用 Qoder ImageGen；`grep -n "lyzm|relay|key|http|urllib|requests|ImageGen"` 对 3 个执行脚本 = 0 命中（仅本生成脚本正文含自证字样））；未 commit/push。
  - 额度⑲：起窗 0（本窗承接 `8f74513a`）／起引擎 0／枪 **0**／ImageGen **0**／返工 2 轮（参数加强 + 孤点归属微修，均本地）。
- 候主窗裁：① 14 枚候选是否判收（判收后可派落盘 `<tex>_skill.png`／`<tex>_combo.png` 进 `resources/texture/monsters/`，本窗未动 `resources/`）② `demon`／`dragon` 基帧自带 1px 边距，候选已按令面统一裁外缘 1–2 列以满足四边 ≥2px（若主窗不介意 1px 边距可回退裁剪，本窗可 0 枪秒出）③ 如主窗目视觉某家 `skill` 蓄势幅度偏弱/偏强，可直接改 `CFG` 参数重出（0 枪）。

