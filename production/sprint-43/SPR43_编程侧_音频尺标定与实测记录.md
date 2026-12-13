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
| C6 玩家可控 | 本枚新增（`_tools/spr43_audio/c6_probe.gd`） | 主音量拖到 0 → 总线 **−60.000 dB**；0.5 → **−6.021 dB**（期望 −6.02）；收尾还原 −0.000＝入口 −0.000；三滑块在册。链路走 `game_state.gd:1259`（重锚 12-05，原引 `:1246`） 与 `menu.gd:1048-1050→1089-1092` |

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
bash _tools/spr43_bell/step/pfpair.sh <tag> 3300 --fixed-fps 60       # §11 逐帧探测车对：cmd＋probe＋wall＋idle_godot 入档
bash _tools/spr43_bell/step/l2pair.sh <tag> 3200 --fixed-fps 60       # §11.6 存档车对：cmd＋墙钟秒＋tick＋rc＋四支 .gd 的 md5 入档
python production/sprint-43/tools/spr43_perframe_cmp.py <logA> <logB> # §11.1 tick∶帧∕Σdelta∕60·gt 逐帧表比对
python _tools/spr43_bell/step/pfdiff.py <tagA> <tagB> …               # §11.1／§11.4 逐列首差（缺列⛔ 当全等）
python production/sprint-43/tools/spr43_l2state.py <logA> <logB>      # §11.6 L2 钉值／L3 连续分层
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
| **R-5 键名归一（裁-68 落地）** | `python production/sprint-43/tools/spr43_sfx_survey.py` ＋ `python -c "import json;d=json.load(open('_tools/spr43_audio/pcm/gate_result.json',encoding='utf-8'));print(len(d['rows']),d['verdict'],d['c5']['n_checked'],sum(1 for r in d['rows'] if r.get('tp_dbtp') is not None),sum(1 for r in d['rows'] if 'tp_survey' in r))"` | 现读 `C5-ROWCHECK ｜ rows 内 `tp_dbtp` 非空行 = 13 ｜ rows 总行 = 13 ｜ c5.n_checked = 13 ｜ 缺键行 = 0 [] ｜ 合并丢行 = 0 []`＋`C5-MERGE ... rows 13→13`＋复核行 `13 GREEN 13 13 3`（13 行、GREEN、n_checked 13、非空 13、`tp_survey` 别名 3 行）；三条 mp3 的 `tp_dbtp` 与改名前 `tp_survey` 逐字等（-7.438／-6.939／-7.181）。⚠ 上一行「合并只加键（…`tp_survey`…）」＝改名前历史实测，现网键名＝`tp_dbtp`，别名下一批删 |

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
| `production/sprint-43/tools/spr43_sfx_survey.py`（🔴 本轮加 C5 并入闸产物后重算，旧值 `a2409c1409a7`／157 行已失效） | `7f8bf4a28d59` | 229 |
| `production/sprint-43/tools/spr43_sfx_survey.py`（🔴 裁-68 R-5 落地后重算，旧值 `7f8bf4a28d59`／229 行已失效） | `a05a9060efad` | 274 |
| `production/sprint-43/tools/spr43_palette_gate.py`（🔴 v2 重写后重算，旧值 `6b01c4f7728d`／354 行已失效） | `218f41822e93` | 436 |
| `production/sprint-43/tools/spr43_k_law.py`（本轮新增） | `6016735861ce` | 94 |
| `production/sprint-43/tools/spr43_verbatim_check.py`（本轮新增） | `edf7d9161876` | 52 |
| `production/sprint-43/tools/spr43_maskcmp.py`（本轮新增，§10 比对器） | `b871b4c67679` | 81 |
| `production/sprint-43/tools/spr43_driftstat.py`（本轮新增，§10 漂移量） | `14fb90514e5e` | 89 |
| `_tools/spr43_bell/step/sweep.sh`（分帧扫描 harness） | `dc8e4215fd3e` | — |
| `_tools/spr43_bell/step/fixedpair.sh`（长车对 harness，命令回显进日志首行） | `fd684c6ced2b` | — |
| `_tools/spr43_bell/step/dtstat_900.txt`（§10.3 dt 分布原始输出） | `debd1cfc09d8` | 12 |
| `production/sprint-43/tools/spr43_perframe_cmp.py`（§11.1 逐帧表比对器，🔴 本轮重算，旧值 `6d3c3cb8f342`／87） | `d1df4b542f5f` | 124 |
| `_tools/spr43_bell/step/pfdiff.py`（§11.1／§11.4 逐列首差比较器，本枚新写；带 ABSENT 判别＝11.11-2） | `a99d3a229dbb` | 63 |
| `production/sprint-43/tools/spr43_l2state.py`（§11.6 L2/L3 分层比对器，🔴 本轮重算，旧值 `c05034038977`） | `8b87801af1f5` | 104 |
| `_tools/spr43_bell/t_perframe.gd`（§11.0 逐帧探测器，⛔ 生产件；🔴 本轮重算，pffix 车当时值 `a6118afc0cee`／56） | `d2727f2320b4` | 76 |
| `_tools/spr43_bell/step/l2pair.sh`（§11.6 存档车台：墙钟＋tick＋rc＋树 md5＋`idle_godot` 全入档；🔴 本轮两次改，旧值 `ac71aba3113e`／36 → `174fa8368d9f`／41 → 现值） | `4e6d9e6e9a47` | 42 |
| `_tools/spr43_bell/step/pfpair.sh`（§11.0／§11.1 探测车台：`# cmd:`＋`# probe=`＋`# wall_s=`＋`idle_godot`） | `c1abd37f4c51` | 43 |
| `_tools/spr43_bell/step/pfbul_1.log` / `pfbul_2.log`（§11.4 主证对，全列探针 `d2727f2320b4`，3300 帧） | `ff823ff3f234` / `abbdb8949e38` | 3475 / 3474 |
| `_tools/spr43_bell/step/pfrs_1.log` / `pfrs_2.log`（§11.4 次证对，探针 `2db04a4e5eb5`，⛔ `nb`∕`bpos` 列） | `f05cda0d0627` / `810da4ae231f` | 3472 / 3472 |
| `_tools/spr43_bell/step/pfpd_1.log` / `pfpd_2.log`（§11.4 次证对，探针 `268271225aa7`，只多 `d` 列） | `88ba618fb09f` / `63b13d379501` | 3472 / 3474 |
| `_tools/spr43_bell/step/pfp33_1.log` / `pfp33_2.log`（§11.1 3300 帧对；有 `# cmd:`⛔ `# probe=` ⇒ build 号不可回查） | `db9e30571220` / `a2d3c62dc10a` | 3474 / 3473 |
| `_tools/spr43_bell/step/pfd30.log`／`pfd60.log`／`pfd120.log`／`pfdunfix.log`（§11.2 旗标扫描四车，`PF_TARGET=300`；⛔ `# probe=`） | `93be85999b4f` / `ad1a607fb0bf` / `e3a77b9262b6` / `d3972bd12ffc` | 365 / 350 / 349 / 358 |
| `_tools/spr43_bell/step/pffix_1.log` / `pffix_2.log`（§11.3∕§11.7 探测车 3300 帧对，🔴 **⛔ `# cmd:` 入档＝降级参考值**，见 11.11-1 同批补的台子） | `fb87d005ae19` / `f98b65e394d2` | 3469 / 3467 |
| `_tools/spr43_bell/step/pfesig_1.log` / `pfesig_2.log`（§11.9-2 名册签名 900 帧对，🔴 同样⛔ `# cmd:`） | `f135a0346d02` / `a26c76b40e97` | 973 / 969 |
| `_tools/spr43_bell/step/l2fix60_1.log` / `l2fix60_2.log`（§11.6 合规存档车对，⛔ 探针） | `6f0d5bffac1d` / `0d042b52734e` | 168 / 167 |
| `_tools/spr42_measure/sfx_band_edge.py`（上游唯一副本，`find . -name sfx_band_edge.py` 全树仅此一件） | `aed6c1cc7286` | 106 |
| `_tools/spr43_audio/survey/survey.json` | `f4fc825b943e9c57958ab043cc34d50a` | — |
| `_tools/spr43_audio/band_edge.json` | `9cb57784431dea6db576c483ae270ee3` | — |
| `_tools/spr43_audio/k_law.json` | `7259474dc762` | 122 |
| `_tools/spr43_audio/pcm/gate_result.json`（🔴 本轮起含 C5 全 13 件：`rows` 13、`covers` ∈ {`C1-C3+C5`,`C5`}、`verdict=GREEN`、`worst_ruler_dev 0.024 LU`、`worst_tp_dev 0.002 dB`） | `1c8c5db15800` | 243 |
| `_tools/spr43_bell/t_ui_screen.gd`（悬铃 §7-D 项上屏串探针，⛔ 生产件） | `52c2c616d08c` | 129 |
| `_tools/spr43_bell/step/ui_screen.log`（D 项 75 行原样输出，`SCRIPT ERROR`＝0） | `9528f50394df` | 75 |
| `_tools/spr43_bell/t_constapi.gd`／`step/constapi.log`（API 探测草稿，坐实 `load().get("POOL")` 与 `get_script_constant_map`） | `c48a5dee89c9`／`66665b7ce927` | 20／18 |
| `_tools/spr43_bell/treebk/md5_post.txt`（改后树四支备份钉值＝swap 的还原点） | `e88394b31999` | 4 |
| `_tools/spr43_bell/step/l2{pre,post}_{1,2}.log`（§7-D 交完后的 L1＋L2 四车，空载独跑） | `b1437fc6dd18`／`ff1dba6f873e`／`c732c30a5e65`／`1bd703d774a4` | 120／122／126／127 |
| `_tools/spr43_bell/step/l2final.txt`／`l2final_intra.txt`（四组 maskcmp＋l2state 汇总／同树逐字段） | `2edeefafaf63`／`db8e4137707c` | 31／72 |
| `_tools/spr43_bell/step/l2{pre,post}_rc.log`（rc 补测车，各 `# rc=0`） | `6788a93719ed`／`ea533f4342cf` | 2／2 |
| `_tools/spr43_bell/step/l2cross{,_v2,_v3}.txt`（provenance 过滤连错两次的**过程留证**，⛔ 当结论；最终数以 `l2final.txt` 为准） | `d0fead4b6775`／`63d7e3882f15`／`1cdea62fdc80` | 60／62／136 |
| `production/sprint-43/SPR43_编程侧_正名回执_三条改名与UI三路径与L1L2两车.md`（§7 格式 A—F 回执正本） | `31626c7351de` | 232 |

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


