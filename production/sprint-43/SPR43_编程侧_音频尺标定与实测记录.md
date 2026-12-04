# SPR43 · 编程侧 · 音频尺标定与现网实测记录（V-C／G-A9／sfx_reload）

依据：`production/sprint-43/SPR43_实施单_编程侧_音频线开工.md`（§2-A／§2-B／§2-C／§7）、
`production/sprint-43/SPR43_验证口径.md` §V-C 表 :60—:65、
`production/sprint-42/SPR42_音频条款核验与AUDIO_GATE.md` §3／§9。
本枚只做**测量与入库脚本**：`resources/` 一个字节未动，`AUDIO_GATE` 条款文字未改（§6 禁令）。

---

## 1. 环境现读（⛔ 凭历史路径调工具）

| 事实 | 现读证据 |
|---|---|
| `which ffmpeg` / `ffprobe` / `sox` 全 **无**（实施单 ⓪-2 成立） | 12-04 夜现读 PATH |
| 但盘上**已有两份可用 ffmpeg** ⇒ 「本机没有任何 MP3 编码器」这条口径的前提**不成立** | ① `D:\Software\MCP\comfy-venv\Lib\site-packages\imageio_ffmpeg\binaries\ffmpeg-win-x86_64-v9.0.2.exe`（本枚实测用的就是它，`-decoders` 有 `mp3`、`-encoders` 有 `libmp3lame`）② `C:\Users\TangUser\AppData\Local\Microsoft\WinGet\Packages\Gyan.FreeCC_Universal_License_...\ffmpeg.exe`（155 MB，包名与常见 `Gyan.FFmpeg` 不同，**本枚未用它、也未验其来历**） |
| **本枚新装＝否**（无网络，未 pip／未 winget） | 全部走仓库内 stdlib＋numpy＋既有二进制 |
| Python 3.15.1 ＋ numpy 2.5.4 | 12-04 现读 |

⚠ 因此 `SPR43_验证口径.md:63` 的字面值 `PARTIAL_NO_ENCODER` 与 `ffmpeg=MISSING(已裁不装)`
**现读已不成立**。本枚⛔ 擅自改口径，两条挂主理人裁（见 §7）。

---

## 2. 尺子本体：`production/sprint-43/tools/spr43_loudness.py`

纯 numpy 实现 ITU-R BS.1770-4 思路：K 加权两级 → 方均值 → 门限法积分 `LUFS-I` ＋ 真峰 `dBTP`
＋ RMS ＋ 整型时长（实施单 §2-A-4 要求「三把旧尺收进同一支脚本」＝此件）。
`--selftest` 现跑 **rc=0**（7 组）。

### 2.1 本枚修掉的四个真 bug（每个都有独立对账，⛔ 只报"已支持响度"）

| # | 症状 | 根因 | 修法与对账 |
|---|---|---|---|
| B1 | 整条 K 曲线系统性偏低 0.0433 dB | 二级高通分子用了 RBJ 的 `(1+cos0)/2` 缩放 | 分子按标准取 `(1−z⁻¹)²＝[1,−2,1]`；48k 公开表高频增益 4/3.98011970＝1.004994 已回代自证 |
| B2 | 所有件 dBTP 虚高 **12.04 dB** | 零填充卷积后又 `h *= L`（`*L` 只属于「先滤波再抽取」的多相结构） | 去掉 `*L`；解析正弦对账：`fs/4` 偏 1/8 周期处采样峰 −9.010 → 真峰 −6.000（找回 +3.0103） |
| B3 | 低频正弦 dBTP 反而高 **+1.04 dB** | 卷积边界是隐式零 ⇒ 硬台阶 Gibbs 振铃，峰值落在上采样索引 2 | 端点复制补边＋裁切（先误判为「逐相位归一缺失」，加了归一后实测是空操作：支路和 1.0000–1.0001） |
| B4 | 24-bit 解码件被 `sampwidth=3` 拒读 | 尺子只吃 16-bit | 显式三字节符号扩展（⛔ 降级成 16-bit 测）；同件 16/24 两路读数差 **0.0000 LU** |

另：手写 `sin(x)/x` 出 NaN → 改 `np.sinc`；自测 [7] 原期望写错（`fs/4` 零相位时采样点正压波峰，
采样峰是 −6.000 而非 −9.010）。

### 2.2 近似清单（实施单 §2-A-3 点名要「每一处近似说明」）

- **A1 采样率**：按文件原生 fs 量，⛔ 重采样。一级搁架以**模拟原型**跨 fs 搬运后重数字化，
  但锚点曲线只在 44.1 kHz 实测过 ⇒ 48k 侧 `anchor_dev_at_fs_db＝0.0472 dB` 是「假定模拟传递」的值，
  本枚⛔ 在 48k 重测。项目内音频全为 44.1k，本批不受影响。
- **A2 滤波实现**：K 两级走冲激响应 FFT overlap-add（截断 tol＝1e-13，本批最长 5284 taps）
  代替递推；与递推参考差 **4.8e-12**（自测 [3]）。
- **A3 门限法**：400 ms 块／75% 重叠／绝对门 −70 LUFS／相对门 −10 LU／K 偏置 −0.691。
  **<400 ms 素材退化为「整段一块」**（`short_file=True`）——见 §4.2 的口径后果。
- **A4 声道权重**：只支持 mono/stereo（1.0/1.0），>2 声道**拒读**；⛔ 5.1 的 Y 权重。
- **A5 真峰**：4× 过采样、65 阶 Blackman 窗 sinc、逐相位归一、端点复制补边。
  ≥0.1·fs（44.1k 下约 4.5 kHz 以上）像频贴过渡带 ⇒ 可高估 **+0.2‥+1.3 dB**（偏保守：只会误报削波，不会漏报）。
- **A6 一级搁架来源**：对 ffmpeg `ebur128` 实测锚点曲线（30 Hz–18 kHz）拟合，
  残差 worst **0.0472 dB**／rms **0.0315 dB**；⛔ 记忆表——记忆 48k 表 vs 该锚点差 **0.3029 dB**
  （⚠ 该比较把 48k 域求值 vs 44.1k 实测混在一起，只当量级证据，⛔ 当记忆表的单独误差）。
- **A7 二级高通**：由 48k 公开表 a 系数**代数反解**（fc＝38.1355 Hz，Q＝0.500327），回代残差 `0.00e+00`。
- **A8 位深**：只吃 16/24-bit 整型 PCM，float WAV 拒读。
- **A9 自测里的「满幅 1 kHz 正弦 ≈ −3 LUFS」只在 mono 成立**：dual-mono 因 +3.0103 LU 声道功率叠加，
  读数≈采样峰。自测 [6] 实测 dual-mono **+3.814** ／ mono **+0.804** ／ Δ **+3.0103**。

---

## 3. V-C 对齐闸结果（`spr43_audio_gate.py` → **GREEN，rc=0**）

