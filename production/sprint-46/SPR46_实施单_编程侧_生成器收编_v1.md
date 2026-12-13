# SPR46 实施单 · 编程侧 · 第〇批 生成器收编（受控美术产线目录）

> 出单：【六道卷游戏 · 主理人】2026-12-09 17:3x ｜ 接单：S45 · 编程侧 · 接线 v5 与门控
> 依据：作者第四轮一票「**授权提交（推荐）**」——票面正文＝「编程侧把 `_tools/spr25_art_gen.py` 与
> `_tools/zhuliren_scratch/build_hero128.py`（含 `verify()` 自检）复制进受控 `tools/art_pipeline/`，
> **并做一次 `git add` + commit（⛔ push）**」。
> 本单**照作者的形状执行**，但名单按我本轮现扫的依赖图与文件头自述**做过一次修正**（见 §二 的 ⛔ 项）——
> 修正的根据全部写在 `production/sprint-45` §九十八 四，可核。

---

## 一、这一批到底解决什么（一句话）

让「美术是怎么被造出来的」这件事**第一次进版本库**。今天 `git ls-files _tools` = **0**、
`git ls-files tools` = **47**，而受控 47 枚只有 audio_pipeline／vfx_pipeline／attack_timeline／vfx_lab，
**零枚美术生成器**——也就是说现网 113 张 PNG 里 83 张 `generated/` 的产地在 gitignored 目录里，
任何人重建仓库都会得到**代码在、图没了**。本批只做一件事：把产线本体搬进受控区，并装一台
「两处各自腐烂」的检测机。**⛔ 本批不动任何像素、⛔ 不动任何 `.gd`。**

---

## 二、收编对象（四枚复制 + 两份新写）

| # | 目标（新建） | 源（原地不动） | 源身份（主理人 17:2x 现扫，MD5-8／字节） | 为什么是它 |
|---|---|---|---|---|
| 1 | `tools/art_pipeline/pngio.py` | `_tools/spr42_gemini_inbox/_palette/pngio.py` | `165d8a86` / 7 566 | 纯标准库 PNG 读写 + `median_cut`／`nearest_map`，**被 32 枚脚本 import**，是全项目像素工具的底座 |
| 2 | `tools/art_pipeline/spr25_art_gen.py` | `_tools/spr25_art_gen.py` | `6cebb4ac` / 20 076 / LF 516 | **十色基准表（INK…COPPER）+ `write_png` + `verify()`** 的唯一真相源，被 **11 枚** import；文件头即现网口径正文 |
| 3 | `tools/art_pipeline/spr26_art_gen.py` | `_tools/spr26_art_gen.py` | `3d5e6951` / 19 187 / LF 502 | 同口径的后继（自述「在 S25 调性基础上二次赋魂，同名同路径同尺寸同格式覆盖」）；只收前任会让受控目录指向已被覆盖的旧造型 |
| 4 | `tools/art_pipeline/build_hero128.py` | `_tools/zhuliren_scratch/build_hero128.py` | `777d518c` / 8 895 / LF 202 | 主角 128 切帧／归一化／量化的唯一实作，被帧表工坊 **9 枚** import。**⚠ 已知例外：它 `import PIL`，且产物未量化到十色**（见 §五） |
| 5 | `tools/art_pipeline/ART_PIPELINE.md` | （新写） | — | 口径正文，逐条见 §三 |
| 6 | `tools/art_pipeline/verify_pipeline.py` | （新写） | — | 收编完整性机检，判据见 §四 |

### ⛔ 明确不收（写进 ART_PIPELINE.md 的「未入库清单」，不要留悬念）

