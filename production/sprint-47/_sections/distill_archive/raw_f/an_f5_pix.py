# -*- coding: utf-8 -*-
"""S47・票F・F5 步 7：贴图面聚合＝复用・尺寸・像素密度（特效 vs 角色同一标尺）.
输入全在本目录：`f5_fx_tex.jsonl`（特效族贴图）・`f5_unit_tex.jsonl`（unit 533 册贴图）・
`f5_fx_pix.jsonl`（专用贴图组真解码）・`f5_scan.jsonl`（每册 Sprite 数）・`f2_palette.jsonl`（角色页像素统计・同函数）.
**贴图身份＝blob md5-16・同 hash 即同图**（不是名字相同）・像素统计与 F2 用同一批函数・
只落聚合数・⛔ 对方像素/色值明细进交付面。产物：`f5_pix.md`＋`f5_pix.json`。"""
import collections
import json
import math
import os

HERE = os.path.dirname(os.path.abspath(__file__))
F = {k: os.path.join(HERE, k) for k in
     ("f5_fx_tex.jsonl", "f5_unit_tex.jsonl", "f5_fx_pix.jsonl", "f5_scan.jsonl",
      "f2_palette.jsonl")}
O_MD = os.path.join(HERE, "f5_pix.md")
O_JS = os.path.join(HERE, "f5_pix.json")
FMT = {4: "RGBA32", 48: "ASTC4x4", 50: "ASTC6x6", 51: "ASTC8x8"}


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


def q(v, p):
    v = sorted(x for x in v if x is not None)
    if not v:
        return None
    return v[min(len(v) - 1, int(round(p * (len(v) - 1))))]


def dist(vals):
    v = [x for x in vals if x is not None]
    return {"n": len(v), "p10": q(v, .10), "p50": q(v, .50), "p90": q(v, .90),
            "max": max(v) if v else None, "min": min(v) if v else None}


def trio(d):
    return "%s/%s/%s" % (d["p10"], d["p50"], d["p90"])