| 条 | 判据出处 | 实测 |
|---|---|---|
| C1 尺子自洽 | 口径「C1 自研 LUFS 自洽：同一文件跑两次读数一致」 | 同件两次读数全等＝**是**；与 ffmpeg `ebur128` 互证 max\|ΔI\|＝**0.024 LU**（阈 0.15）；真峰互证 max\|ΔTP\|＝**0.002 dB**（参考＝`loudnorm input_tp`，阈 0.5） |
| C2 对齐 | 口径「C2 对齐口径：新素材与 S26 在册 BGM 同法测」 | 三首 BGM 定档：本尺 −20.013／−19.976／−19.999，ffmpeg −20.000／−20.000／−20.000；组内 spread **0.037 LU**（本尺）／**0.000 LU**（ffmpeg），阈 1.0 |
| C3 门限写明 | 口径「C3 门限法写明：相对门 -10 LU ＋ 绝对门 -70 LUFS」 | 绝对门 −70.0 LUFS＋相对门 −10.0 LU／块 400 ms／重叠 75％／K 偏置 −0.691（闸内打印常量） |
| C4 被堵项如实挂账 | 口径「C4 被堵项如实挂账 ＝ 双尺制」 | 现读：mp3 解码**在册**、libmp3lame 编码**在册**、本枚新装＝否 ⇒ 两条字面基线被否证，挂裁定（§7-1） |
| C5 真峰上界 | 口径「C5 ⛔ 削波：任一交付件 true-peak ⩽ -1 dBTP」 | 13 件全部 ≤ −1 dBTP，越界 **0 件**。🔴 最高＝**`sfx_footstep.wav` −2.03 dBTP**（次 `sfx_reload −2.15`／`sfx_hit −2.28`／`sfx_shoot −2.61`；`sfx_enemy_die −2.92` 只排**第 5**）——本行上一版把最高件写成 `sfx_enemy_die −2.92` 是我取数时看错行，主理人现读纠正、我复核一致（判据正本同句已同步：`SPR42_音频条款核验与AUDIO_GATE.md` G-A3 行）。逐件数据自本枚起并入闸的**同一个 `rows`**：`_tools/spr43_audio/pcm/gate_result.json` **rows 3→13**，新增 `covers` 列标覆盖面（BGM＝`C1-C3+C5`／SFX＝`C5`）＋顶层 `c5` 汇总块 ⇒「任一交付件」这句话有 13 行数据撑着 |
| C6 玩家可控 | 本枚新增（`_tools/spr43_audio/c6_probe.gd`） | 主音量拖到 0 → 总线 **−60.000 dB**；0.5 → **−6.021 dB**（期望 −6.02）；收尾还原 −0.000＝入口 −0.000；三滑块在册。链路走 `game_state.gd:1246` 与 `menu.gd:1048-1050→1089-1092` |

⚠ 一条告警：`bgm_finale` 上 ffmpeg 自己的两算法差 **0.290 LU**（`ebur128 −20.000` vs `loudnorm −20.290`）
⇒ 参考侧本身不是单一真值，本闸以 `ebur128` 为准并把该差值记账。

🔴 **本枚自纠（V-F 句锚条我自己也在犯）**：本表「判据出处」列上一版写的是**裸行号** `口径 :60 … :64`，
行号随口径文件增删就漂。自本枚起改**句锚**——五处同指 `production/sprint-43/SPR43_验证口径.md`
（md5 `b5e500d7fbcc68aad058f3eefbfb70e5`／191 行现读，**本枚由 `9e4aa5590b2d0b92ff2504bcaae0a45d`／186 行刷新**——主理人同期加了 V-C9／V-C10（`:68`／`:69`）与 V-F 一条）V-C 表 C1—C5 行（`:60—:64` 现读未漂），引号内为该行列名原片段。

---

## 4. SFX 响度分布（实施单 §2-A-2）

`spr43_sfx_survey.py` 一次跑完 13 件，表落 `_tools/spr43_audio/survey/survey.md|json`。

### 4.1 十段 SFX：RMS 精确等值，LUFS 散布 4.97 LU —— **且参考尺复现同一散布**

| 件 | ms | RMS | LUFS-I(本尺) | ffmpeg | Δ | 件 | ms | RMS | LUFS-I | ffmpeg | Δ |
|---|---|---|---|---|---|---|---|---|---|---|---|
| boom | 1449 | −18.00 | −19.045 | −19.0 | −0.045 | player_die | 2300 | −18.00 | −15.523 | −15.5 | −0.023 |
| enemy_die | 459 | −18.00 | −14.123 | −14.1 | −0.023 | powerup | 600 | −18.00 | −17.176 | −17.2 | +0.024 |
| footstep | 250 | −18.00 | −14.777 | NA(短) | — | reload | 674 | −18.00 | −14.380 | −14.4 | +0.020 |
| hit | 250 | −18.00 | −15.835 | NA(短) | — | secret | 1200 | −18.00 | −17.256 | −17.3 | +0.044 |
| pickup | 300 | −18.00 | −15.533 | NA(短) | — | shoot | 125 | −18.00 | −14.072 | NA(短) | — |

分布：min −19.045 ／ 中位 −15.523 ／ max −14.072 ／ **spread 4.973 LU** ／ σ 1.534；
RMS spread **0.000 dB**（十件全 −18.001）；可比 6 件与 ffmpeg 互证 **max|Δ| 0.045 LU、rms 0.0316 LU**。

🔴 **实施单 §2-A-2 的前提被实测否证**：「RMS 全是精确 −18.00 ⇒ LUFS 应聚成一簇；散开就是实现有错」。
K 加权含约 +4 dB 高频搁架与 38 Hz 高通，**等 RMS 不同频谱的素材本就该差几 LU**。
判据「散开＝实现有错」不成立——已用独立参考尺（ffmpeg）在同一批件上复现同一散布（±0.045 LU）。
⇒ 挂主理人裁（§7-2）。

### 4.2 短件（<400 ms）是**口径问题**不是尺子问题

ffmpeg `ebur128` 对 125／250／250／300 ms 四件直接回 `I: −70.0 LUFS ／ Threshold: 0.0 LUFS`——
门控块无解时的哨兵值（⛔ 当失配）。本尺按「整段一块」出数。把短件补静音到 600 ms 再让 ffmpeg 测：

| 件 | 本尺(原样) | ffmpeg(补 600ms) | 实测差 | 预测稀释 10log10(dur/400) |
|---|---|---|---|---|
| shoot | −14.072 | −19.1 | −5.03 | −5.05 |
| footstep | −14.777 | −16.8 | −2.02 | −2.04 |
| hit | −15.835 | −17.9 | −2.07 | −2.04 |
| pickup | −15.533 | −16.8 | −1.27 | −1.25 |

差值与「400 ms 块被静音稀释」的解析预测吻合到 **≤0.04 LU** ⇒ 两套答案都是同一数学、不同约定。
🔴 后果：G-A3 若改用 LUFS 卡 SFX，**必须先定短件约定**，否则 125 ms 与 2300 ms 素材天然差 5 LU
（§7-3，条款文字本枚⛔ 改）。

---

## 5. G-A9 频带边缘标定（实施单 §2-B，`spr43_band_edge.py`）

尺子等价性：向量化 vs S42 标量 Goertzel（`_tools/spr42_measure/sfx_band_edge.py:61-69` 原式，
除函数名外逐字等值 `EQUAL=True`／9 行／两侧 254 字符——见 §9-V1）
max|Δ|＝**0.0000 dB** ⇒ 与 S42 那张表可比。频点 8–21.5 kHz，相对 8 kHz 归一。

