#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""SPR43 §2-B · G-A9 频带边缘阈值标定（把 S42 挂账的"未标定的尺"标定掉）。

尺子来源：`_tools/spr42_measure/sfx_band_edge.py`（S42 第二刀，Goertzel 10 频点、
相对 8 kHz 归一）。本件⛔ 换算法——先把 S42 的标量 Goertzel 原样搬来做**等价性对账**
（见 ruler_check），再 numpy 向量化提速；两套读数对不上就是本件写错，⛔ 拿新数当结论。

四组样本，缺一不可（S42 §8-2 新规：相似性／带缘判据必须同趟给对照组分布）：
  A synth_pcm        spr26_bgm_synth.py 直出的 PCM ⇒「我们自己无损直出的东西应该长什么样」
                     （实施单 §2-B-2 点名要这条，⛔ 用转码后的 mp3 当基线）
  B lossy_roundtrip  同一批 wav 过一次有损编码再解回 wav ⇒ 反向对照
                     （§2-B-3 原写「本批做不了：机器上没有任何 MP3 编码器」——本枚现读否证：
                      本机已存在的 ffmpeg 带 libmp3lame，⛔ 本枚新装任何东西。
                      该子项前提已不成立，实测数据在此提供，是否采信由主理人裁——见返回口径）
  C bgm_decoded      现网三首 BGM（mp3 解码后）⇒ 已知经有损的阳性对照
  D sfx_head         现网 10 段 SFX ⇒ 被质疑对象（S42 表：6 条 14–19k 陡降，仅"嫌疑"）
  E short_fullband   与 D 同时长的全带合成短句 ⇒ 堵住「125 ms 短样本高频点能量本就低」这条
                     替代解释：⛔ 把短时窗的读数下移当成截止

⛔ 有损中转件当入库件（G-A9 硬条）：B 组产物一律只落 `_tools/spr43_audio/rt/`，
   resources/ 一个字节都不动。本件是**测量**，不是**换件**。

判据（照抄 S42 的读法，⛔ 自创）：band_edge ≤ 17 kHz 且 18 kHz ≤ −45 dB ⇒ 高度疑似有损解码产物；
                              20–21.5 kHz 仍有 ≥ −40 dB 能量 ⇒ 全带 PCM 产物。

