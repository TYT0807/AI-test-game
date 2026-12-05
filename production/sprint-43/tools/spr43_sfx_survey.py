#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""SPR43 音频台账机：对 `resources/audio/` 逐件出「时长／RMS／采样峰／dBTP／LUFS-I／
立体声等值率／18 kHz 带缘」一张表，并用本机既有 ffmpeg 做逐件互证。

为什么要这支脚本（实施单 §2-A-4）：RMS／峰值 dBTP／整型时长这三把旧尺原本散在 gitignored
的 `_tools/` 各处——「gitignored＝没写」。本件把四把尺收进同一支**入库**脚本，输出同时落
JSON 与 Markdown 表，供 §3 SFX 重建逐件替换时做「与现件差异」对账（新件走同一条流水线）。

⛔ 写 `resources/`：本件只读现网字节，产物一律落 `_tools/spr43_audio/survey/`。

短样本口径（本枚实测钉死，⛔ 当成尺子误差）：BS.1770 的 400 ms 门控块对 <400 ms 素材无解——
  · ffmpeg `ebur128` 直接回 `I: -70.0 LUFS ／ Threshold: 0.0`（哨兵值，不是测量）；
  · 本尺按「整段视作一块」出数（近似清单 A3），语义＝「这段素材自身的响度」；
  · 若把短件补静音到 600 ms 再测，读数会按 10·log10(dur/400ms) 被稀释（125 ms ⇒ −5.05 LU），
    本枚实测该稀释量与预测值差 ≤0.04 LU —— 所以两种答案都"对"，只是**约定不同**。
  ⇒ 对账时看 `ref_short` 列：`NA(<400ms)` 表示参考侧无值可比，⛔ 记成尺子失配。

