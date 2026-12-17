# SPR48・主理人核验・留痕层（地面残尸）与作者四裁＋一处跨代陷阱・12-15

被核面＝`scripts/game_main.gd`（留痕五函数）・`scripts/assets.gd:224–279`（灰版唯一像素生产者）
原票＝`production/sprint-48/SPR48_实施单_留痕层落仓_编程侧.md`（`SPR48-IMPL-RESIDUE`）・实稿＝`SPR48_设计实稿_留痕层落仓_地面残尸.md`
取证＝现读代码逐行＋两趟 headless 实验（`_tools/spr48_scene/hm_region_clip.gd`／`hm_region_clip2.gd`・stdout 已贴）・⛔ 采信任何窗自报

## 一・结论（在前）

1. **作者四条亲裁＋今日新增的 scale 裁＝盘上代码逐条已满足・本批 ⛔ 改动留痕一行**。这不再是「待起草」的活，是**已落地待结案**的活。（🟡 我交接位里那句「《留痕层落仓》实施票＝待起草」＝**腐烂旧账・近失**：照它起草就会重复出票・落第一笔前现读拦下。）
2. **唯一残留代价要如实挂账**：留痕不继承 `slug.scale`，故 elite（knight 1.35）死亡末帧 → 留痕出现那一拍，剪影线性尺寸**缩约 26%**（推算值・⛔ 冒充实测）。＝作者「统一 1.0」裁的直接后果，**接受并登记**，去留等可玩后目视。
3. 🔴 **发现一处跨代静默陷阱（本件真价值）**：灰版末帧索引式 `cells = int(宽 ÷ MONSTER_WALK_CELL)` 把**全局格径常量**当成**该条带的真实格宽**。今天 `MONSTER_WALK_CELL == 32` 与盘上全部 die 条带／remains 尺寸一致 ⇒ 无症；`格径编程票` 把常量改 64 的那一趟，只要有任何一家仍是 32 代件，就会**不报错地**产出两种错留痕（实测见 §三）。⇒ 该票硬前置加一条＋一条机检门（草案 §四）。

## 二・逐裁对表（引句子为主・行号仅本轮现读）

| 作者裁（正典） | 盘上事实（现读原文） | 判定 |
|---|---|---|
| ① 单层⛔封顶・全部留存（天然上界 ≤24/层）・清的唯一时机＝`next_floor` | `_residue_records` 无上限常数・无淘汰分支；`game_main.gd:5038` 在 `floor_num` 之后、`_clear_calamity_effects` 之前调 `_residue_clear_floor()`；`:5669` 函数体 `pending.clear()`＋`records.clear()`＋逐子 `queue_free()`，注释钉「`next_floor` 本批唯一改动者・⛔ 顺手挪那句」 | ✅ 成立・无封顶＝符合「⛔ 封顶」 |
| ② 变灰不退场（去色＋压暗）・与「不做淡出／腐化」并存须分写 | `assets.gd:247` `var lum = (c.r*0.299 + c.g*0.582 + c.b*0.114) * 0.72` → `set_pixel(Color(lum,lum,lum,c.a))`；`:245–246` `if c.a <= 0.0: continue`（透明像素 RGB/α 逐字不动）；`game_main.gd:5649` `s.region_enabled = false`・⛔ material／shader | ✅ 「去色」「压暗 0.72」「不退场」「无淡出」四事同页可分写 |
| ③ 小怪整具／elite 只留残肢・⛔ 继承 knight 1.35 | `game_main.gd:5595–5597` 先取 `remains` 档、空则回落 `body`；`:5593` `var fam = cfg.get("tex", vid)`（贴图家名・⛔ variant id）；`assets.gd:277` 注释「`<家>_remains.png` 附件在不在决定一切・⛔ 按 variant id 或 scale 分档」；`:5577` 「⛔ 读 `slug.scale`（尺度不进留痕）」 | ✅ 档＝资产驱动・scale 不进 |
| ④ 不淡出腐化／不参与任何判定（两条默认） | 无 tween・无 alpha 动画・无 shader；`:5578` 起全链只**计数**（`_residue_stat` 九字段）不改状态；宿主层 `z_index = -8`（`:216`）在 entities 之下 | ✅ |
| 🆕 今日新增：留痕显示 scale 统一 **1.0** | `game_main.gd:5645–5650` 建 `Sprite2D` 全程**未设 `scale`**＝引擎默认 (1,1)；且 `:5577` 明确禁止读 `slug.scale` | ✅ **作者裁＝现状**・⛔ 任何改动 |
| 约束：⛔ 逐实例 `ShaderMaterial` | 无 material・灰版在 `assets.gd` 一次性生成并 `_cache` 按族存（`:257–263`） | ✅ 按家共享一枚 |
| 约束：⛔ 新素材进 `resources/`・⛔ 新 rng・⛔ 新存档字段 | `ImageTexture.create_from_image` 运行时产・零 `randf`・records 只在内存（换层即清） | ✅ |

