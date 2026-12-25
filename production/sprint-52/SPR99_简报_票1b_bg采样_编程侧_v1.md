# SPR99 票1b 简报・编程侧 v1（bg 采样脱节・mipmap 边车＋层内采样器）

- 令源：【主理人・SPR99 票1b】＝`SPR99_主理人核验_票1判收_背景过渡_v1.md` §票1b（「改 `_bg_layer.texture_filter=LINEAR_WITH_MIPMAPS` ＋ 8 枚 `bg/floor_*.png.import` 的 `mipmaps/generate=true`＋`--import` 边车・验＝ENVBASE E1 `a67ff557` 不漂／problems=0／done 11 段／`[SMOKE-BG]` 行形制不得变／真窗实拍交付面 1–2 趟取同场景裁切对比・⛔ 改判据凑绿」）
- 收件：主窗 sessionId `b3c66b12-5d11-5b60-ad3e-12e36661b632`／sessionRef `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`
- 判定权在主窗・本件只交面＋尺＋实拍＋数值，⛔ 自宣通过
- ⛔ 刷冻／commit／push＝本轮一律未做；冻结表五十三取留给主窗

## §0 一句话

改动落了、且**确实进了运行进程**（8 枚 `.ctex` 的 `flag[18]=0x80`・CPU 侧 `img_mips=10`・非 bg 贴图零泄漏・ENVBASE 全绿），
bg 层**自身**的锯齿按三臂拆开后是：双线性一行买到 −30.4%…−40.6% edge，mipmap 链在它之上**再**买 −9.8%…−13.1% edge／−14.7%…−30.5% spike；
但**合成到实拍画面上只剩 −0.0%…−2.2% edge・spike 几乎不动（±0.1%）**，中央 arena 在 1:1 目视下两版面看不出差别——
即「采样脱节」在 bg 层是真实存在的・在作者眼睛里是二阶的。
另有两件事必须交出来：① 我 v1 立的硬判据 `mips>=10` 用的那把尺（`Texture2D.get_mipmap_count()`）在本引擎 **恒 0・不携带信息**，
   判红 1 枚是**尺坏不是产品坏**，已换成四条有反证力的判据并**对同一份冻结 log 复判**（⛔ 没烧第 3 趟真窗）；
② 两趟真窗之间通过沙箱 `user://_smoke_codex.cfg` **串了状态**，实拍画面因此差一个 HUD 面板——这条是**在册真窗腿的共性漏洞**，不只本票。

## §1 改了什么（面账・脏件恰 9 枚）

| 件 | 面 | 改动 |
|---|---|---|
| `scripts/game_main.gd` | HEAD `2eb226f3` → **`8bb75091`**（实拍面）→ **`f958f22c`**（§10・主窗裁① 注释修・零代码行） | `git diff --stat`＝**+34/−0**・全部落在 SPR50 bg 段内（`:123` 探针变量・`:795-810` 首帧后读数・`:12695` 采样器・`:12721-12732` boot 自证行） |
| `resources/texture/bg/floor_{ice,magma,pressure,silent,swamp,toxic,vein,vines}.png.import` | 例 `floor_silent`＝`9bc9425f` | 每枚**恰好 1/1 行**＝`mipmaps/generate=false→true`・⛔ 动其它图 `.import` |

- `git status --porcelain`＝**`^ M` 恰 9 枚**（8 边车＋1 脚本）・另 1 枚 untracked＝本简报＝越票改动的机检（⛔ 换素材＝png 本体一枚没动）。
- 采样器只挂在**那一个节点**上（`game_main.gd:12695`・在 `_bg_layer == null` 创建分支内）⇒ ⛔ 改 `project.godot:51` 的全局默认（那会把全仓 sprite 变糊・像素画完蛋）。
- ⛔ 动 alpha 0.78／地板 0.55：`[SMOKE-BG-FADE] rule=vein ghost=on dur=0.40 steady_a=0.780` 全等行枚＝1（S99F 实测）・`BG_STEADY_A` 未被引用为 diff 行。

