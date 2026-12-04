#!/usr/bin/env python3
# SPR43 §2-C：sfx_reload 的 L==R 高等值率是「伪影」还是「半去相关失败」——本件复算记录 §6 的三条支撑数字。
# 跑法：python production/sprint-43/tools/spr43_k_law.py
# 只读 resources/，产物只落 _tools/spr43_audio/k_law.json。
import json
import os
import sys
import wave

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path.insert(0, HERE)
import numpy as np  # noqa: E402

AUDIO = os.path.join(ROOT, "resources", "audio")
MAXLAG = 32


def int_pairs(path):
    """直接取整型原值（⛔ 用 read_wav 的 float 反推整型——那是有损往返）。只对 16-bit 立论。"""
    with wave.open(path, "rb") as w:
        nch, sw, fs, nf = w.getnchannels(), w.getsampwidth(), w.getframerate(), w.getnframes()
        raw = w.readframes(nf)
    if sw != 2:
        raise SystemExit("本件只对 16-bit 立论：%s sampwidth=%s" % (path, sw))
    if nch != 2:
        raise SystemExit("本件只对 stereo 立论：%s nch=%d" % (path, nch))
    x = np.frombuffer(raw, dtype="<i2").astype(np.int64).reshape(-1, 2)
    return x[:, 0], x[:, 1], x.shape[0], fs


def best_lag(l, r):
    """返回（等值率最高的滞后，该等值率，该滞后下 corr）。lag>0 = R 比 L 晚 lag 个样本。"""
    best = (-1.0, 0, 0.0)
    for lag in range(-MAXLAG, MAXLAG + 1):
        if lag >= 0:
            a, b = l[: len(l) - lag or None], r[lag:]
        else:
            a, b = l[-lag:], r[: len(r) + lag]
        eq = float(np.mean(a == b))
        cr = float(np.corrcoef(a, b)[0, 1]) if len(a) > 2 and np.std(a) > 0 else 0.0
        if eq > best[0]:
            best = (eq, lag, cr)
    return best


LAWS = {
    "rint(0.985L)": lambda L: np.rint(0.985 * L).astype(np.int64),
    "trunc(0.985L)": lambda L: (0.985 * L).astype(np.int64),
    "round(985L/1000)": lambda L: np.rint(985 * L / 1000.0).astype(np.int64),
    "L-L//64": lambda L: L - (L // 64),
    "rint(L*63/64)": lambda L: np.rint(L * 63 / 64.0).astype(np.int64),
}


def main():
    out = {}
    names = sorted(f for f in os.listdir(AUDIO) if f.startswith("sfx_") and f.endswith(".wav"))
    print("sfx 件数（现读 ls）：%d" % len(names))
    print("%-18s %8s %9s %10s %9s %8s %10s %8s %9s" % ("件", "L==R%", "|L|<=33%", "k", "relL2%", "lag", "lag等值%", "corr", "等值|L|上界"))
    law_tot = {k: 0.0 for k in LAWS}
    for nm in names:
        li, ri, n, fs = int_pairs(os.path.join(AUDIO, nm))
        eqm = li == ri
        eq = float(np.mean(eqm)) * 100.0
        quiet = float(np.mean(np.abs(li) <= 33)) * 100.0
        k = float(np.dot(li, ri) / np.dot(li, li))
        rel2 = float(np.linalg.norm(0.985 * li - ri) / np.linalg.norm(ri)) * 100.0
        for lk, lf in LAWS.items():
            law_tot[lk] += float(np.mean(lf(li) != ri)) * 100.0
        eqbound = int(np.max(np.abs(li[eqm]))) if eqm.any() else 0
        eqb, lag, cr = best_lag(li, ri)
        out[nm] = dict(lr_equal_pct=round(eq, 2), quiet_le33_pct=round(quiet, 2), k=round(k, 6),
                       rel_l2_pct=round(rel2, 4), best_lag=lag, best_lag_eq_pct=round(eqb * 100.0, 2),
                       corr=round(cr, 6), eq_absL_bound=eqbound, n=int(n), fs=int(fs))
        print("%-18s %8.2f %8.2f %10.6f %9.4f %8d %10.2f %8.6f %9d" % (
            nm[:-4], eq, quiet, k, rel2, lag, eqb * 100.0, cr, eqbound))
    ks = sorted(set(v["k"] for v in out.values()))
    print("k 去重（round 6）：%s ｜ 极差 %.1e" % (ks, max(ks) - min(ks)))
    print("lag 去重：%s ｜ corr 最小：%s" % (
        sorted(set(v["best_lag"] for v in out.values())), min(v["corr"] for v in out.values())))
    print("整型律不符率（十件均值，无一到 0 ⇒ R 经浮点通路落位，非纯整型律）：")
    for lk in LAWS:
        print("   %-16s %6.2f %%" % (lk, law_tot[lk] / max(1, len(names))))
    dst = os.path.join(ROOT, "_tools", "spr43_audio", "k_law.json")
    os.makedirs(os.path.dirname(dst), exist_ok=True)
    with open(dst, "w", encoding="utf-8") as fh:
        json.dump(out, fh, ensure_ascii=False, indent=1)
    print("落盘 %s 件" % len(out))


if __name__ == "__main__":
    main()
