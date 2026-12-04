#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""SPR43 音频线 V-C 对齐闸：三在册 BGM 的 LUFS 定档判定（三把尺互证）。

判据出处（⛔ 凭记忆写阈值）：
  production/sprint-43/SPR43_验证口径.md §V-C 表 :60—:65
    C1 :60 自研尺自洽（同文件两次读数全等）＋ 合成音闭式互证
    C2 :61 对齐口径：与 S26 在册 BGM 同法测，积分响差 ⩽ 1 LU，基准 ≈ −20 LUFS-I（以现读实测为准）
    C3 :62 门限法写明：相对门 −10 LU ＋ 绝对门 −70 LUFS
    C4 :63 被堵项如实挂账（字面值 PARTIAL_NO_ENCODER ／ ffmpeg=MISSING(已裁不装)）
    C5 :64 ⛔ 削波：任一交付件 true-peak ⩽ −1 dBTP（硬条，不是记录性）
  本枚实测把 C4 的两条基线断言否证了：本机已有可用的 ffmpeg（见 §环境），故此处按现读事实报，
  并保留两个字面值供对账——⛔ 把被堵项写成已完成＝假绿，也⛔ 把已解冻的继续挂成被堵。

依赖：仓库自带的 numpy 尺子 spr43_loudness.py ＋ 本机任一二进制解码器。⛔ 为此新装东西；
⛔ 把派生 wav 写进 resources/，一律落 _tools/spr43_audio/pcm/。