## §2 尺子事故：原判据是坏尺（三个被推翻的假设・逐条交出）

| # | 我说过的话 | 反证 | 结论 |
|---|---|---|---|
| ① | 「headless／dummy renderer ⇒ `mips=0`」 | `rdr=gl_compatibility` 在真窗里也报 0；S99F 真窗 `head=Windows` 且已过 30 帧仍 `mips=0` | 推翻 |
| ② | 「boot 处赋值早于首帧＝**时机盲区**」（写进产品注释 `:797`） | 把读数点挪到 `_process` 的 `_smoke_frame>=30`（首帧之后・真窗）仍 `mips=0` | 推翻 |
| ③ | 「真窗里 `mips=0` ⇒ 边车链没进运行时＝病因未修」（S99F v1 判红的那条） | `_probe_mips3.gd`（面 `db88a8c4`・`logs/probe_mips3.txt` `4429239d`）同进程造一个 **CPU 侧确定有 8 级链**的 `ImageTexture`（`Image.create()+generate_mipmaps()+ImageTexture.create_from_image()`）⇒ 它照报 `mips=0 has=false`（而 `img.mips=8`）；`ClassDB.class_get_method_list(cls,true)` 显示 `get_mipmap_count`／`has_mipmaps` **只由基类 `Texture2D` 声明**（`CompressedTexture2D`／`ImageTexture` 无自己的实现） | **该字段在任何状态下都不携带信息**＝恒 0 的坏尺・⛔ 拿它判红也 ⛔ 拿它判绿 |

**修尺＝换量具、不是改判据凑绿**（新量具在坏样本上仍会红）：

| 新硬判四条 | 反证力在哪 | S99F 实测 |
|---|---|---|
| `img_mips=10` | `--import` 没跑／边车没吃进去 ⇒ 0（对照物 hero128 同尺＝0） | 10 ✓ |
| `img_has=true` | 与 `img_mips` 互锁・自相矛盾即红 | true ✓ |
| `filter=4` 枚＝SAMPLE+MIPS | 采样器没挂到绘制节点 ⇒ 该行不是 4 | 3=2+1 ✓ |
| `head` 非 headless | 没起成真窗 ⇒ `headless`・效果量落空 | `Windows` ✓ |
| （对照臂・自证尺有区分力） | `logs/probe_mips3.txt` 里 `hero128_atlas.png … img.mips=0 img.has=false` 枚须 ≥1 | 1 ✓ |

- `mips=` 降为**只登记**（driver 行原文：`rd 侧 mips=0＝惰性字段・只登记不判（尺反证=logs/probe_mips3.txt）`）。
- ⛔ 为验证新尺再烧一趟真窗（额度已尽）・故**对同一份冻结 log 复判**＝`rejudge_s99f_v2.sh`（面 `6212e88f`）・钉 `log=ace31720`＋`gmain=8bb75091`・面漂即 HALT。
- 🔴 复判件第一版自己踩过一个**在册病形**：`lg_red` 的行形是 `TAG|🔴|msg`，而本机 `LANG=C.UTF-8` 下 `grep -F` 对这 4 字节 emoji **恒 0 命中**（`grep -P` 同 0・只有 `LC_ALL=C grep -F` 按字节才匹到）⇒ 拿 0 当「没有红」＝把红趟读成绿趟的**空心审计**。修＝`RED_MARK=$(printf 'S99F|\xf0\x9f\x94\xb4|')` ＋ 一律 `LC_ALL=C` ＋ 同时钉「总红枚=1／mips 族=1／非 mips 族=0」三条。

## §3 S99E＝headless ENVBASE 同码双跑（面 `5164dd33`・`logs/s99e_driver.txt` `fc2efde3`）→ **绿・硬红枚=0**

