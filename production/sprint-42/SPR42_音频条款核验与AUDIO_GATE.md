# Sprint 42 · 音频条款核验 + `AUDIO_GATE` + 对我上一份裁定的更正

> 触发：作者 2026-12-02 判断栏裁定「**先查条款，再换**」（音频暴露处置）。
> 上游：`production/sprint-25/SPR25_音频合规清单.md`（§2 暴露记录 / §4 路径表 / §5 替换规格）、
> `production/sprint-26/SPR26_*`（BGM 自合成三件套）、`production/sprint-42/SPR42_主理人裁定_网页端Plus生成能力三线与音频暴露.md`（本件更正的对象）。
> 取证件：`_tools/spr42_measure/sfx_provenance_probe.py`（只读、纯标准库、gitignored）。
> 纪律：本文**未改任何仓库文件、未运行 Godot 写路径、未 commit**。条款抓取时间 2026-12-02 15:12–15:15 UTC。

---

## 0. 结论在前

1. **我上一份裁定稿说错了一件，且是说反了**：现网 `resources/audio/` 的 13 个音频**已不含第三方内嵌标记**（0 个 ID3、0 个 `Wave Bank#`）。星露谷字节是在**基线 `4b96035`** 上，S25/S26 已把内容覆盖掉。见 §1。
2. **但暴露没有清零，剩下的是「证据缺口」**：BGM 三首有入库生成器（`production/sprint-26/tools/spr26_bgm_synth.py` + `encode_bgm.sh` + `spr26_bgm_probe.py`），**SFX 十段没有任何生成脚本或来源记录入库**。我只能证明它们**不是**旧录音的换壳（§4），不能证明它们**是谁做的**（§7 待裁）。
3. **Google 条款不禁止把产物用进发售游戏**——它的约束是另外三件事：不得把 AI 内容谎称人做、不得用产物去训练模型、以及**责任全在你**（无侵权担保 + 商用即被重分类为 business user + 该身份触发赔偿条款）。逐字原文与出处见 §2。
4. 所以音频线**不必等条款放行才开**——它其实**早就开过并走完了自合成那条**。本批真正要做的不是「能不能用 Lyria」，而是**把 S25 §5 的音频规格升格成有闸的 `AUDIO_GATE`，并给 SFX 补上生成脚本或来源账**（§5、§6）。
5. 生成式音频（Lyria）**准到 L2 预览层，不进 `resources/`**：与静态板同判。理由三条，见 §6。若作者明确要它进生产，那是作者的裁定，我按 §5 的 G-A7/G-A8 加两条硬前置。

---

## 1. 更正：现网音频字节的真实状态

我 2026-12-02 早些时候写的「现网 14 件音频是第三方商用作品字节」（`SPR42_主理人裁定_…:16` 与 §3.2）**不成立**。它是把 S25 审计稿**当时**的事实当成了**现在**的事实——`SPR25_音频合规清单.md:14/22-24` 记录没错，错在我没现读就引用。

现读（`_tools/spr42_measure/sfx_provenance_probe.py` §A + 逐文件 ASCII 扫描）：

| 面 | 基线 `4b96035`（S25 覆盖前） | HEAD（现网） |
|---|---|---|
| `Cowboy_gunshot.wav` → `sfx_shoot.wav` | 22,372 B，含 `LIST/INFO/INAM` = **`Wave Bank#267 (Cowboy_gunshot)`** | 22,092 B，**0 标记** |
| `cowboy_monsterhit.wav` → `sfx_hit.wav` | 44,402 B，`Wave Bank#275 (cowboy_monsterhit)` | 44,144 B，**0 标记** |
| `Cowboy_Footstep.wav` → `sfx_footstep.wav` | 44,392 B，`Wave Bank#270 (Cowboy_Footstep)` | 44,144 B，**0 标记** |
| `1-27 Journey…(Overworld).mp3` → `bgm_overworld.mp3` | 2,470,572 B，ID3 `ARTIST…Stardew Valley Original Soundtrack` | 600,300 B，**裸帧 `0xFFFB`，无 ID3v1/v2/Xing** |
| 其余 6 wav | 均含 `Wave Bank#NNN (cowboy_xxx)`（§4 输出逐条） | 均 **0 标记** |