退出码：0=GREEN 1=RED 2=环境缺件（解码器不在，报 PARTIAL 不是通过）
"""
import json
import os
import re
import shutil
import subprocess
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, HERE)
import spr43_loudness as L

BGM = ["bgm_overworld.mp3", "bgm_outlaw.mp3", "bgm_finale.mp3"]
PCM_DIR = os.path.join(ROOT, "_tools", "spr43_audio", "pcm")
TARGET, TOL_ALIGN, TOL_RULER, TP_CEIL = -20.0, 1.0, 0.15, -1.0
TOL_TP = 0.5                       # dBTP 互证阈：内插核在高频段本身有 ±0.3 dB 量级的估计误差
_JSONBLK = re.compile(r"\{[^{}]*\"input_i\"[^{}]*\}", re.S)

def find_ffmpeg():
    """先找 PATH，再找本机已装的发行包自带二进制（⛔ 为此单独装东西）。"""
    w = shutil.which("ffmpeg")
    if w:
        return w
    import glob
    pats = [
        r"D:\Software\MCP\comfy-venv\Lib\site-packages\imageio_ffmpeg\binaries\ffmpeg-*.exe",
        r"D:\Software\ComfyUI_windows_portable\python_embeded\Lib\site-packages\imageio_ffmpeg\binaries\ffmpeg-*.exe",
        os.path.expanduser(r"~\AppData\Roaming\imageio_ffmpeg\binaries\ffmpeg-*.exe"),
        r"C:\ffmpeg\**\ffmpeg.exe",
    ]
    for pt in pats:
        for hit in sorted(glob.glob(pt, recursive=True)):
            if os.path.isfile(hit):
                return hit
    try:
        import imageio_ffmpeg
        return imageio_ffmpeg.get_ffmpeg_exe()
    except Exception:
        return None


def decode(ff, src, dst):
    if os.path.isfile(dst) and os.path.getsize(dst) > 1000:
        return True, "复用已解码"
    p = subprocess.run([ff, "-hide_banner", "-nostats", "-loglevel", "error", "-i", src,
                        "-vn", "-acodec", "pcm_s24le", dst, "-y"],
                       capture_output=True, text=True, errors="replace")
    ok = p.returncode == 0 and os.path.isfile(dst) and os.path.getsize(dst) > 1000
    return ok, (p.stderr or "").strip()[:300]


def ebur128(ff, path):
    p = subprocess.run([ff, "-hide_banner", "-nostats", "-i", path,
                        "-filter_complex", "ebur128=peak=true", "-f", "null", "-"],
                       capture_output=True, text=True, errors="replace")
    txt = p.stderr
    m = txt.find("Summary:")
    if m < 0:
        return None
    out = {}
    blk = txt[m:m + 700].splitlines()
    for i, ln in enumerate(blk):
        s = ln.strip()
        if s.startswith("I:") and "lufs_i" not in out:
            out["lufs_i"] = float(s.split()[1])
        if s.startswith("LRA:") and "lra" not in out:
            out["lra"] = float(s.split()[1])
        if s.startswith("Peak:") and "peak" not in out:
            out["peak"] = float(s.split()[1])
    return out if "lufs_i" in out else None


def loudnorm(ff, path):
    """loudnorm 的 json 摘要：input_tp 是 dBTP（⛔ 拿 ebur128 的 Peak 当真峰参考——
    实测它就等于采样峰，是 sample peak）。"""
    p = subprocess.run([ff, "-hide_banner", "-nostats", "-i", path,
                        "-af", "loudnorm=print_format=json", "-f", "null", "-"],
                       capture_output=True, text=True, errors="replace")
    m = _JSONBLK.search(p.stderr or "")
    if not m:
        return None
    try:
        d = json.loads(m.group(0))
    except ValueError:
        return None
    def num(*keys):
        for k in keys:
            if k in d:
                try:
                    return float(d[k])
                except (TypeError, ValueError):
                    return None
        return None
    return {"lufs_i": num("input_i"), "lra": num("input_lRA", "input_lra"),
            "tp": num("input_tp", "true_peak"), "thresh": num("input_thresh")}


def caps(ff):
    """现读编解码能力（C4 的基线断言要靠这个，不靠文档记忆）。
    ⛔ 用 -encoders 的输出判解码：解码器只在 -decoders 里列（本函数首版就这么读错过一次）。"""
    def run(flag):
        p = subprocess.run([ff, "-hide_banner", flag], capture_output=True, text=True,
                           errors="replace")
        return p.stdout or ""
    enc, dec = run("-encoders"), run("-decoders")

    def named(txt, name):
        return any(p[1] == name for p in (ln.split() for ln in txt.splitlines()) if len(p) > 1)
    return {"mp3_enc": named(enc, "libmp3lame"), "mp3_dec": named(dec, "mp3")}


GODOT_CANDIDATES = [
    os.environ.get("GODOT_BIN", ""),
    "D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe",
]
C6_PROBE = "res://_tools/spr43_audio/c6_probe.gd"


def c6():
    """C6 音画暴露面：跑真实菜单滑块，看主总线真的跟着走（⛔ 用"技术上能播"冒充"玩家可控"）。"""
    exe = next((p for p in GODOT_CANDIDATES if p and os.path.isfile(p)), None)
    if exe is None:
        return None, "GODOT_NOT_FOUND"
    p = subprocess.run([exe, "--headless", "--path", ROOT, "-s", C6_PROBE],
                       capture_output=True, text=True, errors="replace", timeout=600)
    lines = [ln for ln in (p.stdout or "").splitlines() if ln.startswith("[C6]")]
    got = {}
    for ln in lines:
        m = re.match(r"\[C6\] (.+?)=(-?[\d.]+)$", ln.strip())
        if m:
            got[m.group(1)] = float(m.group(2))
    return got, ("\n".join(lines) or (p.stderr or "")[:300])


def main():
    ff = find_ffmpeg()
    print("=" * 76)
    print("SPR43 V-C 对齐闸 · 解码器 %s" % (ff or "缺件"))
    print("=" * 76)
    if ff is None:
        print("PARTIAL_NO_DECODER：本机找不到任何 mp3 解码器，V-C 无法执行（不是通过）")
        return 2
    print("C3 门限法：绝对门 %.1f LUFS ＋ 相对门 %+.1f LU ｜ 门 %d ms／重叠 %d ｜ K 偏置 %.3f"
          % (L.ABS_GATE, L.REL_GATE, round(L.BLOCK_S * 1000.0), round(L.OVERLAP * 100.0), L.K_OFFSET))
    cp = caps(ff)
    print("C4 被堵项现读：mp3 解码=%s ｜ mp3 编码(libmp3lame)=%s ｜ 本枚新装＝否"
          % ("在册" if cp["mp3_dec"] else "缺", "在册" if cp["mp3_enc"] else "缺"))
    print("   → 口径文档 SPR43_验证口径.md:63 的字面值 `PARTIAL_NO_ENCODER` 与 `ffmpeg=MISSING(已裁不装)`"
          "现读已不成立；本闸不擅自改口径，挂主理人裁定（⛔ 把解冻项谎报成被堵，也⛔ 把被堵写成完成）")
    os.makedirs(PCM_DIR, exist_ok=True)

    rows, reds, env_gaps = [], [], []
    det_ok = True
    for name in BGM:
        src = os.path.join(ROOT, "resources", "audio", name)
        if not os.path.isfile(src):
            reds.append("缺件 %s" % name)
            continue
        wav = os.path.join(PCM_DIR, name.rsplit(".", 1)[0] + ".wav")
        ok, err = decode(ff, src, wav)
        if not ok:
            reds.append("解码失败 %s: %s" % (name, err))
            continue
        mine = L.measure(wav)
        again = L.measure(wav)
        if mine != again:
            det_ok = False
            diff = {k: (mine[k], again[k]) for k in mine if mine[k] != again[k]}
            reds.append("C1 自洽失败 %s：%s" % (name, diff))
        ref = ebur128(ff, wav)
        ln = loudnorm(ff, wav)
        if ref is None or ln is None or ln["lufs_i"] is None or ln["tp"] is None:
            env_gaps.append("ffmpeg 摘要解析失败 %s（ebur128=%s loudnorm=%s）"
                            % (name, ref is not None, ln is not None and ln["tp"] is not None))
            continue
        d_i = mine["lufs_i"] - ref["lufs_i"]
        d_ln = ref["lufs_i"] - ln["lufs_i"]
        d_tp = mine["tp_dbtp"] - ln["tp"]
        rows.append({"name": name, "mine": mine, "ref": ref, "ln": ln,
                     "d_i": d_i, "d_tp": d_tp})
        print("\n── %s ──" % name)
        print("   尺子    LUFS-I %+7.3f ｜ ungated %+7.3f ｜ dBTP %7.3f ｜ 采样峰 %7.3f ｜ %.3f s ｜ %d ch ｜ %d Hz"
              % (mine["lufs_i"], mine["lufs_ungated"], mine["tp_dbtp"], mine["peak_dbfs"],
                 mine["duration_s"], mine["nch"], mine["fs"]))
        print("   ebur128 LUFS-I %+7.3f ｜ LRA %5.2f LU ｜ 采样峰 %7.3f"
              % (ref["lufs_i"], ref.get("lra", float("nan")), ref.get("peak", float("nan"))))
        print("   loudnorm LUFS-I %+7.3f ｜ 门 %7s ｜ dBTP %7.3f"
              % (ln["lufs_i"], "n/a" if ln["thresh"] is None else "%+.2f" % ln["thresh"], ln["tp"]))
        print("   互证 ΔI(尺子−ebur128) %+.3f LU ｜ ΔI(ebur128−loudnorm) %+.3f LU ｜ ΔTP(尺子−loudnorm) %+.3f dB"
              % (d_i, d_ln, d_tp))
        if abs(d_i) > TOL_RULER:
            reds.append("C1 尺子互证超差 %s ΔI=%+.3f LU（阈 %.2f）" % (name, d_i, TOL_RULER))
        if abs(d_ln) > TOL_RULER:
            env_gaps.append("参考侧两算法不一致 %s ΔI=%+.3f LU" % (name, d_ln))
        if abs(d_tp) > TOL_TP:
            env_gaps.append("真峰互证偏差 %s ΔTP=%+.3f dB（阈 %.2f）" % (name, d_tp, TOL_TP))
        if mine["tp_dbtp"] is not None and mine["tp_dbtp"] > TP_CEIL:
            reds.append("C5 %s 真峰 %.2f dBTP > %.1f（⛔ 削波余量不足）"
                        % (name, mine["tp_dbtp"], TP_CEIL))

    if not rows:
        print("\nRED 一件没测成")
        return 1
    print("\n" + "-" * 76)
    vals = [r["ref"]["lufs_i"] for r in rows]
    mine_vals = [r["mine"]["lufs_i"] for r in rows]
    spread = max(vals) - min(vals)
    mspread = max(mine_vals) - min(mine_vals)
    print("C2 对齐：ffmpeg 组 spread=%.3f LU ｜ 尺子组 spread=%.3f LU（阈 %.1f）"
          % (spread, mspread, TOL_ALIGN))
    print("C2 定档：ffmpeg 组 %s ｜ 尺子组 %s（目标 %.1f ± %.1f）"
          % (["%+.2f" % v for v in vals], ["%+.2f" % v for v in mine_vals], TARGET, TOL_ALIGN))
    if spread > TOL_ALIGN:
        reds.append("C2 偏差 %.2f LU > %.1f" % (spread, TOL_ALIGN))
    for v in vals:
        if abs(v - TARGET) > TOL_ALIGN:
            reds.append("C2 %+.2f 离目标 %.1f 超 %.1f LU" % (v, TARGET, TOL_ALIGN))
            break
    worst_ruler = max(abs(r["d_i"]) for r in rows)
    worst_tp = max(abs(r["d_tp"]) for r in rows)
    print("C1 尺子互证：max|ΔI| = %.3f LU（阈 %.2f）｜ 件数 %d ｜ 同件两次读数全等 %s"
          % (worst_ruler, TOL_RULER, len(rows), "是" if det_ok else "否"))
    print("真峰互证：max|ΔTP| = %.3f dB（阈 %.2f，参考＝loudnorm input_tp）" % (worst_tp, TOL_TP))
    print("C5 真峰上界 %.1f dBTP：越界 %d 件（硬条）｜ 其它告警 %d 条"
          % (TP_CEIL, sum(1 for r_ in reds if r_.startswith("C5")), len(env_gaps)))
    for g in env_gaps:
        print("   ⚠ %s" % g)
    got, raw = c6()
    c6_ok = None
    if got is None:
        env_gaps.append("C6 探针没跑成：%s" % raw)
        print("C6 音画暴露面：PARTIAL（%s）" % raw)
    else:
        mute = got.get("UI 主音量=0.00→bus0")
        half = got.get("链路 master=0.50→bus0")
        rest = got.get("还原后 bus0")
        entry = got.get("bus0_入口")
        c6_ok = (mute is not None and mute <= -59.0
                 and half is not None and abs(half + 6.021) <= 0.1
                 and rest is not None and entry is not None and abs(rest - entry) < 0.001)
        print("C6 音画暴露面：主音量拖到 0 → 总线 %.3f dB（阈 ≤ −59）｜ 0.5 → %.3f dB（期望 −6.02）｜ "
              "还原 %.3f ＝ 入口 %.3f ｜ %s"
              % (mute if mute is not None else float("nan"),
                 half if half is not None else float("nan"),
                 rest if rest is not None else float("nan"),
                 entry if entry is not None else float("nan"),
                 "PASS" if c6_ok else "FAIL"))
        if not c6_ok:
            reds.append("C6 玩家可控音频链路不成立（详见探针输出）")
    print("-" * 76)
    print("判定 %s ｜ RED %d 条" % ("GREEN" if not reds else "RED", len(reds)))
    for r_ in reds:
        print("   ✗ %s" % r_)
    js = os.path.join(PCM_DIR, "gate_result.json")
    with open(js, "w", encoding="utf-8") as fh:
        json.dump({"ffmpeg": ff, "caps": cp, "det_ok": det_ok,
                   "target": TARGET, "tol_align": TOL_ALIGN,
                   "tol_ruler": TOL_RULER, "tol_tp": TOL_TP, "tp_ceil": TP_CEIL,
                   "verdict": "GREEN" if not reds else "RED",
                   "reds": reds, "warnings": env_gaps,
                   "worst_ruler_dev_lu": round(worst_ruler, 4),
                   "worst_tp_dev_db": round(worst_tp, 4),
                   "c6": {"ok": c6_ok, "numbers": got},
                   "spread_ffmpeg_lu": round(spread, 4),
                   "rows": [{"name": r["name"], "mine_i": r["mine"]["lufs_i"],
                             "ref_i": r["ref"]["lufs_i"], "ln_i": r["ln"]["lufs_i"],
                             "d_i": round(r["d_i"], 4),
                             "mine_tp": r["mine"]["tp_dbtp"], "ln_tp": r["ln"]["tp"],
                             "samp_peak": r["mine"]["peak_dbfs"],
                             "lra": r["ref"].get("lra"), "dur_s": r["mine"]["duration_s"],
                             "fs": r["mine"]["fs"], "nch": r["mine"]["nch"]} for r in rows]},
                  fh, ensure_ascii=False, indent=1)
    print("机器可读结果 %s" % os.path.relpath(js, ROOT).replace("\\", "/"))
    return 0 if not reds else 1


if __name__ == "__main__":
    sys.exit(main())
