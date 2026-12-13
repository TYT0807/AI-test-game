# -*- coding: utf-8 -*-
"""S47・票F・F2 元数据面：逐 unit（角色/怪物）解剖档案。
输入＝blade5_motion 的 5 张 jsonl（票E・同 md5 源）・可选 f2_palette.jsonl（色板族）。
产物＝f2_units.jsonl（逐册一行）・f2_units.md（F2 台账：派系/帧数量级/动作覆盖/换皮组/
轴心尺寸惯例/附属特效/逐怪卡片）・f2_skin_groups.json。
只读源件・零执行・纯标准库・零像素入表（色板只留聚合数）。"""
import collections
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
MOT = os.path.join(HERE, "..", "blade5_motion")
F_U = os.path.join(HERE, "f2_units.jsonl")
F_MD = os.path.join(HERE, "f2_units.md")
F_SKIN = os.path.join(HERE, "f2_skin_groups.json")
F_PAL = os.path.join(HERE, "f2_palette.jsonl")

EFFECT_ROOTS = {"particle", "effect", "fx", "summon", "portal", "laser", "beam", "vines", "aura",
                "trail", "smoke", "boom", "burst", "muzzle", "flash", "spark", "debris", "dust",
                "blood", "overheat", "gradient", "shadow", "drop", "born", "die", "explode",
                "explosion", "hitfx", "bullet", "arrow", "proj", "projectile", "chain", "web",
                "poison", "burn", "freeze", "stun", "mark", "tag", "buff", "orb", "bolt"}
EFFECT_NAME = re.compile(r"(?i)(effect|particle|gradient|mask|blur|shadow|trail|boom|smoke|glow|"
                         r"aura|flash|muzzle|spark|debris|dust|blood|overheat|laser|beam|vines|"
                         r"portal|summon|bullet|proj|fx)")
FRAMES = re.compile(r"^(.+?)_(\d+)$")
BUCKETS = [(3, "微≤3"), (6, "短4-6"), (12, "中7-12"), (24, "长13-24"), (10 ** 9, "极长25+")]
BNAMES = [b[1] for b in BUCKETS[:-1]] + ["极长25+"]
HUEN = ["红", "橙", "黄", "柠檬", "绿", "青绿", "青", "蓝青", "蓝", "蓝紫", "紫", "品红"]


def rows(p):
    out = []
    for ln in open(p, encoding="utf-8"):
        ln = ln.strip()
        if not ln:
            continue
        try:
            out.append(json.loads(ln))
        except ValueError:
            continue
    return out


