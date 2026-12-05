# SPR43 · 排产单 · 帧表工坊｜动作帧二十行（W8 八向）

> 作者令（2026-12-05）：**停止继续改最后那张图**（`gen/R1_右侧待机_v2.png`），作者对最后一张已满意，**直接出动作帧**。
> 本单性质＝**排产 + 裁定**，不是新口径：表头 v3（八开关）与裁-44…54 全部沿用，本单只加**生产真相、骨架唯一化判据、绫的落点规则、批次划分**。
> 我域内可写；`resources/`、`scripts/`、`scene/`、`D:\大纲` **一个字节都不许写**（本单全程零写入那四处）。

---

## 〇、四条裁定（本单新增，编号接裁-54）

### 裁-55｜R1 右侧待机线**收官**
- `gen/R1_右侧待机_v2.png`（**921,188 B／Dec 4 23:07**，我现读）定为**作者点头的造型参照件**。
- **v3 编辑轮作废**（不再做"2 倍放大件"的编辑轮）；**R1 掷数账就此封账**：3/3 已满，⛔ 再产生新掷、⛔ 再为它开新会话。
- ⚠ **名册一个字不改**：`reference/REGISTRY.md` 里它仍是「不合格锚，⛔ 再挂」（裁-40-8）。**"作者满意"＝造型参照，⛔ 等于锚资格**；发单通道唯一合法身份锚仍是 `gen/hero_d2.png`（896×1200／933,602 B／md5 `2c782f41`）。

### 裁-56｜动作帧走**程序化通道**（第二本账），第一批 5 行 18 帧
- 理由三条，都不是偏好：① 32px 格／11 色／硬边／≤9 不透明色这条线，扩散逐帧抖动进不来（我立的分工口径）；② 第二本账**零掷数、零发单**，效率与作者要的"别再磨"一致；③ 每行都能被五道闸＋坐标点名闸机检，不靠人眼。
- 交付物＝**每行一张 ops 正本 JSON ＋ 渲出来的预览 PNG**（预览只在 inbox，⛔ `resources/`）。作者要看的"动作帧图"由它来。

### 裁-57｜🔴 骨架唯一化判据＝**与现网 `resources/texture/W8.png` 对应行逐格 diff 最小**
- 判据可复跑（cwd＝`_tools/spr42_gemini_inbox`）：把候选骨架的 `frames[].ops` 用**生产渲染器** `spr25_art_gen.Sheet` 渲成 32×32，与 `W8.png` 的 `(row_id, col)` 格逐像素比 RGBA，**diff=0 者即锚**；非 0 者**一律排除并登记**（它们是改动过的变体，⛔ 当锚）。
- ⚠ **12 行有多个候选件**（同名不同件，见 §二）——⛔ 凭文件名挑、⛔ 凭"批次号新"挑。**diff 是唯一判据**；并列 diff=0 时取**字节最小**者，再并列取**文件名字典序首件**，并在判卡里写明"另 N 件 diff=0 等值"。

### 裁-58｜断缘绫落点规则（形态签名不变，落点逐行推导）
每行每帧必须满足（裁-40-3 身份闸照旧，本条只补"怎么落"）：
1. **接点**：绫的**末端**贴**铜牌（`COPPER`）右缘**。铜牌位置我已逐行量出（§三 表），right 块是 4×2（x16..19, y24..25），其余四块是 6×2（x13..18, y24..25）。
2. **形态签名**（可机检）：**1px 宽**；自上而下 **x 单调不增、y 单调不减**（绷直）；**全长 4px**；**⛔ 外伸轮廓**（逐行 `(x0,x1)` 与骨架恒等）。
3. **换色不加色**：绫只能由**已在场的格换色**得到（row 8 的做法：4 格 `BROWN→RUST_DIM`）。⛔ 新画像素（那会改轮廓、并且顶破色数）。
4. **色数**：加绫后单帧不透明色 **≤9**（我逐格数过余量，见 §一 末）。
5. **同名色防混淆**：该行**已有的 `RUST_DIM`**（right 块接缝暗部、die 塌落暗部）必须登记进 `non_identity_cells`（裁-46 落法），⛔ 让"接缝/塌落"与"绫"共用色名却没有坐标区分。
6. **点名**：绫的 4 格逐帧写进 `envelope.duanyuan_ling.cells`，由**坐标点名闸**（裁-47／裁-54）拿渲出来的栅格比对——`pinned` 是声明，声明⛔ 证明在场。

