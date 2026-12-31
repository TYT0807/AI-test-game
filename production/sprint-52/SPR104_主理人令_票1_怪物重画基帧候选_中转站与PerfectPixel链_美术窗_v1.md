# SPR104・主理人令・票1 怪物重画基帧候选出图（生图中转站＋PerfectPixel 在册链）・美术审查窗 v1（12-31）

- 令源＝作者「还有几个怪物的形象也不过关，记得注意」＋S102 怪物审查 Q1/Q2/Q4 立项＋**作者最新裁定原话：「不是重画都走中转站的那个嘛？不要调用qoder的生图」**＋S103 判收件五裁①（7 形象统一 64 格径）。
- 接令窗＝美术审查窗（重建，`8f74513a-31e5-585b-ab2e-2541e53d02a9`）。你可读写 `_tools/spr104a/` 与 append 新建简报；其余边界见 §六。
- **通道纪律（硬）**：出图**只走生图中转站**（`https://llm.lyzm.xyz/v1/images/generations`），客户端＝`_tools/spr45_relay/lyzm_relay_v1.py`（只读，⛔ 改它）。
  - **⛔ 严禁调用 Qoder 自带 `ImageGen` 工具**（一张都不许）；**⛔ 用 `edit`**（本票纯 `gen` 文生图，不上传任何仓内原件/参考图）；**⛔ 换模型**（只用默认 `gpt-image-2`，名册里的 `gpt-image-2.5/2.6` 本票禁用）。
  - 凭据注入（`.env_relay` 为单行裸钥；⛔ echo/print key、⛔ 把 key 写进任何脚本/prompt/日志/简报/票面）：
    `export LYZM_KEY=$(tr -d '\r\n ' < _tools/spr45_relay/.env_relay)`（子进程环境继承即可，勿写入 `.bashrc`）。
  - 标准命令（工作目录＝`D:\Create\Game\test-1`）：
    `python -I _tools/spr45_relay/lyzm_relay_v1.py gen --prompt-file _tools/spr104a/prompts/<name>.txt --model gpt-image-2 --size 1024x1024 --quality medium --timeout 600 --case <CASE> --tag <TAG>`
  - 预算闸（脚本自管＋本令收紧）：`--case` 逐形象一码（`S104-FAM-skeleton_king` 等，照表 §二）；脚本内限逐 case ≤12、同 prompt sha8 ≤2（改串重投）；**⛔ 用 `--force`**；本票**全场总枪数硬顶 ≤24 枪**（含非 200/超时等失败枪，以 `logs/call_log.jsonl` 本票时间段新增行计）。单枪可能 1–7 分钟，串行发枪、⛔ 并发刷；连续 2 次非 200／超时 → 停枪在简报里报，不要盲重试。
  - 原图落点：脚本固定写 `_tools/spr45_relay/outbox/RAW_gen_<TAG>.png`（允许）；你须**复制**（不移动）选用原图到 `_tools/spr104a/raw/` 并记 sha256/md5-8/实际 IHDR；`--tag` 统一 `S104A_<fam>_r<枪次>`（如 `S104A_skeleton_king_r1`），防覆盖在册 TRIAL 件。

## 一 范围与交付物（本票只交 7 件基帧候选＋证据，⛔ 交条带、⛔ 落盘 resources）

7 形象全部 **64×64 RGBA 基帧**（格径统一 64 新锚代）：

| # | 形象 key | 件（候选命名） | `--case` | 性质 | npx 目标 | 色数上限 |
|---|---|---|---|---|---|---|
| 1 | `skeleton_king` | `cand_skeleton_king.png` | `S104-FAM-skeleton_king` | Q1 Boss（32→64） | ≥600（Boss 线） | ≤24 |
| 2 | `demon` | `cand_demon.png` | `S104-FAM-demon` | Q1 Boss（32→64） | ≥600 | ≤24 |
| 3 | `dragon` | `cand_dragon.png` | `S104-FAM-dragon` | Q1 Boss（32→64） | ≥600 | ≤24 |
| 4 | `knight` | `cand_knight.png` | `S104-FAM-knight` | Q2 换板（elite） | ≥600（且人形非圆筒） | ≤16 |
| 5 | `zombie` | `cand_zombie.png` | `S104-FAM-zombie` | Q4 空壳（regular，32→64） | ≥400（线 ≥220） | ≤14 |
| 6 | `vampire` | `cand_vampire.png` | `S104-FAM-vampire` | Q4 空壳（regular，32→64） | ≥400（线 ≥220） | ≤14 |
| 7 | `shadow` | `cand_shadow.png` | `S104-FAM-shadow` | Q4 空壳（regular，32→64） | ≥400（线 ≥220） | ≤14 |