| 组 | n | 18 kHz 中位 | 区间 | 语义 |
|---|---|---|---|---|
| A 无损自产基线（`spr26_bgm_synth.py` 直出 PCM） | 3 | **−9.62 dB** | −10.84 … −0.09 | 「我们自己直出应该长什么样」 |
| B 反向对照（A 过 160k/128k mp3 再解回 wav） | 4 | **−36.36 dB** | −47.21 … −27.41 | 同素材的有损形状 |
| C 已知有损（现网三首 BGM mp3 解码） | 3 | −22.95 dB | −25.43 … −21.03 | 阳性对照——**却落在 A／B 中间** |
| E 短时窗全带对照（125/250/600 ms × 3 种子白噪） | 9 | +4.28 dB | −4.73 … +9.70 | 堵「短样本高频本就低」这条替代解释 |
| D 现网 10 段 SFX | 10 | −41.98 dB | −57.98 … −12.74 | 被质疑对象 |

- **A↔B 同素材间距 26.74 dB** ⇒ 这条判据在「同一素材有损前后」上是有效的。
- **阈值建议**：≤ **−34.4 dB** 记「疑似有损截止」；≥ **−11.6 dB** 记「全带」；中间记 **不可判**（⛔ 硬切）。
- **D 命中疑似带 6/10**：boom −42.0／enemy_die −58.0／hit −56.5／player_die −42.5／powerup −46.8／secret −44.1；
  余 4 件（footstep −29.7／pickup −12.7／reload −21.6／shoot −13.1）落**不可判带**。
  ⚠ **三个「6」口径不同，⛔ 混用**（取数命令见 §9-V6）：本件 6/10 ＝ 18 kHz ≤ −34.4 dB；
  脚本自带严格 `lossy_flag`（边缘 ≤17 kHz **且** 18 kHz ≤ −45 dB）＝ **3/10**；
  S42 那句「6 条陡降」＝14—19 kHz 逐频点陡降，判据不同、只是件数巧合相同。
- **E 组否证了替代解释**：125 ms 全带素材的 18 kHz 读数≈0 dB，短时窗不会自动掉到 −40。
- 🔴 **但 C 组自证了跨素材比较的污染**：已知经有损的现网 BGM 读到 −22.95，落在「不可判」里。
  本判据测的是「18 kHz 相对 8 kHz 的能量比」，**素材自身频谱倾斜与编码器截止分不开**
  ⇒ ⛔ 据此把 D 组 6 件**定罪**为「经有损中转」（实施单 §2-B-4 原令仍成立）；
  可靠结论只有「同素材有损前后」那一条。G-A9 记 `CALIBRATED_WITHIN_MATERIAL_ONLY`（§7-4）。
- B 组产物只落 `_tools/spr43_audio/rt/`，⛔ 未入 `resources/`（G-A9 硬条）。

---

## 6. `sfx_reload` 的 L==R＝54.17%（实施单 §2-C）→ 结论＝**有意**

同尺（逐样本相同率）复测＋九段对照。下表全部由 `spr43_k_law.py` 现读整型原值算出（⛔ 用 float 反推整型），
落盘 `_tools/spr43_audio/k_law.json`；`k` 列给六位小数，四位小数十件全等＝0.9850：

| 件 | L==R % | \|L\|≤33 LSB 占比 | R=k·L 的 k（6dp） | relL2 残差 % |
|---|---|---|---|---|
| **reload** | **54.17** | **54.15** | 0.984999 | **0.0069** |
| player_die | 1.04 | 1.07 | 0.984999 | 0.0099 |
| powerup | 1.45 | 1.48 | 0.984999 | 0.0099 |
| boom | 2.20 | 2.20 | 0.984999 | 0.0099 |
| shoot | 2.56 | 2.70 | 0.985001 | 0.0100 |
| enemy_die | 2.65 | 2.71 | 0.984997 | 0.0099 |
| secret | 4.86 | 5.94 | 0.984999 | 0.0100 |
| pickup | 9.37 | 9.94 | 0.984999 | 0.0098 |
| footstep | 13.21 | 14.51 | 0.985001 | 0.0099 |
| hit | 13.54 | 11.80 | 0.984998 | 0.0100 |

三条支撑数字（全部由 `python production/sprint-43/tools/spr43_k_law.py` 一条命令复算，见 §8／§9-V7）：
1. **十件同一个右声道增益 k ＝ 0.9850**：六位小数只在 0.984997—0.985001（极差 **4.0e-06**，四位小数十件全等），
   相对 L2 残差 `‖0.985·L − R‖₂／‖R‖₂` ＝ **0.0069 %**（reload）／**0.0098—0.0100 %**（其余九件）；
   最佳滞后＝**0 样本**（十件 lag 去重＝{0}），窗口内 corr＝**1.000000**
   ⇒ 「半去相关处理失败」被否证：没有任何时延／相位结构，只有固定右声道增益。
2. reload 的高等值率是**电平分布伪影**：`round(0.985·L)==L` 只在 \|L\|≲33 LSB 成立，
   而 reload 有 **54.15 %** 的样本落在这个区间，与实测等值率 **54.17 %** 对得上（其余九件同样在 ±1.4 pp 内）。
3. 差异样本集中在 45.0–480.0 ms 是因为文件首尾更安静，⛔ 判「分段处理」。

未闭合项（如实写，本枚把范围收窄了一步）：等值样本里 \|L\| 上界实测 59—64 LSB，比纯舍入理论界 33 高一倍
⇒ 量化落点不是简单 `round(0.985L)`。候选整型律逐一试过，**无一条能到 0 不符**（十件均值不符率）：
`rint(0.985L)` 23.45 %／`trunc(0.985L)` 52.30 %／`round(985L/1000)` 23.45 %／`L−L//64` 66.87 %／`rint(L·63/64)` 58.65 %
⇒ R 经**浮点通路**落位（增益后 float→int16，含中间精度损失），非定点整型律；
但这**不影响上面三条结论**（k 恒定、lag 全 0、corr 1.0、电平伪影均成立）。

---

## 7. 挂主理人裁（本枚⛔ 自行裁、⛔ 改条款文字）

1. `SPR43_验证口径.md:63` 两条字面值（`PARTIAL_NO_ENCODER`／`ffmpeg=MISSING(已裁不装)`）现读不成立——
   是改口径为「已标定」，还是保留挂账？（裁定四说的是「⛔ 新装」，本枚确实没装，但尺子已不止一把。）
2. §2-A-2「LUFS 应聚成一簇；散开就是实现有错」这条判据经实测不成立（§4.1）——改判据还是改实现？
   本枚证据：等 RMS 十件散布 4.973 LU，ffmpeg 复现 ±0.045 LU。
3. G-A3 若要用 LUFS 卡 SFX，需先定**短件（<400 ms）约定**（§4.2，天然差可达 5 LU）。
4. G-A9 建议记 `CALIBRATED_WITHIN_MATERIAL_ONLY`，⛔ 对现网 SFX 定罪。
5. §2-B-3 的「本批做不了」前提已否证，本枚**顺手做了**有损侧反向对照（只落 `_tools/`）——
   若认为越界，此栏可整段作废，无损侧结论不受影响。