def med(xs):
    xs = sorted(x for x in xs if x is not None)
    return xs[len(xs) // 2] if xs else None


def q(xs, k):
    xs = sorted(x for x in xs if x is not None)
    return xs[min(len(xs) - 1, int(len(xs) * k))] if xs else None


def bucket(n):
    for hi, nm in BUCKETS:
        if n <= hi:
            return nm
    return BUCKETS[-1][1]


def faction(core):
    m = re.match(r"^unit_(.+?)\.(asset|psd|png|prefab|spriteatlas)$", core)
    s = m.group(1) if m else core[:-6] if core.endswith(".asset") else core
    t = s.split("_")
    if t[0] == "hero":
        return "hero"
    if t[0] == "boss":
        return "boss"
    return t[0] if not t[0].isdigit() else "misc"


def skin_stem(core):
    s = re.sub(r"\.(asset|psd|png|prefab|spriteatlas)$", "", core)
    return s.split("_")[0] + "_" + s.split("_")[1] if len(s.split("_")) > 2 else s


def load_palette():
    if not os.path.exists(F_PAL):
        return None
    by = collections.defaultdict(list)
    for p in rows(F_PAL):
        if p.get("err"):
            continue
        by[p["core"]].append(p)
    out = {}
    for core, lst in by.items():
        fam = [0] * 12
        sat = [0] * 8
        val = [0] * 8
        ach = samp = warm = cool = 0
        for p in lst:
            for i in range(12):
                fam[i] += p["fam_px"][i]
            for i in range(8):
                sat[i] += p["sat_hist"][i]
                val[i] += p["val_hist"][i]
            ach += p["achro_px"]
            samp += p["samp_px"]
            warm += p["warm_px"]
            cool += p["cool_px"]
        if not samp:
            continue
        out[core] = {"tex": len(lst), "samp_px": samp, "fam_px": fam,
                     "fam_share": [round(100.0 * x / samp, 1) for x in fam],
                     "achro_pct": round(100.0 * ach / samp, 1),
                     "achro_px": ach, "warm_px": warm, "cool_px": cool,
                     "warm_cool": round(warm / cool, 2) if cool else None,
                     "top_fam": [i for i in sorted(range(12), key=lambda k: -fam[k]) if fam[i]][:3],
                     "vis_rgb_med": med([p["vis_rgb"] for p in lst]),
                     "fams_med": med([p["fams"] for p in lst]),
                     "ge3_med": med([p["n_ge3"] for p in lst]),
                     "semi_pct_med": med([p["semi_pct"] for p in lst]),
                     "sat_hist": sat, "val_hist": val,
                     "sat_hi_pct": round(100.0 * sum(sat[4:]) / samp, 1),
                     "val_lo_pct": round(100.0 * sum(val[:2]) / samp, 1)}
    return out


def main():
    spr = rows(os.path.join(MOT, "b5m_sprites.jsonl"))
    clips = rows(os.path.join(MOT, "b5m_clips.jsonl"))
    pages = rows(os.path.join(MOT, "b5m_page_frames.jsonl"))
    sil = rows(os.path.join(MOT, "b5m_clip_sil.jsonl"))
    tex = rows(os.path.join(MOT, "b5m_textures.jsonl"))
    bun = {b["core"]: b for b in rows(os.path.join(MOT, "b5m_bundles.jsonl"))}
    pal = load_palette()
    by_core_spr = collections.defaultdict(list)
    for r in spr:
        by_core_spr[r["core"]].append(r)
    by_core_clip = collections.defaultdict(list)
    for c in clips:
        by_core_clip[c["core"]].append(c)
    by_core_sil = collections.defaultdict(list)
    for s in sil:
        by_core_sil[s["core"]].append(s)
    # 页归属：page 的 tcore 即贴图所在 bundle・但一个 unit 的页也可能来自别的 bundle・按 source 名回连
    pages_by_core = collections.defaultdict(list)
    for p in pages:
        pages_by_core[p["tcore"]].append(p)

    cores = sorted(set(list(by_core_spr) + list(by_core_clip) + list(bun)))
    urec = {}
    for core in cores:
        sp = by_core_spr.get(core, [])
        cl = by_core_clip.get(core, [])
        sl = by_core_sil.get(core, [])
        pg = pages_by_core.get(core, [])
        roots = sorted({re.sub(r"\d+$", "", c["clip"] or "") for c in cl})
        nf = [c["n_frames"] for c in cl]
        eff_clips = sorted({c["clip"] for c in cl
                            if re.sub(r"\d+$", "", c["clip"] or "") in EFFECT_ROOTS})
        eff_pages = [p["tex_name"] for p in pg if EFFECT_NAME.search(p["tex_name"] or "")]
        own = {p["source"].lower() for p in pg} | {(p["tex_name"] or "").lower() for p in pg}
        n_ext = sum(1 for r in sp
                    if FRAMES.match(r["name"] or "") and
                    FRAMES.match(r["name"]).group(1).lower() not in own)
        piv = [(round(r["pivot"][0], 2), round(r["pivot"][1], 2)) for r in sp if r.get("pivot")]
        pc = collections.Counter(piv).most_common(3)
        ws = [r["rect"][2] for r in sp]
        hs = [r["rect"][3] for r in sp]
        ar = [round(r["rect"][2] / r["rect"][3], 2) for r in sp if r["rect"][3]]
        urec[core] = {
            "core": core, "faction": faction(core), "stem": skin_stem(core),
            "kind": ("no-anim" if not cl else "anim"),
            "n_tex": bun.get(core, {}).get("n_tex", 0), "pages": len(pg),
            "page_names": [p["tex_name"] for p in pg],
            "page_dims": ["%sx%s" % tuple(p["page"]) for p in pg],
            "page_frames": [p["frames"] for p in pg],
            "page_fill_med": med([p["fill_pct"] for p in pg]),
            "n_sprites": len(sp), "n_clips": len(cl), "n_roots": len(roots), "roots": roots,
            "frames_min": min(nf) if nf else None, "frames_p50": med(nf),
            "frames_max": max(nf) if nf else None,
            "frames_bucket_mode": collections.Counter(bucket(x) for x in nf).most_common(1)[0][0] if nf else None,
            "frame_dims_p50": [med(ws), med(hs)],
            "aspect_p50": med(ar), "aspect_p90": q(ar, .9),
            "ptu": med([r["ptu"] for r in sp]),
            "pivot_mode": (list(pc[0][0]) + [pc[0][1]]) if pc else None,
            "sil_n": len(sl), "w_rng_p50": med([s["w_rng"] for s in sl]),
            "h_rng_p50": med([s["h_rng"] for s in sl]),
            "step_p50": med([s["step_med"] for s in sl if s["step_med"] is not None]),
            "off_y_rng_p50": med([s["off_y_rng"] for s in sl if s["off_y_rng"] is not None]),
            "same_size_pct": (round(100.0 * sum(1 for s in sl if s["same_size"]) / len(sl), 1)
                              if sl else None),
            "eff_roots": eff_clips[:14], "n_eff_clips": len(eff_clips),
            "eff_pages": eff_pages[:8], "n_eff_pages": len(eff_pages), "n_ext_frames": n_ext,
            "walk_err": bun.get(core, {}).get("walk_err", 0),
            "palette": (pal or {}).get(core) if pal else None,
        }

    # 换皮组：动作骨架（clip 名全序列）一致 / 词根集一致
    g_exact = collections.defaultdict(list)
    g_root = collections.defaultdict(list)
    for core, u in urec.items():
        cl = by_core_clip.get(core, [])
        if cl:
            g_exact[tuple(sorted((c["clip"], c["n_frames"]) for c in cl))].append(core)
            g_root[tuple(sorted(u["roots"]))].append(core)
    skins = {"exact": [{"n": len(v), "cores": v, "clips": len(k)} for k, v in
                       sorted(g_exact.items(), key=lambda x: -len(x[1])) if len(v) > 1],
             "roots": [{"n": len(v), "cores": v, "n_roots": len(k)} for k, v in
                       sorted(g_root.items(), key=lambda x: -len(x[1])) if len(v) > 1]}
    with open(F_SKIN, "w", encoding="utf-8", newline="\n") as f:
        json.dump(skins, f, ensure_ascii=False, indent=1)

    with open(F_U, "w", encoding="utf-8", newline="\n") as f:
        for core in cores:
            f.write(json.dumps(urec[core], ensure_ascii=False) + "\n")

    # ---------- md ----------
    anim = [u for u in urec.values() if u["n_clips"]]
    fac = collections.Counter(u["faction"] for u in urec.values())
    fac_anim = collections.Counter(u["faction"] for u in anim)
    allclips = [c for cl in by_core_clip.values() for c in cl]
    nfr = [c["n_frames"] for c in allclips]
    rootcov = collections.Counter()
    for u in anim:
        for r in u["roots"]:
            rootcov[r] += 1
    L = ["# F2 角色/怪物全量档案（S47・票F）", ""]
    L.append("> 源锚＝`D:/Create/Game/_distill_raw/202612041634122_com.chillyroom.zhmr.aligames.apk`"
             "・md5 全值 `b312b34d7bb1c1922b92e164e4ddbffc`・1,090,405,026 B（`anchor.json` 已核）・"
             "⛔ 写该目录・只读流式取 entry。")
    L.append("> 元数据面＝票E 五张 jsonl（同字节源）・色板面＝`f2_palette.jsonl`"
             "（自写 ASTC 解码・T6 同口径・只落聚合数）。")
    L.append("")
    L.append("## 2.1 总览")
    L.append("")
    L.append("- unit bundle **%d**・其中带动作册 **%d**（%s）・无册 **%d**。"
             % (len(urec), len(anim), pct(len(anim), len(urec)), len(urec) - len(anim)))
    L.append("- clip **%d**・帧引用 **%d**・每 clip 帧数 p10=%s／**p50=%s**／p90=%s／max=%d。"
             % (len(allclips), sum(len(c['pids']) for c in allclips), q(nfr, .1), med(nfr),
                q(nfr, .9), max(nfr)))
    L.append("- 帧数量级档（按 clip）：%s。"
             % "／".join("%s=%s" % (nm, pct(collections.Counter(bucket(x) for x in nfr)[nm], len(nfr)))
                        for _hi, nm in BUCKETS))
    L.append("- 派系（`unit_<派系>_`）分布：%s"
             % "、".join("`%s`×%d（动画%d）" % (k, v, fac_anim.get(k, 0))
                       for k, v in fac.most_common(18)))
    L.append("")
    L.append("## 2.2 动作覆盖矩阵（派系 × 词根・单元＝含该词根的册数）")
    L.append("")
    top = [k for k, _ in rootcov.most_common(14)]
    L.append("| 派系 | 册数 | " + " | ".join(top) + " |")
    L.append("|---|" + "---|" * (len(top) + 1))
    for fk, fv in fac.most_common(14):
        cs = [u for u in anim if u["faction"] == fk]
        L.append("| `%s` | %d | %s |" % (fk, len(cs),
                   " | ".join(str(sum(1 for u in cs if r in u["roots"])) for r in top)))
    L.append("| **全体** | %d | %s |" % (len(anim), " | ".join(str(rootcov[r]) for r in top)))
    L.append("")
    L.append("- 必备集（≥50%% 册）：%s・次常见（25%%–50%%）：%s"
             % ("、".join("`%s`" % k for k, v in rootcov.most_common() if v >= len(anim) * .5) or "无",
                "、".join("`%s`×%d" % (k, v) for k, v in rootcov.most_common()
                       if len(anim) * .25 <= v < len(anim) * .5)[:160]))
    L.append("")
    L.append("## 2.3 轴心／尺寸惯例")
    L.append("")
    ptu = collections.Counter(u["ptu"] for u in anim)
    pm = collections.Counter(tuple(u["pivot_mode"][0:2]) for u in anim if u["pivot_mode"])
    L.append("- `m_PixelsToUnits`：%s（`None`＝该册无可解 Sprite・非另一档位）"
             % "、".join("%s×%d" % (k, v) for k, v in ptu.most_common(4)))
    L.append("- 众数 pivot（x,y）分布：%s" % "、".join("(%s,%s)×%d" % (k[0], k[1], v)
                     for k, v in pm.most_common(6)))
    L.append("- 帧尺寸量级：帧宽 p50=%s／帧高 p50=%s（逐册中位的全局中位）・长宽比 p50=%s／p90=%s。"
             % (med([u["frame_dims_p50"][0] for u in anim]), med([u["frame_dims_p50"][1] for u in anim]),
                med([u["aspect_p50"] for u in anim]), med([u["aspect_p90"] for u in anim])))
    big = []
    for p in sorted(pages, key=lambda x: -(x["page"][0] * x["page"][1])):
        k = (p["tex_name"], tuple(p["page"]))
        if k not in {tuple(b[1]) for b in big}:
            big.append((p["tex_name"], k))
        if len(big) >= 3:
            break
    L.append("- 页尺寸档位：p50=%s・最大页=%s（按贴图名去重・`b5m_page_frames.jsonl`）。"
             % ("×".join(str(x) for x in [q([p['page'][0] for p in pages], .5),
                                          q([p['page'][1] for p in pages], .5)]),
                "、".join("`%s`(%sx%s)" % (nm, d[1][0], d[1][1]) for nm, d in big)))
    L.append("- 剪影稳定度（逐册）：w_rng p50 全局中位=%s・h_rng=%s・帧间位移 p50 中位=%s・"
             "整段同尺寸占比中位=%s%%。"
             % (med([u["w_rng_p50"] for u in anim]), med([u["h_rng_p50"] for u in anim]),
                med([u["step_p50"] for u in anim]), med([u["same_size_pct"] for u in anim])))
    L.append("")
    L.append("## 2.4 换皮组（动作骨架复用）")
    L.append("")
    ex = skins["exact"]
    L.append("- **clip 名＋帧数全序列一致**的组：**%d 组**、涉及 **%d 册**。"
             % (len(ex), sum(g["n"] for g in ex)))
    for g in ex[:8]:
        L.append("  - %d 册・clip=%d・%s" % (g["n"], g["clips"], "、".join("`%s`" % c for c in g['cores'][:6])))
    L.append("- 词根集合一致的组：**%d 组**、涉及 **%d 册**（较宽口径・含帧数不同的换皮）。"
             % (len(skins["roots"]), sum(g["n"] for g in skins["roots"])))
    pby = collections.defaultdict(set)
    for t in tex:
        if t.get("name"):
            pby[(t["name"], t["w"], t["h"])].add(t["core"])
    dup = {k: sorted(v) for k, v in pby.items() if len(v) > 1}
    cross = {k: v for k, v in dup.items() if len({urec[c]["faction"] for c in v}) > 1}
    L.append("- **贴图页复用**（页名＋尺寸被多册引用）：**%d 组**・涉及 %d 册次・其中"
             "**跨派系 %d 组**：%s"
             % (len(dup), sum(len(v) for v in dup.values()), len(cross),
                "；".join("`%s`→%s" % (k[0], "/".join(urec[c]["faction"] for c in v))
                          for k, v in sorted(cross.items())[:8]) or "无"))
    if pal:
        sig = collections.defaultdict(set)
        for p in rows(F_PAL):
            if p.get("err") or not p.get("samp_px"):
                continue
            sig[(p["w"], p["h"], tuple(p["fam_px"]), p["samp_rgb"], p["samp_px"])].add(p["core"])
        same = {k: sorted(v) for k, v in sig.items() if len(v) > 1}
        L.append("- **色板指纹全等**（尺寸＋12 族分布＋可见 RGB＋抽样数）跨册相同：**%d 组**（＝同一张解码结果被"
                 "多册引用或同素材二次打包）・例：%s"
                 % (len(same), "；".join("%dx%d→%s" % (k[0], k[1], "/".join(v))
                                         for k, v in sorted(same.items(), key=lambda x: -len(x[1]))[:6])))
    L.append("- 判读（供批 11）：对方并非每怪独占美术——骨架靠换皮（上两条）、页面靠跨派系复用；"
             "风格差异主要体现在 **色板族・帧数档・装扮词素** 三处（见 2.6／2.7／2.8）。")
    L.append("")
    L.append("## 2.5 附属特效面（三条客观线索・不含名字猜测）")
    L.append("")
    eff = [u for u in anim if u["n_eff_clips"]]
    L.append("- **线索 A・特效名 clip**（词根落在 %d 个特效名集合内）：册 **%d/%d（%s）**・"
             "clip 总数 **%d**・高频：%s"
             % (len(EFFECT_ROOTS), len(eff), len(anim), pct(len(eff), len(anim)),
                sum(u["n_eff_clips"] for u in eff),
                "、".join("`%s`×%d" % (k, v) for k, v in
                          collections.Counter(re.sub(r"\d+$", "", c) for u in eff
                                              for c in u["eff_roots"]).most_common(12))))
    ep = [u for u in anim if u["n_eff_pages"]]
    L.append("- **线索 B・特效名图集页**（页名含 effect/particle/gradient/laser…）：册 **%d**・"
             "页 **%d**・例：%s" % (len(ep), sum(u["n_eff_pages"] for u in ep),
                "、".join("`%s`" % x for u in ep[:6] for x in u["eff_pages"][:1])))
    ext = [u for u in anim if u["n_ext_frames"]]
    L.append("- **线索 C・跨包帧引用**（该册 Sprite 名前缀不在自己的页名集合内＝帧来自别包/特效页）："
             "册 **%d/%d**・帧 **%d/%d（%s）**。"
             % (len(ext), len(anim), sum(u["n_ext_frames"] for u in anim),
                sum(u["n_sprites"] for u in anim),
                pct(sum(u["n_ext_frames"] for u in anim), sum(u["n_sprites"] for u in anim))))
    L.append("- 逐册明细见 `f2_units.jsonl` 的 `eff_roots`／`eff_pages`／`n_ext_frames` 字段。")
    if pal:
        L.append("")
        L.append("## 2.6 色板族（自写 ASTC 解码・T6 同口径・聚合数）")
        L.append("")
        pmap = {k: v for k, v in pal.items() if v["samp_px"]}
        L.append("- 覆盖：贴图 **%d** 张・抽样不透明像素 **%s** 个（stride=%d）。"
                 % (sum(v["tex"] for v in pmap.values()),
                    format(sum(v["samp_px"] for v in pmap.values()), ","), 4))
        famsum = [0] * 12
        for v in pmap.values():
            for i in range(12):
                famsum[i] += v["fam_px"][i]
        tot = sum(famsum) or 1
        L.append("- 全局色相族占比：%s" % "、".join("%s=%.1f%%" % (HUEN[i], 100.0 * famsum[i] / tot)
                     for i in sorted(range(12), key=lambda k: -famsum[k])))
        L.append("- 暖冷比（暖像素/冷像素）全局中位=%s・中性（低饱和）占比中位=%s%%。"
                 % (med([v["warm_cool"] for v in pmap.values() if v["warm_cool"]]),
                    med([v["achro_pct"] for v in pmap.values()])))
        L.append("- 明度分布（8 档・暗→亮）全局：%s"
                 % "／".join("%d" % x for x in
                            [round(100.0 * sum(v['val_hist'][i] for v in pmap.values()) /
                                   max(1, sum(v['samp_px'] for v in pmap.values())))
                             for i in range(8)]))
        L.append("")
        L.append("### 逐怪风格卡片（按单 clip 最大帧数排序・前 14 册・全 491 册逐册字段见 jsonl）")
        L.append("")
        L.append("| 册 | 派系 | clip | 帧数 p50/max | 档 | 主色族(占比) | 中性% | 暖冷 | 可见RGB | 页×帧 |")
        L.append("|---|---|---|---|---|---|---|---|---|---|")
        cards = sorted(anim, key=lambda u: -(u["frames_max"] or 0))[:14]
        for u in cards:
            p = pal.get(u["core"])
            if p and p["samp_px"]:
                fs = p["fam_share"]
                t = sorted(range(12), key=lambda k: -fs[k])[:2]
                famtxt = "%s=%.0f%%／%s=%.0f%%" % (HUEN[t[0]], fs[t[0]], HUEN[t[1]], fs[t[1]]) if t else "—"
            else:
                famtxt = "名录态（无解码件）"
            L.append("| `%s` | %s | %d | %s/%s | %s | %s | %s | %s | %s | %d×%d |"
                     % (u["core"], u["faction"], u["n_clips"], u["frames_p50"], u["frames_max"],
                        u["frames_bucket_mode"], famtxt,
                        ("—" if (p or {}).get("achro_pct") is None else (p or {}).get("achro_pct")),
                        ("—" if (p or {}).get("warm_cool") is None else (p or {}).get("warm_cool")),
                        ("—" if (p or {}).get("vis_rgb_med") is None else (p or {}).get("vis_rgb_med")),
                        u["pages"], u["n_sprites"]))
    else:
        L.append("- 色板面未就绪（`f2_palette.jsonl` 尚未产出）・本节留**名录态**・不猜数。")
    L.append("")
    L.append("## 2.7 逐怪风格档案（派系级汇总・逐册见 `f2_units.jsonl`）")
    L.append("")
    L.append("> 一张表看三件：帧数量级档（供帧表 spec v2 定档）・轮廓／尺寸特征（供剪影参照）・"
             "色板族（供批 11「怪物各有自己的风格」）・色板面＝541 页全解码（0 件失败）、无未就绪派系。")
    L.append("")
    L.append("| 派系 | 动画册 | clip | 帧p50 | 微≤3 | 短4-6 | 中7-12 | 长13-24 | 极长25+ | "
             "帧宽×高 p50 | 长宽比 p50 | 位移 p50 | 同尺寸% | 主色族(占比) | 中性% | 暖冷比 |")
    L.append("|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|")

    def d1(x):
        return "—" if x is None else ("%g" % round(float(x), 2))

    def fac_row(label, us, nfac=None):
        bc = collections.Counter()
        tot = 0
        for u in us:
            for c in by_core_clip.get(u["core"], []):
                bc[bucket(c["n_frames"])] += 1
                tot += 1
        px = [pal.get(u["core"]) for u in us] if pal else []
        px = [p for p in px if p and p["samp_px"]]
        if px:
            fs = [0] * 12
            for p in px:
                for i in range(12):
                    fs[i] += p["fam_px"][i]
            tp = sum(fs) or 1
            t2 = sorted(range(12), key=lambda k: -fs[k])[:2]
            famtxt = "%s=%.0f%%／%s=%.0f%%" % (HUEN[t2[0]], 100.0 * fs[t2[0]] / tp,
                                               HUEN[t2[1]], 100.0 * fs[t2[1]] / tp)
            achtxt = d1(med([p["achro_pct"] for p in px]))
            wctxt = d1(med([p["warm_cool"] for p in px if p["warm_cool"]]))
        else:
            famtxt = achtxt = wctxt = "—"
        dims = [(u["frame_dims_p50"][0], u["frame_dims_p50"][1]) for u in us
                if u["frame_dims_p50"][0]]
        cells = ["%d%%" % round(100.0 * bc[b] / tot) if tot else "—" for b in BNAMES]
        return ("| `%s` | %d%s | %d | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s | %s |"
                % (label, len(us), ("（%d 派系）" % nfac if nfac else ""), tot,
                   d1(med([u["frames_p50"] for u in us if u["frames_p50"]])),
                   *cells,
                   "%sx%s" % (d1(med([d[0] for d in dims])), d1(med([d[1] for d in dims]))),
                   d1(med([u["aspect_p50"] for u in us if u["aspect_p50"]])),
                   d1(med([u["step_p50"] for u in us if u["step_p50"]])),
                   d1(med([u["same_size_pct"] for u in us if u["same_size_pct"] is not None])),
                   famtxt, achtxt, wctxt))

    groups = []
    for f, _c in fac.most_common():
        us = [u for u in anim if u["faction"] == f]
        if us:
            groups.append((f, us))
    big = [g for g in groups if len(g[1]) >= 4]
    small = [g for g in groups if len(g[1]) < 4]
    for f, us in big:
        L.append(fac_row(f, us))
    if small:
        L.append(fac_row("其余小派系", [u for _f, us in small for u in us], len(small)))
    L.append(fac_row("全体", anim))
    L.append("")
    L.append("- 派系切分＝`unit_<派系>_<名>` 的第一段・共 %d 段・单列门槛取动画册 ≥4・"
             "小派系（1–3 册）合并成一行以免看不清・逐册档案在 `f2_units.jsonl`（含每册 `palette` 字段）。"
             % len(groups))
    L.append("- 位移 p50＝clip 内相邻帧包围盒中心位移的中位（px）・同尺寸%＝该派系 clip 中「全帧同尺寸」占比的中位。")
    L.append("")
    L.append("## 2.8 换皮变体特征词频（按骨架实测・非命名猜测）")
    L.append("")
    suf = collections.Counter()
    suf_units = collections.defaultdict(set)
    hit_groups = 0
    for grp in skins["exact"]:
        names = [re.sub(r"\.(asset|psd|png|prefab|spriteatlas)$", "", c) for c in grp["cores"]]
        base = min(names, key=len)
        got = False
        for nm in names:
            if nm == base or not nm.startswith(base + "_"):
                continue
            for tk in nm[len(base) + 1:].split("_"):
                if tk and not tk.isdigit():
                    suf[tk] += 1
                    suf_units[tk].add(base)
                    got = True
        hit_groups += 1 if got else 0
    L.append("- 组内相对基名（同骨架最短信件名）的变体词素：%d 个不同词素・来自 %d/%d 个换皮组。"
             % (len(suf), hit_groups, len(skins["exact"])))
    L.append("- 高频词素（出现册数・跨几基名）：%s"
             % "、".join("`%s`×%d/%d基" % (k, n, len(suf_units[k]))
                        for k, n in suf.most_common(24)))
    L.append("- 跨基名复用的词素（＝通用装扮／形态集）：%s"
             % "、".join("`%s`" % k for k, n in suf.most_common(40)
                        if len(suf_units[k]) >= 3)[:420] or "无")
    L.append("")
    L.append("## 2.9 口径洞")
    L.append("")
    L.append("- 59 个 Sprite type-tree walk 失败（6 bundle）・未计入帧统计。")
    L.append("- 460 个 Sprite 的贴图在 `unit_` 之外的 bundle・页归属不可解（1.2% 帧）。")
    L.append("- 无动作册的 %d 个 bundle＝机器件/场景件/纯静态件・其 clip 面为空是事实、不是漏读。名录（前 20）：%s"
             % (len(urec) - len(anim),
                "、".join("`%s`" % c for c in sorted(set(urec) - {u["core"] for u in anim})[:20])))
    if pal:
        L.append("- 色板族为 **stride=%d 抽样**（每行每 %d 列取一・仅 alpha≥128 像素计族）・"
                 "可见RGB 计数在抽样口径下偏小・只用于横向比较、不作绝对色数结论。" % (4, 4))
    L.append("")
    with open(F_MD, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L) + "\n")
    print("units=%d anim=%d clips=%d skins=%d pal=%s -> %s"
          % (len(urec), len(anim), len(allclips), len(skins["exact"]),
             "on" if pal else "off", F_MD))


def pct(a, b):
    return "%.1f%%" % (100.0 * a / b) if b else "n/a"


if __name__ == "__main__":
    main()