- 游魂聚合体 Boss（wraithswarm row3）**不在本票**（S103 裁②）；faerie/plant/flameskull/slug 其余行**不在本票**。

## 二 Prompt 规格（照在册 `s48ai` 成功配方：品红底＋水墨克制＋硬边）

- 模板结构＝`「像素游戏怪物单帧概念图・水墨克制画风：」＋ <主体描述（含配色与禁忌）> ＋ <单帧构图段> ＋ TAIL`。
  - 单帧构图段**逐字固定写**：「单只单体全身居中，完整入画不裁切，四周留纯品红边距，无投影。整幅画布只有这一只，无分格、无多帧、无格线。」
  - TAIL **逐字用**（与 `_tools/perfectpixel_eval/trial_s48ai_w4_batch.py:17` 同）：`背景为纯品红实体色（#FF00FF）满铺全画布，无渐变、无阴影。硬边清晰轮廓，高对比，色块分明。无文字、无水印、无 logo、无写实人脸、无笔、无墨滴、无墨丝。`
  - **通用配色禁忌（每件 prompt 都写）**：「主体配色避开品红、紫红、亮粉、紫罗兰（以防去底误杀），只用墨黑、炭灰、骨白、米白、泥赭、暗褐、土黄、灰青（低饱和）等克制色；不要高饱和大红大紫，眼睛如需点缀只用小面积暗赭点。」
  - prompt 文件（`.txt` UTF-8 无 BOM、CR=0）全部先落 `_tools/spr104a/prompts/` 再发枪；每件把 prompt 全文与 `prompt_sha8`（脚本日志里有）写进简报。
- 各形象设定（写进 `<主体描述>`，可润色措辞但**剪影要素与禁忌不得丢**）：

| 形象 | 必含剪影要素 | 去什么 / 特有硬约束 |
|---|---|---|
| `skeleton_king` | 魁梧骷髅王：骨白骸骨人形（头骨眼窝深陷、肋骨可数）＋头顶**残缺王冠**（暗褐金非亮黄）＋宽肩墨灰暗披风＋双手拄一柄阔刃骨剑/重剑于身前（剑尖点地） | 不能像杂兵小骷髅；威严、体量感足；忌高饱和 |
| `demon` | 恶魔巨兽：宽肩人形躯干（泥赭/暗褐肌甲）＋头上**一对大弯角**（骨白至角尖）＋背后**一对蝠膜翼半展**（膜骨分明）＋粗壮后腿＋长鞭尾后摆 | **不要圆球兽/小熊感**；去品红紫；暗赭眼点小 |
| `dragon` | 巨龙：修长蛇颈＋长吻部头颅（角冠后掠）＋鳞甲躯干＋**大双翼展开**（翼骨撑膜）＋前爪利爪＋**长尾弯曲成弧**平衡构图；整体灰青/墨青低饱和鳞色（sat 克制） | 剪影必须与 demon 一眼分开（龙＝长颈长吻长尾四足/双足翼龙形，非宽肩双角人形） |
| `knight` | 人形持盾骑士：**全覆式头盔带横向面甲缝（T 缝）**＋颈甲肩甲＋胸甲躯干＋双臂＋**分立双腿护胫与铁靴**；一手**大盾贴身**（盾面暗纹章非白底红十字，盾宽 ≥体宽 40%），另一手直剑或手半剑下垂 | **严禁蓝色圆筒/售货机身＋脱体悬空方块盾＋红贝雷帽**；主色铁灰＋骨白＋炭黑描边＋少量暗褐革带；盾与手臂/躯干相连，像素上盾 bbox 与躯干 bbox 水平间隙 **≤4 源px**；蓝（hue200–250）占比 ≤10%（做到 ≤3% 更佳） |
| `zombie` | 腐尸：前倾头颅（塌腮/破额）＋枯瘦但成块躯干（破衣泥褐/灰绿低饱和，**sat≤0.45**）＋双臂前伸不等长＋一腿前拖一腿后蹬的不对称步态，四肢粗实（轮廓厚，非细线） | 一眼读「僵尸」非普通小人；npx ≥400（把体量画大画实） |
| `vampire` | 吸血鬼伯爵：苍白瘦削脸＋**高领外翻大披风**（尖立领高耸过耳，墨黑/暗炭内衬泥赭）＋深色西装马甲＋披风下摆张开成倒三角/蝠翼形轮廓＋一手微抬爪 | 一眼读「吸血鬼」非黑斗篷幽灵（wraith 已是斗篷幽灵，要靠**立领＋西装肩线＋苍白脸**区分）；忌高饱和红 |
| `shadow` | 暗影魔：不规则尖刺影首（双尖耳/短角冠）＋窄肩长臂利爪＋向下收束的雾裂形躯干，外轮廓带**实色碎墨尖刺**（全部 α=255 实色像素，**⛔ 半透明羽化**） | 主体墨黑（luma 20–40）但**必须用骨白/浅灰双眼缝＋边缘浅灰勾边**保证在 luma≈148 地板上轮廓 Δluma≥40 可读，也避免在暗墙上纯黑一团消失 |

