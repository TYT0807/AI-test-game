#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""用 ffmpeg ebur128 作独立参照，实测 K-weighting 曲线并校核 spr43_loudness 的定标。

对偶单声道正弦（两声道同信号）：J = (Σw)·(A²/2)·|H_k|² → I = peak_dBFS + K_OFFSET + H_k(dB)
所以 H_k 的经验值 = I_ffmpeg − peak + 0.691，一行算完，⛔ 靠记忆常数。
"""
import math
import os
import subprocess
import sys

import numpy as np

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import spr43_loudness as L

FFMPEG = r"D:\Software\MCP\comfy-venv\Lib\site-packages\imageio_ffmpeg\binaries\ffmpeg-win-x86_64-v9.0.2.exe"
OUT = os.path.join(HERE, "..", "..", "..", "_tools", "spr43_audio", "calib")
OUT = os.path.abspath(OUT)
FS = 44100
DUR = 6.0
FREQS = [20.0, 50.0, 100.0, 200.0, 500.0, 1000.0, 2000.0, 4000.0, 8000.0, 16000.0, 20000.0]
PEAK_DB = -18.0


def write_wav(path, x, fs):
    """float32 / 交织 / 小端，⛔ 需要额外依赖。"""
    import struct
    n, ch = x.shape
    data = x.astype("<f4").tobytes()
    with open(path, "wb") as fh:
        fh.write(b"RIFF")
        fh.write(struct.pack("<I", 36 + len(data)))
        fh.write(b"WAVEfmt ")
        fh.write(struct.pack("<IHHIIHH", 16, 3, ch, fs, fs * ch * 4, ch * 4, 32))
        fh.write(b"data")
        fh.write(struct.pack("<I", len(data)))
        fh.write(data)


def ffmpeg_lufs(path):
    p = subprocess.run([FFMPEG, "-hide_banner", "-nostats", "-i", path,
                        "-filter_complex", "ebur128=peak=true", "-f", "null", "-"],
                       capture_output=True, text=True, errors="replace")
    txt = p.stderr
    mark = txt.find("Summary:")
    if mark < 0:
        return None, None, txt[-400:]
    blk = txt[mark:mark + 600]
    i_val = pk_val = None
    for ln in blk.splitlines():
        s = ln.strip()
        if s.startswith("I:") and i_val is None:
            i_val = float(s.split()[1])
        if s.startswith("Peak:") and pk_val is None:
            pk_val = float(s.split()[1])
    return i_val, pk_val, None


def tone(freq, fs, dur, peak_db, chans=2):
    a = 10.0 ** (peak_db / 20.0)
    t = np.arange(int(round(dur * fs))) / float(fs)
    col = a * np.sin(2.0 * np.pi * freq * t + 0.3)
    return np.repeat(col.reshape(-1, 1), chans, axis=1), fs


def main():
    if not os.path.isfile(FFMPEG):
        print("FAIL 找不到 ffmpeg：%s" % FFMPEG)
        return 1
    os.makedirs(OUT, exist_ok=True)
    k44 = L.derive_k_weighting(FS)
    print("派生曲线 fs=%d：S1 对锚点残差=%.3f dB ｜ S2 回代表残差=%.2e dB"
          % (FS, k44["stage1"]["anchor_resid_db"], k44["stage2"]["table_restate_resid_db"]))
    print("%9s %10s %10s %10s %10s %10s" % ("f(Hz)", "I_ffmpeg", "I_ruler", "Δ(LU)",
                                            "Hk_emp", "Hk_mine"))
    rows = []
    for f in FREQS:
        x, fs = tone(f, FS, DUR, PEAK_DB, 2)
        p = os.path.join(OUT, "tone_%05d.wav" % int(f))
        write_wav(p, x, fs)
        i_ref, _, err = ffmpeg_lufs(p)
        if i_ref is None:
            print("FAIL %d Hz: %s" % (f, err))
            return 1
        xk = L.k_weight(x, fs)
        i_rul, _ = L.integrated_lufs(xk, [1.0, 1.0], fs)
        hk_emp = i_ref - PEAK_DB - L.K_OFFSET
        hk_mine = float(L.freqz_db(k44["stage1"]["b"], k44["stage1"]["a"], fs, [f])[0]
                        + L.freqz_db(k44["stage2"]["b"], k44["stage2"]["a"], fs, [f])[0])
        rows.append((f, i_ref, i_rul, hk_emp, hk_mine))
        print("%9.0f %10.3f %10.3f %10.3f %10.3f %10.3f"
              % (f, i_ref, i_rul, i_rul - i_ref, hk_emp, hk_mine))
    d = np.array([r[3] - r[4] for r in rows])
    print("\nHk 曲线偏差：max=%.3f dB ｜ mean=%.3f dB ｜ ptp=%.3f dB（在 30 Hz–16 kHz 段）"
          % (np.max(np.abs(d)), float(np.mean(d)),
             float(np.max(d[[i for i, r in enumerate(rows) if 30 <= r[0] <= 16000]])
                   - np.min(d[[i for i, r in enumerate(rows) if 30 <= r[0] <= 16000]]))))
    dd = np.array([r[2] - r[1] for r in rows])
    print("两把尺 LUFS-I 差：max|Δ|=%.3f LU ｜ rms=%.3f LU" % (np.max(np.abs(dd)), float(np.sqrt(np.mean(dd ** 2)))))
    return 0


if __name__ == "__main__":
    sys.exit(main())