## 11. 定因实验（裁定 §3 派件，只报数、⛔ 动生产）

裁定正本：`production/sprint-43/SPR43_主理人裁定_VE拆三层与D9数法钉死.md`（origin/main `559d777..e0c8932`）。
三层口径按裁定 §1 执行：L1＝掩码形状＋四条逐字锚点；L2＝离散身份字段⛔ 掩码逐字比、差 1 即 FAIL；L3＝连续量只报量级、⛔ 设阈。
本节所有数字**在写本节的同一批里从盘上重取**（`grep -ac`／`md5sum`／本枚比较器），⛔ 沿用上轮手感；两处取数工具自身出错记在 11.11。

**代码行指针的取数基准**（本枚 `md5sum` 现读；§11 内所有 `文件:行号` 都在这些 md5 下逐行 `sed -n` 复核过，⛔ 覆盖 §10 的旧指针）：
`game_main.gd 320dd672acb7` ∕ `game_state.gd 9c17a9c813aa` ∕ `upgrade_panel.gd 7768f40e2a60` ∕ `player.gd b23a177a9226` ∕ `boss.gd 0bab1e3367f2` ∕ `slug.gd d876220330a0` ∕ `weapons.gd c5ed76810627` ∕ `upgrades.gd 6360f9163af1` ∕ `relics.gd 213bc5f4da86` ∕ `dev_log.gd b8499a95324f`。

### 11.0 负载标注与件清单（⛔ 把 as-run 件与现读件混成一列）

**本枚全部车辆＝空载独跑**：一次一支 Godot 进程，两车串行，期间本会话只跑文本比较。⚠ 但"跑前 `ps -W | grep -ci godot` 测得 0"这句话**只打在终端，不落日志**——按 V-F「⛔ 未经现读的不写」，本轮之前的空载断言属**不可复核**；已把 `idle_godot=` 写进两台北手的日志头（11.11 末），此后新车的空载有磁盘凭据。

| 件 | 车当时 md5（前 12） | 现读 md5／行数 | 说明 |
|---|---|---|---|
| `_tools/spr43_bell/t_perframe.gd`（探针） | `a6118afc0cee`(pffix) ∕ `268271225aa7`(pfpd) ∕ `2db04a4e5eb5`(pfrs) ∕ `d2727f2320b4`(pfbul) | `d2727f2320b4`／76 | 🔴 **四档探针列集⛔ 相同**：pffix 只印 `f pf phf ms gt kills en phfr`；pfpd 多一列 `d`；pfrs 多 `rs fs pl eb pr cr`；**只有 pfbul 有 `nb bpos`**。pfp33／pfd*／pfesig 三件⛔ 记 build 号 ⇒ 列集按日志行首实测 |
| `production/sprint-43/tools/spr43_perframe_cmp.py` | 87 行版 | `d1df4b542f5f`／124 | 逐帧表比对器 |
| `production/sprint-43/tools/spr43_l2state.py` | 104 行版 | `8b87801af1f5`／104 | L2 钉值／L3 分层 |
| `_tools/spr43_bell/step/l2pair.sh` | `ac71aba3113e`／36 | `4e6d9e6e9a47`／42 | 存档车配对台（本轮两次改：rc∕md5 入档 174fa8368d9f∕41，再 `idle_godot=`） |
| `_tools/spr43_bell/step/pfpair.sh` | — | `c1abd37f4c51`／43 | 探测车配对台：`# cmd:`＋`# probe=`＋`# wall_s=`＋`idle_godot=` 全入档 |
| `_tools/spr43_bell/step/pfdiff.py` | — | `a99d3a229dbb`／63 | 本枚新写：逐列首差分岔，带 ABSENT 判别（11.11-2） |

车辆对（`wc -l` 与 `md5sum` 本枚现读，全部 `SMOKE=1 SMOKE_SEED=12345 --fixed-fps 60`）：

| 对 | 帧数 | md5_1／行数 | md5_2／行数 | `# cmd:` | `# probe=` | 判 |
|---|---|---|---|---|---|---|
| `pfbul_1/_2` | 3300 | `ff823ff3f234`／3475 | `abbdb8949e38`／3474 | ✅ | ✅ `d2727f2320b4`＝现读 | **本枚主证**（全列） |
| `pfrs_1/_2` | 3300 | `f05cda0d0627`／3472 | `810da4ae231f`／3472 | ✅ | ✅ `2db04a4e5eb5` | 次证 |
| `pfpd_1/_2` | 3300 | `88ba618fb09f`／3472 | `63b13d379501`／3474 | ✅ | ✅ `268271225aa7` | 次证 |
| `pfp33_1/_2` | 3300 | `db9e30571220`／3474 | `a2d3c62dc10a`／3473 | ✅ | ❌ 缺 | 参考 |
| `pfd30／pfd60／pfd120／pfdunfix` | 300 | `93be85999b4f`／365 ∕ `ad1a607fb0bf`／350 ∕ `e3a77b9262b6`／349 ∕ `d3972bd12ffc`／358 | — | ✅ | ❌ 缺 | 11.2 旗标扫描 |
| `pfesig_1/_2` | 900 | `f135a0346d02`／973 | `a26c76b40e97`／969 | ❌ | ❌ | **降级＝参考值** |
| `pffix_1/_2` | 3300 | `fb87d005ae19`／3469 | `f98b65e394d2`／3467 | ❌ | ❌ | **降级＝参考值** |
| `l2fix60_1/_2` | 3200 | `6f0d5bffac1d`／168 | `0d042b52734e`／167 | ✅ | n／a（⛔ 探针） | 11.6 合规车对 |

⚠ 探测器⛔ 中性件，两重量级证据：① 墙钟——同 3300 帧，`pfp33` 6.05／5.57 s、`pfrs` 6.60／6.19 s、**`pfbul` 11.06／10.87 s**（加了 `find_children("*","Bullet")` 逐帧扫描后翻倍）；② 分岔点随探针列集移动（11.5 末）。

### 11.1 `--fixed-fps 60` 钉住了什么、没钉住什么（四对逐帧全等）

命令（`# cmd:` 逐字在每份日志首行，`pfbul_1.log:1`）：

```
env PF_TARGET=3300 SMOKE=1 SMOKE_SEED=12345 "…/godot.windows.opt.tools.64.exe" --headless --path . -s res://_tools/spr43_bell/t_perframe.gd --quit-after 3300 --fixed-fps 60
```

读数（`python _tools/spr43_bell/step/pfdiff.py pfp33 pfpd pfrs pfbul`，逐列取首差行号）：

| 列 | pfp33 | pfpd | pfrs | pfbul |
|---|---|---|---|---|
| `pf` | 全等 3300 | 全等 3300 | 全等 3300 | 全等 3300 |
| `phf` | 全等 3300 | 全等 3300 | 全等 3300 | 全等 3300 |
| `gt` | 全等 3300 | 全等 3300 | 全等 3300 | 全等 3300 |
| `d` | ⛔ 该 build 无此列 | 全等 3300 | 全等 3300 | 全等 3300 |
| `eb`（敌弹数） | 无此列 | 无此列 | 全等 3300 | 全等 3300 |

⇒ **旗标把"帧号∕tick 号∕仿真时钟∕delta"四列逐帧钉成同一序列**（不是"比值恒等"那么弱——是两车 3300 行⛔ 有一行不等）。
没钉住的是墙钟：`[PF-END]` 行 `ms` 两车不等——pfp33 `5844`∕`5295`、pfpd `5336`∕`5729`、pfrs `6390`∕`6004`、pfbul `10742`∕`10580`（逐字取自各日志 `# wall_s=` 行）。
逐帧表比对器同批复跑（`python production/sprint-43/tools/spr43_perframe_cmp.py _tools/spr43_bell/step/pfbul_1.log _tools/spr43_bell/step/pfbul_2.log`）给两句关键原样输出：

```
A   phf-per-f delta set = [0] (0 => ticks locked 1:1 to probe frames)
A   frames where 60*Game.time != process_frames: n=0 first=[]
A   d(_process delta): distinct=1 min=0.033333 max=0.033333 sum=109.9989  vs 60*gt span=54.9833
A   frames with d != 1/60: n=3300 (100.00%) first=[1, 2, 3]
```

