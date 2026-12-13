# SPR46・实施单・编程侧・敌人缩放口（票-1 施工面）・v1

- 撰写：编程侧・12-09 20:3x・扫描时刻 **2026-12-09 20:36:10**（本单内所有行号／枚数均为该时刻现读）
- 依据：`SPR46_主理人裁定_run44与第八轮两票落点_v1.md` §三（裁-1／裁-3）・§四-4・§四-3／`SPR46_主理人裁定_两处授权冲突与映射比律_v1.md` §三（映射比律）
- 🔴 **本单只写施工面，⛔ 现在动代码**：`slug.gd`＝`SPR21-FROZEN.md5:32`・`data.gd`＝`:11`・批次与冻结表重录由主理人排・⛔ 插队。
- 前置关系：本单的实施对象是 **B 线（敌升 128 后的屏上守恒）**；A 线（`prop_vine` 补登记）与闭环闸第二段同批・见 §六。

---

## 一、要解决的问题（一句话）

敌人源格从 32 升到 128（×4），**屏上尺寸必须不变**（作者第八轮・票-1 逐字：「敌也升 128，但先加缩放口・屏上尺寸保持 96 px 不变」）。缩放口 = 一个把「源格尺寸」与「屏上尺寸」解耦的乘子，落点必须选在**不会被动画通道覆写**的那一层。

## 二、落点裁定与现读证据

### 2.1 缩放口落 **节点 `scale`**（`slug.gd`），⛔ 落 `sprite.scale`

`sprite.scale` 在全仓是**动画／效果通道独占**——现读 11 处直接覆写（不是乘性）：

| # | 位置 | 现读语句 |
|---|---|---|
| 1 | `scripts/slug.gd:1108` | `sprite.scale = Vector2(0.8, 1.0)` |
| 2 | `scripts/slug.gd:1110` | `sprite.scale = Vector2(1.0, 0.8)` |
| 3 | `scripts/slug.gd:1115` | `sprite.scale = Vector2.ONE)`（timer 回调尾行） |
| 4 | `scripts/player.gd:267` | `sprite.scale = Vector2(_hero_scale(), _hero_scale())` |
| 5 | `scripts/explosion.gd:22` | `sprite.scale = Vector2.ONE * scale_f` |
| 6–10 | `scripts/pickup.gd:52/59/70/80/89` | `_sprite.scale = Vector2(1.4,1.4)/(1.3,1.3)/(1.1,1.1)/(0.6,0.6)/(0.75,0.75)` |
| 11 | `scripts/secret_wall.gd:23` | `_sprite.scale = Vector2(1.5, 1.0)` |

复现命令（本单计数即此条）：
```
grep -rn "sprite\.scale\s*=" scripts/ | head -15
```

⇒ 基准尺寸若放 `sprite.scale`，敌人**受击那 0.08 s** 会被 #1/#2/#3 抹成 `Vector2.ONE` 或挤压值・敌人当场跳尺寸。该缺陷只在被打的瞬间出现・静态门与单帧截图都抓不到。

⛔ 走「把挤压改成乘性」那条路：要动 `S41-R99-V` 已裁口径・风险大于收益（主理人 §三 已裁）。

⚠ 顺带澄清一处容易误读的类比：`player.gd:267` 的主角基准尺寸**正是**落在 `sprite.scale`（由 `_hero_scale()` 供），且 `_ready()` 里只此一处挂点・所以主角今天没有受害——因为主角没有 `slug.gd:1108-1115` 那种受击挤压通道。**敌人有**・所以同一落点对敌人不成立・⛔ 拿主角的既有做法当敌人的先例。

### 2.2 三行施工面（现读原文 → 目标形态）

`slug.gd` 里 `scale`（节点属性）的**全部写入点**现读＝3 处：