退出码：0=表出完 1=有件读不出（逐件报，⛔ 静默跳过）
"""
import json
import os
import sys

import numpy as np

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, HERE)
import spr43_audio_gate as G
import spr43_band_edge as B
import spr43_loudness as L

AUDIO = os.path.join(ROOT, "resources", "audio")
OUT = os.path.join(ROOT, "_tools", "spr43_audio", "survey")
REF_MIN_MS = 400


def survey(path, ff):
    """mp3 先解成 PCM 再上尺（⛔ 把码流字节喂给 WAV 读取器）；测量与互证同源于该 PCM。"""
    stem = os.path.basename(path)
    meas = path
    if path.lower().endswith(".mp3"):
        meas = os.path.join(OUT, stem[:-4] + ".wav")
        ok, err = G.decode(ff, path, meas)
        if not ok:
            return None, "mp3 解码失败：%s" % err
    x, fs, meta = L.read_wav(meas)
    m = L.measure(meas)
    lufs, diag = L.integrated_lufs(L.k_weight(x, fs), L.channel_weights(x.shape[1]), fs)
    ref = None
    short = meta["duration_ms"] < REF_MIN_MS
    if not short:
        r = G.ebur128(ff, meas)
        ref = None if r is None else r["lufs_i"]
    eq = float(np.mean(x[:, 0] == x[:, 1])) * 100.0 if x.shape[1] > 1 else None
    gain = float(np.sum(x[:, 0] * x[:, 1]) / np.sum(x[:, 0] ** 2)) if x.shape[1] > 1 else None
    xm, fs2 = B.read_wav_mono(meas)                  # 下混后的单声道序列 ＋ 采样率
    if fs2 != fs:
        return None, "同一件两次读出不同采样率 %d/%d" % (fs, fs2)
    db, edge = B.curve_fast(xm, fs2)
    return {"name": stem, "dur_ms": meta["duration_ms"], "fs": fs, "sampwidth": meta["sampwidth"],
            "nch": x.shape[1], "rms_dbfs": m["rms_dbfs"], "samp_peak_dbfs": m["peak_dbfs"],
            "tp_dbtp": m["tp_dbtp"], "lufs_i": lufs, "lufs_ungated": diag["ungated_lufs"],
            "blocks": diag["blocks"], "short_file": diag["short_file"],
            "ref_lufs": ref, "ref_short": ("NA(<400ms)" if short else
                                           ("PARSE_FAIL" if ref is None else "OK")),
            "dev_lu": (None if ref is None or short else round(lufs - ref, 3)),
            "lr_equal_pct": eq, "lr_gain": gain,
            "hi18_db": db[B.FREQS.index(18000)], "edge_khz": edge / 1000.0}, None


def check_c5_rows(d, lost=()):
    """行完整性检查（裁-68-2/3）：计数**只走 `d["rows"]`**，按行不按整档键名。

    ⛔ 整档按键名数 `tp_dbtp`——`c5.top3` 每条也带这个键，13 件里只有 10 行有值时
    整档照样数出 13，正把 R-5 要治的那个洞糊成一条假绿。
    ⛔ 只拿 `nonnull == c5.n_checked` 当判据：`n_checked` 与 `rows` 同源，少测一件会**同步变小**、
    照样相等＝假绿（实测：12 件时 12==12 仍绿）。故另加两条——每行都得带值、合并⛔ 丢行。
    """
    rows = d.get("rows", [])
    n_checked = d.get("c5", {}).get("n_checked")
    missing = [r.get("name", "<无名>") for r in rows if "tp_dbtp" not in r]
    nonnull = sum(1 for r in rows if r.get("tp_dbtp") is not None)
    keyed = sum(1 for r in rows if "tp_dbtp" in r)
    whole = keyed + len(d.get("c5", {}).get("top3", []))
    print("C5-ROWCHECK ｜ rows 内 `tp_dbtp` 非空行 = %d ｜ rows 总行 = %d ｜ c5.n_checked = %s ｜ 缺键行 = %d %s ｜ 合并丢行 = %d %s"
          % (nonnull, len(rows), n_checked, len(missing), missing or "[]",
             len(lost), list(lost) or "[]"))
    print("              （整档按键名数 = %d ＝ rows 有键 %d ＋ c5.top3 %d ⇒ ⛔ 当判据，这条是假绿形状）"
          % (whole, keyed, len(d.get("c5", {}).get("top3", []))))
    out = []
    if missing:
        out.append("有 %d 行缺 `tp_dbtp` 键：%s（缺键会被读成「没越界」——正是 R-5 要治的病）"
                   % (len(missing), "、".join(missing)))
    if lost:
        out.append("合并后 %d 行从 `rows` 里消失：%s ⇒ ⛔ 静默丢行（该件没测成却被当成不在册）"
                   % (len(lost), "、".join(lost)))
    if nonnull != len(rows):
        out.append("`tp_dbtp` 非空行 %d ≠ 行集总数 %d ⇒ 有行无量，⛔ 宣称「全 %s 件已验真峰」"
                   % (nonnull, len(rows), n_checked))
    if nonnull != n_checked:
        out.append("`tp_dbtp` 非空行数 %d ≠ c5.n_checked %s ⇒ 有件未被真峰尺覆盖，⛔ 宣称「响度已验」"
                   % (nonnull, n_checked))
    return out


def merge_c5_into_gate(rows, fails):
    """把 C5（真峰上界）逐件结果并进**闸自己的那一份** `gate_result.json.rows`。

    为什么在这儿合：`spr43_audio_gate.py` 的 C1—C3 只跑 BGM（要互证 LUFS-I，短件无解），
    于是那份 `rows` 只有 3 条。而 C5 的判据对象是**任一交付件**＝全部 13 件。
    ⛔ 让「任一交付件」这句话只在正文里另开一张表撑着——数据必须落在同一个 `rows`，
    用一列 `covers` 写清每行覆盖了哪几条，缺口看得见。
    """
    js = os.path.join(G.PCM_DIR, "gate_result.json")
    rel = os.path.relpath(js, ROOT).replace("\\", "/")
    if not os.path.isfile(js):
        print("C5-MERGE SKIPPED ｜ 闸产物不在盘上：%s（先跑 `python production/sprint-43/tools/spr43_audio_gate.py`）" % rel)
        return None
    with open(js, encoding="utf-8") as fh:
        d = json.load(fh)
    n_before = len(d.get("rows", []))
    names_before = [r.get("name", "<无名>") for r in d.get("rows", [])]
    kept = []
    for r in d.get("rows", []):
        if r.get("covers") == "C5":          # 幂等：本件重跑不叠加
            continue
        if r.get("name") in {x["name"] for x in rows}:
            r["covers"] = "C1-C3+C5"         # BGM 三件：闸已出 C1—C3，本件补 C5（同一把尺 mine_tp）
        kept.append(r)
    by_name = {r["name"]: r for r in rows}
    for r in kept:
        s = by_name.get(r["name"])
        if s is not None:
            r["tp_dbtp"] = round(s["tp_dbtp"], 3)
            r["tp_survey"] = r["tp_dbtp"]      # 兼容别名留一版（裁-68-4），下批删
            r["dur_ms"] = s["dur_ms"]
            r["short_file"] = s["short_file"]
    for s in rows:
        if s["name"].startswith("sfx_"):
            kept.append({"name": s["name"], "covers": "C5", "tp_dbtp": round(s["tp_dbtp"], 3),
                         "samp_peak_dbfs": round(s["samp_peak_dbfs"], 3),
                         "rms_dbfs": round(s["rms_dbfs"], 3), "lufs_i": round(s["lufs_i"], 3),
                         "dur_ms": s["dur_ms"], "short_file": s["short_file"],
                         "fs": s["fs"], "nch": s["nch"]})
    d["rows"] = kept
    over = [s for s in rows if s["tp_dbtp"] > G.TP_CEIL]
    top = sorted(rows, key=lambda s: -s["tp_dbtp"])[:3]
    d["c5"] = {"ruler": "spr43_loudness.measure().tp_dbtp（4x 过采样真峰）", "ceil_dbtp": G.TP_CEIL,
               "n_checked": len(rows), "n_over": len(over),
               "over": [{"name": s["name"], "tp_dbtp": round(s["tp_dbtp"], 3)} for s in over],
               "top3": [{"name": s["name"], "tp_dbtp": round(s["tp_dbtp"], 3),
                         "dur_ms": s["dur_ms"], "short_file": s["short_file"]} for s in top],
               "merged_by": "spr43_sfx_survey.py", "rows_before": n_before, "rows_after": len(kept)}
    lost = [n for n in names_before if n not in {r.get("name") for r in kept}]
    problems = check_c5_rows(d, lost)
    if problems:
        for p in problems:
            print("   ✗ %s" % p)
        fails.append("C5-MERGE 行完整性检查红，`%s` ⛔ 未落盘（保持上一版）：%s"
                     % (rel, "；".join(problems)))
        return None
    tmp = js + ".tmp"
    with open(tmp, "w", encoding="utf-8") as fh:
        json.dump(d, fh, ensure_ascii=False, indent=1)
    os.replace(tmp, js)                       # ⛔ 半截 JSON：闸的 verdict 字段不能被这次合并打断
    return d["c5"]


def main():
    names = sorted(f for f in os.listdir(AUDIO) if f.lower().endswith((".wav", ".mp3")))
    ff = G.find_ffmpeg()
    os.makedirs(OUT, exist_ok=True)
    print("=" * 108)
    print("SPR43 音频台账机 ｜ 现网 %d 件 ｜ 参考解码器：%s ｜ 本枚新装＝否"
          % (len(names), ff or "缺件"))
    print("=" * 108)
    rows, fails = [], []
    for n in names:
        try:
            r, err = survey(os.path.join(AUDIO, n), ff)
        except Exception as exc:                       # 一件读不出要报出来，⛔ 让整表崩在半路
            r, err = None, "%s: %s" % (type(exc).__name__, exc)
        if r is None:
            fails.append("%s：%s" % (n, err))
            continue
        rows.append(r)
    if not rows:
        print("RED 一件没测成")
        for f in fails:
            print("   ✗ %s" % f)
        return 1
    hdr = ("%-20s %6s %8s %8s %8s %8s %9s %8s %8s %8s"
           % ("file", "ms", "RMS", "smpPk", "dBTP", "LUFS-I", "ffmpeg", "ΔLU", "L==R%", "18k dB"))
    print(hdr)
    print("-" * len(hdr))
    for r in rows:
        print("%-20s %6d %8.2f %8.2f %8.2f %8.3f %9s %8s %8.2f %8.1f"
              % (r["name"], r["dur_ms"], r["rms_dbfs"], r["samp_peak_dbfs"], r["tp_dbtp"],
                 r["lufs_i"], ("%.1f" % r["ref_lufs"]) if r["ref_lufs"] is not None else r["ref_short"],
                 ("%+.3f" % r["dev_lu"]) if r["dev_lu"] is not None else "—",
                 -1.0 if r["lr_equal_pct"] is None else r["lr_equal_pct"], r["hi18_db"]))
    sfx = [r for r in rows if r["name"].startswith("sfx_")]
    bgm = [r for r in rows if r["name"].startswith("bgm_")]
    if sfx:
        v = sorted(r["lufs_i"] for r in sfx)
        rv = sorted(r["rms_dbfs"] for r in sfx)
        dv = [r["dev_lu"] for r in sfx if r["dev_lu"] is not None]
        print("\n── 分组统计 ──")
        print("SFX  LUFS-I: min %+.3f ｜ 中位 %+.3f ｜ max %+.3f ｜ spread %.3f LU ｜ σ %.3f"
              % (v[0], v[len(v) // 2], v[-1], v[-1] - v[0], float(np.std(v))))
        print("SFX  RMS   : %+.3f … %+.3f dBFS（spread %.3f dB）⇒ RMS 完全等值而 LUFS 散布 %.3f LU"
              % (rv[0], rv[-1], rv[-1] - rv[0], v[-1] - v[0]))
        print("SFX  与 ffmpeg 互证（可比 %d 件，短件 %d 件）：max|Δ| %.4f LU ｜ rms %.4f LU"
              % (len(dv), len(sfx) - len(dv),
                 max(abs(d) for d in dv) if dv else float("nan"),
                 float(np.sqrt(np.mean(np.square(dv)))) if dv else float("nan")))
        gv = sorted({round(r["lr_gain"], 6) for r in sfx if r["lr_gain"] is not None})
        print("SFX  R=k·L 增益常数：%s ｜ 等值率区间 %.2f%%–%.2f%%"
              % (gv, min(r["lr_equal_pct"] for r in sfx), max(r["lr_equal_pct"] for r in sfx)))
    if bgm:
        print("BGM  LUFS-I: %s ｜ ffmpeg 同法：%s"
              % (["%+.3f" % r["lufs_i"] for r in bgm],
                 ["%.3f" % (r["ref_lufs"] or float("nan")) for r in bgm]))
    c5 = None
    if sfx:
        tt = sorted(sfx, key=lambda r: -r["tp_dbtp"])
        print("C5(10 SFX) 真峰 ≤ %.1f dBTP ｜ 越界 %d 件 ｜ 最高 %s **%+.2f dBTP** ｜ 次 %s %+.2f／%s %+.2f"
              % (G.TP_CEIL, sum(1 for r in sfx if r["tp_dbtp"] > G.TP_CEIL),
                 tt[0]["name"], tt[0]["tp_dbtp"], tt[1]["name"], tt[1]["tp_dbtp"],
                 tt[2]["name"], tt[2]["tp_dbtp"]))
        c5 = merge_c5_into_gate(rows, fails)
        if c5:
            print("C5-MERGE `_tools/spr43_audio/pcm/gate_result.json` ｜ rows %d→%d ｜ 全 %d 件口径：越界 %d 件，最高 %s %+.2f dBTP"
                  % (c5["rows_before"], c5["rows_after"], c5["n_checked"], c5["n_over"],
                     c5["top3"][0]["name"], c5["top3"][0]["tp_dbtp"]))
    md = os.path.join(OUT, "survey.md")
    with open(md, "w", encoding="utf-8") as fh:
        fh.write("# SPR43 音频台账机输出（`resources/audio/` 现网逐件实测）\n\n")
        fh.write("生成：`python production/sprint-43/tools/spr43_sfx_survey.py` ｜ 参考解码器：%s\n\n"
                 % (ff or "缺件"))
        fh.write("| file | ms | RMS dBFS | 采样峰 | dBTP | LUFS-I(本尺) | LUFS-I(ffmpeg) | ΔLU | L==R% | 18k dB | edge kHz |\n")
        fh.write("|---|---|---|---|---|---|---|---|---|---|---|\n")
        for r in rows:
            fh.write("| %s | %d | %.2f | %.2f | %.2f | %.3f | %s | %s | %.2f | %.1f | %.1f |\n"
                     % (r["name"], r["dur_ms"], r["rms_dbfs"], r["samp_peak_dbfs"], r["tp_dbtp"],
                        r["lufs_i"],
                        ("%.1f" % r["ref_lufs"]) if r["ref_lufs"] is not None else r["ref_short"],
                        ("%+.3f" % r["dev_lu"]) if r["dev_lu"] is not None else "—",
                        -1.0 if r["lr_equal_pct"] is None else r["lr_equal_pct"],
                        r["hi18_db"], r["edge_khz"]))
        fh.write("\n短件（<400 ms）参考侧 `NA(<400ms)`＝ffmpeg 门控块无解，⛔ 记成尺子失配。\n")
        if c5:
            fh.write("\nC5（真峰上界）逐件结果已并入 `_tools/spr43_audio/pcm/gate_result.json` 的**同一个 `rows`**："
                     "`covers` 列标覆盖面（BGM＝`C1-C3+C5`／SFX＝`C5`），rows %d→%d，全 %d 件越界 %d 件，"
                     "最高 `%s %+.2f dBTP`。\n" % (c5["rows_before"], c5["rows_after"], c5["n_checked"],
                                                  c5["n_over"], c5["top3"][0]["name"], c5["top3"][0]["tp_dbtp"]))
        else:
            fh.write("\nC5 并入闸产物＝**未发生**（`gate_result.json` 不在盘上／本件无 SFX 行／行完整性检查红未落盘），⛔ 把上面那句当已做。\n")
    js = os.path.join(OUT, "survey.json")
    with open(js, "w", encoding="utf-8") as fh:
        json.dump({"ffmpeg": ff, "ref_min_ms": REF_MIN_MS, "rows": rows, "fails": fails},
                  fh, ensure_ascii=False, indent=1)
    for f in fails:
        print("⚠ %s" % f)
    print("\n表格 %s ｜ 机器可读 %s" % (os.path.relpath(md, ROOT).replace("\\", "/"),
                                        os.path.relpath(js, ROOT).replace("\\", "/")))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