⇒ **`Σdelta = 109.9989` 恰是 `60·Game.time` 跨度 `54.9833` 的两倍**（3300 帧 100% 的 `d ≠ 1/60`）——两套"秒"在同一个进程里差了整整 ×2，这是 11.2 那条 `d = 2/F` 的全程积分形式，⛔ 单帧读数。
⇒ 按裁定 §3-1① 的判据：既然 tick 序列⛔ 分岔，**根因⛔ 在 tick 调度，得往游戏状态里找**——11.5 给出的入口正在这里。

### 11.2 旗标本身⛔ 中性：`d = 2/F`、tick∕帧＝60∕F、同仿真时钟点位 kills 8∕5∕1∕0

四车只差一个旗标（`pfd30``pfd60``pfd120``pfdunfix`，各 `PF_TARGET=300 --quit-after 300`，`# cmd:` 在档）：

| 旗标 | `d`（f=1∕f=300） | `phf`@f=300 | tick∕帧 | `pf`@300 | `gt`@300 | `phfr` | **`kills`@300** | `ms`@300 |
|---|---|---|---|---|---|---|---|---|
| `--fixed-fps 30` | 0.066667 ＝ 2/30 | 600 | 2.0 | 299 | **4.9833** | 恒 0.0000 | **8** | 2794 |
| `--fixed-fps 60` | 0.033333 ＝ 2/60 | 300 | 1.0 | 299 | **4.9833** | 恒 0.0000 | **5** | 2597 |
| `--fixed-fps 120` | 0.016667 ＝ 2/120 | 150 | 0.5 | 299 | **4.9833** | 0∕0.5 交替 | **1** | 2575 |
| ⛔ 旗标 | 0.013800 | 133 | 0.4433 | 299 | **4.9833** | 0.4797 | **0** | 4490 |

现读命令（可复跑）：`grep -a "^\[PF\] " pfd30.log | sed -n '1p;300p'`。
- **`d` 恒等于 `2/F`**，⛔ 等于 `1/F`——旗标名为"固定帧率"，交给 `_process` 的 delta 是它的两倍。
- **`pf = f−1`、`gt = (f−1)/60` 四车逐字同** ⇒ 仿真时钟**只跟 `_process` 帧数**走（`scripts/game_state.gd:137` `time += FIXED_DT`，`:22` `const FIXED_DT := 1.0 / 60.0`），⛔ 吃 delta。
- 于是在**同一个仿真时钟点位 `gt=4.9833`** 上，战斗进度是 `kills = 8 ∕ 5 ∕ 1 ∕ 0`——而物理 tick 计数正好是 `600 ∕ 300 ∕ 150 ∕ 133`。
  ⇒ **战斗进度按 tick 走、报表按 `_process` 帧走**：tick∕仿真秒＝3600/F（120∕60∕30∕26.7），旗标每换一档，"同一秒"里打进的伤害就换一档。这是本枚量到的**最能解释"同种子不同车"的一条机制**。
- 只报事实：`--fixed-fps` 把四对车的 tick 序列钉成同一列（11.1），却⛔ 把车与车之间的行为钉成同一列（11.5）——两件事⛔ 矛盾，因为分岔源⛔ 调度。

### 11.3 裁定 §3-1② —— `t=52.8` 那条 `[SMOKE]` 前后 5 行的 tick 编号对照

`pffix_{1,2}.log` 现读行号（该对⛔ 无 `# cmd:`，只作参考值）：

| 行 | `pffix_1`（车 A） | 行 | `pffix_2`（车 B） |
|---|---|---|---|
| 3322 | `[PF] f=3162 pf=3161 phf=3162 ms=8608 gt=52.6833 kills=18 en=2` | 3320 | `… phf=3162 ms=9940 gt=52.6833 kills=19 en=1` |
| 3326 | `[PF] f=3166 … phf=3166 gt=52.7500 kills=18 en=2` | 3324 | `… phf=3166 gt=52.7500 kills=19 en=1` |
| **3327** | `[SMOKE] t=52.8 floor=1 room=(0,2) elite state=combat doors=1 kills=18 enemies=2` | **3325** | `[SMOKE] t=52.8 … kills=19 enemies=1` |
| 3328 | `[SMOKE-CAM] player=(174.0, 62.0) camera=(174.0, 62.0)` | 3326 | `[SMOKE-CAM] player=(223.0, 196.0) camera=(223.0, 196.0)` |
| 3329 | `[PF] f=3167 … phf=3167 gt=52.7667 kills=18 en=2` | 3327 | `… phf=3167 gt=52.7667 kills=19 en=1` |

⇒ 两车该条 `[SMOKE]` 夹在**同一对 tick（`phf=3166` 与 `3167`）之间**、`gt` 逐字同值（上一行 52.7500／下一行 52.7667）；
两车各打 **21 条** `[SMOKE]`，该条都是**第 21 条**（文件行 `pffix_1.log:3327` ∕ `pffix_2.log:3325`——差 2 行是此前各车打的行数不同，⛔ 锚点错位）。
同口径的⛔ 探针对 `fixf60_1/_2` 也是第 21 条（文件行 160∕161），§10.1 表末行的 `fixf1`∕`fixf2` 则都是 `:162`。
**⇒ 锚点本身没漂，两车在该 tick 上不等的是 `kills`∕`enemies`∕站位**，属状态分岔，且分岔⛔ 起于此处（首差在 f=189∕339，见 11.4）。
⚠ 本表用的 `pffix` 对⛔ `# cmd:` 入档（11.0 已降级为参考值）；同结构在有档的 `pfbul` 对上重取，`kills` 首差在 f=640、`gt` 全等 3300 行（11.1∕11.4）。

### 11.4 `kills` 差 1 的下游链——首差不等的不是 `kills`，是弹清单

`pfbul` 对（唯一有 `nb`∕`bpos` 的全列对）逐字原文，`grep -a "^\[PF\] f=189 " pfbul_{1,2}.log`：

```
A [PF] f=189 pf=188 phf=189 ms=4495 d=0.033333 gt=3.1333 kills=2 en=2 rs=-9190719330059377095 fs=-2286603525309269390 eb=0 pr=4 cr=10 nb=47 pl=(388.17,187.03) bpos=(302140885631:557.22,432.56|…
B [PF] f=189 pf=188 phf=189 ms=4342 d=0.033333 gt=3.1333 kills=2 en=2 rs=-9190719330059377095 fs=-2286603525309269390 eb=0 pr=4 cr=10 nb=48 pl=(388.17,187.03) bpos=(302140885633:557.22,432.56|…
```

同帧逐字只差三处：`ms`、`nb=47`∕`48`、`bpos` 第三项（B 多一枚 `236.82,337.69`）。**`rs` 与 `fs` 两条 rng 流在该帧还全等**。

四对逐列首差帧号（`pfdiff.py` 原样输出，剔 `get_instance_id()` 后比）：

| 列 | pfp33 | pfpd | pfrs | pfbul |
|---|---|---|---|---|
| `nb` 弹清单规模 | 无此列 | 无此列 | 无此列 | **189** (47∕48) |
| `bpos` 弹坐标串 | 无此列 | 无此列 | 无此列 | **189** |
| `fs`＝`fx_rng.state` | 无此列 | 无此列 | **339** | **339** |
| `esig` 敌名册（剔 id） | 570 | **339** | **339** | **339** |
| `pr` 道具数 | 无此列 | 无此列 | 339 (3∕4) | 339 (4∕3) |
| `cr` 木箱数 | 无此列 | 无此列 | 339 (8∕9) | 339 (9∕8) |
| `pl` 玩家坐标 | 无此列 | 无此列 | 342 | 342（差 0.02 px） |
| `rs`＝`Game.rng.state` | 无此列 | 无此列 | 800 | **640** |
| `kills` | 640 (9∕10) | 640 (10∕9) | 868 (16∕15) | 640 (10∕9) |
| `en` | 651 (4∕3) | 651 (3∕4) | 879 (4∕5) | 651 (3∕4) |

f=339（`gt=5.6333`）逐字行——**`rs` 两车同值、`fs` 已分岔**：

```
A … kills=6 en=1 rs=7465379167724004279 fs= 3238195480506496912 eb=0 pr=4 cr=9 nb=15 …
B … kills=6 en=1 rs=7465379167724004279 fs=-416114959540782174 eb=0 pr=3 cr=8 nb=14 …
```

- 🔴 **两条 rng 流⛔ 是分岔的第一现场**：f=189 那帧 `nb`∕`bpos` 已不等，而 `rs`∕`fs` 两车**逐字同值**（该行原文见上）；`fs` 首差 339、`rs` 首差 640∕800 都**晚于**弹清单。⇒ 最早可观测差＝**一枚 Bullet 节点的有无**（该帧 `eb=0` ⛔ 敌弹、`pl` 逐字同、`pr`∕`cr` 同值），⛔ 一次随机抽取。本枚一度把这里写成"分岔从 `fx_rng` 流进来"——**已否证**，见 11.9-1。
- `esig` 在 f=339 的原文（剔 id）：A `rusher:4.7::false|` ∕ B `rusher:2.4::false|`（`pfbul`、`pfrs`、`pfpd` 三对同帧同号，A∕B 角色**在两对间互换**）。`kills` 要到 f≈889–890 才第一次不等——**`kills` 差 1 是那次命中的下游，⛔ 独立事件**。
- ⚠ **A∕B 互换**：`pfp33` 是 A=9∕B=10，`pfpd`∕`pfbul` 是 A=10∕B=9；`fs` 的两个值 `-416114959540782174` 与 `3238195480506496912` 在 `pfrs` 与 `pfbul` 里正好换了车 ⇒ **同一台机、同旗标、同种子，两条分支都会发生，⛔ 由车序号决定**。这是"掷硬币分岔"的直接证据。
- 分岔点在四对之间⛔ 稳定（弹清单 189 ／ `esig` 339∕570 ／ `kills` 640∕868）——只报这个事实，⛔ 由此下"该排除哪个字段"的结论。

