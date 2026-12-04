# SPR43 · 实施单 · 编程侧 · 音频线开工（把 S42 挂账的四件做完）

依据：`production/sprint-42/SPR42_音频条款核验与AUDIO_GATE.md`（`AUDIO_GATE` v1 ＋ §6 裁定 ＋ §9 落册）、
`production/sprint-25/SPR25_音频合规清单.md` §5、`production/sprint-26/tools/spr26_bgm_synth.py`、`production/sprint-42/r114_candidate_import_contract.md:23-28`。
作者 2026-12-04 晚明令：「**注意音频那些你也要提上日程**」⇒ S42 那句「音频本批不再开工」由作者本人解除。

> 🔴 **本单的读者是队友 agent**（编程侧），⛔ 需要作者代读。口径：设计⛔ 你改、断言⛔ 你改、门控⛔ 你判绿；
> 量到与本文不符就报我，我裁「改口径／改断言／改实现」三选一。

---

## 0. 总裁

- **主线不是"再加一首"，是"把已有的东西变成可复现、有账、有闸的"**。S42 的原话仍然成立：
  「音频没有被查到侵权的证据，但也没有能证明是我们自己做的的证据。」本单就是把后半句消掉。
- 路线锁 **A0 自合成**（S42 §6 已判它＝生产合格）。**A1 生成式（网页端音乐）只准到 L2 预览**，⛔ 进 `resources/`——除非作者另下"进生产"裁定，那就按 S42 §6 追加两条硬前置（`provenance=L1_diffusion` ＋ prompt ＋ 日期 ＋ 订阅身份，同批改写 G-A6 声明段）。
- 网页端「音乐创作」与生图**同源同配额池**（见 `SPR43_设计实稿_角色一致性与生成通道复用.md` §2 C-2）⇒ ⛔ 把"等网页出音"写进关键路径，一律「本地先出一版可判的，网页件只做对照」。

---

## 1. P0 硬前置（不齐就停手出声，⛔ 自行绕过）

| # | 前置 | 现读事实 |
|---|---|---|
| ⓪-1 | **冻结表窗口**：`assets.gd` 在表内，**盘上现值 `282d18ee…`、表上记 `fd0d2f7b…`——两值不等**（本枚 12-04 夜现读）⇒ 该位就是 15 个 `FAILED` 之一。任何要动 `assets.gd`/`game_state.gd` 的车都必须在我这份单里点名，⛔ 顺手改 | `md5sum -c production/sprint-21/SPR21-FROZEN.md5` = 20 OK／15 FAILED；`md5sum scripts/assets.gd` 现读 |
| ⓪-2 | **工具现况本枚已现场查完，⛔ 再当未知数**（见 §2-A 结论） | 12-04 现读：`which ffmpeg/ffprobe/sox` 全 **无**；`JianyingPro/Apps/` 整个目录不存在；Python **3.15.1 ＋ numpy 2.5.4** 可用 |
| ⓪-3 | **⛔ 覆写现网音频字节**：`resources/audio/` 13 件在 P2 逐件替换获批前一律⛔ 动；新件先落 `_tools/spr43_audio/out/` | S42 §3 表给了逐件 md5，替换必须逐件对账 |

---

## 2. P1 工具与基线标定（把两把"未标定的尺"变成能用的尺）

### A. LUFS 子项（G-A3 现为 `BLOCKED_TOOLING`）——**工具问题作者已裁死，⛔ 再当未知数**

裁定四（`SPR43_主理人裁定四则_元件档位基调与工具.md`）：**先不装 ffmpeg，纯 numpy 推进**。
⇒ 你直接走自研路线，⛔ 花时间去搜工具、⛔ 以缺工具为由停手：

1. 写 `production/sprint-43/tools/spr43_loudness.py`：纯 **numpy**（本机实测 Python 3.15.1 ＋ numpy 2.5.4 可用）实现
   **ITU-R BS.1770-4** 思路——K 加权两级滤波（高频 shelving ＋ RIAA 式高通）→ 方均值 → **门限法**（绝对 -70 LUFS ＋ 相对 -10 LU）积分得 `LUFS-I`。
