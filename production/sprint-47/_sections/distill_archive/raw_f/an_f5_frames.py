# -*- coding: utf-8 -*-
"""S47・票F・F5 步 10：帧数档归并＋与票E clips 的对账（要求④＝特效侧帧数档并入票E 同口径）。
输入全在盘上：`f5_mono.jsonl`（本件步 6 落的 class 114 字段）・
`../blade5_motion/b5m_clips.jsonl`（票E 逐 clip 帧数）・`../blade5_motion/b5m_clip_fields.json`
（票E 的 packages／clips 计数）・`f5_scan.jsonl`（每册类计数＋MonoScript 名录）。
**三条对账**：① SpriteAnimPackage 物件数 == 票E packages・② Σ `_c106` 长度 == 票E clips・
③ 按 `_c427`（＝票E 的 pkg 名）逐 unit join・两边 clip 条数是否相等。
**档界沿用票E §2 的五档**（微≤3／短4-6／中7-12／长13-24／极长25+）・特效侧只把
`SpriteFrameAnim.spriteArray` 长度放进同一把尺子・⛔ 自创档位・⛔ 拿帧图像素反推帧数。
产物：`f5_frames.md`＋`f5_frames.json`。"""
import collections
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
MONO = os.path.join(HERE, "f5_mono.jsonl")
CEN = os.path.join(HERE, "f5_mono_census.json")
SCAN = os.path.join(HERE, "f5_scan.jsonl")
E_CLIP = os.path.join(HERE, "..", "blade5_motion", "b5m_clips.jsonl")
E_FLD = os.path.join(HERE, "..", "blade5_motion", "b5m_clip_fields.json")
O_MD = os.path.join(HERE, "f5_frames.md")
O_JS = os.path.join(HERE, "f5_frames.json")
DRIVERS = ["SpriteFrameAnim", "GraphicEffect", "CompositeGraphicEffect",
           "LineRendererGraphicEffect", "RandomPickGameObject", "GrabOpaqueTexture",
           "ParticleEx_Audio", "SpriteAnimPackage", "LevelRootScaleTool",
           "NetworkSprite", "TransformShadow"]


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
            "min": min(v) if v else None, "max": max(v) if v else None,
            "uniq": len(set(v))}


def bucket(n):
    if n is None:
        return None
    if n <= 3:
        return "微≤3"
    if n <= 6:
        return "短4-6"
    if n <= 12:
        return "中7-12"
    if n <= 24:
        return "长13-24"
    return "极长25+"


def buckets(vals):
    c = collections.Counter(bucket(x) for x in vals if x is not None)
    t = sum(c.values()) or 1
    return [(k, c[k], round(100.0 * c[k] / t, 1)) for k in ("微≤3", "短4-6", "中7-12",
                                                            "长13-24", "极长25+")]


def numv(v, mode="float"):
    """fields 里的 `('num', i, f, tag)` → 按步 6 census 的 `view` 结论取一个读数・
    ⛔ 在这里另立判读规则（规则只在 `an_f5_mono.view()` 里・结论落在 `f5_mono_census.json`）。"""
    if isinstance(v, list) and v and v[0] == "num":
        return v[1] if mode == "int" else v[2]
    return None


def lenv(v):
    if isinstance(v, list) and v and v[0] in ("len", "pptrarr"):
        return v[1]
    return None