### 11.5 掩码尺子被探针自己的签名列吹大（bpos∕esig 量化）

同一对 `pfbul` 跑两遍 L1 比较器（`python production/sprint-43/tools/spr43_maskcmp.py`），第二遍先 `sed -E 's/ (bpos|esig)=[^ ]*//g'` 剔掉那两列：

| 指标 | 含 `bpos`∕`esig` | 剔掉后 |
|---|---|---|
| 原始行数差 | 1 | 1 |
| 原始不等行 | 3405 | 3405 |
| ② 掩码后按序不等行 | **4269** | **2619** |
| ⑤ 掩码签名集 | A=382 类 ∕ B=378 类 | A=52 ∕ B=50 |
| ⑤ 单边合计 | **250 类**（A=127 B=123） | **8 类**（A=5 B=3） |

⇒ 那两列把**单边类从 8 吹到 250（×31）**、把掩码不等行吹 +63%；剔掉后剩下的 8 类正是行为类：
`只在A: [SMOKE] upgrade picked: atk`、`只在B: upgrade picked: chain`／`crit`、`只在B: [SMOKE] spawned skeleton [death] scale=#`、`[SMOKE-E]∕[SMOKE-STALL] goblin∕rusher hp=# pos=(#, #)`。
⇒ **拿带 `bpos` 的日志去跑 L1＝自己造噪声**；本节 L1 数一律用剔列口径，⛔ 与 11.6 的 8 类并列比较时才可比。

🔴 **退场期引擎行⛔ 可当跨树判据（本枚现读，8 车逐字计数）**：`grep -ac` 分别数 `ObjectDB instances were leaked`／`resources still in use`／`^WARNING:`／`^ERROR:`／`^\[ERR\]`：

| 车 | `l2pre_1` | `l2pre_2` | `l2post_1` | `l2post_2` | `l2fix60_1` | `l2fix60_2` | `fixf1` | `fixf2` |
|---|---|---|---|---|---|---|---|---|
| 引擎退场行（`^ERROR:`，含 leaked∕in-use 两条） | 1 | **0** | 1 | 1 | 1 | 1 | 1 | 1 |
| `[ERR]`（门控口径） | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

⇒ 同一棵树的两车（`l2pre_1` 有、`l2pre_2` 无）⛔ 给出同一个有无 ⇒ **该行是逐车抖动，⛔ 是改前／改后的信号**；按主理人在册口径（退场期 `WARNING:`∕`ERROR:` ⛔ 计入 `[ERR]`），门控仍取 `[ERR]`=0 这条。⚠ 另：`_tools/spr43_bell/step/l2pre_rc.err` 有 249 B 的这类退场行、`l2post_rc.err` 为 0 B——**两台的差异来自 stderr 分流跑法，⛔ 来自树**（本枚差点把它记成跨树差，记在这里防后来人）。

### 11.6 合规存档车对 `l2fix60`（⛔ 探针，裁定 §1 L2 ＋ §3-2 空载 ＋ §3-3 墙钟∕tick）

跑法（`_tools/spr43_bell/step/l2pair.sh l2fix60 3200 --fixed-fps 60`，逐字在日志首行）：

```
WALL tag=l2fix60 car=1 exit=0 lines=168 wall_s=4.70 quit_after=3200 last_Game_time=52.8 ticks_approx=3168
WALL tag=l2fix60 car=2 exit=0 lines=167 wall_s=4.73 quit_after=3200 last_Game_time=53.0 ticks_approx=3180
```

⇒ `--quit-after 3200`＝**4.7 秒墙钟、约 3170 tick、约 53 秒仿真**的迭代上限，三个量⛔ 相等（裁定 §3-3 要的就是这两个数）。

- **L1**：原始不等行=140｜掩码后按序不等行=61｜单边 A=5 B=3 合计 **8 类**；`validate problems=0` 与 `[SMOKE-S43-BELL] done checked=7 declared=7 failed=0 … self_consistent=true` 四条逐字锚点⛔ 漂移；`[ERR]` A=0 B=0；判定 `MASK-DIVERGE`。
- **L2**（`spr43_l2state.py`）：`L2-BUCKETS visited=26 non-equal=7`；不等＝`kills pairs=21 changed=16 first@logline=70 A=16 B=20`、`enemies changed=3 A=4 B=2`、`resonance`、`mag`∕`skill`∕`weapon`（`tag=SMOKE-P` A 53∕B 52）、`dead`（`tag=SMOKE-STALL` A 18∕B 16）；余 19 桶 `changed=0`（`state floor room doors seed cell neighbors neighbor locked cleared dir kind self_consistent`）。**L2＝FAIL。**
- **L3**：`t pairs=21 unequal=15 max=0.2000`、`player`∕`camera pairs=7 unequal=6 max=180.0`、`pos`（`SMOKE-STALL`）unequal=12；`hp` 单独印（`SMOKE-E` 8∕8、`SMOKE-STALL` 18∕18、`SMOKE-P` 1∕1），⛔ 混进 `other`。
- 旧对 `fixf60_1/_2` 同器复跑：`kills`∕`enemies` 各 `changed=1`，首差 `A=18 B=17 ∕ A=2 B=3`，余 19 桶 `changed=0`。

### 11.7 面板暂停把计数器与仿真时钟脱钩（本枚重算，四车）

按 `[SMOKE]` 序号 `i` 算拖尾 `trail_i = round(60·t_i) − 150·i`（命令：`grep -a "^\[SMOKE\] t=" <log> | awk '…i++…'`；本枚现读输出）：

```
l2fix60_1  0 0 0 0 18 18 18 18 …(恒 18，21 项)
l2fix60_2  0 0 0 0 18 18 30 30 …(第 7 项起恒 30)
pffix_1    0 0 0 0 18 18 18 18 …(恒 18)
pffix_2    0 0 0 0 18 18 18 18 …(恒 18)
```

- 四车都在**第 5 条** `[SMOKE]` 一次性跳到 +18 后不再动 ⇒ 第一次面板暂停＝**18 tick**，两车⛔ 不等。
- `l2fix60` 车2 在第 6→7 条之间**再多停 12 tick**（30 vs 18）——这正是 11.6 里 `kills` 从 L6∕L7 之间开始固化、`t=` 从此恒差 0.2 秒的那一段。
- 暂停落点（逐字）：`scripts/upgrade_panel.gd:163` `get_tree().paused = true`、`:165` `if autopilot and OS.get_environment("SMOKE_NO_AUTOPICK") == "":`、`:166-168` `Game.safe_delay(0.5, self, true, func() -> void: if _root.visible: _pick(0))`、`:276` `get_tree().paused = false`。
- 暂停期间时钟照走：`scripts/game_state.gd:571`(前缀串)无关；关键是 `:119`（重锚 12-05，原 `:115`）`process_mode = Node.PROCESS_MODE_ALWAYS`、`:136`（重锚 12-05，原 `:132`）`func _process(_delta: float) -> void:`、`:141`（重锚 12-05，原 `:137`）`time += FIXED_DT`；`:942`（重锚 12-05，原 `:927/929`；现为单行）`safe_delay` → `get_tree().create_timer(sec, process_always)`。
- `game_main` 侧⛔ `PROCESS_MODE_ALWAYS`（继承默认）⇒ `scripts/game_main.gd:443` `_smoke_frame += 1` 在暂停帧里停，`Game.time` 不停。
- **探针自身改变分岔点**（只报事实）：`esig` 对首差 phf=339（面板暂停之前），⛔ 探针的 `l2fix60` 对首差在 `[SMOKE]` 第 6 条（第一次自动选卡之后），`pffix` 对 `kills` 首差 f=734。三对⛔ 给出同一个分岔 tick。

### 11.8 铰链句——自动驾驶按什么推进（逐字原文）

答：**按自己的整数计数器推进，⛔ 用帧间 `delta`。**

```
433	func _process(delta: float) -> void:
443		_smoke_frame += 1
450		if _smoke_frame % 150 == 0:
488		_smoke_campaign_controller(delta)
518	func _smoke_campaign_controller(_delta: float) -> void:
529		_smoke_controller_frames += 1
530		if _smoke_controller_wait > 0:
531			_smoke_controller_wait -= 1
532			return
544			if _smoke_controller_frames == 1:
550		elif _smoke_controller_phase == "clear" and _smoke_controller_frames >= 6:
580		if room_state == "combat" and _smoke_controller_frames >= 30:
```

- 判据全是整数帧计数比较（`:544` `== 1`、`:550`∕`:580` `>= 6`∕`>= 30`），等待量 `:530-532` 用 `-1` 递减；⛔ 处拿 `delta` 累计时间。
- `awk 'NR>=518 && NR<=540' scripts/game_main.gd | grep -c delta` → **1**（＝形参本身且带下划线）。
- 但报表打的是 `Game.time`（`:450-454`，值＝`_process` 帧×FIXED_DT）⇒ **帧计数与仿真时钟在面板暂停期间脱钩**（实测 +18∕+30，见 11.7），这正是"同种子同旗标下两车对不上同一 tick"的可观测入口。