- 附带抓到 S25 记的那条元数据不一致**属实**：`cowboy_monsterdie.wav` 的 `INAM` 写的是 **`Wave Bank#269 (cowboy_dead)`**（与 `cowboy_dead.wav` 同源同串），而 `sfx_enemy_die.wav` 时长 0.459s、`sfx_player_die.wav` 2.300s ⇒ 当年确实是两个不同长度的文件共用一条命名错误的元数据。
- 数字勘误（顺手记，防复踩）：`SPR30_改名实施单_编程侧.md:14` 写「14 个文件」、`:70` 写「15 个文件（2 图 + 10 wav + 3 mp3）」。实测音频 = **13**（10 wav + 3 mp3），加 2 图 = **15**。所以 `:14` 的「14」是错的，`:70` 对。S30 已收官，**不回改历史正文**，在此登记。

**这条更正改变裁定吗？改变一半**：音频「替换」这个前提没了（已完成），所以「Lyria 用来替换星露谷」这条我原来说的「最高价值用途」也作废。剩下的价值判断变成「**要不要再加内容**」——那是设计题，不是合规题。

---

## 2. Google 条款原文入册（消费者侧，非 API）

⚠ 先说边界：**我不是律师，本节只登记条款原文与它的字面含义，⛔ 给法律意见**。且必须区分两套池子：`aistudio.google.com` 那套「Google won't claim ownership」是 **API/开发者条款**，**不能**拿来给 AI Plus 网页端订阅背书（我上一批已犯过一次，此处钉死）。

### 2.1 《Google 服务条款》（`https://policies.google.com/terms?hl=en-US`，抓取 2026-12-02 15:14 UTC）

- **License / §231**：「**Your content remains yours, which means that you retain any intellectual property rights that you have in your content.**」
  ⇒ 这是**保留**条款，不是**授予**条款。Google 没说产物归你，也没说你能拿到版权；它说的是「你对自己的内容**本来就有**的权利，它不抢」。产物在多数法域能否构成受版权保护的作品，取决于人类作者成分——这条不由我在本件里拍。
- **footnote「your content」/ §525**：「Things that you **create**, upload, submit, store, send, receive, or share using our services」⇒ 用服务生成的东西落进「your content」的定义域，故 §231 适用于产物。
- **Permission to use your content / §226**：「If you choose to upload or share content, please make sure **you have the necessary rights to do so** and that the content is lawful.」⇒ 上传**参考素材**（例如把别的游戏音频喂进去做 remix）的义务在我方。
- **Don't abuse our services / §211**：「**misleading others into thinking that generative AI content was created by a human**」列为滥用。
- **Prohibited use / §215**：「using our services (**including the content they provide**) to violate anyone's legal rights, such as intellectual property or privacy rights」⇒ 产物撞了别人的权利，责任在用的人。
- **Prohibited use / §218**：「**using AI-generated content from our services to develop machine learning models or related AI technology**」⇒ 若将来想做「用出图反哺训练一个像素/BGM 小模型」，这条**直接禁止**，与美术合规草案里「扩散产物反哺精灵」的设想叠加一层合同限制（不只是质量问题）。
- **Warranties / §373**（全大写原文节选）：「WE PROVIDE OUR SERVICES **"AS IS" WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING … NON-INFRINGEMENT**」。
- **Liability / §393**：「Google's total liability … is limited to the greater of (1) **$200** or (2) the fees paid … in the 12 months before the dispute」。
- **For business users and organizations only / §399**：「you'll **indemnify Google** … for any third-party legal proceedings … arising out of or relating to your **unlawful use** of the services or violation of these terms」，并明确覆盖 claims/losses/damages/judgments/fines/litigation costs/legal fees。
- **footnote 定义 / §463 + §467**：business user = 「not a consumer」；consumer = 「an individual who uses Google services for **personal, non-commercial purposes outside of their trade, business, craft, or profession**」。

### 2.2 《Generative AI 禁用使用政策》（`https://policies.google.com/terms/generative-ai/use-policy?hl=en-US`，Last Modified **December 17, 2024**，抓取 15:12 UTC）