### 裁-59（**待裁**，本单不排 die 行）｜die 行的绫在场分档
- 冲突：裁-40-3 身份闸要求"绫逐帧必在"，而 die 末帧只剩 **24 px / 3 色**（我实测 row 3/7/11/15/19 的 f3），且 down/downright/right 的 die f1/f2 **已用 `RUST_DIM` 画塌落暗部**（8 格 / 2 格）。
- 我的倾向（**未裁，⛔ 你按它出表**）：**f0/f1 绫必在，f2/f3 允许随身体擦除**，但擦除顺序必须写进 `pinned`（`die_gate.erase` 非递减），并由点名闸**按帧分档**检查。
- ⇒ **die 行（3／7／11／15／19）本轮不排**，等这条裁完再开第三批。

---

## 一、我现读到的生产真相（作者与工坊都该按这个排）

### 1) 图集早就满了，缺的不是"帧"
`resources/texture/W8.png`：**128×640／RGBA8／4,055 B／md5 `fe13d914`** ＝ **4 列 × 20 行**（32px 格）。我逐格数了不透明像素：**20 行全部有帧**（idle 行 2 帧、其余 4 帧）。
行块＝**facing × 4**，块内顺序 **idle / walk / attack / die**：

| 行 | facing | 行 | facing |
|---|---|---|---|
| 0-3 | `down` | 12-15 | `upright` |
| 4-7 | `downright` | 16-19 | `up` |
| 8-11 | `right` | — | 镜像三向（`left`/`upleft`/`downleft`）⛔ 单独出表 |

（`GEN_W8-B01_row09.json` 的 `grid` 字段自报 `{"cols":4,"rows":20}`，与实测一致。）

### 2) 🔴 游戏今天只播 **6 行 / 22 帧**
`scripts/assets.gd:68-73`（我现读）＋ `:288-293` 的 specs：

| 常量 | 行 | 帧数 | fps | loop |
|---|---|---|---|---|
| `W8_ROW_IDLE` | **0** | 2 | 3.0 | true |
| `W8_ROW_WALK_DOWN` | **1** | 4 | 12.0 | true |
| `W8_ROW_ATTACK` | **2** | 4 | 12.0 | **false** |
| `W8_ROW_DIE` | **3** | 4 | 6.0 | **false** |
| `W8_ROW_WALK_SIDE` | **9** | 4 | 12.0 | true |
| `W8_ROW_WALK_UP` | **17** | 4 | 12.0 | true |

⇒ **图集里 20 行，游戏只取 6 行**；对角走（downright/upright）、非 down 的 idle/attack/die 都在图集里但**今天没被取用**。**排产优先级按"游戏真播"排，不按行号排。**

### 3) 🔴 断缘绫在现网图集里**一处都没有**
`RUST_DIM` 在 `W8.png` 里只出现在两类地方（我逐格量了坐标）：
- **right 块 8-11 的接缝暗部**：4 格竖线，`x=11 / 12 / 11 / 10`（row 9 四帧随走步 ±1 移动），`y=17..20`。**它会随身体动——这就是裁-46 判它"非身份件"的机检证据。**
- **die 塌落暗部**：row 3／7 的 f1＝8 格、f2＝2 格；row 11 的 f1＝12 格、f2＝5 格；row 15／19 全 0。
- `upright`／`up` 两块 `RUST_DIM` **全 0**。

### 4) 色数余量（我逐格数，判"能不能加绫"）
| 块 | 现色数 | 组成（frame0） | 加绫后 |
|---|---|---|---|
| `down` 0-3 | **8** | BONE BROWN COPPER GREY INK LIT RUST STONE（**无 RUST_DIM**） | **9**（顶格，合法） |
| `downright` 4-7 | **8** | 同上 | **9** |
| `right` 8-11 | **9** | 上列 8 色 ＋ **RUST_DIM** | **9**（只能换色，⛔ 加色） |
| `upright` 12-15 | **6~7** | BROWN COPPER GREY INK RUST STONE（**无 BONE、无 LIT**） | 7~8（余量充足） |
| `up` 16-19 | **6~7** | 同上 | 7~8 |

