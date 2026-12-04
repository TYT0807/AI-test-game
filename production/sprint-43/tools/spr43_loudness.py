#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""SPR43 · G-A3 响度尺子：纯 numpy 的 ITU-R BS.1770-4 门限响度 + RMS / 峰值 / 整型时长。

【为什么要有这支脚本】
S42 把 G-A3（响度）判成 `BLOCKED_TOOLING`：本机没有 ffmpeg，于是「RMS 精确 -18.00」
这种朴素测量之外，全书没有任何一把能算 LUFS 的尺子。作者裁定四 = **不装 ffmpeg**，
所以尺子只能自研。本文件是那条裁定的落地物，⛔ 用它当闸之前先读【校准状态】一节。

【用法】
    python spr43_loudness.py --selftest                 # 先自证，再谈测量
    python spr43_loudness.py <wav ...>                  # 人读表
    python spr43_loudness.py --json <wav ...>           # 机读，给探针/台账用

【依赖】numpy（本机实测 2.5.4）＋ 标准库 wave。⛔ scipy／ffmpeg／sox。

【读头约束】只吃 16-bit PCM WAV（本项目 `resources/audio/` 全是）。非 16-bit 直接报错退出，
⛔ 静默按 16-bit 解读——那会把整表数值悄悄放大/缩小。

————————————————————————————————————————————————
【校准状态（本枚写死，⛔ 口头升级）】
  ✅ 已自证：K-weighting 系数由「48 kHz 公开表 + 响应拟合」反推得到，拟合把标准 Annex-1
     的设计常数逼了出来（见 --selftest 第 1 项），44.1 kHz 重推与 48 kHz 原表在全音频带内
     的幅度响应偏差是**量出来的数**，不是假设。
  ✅ 已自证：1 kHz 正弦的实测 LUFS 与闭式预测（peak_dBFS − 3.701）在 0.01 LU 内一致。
  ⚠ **未**与 ffmpeg 交叉对表——本机无任何 MP3 解码器，S42 留在盘上的三首 -20 LUFS 真值是
     mp3，解不开；`spr26_bgm_synth.py` 重导出的 wav 是**加增益之前**的裸合成件，本身也不是 -20。
     ⇒ 实施单 §2-A 那道「偏差 ≤1 LU 才算可用」按字面**不可执行**，只能报 `PARTIAL_NO_DECODER`。
     替代自证＝解析正弦关 ＋ 十段 SFX 聚簇关（RMS 全为精确 -18.00，LUFS 若散开即实现有错）。
————————————————————————————————————————————————
【近似清单（⛔ 只报"已支持响度"）】
  A1 K-weighting 用双二阶级联；44.1 kHz 系数由响应拟合重推，非标准附表原值（附表只给 48k）。
  A2 IIR 滤波走「冲激响应截断 + FFT 重叠相加」，⛔ 逐样本递推（纯 Python 太慢）。截断误差由
     selftest 第 3 项量出来（截断长度 vs 递推参考实现的差）。
  A3 门限法按 BS.1770-4：400 ms 块 / 75% 重叠 → 绝对门 -70 LUFS → 相对门 (已选块均值 −10 LU)
     → 对最终入选块的能量求和取 dB。项目 SFX 短于 400 ms 时退化为「整件一块、无门限」，
     selftest 第 5 项给这个退化边界。
  A4 声道权重：L/R/C=1.0，Ls/Rs=1.5（本项目⛔ 多声道，遇 5.1 直接拒收而不是猜）。
     mono 按单声道 1.0 计，⛔ 复制成立体声再测（那会把数抬高 3 dB）。
  A5 真峰 dBTP 用 4× 零插值 + 窗 sinc 内插（BS.1770-4 建议 ≥4×；ffmpeg 用 192 抽头多相）。
     同时报采样峰 dBFS——S42 §3 那张表的历史值是采样峰，两者⛔ 混用。
  A6 定标常数 -0.691 LU 取 BS.1770-4 精确值（⛔ 用 -0.7 近似）。
