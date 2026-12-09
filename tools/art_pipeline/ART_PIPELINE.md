# 受控美术产线 · `tools/art_pipeline/`

> SPR46 第〇批（作者 2026-12-09 第四轮一票：授权提交・⛔ push）。
> 本目录只解决一件事：**「美术是怎么被造出来的」第一次进版本库**，并装一台「两处各自腐烂」的检测机。
> **⛔ 本批不动任何像素、⛔ 不动任何 `.gd`。** 机检：`python tools/art_pipeline/verify_pipeline.py`

## 一、目录构成（四枚受编副本 + 两份新件）

受编副本与 `_tools/` 原件必须**逐字节相同**——原件原地仍在、⛔ 移动、⛔ 改内容。
`_tools/` 是 gitignore 域（`.gitignore:6`），原件在版本库里不可见；本目录是它们在 git 里的唯一存在。

| 件 | 作用 | 原件（仍在盘・可执行） |
|---|---|---|
| `pngio.py` | 纯 stdlib 的 RGBA PNG 解码/编码 ＋ 确定性 median-cut 量化器（补齐 spr25 只吃 filter 0 的缺口） | `_tools/spr42_gemini_inbox/_palette/pngio.py` |
| `spr25_art_gen.py` | 十色基准表 ＋ `write_png` ＋ `verify()` 的唯一真相源（矿窟调原创图集） | `_tools/spr25_art_gen.py` |
| `spr26_art_gen.py` | 同口径后继（六道卷调性二次赋魂），现网三 Rect2 的出处 | `_tools/spr26_art_gen.py` |
| `build_hero128.py` | 主角 128 切帧／归一化／量化的唯一实作 | `_tools/zhuliren_scratch/build_hero128.py` |
| `ART_PIPELINE.md` | 本文件（口径正文） | — |
| `verify_pipeline.py` | V-1…V-5 收编完整性机检（见 §五） | — |

## 二、六条口径（每条给盘上出处・逐字引・⛔ 抄转述）

1. **纯标准库**。`spr25_art_gen.py:4`「纯标准库：struct + zlib，无 Pillow / 无 AI 文生图」・
   `spr26_art_gen.py:4`「纯标准库 struct + zlib，无 Pillow / 无文生图」・
   `pngio.py:3`「纯 stdlib 的 RGBA PNG 解码/编码 + 确定性 median-cut 量化器」。
   **已知违例（如实登记・⛔ 顺手重写）**：`build_hero128.py:23 from PIL import Image`——V-4 现读该枚「集外第三方=PIL」。
2. **十色索引基准表**只此一处。`spr25_art_gen.py:32 INK = (26, 26, 31, 255)  # 近黑轮廓（非纯黑）` 起十枚
   （`INK GREY BROWN STONE BONE RUST RUST_DIM LIT CYAN COPPER`）。引用方逐字 import：
   `spr38_icons.py:14`・`spr40_wpn_icons.py:21` 均为 `from spr25_art_gen import (INK, GREY, …, COPPER,`。
   ⚠ 现读机制更正：这两枚靠 `sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))`（`spr38_icons.py:13`）
   解析，即**指向自己所在的 `_tools/` 原件**，⛔ 本目录。⇒ 收编＝进版本库，**不等于接管引用面**；
   要换引用是第①批的活，且必须先过 §五 V-1。
3. **硬边、⛔ 抗锯齿/半透明/羽化**。`spr25_art_gen.py:15`「索引色感 10 色（含透明），纯透明底，硬边像素，
   无抗锯齿、无半透明、无羽化」；防腐句 `spr40_wpn_icons.py:7`「⛔ 复制第二份 PNG 编码／色表」——
   本目录 `verify_pipeline.py` 的 **V-1 就是这台检测器**（允许存在两份，但必须能机检它们是否开始分叉）。