## 三 像素化链（复用现役 5 家 64 新锚同链，只读引用）

- 可复用参考（**只读，⛔ 改 `_tools/perfectpixel_eval/` 与 `_tools/spr45_relay/` 任何文件**）：
  - PerfectPixel 库：`_tools/perfectpixel_eval/perfectPixel/src/perfect_pixel.py`（`get_perfect_pixel(rgb, sample_method="median", grid_size=(64,64), debug=False)`；在册 `trial_s48ai_t1.py` 示范 import 方式）。
  - 段4 re-key＋边缘刀＋裁切补垫：`trial_s48ai_t1_chain_v2.py`（`mag_dist>=90`、boundary pinkish 3 pass）。
  - 批量版与残余品红检测：`trial_s48ai_w4_batch.py`（注意 `cv2.kmeans` 非确定 → **本令改用确定性 `PIL.Image.quantize(colors=N, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)` 或固定调色板映射**，确保 R2 双跑逐字节全等）。
- 标准链序（你可在 `_tools/spr104a/` 写自己的脚本实现并附源码，参数须写明可复跑）：
  1. 读 RAW（`cv2.imread(..., IMREAD_COLOR)` 后转 RGB；**尺寸以 IHDR 现读为准**，不假定 1024）。
  2. `get_perfect_pixel(..., sample_method="median", grid_size=(64,64))` 手动 grid（⛔ 自动 grid_size）。若 perfect_pixel 返回值为空或输出非 64×64，照实记录并换实现（例如按网格中值/众数自采样到 64×64）但必须在简报写明偏离原因。
  3. re-key：`mag_dist = |R-255|+|G-0|+|B-255|`，`opaque = mag_dist >= 90` → boundary pinkish 3 pass 清边 → 另检残余品红（h∈[260,340]° 且 s>0.35）像素占比须 **≤0.5%**（超了加边缘刀或把这些像素就近映射到非品红系暗色）。
  4. 去碎点：8 连通域只保留最大主体连通域＋与主体 8 邻接的附属块（或面积 ≥12 px 的连通块），去掉孤立飞点；**主体必须 1 个主连通体**（knight 盾与躯干不得脱体成两块互不相连——若盾与躯干在像素上不相连即判失败重处理/换原图）。
  5. 量化到上表色数上限（MEDIANCUT，dither=NONE）→ **HSV 饱和钳制**：逐像素 `s>0.45` 者压 `s'=0.42`（保留 hue、V），保证全家族 **hiSat(s>0.5) ≤20% 且 sat>0.85 占比 ≤1%**（目标 hiSat ≤15%，knight/plant 类可更低）。量化与饱和钳制后色数若变（只会减或微变）以最终实读为准。
  6. 裁切补垫到 **64×64 RGBA**：α∈{0,255}、PNG bd8 ct6、无 tRNS（`PIL` 存 RGBA 即可，勿加 `transparency` 参数）；**底边锚 `y_bot=61`**（脚下留 2px 透明，对齐现役 64 新锚 y_bot 61 口径）、水平居中 `cx=32`；若裁切内容高 >61 或宽 >62，先按比例 NEAREST 等比缩到 `h≤61 且 w≤62` 再垫底居中。存盘后自解 IHDR 复核 64×64/RGBA/α⊆{0,255}。
  7. **R2 确定性自证**：同一脚本同一原图跑两次到不同临时目录，7 枚最终 PNG **逐字节 md5 全等**（简报附前后 md5 对）。

## 四 自审判据（你自己先当第一判官，⛔ 把不过的交上来充数）