| 在册闸 | r1 | r2 | 须 |
|---|---|---|---|
| ENVBASE 指纹 E1 | `a67ff557` | `a67ff557` | ＝`a67ff557` 不漂 ✓ |
| `problems` | 0 | 0 | 0 ✓ |
| done 段枚／两趟互比 | 11 | 11 | 11・集合相同=yes ✓ |
| `[SMOKE-BG]` 在册形制全等 | 1 | 1 | 1（令面明禁改）✓ |
| `[SMOKE-BG-SAMPLE]` 形制全等且 `filter=4` | 3 | 3 | ≥1 ✓ |
| `[SMOKE-BG-MIPS]` CPU 侧 | `img_mips=10 img_has=true` | 同 | 10/true ✓ |
| 边车不多不少 | 8 | 8 | 8 ✓ |

- 净零：仓库内本趟新落=0・跑前后源件面等。

## §4 S99F＝真窗实拍（`logs/s99f_driver.txt` `706379e7`）原判**红 1**・同 log 复判 **RJ4 绿**

| 项 | 现读 |
|---|---|
| 面钉 | `player=80c90eeb`（未动）・`gmain=8bb75091`（＝交付面＝实拍面）・`v2=ffdc99fc`・`guard=51cb89e3`・`psw=9ad6c666` 全等 |
| 进程 | BEFORE=0・MID 峰值=1・AFTER=0（跑完即退）・耗时 18s・rc=0 |
| 窗口 | 样式行枚=2・`nowindow=0`・`topmost=True` 枚=**0**（⛔ 置顶）・`head=Windows` |
| 自证行 | `SAMPLE` 行枚=2・`MIPS` 行枚=1・交卷帧=30・形制全等枚=1・`filter=4` 枚=3 |
| 在册回归 | `[SMOKE-BG-FADE]` 全等=1・`[SMOKE-BG]` 形制全等=1・`problems=0` |
| 实拍 | 保存行枚=9＝帧清单 `1,2,4,7,11,16,22,30,60`・搬入 9/9・仓库外 before=0 after=0 added=0 removed=0・仓库内新落=0 |
| 原判词 | `S99F|VERDICT|红・硬红枚=1`＝**唯一那条红就是 §2③ 的坏尺**（`mips>=10`） |
| 复判 | `S99F-RJ4|VERDICT|绿・硬红枚=0`（`logs/s99f-rj4_driver.txt` `bbea5e01`）・继承审计：原 driver 36 行・红枚=1・mips 族=1・**非 mips 族=0**（＝其余在册闸当时即绿）・对照臂=1 |

## §5 效果量

### ① bg 层本身・三臂拆解（纯 CPU・`_mk_linarm.py`・`logs/s99f_linarm.txt`）

| rule | NEAREST edge/spike | LINEAR（无链） | LINEAR+MIP（本票形态） | 链的**净增量** |
|---|---|---|---|---|
| ice | 21.135 / 5.484% | 13.025 / 2.585% | 11.381 / 1.944% | edge −12.6%・spike −24.8% |
| magma | 18.700 / 3.885% | 11.532 / 1.244% | 10.076 / 0.864% | −12.6%・−30.5% |
| pressure | 15.114 / 3.385% | 9.246 / 1.392% | 8.316 / 1.036% | −10.1%・−25.5% |
| silent | 19.140 / 3.561% | 11.374 / 0.978% | 9.880 / 0.717% | −13.1%・−26.7% |
| swamp | 13.527 / 3.371% | 9.410 / 1.745% | 8.422 / 1.370% | −10.5%・−21.5% |
| toxic | 14.294 / 2.896% | 9.116 / 1.134% | 8.225 / 0.844% | −9.8%・−25.6% |
| vein | 17.808 / 6.497% | 12.344 / 3.200% | 11.052 / 2.446% | −10.5%・−23.6% |
| vines | 18.918 / 4.037% | 11.774 / 2.202% | 10.306 / 1.879% | −12.5%・−14.7% |

⇒ **功劳大头是双线性**（vs NEAREST −30.4%…−40.6%）・**边车链在它之上再加一成左右**（−9.8%…−13.1% edge・尖峰像素占比再砍 15%…31%）。
⇒ 但链不是可省的装饰：`LINEAR_WITH_MIPMAPS` 在**没有链**的资源上会退化成普通 LINEAR・即「只改采样器不改边车」＝买不到右半列。
⇒ lod 恒 `1.1255`（floor=1・frac=0.126）・8 枚同数（`_mk_alias.py mat` 口径复算逐枚等・`logs/s99f_alias_mat.txt`）。