- **1.6**：「**Violates the rights of others, including privacy and intellectual property rights** …」
- **4.5**：「**Misrepresenting the provenance of generated content by claiming it was created solely by a human, in order to deceive.**」
- 尾注：「We may make exceptions to these policies based on educational, documentary, scientific, or **artistic** considerations …」

### 2.3 对本项目的四条可执行推论

| # | 推论 | 可证伪判据 | 落点 |
|---|---|---|---|
| P-1 | 商用**不被禁止**，但一旦作品进入「发售/盈利」语境，作者身份按 §467 就从 consumer 滑向 **business user**，触发 §399 赔偿条款，同时 §393 的 $200 上限与 §373 的无侵权担保把撞车风险留在作者侧 | 「条款里是否有禁止商用产物的句子」→ 全文 grep `commercial` 无禁止句 ⇒ 不禁止；身份判定看 §467 定义是否被「trade/business」满足 | 风险由作者知情承担即可，⛔ 我替作者说「安全」 |
| P-2 | 游戏与文档里的素材声明**不得主张「人做的」**。现 `玩法说明.md` 若写「全部为本项目原创生成」，对**自研程序化**素材属实；对任何扩散产物**不属实且触线 §211 / 4.5** | 打开 `玩法说明.md` / README 的素材段，逐句问「这句对每件资产都为真吗？」；有一件 L1 产物 ⇒ 这句必须改写 | 见 §5 G-A6 |
| P-3 | 产物**不得用于训练模型**（§218）。「用网页端出图攒数据集去微调一个像素精灵模型」这条路线**合同上就封死**，不只是质量上不合格 | 若将来出现任何 `train/finetune/dataset` 脚本读生成产物目录 → 违 P-3 | 记进美术合规草案 §待议 |
| P-4 | 相似性风险**没有外部兜底**（§373 无担保 + §215 责任在人 + §393 上限 $200）⇒ 「听/看起来不像别人的」必须变成**我方机检 + 人检**，⛔ 指望平台 | 见 §5 G-A5（旋律相似性可执行判据）与 §4 的教训：无对照组的相似度测量等于没测 | G-A5 |

---

## 3. 现网音频实测基线（`AUDIO_GATE` 的基准值来源）

全部为 2026-12-02 现读，尺子＝纯标准库解 RIFF + MPEG 帧头，不依赖 ffmpeg（注：`encode_bgm.sh:16` 记的剪映 ffmpeg 路径 `C:/Users/TangUser/AppData/Local/JianyingPro/Apps/11.4.1.14443/ffmpeg.exe` **今天已不存在**，`[ -f ]` 实测 `ffmpeg MISSING at recorded path`——这条要写进单里，否则下批照抄必红）。

| 文件 | B | sr | ch | bit | 时长 s | 峰值 dBFS | RMS dBFS | L==R % | md5 |
|---|---|---|---|---|---|---|---|---|---|
| `sfx_boom.wav` | 255648 | 44100 | 2 | 16 | 1.449 | -4.22 | **-18.00** | 2.20 | `099a3e870969e458e665e96032cb40dd` |
| `sfx_enemy_die.wav` | 81012 | 44100 | 2 | 16 | 0.459 | -3.00 | **-18.00** | 2.65 | `9489ec6d16cf55071a9bd4d5080dc3dc` |
| `sfx_footstep.wav` | 44144 | 44100 | 2 | 16 | 0.250 | -2.12 | **-18.00** | 13.21 | `f01e7312fde01b8bcb69f24625811d04` |
| `sfx_hit.wav` | 44144 | 44100 | 2 | 16 | 0.250 | -2.34 | **-18.00** | 13.54 | `b2f58d0edb2b8c6038258cfe90523e1e` |
| `sfx_pickup.wav` | 52964 | 44100 | 2 | 16 | 0.300 | -3.11 | **-18.00** | 9.37 | `26963306a9d4898e009d90e5878aa590` |
| `sfx_player_die.wav` | 405764 | 44100 | 2 | 16 | 2.300 | -5.37 | **-18.00** | 1.04 | `47e575d959fdaf6f87999ffb0290b185` |
| `sfx_powerup.wav` | 105884 | 44100 | 2 | 16 | 0.600 | -5.39 | **-18.00** | 1.45 | `fd1ac518008e2a0e508b15e410a070c9` |
| `sfx_reload.wav` | 118936 | 44100 | 2 | 16 | 0.674 | -2.20 | **-18.00** | 54.17 | `308b64bd9780a73838494cabb3f09e06` |
| `sfx_secret.wav` | 211724 | 44100 | 2 | 16 | 1.200 | -7.43 | **-18.00** | 4.86 | `dd6f89e6b04b6f876450bd58ff617f1f` |
| `sfx_shoot.wav` | 22092 | 44100 | 2 | 16 | 0.125 | -2.98 | **-18.00** | 2.56 | `aa8ac40b8626b31c47f53346a1d4b2be` |
| `bgm_finale.mp3` | 500598 | 44100 | 2 (dual) | MP3 L3 CBR160k | ≈25.03 | — | ≈-20 LUFS-I（S26 实测口径，今日无 ffmpeg 不可复测） | — | `28c159d035528130019fc6a27b31fa87` |
| `bgm_outlaw.mp3` | 380538 | 44100 | 2 (dual) | MP3 L3 CBR160k | ≈19.03 | — | 同上 | — | `6e10dbb0ce401ce9b120949d68220090` |
| `bgm_overworld.mp3` | 600300 | 44100 | 2 (dual) | MP3 L3 CBR160k | ≈30.02 | — | 同上 | — | `c00665585195ae121d06f841fcf30fc0` |

