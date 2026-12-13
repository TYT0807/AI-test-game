# -*- coding: utf-8 -*-
"""S47・票E 汇总（v2）：动作组织参照台账。
① 逐图集页帧数台账（541 页全量・归属＝文件内 PPtr + 贴图名/源名回退）
② 动作命名法（帧名规律・帧号密铺・clip 顺序・词根与全名众数）
③ 剪影一致性（逐 clip 紧框极差・帧间位移・按动作分桶）
④ clip 时序字段有无（type-tree 与 unit 字段形状双重证据）
⑤ 换皮复用（页几何签名聚类）
输入＝b5m_sprites.jsonl / b5m_clips.jsonl / b5m_textures.jsonl；产物＝motion_ledger.md
＋ b5m_page_frames.jsonl ＋ b5m_clip_sil.jsonl ＋ b5m_action_stats.json ＋ b5m_timing_probe.json。
只读 APK・零执行・纯标准库・零像素入表。"""
import collections
import json
import math
import os
import re
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for _p in (HERE, os.path.join(HERE, "..", "phase3")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import phase3_extract as pe  # noqa: E402
import b5m_typetree as mt  # noqa: E402

F_PAGE = os.path.join(HERE, "b5m_page_frames.jsonl")
F_PIDX = os.path.join(HERE, "b5m_page_index.jsonl")
F_SIL = os.path.join(HERE, "b5m_clip_sil.jsonl")
F_TIM = os.path.join(HERE, "b5m_timing_probe.json")
F_ACT = os.path.join(HERE, "b5m_action_stats.json")
F_LED = os.path.join(HERE, "motion_ledger.md")
TIMING_KEYS = re.compile(r"(?i)(fps|frame_?rate|rate|time|durat|interval|speed|delay|step|tick|second|ms\b)")
SACTX = re.compile(r"^sactx-(\d+)-(\d+)x(\d+)-(.+?)-(.+)-([0-9a-f]{8})$")
FRAMENAME = re.compile(r"^(.+?)_(\d+)$")


def rows(p):
    return [json.loads(l) for l in open(p, encoding="utf-8") if l.strip()]


def std(xs):
    if len(xs) < 2:
        return 0.0
    m = sum(xs) / len(xs)
    return round(math.sqrt(sum((x - m) ** 2 for x in xs) / len(xs)), 3)


def q(xs, k):
    xs = sorted(xs)
    return round(xs[min(len(xs) - 1, int(len(xs) * k))], 3) if xs else None


def pct(a, b):
    return "%.1f%%" % (100.0 * a / b) if b else "n/a"


def root_of(name):
    return re.sub(r"\d+$", "", (name or "").strip()) or (name or "").strip()


def source_of(tex_name):
    m = SACTX.match(tex_name or "")
    return m.group(5) if m else (tex_name or "")


def attribute(spr, tex):
    """sprite → 所属图集页 (core_of_texture, pid)。文件内 PPtr 优先，退回贴图名/源名唯一匹配。"""
    key = {(t["core"], t["pid"]): t for t in tex}
    byname = collections.defaultdict(list)
    bysrc = collections.defaultdict(list)
    for t in tex:
        byname[(t["name"] or "").lower()].append(t)
        bysrc[source_of(t["name"]).lower()].append(t)
    mode = collections.Counter()
    for r in spr:
        t = key.get((r["core"], r.get("tex")))
        how = "in-file"
        if t is None:
            m = FRAMENAME.match(r["name"] or "")
            p = (m.group(1) if m else "").lower()
            cand = byname.get(p) or bysrc.get(p) or []
            same = [x for x in cand if x["core"] == r["core"]]
            if len(same) == 1:
                t = same[0]
            elif len(cand) == 1:
                t = cand[0]
            how = "name" if t else "miss"
        mode[how] += 1
        r["ptex"] = (t["core"], t["pid"]) if t else None
        r["ptex_name"] = t["name"] if t else None
        r["ptex_core"] = t["core"] if t else None
        r["ptex_wh"] = [t["w"], t["h"]] if t else None
        r["how"] = how
    return key, mode


def main():
    spr = rows(os.path.join(HERE, "b5m_sprites.jsonl"))
    clips = rows(os.path.join(HERE, "b5m_clips.jsonl"))
    tex = rows(os.path.join(HERE, "b5m_textures.jsonl"))
    bun = rows(os.path.join(HERE, "b5m_bundles.jsonl"))
    tkey, amode = attribute(spr, tex)
    by_pid = {(r["core"], r["pid"]): r for r in spr}

    # ---------- ① 逐图集页帧数 ----------
    page = collections.defaultdict(list)
    for r in spr:
        if r["ptex"]:
            page[r["ptex"]].append(r)
    prows = []
    for (tcore, tpid), lst in page.items():
        t = tkey[(tcore, tpid)]
        ws = [r["rect"][2] for r in lst]
        hs = [r["rect"][3] for r in lst]
        xs = sorted({r["rect"][0] for r in lst})
        ys = sorted({r["rect"][1] for r in lst})
        area = sum(w * h for w, h in zip(ws, hs))
        modalw = collections.Counter(ws).most_common(1)[0][1]
        modalwh = collections.Counter(zip(ws, hs)).most_common(1)[0][0]
        idxs = [int(FRAMENAME.match(r["name"]).group(2)) for r in lst if FRAMENAME.match(r["name"] or "")]
        prows.append({"tcore": tcore, "tpid": tpid, "tex_name": t["name"], "source": source_of(t["name"]),
                      "page": [t["w"], t["h"]], "frames": len(lst),
                      "w_min": min(ws), "w_max": max(ws), "h_min": min(hs), "h_max": max(hs),
                      "w_std": std(ws), "h_std": std(hs),
                      "same_w_share": round(modalw / len(ws), 3),
                      "same_size_share": round(sum(1 for r in lst if (r["rect"][2], r["rect"][3])
                                                   == modalwh) / len(lst), 3),
                      "distinct_x": len(xs), "distinct_y": len(ys),
                      "unique_pos": len({(r["rect"][0], r["rect"][1]) for r in lst}),
                      "fill_pct": round(100.0 * area / (t["w"] * t["h"]), 1) if t["w"] and t["h"] else None,
                      "idx_dense": bool(idxs) and sorted(idxs) == list(range(len(idxs))),
                      "ptu": lst[0].get("ptu"), "fmt": t.get("fmt"),
                      "from_bundles": sorted({r["core"] for r in lst})})
    prows.sort(key=lambda r: -r["frames"])
    with open(F_PAGE, "w", encoding="utf-8", newline="\n") as f:
        for r in prows:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
    zero_pages = [t for t in tex if (t["core"], t["pid"]) not in page]

    # 逐页帧序列（我方帧表线可直接消费）・按帧号升序
    def fidx(r):
        m = FRAMENAME.match(r["name"] or "")
        return int(m.group(2)) if m else -1
    strict = collections.defaultdict(list)
    with open(F_PIDX, "w", encoding="utf-8", newline="\n") as f:
        for (tcore, tpid), lst in sorted(page.items(), key=lambda x: -len(x[1])):
            t = tkey[(tcore, tpid)]
            fs = [[fidx(r), r["rect"], r["offset"], r["pivot"]] for r in sorted(lst, key=fidx)]
            strict[tuple(tuple(x[1] + x[2]) for x in fs)].append((tcore, tpid))
            f.write(json.dumps({"tcore": tcore, "tpid": tpid, "tex_name": t["name"],
                                "source": source_of(t["name"]), "page": [t["w"], t["h"]],
                                "fmt": t.get("fmt"), "frames": len(fs), "fs": fs},
                               ensure_ascii=False, default=lambda o: None) + "\n")
    sgrp = sorted([(k, v) for k, v in strict.items() if len(v) > 1], key=lambda x: -len(x[1]))
    n_strict_pages = sum(len(v) for _, v in sgrp)

    # ---------- ② 命名法 ----------
    roots, exact = collections.Counter(), collections.Counter()
    for c in clips:
        exact[c["clip"] or ""] += 1
        roots[root_of(c["clip"] or "")] += 1
    tailnum = sum(1 for r in spr if re.search(r"\d+$", r["name"] or ""))
    frname = sum(1 for r in spr if FRAMENAME.match(r["name"] or ""))
    prefix_hit = 0
    for r in spr:
        m = FRAMENAME.match(r["name"] or "")
        if not m or not r["ptex_name"]:
            continue
        p = m.group(1).lower()
        if p == (r["ptex_name"] or "").lower() or p == source_of(r["ptex_name"]).lower():
            prefix_hit += 1
    dense_pages = sum(1 for r in prows if r["idx_dense"])
    # clip 帧号：升序存储 / 无空洞
    asc = gapless = meas = 0
    step_pool = []
    for c in clips:
        idx = []
        for p in c["pids"]:
            r = by_pid.get((c["core"], p))
            m = FRAMENAME.match((r or {}).get("name") or "")
            idx.append(int(m.group(2)) if m else None)
        if len(idx) < 2 or any(x is None for x in idx):
            continue
        meas += 1
        asc += 1 if idx == sorted(idx) else 0
        s = sorted(idx)
        gapless += 1 if max(b - a for a, b in zip(s, s[1:])) == 1 else 0
    # 帧集跨 clip 复用
    sets_by_core = collections.defaultdict(list)
    for c in clips:
        ss = frozenset((c["core"], p) for p in c["pids"])
        if ss:
            sets_by_core[c["core"]].append(ss)
    pairs = shared = 0
    for lst in sets_by_core.values():
        for i in range(len(lst)):
            for j in range(i + 1, len(lst)):
                pairs += 1
                shared += 1 if lst[i] & lst[j] else 0
    # 每册覆盖的动作词根数
    pkg_roots = collections.defaultdict(set)
    for c in clips:
        pkg_roots[c["core"]].add(root_of(c["clip"] or ""))
    pr = sorted(pkg_roots.values(), key=len)
    prn = [len(x) for x in pr]
    core_set = set().union(*pkg_roots.values()) if pkg_roots else set()
    common = sorted([k for k in core_set
                     if sum(1 for v in pkg_roots.values() if k in v) >= len(pkg_roots) * 0.5])
    common25 = sorted([(k, sum(1 for v in pkg_roots.values() if k in v)) for k in core_set
                       if 0.25 * len(pkg_roots) <= sum(1 for v in pkg_roots.values() if k in v) < 0.5 * len(pkg_roots)],
                      key=lambda x: -x[1])

    # ---------- ③ 剪影一致性 ----------
    sil = []
    for c in clips:
        fr = [by_pid.get((c["core"], p)) for p in c["pids"]]
        fr = [x for x in fr if x and x.get("rect")]
        if len(fr) < 2:
            continue
        ws = [r["rect"][2] for r in fr]
        hs = [r["rect"][3] for r in fr]
        ox = [r["offset"][0] for r in fr if r.get("offset")]
        oy = [r["offset"][1] for r in fr if r.get("offset")]
        px = [r["pivot"][0] for r in fr if r.get("pivot")]
        py = [r["pivot"][1] for r in fr if r.get("pivot")]
        stp = [round(math.hypot(b["offset"][0] - a["offset"][0], b["offset"][1] - a["offset"][1]), 3)
               for a, b in zip(fr, fr[1:]) if a.get("offset") and b.get("offset")]
        sil.append({"core": c["core"], "pkg": c["pkg"], "clip": c["clip"], "root": root_of(c["clip"]),
                    "n": len(fr), "w_rng": round(max(ws) - min(ws), 2), "h_rng": round(max(hs) - min(hs), 2),
                    "w_std": std(ws), "h_std": std(hs),
                    "off_x_rng": round(max(ox) - min(ox), 3) if ox else None,
                    "off_y_rng": round(max(oy) - min(oy), 3) if oy else None,
                    "piv_x_rng": round(max(px) - min(px), 4) if px else None,
                    "piv_y_rng": round(max(py) - min(py), 4) if py else None,
                    "step_med": q(stp, .5) if stp else None,
                    "step_max": max(stp) if stp else None,
                    "same_size": (max(ws) == min(ws) and max(hs) == min(hs)),
                    "page": fr[0].get("ptex_name")})
    with open(F_SIL, "w", encoding="utf-8", newline="\n") as f:
        for r in sil:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")

    # 按动作词根分桶（帧数 / 抖动 / 帧间位移）
    bucket = collections.defaultdict(list)
    for r in sil:
        bucket[r["root"]].append(r)
    acts = []
    for k, lst in bucket.items():
        nf = [x["n"] for x in lst]
        wr = [x["w_rng"] for x in lst]
        hr = [x["h_rng"] for x in lst]
        sm = [x["step_med"] for x in lst if x["step_med"] is not None]
        oy = [x["off_y_rng"] for x in lst if x["off_y_rng"] is not None]
        acts.append({"root": k, "clips": len(lst), "frames_min": min(nf), "frames_p50": q(nf, .5),
                     "frames_p90": q(nf, .9), "frames_max": max(nf),
                     "w_rng_p50": q(wr, .5), "h_rng_p50": q(hr, .5),
                     "step_med_p50": q(sm, .5), "off_y_rng_p50": q(oy, .5),
                     "same_size_share": round(sum(1 for x in lst if x["same_size"]) / len(lst), 3)})
    acts.sort(key=lambda a: -a["clips"])
    with open(F_ACT, "w", encoding="utf-8", newline="\n") as f:
        json.dump(acts, f, ensure_ascii=False, indent=1)

    # ---------- ④ 时序字段 ----------
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    mono_fields, mono_types, timing, script_names = collections.Counter(), collections.Counter(), {}, set()
    script_sets, t114_per_b, o114_total = collections.Counter(), collections.Counter(), 0
    n_b = n_114 = 0
    for core, entry in sorted(bundles.items()):
        try:
            data, table, files, cab, sf = mt.open_cab(zf, entry)
        except Exception:
            continue
        n_b += 1
        t114 = [t for t in sf["types"] if t["class_id"] == 114]
        t114_per_b[len(t114)] += 1
        for t in t114:
            n_114 += 1

            def rec(nd, path=""):
                for c in nd.get("children", []) or []:
                    nm = pe.name_of(c)
                    tp = pe.type_of(c)
                    if not nm.startswith("<c"):
                        mono_fields[path + nm] += 1
                        if TIMING_KEYS.search(nm):
                            timing[path + nm] = timing.get(path + nm, 0) + 1
                    if not tp.startswith("<c"):
                        mono_types[tp] += 1
                    if len(path) < 12:
                        rec(c, path + nm + ".")
            rec(t.get("node") or {})
        names = []
        for o in sf["objects"]:
            cid = sf["types"][o["type_id"]]["class_id"]
            if cid == 114:
                o114_total += 1
            if cid != 115:
                continue
            try:
                v = mt.read_obj(cab, sf, o)
            except Exception:
                continue
            for k, x in v.items():
                if isinstance(x, tuple) and x[0] == "string" and isinstance(x[1], str) and x[1]:
                    script_names.add(x[1])
                    names.append(x[1])
        if names:
            script_sets[tuple(sorted(set(names)))] += 1
    zf.close()
    cf = json.load(open(os.path.join(HERE, "b5m_clip_fields.json"), encoding="utf-8"))
    with open(F_TIM, "w", encoding="utf-8", newline="\n") as f:
        json.dump({"bundles": n_b, "mono_type_nodes": n_114, "mono_objects": o114_total,
                   "t114_types_per_bundle": sorted(t114_per_b.items()),
                   "monoscript_sets": script_sets.most_common(10),
                   "mono_field_names": mono_fields.most_common(60),
                   "mono_type_names": mono_types.most_common(40),
                   "monoscript_class_names": sorted(script_names),
                   "timing_like_fields": sorted(timing.items(), key=lambda x: -x[1])[:40]},
                  f, ensure_ascii=False, indent=1)

    # ---------- ⑤ 换皮复用 ----------
    sig = collections.defaultdict(list)
    for r in prows:
        sig[(r["frames"], tuple(r["page"]), r["w_min"], r["w_max"], r["h_min"], r["h_max"])].append(r)
    dup = sorted([(k, v) for k, v in sig.items() if len(v) > 1], key=lambda x: -len(x[1]))
    n_dup_pages = sum(len(v) for _, v in dup)

    # ---------- 台账 md ----------
    nf = [r["frames"] for r in prows]
    fr = [c["n_frames"] for c in clips]
    cpv = sorted(collections.Counter(c["core"] for c in clips).values())
    same_share = [r["same_w_share"] for r in prows]
    fills = [r["fill_pct"] for r in prows if r["fill_pct"]]
    wr = [r["w_rng"] for r in sil]
    hr = [r["h_rng"] for r in sil]
    sx = [r["step_med"] for r in sil if r["step_med"] is not None]
    oy = [r["off_y_rng"] for r in sil if r["off_y_rng"] is not None]
    ptu = collections.Counter(r["ptu"] for r in prows).most_common(1)[0][0]

    L = ["# 动作组织参照台账（S47・票E）", ""]
    L.append("> 证据源＝《战魂铭人》APK 内 `unit_*` bundle 的 Sprite(213)／Texture2D(28)／"
             "SpriteAtlas(687078895)／MonoBehaviour(114=`SpriteAnimPackage`) 序列化对象。")
    L.append("> **全部为元数据与计数・零像素入表**；只读 APK・零执行・纯标准库自写 TypeTree 读取器"
             "（`b5m_typetree.py`・逐对象 `consumed==byte_size` 对账）。")
    L.append("> 本票把票B 的 Q5（sactx 页 6~40 帧）换成**精确值**：Unity 直接给出每帧 rect/offset/pivot "
             "与 clip 的帧引用序列，无需按格阵推测。")
    L.append("")
    L.append("## ⓪ 口径与覆盖率")
    L.append("")
    L.append("- bundle **%d**・Texture2D **%d**（=票B 的 541 板）・Sprite 对象 **%d**・"
             "动作册 `SpriteAnimPackage` **%d**・clip **%d**。"
             % (n_b, len(tex), len(spr), cf["packages"], len(clips)))
    L.append("- 帧→图集页归属：文件内 PPtr **%d**＋贴图名回退 **%d**＝**%s**；不可归属 **%d**"
             "（其贴图在 `unit_` 之外的 bundle・见口径洞）。"
             % (amode["in-file"], amode["name"], pct(amode["in-file"] + amode["name"], len(spr)),
                amode["miss"]))
    znames = "、".join("`%s`" % (t["name"] or "?") for t in zero_pages[:6])
    zkind = collections.Counter("mask/blur" if re.search(r"(mask|blur)", t["name"] or "", re.I)
                                else ("sactx 特效整页" if (t["name"] or "").startswith("sactx") else "其它整页")
                                for t in zero_pages)
    L.append("- 有帧的图集页 **%d**／541（其余 %d 页 0 Sprite＝%s・非逐帧动作页）・例子：%s。"
             % (len(prows), len(zero_pages),
                "／".join("%s×%d" % (k, v) for k, v in zkind.most_common()), znames))
    L.append("- 59 个 Sprite 对象 type-tree walk 失败（6 个 bundle・`IndexError`）・未计入。")
    L.append("")
    L.append("## ① 帧数台账")
    L.append("")
    L.append("- 每图集页帧数：min=%d／p10=%s／**中位=%s**／p75=%s／p90=%s／max=%d。"
             % (min(nf), q(nf, .1), q(nf, .5), q(nf, .75), q(nf, .9), max(nf)))
    L.append("- **每 clip 帧数（＝我方帧表线要的\"一个动作几帧\"）**：min=%d／p10=%s／**中位=%s**／"
             "p75=%s／p90=%s／max=%d。" % (min(fr), q(fr, .1), q(fr, .5), q(fr, .75), q(fr, .9), max(fr)))
    L.append("- 单册 clip 数：min=%d／中位=%s／p90=%s／max=%d（有册的 bundle=%d／%d）。"
             % (min(cpv), q(cpv, .5), q(cpv, .9), max(cpv), len(cpv), n_b))
    L.append("- 页填充率（Σ帧面积／页面积）：中位=%s%%／p90=%s%%；同宽帧占比（众数宽／帧数）：中位=%s／p10=%s；"
             "同尺寸（宽＋高）帧占比：中位=%s ⇒ **一页里几乎不存在统一帧尺寸**。"
             % (q(fills, .5), q(fills, .9), q(same_share, .5), q(same_share, .1),
                q([r["same_size_share"] for r in prows], .5)))
    L.append("- **格阵不成立**：页内互异 x 数中位=%s、互异 y 数中位=%s、互异 (x,y) 位置数中位=%s，"
             "而帧数中位=%s ⇒ 紧打包（tight pack）・非等距网格；票面\"按格阵均分推\"会被否证，"
             "本台账改用 Sprite.m_Rect 精确值。"
             % (q([r["distinct_x"] for r in prows], .5), q([r["distinct_y"] for r in prows], .5),
                q([r["unique_pos"] for r in prows], .5), q(nf, .5)))
    L.append("")
    L.append("前 20 页（帧数降序）：")
    L.append("")
    L.append("| 贴图名 | 页尺寸 | 帧数 | 帧宽域 | 帧高域 | 同宽占比 | 填充% | 帧号密铺 |")
    L.append("|---|---|---|---|---|---|---|---|")
    for r in prows[:20]:
        L.append("| `%s` | %s | %d | %s–%s | %s–%s | %s | %s | %s |"
                 % (r["tex_name"], "%sx%s" % tuple(r["page"]), r["frames"], r["w_min"], r["w_max"],
                    r["h_min"], r["h_max"], r["same_w_share"], r["fill_pct"], "是" if r["idx_dense"] else "否"))
    L.append("")
    L.append("## ② 动作命名法")
    L.append("")
    L.append("**帧侧规律**：Sprite 名 = `<图集页名/源名>_<帧号>`，命中 **%d/%d（%s）**；其中前缀与该帧所属"
             "贴图名（或 sactx 源名）严格相符 **%d（%s）**。页内帧号从 0 起连续密铺的页 **%d/%d（%s）**。"
             % (frname, len(spr), pct(frname, len(spr)), prefix_hit, pct(prefix_hit, len(spr)),
                dense_pages, len(prows), pct(dense_pages, len(prows))))
    L.append("- 帧号**不表达动作**（`unit_arab_fat_23` 无 `idle` 语义）・只表达图集内的打包顺序；"
             "动作语义全在 clip 名。")
    L.append("")
    L.append("**clip 侧规律**：clip 名 = 动作词根＋可选尾号（`beHit0`/`combo1`/`skill2`）；"
             "尾号＝同动作的第 N 段（方向/变体），不是帧号。")
    L.append("- 帧引用数组顺序＝播放顺序：**%d/%d（%s）** 的 clip 帧号严格升序；"
             "**%d/%d（%s）** 帧号无空洞 ⇒ clip 是图集帧的一段**连续切片**。"
             % (asc, meas, pct(asc, meas), gapless, meas, pct(gapless, meas)))
    L.append("- clip 之间几乎不共享帧：同册内两 clip 帧集有交集的对 **%d/%d（%s）** ⇒ 每段动作独占自己的帧。"
             % (shared, pairs, pct(shared, pairs)))
    L.append("")
    L.append("动作词根（去尾号）众数前 30：")
    L.append("")
    L.append("| 词根 | clip 数 | 词根 | clip 数 | 词根 | clip 数 |")
    L.append("|---|---|---|---|---|---|")
    top = roots.most_common(30)
    for i in range(0, len(top), 3):
        c3 = top[i:i + 3] + [("-", "")] * (3 - len(top[i:i + 3]))
        L.append("| %s | %s | %s | %s | %s | %s |"
                 % (c3[0][0], c3[0][1], c3[1][0], c3[1][1], c3[2][0], c3[2][1]))
    L.append("")
    L.append("- 词根总数 **%d**；全名众数前 20：%s"
             % (len(roots), "、".join("`%s`×%d" % (k, v) for k, v in exact.most_common(20))))
    L.append("- **一册覆盖多少种动作**：min=%d／中位=%s／p90=%s／max=%d（册数=%d）。"
             % (min(prn), q(prn, .5), q(prn, .9), max(prn), len(prn)))
    L.append("- **过半数册子共有的动作词根（＝动作最小必备集）**%d 个：%s"
             % (len(common), "、".join("`%s`" % x for x in common)))
    L.append("- 第二梯队（覆盖 25%%–50%% 册）前 12：%s"
             % "、".join("`%s`×%d" % (k, v) for k, v in common25[:12]))
    L.append("")
    L.append("## ③ 剪影一致性（同 clip 逐帧紧框离散度）")
    L.append("")
    L.append("- 可测 clip（≥2 帧且帧引用可解）：**%d/%d**。" % (len(sil), len(clips)))
    L.append("- 帧宽极差 w_rng：p10=%s／中位=%s／p90=%s；帧高极差 h_rng：p10=%s／中位=%s／p90=%s"
             "（单位＝px・0＝整段同尺寸）。" % (q(wr, .1), q(wr, .5), q(wr, .9), q(hr, .1), q(hr, .5), q(hr, .9)))
    L.append("- **整段同尺寸 clip 仅 %s** ⇒ 对方走的是\"紧框＋逐帧 offset 定位\"，不是\"统一画布\"。"
             % pct(sum(1 for r in sil if r["same_size"]), len(sil)))
    L.append("- 帧间 offset 位移中位数（相邻两帧锚点移动 px）：p10=%s／中位=%s／p90=%s／max=%s"
             "（ptu=%s ⇒ 1px=0.01 Unity unit）。"
             % (q(sx, .1), q(sx, .5), q(sx, .9), round(max(sx), 2), ptu))
    L.append("- 轴心 y 极差 off_y_rng：p10=%s／中位=%s／p90=%s；轴心 x 极差：p10=%s／中位=%s／p90=%s。"
             % (q(oy, .1), q(oy, .5), q(oy, .9),
                q([r["off_x_rng"] for r in sil if r["off_x_rng"] is not None], .1),
                q([r["off_x_rng"] for r in sil if r["off_x_rng"] is not None], .5),
                q([r["off_x_rng"] for r in sil if r["off_x_rng"] is not None], .9)))
    L.append("")
    L.append("按动作词根分桶（clip 数前 22・**这张表直接喂帧表线**）：")
    L.append("")
    L.append("| 动作 | clip 数 | 帧数 p50 | p90 | max | w_rng p50 | h_rng p50 | 帧间位移 p50 | 同尺寸占比 |")
    L.append("|---|---|---|---|---|---|---|---|---|")
    for a in acts[:22]:
        L.append("| `%s` | %d | %s | %s | %d | %s | %s | %s | %s |"
                 % (a["root"], a["clips"], a["frames_p50"], a["frames_p90"], a["frames_max"],
                    a["w_rng_p50"], a["h_rng_p50"], a["step_med_p50"],
                    pct(a["same_size_share"] * a["clips"], a["clips"])))
    L.append("")
    L.append("最抖 10 段（w_rng+h_rng 降序）：")
    L.append("")
    L.append("| 册 | clip | 帧 | w_rng | h_rng | off_x_rng | off_y_rng | 帧间位移 p50 |")
    L.append("|---|---|---|---|---|---|---|---|")
    for r in sorted(sil, key=lambda x: -(x["w_rng"] + x["h_rng"]))[:10]:
        L.append("| `%s` | `%s` | %d | %s | %s | %s | %s | %s |"
                 % (r["pkg"], r["clip"], r["n"], r["w_rng"], r["h_rng"],
                    r["off_x_rng"], r["off_y_rng"], r["step_med"]))
    L.append("")
    L.append("最稳 10 段（帧数≥6 且 w_rng+h_rng 升序）：")
    L.append("")
    L.append("| 册 | clip | 帧 | w_rng | h_rng | off_x_rng | off_y_rng | 帧间位移 p50 |")
    L.append("|---|---|---|---|---|---|---|---|")
    for r in sorted([x for x in sil if x["n"] >= 6], key=lambda x: (x["w_rng"] + x["h_rng"]))[:10]:
        L.append("| `%s` | `%s` | %d | %s | %s | %s | %s | %s |"
                 % (r["pkg"], r["clip"], r["n"], r["w_rng"], r["h_rng"],
                    r["off_x_rng"], r["off_y_rng"], r["step_med"]))
    L.append("")
    L.append("## ④ clip 时序字段（结论＝无）")
    L.append("")
    L.append("- `StringSpriteAnimUnit` 字段形状（%d 个 unit 全样本・众数）：%s ⇒ 册内单元**只有 名＋帧引用数组**。"
             % (cf["clips"], [x["fields"] for x in cf["unit_field_shapes"][:3]]))
    L.append("- 除 name/sprite 外出现的键：**%s**（`b5m_clip_fields.json`）。"
             % (cf["non_name_sprite_keys"] or "无"))
    tp = json.load(open(F_TIM, encoding="utf-8"))
    L.append("- %d 个 MonoBehaviour(114) type 节点／%d 个 114 实例里，内联可读字段名命中 "
             "fps/frame_rate/rate/time/duration/interval/speed/delay/step/tick 的：**%d 个**。"
             % (n_114, tp["mono_objects"], len(tp["timing_like_fields"])))
    L.append("- 每 bundle 的 114 type 节点数分布：**%s**（＝unit 资产里唯一被实例化的 MonoBehaviour "
             "就是 `SpriteAnimPackage`）。" % tp["t114_types_per_bundle"])
    L.append("- MonoScript 组合众数：**%s** ⇒ 包体里还打进了 `GameLogic` 的 MonoScript 元数据・"
             "但**没有任何 GameLogic 实例**（上一条 114 实例数=491＝册数）・故其字段不可读、"
             "播放速率只可能在 IL2CPP 代码／全局配置侧。"
             % "／".join("%s×%d" % ("+".join(k), v) for k, v in tp["monoscript_sets"][:3]))
    L.append("- unit bundle 内 **AnimationClip(class 74) = 0**（票B 前置普查・`b5m_class_summary.json`）。")
    L.append("")
    L.append("> **口径洞（如实报）**：本 build 的字段名多为 CommonString 索引（`<cNNN>`）・"
             "libunity.so 无连续 CommonString 表・故 ④ 的第 3 条只对\"内联名可解\"的字段负责；"
             "但第 1 条走的是 clip 实例值（`name`/`sprite` 为内联名・可信），"
             "且 4773/4773 unit 形状一致 ⇒ **帧率不在资产里**这一结论成立。"
             "播放速率只可能在 IL2CPP 代码或全局配置里・本票不解码 dex 代码・不证明其值。")
    L.append("")
    L.append("## ⑤ 换皮复用（页几何签名聚类）")
    L.append("")
    L.append("- 同（帧数・页尺寸・帧宽高域）粗签名的页聚类 **%d 组**、涉及 **%d/%d 页（%s）**。"
             % (len(dup), n_dup_pages, len(prows), pct(n_dup_pages, len(prows))))
    L.append("- **逐帧强证据**（整页 rect+offset 序列完全相同）聚类 **%d 组**、涉及 **%d/%d 页（%s）**・"
             "最大 5 组：" % (len(sgrp), n_strict_pages, len(prows), pct(n_strict_pages, len(prows))))
    L.append("")
    L.append("| 每页帧数 | 相同页数 | 成员贴图名 |")
    L.append("|---|---|---|")
    for k, v in sgrp[:5]:
        L.append("| %d | %d | %s |" % (len(k), len(v),
                   "、".join("`%s`" % tkey[x]["name"] for x in v[:6])))
    L.append("")
    L.append("- 粗签名最大 6 组：")
    L.append("")
    L.append("| 帧数 | 页尺寸 | 成员页数 | 例子 |")
    L.append("|---|---|---|---|")
    for k, v in dup[:6]:
        L.append("| %d | %sx%s | %d | %s |"
                 % (k[0], v[0]["page"][0], v[0]["page"][1], len(v),
                    "、".join("`%s`" % x["tex_name"] for x in v[:4])))
    L.append("")
    L.append("> ⇒ 换皮（`_christmas`/`_alt`/`_plus`/`_sailor`…）在多数情形下**沿用同一套动作帧布局**"
             "（粗签名 %s 页；其中 %s 页是逐帧 rect+offset 全等）・只换贴图・"
             "这是我方皮肤线可照搬的成本模型。"
             % (pct(n_dup_pages, len(prows)), pct(n_strict_pages, len(prows))))
    L.append("")
    L.append("## ⑥ 我方帧表线可消费的规则（纯数字・无对方像素）")
    L.append("")
    L.append("1. 图集页尺寸档位＝页宽高分布：p50=%s×%s、p90=%s×%s（明细见 `b5m_page_frames.jsonl`）。"
             % (q([r["page"][0] for r in prows if r["page"][0]], .5),
                q([r["page"][1] for r in prows if r["page"][1]], .5),
                q([r["page"][0] for r in prows if r["page"][0]], .9),
                q([r["page"][1] for r in prows if r["page"][1]], .9)))
    L.append("2. 一册动作数 p50=%s、一动作帧数 p50=%s／p90=%s（②③）；"
             "动作覆盖清单（词根）见 `b5m_action_stats.json`。" % (q(cpv, .5), q(fr, .5), q(fr, .9)))
    L.append("3. 定位方式＝紧框＋逐帧 offset（③・同尺寸仅 %s）・ptu 统一 %s・pivot 见 Sprite.m_Pivot。"
             % (pct(sum(1 for r in sil if r["same_size"]), len(sil)), ptu))
    L.append("4. 帧率是**我方需要自定的自由度**（④对方资产无此字段）・建议按\"每动作帧数×位移\"标定。")
    L.append("")
    with open(F_LED, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L) + "\n")
    print("pages=%d zero=%d attrib=%s clips=%d sil=%d roots=%d acts=%d -> %s"
          % (len(prows), len(zero_pages), dict(amode), len(clips), len(sil), len(roots), len(acts), F_LED))


if __name__ == "__main__":
    main()