### ② 合成到实拍画面（真窗・s99c 票1 Nearest vs 交付线面・`logs/s99f_framediff_v1.txt` `e9095806`）

| 帧 | 异像素 | maxΔ | 全帧 edge | 全帧 spike | 上带 | 中带 | 下带 |
|---|---|---|---|---|---|---|---|
| f2 | 1.05% | 2 | −0.0% | +0.0% | −0.0% | −0.0% | −0.0% |
| f4 | 4.62% | 5 | −0.3% | +0.1% | −0.2% | −0.2% | −0.6% |
| f7 | 7.83% | 11 | −0.9% | −0.0% | −0.3% | −0.2% | −1.9% |
| f11 | 9.08% | 17 | **−2.2%** | +0.0% | −1.5% | −2.1% | −3.3% |
| f16 | 11.80% | 17 | −1.5% | +0.0% | −1.2% | −1.8% | −1.9% |
| f22 | 10.76% | 4 | −1.0% | +0.0% | −1.3% | −1.8% | −0.6% |
| f30 | 10.76% | 1 | −1.0% | −0.1% | −1.1% | −1.6% | −0.6% |
| f60 | 8.87% | 2 | −1.0% | −0.1% | −1.4% | −1.9% | −0.6% |

- 差异**最大块**全在 bg 裸露处（下带 y=576/640 与右侧 x≈1088–1280）：`(1216,576) −15.5%`・`(1216,640) −9.6%`・`(128,640) −8.7%`・`(512,576) −5.0%`・`(640,640) −5.1%`。
- **中央 arena 的 bg 块**（HUD-free 区・`_mk_bgstrip.py`・`views/s99f_alias_strip_bgnohud.png` `c7023143`）：meanΔ 只有 **0.16–0.28/255**・1:1 目视两版面**无差**——bg 素材本身是低频斑驳图・Nearest 非整数缩小在**这块**没造出肉眼可见的锯齿。
- 合成后**最大**的差其实来自**半透明 HUD 字形的 AA 边缘**（bg 透过抗锯齿渗出・`views/s99f_alias_strip_small.png` `a6d6f449` 的 top 块＝血条／「6」／「杀 ×」／「连」），不是地面观感。
- 口径纪律：②是**合成后残余量**・⛔ 当 bg 层效果量（那条在 ①）・也 ⛔ 当「锯齿已消」的证据。

## §6 两处如实披露（⛔ 藏）

1. **两趟真窗之间通过沙箱串了状态**（本票新发现・影响所有在册真窗腿）。
   实测：`appdata/s99f/Godot/app_userdata/test_1/_smoke_codex.cfg` mtime＝**12:56:20**（＝v2 趟收口时刻）・同目录 `shader_cache` mtime＝**12:44**（＝v1 趟）・
   即 **v2 跑的是 v1 留下的那份档**（`game_state.gd:145 load_codex()`・`:574 codex_path()`・`:663`），而 v1 那份已被覆写不可回读。
   现读盘上两枚内容不同（`s99b` `eab4298c`：enemies 12 枚／`relics=["mag"]`／`suffixes=[]` ↔ `s99f` `8961f8a0`：enemies 15 枚／`relics=["bigbullet"]`／`suffixes=["s_frostveil","s_cinderveil"]`）
   ＝**跨趟确实带状态**（这一条是现读）；「v2 多出的那个 HUD 面板由首发现播报引起」是**推断**（`game_state.gd:624-646` 首发现走 `hud.flash_toast`），未坐实到具体调用点。
   实测：v1 vs v2 逐帧差 `bbox=(16,126,127,175)`・异像素恒 5406・**8 帧全等**＝该面板之外**逐位相同**（`logs/s99f_framediff_v1vsv2.txt` `2c1b8ee6`）；
   把这块遮掉后 s99c-vs-v1 与 s99c-vs-v2 的数字**逐位等**（`logs/s99f_toastmask.txt` `1d8e6523`）⇒ 裁切对比成立・但**下一趟必须跑前删沙箱档**。
   ⚠ 在册腿的 `faces_to` 只查仓库源件、`foreign_to` 只查仓库外 png・**appdata 不在面账里**＝本漏洞是腿件模板级的，⛔ 我在本票内自改在册尺件。