退出码：0=测完（含"某组缺件"，如实打印） 1=尺子等价性对账失败（读数不可信）
"""
import json
import math
import os
import struct
import subprocess
import sys

import numpy as np

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, HERE)
import spr43_audio_gate as G          # 复用同一把解码器发现逻辑，⛔ 第二套 PATH 猜法
import spr43_loudness as L            # 复用同一套 WAV 读取，⛔ 两套解析对同一段字节给出不同事实

FREQS = [8000, 10000, 12000, 14000, 16000, 17000, 18000, 19000, 20000, 21500]
WORK = os.path.join(ROOT, "_tools", "spr43_audio")
SYNTH_DIR = os.path.join(WORK, "synth")
RT_DIR = os.path.join(WORK, "rt")
PCM_DIR = os.path.join(WORK, "pcm")
BGM = ["bgm_overworld", "bgm_outlaw", "bgm_finale"]
# 合成器的落盘名⛔ 按 BGM 文件名猜：spr26_bgm_synth.py:234 只跑 ("overworld","outlaw","final")，
# :240 写的是 f"{out_dir}/spr26_{name}.wav"
SYNTH_OUT = ["spr26_overworld.wav", "spr26_outlaw.wav", "spr26_final.wav"]
SFX = ["sfx_boom", "sfx_enemy_die", "sfx_footstep", "sfx_hit", "sfx_pickup",
       "sfx_player_die", "sfx_powerup", "sfx_reload", "sfx_secret", "sfx_shoot"]
EDGE_KEEP_DB, LOSS_DB = -40.0, -45.0


# ───────────── 尺子：S42 原式（标量 Goertzel）＋ 向量化版 ─────────────
def goertzel_ref(x, f, sr):
    """除函数名外逐字等值 _tools/spr42_measure/sfx_band_edge.py:61-69，作等价性基准（对账见记录 §9）。"""
    w = 2.0 * math.pi * f / sr
    c = 2.0 * math.cos(w)
    s1 = s2 = 0.0
    for v in x:
        s0 = v + c * s1 - s2
        s2, s1 = s1, s0
    p = s1 * s1 + s2 * s2 - c * s1 * s2
    return p / float(len(x) * len(x))          # 归一化功率


def curve_fast(x, sr):
    """|X(f)|²/N² 的向量化写法，与 goertzel_ref 同一定义（⛔ 换成 Welch／窗函数——那是另一把尺）。"""
    n = np.arange(len(x), dtype=np.float64)
    ps = []
    for f in FREQS:
        k = np.exp(-1j * 2.0 * math.pi * f * n / sr)
        z = complex(np.dot(x, k))
        ps.append((z.real * z.real + z.imag * z.imag) / float(len(x) * len(x)))
    ref = ps[0] if ps[0] > 0 else 1e-30
    db = [10.0 * math.log10(p / ref) if p > 0 else -999.0 for p in ps]
    edge = FREQS[0]
    for f, v in zip(FREQS, db):
        if v >= EDGE_KEEP_DB:
            edge = f
    return db, edge


def read_wav_mono(path):
    """吃 LUFS 同一把尺的读字节实现（⛔ 第二套 WAV 解析＝第二套真相），再照 S42 下混均值。"""
    x, fs, meta = L.read_wav(path)
    return (x.mean(axis=1) if x.shape[1] > 1 else x[:, 0]), fs


def measure(path):
    x, sr = read_wav_mono(path)
    db, edge = curve_fast(x, sr)
    return {"path": os.path.relpath(path, ROOT).replace("\\", "/"),
            "dur_ms": int(round(len(x) * 1000.0 / sr)), "fs": sr,
            "curve_db": [round(v, 2) for v in db], "edge_khz": round(edge / 1000.0, 1),
            "peak_hi_khz": max((f / 1000.0 for f, v in zip(FREQS, db) if v >= EDGE_KEEP_DB
                                and f >= 16000), default=0.0),
            "lossy_flag": bool(edge / 1000.0 <= 17.0 and db[FREQS.index(18000)] <= LOSS_DB)}


def ruler_check():
    """向量化尺 vs S42 标量 Goertzel：取一段真件，逐频点比 dB。差 > 0.01 dB ⇒ 尺子换掉了。"""
    src = os.path.join(ROOT, "resources", "audio", "sfx_boom.wav")
    if not os.path.isfile(src):
        return None, "sfx_boom.wav 不在盘上，等价性无法对账"
    x, sr = read_wav_mono(src)
    worst, xs = 0.0, x[:20000].tolist()          # 截一段，标量循环别跑太久
    for f in FREQS:
        p_ref = goertzel_ref(xs, f, sr)
        n = np.arange(len(xs), dtype=np.float64)
        k = np.exp(-1j * 2.0 * math.pi * f * n / sr)
        z = complex(np.dot(np.asarray(xs), k))
        p_fast = (z.real * z.real + z.imag * z.imag) / float(len(xs) * len(xs))
        if p_ref > 0 and p_fast > 0:
            worst = max(worst, abs(10.0 * math.log10(p_fast / p_ref)))
    return worst, None


def synth_baseline():
    """现跑 S26 合成器产 PCM（⛔ 拿历史路径赌它在盘上）。"""
    os.makedirs(SYNTH_DIR, exist_ok=True)
    out = [os.path.join(SYNTH_DIR, n) for n in SYNTH_OUT]
    if all(os.path.isfile(p) and os.path.getsize(p) > 100000 for p in out):
        return out, "复用已合成"
    r = subprocess.run([sys.executable,
                        os.path.join(ROOT, "production", "sprint-26", "tools", "spr26_bgm_synth.py"),
                        SYNTH_DIR], capture_output=True, text=True, errors="replace")
    if r.returncode != 0:
        return [], "synth 失败 rc=%d %s" % (r.returncode, (r.stderr or r.stdout or "")[:200])
    got = [p for p in out if os.path.isfile(p)]
    if len(got) != len(out):
        return got, "合成件数 %d/%d 不符" % (len(got), len(out))
    return got, "现跑"


def roundtrip(ff, src_wav, bitrate):
    """wav → mp3 → wav，只为造「有损中转」这一条反向对照，产物⛔ 入 resources/。"""
    os.makedirs(RT_DIR, exist_ok=True)
    stem = os.path.basename(src_wav)[:-4] + "_%dk" % bitrate
    mp3, wav = os.path.join(RT_DIR, stem + ".mp3"), os.path.join(RT_DIR, stem + ".rt.wav")
    for p in (mp3, wav):
        if os.path.isfile(p):
            os.remove(p)
    e1 = subprocess.run([ff, "-hide_banner", "-loglevel", "error", "-i", src_wav,
                         "-c:a", "libmp3lame", "-b:a", "%dk" % bitrate, mp3, "-y"],
                        capture_output=True, text=True, errors="replace")
    if e1.returncode != 0 or not os.path.isfile(mp3):
        return None, (e1.stderr or "")[:200]
    e2 = subprocess.run([ff, "-hide_banner", "-loglevel", "error", "-i", mp3,
                         "-vn", "-acodec", "pcm_s16le", wav, "-y"],
                        capture_output=True, text=True, errors="replace")
    if e2.returncode != 0 or not os.path.isfile(wav):
        return None, (e2.stderr or "")[:200]
    return {"mp3": mp3, "wav": wav}, None


def short_fullband_controls():
    """与最短 SFX 同时长的全带激励（白噪声 × 立体声），量「短时窗本身」造成的读数下移。

    ⚠ 单频点 DFT 对宽带噪声的抽样方差很大（本枚实测同种生成方式跨种子 spread 可达 ~20 dB），
      故每个时长跑 3 个种子：E 组给出的不是"一个数"，而是**这把尺在噪声素材上的噪声底**。
    """
    os.makedirs(RT_DIR, exist_ok=True)
    out = []
    fs = 44100
    for ms in (125, 250, 600):
        for seed in (43, 44, 45):
            rng = np.random.default_rng(seed * 1000 + ms)
            n = int(fs * ms / 1000)
            a = rng.standard_normal(n) * 0.20
            st = np.empty(n * 2)
            st[0::2] = a
            st[1::2] = a * 0.98                     # 近双声道，贴近现网 SFX 的宽度
            p = os.path.join(RT_DIR, "fullband_%dms_s%d.wav" % (ms, seed))
            with open(p, "wb") as fh:
                data = (np.clip(st, -0.999, 0.999) * 32767.0).astype("<i2").tobytes()
                fh.write(b"RIFF" + struct.pack("<I", 36 + len(data)) + b"WAVEfmt ")
                fh.write(struct.pack("<IHHIIHH", 16, 1, 2, fs, fs * 4, 4, 16))
                fh.write(b"data" + struct.pack("<I", len(data)) + data)
            out.append(p)
    return out


def dist(rows, idx):
    v = sorted(r["curve_db"][idx] for r in rows)
    if not v:
        return None
    return {"n": len(v), "min": v[0], "med": v[len(v) // 2], "max": v[-1],
            "spread": round(v[-1] - v[0], 2)}


def show(tag, rows):
    print("\n── %s ──" % tag)
    if not rows:
        print("   （无件）")
        return
    print("   %-26s %7s  %s  %6s %5s" % ("file", "dur", "  ".join("%6d" % (f / 1000) for f in FREQS),
                                          "edge", "lossy"))
    for r in rows:
        print("   %-26s %5dms  %s  %5.1fk %5s" % (os.path.basename(r["path"]), r["dur_ms"],
              "  ".join("%6.1f" % v for v in r["curve_db"]), r["edge_khz"],
              "疑" if r["lossy_flag"] else "—"))


def main():
    print("=" * 84)
    print("SPR43 §2-B · G-A9 频带边缘标定 ｜ 频点 %s kHz（相对 8 kHz 归一）"
          % " ".join(str(f / 1000) for f in FREQS))
    print("=" * 84)
    worst, err = ruler_check()
    if err:
        print("尺子等价性：%s" % err)
        return 1
    print("尺子等价性：向量化 vs S42 标量 Goertzel，max|Δ| = %.4f dB（阈 0.01）%s"
          % (worst, "OK" if worst <= 0.01 else "✗ 尺子被换掉了"))
    if worst > 0.01:
        return 1
    ff = G.find_ffmpeg()
    print("解码/编码器：%s ｜ 本枚新装＝否" % (ff or "缺件"))
    os.makedirs(RT_DIR, exist_ok=True)
    groups, notes = {}, []

    sp, why = synth_baseline()
    print("\nA 组素材：%d 件（%s）" % (len(sp), why))
    groups["synth_pcm"] = [measure(p) for p in sp if os.path.isfile(p)]
    groups["short_fullband"] = [measure(p) for p in short_fullband_controls()]
    groups["sfx_head"] = [measure(os.path.join(ROOT, "resources", "audio", n + ".wav"))
                          for n in SFX
                          if os.path.isfile(os.path.join(ROOT, "resources", "audio", n + ".wav"))]
    groups["bgm_decoded"] = []
    for n in BGM:
        src = os.path.join(ROOT, "resources", "audio", n + ".mp3")
        wav = os.path.join(PCM_DIR, n + ".wav")
        if os.path.isfile(src):
            ok, _ = G.decode(ff, src, wav) if ff else (False, "no ffmpeg")
            if ok:
                groups["bgm_decoded"].append(measure(wav))
            else:
                notes.append("C 组解码失败 %s" % n)

    groups["lossy_roundtrip"] = []
    # 三首都过 160k（现网 BGM 档位）；首首再加 128k，看截止深度随码率的走向
    jobs = [(p, 160) for p in sp] + [(sp[0], 128)] if sp else []
    for p, bit in jobs:
        r, e = roundtrip(ff, p, bit) if ff else (None, "no ffmpeg")
        if r is None:
            notes.append("B 组中转失败 %dk：%s" % (bit, e))
            continue
        m = measure(r["wav"])
        m["path"] += " (@%dk)" % bit
        m["mp3_bytes"] = os.path.getsize(r["mp3"])
        groups["lossy_roundtrip"].append(m)

    for tag in ("synth_pcm", "lossy_roundtrip", "bgm_decoded", "short_fullband", "sfx_head"):
        show({"synth_pcm": "A 无损自产基线（全带应有）",
              "lossy_roundtrip": "B 反向对照：同一 wav 过有损再解回",
              "bgm_decoded": "C 现网 BGM（已知经有损，阳性对照）",
              "short_fullband": "E 短时窗全带对照（堵替代解释）",
              "sfx_head": "D 现网 10 段 SFX（被质疑对象）"}[tag], groups[tag])

    print("\n" + "-" * 84)
    cols = (("16k", 4), ("17k", 5), ("18k", 6), ("19k", 7), ("20k", 8), ("21.5k", 9))
    for tag, label in (("synth_pcm", "A 全带基线"), ("lossy_roundtrip", "B 有损中转"),
                       ("bgm_decoded", "C 已知有损"), ("short_fullband", "E 短时全带"),
                       ("sfx_head", "D 现网 SFX")):
        rows = groups[tag]
        print("%-13s %s" % (label, " ｜ ".join(
            "%s med %s (n=%s)" % (nm, "n/a" if dist(rows, ix) is None else "%+.2f" % dist(rows, ix)["med"],
                                  "0" if dist(rows, ix) is None else dist(rows, ix)["n"])
            for nm, ix in cols)))
    d_synth, d_rt = dist(groups["synth_pcm"], FREQS.index(18000)), dist(groups["lossy_roundtrip"], FREQS.index(18000))
    d_sfx = dist(groups["sfx_head"], FREQS.index(18000))
    print("\n各组 18 kHz 读数区间（min…max），用来判「三组之间是否真的分得开」：")
    for tag, label in (("synth_pcm", "A 全带基线"), ("lossy_roundtrip", "B 有损中转"),
                       ("bgm_decoded", "C 已知有损"), ("short_fullband", "E 短时全带（噪声底）"),
                       ("sfx_head", "D 现网 SFX")):
        dd = dist(groups[tag], FREQS.index(18000))
        print("   %-22s %s" % (label, "n/a" if dd is None else
              "%+.2f … %+.2f dB（中位 %+.2f，n=%d）" % (dd["min"], dd["max"], dd["med"], dd["n"])))
    n_flag = sum(1 for r in groups["sfx_head"] if r["lossy_flag"])
    print("\n建议阈值（本枚实测，⛔ 未经此标定就给 HEAD 定罪）：")
    if d_synth and d_rt:
        mid = round((d_synth["med"] + d_rt["med"]) / 2.0, 1)
        print("  18 kHz 相对 8 kHz：A 组中位 %+.2f dB ｜ B 组中位 %+.2f dB ⇒ 分界建议 %.1f dB，"
              "间距 %.2f dB" % (d_synth["med"], d_rt["med"], mid, abs(d_synth["med"] - d_rt["med"])))
        print("  判定带：≤ %.1f dB 记「疑似有损截止」，≥ %.1f dB 记「全带」，中间记不可判（⛔ 硬切）"
              % (d_rt["med"] + 2.0, d_synth["med"] - 2.0))
    print("  D 组按 S42 原读法命中「疑有损」的件数：%d/%d" % (n_flag, len(groups["sfx_head"])))
    for n in notes:
        print("  ⚠ %s" % n)
    js = os.path.join(WORK, "band_edge.json")
    with open(js, "w", encoding="utf-8") as fh:
        json.dump({"freqs_khz": [f / 1000 for f in FREQS],
                   "ruler_equiv_db": round(worst, 6), "ffmpeg": ff,
                   "edge_keep_db": EDGE_KEEP_DB, "loss_db": LOSS_DB,
                   "groups": groups,
                   "dist_18k": {k: dist(v, FREQS.index(18000)) for k, v in groups.items()},
                   "sfx_lossy_flag_count": n_flag, "notes": notes},
                  fh, ensure_ascii=False, indent=1)
    print("\n机器可读结果 %s" % os.path.relpath(js, ROOT).replace("\\", "/"))
    print("G-A9 状态建议：无损侧已标定；有损侧因本机既有编码器而**已实测**，"
          "但实施单 §2-B-3 写的是「本批做不了」——本件不擅自把 G-A9 记成「已标定」，挂主理人裁。")
    return 0


if __name__ == "__main__":
    sys.exit(main())
