# -*- coding: utf-8 -*-
"""S47・票F・F5 步 8：依赖图与命名挂载面（回答「特效怎么挂到角色上」）・全部现算于
`f5_deps.jsonl`（每册 142 物件的 m_AssetBundleName／m_Dependencies／m_Container）＋
`f5_cabindex.jsonl`（7056 册 CAB→路径）＋`f2_units.jsonl`（533 个 unit 核名）。
产物：`f5_graph.md`＋`f5_graph.json`・⛔ 手填。"""
import collections
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
DEP = os.path.join(HERE, "f5_deps.jsonl")
IDX = os.path.join(HERE, "f5_cabindex.jsonl")
UNI = os.path.join(HERE, "f2_units.jsonl")
ADDR = os.path.join(HERE, "f5_addr.jsonl")
GRP = os.path.join(HERE, "f5_groups.jsonl")
O_MD = os.path.join(HERE, "f5_graph.md")
O_JS = os.path.join(HERE, "f5_graph.json")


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


def main():
    fx_groups = {r["group"] for r in rows(GRP) if r.get("fx")}
    cab2 = {}
    for r in rows(IDX):
        for c in r.get("cabs", []):
            cab2[c.lower()] = r
    dep = [r for r in rows(DEP) if not r.get("err")]
    units = {u["core"] for u in rows(UNI)}
    addrs = rows(ADDR)

    matrix = collections.defaultdict(collections.Counter)
    fanin = collections.Counter()
    fanin_bundles = collections.Counter()
    stats = collections.defaultdict(lambda: {"n": 0, "zero": 0, "dep_sum": 0,
                                            "assets_sum": 0, "assets_named": 0,
                                            "dep_to_unit_sprite": 0, "dep_to_sprite_asset": 0})
    per_bundle = []
    flat_targets = collections.Counter()
    for r in dep:
        g = r["group"]
        st = stats[g]
        st["n"] += 1
        st["dep_sum"] += r["ndeps"]
        st["zero"] += 1 if r["ndeps"] == 0 else 0
        ct = r.get("container") or {}
        st["assets_sum"] += ct.get("n", 0)
        st["assets_named"] += ct.get("n_named", 0)
        tg = []
        for d in r["deps"]:
            hit = cab2.get(str(d).lower())
            if not hit:
                continue
            tg.append(hit["group"])
            matrix[g][hit["group"]] += 1
            fanin[hit["group"]] += 1
            fanin_bundles[hit["path"]] += 1
            if hit["group"] in ("spriteassetgroup", "unitspritesgroup"):
                st["dep_to_unit_sprite"] += 1
            if hit["group"] == "spriteassetgroup":
                st["dep_to_sprite_asset"] += 1
            if hit["group"] == "(flat)":
                flat_targets[os.path.basename(hit["path"])] += 1
        per_bundle.append({"addr": r["addr"], "group": g, "fam": r["fam"], "ndeps": r["ndeps"],
                           "assets": ct.get("n", 0), "tg": tg})

    # 命名挂载：特效地址里出现的 unit 核名
    named = collections.Counter()
    hit_rows = []
    for r in addrs:
        a = r["addr"].lower()
        owner = None
        parts = [p for p in a.split("/") if p]
        for p in parts:
            if p in units:
                owner = p
                break
        if not owner:
            for u in units:
                if len(u) > 5 and u in a:
                    owner = u
                    break
        named[(r["group"], bool(owner))] += 1
        if owner:
            hit_rows.append({"group": r["group"], "addr": r["addr"], "owner": owner,
                             "bytes": r["bytes"]})
    per_grp_owner = collections.defaultdict(lambda: [0, 0, collections.Counter()])
    for k, v in named.items():
        g = per_grp_owner[k[0]]
        g[0 if k[1] else 1] += v
    for h in hit_rows:
        per_grp_owner[h["group"]][2][h["owner"]] += 1

    out = {"deps_rows": len(dep), "cab_index": len(cab2), "unit_cores": len(units),
           "per_group": {g: {"bundles": v["n"], "zero_dep": v["zero"],
                             "avg_dep": round(v["dep_sum"] / float(v["n"]), 2),
                             "assets_total": v["assets_sum"],
                             "assets_named": v["assets_named"],
                             "dep_to_unit_sprite": v["dep_to_unit_sprite"],
                             "dep_to_sprite_asset": v["dep_to_sprite_asset"]}
                         for g, v in sorted(stats.items(), key=lambda x: -x[1]["n"])},
           "fx_to_spriteasset_edges": sum(v["dep_to_sprite_asset"] for g, v in stats.items()
                                          if g in fx_groups),
           "fx_bundles_scanned": sum(v["n"] for g, v in stats.items() if g in fx_groups),
           "matrix": {g: dict(c.most_common(14)) for g, c in matrix.items()},
           "fanin": fanin.most_common(20),
           "fanin_top_bundles": [{"path": p, "n": k}
                                 for p, k in fanin_bundles.most_common(20)],
           "flat_targets": flat_targets.most_common(12),
           "naming": {g: {"with_owner": v[0], "without": v[1],
                          "owners_top": v[2].most_common(10), "owners_uniq": len(v[2])}
                      for g, v in sorted(per_grp_owner.items(), key=lambda x: -(x[1][0]))},
           "owner_hits_total": len(hit_rows)}
    json.dump(out, open(O_JS, "w", encoding="utf-8", newline="\n"), ensure_ascii=False, indent=1)

    L = ["# F5 依赖图与挂载面（现算于盘）", ""]
    L.append("> 依据＝每册 SerializedFile 的 class 142 物件三字段（`m_AssetBundleName`／"
             "`m_Dependencies`／`m_Container`）・CAB→路径由 7056 册 block-info 索引（`f5_cabindex.jsonl`）・"
             "依赖不是同名推断・是包内声明。")
    L.append("")
    L.append("## 1 每组依赖度")
    L.append("")
    L.append("| group | 册 | 零依赖册 | 平均依赖数 | container 资产条数 | 指向 unit 图集的依赖 |")
    L.append("|---|---|---|---|---|---|")
    for g, v in out["per_group"].items():
        L.append("| `%s` | %d | %d | %.2f | %d | %d |"
                 % (g, v["bundles"], v["zero_dep"], v["avg_dep"], v["assets_total"],
                    v["dep_to_unit_sprite"]))
    L.append("")
    L.append("## 2 组×组依赖矩阵（谁吃谁的资源）")
    L.append("")
    for g, m in out["matrix"].items():
        L.append("- `%s` → %s" % (g, "、".join("%s×%d" % (k, v) for k, v in
                                              sorted(m.items(), key=lambda x: -x[1]))))
    L.append("")
    L.append("> 上表每组只列 Top 14・**「特效组 → `spriteassetgroup`」的精确边数（未截断）＝ %d 条**"
             "（分母＝特效组扫描到依赖面的 %d 册）・同口径「→ `unitspritesgroup`」＝ %d 条。"
             % (out["fx_to_spriteasset_edges"], out["fx_bundles_scanned"],
                sum(stats[g]["dep_to_unit_sprite"] - stats[g]["dep_to_sprite_asset"]
                    for g in fx_groups if g in stats)))
    L.append("## 3 被依赖榜（共享池）")
    L.append("")
    L.append("- 组级：%s" % "、".join("%s×%d" % e for e in out["fanin"][:12]))
    L.append("- 单册 Top：%s" % "、".join("`%s`×%d" % (os.path.basename(x["path"]), x["n"])
                                        for x in out["fanin_top_bundles"][:10]))
    L.append("- `(flat)` 目标实际是：%s" % "、".join("`%s`×%d" % e for e in out["flat_targets"][:8]))
    L.append("")
    L.append("## 4 命名挂载（特效地址里能否找到 unit 核名）")
    L.append("")
    L.append("| group | 命中 unit 核名 | 未命中 | 唯一 owner | Top owner |")
    L.append("|---|---|---|---|---|")
    for g, v in out["naming"].items():
        L.append("| `%s` | %d | %d | %d | %s |"
                 % (g, v["with_owner"], v["without"], v["owners_uniq"],
                    "、".join("%s×%d" % e for e in v["owners_top"][:6])))
    L.append("")
    L.append("（命中总数 %d・unit 核名共 %d 个）・口径＝地址路径分段等于 `f2_units.jsonl` 的 core・"
             "或核名作为子串出现在路径里・**只是命名线索・挂载机制看 §1/§2 与脚本字段**"
             % (out["owner_hits_total"], out["unit_cores"]))
    L.append("")
    open(O_MD, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
    print("-> %s / %s" % (O_MD, O_JS))
    for g, v in out["per_group"].items():
        print("%-34s n=%4d zero=%4d avg_dep=%.2f ->unit_tex=%d"
              % (g, v["bundles"], v["zero_dep"], v["avg_dep"], v["dep_to_unit_sprite"]))
    print("naming:", {g: (v["with_owner"], v["without"]) for g, v in out["naming"].items()})


if __name__ == "__main__":
    main()
