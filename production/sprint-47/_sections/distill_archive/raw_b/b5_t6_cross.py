# -*- coding: utf-8 -*-
"""S47・票B：对方美术 vs 我方 T6 同口径实测对照（D1 色幅／D2 色相族明度级数）。
口径直接复用 t6/t6_pixel_baseline.py 的 hsv 与 D1/D2 定义（不另立标尺）。
只读 APK＋只读 T6 台账；产物落 Temp。"""
import collections
import json
import os
import re
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3"), os.path.join(HERE, "..", "t6")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
import b5_astcdec as astc  # noqa: E402
import b5_b2_boards as bb  # noqa: E402
from t6_pixel_baseline import hsv  # noqa: E402

BLK = {48: 4, 50: 6, 51: 8}
T6OUT = os.path.join(HERE, "..", "t6", "t6_pixel_baseline.txt")
OUT = os.path.join(HERE, "b5_t6_cross.json")


def d12(rgba, w, h):
    n = w * h
    full = set()
    opaq = set()
    vis_rgb = set()
    semi = 0
    fams = {}
    neutral = set()
    i = 0
    for _p in range(n):
        r, g, b, a = rgba[i], rgba[i + 1], rgba[i + 2], rgba[i + 3]
        i += 4
        if a > 0:
            full.add((r, g, b, a))
            vis_rgb.add((r, g, b))
            if a == 255:
                opaq.add((r, g, b, a))
            else:
                semi += 1
        if a >= 128:
            hh, ss, vv = hsv(r, g, b)
            lv = int(vv * 10)
            if ss >= 0.15:
                fams.setdefault(int(hh // 30) % 12, set()).add(lv)
            else:
                neutral.add(lv)
    lv = sorted((len(v) for v in fams.values()), reverse=True)
    return {"px": n, "vis_rgb": len(vis_rgb), "opaq": len(opaq),
            "semi_pct": round(100.0 * semi / n, 3), "fams": len(fams),
            "lv_dist": lv[:8], "n_ge2": sum(1 for x in lv if x >= 2),
            "n_ge3": sum(1 for x in lv if x >= 3), "neutral_lv": len(neutral)}


def our_side():
    """从 T6 台账里取我方各组的 D1 vis_rgb 与 D2 级数中位。"""
    grp = collections.defaultdict(lambda: {"n": 0, "vis": [], "ge3": [], "fams": [], "px": []})
    cur = "?"
    for ln in open(T6OUT, encoding="utf-8", errors="replace"):
        m = re.match(r"== 组 (\S+?)（", ln)
        if m:
            cur = m.group(1)
            continue
        if not ln.startswith("T6|") or "|d1" not in ln and "色:" not in ln:
            continue
        try:
            vis = int(re.search(r"可见RGB=(\d+)", ln).group(1))
            fams = int(re.search(r"色相族=(\d+)", ln).group(1))
            ge3 = int(re.search(r"≥3阶=(\d+)", ln).group(1))
            wh = re.search(r"\|(\d+)x(\d+)\|", ln)
        except AttributeError:
            continue
        g = grp[cur]
        g["n"] += 1
        g["vis"].append(vis)
        g["fams"].append(fams)
        g["ge3"].append(ge3)
        g["px"].append(int(wh.group(1)) * int(wh.group(2)) if wh else 0)
    med = lambda xs: sorted(xs)[len(xs) // 2] if xs else None
    return {k: {"n": v["n"], "vis_med": med(v["vis"]), "fams_med": med(v["fams"]),
                "ge3_med": med(v["ge3"]), "px_med": med(v["px"]),
                "vis_max": max(v["vis"]) if v["vis"] else None}
            for k, v in grp.items()}


def main():
    picks = json.loads(sys.argv[1]) if len(sys.argv) > 1 else [
        "unit_hero_aimi.asset", "unit_arab_fat.asset", "unit_ger_alartrobot2.asset",
        "unit_arab_fatstatue.spriteatlas", "unit_hero_adira.asset",
        "unit_pet_cat.psd", "unit_evil_princessDragon.asset", "unit_bat.asset"]
    cap = int(sys.argv[2]) if len(sys.argv) > 2 else 0
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    rows = []
    for core in picks:
        if core not in bundles:
            rows.append({"core": core, "err": "bundle not found"})
            continue
        try:
            got = list(bb.iter_textures(zf, bundles[core], core))
        except Exception as ex:
            rows.append({"core": core, "err": "%s: %s" % (type(ex).__name__, ex)})
            continue
        for meta, blob in got:
            w, h = meta.get("width"), meta.get("height")
            f = meta.get("fmt") or meta.get("textureformat")
            if not w or not h:
                continue
            if cap and max(w, h) > cap:
                continue
            try:
                if f == 4:
                    rgba = blob[:w * h * 4]
                else:
                    rgba, _st = astc.decode_image(blob, w, h, bw=BLK[f], bh=BLK[f])
            except Exception as ex:
                rows.append({"core": core, "name": meta.get("name"), "err": str(ex)[:80]})
                continue
            r = {"core": core, "name": meta.get("name"), "w": w, "h": h, "fmt": f}
            r.update(d12(rgba, w, h))
            rows.append(r)
    zf.close()
    ours = our_side()
    print("== 对方（战魂铭人）内联贴图・T6 同口径")
    print("%-34s %-10s %-6s %8s %6s %6s %6s %6s" %
          ("name", "dims", "fmt", "visRGB", "族", "≥3族", "中性级", "semi%"))
    for r in rows:
        if r.get("err"):
            print("%-34s ERR %s" % (str(r.get("name") or r["core"])[:34], r["err"]))
            continue
        print("%-34s %-10s %-6s %8d %6d %6d %6d %6.2f" %
              (str(r["name"])[:34], "%dx%d" % (r["w"], r["h"]), r["fmt"],
               r["vis_rgb"], r["fams"], r["n_ge3"], r["neutral_lv"], r["semi_pct"]))
    print("== 我方 T6 在册组（中位）")
    for k, v in sorted(ours.items()):
        print("%-14s n=%-3d px中位=%-8s visRGB中位=%-5s max=%-5s 族=%-3s ≥3族=%s"
              % (k, v["n"], v["px_med"], v["vis_med"], v["vis_max"], v["fams_med"], v["ge3_med"]))
    with open(OUT + ("s" if cap else ""), "w", encoding="utf-8", newline="\n") as fh:
        json.dump({"them": rows, "us": ours}, fh, ensure_ascii=False, indent=1)
    print("-> %s" % OUT)


if __name__ == "__main__":
    main()
