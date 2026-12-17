# SPR48・实施单・AI 线波三进仓（编程侧）・v1（主理人起草・12-17 14:2x）

- 依据＝§H393 批次建议＋§H395「下一把钥匙＝我起草腿三进仓票」＋§H398 全 AI 转（32 代＝回退资产照旧留交付区）・波三进仓压住句（§H397）以**本票生效**为解除条件。
- 🔴 **生效条件（⑭ 成对）**：本票生效＝**波B 美术窗执行趟结案＋我独立判收过＋我总表登 §H413 判收行**三件齐；三件未齐前 **⛔ 未获起工令不得动工**（含铺素材／跑门控・令到我另电・生效即放行起窗）。

## 〇、现架形制（我 12-17 现读坐实・引句不引行号）

- `scripts/assets.gd` 可选附件原文：「挂了 `_walk.png` 横条的怪 ⇒ walk 按 `strip_cell()`（＝该件条带高・⛔ 全局常量）切格・格数现算・8fps」「挂了 `_idle.png` 的怪 ⇒ 多一档 idle・且 die 取 idle 那一帧」「挂了 `_die.png` 横条的怪 ⇒ die 单次播放不循环・fps＝格数×3（⛔ 写死 12fps 四格）」・缺位返回 null 走单帧老行为。
- **⛔ hurt 消费位不存在**（`assets.gd` 无 `_hurt` 读取・`scripts/` 内 hurt 命中皆逻辑面）⇒ **本票范围不含 hurt**：hurt 20 格＝已验收・留交付区候「受击反应接线票」另立（⛔ 本票动引擎）。
- 在仓先例＝knight 五枚（`knight.png` 64×64・`knight_idle/die.png` **512×64** 八格・`knight_walk.png` 512×64・`knight_remains.png` 64×64・`.import` 齐）⇒ **⛔ 拿 knight 宽度当门**：AI 线四格 ⇒ strip **256×64**・形制门只校「条带高＝64・宽＝64 的整数倍・格数现算」。
- 现网五家＝32×32 单帧（12-13 版）・`_DIE_IDS` 在 `validate.gd:2141`・`MONSTER_NAMES` 21 家在册（`assets.gd:104`）。

## 一、范围与期望值表（🔴 逐枚给死・⛔ 近似）

正典＝主理人 `_tools/perfectpixel_eval/out_w4/`（我终验 62 件 RED 0・13:5x 后未动）。装配＝`q1..q4 按序 hstack → cv2.imwrite 默认参`（⛔ 任何重采样／缩放・装配脚本从这十字起）。md5-8＝装配件字节面・opaque＝α=255 计数。

| 家 | 件 | 形制 | md5-8 | opaque |
|---|---|---|---|---|
| ogre | base（=idle q1） | 64×64 | `2b3067a2` | 1161 |
| ogre | _idle | 256×64 | `79fe4ea1` | 4666 |
| ogre | _walk（=run） | 256×64 | `0de78b61` | 3796 |
| ogre | _die | 256×64 | `a1236aba` | 4808 |
| ogre | _remains | 64×64 | `e722f83d` | 875 |
| minotaur | base | 64×64 | `e640665c` | 1409 |
| minotaur | _idle | 256×64 | `52449c7f` | 5923 |
| minotaur | _walk | 256×64 | `81a05b99` | 3831 |
| minotaur | _die | 256×64 | `2a42d245` | 4544 |
| minotaur | _remains | 64×64 | `cafe41d6` | 509 |
| beholder | base | 64×64 | `1dcedf03` | 732 |
| beholder | _idle | 256×64 | `adf33b41` | 3028 |
| beholder | _walk | 256×64 | `0dee6cd8` | 3287 |
| beholder | _die | 256×64 | `fc07e38c` | 4181 |
| slime | base | 64×64 | `42fef38c` | 767 |
| slime | _idle | 256×64 | `d9d03fd2` | 3901 |
| slime | _walk | 256×64 | `1c68e216` | 3209 |
| slime | _die | 256×64 | `05dde4c0` | 3219 |
| faerie | base | 64×64 | `a335666f` | 679 |
| faerie | _idle | 256×64 | `6ded27c0` | 2998 |
| faerie | _walk | 256×64 | `ad4e171a` | 2167 |
| faerie | _die | 256×64 | `11da0bf0` | 1694 |

- 命名映射＝AI 线 `run` → 在仓 `<家>_walk.png`・base＝`<家>.png`（覆盖 32×32 旧件）・beholder／slime／faerie **⛔ _remains**（消解型・§H393 裁）。
- 每枚随件 `.import`＝照 knight 先例形制・⛔ 压缩改形。

## 二、批次与额度（⑲ 分写）

- **第一批＝ogre＋minotaur**（残尸型・10 枚＋2 .import）→ 我核验 → **第二批＝beholder／slime／faerie**（12 枚＋2 .import・⛔ remains）→ 我核验＝进仓结案。
- 额度＝起窗 **2 趟**（每批 1）・返工 **2 次**（每批 1）・⛔ 跨批挪用。

## 三、🔴 门控随动硬前置（动素材前先落・缺一即停手报我）

1. **GREY2 探针分母随动**：`resources/` 全树 `*_remains.png` 1→3（knight＋ogre＋minotaur）・不适用家 20→18・`checked/declared` 3→9・done 行「分母枚」期望值随动——**⛔ 硬编 true・⛔ 拿旧 1 枚期望蒙混・新期望值以本条为准**。
2. **`_DIE_IDS` 随动**（`validate.gd:2141` 表）：五家逐名入表・入表时机＝该家 `_die.png` 落仓同趟・⛔ 先入表后落素材。
3. **SCALE 臂 64 代家 1→3→5**：knight→+ogre/minotaur→+三家・逐批现读报我（knight 先例判据＝43.2⇄43.2・Δ=0 形制）。
4. **E1 指纹换代＝我裁**：每批落仓后跑 `SMOKE_META_FINGERPRINT=1` 腿・**新指纹值报我不自裁**・我出换代裁定件再对表。
5. **churn 白名单（我逐条给）**：钉 `SMOKE_SEED=12345`（裁 Y 附条）・不比对 `[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳・**GREY2 分母行属预期漂移**（对照腿与判腿皆按新分母）・其余断言行逐字同。
6. 门控套件照旧：validate `problems=0`・每探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0（⛔ 拿闸自证行计数・朴素子串坑照避）。

## 四、禁止（续册・增量）

24. ⛔ 动 `out_w4` 任何正典件・⛔ 自行重装配改字节（md5 不符＝停手报我・⛔ 修到像）。
25. ⛔ hurt 接线／加槽（候受击反应接线票）・⛔ 新存档字段／新 rng／新 ShaderMaterial。
26. ⛔ 自刷冻结表／⛔ commit／⛔ push（S48 收官归我）。
27. ⛔ 用 32 代「≤10 色」口径判 AI 件——AI 线门＝≤16 色（v2 规格 §三）・门禁链 0–7 落位照增补 v2 §三。

## 五、收讫定义

每批＝素材＋.import 落仓＋§三 六条全跑＋交件带 session 全串（裁 L）＋我独立复现（md5 逐枚・探针自跑・指纹我裁）⇒ 批结案；两批齐＝进仓结案⇒ 我刷冻结表＋README 一行＋`-c http.version=HTTP/1.1`＋`--force-with-lease` 推送＝**S48 收官**。