## 8. 工具与跑法（本批入库，⛔ 只留 gitignored `_tools/`）

```
python production/sprint-43/tools/spr43_loudness.py --selftest        # 尺子自测，rc=0
python production/sprint-43/tools/spr43_audio_gate.py                 # V-C 对齐闸 C1–C6，GREEN rc=0
python production/sprint-43/tools/spr43_band_edge.py                  # G-A9 频带边缘标定（五组对照）
python production/sprint-43/tools/spr43_sfx_survey.py                 # 13 件台账表 → survey.md/json
python production/sprint-43/tools/spr43_k_law.py                      # §2-C 三条支撑数字（整型原值复算）→ k_law.json
python production/sprint-43/tools/spr43_verbatim_check.py             # §5「逐字」拷贝等值闸（红路已验，rc=1 可复现）
python production/sprint-43/tools/spr43_maskcmp.py <logA> <logB>      # V-E ⑤ 数值掩码比对（D 件收口用）
python production/sprint-43/tools/spr43_driftstat.py <logA> <logB>    # 掩码后数值漂移量，按 label= 分组（§10）
bash _tools/spr43_bell/step/sweep.sh 320 400 480 560                  # 同种子裸跑分帧扫描（§10.2）
bash _tools/spr43_bell/step/fixedpair.sh <tag> 3200 [godot flags]     # 长车对跑，命令回显进日志首行（§10.4）
"D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" \
  --headless --path . -s res://_tools/spr43_audio/c6_probe.gd         # C6 玩家可控链路
"D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" \
  --headless --path . -s res://_tools/spr43_bell/t_dtstat.gd          # 真实 dt 分布（§10.3，⛔ 并发时跑）
```
🔴 **本枚自纠 C**：本表原写 `godot --headless …`（裸命令），现读 `which godot` →
`which: no godot in (…)`／**rc=1**（直接调用该命令 rc=127）⇒ 照抄跑不起来，已改成
`[ -f ]` 现测通过的**全路径**（180,860,936 B／mtime Aug 19 14:01）。
产物目录：`_tools/spr43_audio/{pcm,rt,synth,survey}/`——全部⛔ 在 `resources/` 之外。

---

## 9. 取数命令（每个数配一条现读命令；行指针配 grep 命中原文）

依据：`SPR43_验证口径.md:130`「🔴 **计数型判据必须连取数命令一起交付，⛔ 只交一个数**」、
`:131`「🔴 **派单里给行号，必须与该次 grep 的命中原文同行粘贴**」、`:132`「🔴 **哈希／行数必须与全路径成对引用**」
（三条均为 2026-12-04 主理人新硬规，命中原文见 §9-V8）。以下命令本枚**已逐条实跑**，输出为真机读数。

### V0 环境（§1）

| 数 | 命令 | 现读输出 |
|---|---|---|
| PATH 无 ffmpeg/ffprobe/sox | `which ffmpeg ffprobe sox` | 三行 `which: no ffmpeg in (...)`／`no ffprobe`／`no sox`，退出码 **3** |
| 在盘 ffmpeg 本体 | `ls -l "D:/Software/MCP/comfy-venv/Lib/site-packages/imageio_ffmpeg/binaries/ffmpeg-win-x86_64-v9.0.2.exe"` | 存在（`[ -f … ] && echo EXIST` → `EXIST`，155 MB 级） |
| mp3 解码器在册 | `$FF -hide_banner -decoders \| grep -c mp3` | **6**（`mp3float / mp3 / mp3adufloat / mp3adu / mp3on4float / mp3on4`） |
| libmp3lame 编码器在册 | `$FF -hide_banner -encoders \| grep -c libmp3lame` | **1** |
| 本枚新装＝否 | `pip list \| grep -ci "ffmpeg\|sox\|pydub\|soundfile"` ＋ `python -c "import importlib.util as u;print([m for m in ('ffmpeg','sox','pydub','soundfile','scipy') if u.find_spec(m)])"` | **0** ＋ `[]`（无网络，未 pip／未 winget） |
| Python／numpy | `python -c "import sys,numpy;print(sys.version.split()[0],numpy.__version__)"` | `3.15.1 2.5.4` |

### V1 「逐字」引用的程序化等值自检（§5 尺子等价性）

`python production/sprint-43/tools/spr43_verbatim_check.py`
```
SRC D:\Create\Game\test-1\_tools\spr42_measure\sfx_band_edge.py:61-69  rows=9  chars=254
MINE D:\Create\Game\test-1\production\sprint-43\tools\spr43_band_edge.py def@60  rows=9  chars=254
EQUAL= True  len 254 254  rows 9 9
OK 除函数名外逐字等值成立
```
**红路已验**（闸本身要能失败）：把拷贝里的行尾注释 `# 归一化功率` 删掉做成 `_tools/spr43_audio/bak/redcase_band_edge.py`
再跑 → `EQUAL= False  len 254 237` ＋ `FIRST-DIFF row 9` 精确指到那一行，**rc=1**。

🔴 **本枚自供**：这段此前写作「逐字照搬 `:60-69`」，实为两处不实——① 真实行段是 **`:61-69`**；
② 当时我的拷贝**漏了原式的行尾注释 `# 归一化功率`**，逐字并不成立。现已补齐并落成上面这支闸；
`spr43_band_edge.py:61` 的 docstring 同步改为「除函数名外逐字等值 …:61-69」。

### V2—V3 尺子与对齐闸

| 数 | 命令 | 现读输出（关键行原文） |
|---|---|---|
| 自测 rc | `python production/sprint-43/tools/spr43_loudness.py --selftest; echo rc=$?` | `selftest_rc=0`；末行 `判据：dBTP ≥ 采样峰（严格成立…）` |
| C1/C2/C5 | `python production/sprint-43/tools/spr43_audio_gate.py`（日志 `_tools/spr43_audio/gate_run.txt`） | `29:C1 尺子互证：max\|ΔI\| = 0.024 LU（阈 0.15）｜ 件数 3 ｜ 同件两次读数全等 是`／`30:真峰互证：max\|ΔTP\| = 0.002 dB`／`27:C2 对齐：ffmpeg 组 spread=0.000 LU ｜ 尺子组 spread=0.037 LU（阈 1.0）`／`31:C5 真峰上界 -1.0 dBTP：越界 0 件（硬条）`／`35:判定 GREEN ｜ RED 0 条` |
| **C5 最高件（降序 top5）** | `python -c "import json;r=json.load(open('_tools/spr43_audio/survey/survey.json',encoding='utf-8'))['rows'];[print('%-22s %+7.3f %5dms short=%-5s'%(q['name'],q['tp_dbtp'],q['dur_ms'],q['short_file'])) for q in sorted(r,key=lambda q:-q['tp_dbtp'])[:5]]"` | 原样前 5 行＝`sfx_footstep.wav -2.028 250ms short=True`／`sfx_reload.wav -2.155 674ms short=False`／`sfx_hit.wav -2.278 250ms short=True`／`sfx_shoot.wav -2.608 125ms short=True`／`sfx_enemy_die.wav -2.920 459ms short=False`；越界件清单命令 `…print('n=',len(r),'over(-1.0)=',[q['name'] for q in r if q['tp_dbtp']>-1.0])` 现读＝`n= 13 over(-1.0)= []` |
| **C5 并入闸产物** | `python production/sprint-43/tools/spr43_sfx_survey.py`（尾两行）＋ `python -c "import json;d=json.load(open('_tools/spr43_audio/pcm/gate_result.json',encoding='utf-8'));print(len(d['rows']),d['verdict'],d['c5']['n_over'])"` | `C5(10 SFX) 真峰 ≤ -1.0 dBTP ｜ 越界 0 件 ｜ 最高 sfx_footstep.wav **-2.03 dBTP** ｜ 次 sfx_reload.wav -2.15／sfx_hit.wav -2.28`／`C5-MERGE ... rows 3→13`；复核行现读＝`13 GREEN 0`。⚠ 合并**只加键**（`covers`／`tp_survey`／`dur_ms`／`short_file`＋顶层 `c5`），闸自身判定字段现读未动：`verdict=GREEN`／`reds=[]`／`worst_ruler_dev_lu=0.024`／`worst_tp_dev_db=0.002`／三行 BGM 的 `mine_i`…`nch` 逐字段与合并前一致；⛔ 幂等性靠人记——重跑本件 rows 恒 **13**（第二次实测 `rows_before=13 rows_after=13`）。⚠ 若单独重跑 `spr43_audio_gate.py`，它会以 3 行覆盖本产物 ⇒ **顺序固定：闸在前、台账机在后** |