⚠ 顺带一条好消息：**`up`／`upright` 块 `LIT` 全为 0**（背视角不画灯芯光），**现网 `W8.png` 没有 `W.png` 那个"up 帧仍画灯芯光"的视角破绽**——表头 §五 `back_view` 那条对 W8 是**已满足**，⛔ 顺手去"修"。

### 5) 铜牌（`COPPER`）位置（绫的接点依据，我逐格量）
| 块 | 每帧格数 | bbox |
|---|---|---|
| `down`／`downright`／`upright`／`up` | 12 | `(13,24)-(18,25)` |
| `right` | 8 | `(16,24)-(19,25)` |

（die 行的后两帧铜牌会缩：row 3 f1→`(14,26)-(18,27)`、f2/f3→`(15,26)-(18,27)`。）

---

## 二、骨架唯一化表（裁-57，我实测；命令可复跑）

判据：候选件渲出的 32×32 与 `W8.png` 同格逐像素比，**diff=0 即锚**。非 0 者排除（表里标 ✗ 与 diff 数）。

| 行 | facing/pose | **选定的锚**（md5 前 8／字节） | 同 diff=0 的等值件 | 排除件（diff） |
|---|---|---|---|---|
| 0 | down/idle | `GEN_W8-B02_row00.json` `aecaeade`／4,187 | — | — |
| 1 | down/walk | `GEN_W8-B01_row01.json` `dbd9c82f`／8,082 | `GEN_W8-B01-R1_row01.json` `0b67a1a0`／8,101 | — |
| 2 | down/attack | `GEN_W8-B04_row02.json` `23a73c53`／7,775 | `GEN_W8-B04_row02_R1merged.json` `2a6f2461`／7,884 | ✗ `GEN_W8-B04_row02_down_attack.json` `dfd4ebcc`／8,553（**[0,75,82,25]=182**） |
| 3 | down/die | `GEN_W8-B06_row03.json` `9afd3291`／5,613 | — | — |
| 4 | downright/idle | `GEN_W8-B03_row04.json` `e45a6730`／4,246 | — | — |
| 5 | downright/walk | `GEN_W8-B01_row05.json` `15900653`／8,195 | `B01-R1_row05` `b69c8cf4`／8,214；`B01_row05_R1merged` `a47c777d`／19,964 | — |
| 6 | downright/attack | `GEN_W8-B05_row06.json` `5ef21528`／7,888 | — | — |
| 7 | downright/die | `GEN_W8-B07_row07.json` `2fbe437c`／5,736 | — | — |
| 8 | right/idle | `GEN_W8-B02_row08.json` `d1625a8f`／3,847 | — | ✗ 交付件 `GEN_W8_row08_right_idle_v1.json` `e7c33883`／15,109（**[4,4]=8**，＝每帧 4 格 `BROWN→RUST_DIM`，正是绫） |
| 9 | right/walk | `GEN_W8-B01_row09.json` `229d5446`／7,326 | `B01-R1_row09` `b20244ae`／7,345；`B01_row09_R1merged` `71cf1e43`／18,071 | — |
| 10 | right/attack | `GEN_W8-B04_row10.json` `4cb498d7`／7,361 | — | — |
| 11 | right/die | `GEN_W8-B07_row11.json` `ac4da3ab`／5,345 | — | — |
| 12 | upright/idle | `GEN_W8-B03_row12.json` `fad8ff24`／4,253 | — | ✗ `GEN_W8-B09_row12.json` `64b800fa`／4,787（**[3,3]=6**） |
| 13 | upright/walk | `GEN_W8-B01_row13.json` `ceed3a07`／8,209 | `B01-R1_row13` `0471b12a`／8,228；`B01_row13_R1merged` `060a46b5`／20,018 | ✗ `GEN_W8-B09_row13.json` `d5040378`／9,201（**[3,3,3,3]=12**） |
| 14 | upright/attack | `GEN_W8-B05_row14.json` `bfb5a0d1`／7,831 | — | ✗ `GEN_W8-B10_row14.json` `602f51f2`／8,932（**[3,3,3,3]=12**） |
| 15 | upright/die | `GEN_W8-B08_row15.json` `a5dd1f95`／5,606 | — | ✗ `GEN_W8-B10_row15.json` `21653490`／6,172（**[3,0,0,0]=3**） |
| 16 | up/idle | `GEN_W8-B02_row16.json` `60e5c36c`／4,474 | — | ✗ `GEN_W8-B09_row16.json` `02126c82`／5,058（**[3,3]=6**） |
| 17 | up/walk | `GEN_W8-B01_row17.json` `de831dc2`／8,582 | `B01-R1_row17` `9a180a24`／8,601 | ✗ `GEN_W8-B10_row17.json` `6ccaf7f6`／9,658（**[3,3,3,3]=12**） |
| 18 | up/attack | `GEN_W8-B06_row18.json` `0eea6db4`／8,558 | — | ✗ `B04_row18_up_attack` `f7376449`／9,056（**180**）；✗ `B11_row18` `3fab461c`／9,775（**12**） |
| 19 | up/die | `GEN_W8-B08_row19.json` `98d62bff`／5,783 | — | ✗ `GEN_W8-B11_row19.json` `91bd3c60`／6,409（**[3,0,0,0]=3**） |