- `_tools/spr34_gen.py`（`b248ebbd`／21 135）——文件头逐字：**「ComfyUI 本地 SDXL 概念稿生成器（中间态，永不入库）」**。
- `_tools/spr34_pixel.py`（`e5d4108d`／19 030）——文件头逐字：「产物只落 `_tools/_artgen/`（gitignore 内）；**⛔ 不写 resources/texture/，不覆盖任何现用图**」。
- `_tools/spr35_frames.py`（`253b1c1c`／20 343）——文件头逐字：「临时件，落 `_tools/`（已 gitignore），**不进版本库、不写 resources/**」。
- `_tools/zhuliren_scratch/check_hero128.py`（`6c48b251`／1 265）——一次性预览件，且 `from PIL import Image`。
- 任何 `_amend_runlog_*`／`_patch_round*`／`knife*_execute.py` 一类**文档刀**——它们命中我的机检只因为文件头提过 `resources/`，**提过 ≠ 写过**。

> 🔴 这三条「自述不入库」的件**恰好都是 SDXL／Comfy 通路**。

### 🔴 升级规（12-09 18:3x 本回合追写，来自正档 §一〇〇）：**孤儿产物一律必收**

**⛔ 只按「脚本在不在盘」决定收不收。必须反过来查一遍**：凡是「**现盘有在册产物、产地脚本已不在盘**」的，一律升级为**必收**——哪怕只能收到「**从现盘产物反推规格**」这一层（尺寸／格式／色数／逐格坐标），⛔ 留成「查不到产地」就算完了。

**为什么现在才写这条（已发生过一次，不是风险预言）**：`scripts/assets.gd:126` 逐字写着 Boss 专武 14 枚「由 `_tools/spr36_icons.py` 程序化绘制」，而该脚本**已不在盘**；盘上唯一提 `wpn_bw` 的 `spr36_knives.py` 那 3 处全是**门控字符串**（查 `weapons.gd` 残留 `"u_bw_fake"`），**零绘制逻辑**。图在册、图在盘、产地没了。

⇒ 本批除了原列四枚复制，**额外交一份《孤儿产物名单》**：扫 `resources/texture/**`，对每一枚（或每一族）回溯「谁写了它」，分三态打印 `LIVE（产地在盘）/ ORPHAN（产地不在盘）/ MANUAL（无产地，手工件）`。**ORPHAN 那一栏必须非空也至少含 `wpn_bw_*` 14 枚**；⛔ 本批为它们重写生成器（那是第①批的事），也⛔ 把「查不到」写成「没有」。收它们等于把作者明令不入库的东西塞进受控区——
> 按作者「废案当作从来没有」的既有指令，本批不仅不收，`ART_PIPELINE.md` 里也**只列名字与不入库理由，不复制内容**。

---

## 三、`ART_PIPELINE.md` 必须写到的六条（逐条有盘上出处，⛔ 抄本单措辞）

1. **纯标准库**：生成侧只允许 `struct` + `zlib`（`spr25_art_gen.py` 文件头逐字：「纯标准库：struct + zlib，无 Pillow / 无 AI 文生图」）。**已知违例：`build_hero128.py` 带 PIL**——本批如实登记，⛔ 顺手重写（重写＝换像素，属第①批的活）。
2. **十色索引基准表**：`INK, GREY, BROWN, STONE, BONE, RUST, RUST_DIM, LIT, CYAN, COPPER`（`spr38_icons.py` / `spr40_wpn_icons.py` 逐字从这里 import）。
3. **硬边、⛔ 抗锯齿、⛔ 羽化**：`spr40_wpn_icons.py` 文件头逐字「⛔ 复制第二份 PNG 编码／色表，那是"两处各自腐烂"的标准形状」——本批的 `verify_pipeline.py` 就是这条的**检测器**。
4. **网格图集**：`W.png 160×288 = 5×9 格 @32px`、`源石虫.png 96×192 = 3×6 格 @32px`（生成器文件头正文）。
5. **覆盖式生成**：同名同路径同尺寸同格式，「换图不改代码」——由此得本批最硬的一条禁令：**⛔ 运行任何生成器的 main**（跑一次就覆盖现网在册图，而那批图不在冻结表里，事后无从发现）。
6. **实测色数分布**（我本轮 `_tmp/s45_r178_palcheck.py` 现扫，逐枚）：`monsters/` 21 枚 **3–9 色**・`generated/` 打样 12 枚 **2–8 色**・`cellar_bg.png` **恰 10 色（PAL 索引）**・`hero128_atlas.png` **292 色 / 半透明 0**・`道具ui.png` **87 色 + 19.4% 半透明**・`动态瓦片.png` 23 色 + 6.1%。
   ⇒ 这条是「**十色口径只对程序化精灵族成立**」的证据，⛔ 在文档里写「全仓 ≤10 色」。

---

## 四、`verify_pipeline.py` 的判据（必须可证伪，我会独立复现）

纯标准库、只读、⛔ 写任何 PNG。输出逐枚打印，不给汇总一个"PASS"就完事：

- **V-1 逐枚相等**：受控副本与 `_tools/` 原件的 **MD5-8／字节数／LF 数** 三项逐一并列打印，任一项不等 → 该枚 `DRIFT` 且整体退出码 ≠ 0。
  （这一条就是防 §三-3 那句"两处各自腐烂"：允许存在两份，但**必须能机检它们是否开始分叉**。）
- **V-2 口径不扩**：受控目录内 `.py` 枚数 = **4**，多一枚即红（防后来者把中间态件也搬进来）。
- **V-3 import 无副作用**：对四枚各做一次 `import` 到独立进程，**import 后 `resources/` 全仓 PNG 的 MD5-8 清单必须与 import 前逐字相等**（这条专防覆盖式生成器被顺带触发）。
- **V-4 依赖可解析**：`pngio.py` 在受控目录里能被 `spr25_art_gen.py` 的调用方找到（受控目录自洽，⛔ 依赖 `sys.path` 指回 `_tools/`）。若原件的 import 路径使受控副本无法自洽，**如实报 `NEEDS-CANON`，⛔ 改文件内容绕过**。
- **V-5 现网零改动**：执行前后 `git status --porcelain` 里 `scripts/`、`resources/`、`scene/`、`project.godot` 四项的条目集合**逐字相同**。

自检范式沿用 `spr25_art_gen.py` 的 `verify()`：**逐字段核对 IHDR（width/height/bitdepth/colortype）再谈像素**，⛔ 只比文件存在。

---

## 五、🔴 硬前置（不满足就停手报我，⛔ 自行绕行）

1. **只许复制，⛔ 移动、⛔ 改内容**。四枚受控副本必须与原件**逐字节相同**——哪怕只是顺手删个未用 import。
   分叉一旦开始，V-1 就永远红了，收编等于没做。
2. **提交面**：`git add` **只准列 `tools/art_pipeline/` 下的具体文件路径**，⛔ `git add -A`、⛔ `git add .`。
   本仓工作区今天 `git status --porcelain` 有 **220 行**脏改动（含 `production/**` 台账与 `_tmp/` 刀），一把 `-A` 就会把无关项全拖进这个 commit。
3. **⛔ push**（作者只授权到 commit）。也 ⛔ 改 `production/sprint-21/SPR21-FROZEN.md5`——冻结表由我在收官时手刷。
4. 提交前现场读并打印：`git log -1` 应为 **`c7ec34b SPR43 台账 §十八 回写…`**；若 HEAD 已不是它，**停手报我**（说明有别的会话动过）。
5. commit message 沿用仓库现有式样（`SPR46 受控美术产线：生成器四件收编 + ART_PIPELINE 口径 + verify_pipeline`），⛔ `--no-verify`、⛔ `--no-gpg-sign`。
6. **本批 ⛔ 动 `scripts/**`、⛔ 动 `resources/**`、⛔ 跑生成器 main**。任何一条你认为是"顺手就能修"的（例如 hero128 的 292 色、PIL 依赖、`sprite.offset` 硬码），**写进回执的「发现」段，不要动**。

---

## 六、门控（照旧跑全套，且必须给实测数）

```
SMOKE=1 SMOKE_SEED=<钉死，写进回执>  # 不钉会产生上百行假差异（已踩过）
validate   → problems=0
每个探针    → done checked=N declared=N（N 逐探针打印）
[ERR]      → 0
ok=false   → 0
E1 指纹     → 逐字不漂移（开关是 SMOKE_META_FINGERPRINT=1，不是 SMOKE_META）
churn      → 只比断言行
```

⚠ 本批不改任何 `.gd`，所以 **churn 的断言行变化应为 0**；若不为 0，说明你动到了别的东西，立刻停手。
⚠ 原始日志里 `[SMOKE-NAV]/[SMOKE-CAM]/[SMOKE-E]/[SMOKE-LOOP]/[SMOKE-STALL]` 与时间戳属实时抖动，⛔ 比对；汇总计数 ⛔ 用 `awk -F:` 配绝对路径（盘符冒号会切错字段，恒得 0）。

---

## 七、回执要求

1. 四枚副本 + 两份新件的**当次现扫**身份（MD5-8／字节／LF／CR），⛔ 从本单或上一份报告抄号。
2. `verify_pipeline.py` **双态**各一次：正常态全绿；**人为把受控副本改一字节 → 必须报 DRIFT → 还原后再跑一次转绿**。三态日志都要。
3. `git show --stat HEAD` 输出（证明 commit 只含 `tools/art_pipeline/`）。
4. 全套门控实测数 + `SMOKE_SEED` 值。
5. 「发现」段：你在执行中看到的任何与本单前提不符的事实——如实报，**⛔ 擅自改断言、⛔ 擅自扩范围**。

我会用自己的尺独立复现：自己 `git show`、自己跑 `verify_pipeline.py`、自己重扫 113 枚 PNG、自己算门控。
**我重跑不上的，一律记未交付**（这条你上一轮自己写过，我照办）。

---

## 八、作者四票已落（12-09 17:5x，判断栏第四轮）——本批**范围不变**，但 `ART_PIPELINE.md` 多两条必写项

| 编号 | 裁定（作者票面逐字） | 对本批的影响 |
|---|---|---|
| P-1 | 敌人 21 枚 CC0 件＝**重绘为原创造型**（不是放大别人的脸） | 🔴 只影响第①批。本批 ⛔ 因此改任何东西；但 `ART_PIPELINE.md` 必须写明 `monsters/` 21 枚**当前仍是第三方 CC0 造型、已裁重绘、盘上未执行**，⛔ 让下一个人以为它们是本作原创 |
| P-2 | 主角 128 **保留宽色表，只锁硬边** | 口径文档里十色那条**明确只适用程序化精灵族**；主角档写「半透明像素 = 0，色数不设 ≤10 约束」（我实测 292 色／半透明 0） |
| P-3 | 敌人 32→128 的补偿走**敌人节点加 scale**，⛔ 动 `ZOOM` | 本批与第①批都 **⛔ 碰 `game_main.gd:67 const ZOOM := 3.0`** |
| P-4 | 历史手工件（`道具ui.png` 87 色 + 19.4% 半透明、`动态瓦片.png` 23 色 + 6.1%）**本批只登记为已知例外** | 在 `ART_PIPELINE.md` 里开一节「已知例外」逐件列名＋实测数，⛔ 删、⛔ 改、⛔ 顺手重画 |

⇒ 上面这四条请你在 `ART_PIPELINE.md` 里落成文字（有盘上出处，出处我已给）；
**⛔ 把它们当成本批的实施项**——本批仍然只是收编＋口径文档＋检测机。