2. **`[SMOKE] t=` 行是按真实时间采样的、不是按帧**，所以「跨趟逐行对 log」不是场景同一性闸：
   s99b vs v1 不等行 4/49・s99b vs v2 不等行 **26/49**（首分歧分别在 t=41.0 与 t=10.0），可两趟的**像素在面板外逐位等**。
   ⇒ S99F 的 `RNG|与 s99c 那趟逐行等` 只取了 5 行 seed/map/modifier（`grep -av 'frame=\|elapsed='`）・它绿得对，
   但**别拿整份 log 的行等当同场景证据**；同场景要靠按帧编号的实拍＋上面 ① 的遮罩对拍。

## §7 额度自计

- 真窗：**2/2 用尽**（v1 12:44 面 `d39c7949`・v2 12:56 面 `8bb75091`）・⛔ 叠跑（实例闸前后 0・峰值 1）・⛔ 置顶（读回 topmost=True 枚 0）・跑完即退（AFTER=0）。
- 复判 **0 趟**（`rejudge_s99f_v2.sh` 只吃冻结 log＋`--quit-after` 未触发）・headless 腿（S99E／`_probe_mips2/3`）不计窗额。
- 返工：本票内**未用**（票2 的返工额度 2 另计）。
- 裁① 落地后 headless 复跑 S99E **2 次**（13:34 红 1・13:39 绿）・共 4 趟引擎起停**全 `--headless`**・⛔ 占真窗额（仍 2/2）・两次证据各按 `.prev-<时刻>` 归档（⛔ 覆写旧证据）。

## §8 请主窗裁（本窗⛔ 自宣通过）

| # | 事项 | 我的判断 |
|---|---|---|
| ① | **产品注释里留着两条已知为假的因果说明**：`game_main.gd:796-797`（「`get_mipmap_count()` 读的是已上传 GPU 的 `rd_texture`…跳层发生在首帧之前＝**时机盲区**」）与 `:800`（「`mips=`…只有真窗才量得到＝运行时真吃到」）・同族措辞还在 `:12724-12725`・均已被 §2③ 反证 ・🟢 **主窗已裁「改」・12-25 落地＝§10**（零代码行・`8bb75091`→`f958f22c`） | 该改（留着会误导下一个读者）・但**改注释也漂面**（`8bb75091`→新）・而实拍面账就断了。补丁文本我已备（只动那 5 行注释・零代码行），**要不要为注释重开面账请主窗裁**；若裁「改」，我按同行替换重跑 S99E（headless・不烧窗额）＋重钉 `WANT_GMAIN`・复判件对**同一份冻结 log** 会正确报「产品面已不是实拍面」并 HALT＝这条得由主窗明确放行才写 |
| ② | **沙箱串状态**要不要收口 | 建议票2 之后单开一张小票：`lg_sandbox` 跑前删 `user://_smoke_codex.cfg`・并把 appdata 面账（前后 md5）加进 `faces_to` 族。⛔ 我在本票内动在册腿件模板 |
| ③ | **合成收益只有 −1%…−2%・中央 1:1 目视无差**＝作者说的「脱节」这条治好了吗？ | 数值上：bg 层治好了（−46%）、画面没怎么变（bg 在 0.78 alpha＋地板瓦片＋道具之下）。若作者要的是**看得见的**变化，下一档该动的是 ①bg 预缩到整数比／②再压 alpha／③给 bg 单独对齐 ZOOM——都**越本票令面**・⛔ 我自行加码 |
| ④ | **要不要一张 LINEAR-only 对照臂实拍**（分离「双线性」与「链」在画面上的差） | ① 的三臂已在 CPU 侧把这条拆开（链净增量 −9.8%…−13.1%）・**不必再烧真窗**；若主窗要像素级对照，那是第 3 趟＝超额度・请显式点单 |
| ⑤ | **判收口径** | 本票交付面＝`8bb75091`・实拍面＝同一个（FIX 行现读等）・ENVBASE 绿・在册闸全绿・唯一红是坏尺且已同 log 复判・效果量见 §5。⛔ 我据此自称通过 |