| 行 | 现读原文 | 目标形态（⛔ 现在写） |
|---|---|---|
| `:161` | `scale = Vector2.ONE` | `scale = Vector2.ONE * _src_unit_comp()` |
| `:182` | `scale = Vector2.ONE * float(_cfg["scale"])` | `scale = Vector2.ONE * float(_cfg["scale"]) * _src_unit_comp()` |
| `:229` | `scale = Vector2.ONE * float(_cfg["scale"])` | `scale = Vector2.ONE * float(_cfg["scale"]) * _src_unit_comp()` |

`_src_unit_comp()` ＝ **源格放大补偿系数**・唯一职责是把「源格 ×4」抵消掉・与玩法体型档 `data.gd["scale"]` 正交。

🔴 **补偿 ⛔ 按族写死 32，必须按每枚素材实际 IHDR 宽算**（主理人 §四-3）：
- 现扫 `resources/texture/monsters/` 21 枚 IHDR：`{(32,32): 20, (20,8): 1}`・非 32 方格只有 `shadow.png 20×8`。
- ⇒ 补偿是**分轴**的（w 用 `tex_w/基准`・h 用 `tex_h/基准`）・`shadow` 单列（PC-1 那 24 枚红样就是它的证据・见 §四）。
- 该条已在探针侧先落：`_tools/s46_zoom128/zoom128_probe.gd` 的 `_pc1_place()` 把 `ftex.get_size()` 的 x/y 存进 `placed`・`_pc1_measure()` 按 `exp_rw = tex_w·s_cfg/(HERO_CELL·HERO_SCALE)`、`exp_rh = tex_h·s_cfg/(HERO_CELL·HERO_SCALE)` 分轴判・⛔ 用「剔除 shadow」当修法。

### 2.3 主角侧不动

`player.gd:267` ＋ `_hero_scale()`（`:709-714`・读 `SMOKE_HERO_SCALE`・缺省 0.25・`v>0` 才生效）是**已存在的生产缩放口**・本单 ⛔ 碰它。裁-3 亦明令 ⛔ 动主角屏上尺寸、⛔ 动敌我比例去「拉开体型差」。

## 三、映射比律下的三档（作者判断栏・⛔ 我据此替他拍）

律：**视野只由 `ZOOM` 管・体型只由 `node.scale` 管・清晰度只由积 `r_map = scale × ZOOM` 管**・三件事不是一件事。

| 档 | `SMOKE_HERO_SCALE` | `ZOOM` | 主角屏上宽 | r_map＝买到源格细节 | 视野（格＝16 单位） | 体型（格） |
|---|---|---|---|---|---|---|
| **C0 现盘** | 0.25 | 3.0 | 96 px | **0.75 ⇒ 4 取 3・丢 25%** | 26.67 × 15 | 2.00 |
| **A 保视野** | 1/3 | 3.0 | 128 px | **1.00 ⇒ 一格不丢** | 26.67 × 15（不变） | 2.67 |
| **B 保体型** | 0.25 | 4.0 | 128 px | 1.00 | 20 × 11.25（缩 25%） | 2.00 |

- 「屏上保持 96 px」本身就是损失・⛔ 把 96 px 当无损目标（主理人 §三 更正：是 4 取 3・⛔ 我上一封的「4 取 1」）。
- 作者的诉求「⛔ 降画质换视野」在 **A 档不需换**・代价被挪到他没说不要的那一维（体型）。
- ⛔ 拿缩放口凑 96：`0.75/z` 那组数是推算、是设计目标・本单 ⛔ 用它当实测。
- 🔴 **边界态必随附**：`r_map=1.0` 只在「1 屏 px ＝ 1 帧缓冲 px」时成立。现读 `project.godot`：`window/size/viewport_width=1280`・`viewport_height=720`・`window/stretch/mode="canvas_items"`・`window/stretch/aspect="keep"`・`textures/canvas_textures/default_texture_filter=0`（Nearest）・**未设 `default_clear_color`**（`grep -c default_clear_color project.godot` = 0）。⇒ 窗口一旦不是 1280×720 的整数倍・`canvas_items` 会重采样・r_map 即破・三档的清晰度差全部作废。