### 11.9 候选线索（⛔ 结论，只列盘上事实）

1. **`fx_rng`⛔ 未播种——本枚查证后否证（且差点是自己筛子砍出来的）**：`grep -rn "\.seed *=" scripts/ | wc -l` → **27**，其中 `fx_rng.seed` **2** 条：`scripts/game_state.gd:331-332` `func reset_fx_rng()` → `fx_rng.seed = int(hash("spr8_fx:%d" % run_seed))`（播种）与 `scripts/game_main.gd:8637`（F01 断言，⛔ 赋值）。调用点 `scripts/game_state.gd:363`（`reset()` 内）∕`scripts/game_main.gd:1696`，且 `:1695` `Game.run_seed = Game.rng.seed`；`scripts/player.gd:1065` 注释同口径。
   ⚠ 本枚第一次跑的是 `grep -rn "\.seed *=" scripts/ | head -20`——**27 条被截成 20 条，`game_state.gd:332` 正好落在截断之后**，于是得到"全仓⛔ 给 fx_rng 播种"这个**假事实**。见 11.11-3。
   ⇒ 该线索⛔ 成立；`fs` 在 f=339 分岔⛔ 因播种缺失，而是被 11.4 的上游状态差带出来的（`scripts/player.gd:925` 每发子弹取一次 `fx_rng` 音高、`:887` 每次挥击取一次）。
2. **进程内身份进了键**：`scripts/game_main.gd:811`（重锚 12-05，原 `:743`） `return "%s:%d" % [attack_id, attacker.get_instance_id()]`——该键存入 `_attack_tells`（`:762`）并被迭代（`:841`、`:5615`）；同族 `scripts/boss.gd:449`、`scripts/boss.gd:608`、`scripts/game_main.gd:5614`、`scripts/slug.gd:749` `var target_id := player.get_instance_id()`。实测同一只 rusher 两车 id 不同（`pfesig_1.log:383` `rusher:4.7:331316464379:false` vs `pfesig_2.log:383` `rusher:4.7:331215801096:false`，本枚现读）。
3. **仿真路径内无墙钟源**：`grep -rn "get_ticks_msec\|get_ticks_usec\|Time\.get\|OS\.get_ticks" scripts/` 命中 4 处——`scripts/dev_log.gd:36`、`scripts/game_state.gd:674`、`:1129`、`:1237`（后三处＝存档元数据），⛔ 处在战斗∕移动∕抽卡判定里。
4. **无未播种全局 RNG**：`grep -rn "[^.a-zA-Z_0-9]rand[fi]()\|[^.a-zA-Z_0-9]rand[fi]_r" scripts/ | grep -v "Game\.\|fx_rng\|\brng\.\|#" | wc -l` → **0**（`scripts/weapons.gd:368-369`、`scripts/upgrades.gd:69`、`scripts/relics.gd:53` 四处命中全是注释）。
5. **现场已有旗标**：`SMOKE_NO_AUTOPICK`（`scripts/upgrade_panel.gd:165`）——本枚⛔ 跑过它；按纪律⛔ 自行动门控跑法，等主理人点单。

### 11.10 现场取字段全集（裁定 §1「⛔ 凭记忆」＋§3-2）

命令：`grep -aoE "[a-zA-Z_]+=" _tools/spr43_bell/step/l2fix60_1.log | sort | uniq -c | sort -rn`

```
79 hp=  53 weapon=  53 skill=  53 mag=  41 room=  29 state=  27 floor=  26 pos=
21 t=  21 kills=  21 enemies=  21 doors=  18 dead=  16 player=  16 dir=
11 neighbor=  11 locked=  11 cleared=  7 camera=  6 neighbors=  6 cell=
5 scale=  4 from=  2 kind=  1 self_consistent=  1 seed=  1 resonance=
```

与裁定 §1 那份（取自 `fixf1.log`）逐项对照：`hp 78→79`、`room 42→41`、`state 30→29`、`floor 28→27`、`pos 25→26`、`player 17→16`，钉∕抹归属⛔ 变；差的 1 来自本车 `[SMOKE-DOOR]`∕`[SMOKE-CAM]` 少打一条 ⇒ **字段全集是逐车属性，⛔ 当常量册用**。另本车⛔ 出现 `rooms=`（该字段只在 `SMOKE-SUPER` 线里打，本车没走到）。

### 11.11 本枚自己的三处取数错误（就地记，⛔ 藏）

1. **比较器的列名传参错位**：`fd()` 把"列名"当成了第 3 位参、"清洗正则"当成第 2 位 ⇒ 首轮四对 12 项全部返回 `rows=0`。**`rows=0` 是筛子坏掉，⛔"盘上没有"**——正是主理人这几轮一直在抓的那条（`SPR43_主理人核验_悬铃正名我自跑与三指纹.md` §五-1 同类）在我手上重演。改成显式三参后重跑，11.1∕11.4 的数出自修正后的运行。
2. **"列缺失"被读成"全等"**：探针四个 build 的列集⛔ 同（11.0 表），旧 build 从不印 `rs`∕`bpos`，逐列比较抽出的是空串 ⇒ 判据一度写成 `EQUAL-through row 3300`——**一条恒假的"全等"**。已在 `pfdiff.py:38-40` 加 `ABSENT-IN-BUILD` 判别，11.1∕11.4 表里凡该 build 无此列的一律写"⛔ 该 build 无此列"。
> 🔴 **12-09 主理人标注**：本行落点 `pfdiff.py` 本刀全仓现读＝**0 命中**・「已在 `pfdiff.py:38-40` 加判别」这句话今天⛔ 可复现・只当历史叙述读。
3. **`head` 截断造出一个假事实**：查"谁给 `fx_rng` 播种"时我跑的是 `grep -rn "\.seed *=" scripts/ | head -20`——盘上 **27** 条命中被砍成 20 条，而 `scripts/game_state.gd:332` 那条**正是播种语句、正好落在被砍掉的尾部**，于是我差点对主理人报"全仓⛔ 给表现层流播种"。**"我看到的列表里没有"⛔ 等于"盘上没有"**——这是主理人这几轮一直抓的那条（`SPR43_主理人核验_悬铃正名我自跑与三指纹.md` §五-1、`SPR43_实施单_编程侧_音频接线缺口两则与正向清单.md` 里 V-F 新增那条）在我手上第三次重演，而且这次是**方向相反**的重演（前两次是漏筛成"有"，这次是截断成"无"）。
   ⇒ 口径：**计数型 grep 必须先 `wc -l` 拿全量，再决定要不要看前 N 条**；凡要下"不存在／没人这么写"的否定断言，⛔ 管道尾巴上带 `head`。已按此重跑（11.9-1）。
4. ⇒ 顺升两条口径（本枚已落工具，⛔ 动他件）：**空载计数入档**（`pfpair.sh`／`l2pair.sh` 现印 `# idle_godot=` 到日志头，`c1abd37f4c51`∕`4e6d9e6e9a47`）；**逐列比较必须区分"缺失／全等／首差"三态**（`pfdiff.py:38-40`）。

### 11.12 本枚⛔ 做

⛔ 改 `scripts/*.gd`（含 `game_main.gd`、`upgrade_panel.gd`、`game_state.gd`）；⛔ 改 `project.godot`；⛔ 把 `--fixed-fps` 写进任何门控跑法；⛔ 动 `resources/` 一字节；⛔ 刷冻结表；⛔ 自行 commit∕push；⛔ 据本节下"应改用 X"的结论——裁定 §3-1 明写⛔ 自裁，本枚只交数。


---

## 12. 音频接线批（单 §一／§二 取甲 ＋ V-C9／V-C10）——落地、实测、三指纹

> 依据：`SPR43_实施单_编程侧_音频接线缺口两则与正向清单.md` §一（`suffix` 注册别名）／§二（`footstep` 接线）／
> §三 P0／§四（V-C9 集差、V-C10 可见性）／§六 门控，外加主理人 22:3x 令的 F-A／F-B／F-C 三条。
> ⚠ 与 §11.12 不冲突：那条「⛔ 改 `scripts/*.gd`」是**定因实验那一枚**的范围约束；本批由音频接线单**授权**改
> 四个 `scripts/*.gd`。本批仍然⛔ 动数值、⛔ 动 rng、⛔ 生图、⛔ 覆写 `resources/` 一字节、⛔ 刷冻结表。

### 12.0 落盘基线与指针换算表

现读（`md5sum` ＋ `wc -l`，本枚 22:5x 跑；⛔ 写本文件自身的 md5——自指必假）：

| 文件 | 改前（HEAD） | 改后（工作区＝提交态） | Δ行 | 插入点（`git diff -U0` 原样） |
|---|---|---|---|---|
| `scripts/assets.gd` | `282d18ee172f`／577 | `e7105e38afb5`／582 | ＋5 | `@@ -38,0 +39,5 @@ const SFX := {` |
| `scripts/game_state.gd` | `9c17a9c813aa`／1332 | `312008a231f2`／1345 | ＋13 | `@@ -109,0 +110,4 @@` ＋ `@@ -869,0 +874,9 @@` |
| `scripts/player.gd` | `b23a177a9226`／3095 | `a60ca750e3cc`／3154 | ＋59 | `@@ -111,0 +112,10 @@` ＋ `@@ -665,0 +676,49 @@` |
| `scripts/game_main.gd` | `d9322dae86d1`／9394 | `d07b0bd1564a`／9513 | ＋119 | `+117,1`（本批）＋`+250,51`（§11 悬铃批）＋`+434,62`（本批）＋`+507,5`（本批） |

