# -*- coding: utf-8 -*-
"""S47・票F・F5 步 3：贴图面（三种模式・都有时间盒・纯标准库＋票B 自写 ASTC 解码）。

    python an_f5_tex.py --mode fxhash   [--budget 1500] → f5_fx_tex.jsonl   （特效族 3943 件・只取尺寸/格式/md5・⛔ 解码）
    python an_f5_tex.py --mode fxpix    [--budget 900]  → f5_fx_pix.jsonl   （专用贴图组・真解码＋F2 同口径像素统计）
    python an_f5_tex.py --mode unithash [--budget 600]  → f5_unit_tex.jsonl （unit 533 册贴图 md5・跨族复用对账用）

口径：贴图身份＝blob 的 md5-16（同图必然同 hash）・尺寸/格式＝SerializedFile 里的
m_Width/m_Height/m_Format（48/50/51＝ASTC 4x4/6x6/8x8・4＝RGBA32・映射沿用 F2 的 BLK）・
像素统计只在 fxpix 跑・**直接 import F2 的 `hue_stats` 与票B 的 `d12`**（同函数＝同口径）・
只落聚合数・⛔ 对方像素入工程交付面・类面计数（Sprite/ParticleSystem 数）不在此件・由 `f5_scan.jsonl` 供。"""
import hashlib
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
import an_source as an  # noqa: E402

an.check()
pe = an.apply()
import b5_astcdec as astc  # noqa: E402
import b5_b2_boards as bb  # noqa: E402
from b5_t6_cross import d12  # noqa: E402
from an_f2_palette import hue_stats, BLK, STRIDE  # noqa: E402

ADDR = os.path.join(HERE, "f5_addr.jsonl")
PIX_GROUPS = ["graphiceffecttextureseparatelygroup", "commoneffectspritesgroup",
              "unitspritesgroup"]
O_FX = os.path.join(HERE, "f5_fx_tex.jsonl")
O_FP = os.path.join(HERE, "f5_fx_pix.jsonl")
O_UN = os.path.join(HERE, "f5_unit_tex.jsonl")


def rows(p):
    out = []
    if not os.path.exists(p):
        return out
    for ln in open(p, encoding="utf-8"):
        ln = ln.strip()
        if ln:
            try:
                out.append(json.loads(ln))
            except Exception:
                pass
    return out


def trow(name, meta, blob, extra):
    rec = dict(extra)
    f = meta.get("fmt") or meta.get("textureformat")
    rec["name"] = name
    rec["w"] = meta.get("width")
    rec["h"] = meta.get("height")
    rec["fmt"] = f
    rec["dbytes"] = len(blob)
    rec["md5"] = hashlib.md5(blob).hexdigest()[:16]
    return rec


def pix(rec, blob):
    w, h, f = rec["w"], rec["h"], rec["fmt"]
    if not w or not h:
        rec["dec_err"] = "no-size"
        return rec
    try:
        if f == 4:
            rgba = blob[:w * h * 4]
        else:
            rgba, _st = astc.decode_image(blob, w, h, bw=BLK[f], bh=BLK[f])
    except Exception as ex:
        rec["dec_err"] = "%s:%s" % (type(ex).__name__, str(ex)[:80])
        return rec
    rec["px"] = w * h
    rec.update({("x_" + k): v for k, v in d12(rgba, w, h).items()})
    rec.update(hue_stats(rgba, w, h, STRIDE))
    return rec


def main():
    av = sys.argv
    mode = av[av.index("--mode") + 1] if "--mode" in av else "fxhash"
    budget = float(av[av.index("--budget") + 1]) if "--budget" in av else 1500.0
    zf = zipfile.ZipFile(pe.APK, "r")
    t0 = time.time()
    n = nerr = 0
    trunc = False
    if mode == "unithash":
        out = open(O_UN, "w", encoding="utf-8", newline="\n")
        for core, entry in sorted(pe.list_unit_bundles(zf).items()):
            if time.time() - t0 > budget:
                trunc = True
                break
            try:
                got = list(bb.iter_textures(zf, entry, core))
            except Exception as ex:
                out.write(json.dumps({"core": core,
                                      "err": "%s:%s" % (type(ex).__name__, str(ex)[:90])},
                                     ensure_ascii=False) + "\n")
                nerr += 1
                continue
            for meta, blob in got:
                out.write(json.dumps(trow(meta.get("name"), meta, blob, {"core": core}),
                                     ensure_ascii=False) + "\n")
                n += 1
            if n % 200 == 0:
                print("[%s %d tex] %.0fs err=%d" % (mode, n, time.time() - t0, nerr), flush=True)
        out.close()
    else:
        addrs = [r for r in rows(ADDR)
                 if (mode == "fxpix") == (r["group"] in PIX_GROUPS)]
        out = open(O_FP if mode == "fxpix" else O_FX, "w", encoding="utf-8", newline="\n")
        for r in addrs:
            if time.time() - t0 > budget:
                trunc = True
                break
            try:
                got = list(bb.iter_textures(zf, r["path"], r["addr"]))
            except Exception as ex:
                out.write(json.dumps({"addr": r["addr"], "group": r["group"],
                                      "err": "%s:%s" % (type(ex).__name__, str(ex)[:90])},
                                     ensure_ascii=False) + "\n")
                nerr += 1
                continue
            for meta, blob in got:
                rec = trow(meta.get("name"), meta, blob,
                           {"group": r["group"], "addr": r["addr"]})
                if mode == "fxpix":
                    rec = pix(rec, blob)
                out.write(json.dumps(rec, ensure_ascii=False) + "\n")
                n += 1
            if n % 200 == 0:
                print("[%s %d tex] %.0fs err=%d" % (mode, n, time.time() - t0, nerr), flush=True)
        out.close()
    print("mode=%s rows=%d err=%d truncated=%s in %.0fs" % (mode, n, nerr, trunc, time.time() - t0))
    zf.close()


if __name__ == "__main__":
    main()