`.import` 参数核对（`resources/audio/sfx_shoot.wav.import` / `bgm_overworld.mp3.import` 逐字）：wav 侧 `compress/mode=2`、`edit/normalize=false`、`edit/trim=false`、`edit/loop_mode=0`、`force/max_rate_hz=44100`、`force/mono=false`、`uid="uid://bugv5owgvbaov"`；mp3 侧 `loop=false`、`loop_offset=0`、`uid="uid://bxnwmgiwjuxew"`——与 S25 §5 规格**逐字一致**，运行循环靠 `assets.gd:148 m.loop=true`（S30 红线 #3 的由来）。

**基线里可直接当闸的三条硬事实**：① 十段 SFX 的 RMS **全部精确 -18.00 dBFS**（不是巧合，是 S25 §5 的统一基准被执行了）；② 峰值区间 -2.12 ～ -7.43 dBFS，满足 ≤ -1 dBTP；③ 时长全部为整毫秒且「不得显著加长」——最长 `sfx_player_die` 2.300s。

---

## 4. 「新字节是不是旧录音的加工」——取证与测法自纠

三个测法，按判别力排序。**先说作废的那个**：

- ⛔ **包络互相关（5ms hop，±40ms）——判据不成立，作废**。同配对 r_rms = 0.505～0.982，看着像「全是衍生」；但**对照组（90 个无关配对）中位 0.667、最大 0.978、10% 分位 0.384**。同配对的分数**没有系统性高于无关配对** ⇒ 这尺度上任何两条打击音效都像彼此。若无对照组我就能写出一份「十条全定罪」的假报告。**教训入册：相似度判据必须自带对照组，对照中位 ≥ 阈值的判据⛔ 用作定罪依据。**
- ✅ **内嵌标记（判别力强）**：旧 blob 10/10 含 `LIST/INFO/INAM`（XACT `Wave Bank#`）与 ID3，HEAD 0/13。⇒ **排除**「只删元数据不改波形」。
- ✅ **声道关系（判别力最强，且便宜）**：旧版四条实测 `L==R` = **100.00%（逐样本全同）**——XACT 导出是把单声道塞进双声道（与 mp3 的 `dual channel` 一致）；HEAD 十段 `L==R` = **1.04%～13.54%**（仅 `sfx_reload` 54.17% 偏高）。
  ⇒ 一个 L/R 完全相同的源，**不可能**经过「裁剪 + 归一化 + 重编码」变成左右只有 2% 样本相同的双声道内容。加上样本级 md5 全不同、共同窗口逐样本相同率 0.0%～0.2%、平均绝对差 1862～3378（16-bit 满量程的 6%～10%）、时长取整到 ms、RMS 钉在 -18.00 ⇒ **判定：现网 SFX 是新渲染的立体声内容，⛔ 星露谷录音的换壳**。