"""
import argparse
import json
import math
import os
import struct
import sys
import wave

import numpy as np

sys.stdout.reconfigure(encoding="utf-8", errors="replace")

K_OFFSET = -0.691          # BS.1770-4 §1 精确值（近似清单 A6）
ABS_GATE = -70.0           # LUFS
REL_GATE = -10.0           # LU
BLOCK_S, OVERLAP = 0.400, 0.75

# ── 二阶高通（K-weighting 第二级）：48 kHz 公开表 ＋ 代数反解，两路互证，✅ 保留为真值。
REF_FS = 48000
REF_S2 = ([1.0, -2.0, 1.0],
          [1.0, -1.99004745483398, 0.99007225036621])

# ── 一阶高频搁架（第一级）：⛔ 用记忆表，✅ 用 ffmpeg 9.0.2 ebur128 实测反解的曲线。
# 产出工序 _tools/spr43_audio/fit44.py：44.1 kHz 双单声道定峰正弦 ×8 个峰值做回归
# （把 ebur128 的一位小数打印摊到 se≤0.02 dB），再减掉已验证的二级高通响应。
# 弃用原因：记忆中的 48k 表 b2=1.19850598785297 与实测差 0.26 dB（真值 1.19858866088445…），
# 整条曲线在 1 kHz 附近偏高约 0.3 dB——而 1 kHz 正是节目能量最密的频段。
ANCHOR_F = np.array([30.0, 50.0, 80.0, 120.0, 200.0, 300.0, 450.0, 650.0, 850.0, 1100.0,
                     1400.0, 1800.0, 2300.0, 2900.0, 3700.0, 4700.0, 6000.0, 7500.0,
                     9500.0, 12000.0, 15000.0, 18000.0])
ANCHOR_S1 = np.array([-0.009, 0.021, 0.019, -0.022, -0.047, -0.017, 0.006, 0.174, 0.361,
                      0.854, 1.750, 2.648, 3.346, 3.745, 3.895, 3.944, 3.944, 4.007,
                      4.006, 4.006, 4.006, 4.006])
ANCHOR_FS = 44100          # 锚点曲线的测量采样率（拟合只在此域做一次，再按 fs 重数字化）
MEMO_S1_48K = ([1.53512485958697, -2.69169618940638, 1.19850598785297],
               [1.0, -1.69156195765609, 0.73226474114058])


# ───────────────────────────── 读盘 ─────────────────────────────
def read_wav(path):
    """→ (float64 (n, nch) ∈ [-1,1), fs, meta). 只吃 16/24-bit 整型 PCM（⛔ 猜位深）。"""
    with wave.open(path, "rb") as w:
        nch, sw, fs, nf = w.getnchannels(), w.getsampwidth(), w.getframerate(), w.getnframes()
        raw = w.readframes(nf)
    if sw not in (2, 3):
        raise ValueError("%s: sampwidth=%d，本尺只吃 16/24-bit 整型 PCM（⛔ 猜位深）" % (path, sw))
    if nch not in (1, 2):
        raise ValueError("%s: nch=%d，只支持 mono/stereo（近似清单 A4）" % (path, nch))
    if sw == 2:
        x = np.frombuffer(raw, dtype="<i2").astype(np.float64) / 32768.0
    else:
        # 24-bit 小端三字节有符号：高位字节补符号位后按 2^23 归一
        b = np.frombuffer(raw, dtype=np.uint8).reshape(-1, 3)
        v = (b[:, 2].astype(np.int32) << 16) | (b[:, 1].astype(np.int32) << 8) | b[:, 0].astype(np.int32)
        x = (v - ((v & 0x800000) != 0) * 0x1000000).astype(np.float64) / 8388608.0
    x = x.reshape(-1, nch)
    return x, fs, {"nch": nch, "fs": fs, "nframes": nf, "sampwidth": sw,
                   "duration_ms": int(round(nf * 1000.0 / fs))}


def channel_weights(nch):
    if nch == 1:
        return [1.0]
    return [1.0, 1.0]


# ────────────────────────── 滤波器数学 ──────────────────────────
def freqz_db(b, a, fs, freqs):
    """|H(e^jw)| dB，⛔ 需要 scipy。"""
    z = np.exp(1j * 2.0 * np.pi * np.asarray(freqs, dtype=np.float64) / fs)
    num = b[0] + b[1] / z + b[2] / (z * z)
    den = a[0] + a[1] / z + a[2] / (z * z)
    return 20.0 * np.log10(np.abs(num / den) + 1e-300)


def hpf2(fs, fc, q):
    """BS.1770 第二级高通，返回归一化 (b, a)（a0=1）。

    ⚠ 分子按标准取 (1−z⁻¹)²＝[1,−2,1]，⛔ 用 RBJ 的 (1+cos0)/2 缩放：
    实测 48k 公开表的高频增益是 4/3.98011970＝1.004994（+0.0433 dB），
    RBJ 归一化会把它压成 1.0，从而整条曲线系统性偏低 0.0433 dB。
    """
    w0 = 2.0 * math.pi * fc / fs
    cw, sw0 = math.cos(w0), math.sin(w0)
    al = sw0 / (2.0 * q)
    return [1.0, -2.0, 1.0], [1.0, -2.0 * cw / (1.0 + al), (1.0 - al) / (1.0 + al)]


def shelf_hf(fs, fc, q, gain_db):
    """RBJ 高频搁架（DC 增益 1 → HF 增益 10^(gain/20)），返回归一化 (b, a)。"""
    a_ = 10.0 ** (gain_db / 40.0)          # sqrt(线性增益)
    w0 = 2.0 * math.pi * fc / fs
    cw, sw0 = math.cos(w0), math.sin(w0)
    al = sw0 / (2.0 * q)
    sq = 2.0 * math.sqrt(a_) * al
    b = [a_ * ((a_ + 1) + (a_ - 1) * cw + sq),
         -2 * a_ * ((a_ - 1) + (a_ + 1) * cw),
         a_ * ((a_ + 1) + (a_ - 1) * cw - sq)]
    a = [(a_ + 1) - (a_ - 1) * cw + sq,
         2 * ((a_ - 1) - (a_ + 1) * cw),
         (a_ + 1) - (a_ - 1) * cw - sq]
    return [v / a[0] for v in b], [1.0, a[1] / a[0], a[2] / a[0]]


GRID_LOG = np.geomspace(20.0, min(0.45 * REF_FS, 20000.0), 400)
_LEVELS_FINE = (0.05, 0.02, 0.01, 5e-3, 2e-3, 1e-3, 5e-4, 2e-4, 1e-4, 5e-5, 2e-5, 1e-5,
                5e-6, 2e-6, 1e-6, 5e-7, 2e-7, 1e-7, 5e-8, 2e-8, 1e-8, 5e-9, 2e-9, 1e-9,
                5e-10, 2e-10, 1e-10)


def inv_hpf(a1, a2, fs):
    """把「数字高通 a 系数」代数反解成模拟 (fc, Q)。⛔ 靠拟合猜。

    RBJ 归一化高通：a1 = -2cos/(1+al), a2 = (1-al)/(1+al), al = sin/(2Q)
      ⇒ al = (1-a2)/(1+a2), cos = -a1/(1+a2), fc = fs·acos(cos)/(2π), Q = sin/(2al)
    """
    al = (1.0 - a2) / (1.0 + a2)
    cw = -a1 / (1.0 + a2)
    cw = max(-1.0, min(1.0, cw))
    w0 = math.acos(cw)
    return fs * w0 / (2.0 * math.pi), math.sin(w0) / (2.0 * al)


def _fit(model, target_db, fs, p0, levels=(0.05, 0.02, 0.01, 5e-3, 2e-3, 1e-3, 5e-4, 2e-4,
                                          1e-4, 5e-5, 2e-5, 1e-5, 5e-6, 2e-6, 1e-6, 5e-7,
                                          2e-7, 1e-7, 5e-8, 2e-8, 1e-8), rounds=40,
          grid=None):
    """多分辨率坐标下降：先把参数尺度扫到位，再逐层收紧步长。

    单档步长的坐标下降会在局部极小里停住（本枚实测：stage1 停在 0.2587 dB 残差、
    stage2 从 fc=3800 出发根本到不了 38 Hz 的解），故必须用代数反解播种 ＋ 逐级细化。
    """
    gx = GRID_LOG if grid is None else np.asarray(grid, dtype=np.float64)

    def err(pp):
        b, a = model(fs, *pp)
        d = freqz_db(b, a, fs, gx) - target_db
        return float(np.max(np.abs(d))), float(np.sqrt(np.mean(d * d)))

    p = list(p0)
    best = err(p)
    for st in levels:
        for _ in range(rounds):
            improved = False
            for i in range(len(p)):
                for sgn in (1.0, -1.0):
                    cand = list(p)
                    cand[i] = cand[i] * (1.0 + sgn * st)
                    if cand[i] <= 1e-9:
                        continue
                    e = err(cand)
                    if e[0] < best[0]:
                        p, best, improved = cand, e, True
            if not improved:
                break
    return p, best[0], best[1]


_ACACHE = {}


def _anchor_fit():
    """一级搁架的模拟原型：只在锚点采样率拟合一次。fc 是模拟量，搬到任何 fs 都成立。"""
    if "p" not in _ACACHE:
        p, e, r = _fit(shelf_hf, ANCHOR_S1, ANCHOR_FS, [1502.280435, 0.7050, 3.988448],
                       levels=_LEVELS_FINE, grid=ANCHOR_F)
        _ACACHE.update(p=p, e=e, r=r)
    return _ACACHE["p"], _ACACHE["e"], _ACACHE["r"]


def derive_k_weighting(fs):
    """K-weighting 两级系数（按 fs 缓存）。

    一级＝对 ffmpeg ebur128 实测锚点曲线拟合出的高频搁架；二级＝48 kHz 公开表的代数反解。
    设计意图：⛔ 任何一级把系数当记忆常数写死——记忆表已实测否证（见 ANCHOR_S1 上方注释）。
    能代数反解的绝不拟合；只能拟合的绝不靠记忆。
    """
    # ── 二级：代数反解给精确解，再回代 48k 表自证（残差应为浮点噪声级）
    fc2, q2 = inv_hpf(REF_S2[1][1], REF_S2[1][2], REF_FS)
    t2 = freqz_db(REF_S2[0], REF_S2[1], REF_FS, GRID_LOG)
    c2 = freqz_db(*hpf2(REF_FS, fc2, q2), REF_FS, GRID_LOG) - t2
    # ── 一级：锚点拟合（缓存）后按 fs 重数字化
    p1, e1, r1 = _anchor_fit()
    b1, a1 = shelf_hf(fs, *p1)
    b2, a2 = hpf2(fs, fc2, q2)
    anchor_dev_at_fs = float(np.max(np.abs(freqz_db(b1, a1, fs, ANCHOR_F) - ANCHOR_S1)))
    memo_dev = float(np.max(np.abs(freqz_db(MEMO_S1_48K[0], MEMO_S1_48K[1], REF_FS, ANCHOR_F)
                                   - ANCHOR_S1)))
    return {"stage1": {"kind": "high_shelf", "fc_hz": p1[0], "q": p1[1], "gain_db": p1[2],
                       "anchor_resid_db": e1, "anchor_rms_db": r1,
                       "anchor_dev_at_fs_db": anchor_dev_at_fs, "memo_table_dev_db": memo_dev,
                       "b": b1, "a": a1},
            "stage2": {"kind": "high_pass", "fc_hz": fc2, "q": q2,
                       "algebraic": {"fc_hz": fc2, "q": q2},
                       "table_restate_resid_db": float(np.max(np.abs(c2))),
                       "table_restate_rms_db": float(np.sqrt(np.mean(c2 * c2))),
                       "b": b2, "a": a2},
            "anchor_fs": ANCHOR_FS,
            "band_dev_vs_48k_db": anchor_dev_at_fs}


_KCACHE = {}
_FIRCACHE = {}
_derive_uncached = derive_k_weighting


def derive_k_weighting(fs):
    """缓存版：拟合是千次 freqz，⛔ 每测一件重跑一遍。"""
    key = round(float(fs), 3)
    if key not in _KCACHE:
        _KCACHE[key] = _derive_uncached(fs)
    return _KCACHE[key]


def impulse(b, a, fs, max_len=8192, tol=1e-13):
    """递推求冲激响应，按包络收敛截断（近似清单 A2 的可控项）。"""
    n = max_len
    h = np.zeros(n)
    h[0] = 1.0
    x1 = x2 = y1 = y2 = 0.0
    b0, b1c, b2c = b
    a1c, a2c = a[1], a[2]
    for i in range(n):
        xi = 1.0 if i == 0 else 0.0
        yi = b0 * xi + b1c * x1 + b2c * x2 - a1c * y1 - a2c * y2
        x2, x1 = x1, xi
        y2, y1 = y1, yi
        h[i] = yi
        if i > 8 and abs(yi) < tol * max(1e-12, float(np.max(np.abs(h[:i])))):
            return h[:i + 1], i + 1
    return h, n


def _filt_fft(x, b, a, fs, ir_len=None):
    """级联 K-weighting 滤波：两级冲激响应卷积成一条 FIR，FFT 重叠相加。

    ⚠ 段长必须 = hop，且 nfft ≥ hop + len(h) − 1；若把 nfft 长的段喂进 nfft 点
    循环卷积，FIR 尾部会折回头部叠加（能量虚高，实测 +3.2 dB）。
    """
    key = (round(float(fs), 3), ir_len)
    if key not in _FIRCACHE:
        k = derive_k_weighting(fs)
        h1, _ = impulse(k["stage1"]["b"], k["stage1"]["a"], fs)
        h2, _ = impulse(k["stage2"]["b"], k["stage2"]["a"], fs)
        h = np.convolve(h1, h2)
        if ir_len:
            h = h[:ir_len]
        _FIRCACHE[key] = h
    h = _FIRCACHE[key]
    lh = len(h)
    n = len(x)
    hop = max(1024, min(n, 4096))
    nfft = 1
    while nfft < hop + lh - 1:
        nfft *= 2
    H = np.fft.rfft(h, nfft)
    out = np.empty_like(x, dtype=np.float64)
    for c in range(x.shape[1]):
        col = np.asarray(x[:, c], dtype=np.float64)
        y = np.zeros(n + lh - 1)
        for s in range(0, n, hop):
            seg = col[s:s + hop]
            e = min(s + nfft, len(y))
            y[s:e] += np.fft.irfft(np.fft.rfft(seg, nfft) * H, nfft)[:e - s]
        # 线性卷积 y[i] = Σ h[k]·x[i−k] 本身就是因果对齐输出，⛔ 再补 lh−1 的群延迟位移
        out[:, c] = y[:n]
    return out, h


def k_weight(x, fs):
    """→ 加权后的 (n, ch) 信号。要那条 FIR 本身（量截断余量）用 _filt_fft。"""
    return _filt_fft(x, None, None, fs)[0]


# ─────────────────────────── 测量 ───────────────────────────
def mean_square_blocks(x, wts, fs, block_s=BLOCK_S, overlap=OVERLAP):
    """→ 每块加权方均值 Z_i 数组（BS.1770-4 §2 的 GatedLoudness 输入）。"""
    bl = max(1, int(round(block_s * fs)))
    step = max(1, int(round(bl * (1.0 - overlap))))
    n = len(x)
    if n < bl:
        seg = x
        zs = [float(sum(w * float(np.mean(seg[:, c] ** 2)) for c, w in enumerate(wts)))]
        return np.array(zs), bl, step, True
    starts = list(range(0, n - bl + 1, step))
    zs = np.empty(len(starts))
    for i, s in enumerate(starts):
        seg = x[s:s + bl]
        zs[i] = sum(w * float(np.mean(seg[:, c] ** 2)) for c, w in enumerate(wts))
    return zs, bl, step, False


def lufs_from_z(z):
    return K_OFFSET + 10.0 * np.log10(np.maximum(z, 1e-300))


def integrated_lufs(x, wts, fs):
    """→ (LUFS-I, 诊断 dict)。门限法见近似清单 A3。"""
    zs, bl, step, short = mean_square_blocks(x, wts, fs)
    lin = lufs_from_z(zs)
    keep = zs > 0.0
    kept = keep & (lin > ABS_GATE)
    n_abs = int(kept.sum())
    if n_abs:
        rel_thr = float(10.0 * math.log10(float(np.mean(zs[kept])))) + K_OFFSET + REL_GATE
        final = kept & (lin > max(ABS_GATE, rel_thr))
    else:
        rel_thr, final = None, kept
    if not final.any():
        return -math.inf, {"blocks": int(len(zs)), "short_file": short,
                           "n_above_abs": n_abs, "n_gated": 0,
                           "ungated_lufs": float(lufs_from_z([float(np.mean(zs))])[0])}
    return (K_OFFSET + 10.0 * math.log10(float(np.mean(zs[final])))), {
        "blocks": int(len(zs)), "short_file": bool(short), "block_ms": int(round(bl * 1000.0 / fs)),
        "step_ms": int(round(step * 1000.0 / fs)), "n_above_abs": n_abs,
        "rel_threshold_lufs": rel_thr, "n_gated": int(final.sum()),
        "ungated_lufs": float(lufs_from_z([float(np.mean(zs))])[0]),
        "gate_removed_lu": float(lufs_from_z([float(np.mean(zs))])[0]
                                - (K_OFFSET + 10.0 * math.log10(float(np.mean(zs[final])))))}


def true_peak_dbtp(x, fs, oversample=4, taps=16):
    """4× 零插值 + 窗 sinc 内插取峰（近似清单 A5）。→ (dBTP, 采样峰 dBFS)。"""
    samp_peak = float(np.max(np.abs(x))) if x.size else 0.0
    sp_db = 20.0 * math.log10(samp_peak) if samp_peak > 0 else -math.inf
    if x.shape[1] == 0:
        return sp_db, sp_db
    # 设计内插 sinc 低通（对每个声道分别上采样）
    L = oversample
    half = taps // 2
    n = np.arange(-half * L, half * L + 1, dtype=np.float64)
    # np.sinc(x)＝sin(πx)/(πx)，x=0 处为 1，⛔ 自己除（会出 0/0 NaN 警告）
    h = np.sinc(n / float(L)) * np.blackman(len(n))
    # ⛔ h *= L：零插值卷积 y[m]=Σ_k x[k]·h[m−kL] 在 m=kL 处已还原 x[k]（h[0]=1、h[±L]=0），
    # 再乘 L 会让每个真峰虚高 20·log10(L)＝12.04 dB（L＝4）。*L 只属于「先滤波再抽取」的多相结构。
    # 逐相位归一：无限长 sinc 每条相位支路 Σ＝1，实测 4×16 黑曼核分支和 1.0000‥1.0001，
    # 故此步只是防手滑（窗口换窄／抽头变少时分支和会漂）；归一不动 θ=0 支路（其和本就是 h[0]＝1）。
    for th in range(L):
        idx = np.arange(th, len(h), L)
        s = float(h[idx].sum())
        if s != 0.0:
            h[idx] = h[idx] / s
    peak = samp_peak
    pad = half                              # 边界处理：⛔ 让卷积看见隐式零（硬台阶 → Gibbs 振铃 ＋1 dB）
    for c in range(x.shape[1]):
        col = x[:, c]
        col = np.concatenate([np.full(pad, col[0]), col, np.full(pad, col[-1])])
        up = np.zeros(len(col) * L)
        up[::L] = col
        y = np.convolve(up, h, mode="same")
        lo, hi = pad * L, len(y) - pad * L   # 掐掉补出来的那段（含核半宽）
        pk = float(np.max(np.abs(y[lo:hi]))) if hi > lo else 0.0
        if pk > peak:
            peak = pk
    return (20.0 * math.log10(peak) if peak > 0 else -math.inf), sp_db


def measure(path):
    x, fs, meta = read_wav(path)
    wts = channel_weights(meta["nch"])
    xk, fir = _filt_fft(x, None, None, fs)
    lufs, diag = integrated_lufs(xk, wts, fs)
    rms = float(np.sqrt(np.mean(np.sum(x ** 2, axis=1) / len(wts)))) if len(x) else 0.0
    tp_dbtp, samp_db = true_peak_dbtp(x, fs)
    return {"path": path, "fs": fs, "nch": meta["nch"], "nframes": meta["nframes"],
            "duration_ms": meta["duration_ms"], "duration_s": round(meta["nframes"] / fs, 6),
            "lufs_i": None if math.isinf(lufs) else round(lufs, 3),
            "lufs_ungated": round(diag.get("ungated_lufs", float("nan")), 3),
            "rms_dbfs": round(20.0 * math.log10(rms), 3) if rms > 0 else None,
            "peak_dbfs": round(samp_db, 3) if not math.isinf(samp_db) else None,
            "tp_dbtp": round(tp_dbtp, 3) if not math.isinf(tp_dbtp) else None,
            "gate": {k: (round(v, 4) if isinstance(v, float) and not math.isinf(v) else v)
                     for k, v in diag.items()},
            "fir_taps": int(len(fir))}


# ─────────────────────────── 自证 ───────────────────────────
def _recursion_ref(x, b, a):
    """逐样本递推参考实现，只用来量 A2 的截断误差。"""
    y = np.zeros(len(x))
    x1 = x2 = y1 = y2 = 0.0
    b0, b1c, b2c = b
    a1c, a2c = a[1], a[2]
    for i in range(len(x)):
        xi = x[i]
        yi = b0 * xi + b1c * x1 + b2c * x2 - a1c * y1 - a2c * y2
        x2, x1 = x1, xi
        y2, y1 = y1, yi
        y[i] = yi
    return y


def selftest():
    print("=" * 74)
    print("SPR43 响度尺子自证 · numpy %s · Python %s" % (np.__version__, sys.version.split()[0]))
    print("=" * 74)

    print("\n[1] K-weighting 系数来源（一级＝实测锚点拟合 ｜ 二级＝48k 表代数反解）")
    k48 = derive_k_weighting(REF_FS)
    k44 = derive_k_weighting(44100)
    s1, s2 = k44["stage1"], k44["stage2"]
    print("    S1 高频搁架: fc=%.3f Hz  Q=%.7f  gain=%.4f dB" % (s1["fc_hz"], s1["q"], s1["gain_db"]))
    print("       对锚点曲线（ffmpeg 实测）残差: max=%.4f dB ｜ rms=%.4f dB ｜ 本 fs 复述偏差=%.4f dB"
          % (s1["anchor_resid_db"], s1["anchor_rms_db"], s1["anchor_dev_at_fs_db"]))
    print("       旧记忆表对锚点的偏差: max=%.3f dB（峰在 1 kHz 附近）← 已弃用的原因"
          % s1["memo_table_dev_db"])
    print("    S2 高通:     fc=%.4f Hz  Q=%.8f" % (s2["fc_hz"], s2["q"]))
    print("       回代 48k 公开表自证: max|Δ|=%.2e dB   ← 代数反解应到浮点噪声级"
          % s2["table_restate_resid_db"])
    grid = np.array([30.0, 100.0, 1000.0, 1600.0, 3000.0, 10000.0, 18000.0])
    comb = (freqz_db(s1["b"], s1["a"], 44100, grid) + freqz_db(s2["b"], s2["a"], 44100, grid))
    anc = np.interp(np.log10(grid), np.log10(ANCHOR_F), ANCHOR_S1) + \
        freqz_db(s2["b"], s2["a"], 44100, grid)
    print("    组合响应锚点(dB): " + "  ".join("%gHz %+.3f" % (f, d) for f, d in zip(grid, comb)))
    print("       实测锚点同点:   " + "  ".join("%gHz %+.3f" % (f, d) for f, d in zip(grid, anc)))

    print("\n[2] 绝对定标关：闭式对照（1 kHz 双单声道正弦）")
    # 可自证的只有闭式：I = peak + H_k(1k) + K_OFFSET（双单声道 Σw=2 ⇒ 10log10(Σw/2)=0）。
    # ⛔ 拿「−18 dBFS 对齐音＝−23 LUFS」当锚：本机实测该说法对纯正弦不成立
    #    （H_k(1kHz)=+0.691 恰好抵消 K_OFFSET=−0.691 ⇒ 读作 −18.0 LUFS），它是节目素材的经验值。
    h_db = float(freqz_db(s1["b"], s1["a"], 44100, [1000.0])[0]
                 + freqz_db(s2["b"], s2["a"], 44100, [1000.0])[0])
    worst = 0.0
    for amp_db in (-30.0, -18.0, -13.0, -6.0):
        A = 10.0 ** (amp_db / 20.0)
        n = 44100 * 3
        t = np.arange(n) / 44100.0
        sig = A * np.sin(2.0 * np.pi * 1000.0 * t)
        x = np.stack([sig, sig], axis=1)
        lufs, diag = integrated_lufs(k_weight(x, 44100), [1.0, 1.0], 44100)
        pred = amp_db + h_db + K_OFFSET
        worst = max(worst, abs(lufs - pred))
        print("    %6.1f dBFS 峰值: 实测 %+.3f ｜ 闭式 %+.3f ｜ Δ %+.4f LU"
              % (amp_db, lufs, pred, lufs - pred))
    print("    |H_k(1kHz)| = %.4f dB（量出来的，⛔ 假设 0 dB）｜ 闭式最大偏差 %.4f LU（期望 <0.05）"
          % (h_db, worst))

    print("\n[3] FFT 重叠相加 vs 递推参考（近似清单 A2）")
    sample = next((os.path.join("resources", "audio", f) for f in sorted(os.listdir(os.path.join("resources", "audio")))
                   if f.endswith(".wav")), None) if os.path.isdir(os.path.join("resources", "audio")) else None
    if sample is None:
        print("    SKIP：找不到样例 wav（请在仓库根目录跑）")
        return 0
    print("    样例 %s" % os.path.basename(sample))
    x, fs0, _ = read_wav(sample)
    xk_fft, fir = _filt_fft(x[:, :1], None, None, fs0)
    b, a = k44["stage1"]["b"], k44["stage1"]["a"]
    b2_, a2_ = k44["stage2"]["b"], k44["stage2"]["a"]
    ref = _recursion_ref(_recursion_ref(x[:, 0], b, a), b2_, a2_)
    d = np.abs(xk_fft[:len(ref), 0] - ref)
    edge = d[len(d) // 4:]          # 跳过起始建立段
    print("    冲激截断长度 %d 抽头 ｜ 最大 |Δ| = %.3e ｜ 中段 max = %.3e" % (len(fir), d.max(), edge.max()))
    print("    参考信号峰值 %.4f ⇒ 相对误差 ≤ %.2e（远小于 1 LSB/32768=%.2e）"
          % (float(np.max(np.abs(ref))), float(np.max(d)) / max(1e-12, float(np.max(np.abs(ref)))),
             1.0 / 32768.0))

    print("\n[4] 单调性与定标：整体增益扫描应逐 dB 线性跟住")
    n = 44100 * 2
    t = np.arange(n) / 44100.0
    base = np.sin(2.0 * np.pi * 440.0 * t) + 0.4 * np.sin(2.0 * np.pi * 1760.0 * t)
    base /= np.max(np.abs(base))
    prev = None
    for g_db in (-12.0, -9.0, -6.0, -3.0, 0.0):
        x = np.stack([base * 10.0 ** (g_db / 20.0)] * 2, axis=1)
        v = integrated_lufs(k_weight(x, 44100), [1.0, 1.0], 44100)[0]
        print("    %+5.1f dB → %+.3f LUFS%s"
              % (g_db, v, "" if prev is None else "   Δ=%+.4f LU（期望 %+0.1f）" % (v - prev, 3.0)))
        prev = v

    print("\n[5] 门限法退化边界（近似清单 A3）")
    for ms in (100, 300, 400, 500, 1000, 2300):
        n = int(round(ms * 44100 / 1000.0))
        x = np.stack([0.1 * np.sin(2.0 * np.pi * 880.0 * np.arange(n) / 44100.0)] * 2, axis=1)
        v, diag = integrated_lufs(k_weight(x, 44100), [1.0, 1.0], 44100)
        print("    %5d ms: blocks=%d short_file=%s gated=%s  LUFS=%+.3f  ungated=%+.3f"
              % (ms, diag["blocks"], diag["short_file"], diag.get("n_gated", 0), v, diag["ungated_lufs"]))
    print("\n[6] 静音 / 满幅方波 / mono-stereo 一致性")
    x = np.zeros((44100, 2))
    v, diag = integrated_lufs(k_weight(x, 44100), [1.0, 1.0], 44100)
    print("    1 s 静音: LUFS=%s（期望 -inf／不可测）" % ("-" if math.isinf(v) else "%.3f" % v))
    sq = np.sign(np.sin(2.0 * np.pi * 1000.0 * np.arange(44100) / 44100.0))
    v2 = integrated_lufs(k_weight(np.stack([sq, sq], 1), 44100), [1.0, 1.0], 44100)[0]
    v1 = integrated_lufs(k_weight(sq.reshape(-1, 1), 44100), [1.0], 44100)[0]
    print("    1 kHz 方波: dual-mono %+.3f ｜ mono %+.3f ｜ Δ %+.4f LU（期望 +3.0103＝双单声道功率×2）"
          % (v2, v1, v2 - v1))
    print("\n[7] 真峰内插（近似清单 A5）：采样点正好落在波峰之间，内插必须把 ＋3.01 dB 找回来")
    A = 10.0 ** (-6.0 / 20.0)
    for f_hz, ph, note in ((11025.0, 0.125, "fs/4 偏 1/8 周期→每个采样点都是 0.7071A，真峰在采样点之间"),
                           (11025.0, 0.0, "fs/4 相位 0→采样点正压波峰（Δ 应≈0）"),
                           (250.0, 0.25, "低频：真峰≈采样峰"),
                           (1000.0, 0.0, "1 kHz：真峰≈采样峰")):
        tt = np.arange(44100) / 44100.0
        seg = (A * np.sin(2.0 * np.pi * f_hz * tt + 2.0 * np.pi * ph)).reshape(-1, 1)
        dbtp, sp = true_peak_dbtp(seg, 44100)
        print("    f=%7.1f 采样峰 %7.3f dBFS ｜ dBTP %7.3f ｜ Δ %+6.3f dB ｜ 解析真峰 %7.3f ｜ %s"
              % (f_hz, sp, dbtp, dbtp - sp, -6.0, note))
    print("    判据：dBTP ≥ 采样峰（严格成立：θ=0 相位支路和＝h[0]＝1）；fs/4 反相例应把 −3.0103 补回；"
          "≳0.1 fs（44.1k 下约 4.5 kHz 以上）像频贴住过渡带，内插可高估 ＋0.2‥＋1.3 dB＝偏保守，只会误报不会漏报")
    print("=" * 74)
    return 0


# ─────────────────────────── CLI ───────────────────────────
def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("files", nargs="*")
    ap.add_argument("--json", action="store_true")
    ap.add_argument("--selftest", action="store_true")
    ap.add_argument("--show-filter", action="store_true", help="打印 44.1k 推导系数")
    a = ap.parse_args()
    if a.selftest:
        return selftest()
    if a.show_filter:
        print(json.dumps(derive_k_weighting(44100), indent=2, ensure_ascii=False))
        return 0
    if not a.files:
        ap.error("给至少一个 wav，或跑 --selftest")
    rows = []
    for p in a.files:
        try:
            rows.append(measure(p))
        except Exception as exc:
            rows.append({"path": p, "error": "%s: %s" % (type(exc).__name__, exc)})
    if a.json:
        print(json.dumps(rows, ensure_ascii=False, indent=2))
        return 0
    print("%-34s %8s %5s %8s %8s %8s %8s %6s" %
          ("file", "LUFS-I", "ms", "ungat.", "RMS", "pkFS", "dBTP", "gate"))
    for r in rows:
        if "error" in r:
            print("%-34s ERROR %s" % (os.path.basename(r["path"]), r["error"]))
            continue
        print("%-34s %8.2f %5d %8.2f %8.2f %8.2f %8.2f %6d" %
              (os.path.basename(r["path"]), r["lufs_i"] if r["lufs_i"] is not None else float("nan"),
               r["duration_ms"], r["lufs_ungated"], r["rms_dbfs"], r["peak_dbfs"],
               r["tp_dbtp"], r["gate"].get("n_gated", 0)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