4. **网格图集**。`spr25_art_gen.py:7`「W.png 160x288 5x9 格 32px」・`:8`「源石虫.png 96x192 3x6 格 32px」・
   `spr26_art_gen.py:9`「浮游炮.png 384x32 三 Rect2：A(2,1,12,30)=214 / SHOT(34,2,12,18)=28 / A2(50,1,12,30)=212」——
   其中 SHOT 与现网 `scripts/assets.gd:94 const TURRET_SHOT_RECT := Rect2(34, 2, 12, 18)` **逐字对上**。
   🔴 现读补正（⛔ 照抄「三张图集都在架」）：`W.png`・`源石虫.png` 在 `resources/` 内**零落点**，全仓只存在于
   `_backup/**/sandbox/` 快照里，且 `scripts/`＋`scene/` **零引用**；三枚里只有 `resources/texture/浮游炮.png`
   （`3a0d293a`／361 B／384x32）真正在架在用（`assets.gd:7 const T_TURRET := preload("res://resources/texture/浮游炮.png")`）。
5. **覆盖式生成 ⇒ ⛔ 运行任何生成器的 main**（本目录第一硬规）。`spr25_art_gen.py:6`「覆盖式生成 3 张像素图集，
   同名同路径同尺寸同格式，换图不改代码」・`spr26_art_gen.py:6`「同名同路径同尺寸同格式覆盖」。
   现读后果：跑一次 main 会**覆盖在架在用的 `浮游炮.png`**、并新写两枚不在架的图；而
   `production/sprint-21/SPR21-FROZEN.md5` 现读 **39 枚条目全是 `.gd`、`.png` 计 0 枚** ⇒
   现网 113 张 PNG **无一在冻结面内**，覆盖后**无从发现**。V-3 就是把这条钉成机检（import 前后 PNG 清单逐字比）。
6. **实测色数分布**——⛔ 在文档里写「全仓 ≤10 色」，十色口径**只对程序化精灵族成立**。
   尺＝`_tools/s46_artpipe_baseline.py`（gitignored・五口径并列・只读解码），现读：

   | 件 | RGBA 全 | 不透明 | 可见 RGBA | 可见 RGB | 半透明占比 |
   |---|---|---|---|---|---|
   | `resources/texture/hero128_atlas.png` | 293 | **292** | 292 | 292 | **0.0%**（393 216 px・全透明 334 280・ct=6） |
   | `resources/texture/generated/cellar_bg.png` | 10 | 10 | 10 | 10 | 0.0%（**ct=3 索引**・恰 10 色） |
   | `resources/texture/道具ui.png` | 94 | 26 | 89 | **87** | **19.4%** |
   | `resources/texture/动态瓦片.png` | 28 | 22 | 26 | **23** | **6.1%** |
   | `resources/texture/瓦片.png` | 21 | 19 | 19 | 19 | 0.0% |
   | `resources/texture/浮游炮.png` | 7 | 6 | 6 | 6 | 0.0% |

   `monsters/` 21 枚：可见 RGB **1（`shadow.png`）..9（`goblin.png`）**・含半透明 1 枚；
   `generated/` 83 枚：可见 RGB **2（`icon_affix_death.png`）..25（`虫群2.png`）**・含半透明 0 枚。
   ⇒ **「色数」必须先声明口径**：「可见 RGB」＝忽略 alpha、⛔ 全透明像素（与主理人 `s45_r178` 同口径，
   本表 `道具ui` 87／`动态瓦片` 23 逐字吻合）；「RGBA 全」另计，两者差 5～7 枚属正常，⛔ 当脏数据。

## 三、未入库清单（不收・只列名字与理由・⛔ 复制内容）

| 件 | 现读身份 | 文件头逐字自述 |
|---|---|---|
| `_tools/spr34_gen.py` | `b248ebbd`／21 135 B／LF 298 | `:2`「ComfyUI 本地 SDXL 概念稿生成器（中间态，永不入库）」・`:3`「临时件，落 `_tools/`（已 gitignore）」 |
| `_tools/spr34_pixel.py` | `e5d4108d`／19 030 B／LF 395 | `:2`「（中间态，永不入库）」・`:3`「产物只落 `_tools/_artgen/`（gitignore 内）；⛔ 不写 `resources/texture/`，不覆盖任何现用图」 |
| `_tools/spr35_frames.py` | `253b1c1c`／20 343 B／LF 444 | `:7`「临时件，落 `_tools/`（已 gitignore），不进版本库、不写 `resources/`」 |
| `_tools/zhuliren_scratch/check_hero128.py` | `6c48b251`／1 265 B／LF 28 | `:3`「检查图集：各帧贴边像素（被裁掉的迹象）+ 渲染预览。」——一次性预览件 |