逐候选实读＋Read 目视（必做规矩①判图先目视）：
1. **形制/四线基帧项**：64×64・RGBA・α⊆{0,255}・无 tRNS；npx 达 §一目标；色数 ≤上限；hiSat ≤20%（目标 ≤15%）且 sat>0.85 ≤1%；残余品红 ≤0.5%。
2. **剪影与语义**：§二表中「必含剪影要素」逐条在 4× NEAREST 放大下**肉眼可指认**；knight 必须一眼「人形持盾骑士」（头/肩/双臂/双腿可数、盾贴身、盾−躯干 bbox 间隙 ≤4 源px、非圆筒）、7 枚摆一起**画风同一代**（墨色克制、厚描边、像 minotaur/ogre 而不是色块拼贴或 32px 锯齿小件）。
3. **地板与暗墙可读性**：拼目视板 `_tools/spr104a/out/board_floor_wall.png`——左半放 luma≈148 地板色块、右半放暗墙色块（luma≈105），把 7 枚候选（1×、2×、4× NEAREST 三档）＋在册 `minotaur.png`/`ogre.png`/`slime.png` 作同排参照摆上；再出一张 `board_vs_raw.png`（每行：中转站原图缩略 → 64px 基帧 4× 放大）。自己 Read 这两张板。
4. 判不过关的处理顺序：**先在链内调参**（换 grid 采样/清边阈值/色数/饱和钳制/连通域门槛，0 枪成本）→ 仍不行且是构图/要素本身错（如 knight 还是圆筒、demon 画成熊、dragon 像 demon）→ 才发**改串重投枪**（同 case 同串 ≤2、改 prompt 措辞后 `prompt_sha8` 必变）。每形象最多 r1→r2 两轮重画（即 ≤3 枪/形象含首枪，但仍受全场 ≤24 枪总闸约束，先到先停）。
5. 若个别形象用尽额度仍不达标：**照实交最好的一版＋标「未过自审·点名原因」**，不许 P 图造假或隐瞒读数；能交几枚合格的交几枚，其余标候选待补枪。

## 五 交付与简报

- 产物全部落 `_tools/spr104a/`（脚本／prompts／raw／cand／out 板／provenance 台账 `provenance.jsonl`：逐枪一行含 ts/tag/case/model/quality/请求 size/实际 IHDR/sha256_16/md5-8/bytes/prompt 全文路径与 sha8/http/耗时/是否选用/未选用理由）。provenance 可从 `logs/call_log.jsonl` 汇总但**本票只提 `ts >= 你开工时间` 的 TAG 前缀 `S104A_` 行**，别算到历史 100+ 行账里。
- 写新件 `production/sprint-52/SPR104_简报_票1_怪物重画基帧候选_美术窗_v1.md`（**新文件**，不要 append 到本令面），含：
  1. 结论摘要表（7 形象 × 状态＝过自审/未过自审点名｜枪数 r 次｜基帧 md5-8/字节｜npx｜色数｜hiSat｜>0.85%｜残余品红%｜y_bot｜盾间隙(knight)）。
  2. 逐件段：选用原图与 RAW 面号（md5/sha）＋prompt 全文（引用块原文照贴）＋像素链参数＋自审读数与目视一句话＋未过项处置。
  3. 目视板路径与面号（`board_floor_wall.png`、`board_vs_raw.png`）＋R2 确定性自证（两跑 md5 对照 7/7 等）。
  4. 调用账：本票枪数合计（`call_log.jsonl` 按 `tag` 前缀 `S104A_` 统计行数与 http!=200 行数，照贴统计命令输出）、各 case 计数（证 ≤12/件、同串 ≤2、无 `--force`）、总耗时。
  5. 给票2（条带 512×64 8 格 walk/idle 等）与票3（编程侧落盘＋切格/scale 核对）的风险与前置条件清单（例如：换 64 格径后 `assets.gd` 切格参数、anim 条带档名、Boss 三相逻辑是否引用 32 格帧尺寸、素材账/新锚参照面号刷新范围——**只列清单不动代码**）。
  6. 纪律账：额度⑲自报（起窗 0／起引擎 0／返工次数）、边界自证（`git status --porcelain` 除 `production/` 新件与既有未跟踪外 0 tracked 改动）。
- ⛔ commit／⛔ push／⛔ 刷冻结表。交件＝简报落盘＋一句回电（直接作为本轮最终回复返回即可，会自动回调主窗，⛔ 用 `send_message_to_chat_session` 给主窗或其它窗发）。

## 六 硬边界

- ⛔ 写 `resources/**`、`scripts/**`、`scene/**`、`project.godot`、任何 `.import`、`production/sprint-21/SPR21-FROZEN.md5`；⛔ 起 Godot（含 headless/--import，本票纯静态 PIL/cv2/numpy）；⛔ Qoder `ImageGen`；⛔ `edit` 上传仓内图；⛔ 改共享脚本与 `perfectPixel` 库。
- 当前冻结表＝六十一取 `da281446`（39/39）；现盘 HEAD `6f6bb7a`（S103 判收件与 S104 本令由主窗另行 commit，你起工前 `git status` 若见这两个 `production/` 件由主窗提交后变动属正常，不许 checkout/restore 别人的件）。