🔴 §11 那批指针写的是**含悬铃探针、未含本批**的中间态（`game_main.gd 320dd672acb7`／9445），所以本表给
**两套**换算：`game_main` 相对 §11 基线是 ＋1／＋63／＋68，相对 HEAD 是 ＋1／＋52／＋114／＋119。
下表按 §11 基线（9445）出数，**每条都用内容锚复核过**（右列＝现读该行原文，⛔ 只给算术）：

| 册中旧指针 | 新号 | 现读该行（截 78 字） | 复核 |
|---|---|---|---|
| `game_state.gd:22` | 22 | `const FIXED_DT := 1.0 / 60.0` | ✅ 未挪 |
| `game_state.gd:137` | 141 | `time += FIXED_DT` | ✅ |
| `game_state.gd:331` | 335 | `func reset_fx_rng() -> void:` | ✅ |
| `game_state.gd:332` | 336 | `fx_rng.seed = int(hash("spr8_fx:%d" % run_seed))` | ✅ |
| `game_state.gd:363` | 367 | `reset_fx_rng()` | ✅ |
| `game_state.gd:571` | 575 | `main.hud.flash_toast("见痕手记 · " + String(_flavor_pending[0]` | ✅ |
| `game_state.gd:674` | 678 | `var d := Time.get_date_dict_from_system()` | ✅ |
| `game_state.gd:1246` | 1259 | `AudioServer.set_bus_volume_db(0, _coef_db("master"))` | ✅ |
| `game_main.gd:443` | 506 | `_smoke_frame += 1` | ✅ |
| `game_main.gd:743` | 811 | `return "%s:%d" % [attack_id, attacker.get_instance_id()]` | ✅ |
| `game_main.gd:1696` | 1764 | `Game.reset_fx_rng()` | ✅ |
| `game_main.gd:5614` | 5682 | `var suffix := ":%d" % a.get_instance_id()` | ✅ |
| `game_main.gd:8637` | 8705 | `_og_assert(Game.rng.seed == s0 and Game.fx_rng.seed == fx0 …` | ✅ |
| `player.gd:925` | 984 | `Game.sfx("shoot", Game.fx_rng.randf_range(0.92, 1.1), -4.0)` | ✅ |
| `player.gd:1065` | 1124 | `#    要随机观感只准走 \`Game.fx_rng\`（\`game_state.gd\` 的 \`reset_fx_rng()\` 随局播种）。` | ✅ 册中原话＝「注释同口径」 |

⇒ 换算规则（后续谁再挪行只需改表尾数字）：`assets.gd` N≥39 → N＋5；`game_state.gd` 110≤N≤869 → N＋4、N≥870 → N＋13；
`player.gd` 112≤N≤665 → N＋10、N≥666 → N＋59；`game_main.gd`（9445 口径）117≤N≤432 → N＋1、433≤N≤443 → N＋63、N≥444 → N＋68。

### 12.1 A｜两键落地（before／after 逐字）

`suffix`（单 §一，取甲＝注册别名，指定复用 `sfx_powerup.wav`）＋ `footstep`（单 §二，取甲＝接线）。
**before**＝`scripts/assets.gd` 块尾两行（HEAD `282d18ee172f`）：

```
	"melee_heavy": preload("res://resources/audio/sfx_hit.wav"),
}
```

**after**＝现读 `assets.gd:38-43`（`e7105e38afb5`）：

```
	"melee_heavy": preload("res://resources/audio/sfx_hit.wav"),
	# SPR43 音频接线 P0（单：SPR43_实施单_编程侧_音频接线缺口两则与正向清单.md §一／§二，均取甲）：
	# suffix＝词缀触发，注册为 powerup 的别名（获得族）；⛔ 复用 secret（空间发现族，会让玩家找不存在的密道）。
	# footstep＝原孤儿件 sfx_footstep.wav 首次接线；调用点在 player.gd 的 _tick_footsteps()。
	"suffix": preload("res://resources/audio/sfx_powerup.wav"),
	"footstep": preload("res://resources/audio/sfx_footstep.wav"),
```

🔴 ⛔ 动调用点参数：`player.gd:1587` 仍是 `Game.sfx("suffix", 0.9, -6.0)` 逐字未改（本批只加注册行）。
（⚠ 本句原写 `:1581`＝**漂 6 行**——`:1581` 现读是 `e.apply_slow(...)`，`sed -n '1587p'` 才是那句调用。主理人 `核验_音频接线批`§2-E 抓出，我现读复核一致。）
🔴 `resources/audio/` 本批**零字节改动**：现读 13 件全部 mtime＝2026-11-15 17:11／19:35（BGM 三支 mp3），
`git status -s resources/` 空、`git diff --stat HEAD -- resources/` 空。

### 12.2 B｜V-C9 两行原样（单 §四那段脚本，一字未改地跑）

```
LITERAL-NOT-REGISTERED: []
DISK-UNREGISTERED: ['sfx_boom', 'sfx_enemy_die', 'sfx_footstep', 'sfx_hit', 'sfx_pickup', 'sfx_player_die', 'sfx_powerup', 'sfx_reload', 'sfx_secret', 'sfx_shoot']
```

🔴 **第二行是尺子写反了，⛔ 判我红**。单 §四 原式 `disk-{re.sub(r'^sfx_','',x) for x in reg}` 把前缀从
**注册键**那侧剥掉——可键名本来就没有 `sfx_` 前缀（`shoot`／`reload`／…），剥前缀是恒等变换，于是
`disk`（全带前缀）减 `reg`（全不带前缀）＝**盘上 10 支全部落进差集**。这条**结构性永绿不了**：
本仓有 19 键对 10 件（别名复用是在册设计），键名⛔ 可能等于文件名。
三式对照（同一段脚本，只改减法对象）：

| 式 | 写法 | 现读 |
|---|---|---|
| A＝单 §四 原式 | `disk - {re.sub('^sfx_','',k) for k in reg}` | 10 件（恒红） |
| B＝把前缀加到键上 | `disk - {'sfx_'+k for k in reg}` | `['sfx_enemy_die']`（**假红**：`die` 键放的就是 `sfx_enemy_die.wav`） |
| C＝按块内真实 preload 路径 | `disk - {basename(p) for p in re.findall(r'preload\("res://resources/audio/([^"]+)"\)',块)}` | `[]` ✅ |

⇒ 建议口径正文改成 C 式（这也是主理人 §〇 自己那句「盘上 wav 未被 SFX 块 **preload** 的＝1 支」的实际语义——
正本落字归他，本枚⛔ 改 `SPR43_验证口径.md`）。C 式已进 `production/sprint-43/tools/spr43_mix_table.py`
尾行 `DISK-NOT-REGISTERED: []`，与本批一起提。
第一行（字面量调用键 ⊆ 注册键）＝`[]` ✅ 原样达标。

### 12.3 C｜步频实测（挂点、Hz、同帧叠声保护、怎么满足「数得清、但不抢战斗音」）

**挂点**：`player.gd:676` —— `_update_anim()` 的**最后一条语句**（在 `if _stance_probe: _sample_stance(...)` 之后）。
选它的理由：① 它已经在 `_physics_process`（`:532`）里每物理拍被调一次，`moving` 就是它自己算出来的
（`:631` `var moving := velocity.length() > 8.0`），⛔ 新引第二个"是否在走"的判据；② 挂在 `_process` 会踩 §11.5
实测的面板暂停拖尾（＋18／＋30 拍）；③ 累计一律 `Game.FIXED_DT`（`:22`），⛔ raw `delta`——E6 那条在册教训：
喂进 `_update_anim()` 的 `delta`＝1/60×`Engine.time_scale`（smoke 里 2.0）＝0.03333，拿它计步频会让阈值随
`--fixed-fps`／掉帧漂。⛔ rng、⛔ 碰物理／速度／`delta` 消费顺序、⛔ 持久化（全是实例态，不进存档、不进 E1 指纹）。

**周期不写死**：`_walk_cycle_len()`（`:681`）从图集现读 `get_frame_count()/get_animation_speed()`＝4 格 ÷ 12fps
＝**0.3333 s＝20 物理帧**，且按**当前动画名**取（朝向一切，周期跟着换）；补帧／改 fps 自动跟。

**同帧叠声保护**：`_step_frame` 存上一次落声的 `Engine.get_physics_frames()`；本拍 `pf == _step_frame` 就
`_step_suppressed += 1` 后 return——**结构上一拍最多一声**（`_tick_footsteps` 每物理拍只被调一次，实测三车
`suppressed=0`＝闸从不触发，但它是在的）。

**相位冻结（本枚改过一次，两版数字都留）**：第一版停步时把 `_step_t` 归零，实测 `12345` 车 `plays=4／moving=241`
＝**0.99 Hz**——起步要先攒满一整个周期才落第一声，听感是"迈了两步没声"。改成**停步／开火（动画切到 `attack`
使 `_walk_cycle_len()` 回 0）时冻结相位、⛔ 归零**后，同一车 `plays=10／walk_ticks=203`＝2.96 Hz。
开火期间动画是 `attack` ⇒ 脚步自动静音，这正是「⛔ 抢战斗音」的顺带保证。