## 四、🔴 新增断言（裁-1 的唯一可证伪形式）・不是复用现有 19 条

**受击窗口内（0.08 s）敌人节点 `scale` 逐帧不变；屏上宽度的变化只允许来自挤压系数 0.8 或 1.0。**

- 判据形态：对每个受击帧序列・`node_scale` 的取值集 ⛔ 出现 `1/0.6`、`1/2.4` 一类跳变（`data.gd` 值域现读 0.6..2.4・17 个唯一值・`"scale"` 出现 37 处）；`spr_scale` 只允许 `(0.8,1.0)`／`(1.0,0.8)`／`(1.0,1.0)` 三值。
- 出现「受击瞬间节点 scale 变了」＝红・出现「屏上宽变了但挤压系数没变」＝红。
- ⛔ 静态门（`validate.gd` 的 19 条）能覆盖这条：该断言要**跑帧**才有样本・所以先落 `_tools/` 只读刀（现读 `PC1|W` 行已带 `spr_scale=`／`node_scale=`／`mod=` 三列・样本已在攒）。
- 🔴 落 `validate.gd` 必须与闭环闸**同批**（`SPR21-FROZEN.md5:38`＝`402b4c44…`・盘上逐字一致・仍是未动状态）・⛔ 单独开一次冻结表重录。

## 五、验收（施工后必跑・七件套之外）

1. 三档各跑一次八宫格・`PR-0` 全 PASS・`dev` ≤ 1.5 px・⛔ 放宽容差。
2. `single_source` 行必须 OK：日志 `hero_scale_env` 与实取值同数（探针侧已实现・`HERO-SCALE-SRC` 行）。
3. 受击窗口断言（§四）红样＝0。
4. `shadow` 在分轴判据下自动落绿・⛔ 用剔除当修法・若仍红就是真缺陷。
5. 敌我屏上宽比值改前改后逐 id 对齐（`r_meas` 集合不变＝补偿没走偏）・容差 `abs(diff) < 1e-4`（float 精度・该容差已写进口径 PC-1 节）。

## 六、批次归属（等主理人排）・⛔ 插队

| 批 | 内容 | 冻结面 |
|---|---|---|
| S46 收官一刀 | `assets.gd` 补 `prop_vine` 1 行 ＋ 闭环闸搬进 `validate.gd` ＋ §四 受击断言 | 重录 `assets.gd`＋`validate.gd` 两枚・**一次** |
| B 线批次（本单） | `slug.gd` 三行缩放口 ＋ `data.gd` 若需补 `src_unit` 字段 | 重录 `slug.gd`（＋`data.gd`） |
| ⛔ 本批不做 | 删 4 枚 `wpn_*`／`icon.png`（作者第九轮・票-2 已裁「只改文档标注・文件不动」）・P-1 commit（等收官＋冻结表手刷） | — |

## 七、本单里我尚未坐实的两件（不藏）

1. **`_src_unit_comp()` 是常量还是按纹理查表**：若 `shadow` 走分轴补偿，节点 `scale` 就得是 `Vector2(cx, cy)` 非均匀——而 `slug.gd:1108-1110` 的挤压正是非均匀的・两者会叠乘出第四种形态。需要主理人裁：⛔ 让 `shadow` 进节点 scale 补偿（它只该是贴地影子）、还是把影子从 `node.scale` 通道里隔离。
2. **探针与生产的单位差**：探针 R 台把瓦片注入成 128 世界单位（`NEW_TILE=128`）、相机 `zoom=z`、而 `z = ZOOM/8`（现读 `ARMS := [1.0, 0.75, 0.5, 0.375]` ↔ 口径 §29 的 `w_expect = 32 × ZOOM_target`）。⇒ 探针里主角屏宽 ＝ §三 那组生产值的 **1/8**（C0 在 z=0.375 档实测 12 px ↔ 生产 96 px）。三档跑读的是**比值与边行为**・⛔ 把探针的绝对 px 当 §三 表里的屏上宽报。