### V4 SFX 分布（§4.1）

```
python -c "import json;r=json.load(open('_tools/spr43_audio/survey/survey.json',encoding='utf-8'))['rows'];x=[q for q in r if q['name'].startswith('sfx_')];v=sorted(q['lufs_i'] for q in x);print('sfx_n',len(x),'min',round(v[0],3),'max',round(v[-1],3),'spread',round(v[-1]-v[0],3));print('rms_all',[q['rms_dbfs'] for q in x])"
```
现读：`sfx_n 10 min -19.045 max -14.072 spread 4.973`，`rms_all` ＝ 十个 **−18.001** 全等。
件数与失败数另配：`python -c "import json;s=json.load(open('_tools/spr43_audio/survey/survey.json',encoding='utf-8'));print(len(s['rows']),len(s['fails']))"` → `13 0`。

### V5 短件（<400 ms）哨兵值与稀释（§4.2）

`$FF -i resources/audio/sfx_shoot.wav -af ebur128 -f null - 2>&1 | grep -E "I:|Threshold:"`
→ 125／250／250／300 ms 四件均回 `I: -70.0 LUFS` ＋ `Threshold: 0.0 LUFS`（哨兵，⛔ 当失配）。
补静音到 600 ms 的对照表见 `_tools/spr43_audio/pad/`，实测差 vs `10log10(dur/400)` 预测 ≤0.04 LU。

### V6 G-A9 组读数与两个「件数」口径（§5）

| 数 | 命令 | 现读输出 |
|---|---|---|
| 五组中位／区间／间距 | `python production/sprint-43/tools/spr43_band_edge.py`（日志 `band_edge_run.txt`） | `A 全带基线 … 18k med -9.62 (n=3)`／`B 有损中转 … -36.36 (n=4)`／`C 已知有损 … -22.95 (n=3)`／`E 短时全带 … +4.28 (n=9)`／`D 现网 SFX … -41.98 (n=10)`／`间距 26.74 dB`／`尺子等价性 … max|Δ| = 0.0000 dB OK` |
| **6/10**（18 kHz ≤ −34.4 dB） | `python -c "import json,os;d=json.load(open('_tools/spr43_audio/band_edge.json',encoding='utf-8'));i=d['freqs_khz'].index(18.0);h=d['groups']['sfx_head'];v=[r['curve_db'][i] for r in h];print(sum(1 for x in v if x<=-34.4),'/',len(v),sum(1 for x in v if -34.4<x<-11.6))"` | **`6 / 10 4`**（6 件疑有损带、4 件不可判带） |
| **3/10**（脚本严格 `lossy_flag`） | `python -c "import json;d=json.load(open('_tools/spr43_audio/band_edge.json',encoding='utf-8'));print(d['sfx_lossy_flag_count'])"` | **`3`** |
🔴 两个数是**不同判据**（≤−34.4 dB vs 边缘≤17k 且 18k≤−45 dB），S42 的「6 条陡降」又是第三种（14—19 kHz 逐点陡降）——⛔ 混用，§5 已分列。

### V7 §2-C 三条支撑数字（§6）

`python production/sprint-43/tools/spr43_k_law.py` → `_tools/spr43_audio/k_law.json`，现读关键行：
```
sfx 件数（现读 ls）：10
sfx_reload            54.17    54.15   0.984999    0.0069        0      54.17 1.000000        63
k 去重（round 6）：[0.984997, 0.984998, 0.984999, 0.985001] ｜ 极差 4.0e-06
lag 去重：[0] ｜ corr 最小：1.0
整型律不符率（十件均值…）：rint(0.985L) 23.45 % / trunc 52.30 % / round(985L/1000) 23.45 % / L-L//64 66.87 % / rint(L*63/64) 58.65 %
```

### V8 行指针（grep 命中原文，2026-12-04 现读）

| 指针 | 命令 | 命中原文 |
|---|---|---|
| `scripts/game_state.gd:1246` | `grep -n "set_bus_volume_db" scripts/game_state.gd` | `1246:	AudioServer.set_bus_volume_db(0, _coef_db("master"))` |
| `scripts/game_state.gd:22` | `grep -n "const FIXED_DT" scripts/game_state.gd` | `22:const FIXED_DT := 1.0 / 60.0` |
| `scripts/menu.gd:1048` | `grep -n "value_changed.connect" scripts/menu.gd` | `1048:	s.value_changed.connect(func(v: float) -> void:` |
| `scripts/menu.gd:1089` | `grep -n "func _set_setting" scripts/menu.gd` | `1089:func _set_setting(key: String, v) -> void:` |
| `SPR43_验证口径.md:63` | `grep -n "PARTIAL_NO_ENCODER" production/sprint-43/SPR43_验证口径.md` | `63:\| **C4** \| **被堵项如实挂账**：MP3 编码侧（BGM 重编、G-A9 有损对照…` |
| `SPR43_验证口径.md:130/131/132` | `grep -n "计数型判据必须连取数命令" …` | `130:- 🔴 **计数型判据必须连取数命令一起交付，⛔ 只交一个数**…`（131／132 同段相邻两行，本轮新硬规） |
| `_tools/spr42_measure/sfx_band_edge.py:61-69` | `grep -n "def goertzel\|归一化功率" _tools/spr42_measure/sfx_band_edge.py` | `61:def goertzel(x, f, sr):` ／ `69:    return p / float(len(x) * len(x))          # 归一化功率` |
| `production/sprint-26/tools/spr26_bgm_synth.py:234/240` | `grep -n "for name in\|spr26_{name}" production/sprint-26/tools/spr26_bgm_synth.py` | `234:    for name in ("overworld", "outlaw", "final"):` ／ `240:        path = f"{out_dir}/spr26_{name}.wav"` |