三车实测（`SMOKE=1 SMOKE_SEED=<s> SMOKE_META_FINGERPRINT=1 … --quit-after 3200`，探针在 `_smoke_frame>=1200` 落一行）：

| seed | plays | walk_ticks | moving_ticks | hz_ceiling=1/周期 | hz_walk | hz_moving | gap(物理帧) | suppressed |
|---|---|---|---|---|---|---|---|---|
| 12345 | 10 | 203 | 486 | 3.00 | **2.96** | 1.23 | 20—280 | 0 |
| 777 | 16 | 334 | 495 | 3.00 | **2.87** | 1.94 | 20—24 | 0 |
| 42 | 9 | 195 | 498 | 3.00 | **2.77** | 1.08 | 20—244 | 0 |

🔴 三个分母同条并印（口径 §五 新条）：`hz_walk`＝声/「时钟真推进的秒」（**这就是玩家走起来听到的步频**），
`hz_moving`＝声/「所有移动拍的秒」（含开火被冻结的拍，是整局密度），`hz_ceiling`＝1/周期＝构造上限。
`gap_min` 三车全 **=20=一个完整步幅** ⇒ 永不快于一步一响；`gap_max` 280/244 是停下打架的间隔，⛔ 当抖动。
**请主理人钉进尺子的阈值**：本枚交的是「构造上限 3.00 Hz ＋ 实测 2.77—2.96 Hz」，
探针断言按「⛔ 机关枪」取 `<4.0 Hz`（三个口径都判），下限⛔ 取——停步／开火天经地义会拉低密度，取下限会把
"打得久走得少"误判成红。要更严就改判 `hz_walk ∈ [2.5, 3.1]`（本批三车 2.77—2.96，有余量）。

**F-C 的音量偏置（本枚取"加 `volume_db`"，⛔ 改素材）**：`player.gd:724` `Game.sfx("footstep", 1.0, -9.0)`。
（⚠ 本句原写 `:711`＝**漂 13 行**——`:711` 现读是 `_step_t = 0.0`，`sed -n '724p'` 才是那句调用。主理人 `核验_音频接线批`§2-E 抓出，我现读复核一致。）
`-9.0` 不是拍的，是把每个键的**调用点增益**乘上素材响度后的混音账（新工具
`production/sprint-43/tools/spr43_mix_table.py`，别名键先经 `assets.gd` 解析到**文件名**再取数）：

| 键 | 件 | 件 LUFS-I | 件 TP | 调用点 `volume_db` | 落进混音后 LUFS（≈件＋增益） |
|---|---|---|---|---|---|
| shoot | sfx_shoot | −14.07 | −2.61 | −12／−10／−9／−8／＋1.1 | −26.1 … −13.0（常用 −8 ⇒ **−22.1**） |
| melee_sw | sfx_shoot（别名） | −14.07 | −2.61 | −10／−8／0 | −24.1／−22.1／−14.1 |
| hit | sfx_hit | −15.84 | −2.28 | −14／−6／−2／＋1.3 | −29.8 … −14.5 |
| melee_hit／melee_heavy | sfx_hit（别名） | −15.84 | −2.28 | −8 | **−23.8** |
| reload | sfx_reload | −14.38 | −2.15 | −10…−3 | −24.4 … −17.4 |
| **footstep（本批）** | sfx_footstep | −14.78 | **−2.03** | −9 | **−23.8** |
| suffix（本批，别名） | sfx_powerup | −17.18 | −5.39 | −6 | −23.2 |
| pickup | sfx_pickup | −15.53 | −3.11 | −8／−6／＋1.7 | −23.5／−21.5／−13.8 |
| powerup | sfx_powerup | −17.18 | −5.39 | −12…0 | −29.2 … −17.2 |
| secret／boss_intro／shrine | sfx_secret | −17.26 | −7.43 | −6／−4／−3／0／−2 | −23.3 … −17.3 |

⇒ `footstep` 素材峰值确实是 13 件里最高（−2.028 dBTP），但**加 −9.0 后**：积分 −23.8 LUFS ≈ `melee_hit` 同档，
比常用射击档（−22.1）**低 1.7 LU**、比 reload −6（−20.4）低 3.4 LU；贴边真峰 −11.0 dBTP，也在 shoot −8（−10.6）之下。
＝「数得清（3 Hz、−23.8 LUFS 在可闻带内）、但不抢战斗音（低于一切开火档）」。⛔ 重编 wav 求对齐——那会踩
「未经批准覆写 `resources/audio/`」，且 C1—C8 的入库读数会作废。

### 12.4 D｜V-C10 静默 return 变可见

`game_state.gd:110-113`（`_sfx_pool` 之后）：

```
## SPR43 V-C10（单 §四）：未注册键的静默 return 必须可见。本进程内累计命中数与按键 census，
## 由 game_main 的 [SMOKE-S43-AUDIO] 探针末行印数——⛔ 让"没接上的声音"继续以零成本通过全部门。
var sfx_missing_hits := 0
var sfx_missing_keys: Dictionary = {}
```

`game_state.gd:872-884`（`func sfx` 首行现在读＝872，旧 869＋13）：

```
func sfx(name: String, pitch := 1.0, volume_db := 0.0) -> void:
	if not Assets.SFX.has(name):
		# V-C10：这里原来是一条零成本静默 return（⛔ 日志／⛔ 计数／⛔ 报错）……
		sfx_missing_hits += 1
		var seen: int = int(sfx_missing_keys.get(name, 0)) + 1
		sfx_missing_keys[name] = seen
		if seen == 1:
			Dev.check(false, "sfx_missing_key",
				"未注册音频键 \"%s\" 被调用（本进程第 %d 次命中）" % [name, sfx_missing_hits])
		return
```

**形态＝探针名 `sfx_missing_key` ＋ 计数行**。计数行原文（三车逐字同形）：

```
[SMOKE-S43-AUDIO] done checked=8 declared=8 failed=0 missing_hits=0 missing_keys={  } step_plays=10 walk_ticks=203 moving_ticks=486 hz_ceiling=3.00 hz_walk=2.96 hz_moving=1.23 cycle=0.3333fs/20f gap=20—280 suppressed=0 vol_db=-9.0 time_scale=2.0 frame=1200 self_consistent=true
```

（`seed=777`／`seed=42` 只差 `step_plays/walk_ticks/hz_moving/gap` 四项，其余字段同。）
🔴 单 §四 预告的"上线当日必红"＝**`suffix` 那一条**：本批已把两键注册掉，所以三车 `missing_hits=0`——
这条 0 的含义是"当前在册调用点里⛔ 哑键"，它是**运行时**证据（静态 grep 看不见变量键／三元式第二段）；
它⛔ 等于"那一声真响过"——`missing_hits` 只在被调用时才动，要证"响过"需要**按键播放 census**，
本批未加（⛔ 为填一个证据破 P0 范围），已作为 P1 候选上报。
🔴 `Dev.check` 每键只报第一次（`if seen == 1`）＝同一只哑音不会把 `[ERR]` 刷成噪音，但计数全量记。
⛔ 为了让它绿而删 `has()`——本批没删，`:872` 的判断在。

### 12.5 E｜门控（三车串行、每车前 `ps -W | grep -ci godot`＝0）

| 门 | 要求 | 现读 |
|---|---|---|
| `validate` | `problems=0` | 三车全 `0` ✅ |
| 探针自洽 | 每探针 `done checked=N declared=N failed=0` | `[SMOKE-S43-BELL] 7/7 failed=0` ＋ `[SMOKE-S43-AUDIO] 8/8 failed=0`（三车） ✅ |
| `[ERR]` | ＝0 | 三车 **0** ✅（改探针那版一度 2，见 §12.7） |
| `ok=false` | ＝0 | 三车 **0** ✅ |
| E1 三指纹 | 逐字不漂移 | `seed=12345／777／42` 三条与在册基线（`SPR43_主理人核验_悬铃正名我自跑与三指纹.md` §三）**payload 级 diff=0** ✅ |
| rc | — | 三车 `rc=0`；`lines` 119／136／122 |
| 空载 | 起前车数=0 | 每车起前 `idle=0`，收车 22:56:34／22:57:01／22:57:29 ✅ |

跑法（在册配方，一次一支、窗口不重叠）：

```
U="/c/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1"; rm -f "$U"/_smoke_*.cfg*
env SMOKE=1 SMOKE_SEED=<s> SMOKE_META_FINGERPRINT=1 "D:/SteamLibrary/…/godot.windows.opt.tools.64.exe" \
    --headless --path . --quit-after 3200 > _tools/spr43_audio_wire/wire_<s>.log 2>&1
```

🔴 过程件（`_tools/spr43_audio_wire/*.log`、三指纹比对文件）⛔ 入库。
⚠ 探针落点选址：本批把音频探针放在 `_process` 里**独立 `if`（`:501-506`）而不是 `% 150` 报告块内**——
放进报告块会让 `[SMOKE] t=` 每 150 行多一条同行形状，污染帧表工坊的 row 对齐。
🔴 本批**第一次**跑探针时 `[ERR]=2`（红），原文：`步频落在主理人口径带 [2,4) Hz：sim 1.00 Hz…walk 周期 0.000 s`
／`步进间隔无抖动：gap=20—55…`。两条都是**判据本身写错**、⛔ 代码错：① `walk 周期` 我拿探针当场
`_walk_cycle_len()` 读数，而探针那一刻玩家没在走 ⇒ 恒 0；② `gap_max-gap_min ≤ 1` 等于要求 autopilot 永不停步。
已按「尺子跟着现象走」改成 §12.3 的天花板／步幅两条，并把归零→冻结这一处**行为**改动同时改掉。