## §9 证据清单（路径・面号现读）

| 件 | 面 |
|---|---|
| `scripts/game_main.gd` | 实拍 **`8bb75091`**・交付 **`f958f22c`**（剥注释两版等＝`73d407f9`）・`scripts/player.gd` `80c90eeb`（未动）・备份 `logs/game_main_8bb75091.gd.bak` |
| 8 枚 bg 边车 | 例 `floor_silent.png.import` `9bc9425f`・`git status --porcelain` 枚=9 |
| `_tools/spr99/run_s99e.sh` | `5164dd33`→**`bc5e3b5d`**（§10）・driver：面 `8bb75091` 趟 `fc2efde3`（绿）・面 `f958f22c` 复跑第一趟 `7abc105b`（**红 1＝E1 层数**）・第二趟 **`4af4316d`**（绿）・各自 `.prev-` 在盘 |
| `_tools/spr99/run_s99f.sh` | `a9fae07a`・`logs/s99f_driver.txt` `706379e7`（原判红 1）・`logs/s99f_real.log` `ace31720` |
| `_tools/spr99/rejudge_s99f_v2.sh` | `6212e88f`・`logs/s99f-rj4_driver.txt` `bbea5e01`（绿・RJTAG 每轮换名・⛔ 覆写旧证据） |
| `_tools/spr99/_probe_mips2.gd`／`_probe_mips3.gd` | `d7c90997`／`db88a8c4`・`logs/probe_mips2.txt` `8b68bb28`／`logs/probe_mips3.txt` `4429239d` |
| `_tools/spr99/_mk_mipflag.py` | `75682343`・`logs/mipflag.txt` `7cbb6c9a`（`generate=True flag[18]=0x80` 枚=8・False=103・非 floor 泄漏段=空） |
| `_tools/spr99/_mk_alias.py`／`_mk_linarm.py` | `9037980b`／`5f79e0b6`・`logs/s99f_alias_mat.txt`／`logs/s99f_linarm.txt` `34fa3b60` |
| `_tools/spr99/_mk_framediff.py`／`_mk_aliasview.py`／`_mk_bgstrip.py`／`_mk_toastmask.py` | `929a6b15`／`c70d17dc`／`f60006ca`／`8b4537a0`・`logs/s99f_framediff.txt` `2745e9c2`／`_v1.txt` `e9095806`／`_v1vsv2.txt` `2c1b8ee6`／`s99f_toastmask.txt` `1d8e6523` |
| 实拍帧 | `shots/s99f/s99f_f{1,2,4,7,11,16,22,30,60}.png`（交付面・1280×720）・v1 趟归档 `shots/_prev_s99f_1225125604/`・票1 基准 `shots/s99c/` |
| 目视件 | `views/s99f_alias_strip_bgnohud.png` `c7023143`（HUD-free bg 块）・`views/s99f_alias_strip_small.png` `a6d6f449`（含 HUD 字形）・`views/s99f_tri_{2,11}.png` `36dee308`/`194b708b`（s99c／v1／v2 三联裁切・HUD 面板可见） |
| 沙箱 | `appdata/s99f/…/_smoke_codex.cfg` `8961f8a0`（v2 收口态）・`appdata/s99b/…` `eab4298c`（票1 基准趟） |
| SCRATCH 纪律 | 上述 `_mk_*`／`_probe_*` 全在 `_tools/`（`.gitignore:6` 内）・⛔ 当在册尺件引用 |

## §10 主窗裁① 落地（注释修・零代码行）・复跑账（12-25 13:34–13:42）