🔴 **本枚自供**：`spr26_bgm_synth.py` 的循环行此前写 **`:233`**（那是 `out_dir = sys.argv[1]…`），真值 **`:234`**；
`production/sprint-43/tools/spr43_band_edge.py:51` 注释已就地改对（该件⛔ 已跑通，改的是注释行）。

### V9 哈希／行数与全路径成对

```
md5sum <全路径> | cut -c1-12 ; grep -c "" <全路径>
```

| 全路径 | md5（前 12） | 行数 |
|---|---|---|
| `production/sprint-43/tools/spr43_loudness.py` | `4f5e2821e8b9` | 584 |
| `production/sprint-43/tools/spr43_audio_gate.py` | `61496147922d` | 298 |
| `production/sprint-43/tools/spr43_band_edge.py`（本轮改注释后重算） | `0f2278087a07` | 312 |
| `production/sprint-43/tools/spr43_sfx_survey.py` | `a2409c1409a7` | 157 |
| `production/sprint-43/tools/spr43_k_law.py`（本轮新增） | `6016735861ce` | 94 |
| `production/sprint-43/tools/spr43_verbatim_check.py`（本轮新增） | `edf7d9161876` | 52 |
| `production/sprint-43/tools/spr43_maskcmp.py`（本轮新增，§10 比对器） | `b871b4c67679` | 81 |
| `production/sprint-43/tools/spr43_driftstat.py`（本轮新增，§10 漂移量） | `14fb90514e5e` | 89 |
| `_tools/spr43_bell/step/sweep.sh`（分帧扫描 harness） | `dc8e4215fd3e` | — |
| `_tools/spr43_bell/step/fixedpair.sh`（长车对 harness，命令回显进日志首行） | `fd684c6ced2b` | — |
| `_tools/spr43_bell/step/dtstat_900.txt`（§10.3 dt 分布原始输出） | `debd1cfc09d8` | 12 |
| `production/sprint-43/tools/spr43_perframe_cmp.py`（§11.1 逐帧表比对器） | `6d3c3cb8f342` | 87 |
| `production/sprint-43/tools/spr43_l2state.py`（§11.4 L2/L3 分层比对器） | `c05034038977` | 104 |
| `_tools/spr43_bell/t_perframe.gd`（§11 逐帧探测器，⛔ 生产件） | `a6118afc0cee` | 56 |
| `_tools/spr43_bell/step/l2pair.sh`（§11.4 存档车台：墙钟＋tick，命令回显进日志首行） | `ac71aba3113e` | 36 |
| `_tools/spr43_bell/step/pffix_1.log` / `pffix_2.log`（§11.2 探测车 3300 帧对） | `fb87d005ae19` / `f98b65e394d2` | 3469 / 3467 |
| `_tools/spr43_bell/step/pfesig_1.log` / `pfesig_2.log`（§11.3 名册签名 900 帧对） | `f135a0346d02` / `a26c76b40e97` | 973 / 969 |
| `_tools/spr43_bell/step/l2fix60_1.log` / `l2fix60_2.log`（§11.4 合规存档车对） | `6f0d5bffac1d` / `0d042b52734e` | 168 / 167 |
| `_tools/spr42_measure/sfx_band_edge.py`（上游唯一副本，`find . -name sfx_band_edge.py` 全树仅此一件） | `aed6c1cc7286` | 106 |
| `_tools/spr43_audio/survey/survey.json` | `f4fc825b943e9c57958ab043cc34d50a` | — |
| `_tools/spr43_audio/band_edge.json` | `9cb57784431dea6db576c483ae270ee3` | — |
| `_tools/spr43_audio/k_law.json` | `7259474dc762` | 122 |

⚠ 改注释会让 `spr43_band_edge.py` 的哈希变，上表是**本轮收官态**的哈希；若后续再动该件，须重取配对的行号。

### V10 主车读数（§7 报告里的门禁数）

| 数 | 命令 | 现读输出 |
|---|---|---|
| `problems=0` | `grep -a -n "problems=" _tools/spr43_audio/smoke_main.txt` | `13:[SMOKE] validate problems=0` |
| `[ERR]`＝0 | `cat _tools/spr43_audio/smoke_main.txt \| grep -a -c "\[ERR\]"` | **0** |
| `SCRIPT ERROR`＝0 | `cat … \| grep -a -c "SCRIPT ERROR"` | **0** |
| `ok=false`＝0 | `cat … \| grep -a -c "ok=false"` | **0** |
| 指纹 `checked=7 declared=7` | `grep -a -o "checked=[0-9]* declared=[0-9]*" _tools/spr43_audio/smoke_main.txt` | `checked=7 declared=7` |
| 退场期 ERROR/WARNING 去重 | `grep -a -E "^(ERROR\|WARNING)" _tools/spr43_audio/smoke_main.txt \| sort -u \| wc -l` | **2**（`ERROR: 3 resources still in use at exit`／`WARNING: 12 ObjectDB instances were leaked at exit`）——两行均在退场期白名单内，⛔ 计入 `[ERR]` |
| E1 指纹逐字 | `python _tools/spr38_fp_vs_5_4.py` | `VERDICT=ALL_MATCH`（逐 seed：`MATCH  逐字全等（88 字节 + 83 字节）`／`（91 字节 + 87 字节）`） |

🔴 **本枚自供（不可复核项）**：我在 §7 口头报告里说过「distinct=**3**」，现读该日志只能复现 **2**。
第 3 类的出处无法在盘上定位 ⇒ 按「任何『你说过的 X』都要有磁盘路径＋行号，否则标不可复核」，
**`distinct=3` 作废，以本表 `2` 为准**。

---

## 10. D 件收口（裁定件 §7-2 点名的三件事：①掩码后是否全等 ②分界在哪 ③真实 dt 分布）

比对器：`production/sprint-43/tools/spr43_maskcmp.py`（V-E ⑤ 口径）＋ 本轮新增
`production/sprint-43/tools/spr43_driftstat.py`（掩码后**数值漂了多少**，按 `label=` 分组，
防"计数器变了"被坐标噪声埋掉）。两者跑法见 §8，哈希见 §9-V9。

### 10.1 ① 那「86 行」掩码后**形状全等、数值不等**——而且差了一次击杀

| 层 | 数 | 命令（日志在 `_tools/spr43_bell/step/`） |
|---|---|---|
| 原始不等行 | **86** ＝ 43 改 × 两侧 | `diff fixf1.log fixf2.log \| grep -c '^<'` → `43`；`grep -c '^>'` → `43` |
| V-E ⑤ 掩码后按序不等行 | **0** | `python production/sprint-43/tools/spr43_maskcmp.py _tools/spr43_bell/step/fixf1.log _tools/spr43_bell/step/fixf2.log` → `② 掩码后按序不等行 = 0` |
| 掩码签名集单边类 | **A=0 B=0**（各 45 类） | 同上 → `⑤ 掩码签名集：A=45 类 B=45 类 ｜ 单边 A=0 B=0` |
| **数值漂移到什么量级** | 609 对里 **96 对不等（15.8 %）**，max **154.0**，mean 5.32 | `python production/sprint-43/tools/spr43_driftstat.py _tools/spr43_bell/step/fixf1.log _tools/spr43_bell/step/fixf2.log` |
| 按字段分组 | `other`（坐标）changed=**73** max=**154.0**；`hp` changed=**21** max=**4.0**；**`kills` changed=1 max=1.0**；**`enemies` changed=1 max=1.0** | 同上 `--- per-label ---` 段 |
| 那次击杀差在哪一行 | `162:[SMOKE] t=52.8 floor=1 room=(0,2) elite state=combat doors=1 kills=19 enemies=1`（A）<br>`162:[SMOKE] t=52.8 … kills=18 enemies=2`（B） | `grep -n "kills" _tools/spr43_bell/step/fixf1.log`／同 `fixf2.log` |