⚠ **那些 diff≠0 的件不是垃圾，是"已经改过的尝试"**——保留、⛔ 删、⛔ 当锚；登记进本表即可。
⚠ `_R1merged` 三件（row 5／9／13）渲出来与图集**逐像素相同**（只是多了结构），所以"字节大"⛔ 等于"改过"——**只有 diff 会说话**。

---

## 三、第一批排产（裁-56）：5 行 18 帧

**顺序按"游戏今天真播"排**，不是按行号：

| # | 行 | facing/pose | 帧 | 锚 | 为什么先做 |
|---|---|---|---|---|---|
| 1 | **9** | right/walk | 4 | `B01_row09` `229d5446` | 游戏在播（`WALK_SIDE`），且**同体闸的对照件**（row 8 已交付要用它） |
| 2 | **0** | down/idle | 2 | `B02_row00` `aecaeade` | 游戏在播（`IDLE`，全朝向共用这一行） |
| 3 | **1** | down/walk | 4 | `B01_row01` `dbd9c82f` | 游戏在播（`WALK_DOWN`） |
| 4 | **17** | up/walk | 4 | `B01_row17` `de831dc2` | 游戏在播（`WALK_UP`），背视角 `LIT=0` |
| 5 | **2** | down/attack | 4 | `B04_row02` `23a73c53` | 游戏在播（`ATTACK`，`loop=false`） |

**第二批（10 行，本单不催）**：4／5／6／8／10／12／13／14／16／18 —— 其中 **row 8 只补腿**（裁-44：交集／R2 双渲／真渲染／坐标点名＋`gate_exit_code`），⛔ 重出。
**第三批（5 行，等裁-59）**：die 行 3／7／11／15／19。

### 每张表的交付规格（缺一项＝不收）
1. **v3 表头全块**：`meta`（含 `caliber`／`slots_allowed`／`dispatch{kind,consumes_roll,roll,session,send_owner}`／`anchor{registry,visual_canon,geometry_skeleton}`／`provenance`）／`pinned`／`envelope`／`frames[].ops`／`_selfcheck`／`model_claim`／`workshop_verdict`。
2. **`provenance = procedural`**、`dispatch.consumes_roll = false`（第二本账，**本批零发单、零掷数**）。
3. **`anchor.geometry_skeleton`** 填 §二 选定锚的**路径＋md5**；`visual_canon` 填 `gen/hero_d2.png`（`2c782f41`）——⚠ 它是**造型参照**，⛔ 图像锚，程序化通道⛔ 需要图像锚（裁-35-2）。
4. **`envelope.duanyuan_ling`**：`color=RUST_DIM`、`cells`＝逐帧 4 格、`identity_gate` 引用裁-40-3、`amp=[0,0]`（idle）／按裁-58 走（walk 允许随身体 ≤1px，⛔ 超 1px）。
5. **`pinned`**：`frames`／`fps`／`frame_ms`／**`loop`**／`ops_frames`／`lamp_center_x=16`／`lighting_rule`／`identity_elements_present`（墨笠／帽檐／矿灯(LIT)／空白铜牌(COPPER)／断缘绫(RUST_DIM)）／`erase_ops`（idle/walk/attack **≥3 处**）／`forbidden_in_frame`（背视角另加「⛔ 灯芯光」）。
6. **`non_identity_cells`**：该行已有的 `RUST_DIM`（接缝／塌落）逐格登记，⛔ 与绫混用色名。
7. **五道闸＋坐标点名闸**全绿，且 `workshop_verdict` 写进 **`gate_exit_code`** 与六条腿（交集／尺子／同体 `--against`／R2 双渲／真渲染／坐标点名）。
8. **预览 PNG**：8× 与 1× 两张，**只在 inbox**（`GEN_W8_rowNN_<facing>_<pose>_v1_preview.png`）——这是作者要看的"动作帧图"。