def main():
    mono = rows(MONO)
    cen = json.load(open(CEN, encoding="utf-8")) if os.path.exists(CEN) else {"scripts": {}}
    # 数值取 int 还是 float＝步 6 的判读结论（`f5_mono_census.json` 的 `view`）・本件不另立规则
    MODE = {(sn, k): ("int" if d["view"] == "int" else "float")
            for sn, v in cen["scripts"].items() for k, d in v.get("num_fields", {}).items()}
    # ── 1 unit 侧：SpriteAnimPackage ─────────────────────────────────
    pkg = {}
    for r in mono:
        if r["script"] != "SpriteAnimPackage":
            continue
        nm = r["fields"].get("_c427")
        pkg[nm if isinstance(nm, str) and nm else r["addr"]] = lenv(r["fields"].get("_c106"))
    e_rows = rows(E_CLIP)
    e_fld = json.load(open(E_FLD, encoding="utf-8")) if os.path.exists(E_FLD) else {}
    e_by_pkg = collections.Counter(c["pkg"] for c in e_rows)
    e_frames = [c.get("n_frames") for c in e_rows]
    both = [k for k in pkg if k in e_by_pkg]
    agree = sum(1 for k in both if pkg[k] == e_by_pkg[k])
    dif = sorted([(k, pkg[k], e_by_pkg[k]) for k in both if pkg[k] != e_by_pkg[k]],
                 key=lambda x: -abs(x[1] - x[2]))[:10]
    out = {"recon": {"f5_pkg_objs": len(pkg), "e_packages": e_fld.get("packages"),
                     "f5_sum_clips": sum(v for v in pkg.values() if v),
                     "e_clips": e_fld.get("clips"), "e_clip_rows": len(e_rows),
                     "joined_units": len(both), "agree_units": agree,
                     "disagree_examples": dif,
                     "f5_only": sorted(set(pkg) - set(e_by_pkg))[:10],
                     "e_only": sorted(set(e_by_pkg) - set(pkg))[:10]},
           "unit_clips_per_pkg": dist([v for v in pkg.values() if v is not None]),
           "unit_clips_per_pkg_buckets": buckets([v for v in pkg.values() if v is not None]),
           "e_frames_per_clip": dist(e_frames),
           "e_frames_buckets": buckets(e_frames)}

    # ── 2 fx 侧：SpriteFrameAnim 帧数与速率 ──────────────────────────
    sfa = [r for r in mono if r["script"] == "SpriteFrameAnim"]
    mv = lambda r, k: numv(r["fields"].get(k), MODE.get(("SpriteFrameAnim", k), "float"))
    fr = [lenv(r["fields"].get("spriteArray")) for r in sfa]
    sp = [mv(r, "speed") for r in sfa]
    rt = collections.Counter(mv(r, "runningType") for r in sfa)
    per_grp = collections.defaultdict(lambda: {"n": 0, "frames": [], "speed": []})
    for r in sfa:
        g = per_grp[r["group"]]
        g["n"] += 1
        g["frames"].append(lenv(r["fields"].get("spriteArray")))
        g["speed"].append(mv(r, "speed"))
    out["fx_spriteFrameAnim"] = {"objs": len(sfa), "bundles": len({r["addr"] for r in sfa}),
                                 "views": {k: MODE.get(("SpriteFrameAnim", k))
                                           for k in ("speed", "runningType")},
                                 "frames": dist(fr), "frames_buckets": buckets(fr),
                                 "speed": dist(sp),
                                 "speed_hist": collections.Counter(
                                     [round(x, 3) for x in sp if x is not None]).most_common(12),
                                 "runningType_hist": sorted(rt.items(), key=lambda x: -(x[1] or 0)),
                                 "frames_ge_unit_p50_pct": round(
                                     100.0 * sum(1 for x in fr if x and x >= out["e_frames_per_clip"]["p50"])
                                     / max(1, len([x for x in fr if x])), 1)}
    out["fx_by_group"] = {g: {"objs": v["n"], "frames": dist(v["frames"]),
                              "speed": dist(v["speed"])}
                          for g, v in sorted(per_grp.items(), key=lambda x: -x[1]["n"])}

    # ── 3 每册驱动类矩阵（f5_scan 的 MonoScript 名录 × 类计数）・要求③ ──
    sc = [r for r in rows(SCAN) if "cls" in r]
    mat = collections.defaultdict(lambda: {"bundles": 0, "bytes": 0, "objs_ps": 0, "objs_spr": 0,
                                           "bundles_has": collections.Counter()})
    for r in sc:
        g = mat[r["group"]]
        g["bundles"] += 1
        g["bytes"] += r["bytes"]
        names = {s.split("|")[0] for s in r.get("scripts", [])}
        for k, v in r["cls"].items():
            cid = k.split("|")[0]
            if cid == "198":
                g["objs_ps"] += v
            elif cid == "213":
                g["objs_spr"] += v
        for d in DRIVERS:
            if d in names:
                g["bundles_has"][d] += 1
    out["driver_matrix"] = {g: {"bundles": v["bundles"], "mb": round(v["bytes"] / 1048576.0, 1),
                                "ps_objs": v["objs_ps"], "sprite_objs": v["objs_spr"],
                                "has": v["bundles_has"].most_common()}
                            for g, v in sorted(mat.items(), key=lambda x: -x[1]["bundles"])}

    json.dump(out, open(O_JS, "w", encoding="utf-8", newline="\n"),
              ensure_ascii=False, indent=1)

    R = out["recon"]
    L = ["# F5 帧数档归并（特效侧并入票E clips 同口径・现算于盘）", ""]
    L.append("## 0 与票E 的对账（两条独立路线必须同数）")
    L.append("")
    L.append("| 项 | F5（class 114 `SpriteAnimPackage`） | 票E（class 74／struct 逐 clip） |")
    L.append("|---|---|---|")
    L.append("| 动作包物件数 | %d | %s |" % (R["f5_pkg_objs"], R["e_packages"]))
    L.append("| clip 总数 | %d | %s（jsonl %d 行） |"
             % (R["f5_sum_clips"], R["e_clips"], R["e_clip_rows"]))
    L.append("| 按 unit 名 join | %d 个 unit・其中条数一致 %d（%s%%） | — |"
             % (R["joined_units"], R["agree_units"],
                round(100.0 * R["agree_units"] / max(1, R["joined_units"]), 1)))
    L.append("")
    L.append("- 只在 F5 出现：%s・只在票E 出现：%s"
             % ("、".join("`%s`" % x for x in R["f5_only"]) or "无",
                "、".join("`%s`" % x for x in R["e_only"]) or "无"))
    if R["disagree_examples"]:
        L.append("- 不一致样例：%s" % "、".join("`%s` %s vs %s" % e for e in R["disagree_examples"]))
    L.append("")
    L.append("## 1 两条不同的「帧数」轴（别混）")
    L.append("")
    L.append("| 轴 | 计什么 | n | p10 | p50 | p90 | max |")
    L.append("|---|---|---|---|---|---|---|")
    a = out["unit_clips_per_pkg"]
    L.append("| unit 侧・每动作包几条 clip | `SpriteAnimPackage._c106` 长度 | %d | %s | %s | %s | %s |"
             % (a["n"], a["p10"], a["p50"], a["p90"], a["max"]))
    b = out["e_frames_per_clip"]
    L.append("| unit 侧・每条 clip 几帧（票E） | `n_frames` | %d | %s | %s | %s | %s |"
             % (b["n"], b["p10"], b["p50"], b["p90"], b["max"]))
    c = out["fx_spriteFrameAnim"]["frames"]
    L.append("| **特效侧・每个序列帧组件几帧** | `SpriteFrameAnim.spriteArray` 长度 | %d | %s | %s | %s | %s |"
             % (c["n"], c["p10"], c["p50"], c["p90"], c["max"]))
    d = out["fx_spriteFrameAnim"]["speed"]
    L.append("| 特效侧・每秒几帧 | `SpriteFrameAnim.speed`（步 6 判读＝%s）・%d 个值 | %d | %s | %s | %s | %s |"
             % (out["fx_spriteFrameAnim"]["views"]["speed"], d["uniq"], d["n"], d["p10"],
                d["p50"], d["p90"], d["max"]))
    L.append("")
    L.append("## 2 同一把尺子的五档（票E §2 档界原样）")
    L.append("")
    L.append("| 档 | unit clip 帧数 | 特效 spriteArray 帧数 | unit 每包 clip 条数 |")
    L.append("|---|---|---|---|")
    for i, key in enumerate(("微≤3", "短4-6", "中7-12", "长13-24", "极长25+")):
        L.append("| %s | %d（%s%%） | %d（%s%%） | %d（%s%%） |"
                 % (key, out["e_frames_buckets"][i][1], out["e_frames_buckets"][i][2],
                    out["fx_spriteFrameAnim"]["frames_buckets"][i][1],
                    out["fx_spriteFrameAnim"]["frames_buckets"][i][2],
                    out["unit_clips_per_pkg_buckets"][i][1],
                    out["unit_clips_per_pkg_buckets"][i][2]))
    L.append("")
    L.append("- 特效侧帧数 ≥ unit 侧 clip 帧数中位（%s）的占比 **%s%%**。"
             % (b["p50"], out["fx_spriteFrameAnim"]["frames_ge_unit_p50_pct"]))
    L.append("- `speed` 取值分布：%s" % "、".join("%s×%d" % e
                                              for e in out["fx_spriteFrameAnim"]["speed_hist"]))
    L.append("- `runningType` 取值分布：%s" % "、".join("%s×%s" % e
                                                    for e in out["fx_spriteFrameAnim"]["runningType_hist"]))
    L.append("")
    L.append("## 3 逐组驱动类矩阵（册数×MonoScript 名录・要求③的分工面）")
    L.append("")
    L.append("| group | 册 | MB | 粒子物件 | Sprite 物件 | 含驱动类的册数 |")
    L.append("|---|---|---|---|---|---|")
    for g, v in out["driver_matrix"].items():
        L.append("| `%s` | %d | %.1f | %d | %d | %s |"
                 % (g, v["bundles"], v["mb"], v["ps_objs"], v["sprite_objs"],
                    "、".join("%s×%d" % e for e in v["has"][:6]) or "—"))
    L.append("")
    L.append("## 4 SpriteFrameAnim 逐组档位")
    L.append("")
    L.append("| group | 组件数 | 帧数 p10/p50/p90/max | speed p50/max |")
    L.append("|---|---|---|---|")
    for g, v in out["fx_by_group"].items():
        L.append("| `%s` | %d | %s/%s/%s/%s | %s/%s |"
                 % (g, v["objs"], v["frames"]["p10"], v["frames"]["p50"], v["frames"]["p90"],
                    v["frames"]["max"], v["speed"]["p50"], v["speed"]["max"]))
    L.append("")
    open(O_MD, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
    print("-> %s / %s" % (O_MD, O_JS))
    print("recon pkg=%s/%s clips=%s/%s join=%d agree=%d"
          % (R["f5_pkg_objs"], R["e_packages"], R["f5_sum_clips"], R["e_clips"],
             R["joined_units"], R["agree_units"]))
    print("fx frames p10/p50/p90/max = %s/%s/%s/%s・speed p50=%s"
          % (c["p10"], c["p50"], c["p90"], c["max"], d["p50"]))


if __name__ == "__main__":
    main()