2. ⚠ 这是**新尺子**，先过对齐关再当闸：对 S26 那三首已知 ≈ **-20 LUFS-I** 的 BGM 跑，**偏差 ⩽1 LU 才算可用**；
   同时报**同一把尺在 10 段 SFX 上的分布**（S42 §3 表里 RMS 全是精确 -18.00，LUFS 应聚成一簇；散开就是实现有错）。
3. 交付时给：`ffmpeg=MISSING(已裁不装)` ＋ 三首实测值 ＋ 与 -20 的偏差 ＋ 十段分布 ＋ **实现里每一处近似说明**（⛔ 只报"已支持响度"）。
4. 顺带把 **RMS／峰值 dBTP／整型时长** 三把旧尺一起收进同一支脚本，⛔ 散在 `_tools/` 各处（gitignored＝没写）。

### B. G-A9 频带边缘阈值标定（S42 §9-2 明确"挂给下批编程侧"）

1. 尺子现成：`_tools/spr42_measure/sfx_band_edge.py`（Goertzel 10 频点，8–21.5 kHz，相对 8 kHz 归一）。
2. **拿已知全带源跑基线**：用 `production/sprint-26/tools/spr26_bgm_synth.py` 产出的 **PCM wav**（⛔ 用转码后的 mp3 当基线）测 band_edge，得"我们自己直出的东西应该长什么样"。
3. 再来一条**反向对照**：把同一 wav 先过一次有损编码再解回 wav——⚠ **本批做不了**（裁定四：不装 ffmpeg ⇒ 机器上没有任何 MP3 编码器）。
   ⇒ 该子项**挂账**，本批只做**无损侧**：全带基线 ＋ 项目内不同合成配方之间的分布当对照组。⛔ 因缺对照就把 G-A9 当"已标定"，如实写 `PARTIAL_NO_ENCODER`。
4. 输出：阈值建议值＋两条基线数值表＋**对照组**（S42 §8-2 新规：相似性/带缘判据必须同趟给对照组分布）。⛔ 未经此标定就把 HEAD 那 6 条 14–19k 陡降**定罪**为"经有损中转"——S42 已写明那只是嫌疑。

### C. `sfx_reload` 的 L==R = 54.17% 异常（S42 §9-3）

- 现读复核（同 §4 测法：逐样本相同率），并给**同一把尺在其余九段的值**做对照（S42 表：1.04%–13.54%）。
- 结论只写三选一：`有意（双声道近同内容）`／`残留（半去相关处理失败）`／`不可判`，每条都要有支撑数字。⛔ 替作者猜动机。

---

## 3. P2 SFX 可复现化（G-A7 从 0/10 变 10/10）

现状：10 段 SFX **无生成脚本、无来源记录入库**（作者 12-02 亦答"不可考"）⇒ G-A7 记 `PROVENANCE_UNKNOWN`，⛔ 记"项目自制"（不实即触 §2.3 P-2）。

路线（对齐 BGM 已有的入库范式 `spr26_bgm_synth.py` ＋ `spr26_bgm_probe.py` ＋ `encode_bgm.sh`）：

1. **逐件重建**：新建 `production/sprint-43/tools/spr43_sfx_synth.py`（纯 stdlib 写 PCM WAV），每件一个函数，输入＝规格参数（时长 ms、包络、滤波、声像宽度、seed），输出＝44100 Hz／16-bit／stereo／RMS -18.0±0.1 dBFS／峰值 ≤ -1 dBTP（G-A1／G-A3）。
2. **对齐现网听感**：先量现网件的特征（时长、RMS、峰值、起音位置、频谱重心——现有尺子够了），让重建件**数值上贴近现件**，替换后听感不跳。基准值就用 S42 §3 那张表（十段时长 0.125–2.300 s，RMS 精确 -18.00）。
3. **逐件替换需我批**：一次一件，交「新件 md5 ＋ 三项实测 ＋ 与现件差异 ＋ 试听路径」，我核一条你替一条；⛔ 一次全换。
4. **入库即带 `.import` 侧档**：wav 侧 `compress/mode=2`、`edit/normalize=false`、`edit/trim=false`、`edit/loop_mode=0`、`force/max_rate_hz=44100`、`force/mono=false`——逐字照现网（S42 §3 末段已核对过），⛔ 自创参数。
5. 生成脚本与探针**必须入 `production/sprint-43/tools/`**（⛔ 只留 gitignored `_tools/`；S26 synth 头注释原话：「退路是空的」）。