### 门控命令（每行固定跑，⛔ 省步）
```bash
cd D:/Create/Game/test-1/_tools/spr42_gemini_inbox
python audit_frame_table.py --json GEN_W8_rowNN_<facing>_<pose>_v1.json; echo "rc=$?"
python gate_row08.py        GEN_W8_rowNN_<facing>_<pose>_v1.json; echo "rc=$?"
```
- **同体闸**（尺子 `audit_frame_table.py:797` 原话：「必须与对照 walk 的 frame0 逐行相同（同体闸）→ hard/REJECTED；attack/die 只报不判」）：**idle 行必须 `--against` 同 facing 的 walk 锚**（row 0 ↔ row 1、row 8 ↔ row 9）——这是**硬**闸，⛔ 省；**attack 行**也带 `--against` 同 facing walk 锚（只报不判，但读数要进判卡）；**walk 行自己就是对照件**（⛔ 拿 walk 对 walk 当证据）；**die 行**按裁-59 待裁，本轮不排。
- **闸 0 必须短路**（裁-52）：越界色／非法图元非空时**先印「判定汇总＋指纹」再非零退出**，⛔ 让 traceback 顶替裁定。
- **闸 1 打印要标名**（裁-48）：`pass0=[..] pass1=[..] 相等=True`。
- **交集闸两侧写死名单＋出处行号**（裁-53）：左侧＝`spr25_art_gen.py:31-41` 的 **11 名**，⛔ 用 `dir()`／`hasattr` 反射取；右侧＝表内 `slots_allowed`，启动时双向 diff。
- **`pinned` 必须被消费**（裁-54）：坐标点名闸拿 `pinned`／`envelope.*.cells` 去比**渲出来的栅格**。

### 禁止事项
- ⛔ 写 `resources/texture/W8.png` 或任何 `resources/`、`scripts/`、`scene/`、`D:\大纲`；⛔ 复制图片副本（名册按路径＋md5 认定）。
- ⛔ 把 `gen/R1_右侧待机_v2.png` 当锚（裁-55）；⛔ 把 `hero_d2.png` 当生产入库依据。
- ⛔ 单独出 `left`／`upleft`／`downleft`（镜像＝ops 做 `x -> 31-x` 再整帧平移使灯簇中心回 x=16，镜像件填 `mirror_of`）。
- ⛔ 为过闸改任何断言口径；⛔ 用「尺子不红」当改动已 ACCEPTED 骨架的理由（裁-46(c)）。
- ⛔ 发单、⛔ 点发送、⛔ 占 R1 掷数（本批全程第二本账）。

### 回报格式（每行一张判卡 + 一张增量表）
```
row_id=N W8.png <facing>/<pose>   锚=<文件> <md5前8>  绫cells=<逐帧>
实测 opaque_px=[...] 不透明色=[...] LIT=[...] 帧间差占比=[...] 色数=[...]
五道闸+点名闸: 交集 rc= / 尺子 rc= / 同体 rc= / R2 rc= / 真渲染 rc= / 点名 rc=
判定: ACCEPTED | REJECTED(具体违反) | REROLL(附重出指令原文)
```
增量表：**改前／改后 md5 逐件列**（本轮你已立的口径照旧），⛔ 事后补"改前值"。

---

## 四、我这边的账
- 本单全部数字＝我现跑（`PIL` 读 `W8.png` 逐格计数 ＋ `spr25_art_gen.Sheet` 渲骨架做 diff ＋ `sed` 读 `scripts/assets.gd:68-73/288-293`），⛔ 抄工坊清单、⛔ 抄我自己的旧稿。
- 本单**零写入** `resources/`／`scripts/`／`scene/`／`D:\大纲`；`production/sprint-43/` 内只新增本件。
- 欠账照旧：《造型转写单》、`SPR43_实施单_编程侧_格子升档与图集重排`、冻结表缺的 4 个 `.gd`、收官刷 `SPR21-FROZEN.md5` 与 README 一行。