- ⚠ **强度边界（诚实标注）**：本组证据**强**排除「同一 PCM 的浅处理」；**中**排除「重处理衍生」（理论上可对左右做不同滤波去相关后伪装成立体声，但那要刻意绕开 100%→2% 这个痕迹，且与 S26 已入库的自合成路线一致，无动机）。要把它变成**完全**排除，需要 §7 那条待裁信息（作者手里当年怎么做）。

BGM 侧不需要这套取证：`production/sprint-26/tools/spr26_bgm_synth.py` 是入库的纯标准库合成器（D 羽五声、drone+钟磬、v2 混音三处改动写明理由），`spr26_bgm_probe.py` 给出实测判读基准（主世界 437Hz / 亡命徒 144Hz / 守关 172Hz 重心），`encode_bgm.sh` 记了三个必踩坑（mp3_mf 写坏 Xing 头 ⇒ 时长探测错成 1/3.5；必须 `-write_xing 0 -write_id3v1 0 -id3v2_version 0` 得裸 `fffb`；必须 `.mp3` 才保 `AudioStreamMP3.loop`）。**内容来源由构造证明**——这正是 SFX 缺的那一块。

---

## 5. `AUDIO_GATE`（音频入库闸·v1）

命名沿用美术侧范式：`SPRITE_GATE` / `STATIC_GATE` / `R114_VFX_GATE`。**规范实体继承 S25 §5，本节只做三件事：把散文变成可机检条款、补 provenance 层、补相似性判据。** ⛔ 新立一套与 S25 冲突的数字。