**改动**＝只动假因果注释所在的 **7 行**（`:796`・`:797`・`:800`・`:12723`・`:12724`・`:12725`・`:12726`）・**代码行 ±0**。
比令面点名的 5 行多出两行：`:12723` 尾句「读的是」与 `:12726` 是同假因果被拆在三行上，只改两行会留下读不通的残句（一律同行替换・⛔ 增删行）。

| 面账 | 值 |
|---|---|
| `scripts/game_main.gd` | `8bb75091` → **`f958f22c`**・**剥注释 md5 两版逐位等＝`73d407f9`**・总行 12734 不变・注释行枚 1733 不变・`git diff --stat` 仍 **+34/−0** |
| 回退路径 | `_tools/spr99/logs/game_main_8bb75091.gd.bak`（现读 `8bb75091`＝实拍面逐字节备份） |
| 腿件 | `run_s99e.sh` `5164dd33` → **`bc5e3b5d`**（只动 `:30 WANT_GMAIN` 一行・`:28 ENVBASE`／`:27 FPBASE` 一字未改）・`bash -n` OK |

**复跑第一趟＝判红 1 枚・红在 E1**（driver `7abc105b`・归档 `s99e_driver.txt.prev-20261225-133937`・r2 log `98677f9c`）。
- 该趟 r1 全绿在册（`E1=a67ff557`・`[SMOKE-BG]` 形制全等枚 1・`SAMPLE filter=4 ×3`・`img_mips=10 img_has=true`・音频 22 键・done 11 段互比 yes・净零 added=0）；r2 唯一红＝`E1=9f929281`。
- 定性＝**不是值漂、是多打一行**：r1 打 `floor=1,1,2` 三行，r2 打 `floor=1,1,2,3` 四行，且 **r2 的前三行与 r1 逐字节全等**（`cmp /tmp/e1_r1.txt /tmp/e1_r2h.txt`）⇒ rng／布局序列没动，只是这趟在预算内多下一层。
- 病因在**尺**不在产品＝`lg_run` 的收车预算是 `--quit-after 9000`（**idle 帧**），而 `game_main.gd:710-712` 自证 idle:phys 交换比随负载漂（同机同码同 seed 实测 2.370 vs 1.934・相差 22%）⇒ 固定帧预算交付的仿真秒不可复现；`SMOKE_TICK_BUDGET`（`:245`・物理拍甲闸）**不在 ENVBASE 里**，19 份在册／本轮 s99e·s98a log 中 `[SMOKE-BUDGET]` 收据**一枚都没打**＝甲闸从未挂上。外层保险 `idle_cap` 也取 `SMOKE_RESIDUE_RULER=9000`（`:253`）＝同为帧计。
- 改动惰性的正证：本轮 r1 仍精确命中 `a67ff557`，且前 5 趟（面 `8bb75091`）虽全绿，两趟 log 行数本来就不同（LF 1019 vs 1008）・末 `[SMOKE] t=` 在 **123.6～137.6 s** 抖 ⇒ 这把尺一直是**贴边绿**，「末层 2／末层 3」的分界正落在噪声带里，⛔ 我改注释能把它推动（纯注释进不了编译产物）。

**复跑第二趟＝绿・硬红枚=0**（driver **`4af4316d`**・r1 log `276da468`／r2 log `4731c524`・13:39:42–13:42:08）。
起程钉现读全等（`player=80c90eeb`／`gmain=f958f22c`／`v2=ffdc99fc`／`guard=51cb89e3`）・`.import` 总 254 枚中 `generate=true` 恰 **8** 枚且非 `floor_` 命中 **0**・bg 素材 8 枚面未变・done 段两趟各 11 且集合相同、与在册基准缺=空 新=空・净零 added=0。该趟末 `t=`＝125.9／**133.5**（仍 3 行）＝帧间散布仍在，只是没跨层界。

⚠ **我不拿这趟绿冒充「E1 稳」**：两趟同机相隔 3 分钟、负载相近，绿＝没踩到边界，不等于边界消失。以下两条请主窗裁（本窗 ⛔ 自改 ENVBASE・⛔ 改判据凑绿・⛔ 自改在册复判件）：