🔴 **本枚自纠 A（方向反了）**：我之前口播"固定 dt 长车差 86 行"，暗示"固定步长也压不住"。
就**这一对**日志（`fixf1/fixf2`）而言，事实是反的——掩码后**形状全等**（②＝0、单边＝0），
差的**全在数值里**；反而是**不加** `--fixed-fps` 那对（`unf1/unf2`）有 53 行掩码后仍不等。

🔴 **本枚自纠 B（更要紧）：这一对⛔ 成立，且已在同口径下被否证——见 §10.4。**
`fixf1/fixf2` 的**命令行没写进日志**（当时用的裸命令，事后无法逐字复原），
按「任何『你说过的 X』都要有磁盘路径＋行号，否则标不可复核」，本表 ① 的**"固定步长形状全等"结论作废**，
以 §10.4 那三对**首行带回显命令**的新日志为准。上表保留只为对账"86 行"这个数的出处。

⚠ **V-E ⑤ 口径的实测盲区（要主理人裁，⛔ 我改口径）**：`kills`／`enemies` 是**状态计数**，
被 `s/-?\d+(\.\d+)?/#/g` 和坐标一起抹成 `kills=#`。本枚实测它**真的抹掉了一次击杀差异**。
⇒ 若 V-E ⑤ 要继续用于固定步长判定，建议把计数器类字段排除出掩码（列白名单字段名），
否则"MASK-EQUAL"只能证明**日志形状**一致，⛔ 证明仿真一致。

### 10.2 ② 短车全等／长车差异的**分界**：没有帧数阈值，是概率性的

同种子、同 cfg 前导（`rm -f "$CFG"/_smoke_*.cfg*`，同 `_tools/spr38_gates.sh:22` 口径）、
**不加** `--fixed-fps`，逐档两车对跑；命令 `bash _tools/spr43_bell/step/sweep.sh 320 400 480 560`
（日志落 `_tools/spr43_bell/step/sweep/plain_<n>_<i>.log`）：

| 帧数 | 首车行数 | 字节 | ② 掩码后按序不等行 | 单边签名类 | driftstat 数值差 | `kills` 变没变 |
|---|---|---|---|---|---|---|
| 300（旧样） | — | **相同** | 0 | 0 | 0 | 否 |
| 320 | 53／53 | **相同** | 0 | 0 | 0 | 否 |
| 400 | 50／50 | **相同** | 0 | 0 | 0 | 否 |
| **480** | 56／52 | 差 6 行 | **4** | **A=4 B=0** | 198 对里 4 对，max **92.0**（全 `other`＝坐标） | 否 |
| **560** | 57／57 | 差 8 行 | 0 | 0 | 205 对里 7 对，max **66.0**，其中 **`kills` max 1.0** | **是** |
| 600 | 55／59 | 差 8 行 | **4** | **A=0 B=4** | 214 对里 4 对，max **29.0**（全 `other`），其中 **`kills` max 1.0** | **是** |
| 1200 | 71／74 | 差 17 行 | **6** | **A=2 B=4** | 232 对里 4 对，max **31.0**（全坐标），`kills` 未变 | 否 |
| 2400 | 96／96 | 差 78 行 | **46** | **A=6 B=7** | 144 对里 3 对，max **20.0**，其中 **`kills` max 10.0** | **是** |

⚠ 两个计数器口径⛔ 混用：maskcmp 的「② 按序不等行」按它自己的对齐数，
driftstat 的「aligned-lines-with-different-masked-text」只统计**行数相等且掩码文本相等**的对，
所以 1200 档是 6 vs 5、2400 档数值对只有 **144** 对（结构性差异大到没几行能对齐）——
**结构崩得越狠，driftstat 能配对的数值 token 越少**，这栏⛔ 能跨档比大小，只能读"有没有差"。
粗扫三档命令：`bash _tools/spr43_bell/step/sweep.sh 600 1200 2400`（同一 `plain_<n>_<i>.log` 命名）。

⇒ **分界⛔ 是"多少帧"**：480 分、560 又不分（形状）、600 又分。真实规律是
**两车各自跑到的物理 tick 数不同**，差多少 tick 会不会显形，取决于有没有越过某条判定边界
（击杀／换房／退场时机）。所以"300 帧全等"**⛔ 能当确定性证据**，它只说明这 300 帧内 tick 数恰好相同。

480 那 4 个单边类的真身（`diff sweep/plain_480_1.log sweep/plain_480_2.log`）：
**退场期 `WARNING: 11 ObjectDB instances were leaked`／`ERROR: 4 resources still in use`**
随退出落点不同而有无——按standing口径「退场期 ERROR/WARNING 行 ⛔ 计入 `[ERR]`」，
这 4 类是**退场噪声**，⛔ 是玩法分歧；而**玩法分歧看数值**（`kills` 未变）。
560 则相反：行数相同、掩码形状相同，**但 `kills` 差 1** —— 光看形状会漏，光看行数也会漏。

**机制（现读，⛔ 我据此裁要不要改生产）**：
- 移动／战斗全在 `_physics_process`：`grep -rln "^func _physics_process" scripts/` →
  `ally.gd answer_director.gd boss.gd bullet.gd faceless.gd pickup.gd player.gd slug.gd turret.gd`（9 件）；
- 仍吃 raw delta 的 `_process`：`grep -rln "^func _process" scripts/` → 7 件
  （`dev_overlay.gd game_main.gd game_state.gd hud.gd merchant.gd prop.gd toxic_cloud.gd`），
  其中 gameplay 侧 `scripts/prop.gd:49` `_hit_cd = maxf(0.0, _hit_cd - delta)`、
  `scripts/merchant.gd:31` `_t += delta`；
- **仓内已有固定步双轨**：`scripts/toxic_cloud.gd:49`
  `var step := Game.FIXED_DT if (side == "friendly" or fixed_step) else delta`，
  `scripts/game_state.gd:22` `const FIXED_DT := 1.0 / 60.0`；
  该处注释自陈「grandfather 敌云维持 raw delta（Sprint 10 裁定，行为冻结）」
  ⇒ **D 件⛔ 从零起步**，但也不是"改一行就全固定"：`_process` 侧仍有一批 raw delta 消费者。

### 10.3 ③ 真实 dt 分布（**单独成行**，CPU 空载现跑＝固定步长可行性的正面证据）