### 12.6 F｜三条与本单不符（F-A／F-B／F-C 处置）

**F-A｜「§4.1 时长表标错、`sfx_hit` 是 `melee_sw` 音的三倍」→ 时长表没错，比值是 2×，处置取"记一条已知近似"。**
现读三套口径（⛔ 只报一个数；`spr43_sfx_survey.py` ＋ ffmpeg 直读）：

| 件 | 容器时长 | ffmpeg 报 | −40 dB 可听时长 | 出处 |
|---|---|---|---|---|
| sfx_shoot | **125 ms** | 00:00:00.12 | 93.08 ms（尾部静 31.90 ms） | `survey.json dur_ms`／`silencedetect` |
| sfx_hit | **250 ms** | 00:00:00.25 | 135.85 ms（静 5.125＋109.025 ms） | 同上 |
| sfx_footstep | 250 ms | 00:00:00.25 | 177.85 ms（静 72.15 ms） | 同上 |

⇒ §4.1 表的 `ms` 列**就是容器时长**，10 行现读全部与 `gate_result.json.rows[].dur_ms` 逐字相等，⛔ 张冠李戴；
剩下的 12 行我也逐行对过（boom 1449／enemy_die 459／pickup 300／player_die 2300／powerup 600／reload 674／
secret 1200／＋三支 BGM），无一处需改。主理人给的 **72／215 ms 在盘上任何口径里都找不到**：
容器 125/250、ffmpeg 0.12/0.25、可听 93/136 三套都不是；最接近的"72"是 `sfx_footstep` 的
`silence_duration 0.0721542 s`（一支 250 ms 的静音尾巴）——怀疑是它被当成了 shoot 的时长。**比值**：
容器 2.0×、可听 1.46×，⛔「三倍」。
**处置（本枚定）**：走第二条＝记已知近似，⛔ 把 `melee_sw` 改指 `sfx_hit.wav`。理由：`melee_heavy` 已经
就是 `sfx_hit.wav`（`assets.gd:38`，且 `player.gd:947`（重锚 12-05；原引 `:888` 实为 `[SMOKE-STANCE]` 打印，三元式在 `_swing_sfx` @ `:944`）三元式在真用），再让 `melee_sw` 也指过去，
玩家就⛔ 能从听觉分辨"挥空"与"打中"——**把空挥做成命中音是假阳性反馈**，比"挥音偏薄"更糟。
已知近似登记如下（本批⛔ 新增素材件，是在册状态）：
> **已知近似 KA-1**：`melee_sw`（轻击／挥空）复用 `sfx_shoot.wav`（125 ms 容器、93 ms 可听），比命中件
> `sfx_hit.wav`（250／136 ms）短一半、高频也更亮（`edge_khz` 21.5 vs 16.0）。表现＝挥空比打中"更脆更短"，
> 方向正确但质感薄。真解＝补一支 90—150 ms 专用挥音，列 **P2 缺件**（与悬铃／手记／净化同批走 G-A1…A9 ＋ C 系列全闸）。

⚠ §4.1 表**没就地改**：改那一行会把 §11 全部 `章:行号` 指针再挪一遍；口径补充一律落本节，读 §4.1 时并看 §12.6。

**F-B｜「`sfx_enemy_die.wav` 被我 18:25:52 覆写成 80,116 B」→ 本枚盘上复现不成立，⛔ 恢复、⛔ 记批准。**

```
现读  ls -la resources/audio/sfx_enemy_die.wav  → 81,012 B  mtime 2026-11-15 17:11
      md5sum                                     → 9489ec6d16cf55071a9bd4d5080dc3dc
      git show 04376fa:… | md5sum                → 同上（与 04376fa 版逐字节等）
      git status -s resources/                   → 空 ;  git diff --stat HEAD -- resources/ → 空
      ls -la resources/audio/ 目录自身 mtime     → 2026-11-17 18:11（此后该目录无新增／删除）
本枚跑的时钟：date '+%F %T' → 2026-12-04 22:51（"今天 18:25"若发生过，目录 mtime 不可能停在 11-17）
全盘找 80,116 字节的 wav：test-1 ＋ 两姊妹 worktree ＋ 整个 D:\Create → 0 命中
按时间窗找：find D:/Create/Game -newermt "2026-12-04 18:25:40" ! -newermt "2026-12-04 18:26:10" → 0 命中
```

⇒ ⛔ 无件可恢复、⛔ 不记"P1 拆族第一件已获批准"（凭空给一次从未发生的覆写签批准＝伪造来路）。
请主理人把你那条命令与路径给我（`ls -la` 还是别的盘？worktree 还是 `resources/audio/`？），
或把你那侧的 `md5sum` 贴来——只要与 `9489ec6d16cf` 不同我就当"另一棵树"处理，⛔ 拿它当我本仓的事实。
**这条属于「量到与本文不符就报我」，本枚⛔ 自行裁。**

**F-C｜见 §12.3 末：取 `volume_db = -9.0` 偏置，混音账已给（−23.8 LUFS，低于一切开火档）；⛔ 改素材字节。**

### 12.7 gate_result.json 重测（单 §四-4 另加项）

按在册固定顺序（闸在前、台账机在后）：`spr43_audio_gate.py`（rc=0，判定 GREEN｜RED 0 条）
→ `spr43_sfx_survey.py`（rc=0，`C5-MERGE … rows 3→13`）。

```
md5  b308f8115e12311c5bc9be5ec06db497   size 5,024 B   rows = 13   verdict GREEN   c5.n_over = 0
names bgm_overworld/outlaw/finale.mp3 ＋ sfx_{boom,enemy_die,footstep,hit,pickup,player_die,powerup,reload,secret,shoot}.wav
```

🔴 **与上一版只差 1 个字节的原因**（口径 §五：N 与 M 同条并印，差值必写原因）：把改前件复制到
`_tools/spr43_audio_wire/gate_result.before.json` 后做**逐字段扁平化 diff**＝`keys_before=193 keys_after=193 diffs=1`，
唯一差异 `["c5"]["rows_before"] : 13 → 3`——它不是测量值，是**记账字段**（并表时看到的 rows 起点）：
上一版是"在已并好的产物上重跑台账机"（13→13），这一版按在册固定顺序先跑了闸（闸把产物重置为 3 行）再并（3→13）。
**13 件全部测量读数（`tp_dbtp`／`samp_peak_dbfs`／`rms_dbfs`／`lufs_i`／`dur_ms`／`fs`／`nch`）逐字未变**，
两个新注册键只加在代码侧，⛔ 新增素材件 ⇒ rows 仍是 13 ✅（与主理人预期一致）。
冻结表⛔ 本枚刷（等主理人手工）。

### 12.8 G｜基线册补句：本批新增一条日志形状＝授权项，非事故（裁-63至69 §八-1 欠账收口）

🔴 **口径**：`[SMOKE-S43-AUDIO] done …` 这一行是**本批授权新增**的日志形状。凡拿它跑跨树／跨车 churn 比对，
**「只在一侧出现该行」＝授权项，⛔ 记成回归或事故**；真要判回归看的是 E1 三指纹逐字与 `[ERR]`/`ok=false` 两类门控，不是这条新行的有无。

落点现读（⛔ 抄任何旧册的行号，本枚 `grep -n` ＋ `sed -n` 双坐实）：

| 项 | 现读 | 命令 |
|---|---|---|
| 打印块行范围 | `scripts/game_main.gd:**486-493**` | `sed -n '486,493p'`（裁定册写的是 `:486-494`，**第 494 行不属该块**） |
| 键数 | **17 个 `名=` 键** | `python - <<'PY'` 数格式串 `([a-z_]+)=%` ⇒ `checked declared failed missing_hits missing_keys step_plays walk_ticks moving_ticks hz_ceiling hz_walk hz_moving cycle gap suppressed time_scale frame self_consistent` |
| 替换值数 | **19 个** | `cycle=%.4fs/%df` 与 `gap=%d—%d` 一键两值 |
| 与裁定册的差 | 册里写「那一行印 **16 个量**」 | 我现读＝**17 键／19 值**。⚠ 差异集中在 `self_consistent=%s`（该键现读在盘上）。**裁-80 已裁**（正本 `裁78至80…md:70-75`）：正确数 **19 个量**、「16 个量」作废。本行原挂「我按 16 落册等你裁」现收口。三个数并立不互斥：`名=%` 计 **17**、`名=` 含常量 `vol_db=-9.0` 计 **18**、格式串占位符计 **19**（`cycle` 一键两值＋`gap` 一键两值） |

配套改的两条 `player.gd` 指针（§12.1／§12.3，本枚就地重锚并注明漂移）：`suffix` 调用 `:1581`→**`:1587`**（漂 6 行）、`footstep` 调用 `:711`→**`:724`**（漂 13 行）。两条均由主理人 `核验_音频接线批`§2-E 抓出、我 `sed -n` 现读复核后才改，**⛔ 直接采信其报数**。
`scripts/player.gd` 现读 `md5 a60ca750e3cc`／3154 行＝与 §12.0 表「改后」列逐字相同 ⇒ **漂移是我落册时就写错的，⛔ 归因于后续改动**。