| # | 事项 | 我的判断 |
|---|---|---|
| ⑥ | E1 这把尺**按 idle 帧收车**⇒「指纹枚数＝到过的层数」是负载的函数。任何 ENVBASE 腿都共享这条贴边红・**含票2 §D 的「E1 `a67ff557` 不漂」** | 三条路请择一：**(甲)** 承认它是贴边闸，红时按「前缀逐字节等＋层数差 1」判为尺性红复判（本件已把证据形制跑通・可复用）；**(乙)** 给 ENVBASE 挂 `SMOKE_TICK_BUDGET`（预算换成物理拍・`:714-720` 已实现、收据会开始打）——但那是**改被回归对象 ENVBASE 本身**、要重立 FPBASE 与全部在册基准趟；**(丙)** 挪 `--quit-after` 到离层界更远处，代价同样是重跑在册基准。**我一条都没动**，票2 按现令面（E1 须 `a67ff557`）接，踩到就按 ⑥甲 报主窗。 |
| ⑦ | 票1b 的**交付面从此是 `f958f22c`**，而**实拍面仍是 `8bb75091`**（真窗额度 2/2 已尽・⛔ 重拍） | 两版剥注释逐位等 ⇒ §4 的复判结论与 §5 的效果量对 `f958f22c` 同样成立（注释不进编译产物）；但 `rejudge_s99f_v2.sh:25/43` 的 `WANT_GMAIN=8bb75091` 今后会正确报「产品面已不是实拍面」并 HALT＝**这条不是 bug・是它该有的行为**。若要复判件也跟着新面，请主窗明令（我 ⛔ 自改在册复判件）。 |

## §11 主窗补裁回写（12-25・commit `a5717ae`）＋「零代码行」换成机证件

- 收口已判：**面 `f958f22c`**・冻结表**五十三取 `20d84972`**（39/39・漂 1 行＝`game_main`）已刷、已 commit（`b1b1767`→`a5717ae`）・核验件＝`SPR99_主理人核验_票1b收口_注释零行与五十三取_v1.md` **`a00d7477`**。令面 5 行之外的 2 行同句残段（`:12723` 尾句・`:12726`）**照准**。
- **⑥ 裁＝采甲（临时）**：票2 照常按 E1 须 `a67ff557`；踩红时按「**前三行 prefix 逐字节等＋层数差 1**」判**尺性红**报主窗——**prefix 不等即真红・⛔ 拿它当挡箭牌**。根修（乙・ENVBASE 挂 `SMOKE_TICK_BUDGET`）**另并腿件卫生小票**试行，⛔ 票2 内、⛔ 动 ENVBASE。
- **⑦ 裁＝准照记**：两版剥注释逐位等；`rejudge_s99f_v2.sh` 遇现面 HALT＝正确行为・⛔ 改在册复判件。
- 🔴 §10／§9 原先手抄的 `73d407f9`（及我复算时的 `9510c753`）＝**同一命题的两种手搓剥法**，剥法不可复算则面号不可复算，故换成一枚可重跑的证件：

| 证件 | 面 | 结论（现读） |
|---|---|---|
| `_tools/spr99/_mk_stripdiff.py` | `73541061` | 用法＝`python _mk_stripdiff.py logs/game_main_8bb75091.gd.bak <现面>`・逐行截 `#` 后拼代码前缀求 md5 |
| `_tools/spr99/_mk_stripdiff.txt` | `fee864e0` | `A=8bb75091 / B=f958f22c`・**`CODE_PREFIX md5 两版等＝`b420b658`**・行数 12733/12733 等・`CHANGED_LINES=7`・**`CODE_CHANGED_LINES=0`**・逐行 `full_line_comment=YES`（`:796/:797/:800/:12723/:12724/:12725/:12726`）・`VERDICT=ZERO_CODE_LINE` |

- 票2 现读基更新（票2 令 §前言写的是 `game_main.gd 2eb226f3（票1 后）`・已过两代）：**起点＝`f958f22c`**（HEAD `a5717ae`）・`assets.gd 95f77c18`・`hero128_atlas.png ce6f7409`・来料 v3 `2d96e35f`。 |