```
env SMOKE=… 无关；G="D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe"   # 180,860,936 B，mtime Aug 19 14:01，[ -f ] 现测通过
"$G" --headless --path . -s res://_tools/spr43_bell/t_dtstat.gd > _tools/spr43_bell/step/dtstat_900.txt 2>&1   # rc=0，900 帧
```

逐字输出（`_tools/spr43_bell/step/dtstat_900.txt`）：

```
[DTSTAT] n=900 min=0.0220 ms mean=7.8515 ms max=142.4977 ms  (1/60=16.6667 ms)
[DTSTAT] pct: p50=6.900 p90=15.828 p95=16.016 p99=17.325 ms
[DTSTAT] mean_ratio_vs_1_60 = 0.471   max_ratio = 8.550   over_2x_1_60 = 1/900 (0.11 %)
```

**读数（这就是"固定步长可行性"的正面证据，⛔ 呒在日志差异里）**：
1. headless **根本不受 60 fps 约束**：mean dt **7.85 ms ＝ 0.471×1/60**（≈127 fps），
   ⇒ 跑 900 帧只花约 **7.06 s 墙钟**，而仿真（`_physics_process` 按墙钟 60 Hz）只推进约 **423 tick**。
   **`--quit-after N` 的 N⛔ 等于仿真时长** —— 这正是 ② 里"分界不是帧数"的根因。
2. 分布是**主体紧、单点长尾**：p50 6.90／p90 15.83／p95 16.02／p99 17.33 ms，
   但 **max 142.50 ms ＝ 8.55×1/60**（**1/900＝0.11 %** 越过 2×）。min **0.022 ms＝0.0013×**。
3. ⇒ 若把推进改成固定步（tick 与帧绑定），消除的是第 1 条那个 **0.471× 的墙钟耦合**；
   代价面＝② 里那批 `_process` raw-delta 消费者要逐个表态（含 `toxic_cloud.gd` 的 Sprint 10 冻结条款）。
   ⚠ 本枚**只报数**：⛔ 我裁要不要动生产代码，⛔ 我碰 `scripts/*.gd`。
4. ⚠ 与主理人 19:3x 现读的 `min 0.016／mean 7.21／max 142.09` **不同**（本轮 0.022／7.85／142.50）——
   那是**并发吃 CPU 时**量的，本轮是空载独跑。两组的 **max 同量级（≈142 ms）**，
   mean 差 **＋8.9 %** ⇒ dt 分布本身⛔ 是可复核常数，跨车引用须带"空载/并发"标注。

### 10.4 ① 的**带命令复跑**（正本：`_tools/spr43_bell/step/fixedpair.sh`，日志首行回显命令）

跑法（每车前先 `rm -f "$CFG"/_smoke_*.cfg*`，同 `_tools/spr38_gates.sh:22` 口径；env 与 `:23` 同形）：

```
bash _tools/spr43_bell/step/fixedpair.sh fixf60    3200 --fixed-fps 60
bash _tools/spr43_bell/step/fixedpair.sh fixf60ns  3200 --fixed-fps 60 --delta-smoothing disable
bash _tools/spr43_bell/step/fixedpair.sh plain3200 3200
```

日志首行逐字（`head -1 _tools/spr43_bell/step/fixf60_1.log`）：

```
# cmd: env SMOKE=1 SMOKE_SEED=12345 "D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe" --headless --path . --quit-after 3200 --fixed-fps 60
```

| 档（帧数均 3200） | 行数 A／B | 原始不等行 | ② 掩码后按序不等行 | 单边签名类 | driftstat max | **语义级差异** | 判定 |
|---|---|---|---|---|---|---|---|
| `--fixed-fps 60` | 162／167 | 72 | **80** | A=0 **B=5** | **431.0** | 多一条 `[SMOKE-E] zombie hp=# pos`（B）＋4 条退场行；**`kills` ±1、`enemies` ±1、`hp` max 51.0、`skill` 11 处 max 20.0** | **MASK-DIVERGE** |
| `--fixed-fps 60 --delta-smoothing disable` | 166／167 | 62 | **9** | A=3 B=2 | 302.0 | **升级选择不同**：A `upgrade picked: chain`(第 64 行)＋`multi`(81)，B `upgrade picked: atk` → 选择级分歧 | **MASK-DIVERGE** |
| 不加 `--fixed-fps` | 122／126 | 74 | **33** | A=6 B=8 | 93.0 | **物种不同**：A `spawned goblin [swift]`/`skeleton [armored]`/`zombie [shielded]`＋`upgrade picked: speed`；B `spawned goblin [death]`/`goblin [mender]`/`rusher [volatile]`＋`chain` | **MASK-DIVERGE** |

⇒ **① 的正经答案（要主理人裁的口径）**：
1. **旧那一对的"掩码后全等"没复现**：同 env、同 `--fixed-fps 60`、同 3200 帧、同清 cfg 前导，
   新对是 `MASK-DIVERGE`（②＝80、单边 5）。⇒ **「固定步长下两车形状全等」⛔ 立**。
2. **`--fixed-fps 60` 压不住，`--delta-smoothing disable` 只是把差异从 80 降到 9**，
   降完仍差在**升级选择**上（chain+multi vs atk）——那是玩法后果，⛔ 是浮点表示差。
   ⚠ 两档各只 1 对（n=2 车），"9 vs 80"⛔ 能当"关掉平滑就更确定"的结论，只能当**方向提示**；
   要定这条得每档跑 ≥3 对，本枚没跑（⛔ 我加时），要跑请点单。
3. ⇒ D 件（固定步长可行性）的实测立场：`--fixed-fps` 让**墙钟退出耦合**消失（三档 `last_t` 都是 52.8～53.1 s，
   而不加档的 `unf1/unf2` 曾到 t=53.1／51.2 且行数 121／120 不等），
   但**⛔ 让抽取次数对齐**——与既有口径「种子钉住抽取序列，⛔ 钉住抽取次数」同源。
   真正的残余在②里点到的那批 `_process(delta)` raw-delta 消费者，**改不改由主理人裁，本枚⛔ 动 `scripts/*.gd`**。

⚠ **行数口径差 1（主理人复跑会撞上）**：`spr43_maskcmp.py` 报 `lines=163`，`grep -c ''` 报 **162**。
根因＝比较器用 `read().split("\n")`（文件以 `\n` 结尾 ⇒ 末元素是空串）。现读证据：
`python -c "d=open('fixf60_1.log',encoding='utf-8',errors='replace').read(); print(len(d.split(chr(10))), d.endswith(chr(10)), len(d.splitlines()))"` → `163 True 162`。
⇒ 对账时**一律以 `grep -c ''` 为准**，比较器那栏＋1。

### 10.5 D 件本枚立场（⛔ 我裁生产）

- 报数到此为止：① 旧结论作废＋新三对全 DIVERGE；② 无帧数阈值、机制＝tick 数随墙钟；③ dt 分布见 §10.3。
- ⛔ 改 `scripts/*.gd`、⛔ 改 `project.godot`、⛔ 把 `--fixed-fps` 写进任何门控跑法、⛔ 动 `resources/`。
- 若主理人要"每档 ≥3 对"的样本量版，或要"计数器字段排除出掩码"的 V-E ⑤ 修订版，两条都在我这边排队。