| 闸 | 条款 | 判据（可观测） | 基准值 |
|---|---|---|---|
| **G-A1 容器与格式** | wav＝RIFF PCM 16-bit / 44100Hz；BGM＝MP3 MPEG1 Layer III / CBR160k / 44100Hz；BGM **必须** `.mp3` | 解头逐字段（本文 §3 表即基准） | 现网 10 wav + 3 mp3 全中 |
| **G-A2 裸帧无元数据** | ⛔ ID3v1/v2、Xing/Info、LIST/INFO/INAM、APED、XMP | 头 3 字节 == `0xFF 0xFB`（mp3）；ASCII 扫 `WAVE BANK/TALB/TPE1/INAM/COWBOY/STARD` == 0 命中 | HEAD 0/13 命中 |
| **G-A3 响度**（🔴 2026-12-04 随裁-2／裁-3 重写：正本 `SPR43_主理人裁定_音频线五条_双尺制与短件口径.md` §2—§3） | **≥400 ms 件**卡的量＝**LUFS-I 本身**；`RMS -18.0 ±0.1 dBFS` 降级为「当年合成器的历史约定」，**⛔ 当响度目标**（裁-2）。BGM 目标 -20 LUFS-I、三首互差 ≤1 LU。**<400 ms 短件**：验收项＝**真峰 ≤ -1 dBTP ＋ 时长 ＋ RMS**，LUFS **只作旁证**且必须带 `short_file=True`（裁-3） | **正本尺＝仓内 `production/sprint-43/tools/spr43_loudness.py`**（纯 numpy，`--selftest` rc=0）；**仓外 ffmpeg＝互证旁证**——⛔ 任何条因它变绿、⛔ 写进跑法当前置，用则记全路径＋版本＋字节＋mtime（现读值见 §5.1-R1）。⛔ 把「补静音后测」与「原生测」的 LUFS 混进同一张表比数。旧写法「LUFS 子项标 `BLOCKED_TOOLING`」**随裁-1 作废**（双尺制下仓内尺即可出数，⛔ 再以工具缺口挂账） | 十段 SFX 现读：RMS 全 **−18.001**（散布 0.000 dB）／LUFS-I 散布 **4.973 LU**（min −19.045／max −14.072）＝**历史事实，非缺陷**；**真峰**最高 **−2.03 dBTP**（`sfx_footstep.wav`，250 ms 短件），次 `sfx_reload −2.15`／`sfx_hit −2.28`／`sfx_shoot −2.61`；越 −1 dBTP 界 0 件。🔴 **本行上一版误记「最高 −2.92 dBTP（`sfx_enemy_die`）」——那是全表第 5 高**（主理人 2026-12-04 现读纠正，正本 `SPR43_主理人核验_音频闸自跑与C5覆盖面.md` §3-②；我复核一致，取数见 `SPR43_编程侧_音频尺标定与实测记录.md` §9 的 `tp_dbtp` 降序命令），**余量按 2.0 dB 不是 2.9 dB 算**。⚠ 本文 §3 旧表那列 **−2.12…−7.43** 是**采样峰值 dBFS**、非 dBTP，两口径⛔ 混填 |
| **G-A4 时长与预算** | SFX 一律不循环、时长整毫秒、**不得显著加长**；三首 BGM 25.03/19.03/30.02s；13 件合计 3.03 MB（wav 1,342,312 B + mp3 1,481,436 B） | 新件与 §3 表逐项比；超 1.15× 需裁定 | 见 §3 |
| **G-A5 相似性（P-4 落地）** | 人检为主、机检为辅：① 旋律件须做**音级序列 + 节拍网格**比对（对 `D:\大纲` 无关，对**已知主题曲**比对）；② 若比对对象不可得，退化为「**两名以上盲听者能哼出原作旋律**」为红；③ 机检⛔ 单独定罪（§4 包络教训） | 比对报告写明参照集是哪几首；⛔「听起来不像」 | 本轮无新增件 |
| **G-A6 声明一致性（P-2 落地）** | `玩法说明.md` / README 的素材段，对**每一件**资产都为真；任何 L1 扩散产物入库 ⇒ 该段必须改成「含 AI 生成素材，见台账」口径，⛔ 保留「全部原创」 | 逐句对照台账 `provenance` 字段；有一件不符即红 | 现段对**自研程序化**素材为真 |
| **G-A7 provenance 台账** | 每件新音频必须落 `production/sprint-NN/` 台账行：来源路径、工具名与版本、**生成脚本是否入库**、seed（若可复现）、编码命令、md5 | 台账缺字段即红；「脚本只在 gitignored `_tools/`」= 红（S26 synth 头注释的原话：**退路是空的**） | SFX 十段目前**无一条满足**（§7） |
| **G-A8 运行时注册** | 新增件必须进 `Assets.SFX`/`MUSIC` 且 key 集合变动有据；未注册即 `game_state.gd` 静默 return（S25 §2.3 的 `suffix` 就是这个坑） | `SMOKE` 跑一遍，`[ERR]`=0 且探针数齐 | — |
| **G-A9 ⛔ 有损中转**（§9 新增；🔴 2026-12-04 随裁-4 补标定态） | 入库 wav 必须 **PCM 直出**，不得由 mp3/opus/aac 解码而来（每经一次有损编码就永久削掉高频，且来源链断裂） | 频带边缘测走仓内件 `production/sprint-43/tools/spr43_band_edge.py`（S42 原式已程序化等值比对，`EQUAL=True`／9 行／254 字符）。状态 **`CALIBRATED_WITHIN_MATERIAL_ONLY`**：判据**只在「同素材有损前后」有效**（A↔B 实测间距 26.74 dB）；阈值带 **≤ −34.4 dB 疑似／≥ −11.6 dB 全带／中间一律不可判**（⛔ 硬切）。C 组（已知有损的现网 BGM）读到 −22.95 落**不可判带** ⇒ ⛔ 据此给现网 SFX 定罪 | ⚠ **三个「6」口径不同⛔ 混用（混用＝造假）**：① 本判据 18 kHz ≤ −34.4 dB ⇒ **6/10**；② 脚本严格 `lossy_flag`（边缘 ≤17k 且 18k ≤ −45 dB）⇒ **3/10**；③ 本文 §9 旧句「HEAD 6/10 在 14—19k 陡降」＝逐频点形状，第三种判据。旧基线全带 21.5k；那 6 件只记「疑似／不可判」，**⛔ 写进本闸当既成事实** |

### 5.1 本次同步台账（2026-12-04 编程侧，依 `SPR43_主理人裁定_音频线五条_双尺制与短件口径.md` 六条）

