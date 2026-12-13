# -*- coding: utf-8 -*-
"""S47・票B B2 批量：APK → 内联贴图 → ASTC/RGBA32 解码 → 4×目视板 → 逐件快统。
可续跑：已存在的板跳过；b5_board_manifest.jsonl 逐件追加（六字段指纹）。
只读 APK、纯标准库、产物只落 Temp。
用法：python b5_b2_batch.py [only_filter] [max_n]
"""
import hashlib
import json
import os
import re
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
import b5_astcdec as astc  # noqa: E402
import b5_b1_selftest as b1  # noqa: E402
import b5_b2_boards as bb  # noqa: E402

BOARD_DIR = os.path.join(HERE, "boards")
MANIFEST = os.path.join(HERE, "b5_board_manifest.jsonl")
BLK = {48: 4, 50: 6, 51: 8}


def safe(s):
    return re.sub(r"\W+", "_", str(s or "tex"))[:56]


def fp(path):
    b = open(path, "rb").read()
    return "%dB・md5-8=%s・sha256-8=%s・LF=%d・TAB=%d・CR=%d" % (
        len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
        b.count(10), b.count(9), b.count(13))


def scale_for(w, h, cap=2048):
    m = max(w, h)
    for k in (4, 2, 1):
        if m * k <= cap:
            return k
    return 1


def upscale(rgba, w, h, k):
    if k == 1:
        return rgba, w, h
    W, H = w * k, h * k
    out = bytearray(W * H * 4)
    for y in range(H):
        src = (y // k) * w * 4
        line = bytearray()
        for x in range(w):
            line += rgba[src + x * 4:src + x * 4 + 4] * k
        out[y * W * 4:(y + 1) * W * 4] = line
    return bytes(out), W, H


def stats_rgba(rgba, w, h, stride=3):
    n = w * h
    az = ap = af = 0
    uniq = set()
    lum_sum = 0
    lums = [0] * n
    i = 0
    for p in range(n):
        r, g, b, a = rgba[i], rgba[i + 1], rgba[i + 2], rgba[i + 3]
        i += 4
        if a == 0:
            az += 1
        elif a == 255:
            af += 1
        else:
            ap += 1
        if len(uniq) < 4096:
            uniq.add((r >> 2, g >> 2, b >> 2))
        lu = (r * 77 + g * 150 + b * 28) >> 8
        lum_sum += lu
        lums[p] = lu
    hi = tot = 0
    for y in range(0, h - 1, stride):
        base = y * w
        for x in range(0, w - 1, 2):
            tot += 1
            if abs(lums[base + x] - lums[base + x + 1]) > 24:
                hi += 1
    mean = lum_sum / max(1, n)
    var = sum((v - mean) ** 2 for v in lums) / max(1, n)
    return {"n_px": n, "alpha_zero": az, "alpha_part": ap, "alpha_full": af,
            "uniq_rgb6b": len(uniq), "lum_mean": round(mean, 1),
            "lum_std": round(var ** 0.5, 1), "hf_ratio": round(hi / max(1, tot), 4)}


def main():
    filt = sys.argv[1] if len(sys.argv) > 1 else ""
    maxn = int(sys.argv[2]) if len(sys.argv) > 2 else 10 ** 9
    if not os.path.isdir(BOARD_DIR):
        os.makedirs(BOARD_DIR)
    done = set()
    if os.path.exists(MANIFEST):
        for ln in open(MANIFEST, encoding="utf-8"):
            try:
                done.add(json.loads(ln)["key"])
            except Exception:
                pass
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    t0 = time.time()
    ndec = nskip = nfail = 0
    mf = open(MANIFEST, "a", encoding="utf-8")
    ff = open(os.path.join(HERE, "b5_board_failures.jsonl"), "a", encoding="utf-8")
    for core in sorted(bundles):
        if filt and filt not in core:
            continue
        try:
            it = list(bb.iter_textures(zf, bundles[core], core))
        except Exception as ex:
            print("BUNDLE-ERR %s %s: %s" % (core, type(ex).__name__, ex), flush=True)
            continue
        for rec, blob in it:
            f = rec.get("fmt") or rec.get("textureformat")
            w, h = rec.get("width") or 0, rec.get("height") or 0
            key = "%s|%s|%dx%d|%s" % (core, rec.get("name"), w, h,
                                      hashlib.md5(blob).hexdigest()[:8])
            if key in done:
                nskip += 1
                continue
            if ndec >= maxn:
                break
            out = "%s__%s__%dx%d.png" % (safe(core), safe(rec.get("name")), w, h)
            try:
                if f == 4:
                    rgba = blob[:w * h * 4]
                    st = {"blocks": 0, "raw_rgba32": 1}
                elif f in BLK:
                    rgba, st = astc.decode_image(blob, w, h, bw=BLK[f], bh=BLK[f])
                else:
                    raise ValueError("unhandled fmt %s" % f)
                k = scale_for(w, h)
                comp = b1.checker_composite(rgba, w, h)
                up, W, H = upscale(comp, w, h, k)
                path = os.path.join(BOARD_DIR, out)
                b1.png_write(path, W, H, up)
                row = {"key": key, "core": core, "name": rec.get("name"), "w": w, "h": h,
                       "fmt": f, "blk": BLK.get(f, 0), "blob_len": len(blob),
                       "blob_md5": hashlib.md5(blob).hexdigest()[:8], "scale": k,
                       "board": out, "board_px": [W, H], "dec_blocks": st.get("blocks"),
                       "dec_void": st.get("void"), "dec_error": st.get("error"),
                       "stats": stats_rgba(rgba, w, h), "fp": fp(path)}
                mf.write(json.dumps(row, ensure_ascii=False) + "\n")
                mf.flush()
                ndec += 1
                if ndec % 10 == 0 or ndec <= 3:
                    print("[%d] %s %dx%d fmt=%s x%d %.0fs err=%s" % (
                        ndec, out, w, h, f, k, time.time() - t0, row["dec_error"]), flush=True)
            except Exception as ex:
                nfail += 1
                ff.write(json.dumps({"key": key, "core": core, "name": rec.get("name"),
                                     "w": w, "h": h, "fmt": f, "fail": "%s: %s"
                                     % (type(ex).__name__, ex)}, ensure_ascii=False) + "\n")
                ff.flush()
                print("FAIL %s: %s" % (out, ex), flush=True)
        if ndec >= maxn:
            break
    mf.close()
    ff.close()
    zf.close()
    print("decoded=%d skipped=%d failed=%d in %.0fs -> %s"
          % (ndec, nskip, nfail, time.time() - t0, MANIFEST), flush=True)


if __name__ == "__main__":
    main()