---

## 4. P3 内容缺口（设计侧我出方向，你只做能不能落地的核验）

R114 候选包已在 triage 的 4 件：`coin.wav`／`door.wav`／`light-hit.wav`／`perfect-parry.wav`
（`r114_candidate_import_contract.md:23-28`，44100 Hz **mono** 16-bit）。

- **我的裁定（本单生效）**：`G-A1` 加**例外项**——SFX 允许 mono，`force/mono=false` 保持，运行侧不强制立体声；理由：现网 `player.gd`/`game_main.gd` 走 `AudioStreamPlayer` 单声道输出即可，硬做 stereo 化反而要新处理链。**基线数字不变**（44100／16-bit／RMS -18／峰值 ≤ -1 dBTP）。
  ⇒ 该例外要**同步写进 `AUDIO_GATE` 的 G-A1 行**（改口径由我做，⛔ 你改断言）。
- 真正的缺口排序（我定的优先级，你按此排产）：① 完美盾反／破绽（`break_point`）／K3《借一刀》借用命中 三个**玩法读点**音（玩家要靠声音判断规则，见 S41 R106／R111 系）；② 签名怪各自的**起手音**（现只有香灰童遮线与吞声鬼的声音闸，⛔ 新音也⛔ 改旧音，先出规格）；③ BGM 三首**不变**（S26 已闭环，只在 G-A3 工具到位后补测 LUFS 归档）。
- ⛔ 新增第三首 BGM、⛔ 任何"生成式音乐进生产"的尝试，均待作者裁定。

---

## 5. P4 必须跑的门控

1. `SMOKE=1` 主车：`problems=0`／每探针 `done checked=N declared=N`／`[ERR]`=0／`ok=false`=0。
2. **E1 指纹**：`SMOKE_META_FINGERPRINT=1`（⛔ 误记成 `SMOKE_META`），指纹逐字不漂移——音频改动理论上⛔ 动 rng，一旦漂移就是接错了调用点。
3. **churn 对比必钉 `SMOKE_SEED`**（不钉会有上百行假差异）；只比断言行。
4. 新增音频探针建议挂 `SMOKE_AUDIO_GATE` 一类新 env（⛔ 复用既有名），`_W8F_DECLARED` 那套自校验范式照抄：`checked == declared` 才绿。
5. 帧数：涉及存档链的 `SMOKE_SAVE` 车要 `--quit-after 3200`（历史假绿教训）。
6. 冻结表⛔ 你刷（收官由我手工刷并逐件标来路）。

---

## 6. 禁止事项

- ⛔ 改 `AUDIO_GATE` 任何条款文字或数字（要改报我，我在正本里改）；
- ⛔ 未经我逐件批准就覆写 `resources/audio/`；
- ⛔ 用有损码流中转再解回 wav 当入库件（G-A9）；
- ⛔ 把 LUFS 标 `BLOCKED_TOOLING` 的车报成"响度已验"；
- ⛔ 凭历史路径调工具（`[ -f ]` 现测）；
- ⛔ commit／push 需要你自行判断范围——本批起作者已令"更新推送是给你们用的"（`AGENTS.md` §8.1），⚠ 但**推送配方必须带 `-c http.proxy="" -c https.proxy=""`**，否则恒被中间层复位；⛔ force／⛔ 改写已推送历史。

## 7. 报告格式（照此，⛔ 自由发挥）

```
A. ffmpeg            FOUND(<绝对路径> ｜ version 首行) / MISSING → stdlib_ebur128 自测三首 = x/y/z LUFS-I
B. G-A9 标定         全带基线 (…) ｜ 有损对照组 (…) ｜ 阈值建议 (…) ｜ 对照组分布 (…)
C. sfx_reload        L==R 复测 (…) ｜ 九段对照 (…) ｜ 结论=有意/残留/不可判
D. SFX 重建          已交 n/10 ｜ 逐件 md5+RMS+峰值+时长 ｜ 待批件
E. 门控              validate / 探针 / [ERR] / E1 / churn 各给实测数
F. 与我口径不符之处  （有就写，⛔ 自行裁）
```