| 裁定 | 改了哪条 | 改法 |
|---|---|---|
| **裁-1 双尺制** | G-A3 判据栏 | 正本尺＝仓内 `spr43_loudness.py`，仓外 ffmpeg＝互证旁证；`BLOCKED_TOOLING` 字面写法作废；⛔ 任何条因 ffmpeg 变绿、⛔ 写进跑法当前置 |
| **裁-2 §2-A-2 判据作废** | G-A3 条款栏 | 「等 RMS 应聚成簇」不再作判据；改卡 LUFS-I 本身，`RMS −18` 降级为历史约定；4.973 LU 散布记为**历史事实**（要压平走「SFX 响度重排」单，⛔ 算验收） |
| **裁-3 短件口径** | G-A3 条款栏 | <400 ms 件＝真峰＋时长＋RMS 三项卡，LUFS 只旁证且标 `short_file=True`；⛔ 补静音测与原生测同表比数 |
| **裁-4 G-A9 标定态** | G-A9 判据栏＋基准值栏 | 记 `CALIBRATED_WITHIN_MATERIAL_ONLY`；阈值带⛔ 硬切；三个「6」分栏；⛔ 对现网 SFX 定罪 |
| **裁-5 锚点声道** | 新增硬前置（本条） | **LUFS 锚点件必须是 mono**；素材若 dual-mono，期望值＝mono 读数 **＋3.0103 LU** 且须写明。⛔ 拿「和参考尺对上了」顶替——两边一起错 3 LU 照样对上 |
| **裁-6 越界追认＋新硬规** | 新增流程规（本条） | 凡在单里写「本批做不了／工具缺口」，**必须附查过的路径清单**（PATH／盘上既存／venv 附属／能否仓内纯 stdlib 替代），查无才允许写「做不了」 |

**旁证尺在册指纹（裁-1 要求「用则必记」，本枚用过它做互证，故记账）**：
`D:\Software\MCP\comfy-venv\Lib\site-packages\imageio_ffmpeg\binaries\ffmpeg-win-x86_64-v9.0.2.exe`
／`9.0.2-essentials_build (gyan.dev)`／**105,423,872 B**／mtime **11-09 15:58**；
`A....D mp3`、`A....D libmp3lame`、`ebur128`、`loudnorm` 四条在册。
⚠ 它住在 Comfy 环境里，**随环境删除就蒸发** ⇒ ⛔ 当尺、⛔ 当前置；第二支 WinGet 侧 ffmpeg 继续⛔ 用、⛔ 验来历。
**裁定四「⛔ 新装 ffmpeg」仍有效**：本枚用的是盘上既存（`which ffmpeg ffprobe sox` 三条全无，退出码 3）。

---

## 6. 音频线裁定更新（覆盖我上一份 §3.2 的「暂关」）

- **A0 自合成（含程序化 WAV/MP3 生成脚本）＝生产合格**，走 §5 全闸。这是既有路线，BGM 已跑通一次。
- **A1 网页端生成式（Lyria 3 Pro）＝准到 L2**：可进 gitignored `_tools/spr42_gemini_inbox/` 做音色方向参考、可做**内部预览**，⛔ 直接进 `resources/`。三条理由：① G-A7 要求生成脚本入库可复现，扩散服务给不了（作者改一次 prompt 就换一首）；② P-2/P-4 把相似性与声明责任全压到作者身上，而音频撞车的举证难度高于图像；③ 项目已经有能跑、能测、能入账的自合成链路，**边际收益不抵台账断裂的代价**。
- 若作者明确裁定「A1 也要进生产」：我不挡，但按 §5 追加两条硬前置——该件必须在台账写 `provenance=L1_diffusion` + prompt + 日期 + 订阅身份，且 G-A6 的声明段必须同批改写。**同一批**，⛔ 先生产后补账。
- **BGM 是否属于本次改编范围？——属于，但方向不是「加 AI 曲」，而是两件实在的**：① 补 SFX 生成脚本或来源账（§7）；② R114 候选包已经在 triage `coin.wav` / `door.wav` / `light-hit.wav` / `perfect-parry.wav`（`production/sprint-42/r114_candidate_import_contract.md:23-28`，均为 44100Hz **mono** 16-bit，与 G-A1 的 stereo 基线不同 ⇒ 若要入库，是**改基线**还是**允许 mono** 需要我出一条裁定，我倾向后者并把它写进 G-A1 例外项）。
- 工具缺口先补：LUFS 子项现在**没有可用 ffmpeg**。要么作者给一个 ffmpeg 路径，要么我用纯 stdlib 写一个 `ebur128` 近似（K 加权 + 门控）——但那就是**新尺子**，必须自测并与 -20.0 对齐后才能当闸，否则只能标 `BLOCKED_TOOLING`。