## 三・🔴 跨代陷阱（实测两次・非推演）

灰版取末帧的算式（`assets.gd:236–241`）：

```
var cell := MONSTER_WALK_CELL
var cells: int = maxi(1, int(img.get_width()) / cell)
var last: int = cells - 1
var g: Image = img.get_region(Rect2i(last * cell, 0, cell, img.get_height()))
```

它假设「条带真实格宽 == 全局常量」。**今天成立**（常量 32・盘上 die 12 枚全 128×32・remains 全 32×32）。常量改 64 而任一家庭仍留 32 代件时，两种后果都**静默**：

- **A・两格拼成一枚**（die 128×32 被当 2 格读）：`cells=2・last=1・region=(64,0,64,32)` ⇒ 返回 64×32，实测其 `x=0` 与 `x=32` **两个位置都有墨**＝把第 3、4 帧并排塞进同一枚留痕。玩家会看见**地上躺两具**。
- **B・锚点偏左＋透明右半**（remains 32×32 被当 64 宽取）：`region=(0,0,64,32)` ⇒ Godot **不裁剪、按请求尺寸返回**，越界区实测＝`(0,0,0,0)` 纯透明。于是 64×32 的纹理里美术只占左半，`Sprite2D` 原点居中 ⇒ 剪影中心相对尸体位置**左移 16 源像素（0.5 降显＝8 屏像素）**。
- 实验逐字（headless・`--quit-after 120`）：
  `[R2] 32x32・region(0,0,64,32) -> 64x32（越界右）`・`[R3] 32x32・region(0,0,32,64) -> 32x64（越界下）`
  `[P1] …x=31 (0,1,0,1)・x=32 (0,0,0,0)・x=63 (0,0,0,0)`・`[P2] …x=0 (1,0,0,1)・x=32 (0,0,1,1)`
- 🔴 **两式皆无 `[ERR]`、无 SCRIPT ERROR**＝现有门控一律看不见它。这正是我口径里「假绿」的最坏形态：**功能活着、像素错着**。

## 四・处置（分两趟・本批不动代码）

1. **本批（S48）**：留痕层**结案**，⛔ 任何改动；本件即结案依据。scale＝1.0 与四裁的对表进《波次总表》一行。
2. **`格径编程票`（下一趟・变面链⑪上在「knight 升格令」之后）・硬前置新增两条**：
   - 🔴 **H-新1**＝`MONSTER_WALK_CELL` 32→64 与「全部在册家的 `*_die.png`／`*_remains.png` 换成 64 代」**必须同趟落地**；做不到就 ⛔ 改常量（宁可分两趟：先换件、后改常量）。
   - 🔴 **H-新2**＝同趟加一条机检门（草案・归编程侧落地）：逐家现读 `int(条带宽 / MONSTER_WALK_CELL)` 与该家声明格数、`remains` 边长与该常量，**不符即红并打印 `家／宽／高／常量／算得 cells／算得 last`**；透明越界形态（§三-B）用「`region` 返回宽 == 请求宽 && 末列 α 全 0」作负测。⛔ 靠肉眼看地上有几具。
3. 我欠的两件照旧：`validate.gd:1743` 那句「再回退地精」折进落地单 `9a5a6a13` §二・第 4 处连带；帧表窗 v5 回来后一次复核定稿。

## 五・面链（现读・尺＝md5-8／字节／LF）

`scripts/assets.gd` **4a12c7af**／34,876／LF775・`scripts/game_main.gd` **aad65aef**／555,880／CRLF・`scripts/validate.gd` **c41bfbf3**／123,084／LF2,410（三面本批未动）・实验面 `_tools/spr48_scene/hm_region_clip.gd`／`hm_region_clip2.gd`・knight 阶段 A 旧代 `_tools/spr48_art/s48_r6_wave3/out_w3kn5/knight_die.png` **65a27a60**／256×32・`knight_remains.png` **ad05119a**／32×32・盘面 `resources/texture/monsters/` 59 枚・die 12 枚全 128×32・**无 `knight_die.png`**・本核验件与 §H344 同批