🔴 前三件恰好都是 **SDXL／Comfy 通路**，作者另有「废案当作从来没有」的既有指令 ⇒ ⛔ 收。
`_tools/_amend_runlog_*`／`_patch_round*`／`knife*_execute.py` 一类**文档刀**同理不收：
它们命中候选只因为文件头**提到** `resources/`——**提到 ≠ 写过**。

## 四、已知例外（⛔ 在本目录顺手修，一律进回执「发现」）

- `build_hero128.py:25 SRC = 'D:/Create/Game/test-1/production/sprint-44/hero/liudao_player_concept_flare.png'`
  ——**绝对路径硬编码**（现读该图在架），受控副本换机/换盘即失效；`:196 atlas.save('hero128_atlas_v1.png')`・
  `:197 json.dump(..., open('hero128_atlas_v1.json', 'w'), ...)` 走 **CWD 相对**，产出不落在 `resources/`。
- `build_hero128.py:12` 自带脱钩告警，逐字：「⛔ 本件是 hero128_atlas_v1.png 的产出器，⛔ 是盘上任一枚在架图集的产出器」，
  并注「实测脱钩……`rows` 段里 `('die', [idle] * 4)` 那一行声明不同源帧＝1，而 `resources/texture/hero128_atlas.png(c8e6dc5f)`
  与 `_tools/spr42_gemini_inbox/hero/hero128_atlas_v4.png(4dc9d24b)` 的 die 带实测都＝3 形」
  ⇒ **重产前必须先跑那把尺逐行对账**，⛔「我记得后来改过」。
- `build_hero128.py` 产物 292 不透明色（§二-6）＝十色口径的违例件，待作者票（实施单 §八 P-2）。

## 五、机检与复现

```bash
# 收编前基线（只读・落 _tools/）
python _tools/s46_artpipe_baseline.py 2
# 完整性机检（V-1…V-5・退出码 0＝全绿）
python tools/art_pipeline/verify_pipeline.py --against _tools/s46_artpipe_baseline_run2.log
```

- **V-1**：四枚副本 vs 原件的 MD5-8／字节／LF 三项并列＋全文 `bytes_eq`，任一项不等 → `DRIFT`・rc≠0。
- **V-2**：受编 `.py` 枚数＝4 且名单逐字相等（**本件 `verify_pipeline.py` 自身不入列**——判据原文写「受控目录内
  `.py` 枚数＝4」而目录实有 5 枚 `.py`，此处按意图取「受编 4 枚」并把该口径修正如实登在回执，⛔ 静默改判据）。
- **V-3**：四枚各起独立进程 `import`（`PYTHONDONTWRITEBYTECODE=1`・⛔ 跑 main），前后 `resources/` 全仓
  113 枚 PNG 的 MD5-8 清单逐字相等；`digest_sized` 与基线件 B2 同为 `1d85bdeb` 可对。
- **V-4**：AST 取每枚的 import，分「标准库／集内／集外第三方」，并扫 `sys.path` 改写是否指回 `_tools/`。
  现读：四枚之间**零内部依赖**（谁都没 import 谁），`sys.path` 改写 0 处 ⇒ 受控目录自洽，但也意味着
  `pngio.py` 在本目录里目前是「底座副本」，**没有任何一件受控件调用它**。
- **V-5**：`git status --porcelain` 的 `scripts/`・`resources/`・`scene/`・`project.godot` 四项条目集合
  与基线逐字相同（`--against` 缺省时只打印不判——⛔ 拿单侧数当「零改动」）。

反证（三态）已留证：`_tools/s46_artpipe_verify_run2.log`（绿）→ `run3.log`（受控副本注入 1 字节、
**同字节数同 LF 数**，V-1 报 `DRIFT`・rc=1）→ `run4.log`（还原转绿）。只比字节数的尺抓不到那次注入。