def main():
    fx = [r for r in rows(F["f5_fx_tex.jsonl"]) if not r.get("err")]
    un = [r for r in rows(F["f5_unit_tex.jsonl"]) if not r.get("err")]
    fp = [r for r in rows(F["f5_fx_pix.jsonl"]) if not r.get("err")]
    sc = [r for r in rows(F["f5_scan.jsonl"]) if "cls" in r]
    pal = [r for r in rows(F["f2_palette.jsonl"]) if not r.get("err")]
    out = {}

    hx = collections.Counter(r["md5"] for r in fx)
    hu = collections.Counter(r["md5"] for r in un)
    shared = set(hx) & set(hu)
    grp_by_hash = collections.defaultdict(set)
    for r in fx:
        grp_by_hash[r["md5"]].add(r["group"])
    out["fx_tex"] = {"rows": len(fx), "uniq_md5": len(hx),
                     "reuse_ratio_pct": round(100.0 * (1 - len(hx) / max(1, len(fx))), 1),
                     "dup_ge2": sum(1 for v in hx.values() if v > 1),
                     "max_dup": max(hx.values()) if hx else 0,
                     "span_multi_group": sum(1 for v in grp_by_hash.values() if len(v) > 1)}
    out["unit_tex"] = {"rows": len(un), "uniq_md5": len(hu),
                       "reuse_ratio_pct": round(100.0 * (1 - len(hu) / max(1, len(un))), 1),
                       "max_dup": max(hu.values()) if hu else 0}
    out["fx_vs_unit_shared_md5"] = len(shared)
    out["fx_vs_unit_shared_bytes"] = sum(r["dbytes"] for r in fx if r["md5"] in shared)

    def area(rs):
        return [r["w"] * r["h"] for r in rs if r.get("w") and r.get("h")]
    out["fx_size"] = {"area_px": dist(area(fx)), "w": dist([r["w"] for r in fx]),
                      "h": dist([r["h"] for r in fx])}
    out["unit_size"] = {"area_px": dist(area(un)), "w": dist([r["w"] for r in un]),
                        "h": dist([r["h"] for r in un])}
    out["fx_fmt"] = collections.Counter(FMT.get(r["fmt"], r["fmt"]) for r in fx).most_common()
    out["unit_fmt"] = collections.Counter(FMT.get(r["fmt"], r["fmt"]) for r in un).most_common()
    out["fx_dbytes"] = dist([r["dbytes"] for r in fx])
    out["unit_dbytes"] = dist([r["dbytes"] for r in un])
    per_grp = collections.defaultdict(lambda: [0, 0, collections.Counter()])
    for r in fx:
        g = per_grp[r["group"]]
        g[0] += 1
        g[1] += r["dbytes"]
        g[2][r["md5"]] += 1
    out["by_group"] = {g: {"tex": v[0], "kb": round(v[1] / 1024.0, 1), "uniq_md5": len(v[2]),
                           "kb_per_uniq": round(v[1] / 1024.0 / max(1, len(v[2])), 1)}
                       for g, v in sorted(per_grp.items(), key=lambda x: -x[1][0])}

    spr = {}
    for r in sc:
        k = 0
        for kk, vv in r["cls"].items():
            if kk.split("|")[0] == "213":
                k += vv
        spr[r["addr"]] = k
    per_frame = []
    for r in fx:
        n = spr.get(r["addr"], 0)
        if n >= 2 and r.get("w") and r.get("h") and r["w"] * r["h"] >= 16 * n:
            per_frame.append((round(math.sqrt(r["w"] * r["h"] / float(n)), 1), n, r["group"], r["addr"]))
    out["fx_frame_side_px"] = dist([p[0] for p in per_frame])
    out["fx_sheet_rows"] = len(per_frame)
    out["fx_sheet_groups"] = collections.Counter(p[2] for p in per_frame).most_common()

    def dens(rs):
        rgb = [round(1000.0 * r["samp_rgb"] / r["samp_px"], 2) for r in rs
               if r.get("samp_px") and r.get("samp_rgb") is not None]
        wr = []
        for r in rs:
            wv, cv = r.get("warm_px", 0), r.get("cool_px", 0)
            if wv + cv:
                wr.append(round(wv / float(wv + cv), 3))
        op = [r["opaque_frac"] for r in rs if r.get("opaque_frac") is not None]
        fam = [0] * 12
        val = [0] * 8
        ach = tot = 0
        for r in rs:
            for i, x in enumerate(r.get("fam_px") or [0] * 12):
                fam[i] += x
            for i, x in enumerate(r.get("val_hist") or [0] * 8):
                val[i] += x
            ach += r.get("achro_px", 0)
            tot += r.get("samp_px", 0)
        return {"rows": len(rs), "rgb_per_1k": dist(rgb), "warm_frac": dist(wr),
                "opaque_frac": dist(op) if op else None,
                "achro_pct": round(100.0 * ach / tot, 1) if tot else None,
                "fam_pct": [round(100.0 * x / max(1, sum(fam)), 1) for x in fam],
                "val_pct": [round(100.0 * x / max(1, sum(val)), 1) for x in val]}
    out["pix_fx"] = dens(fp)
    out["pix_unit"] = dens(pal)

    json.dump(out, open(O_JS, "w", encoding="utf-8", newline="\n"), ensure_ascii=False, indent=1)
    L = ["# F5 贴图面聚合（现算于盘・与 F2 同函数同标尺）", ""]
    L.append("## 1 复用与独占（贴图身份＝blob md5-16）")
    L.append("")
    L.append("- 特效族贴图 **%d** 张・唯一 md5 **%d**（重复占 %s%%）・重复≥2 次的图 %d 张・"
             "最多一张被 %d 册共用・跨组共用的图 %d 张。"
             % (out["fx_tex"]["rows"], out["fx_tex"]["uniq_md5"], out["fx_tex"]["reuse_ratio_pct"],
                out["fx_tex"]["dup_ge2"], out["fx_tex"]["max_dup"],
                out["fx_tex"]["span_multi_group"]))
    L.append("- unit 族贴图 %d 张・唯一 %d（重复占 %s%%）。"
             % (out["unit_tex"]["rows"], out["unit_tex"]["uniq_md5"],
                out["unit_tex"]["reuse_ratio_pct"]))
    L.append("- 特效族与 unit 族**同 md5 的图：%d 张・%.2f MB**（这条＝特效是否直接吃角色图集）。"
             % (out["fx_vs_unit_shared_md5"], out["fx_vs_unit_shared_bytes"] / 1048576.0))
    L.append("")
    L.append("## 2 尺寸・格式・体积（特效 vs 角色）")
    L.append("")
    L.append("| 项 | 特效族 | unit 族 |")
    L.append("|---|---|---|")
    L.append("| 面积 px p10/p50/p90/max | %s / %s | %s / %s |"
             % (trio(out["fx_size"]["area_px"]), out["fx_size"]["area_px"]["max"],
                trio(out["unit_size"]["area_px"]), out["unit_size"]["area_px"]["max"]))
    L.append("| 宽 p10/p50/p90 | %s | %s |" % (trio(out["fx_size"]["w"]), trio(out["unit_size"]["w"])))
    L.append("| 高 p10/p50/p90 | %s | %s |" % (trio(out["fx_size"]["h"]), trio(out["unit_size"]["h"])))
    L.append("| 解码后字节 p10/p50/p90/max KB | %s / %s | %s / %s |"
             % (" / ".join("%.1f" % (x / 1024.0) for x in
                           (out["fx_dbytes"]["p10"], out["fx_dbytes"]["p50"], out["fx_dbytes"]["p90"])),
                "%.1f" % (out["fx_dbytes"]["max"] / 1024.0),
                " / ".join("%.1f" % (x / 1024.0) for x in
                           (out["unit_dbytes"]["p10"], out["unit_dbytes"]["p50"],
                            out["unit_dbytes"]["p90"])),
                "%.1f" % (out["unit_dbytes"]["max"] / 1024.0)))
    L.append("| 格式 | %s | %s |" % ("、".join("%s×%d" % e for e in out["fx_fmt"]),
                                     "、".join("%s×%d" % e for e in out["unit_fmt"])))
    L.append("")
    L.append("## 3 特效序列帧的单帧尺寸（该册一张页・面积÷Sprite 数后开方）")
    L.append("")
    a = out["fx_frame_side_px"]
    L.append("- 可算册 **%d**（分布：%s）・单帧边长 p10=%s／p50=%s／p90=%s／max=%s px・"
             "对照 F2 角色帧宽 p50=42／帧高 p50=47。口径：整册单页且帧等分・不等分册会偏・只作量级。"
             % (out["fx_sheet_rows"],
                "、".join("%s×%d" % e for e in out["fx_sheet_groups"]),
                a["p10"], a["p50"], a["p90"], a["max"]))
    L.append("")
    L.append("## 4 像素形态（`hue_stats`/`d12` 同函数・特效 %d 张 vs 角色 %d 页）"
             % (out["pix_fx"]["rows"], out["pix_unit"]["rows"]))
    L.append("")
    L.append("| 指标 | 特效 | 角色 |")
    L.append("|---|---|---|")
    L.append("| 每千抽样像素的唯一 RGB 数 p50 | %s | %s |"
             % (out["pix_fx"]["rgb_per_1k"]["p50"], out["pix_unit"]["rgb_per_1k"]["p50"]))
    L.append("| 暖色占有色像素比 p50 | %s | %s |"
             % (out["pix_fx"]["warm_frac"]["p50"], out["pix_unit"]["warm_frac"]["p50"]))
    if out["pix_fx"]["opaque_frac"]:
        L.append("| alpha≥128 抽样占比 | %s | %s |" % (out["pix_fx"]["opaque_frac"]["p50"],
                                                       "—（F2 未记该字段）"))
    L.append("| 中性色占比 | %s%% | %s%% |" % (out["pix_fx"]["achro_pct"], out["pix_unit"]["achro_pct"]))
    L.append("| 色相 12 族占比%% | %s | %s |" % (",".join(str(x) for x in out["pix_fx"]["fam_pct"]),
                                                 ",".join(str(x) for x in out["pix_unit"]["fam_pct"])))
    L.append("| 明度 8 档占比%% | %s | %s |" % (",".join(str(x) for x in out["pix_fx"]["val_pct"]),
                                                ",".join(str(x) for x in out["pix_unit"]["val_pct"])))
    L.append("")
    L.append("## 5 逐组贴图台账")
    L.append("")
    L.append("| group | 张数 | 解码后 KB | 唯一 md5 | 唯一图均 KB |")
    L.append("|---|---|---|---|---|")
    for g, d in out["by_group"].items():
        L.append("| `%s` | %d | %.1f | %d | %.1f |"
                 % (g, d["tex"], d["kb"], d["uniq_md5"], d["kb_per_uniq"]))
    L.append("")
    open(O_MD, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
    print("-> %s / %s" % (O_MD, O_JS))
    print(json.dumps({k: out[k] for k in ("fx_tex", "unit_tex", "fx_vs_unit_shared_md5",
                                          "fx_frame_side_px")}, ensure_ascii=False))


if __name__ == "__main__":
    main()