---

## 7. 待裁（一条，已开判断栏）

**SFX 十段（S25 提交 `5388808`）当时是怎么做出来的？** 磁盘上查不到：无生成脚本、无来源记录、无 `.fbx`/工程文件。作者回答决定三件事——G-A7 是补脚本还是补来源声明、`sfx_reload` 的 54.17% L==R 是有意还是残留、以及要不要为「可复现音频」单独立一批（对齐 `spr26_bgm_synth.py` 的入库范式）。

---

## 8. 本件自纠（写下来才不会再犯）

1. **引用旧审计稿当现状**：S25 的暴露记录是 2026-11-15 的事实，我 2026-12-02 直接引用未现读 ⇒ 写出「现网仍是第三方字节」这种说反的结论。**新规：凡「现网/仍在」句式，必须本趟现读派生。**
2. **无对照组的相似度测量**：包络互相关若没做对照组，我会把 10 条全判成衍生。**新规：任何相似性判据必须同趟给对照组分布。**
3. **抄历史路径**：`encode_bgm.sh:16` 的 ffmpeg 路径今天已不存在，直接照抄会让门控假红。**新规：外部工具路径每次现测 `[ -f ]`，失效即标 `BLOCKED_TOOLING`。**

---

## 9. 作者答复落册（2026-12-02 判断栏）+ 追加实测

**问**：10 段 SFX 当年怎么做的？**答**：「我在帧表那边在研究合理使用 Gemini 的 Plus 会员，不知道是不是这个情况」⇒ **生成方式不可考**（作者本人不确证）。
**优先级裁定**：**先回去推 W8 精灵批** ⇒ 音频本批**不再开工**，只留本件当基线与闸。

落册后果（三条，都可直接执行）：

1. **G-A7 现档 0/10，状态记 `PROVENANCE_UNKNOWN(作者亦不可考)`**，⛔ 记「项目自制」（那是不实的强断言，触 §2.3 P-2）。
   对外可辩护的说法只到这一层：**「现网音频文件不含任何第三方素材的字节或元数据痕迹（实测 0/13），来源与规格见本台账；其中 SFX 十段的生成记录未入库。」**
2. **新增 G-A9（由本件第二条实测派生）：音频入库必须 PCM 直出，⛔ 经有损码流中转。**
   实测依据（`_tools/spr42_measure/sfx_band_edge.py`，Goertzel 10 频点，8–21.5kHz，相对 8kHz 归一）：
   - 旧基线 `4b96035` 十条 **band_edge 全部 21.5kHz**（全带，18–21.5kHz 处普遍只低 10–25dB）。
   - HEAD 十条：`sfx_hit` 16.0k、`sfx_player_die` 14.0k、`sfx_powerup` 14.0k、`sfx_enemy_die` 17.0k、`sfx_secret` 17.0k、`sfx_boom` 19.0k（这些在 17–21.5kHz 掉到 **-42 ～ -73dB**）；另 4 条（shoot/reload/pickup/footstep）仍到 20–21.5k。
   - ⚠ **本测未标定，⛔ 定罪依据**（同 §4 包络那条教训）：陡降既可能来自「网页端产物 = 有损码流转 wav」，也可能只是合成器本身没做 14kHz 以上谐波。要建立可用阈值，需先用已知全带源（如 `spr26_bgm_synth.py` 产出的 wav）跑同一把尺拿基线。**该标定挂给下批编程侧，本批不做。**
3. **`sfx_reload` 的 L==R = 54.17%** 是唯一一个声道几乎没去相关的文件——与 §4 结论（新渲染立体声）不完全一致，登记为**待查异常**，与 G-A9 标定同批处理。

> 一句话给作者：**音频没有被查到侵权的证据，但也没有能证明「是我们自己做的」的证据。** 这两句的区别，就是台账与口述的区别。
