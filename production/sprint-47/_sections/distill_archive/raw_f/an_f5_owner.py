# -*- coding: utf-8 -*-
"""S47・票F・F5 步 9：归属面（哪些特效是某个角色专属・哪些是横切主题）・纯地址路径与命名现算。
口径（写死在此・供主理人 grep 复算）：
  unit base ＝ `f2_units.jsonl` 的 core 去掉 `unit_` 前缀与扩展名（例 `unit_hero_adira.asset`→`hero_adira`）・
  owner_dir ＝ 特效地址的父目录名等于某个 unit base（例 `graphiceffects/hero_adira/…`）・
  owner_tok ＝ 文件名里出现的最长 unit base 末段词（长度≥5・例 `aimibackjump_queen`→无・`adelineblackholerelease`→`adeline`）・
  root ＝ 文件名去掉扩展名与 owner_tok・再去掉末段变体后缀之后的「特效本体名」・
  suffix ＝ 文件名末段 `_x`（只在出现≥3 次时计为变体词素・同 F2 §2.8 的相对口径）。
⛔ 用这条命名归属替代依赖图（依赖图见 `f5_graph.md`）・两条各说各的：命名＝给谁用・依赖＝吃哪些资源。
产物：`f5_owner.md`＋`f5_owner.json`。"""
import collections
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
ADDR = os.path.join(HERE, "f5_addr.jsonl")
UNI = os.path.join(HERE, "f2_units.jsonl")
O_MD = os.path.join(HERE, "f5_owner.md")
O_JS = os.path.join(HERE, "f5_owner.json")
MIN_TOK = 5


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


def main():
    units = rows(UNI)
    bases, fac_of = {}, {}
    for u in units:
        c = u["core"]
        if not c.startswith("unit_"):
            continue
        b = re.sub(r"\.(asset|spriteatlas|psd|png|prefab)$", "", c[5:])
        bases[b] = u
        fac_of[b] = u.get("faction") or b.split("_")[0]
    toks = sorted({b.split("_")[-1] for b in bases if len(b.split("_")[-1]) >= MIN_TOK},
                  key=len, reverse=True)
    tok_dir = sorted(bases, key=len, reverse=True)

    per_group = collections.defaultdict(lambda: {"n": 0, "dir_owner": 0, "tok_owner": 0,
                                                 "owners": collections.Counter(),
                                                 "roots": collections.Counter(),
                                                 "suf": collections.Counter(),
                                                 "root_by_owner": collections.defaultdict(set),
                                                 "bytes": 0})
    owner_all = collections.Counter()
    owner_dir_all = collections.Counter()
    root_all = collections.Counter()
    root_owners = collections.defaultdict(set)
    suf_all = collections.Counter()
    noowner = collections.Counter()
    for r in rows(ADDR):
        a = r["addr"]
        parts = a.split("/")
        fn = parts[-1]
        stem = re.sub(r"\.[a-z0-9]+$", "", fn)
        g = per_group[r["group"]]
        g["n"] += 1
        g["bytes"] += r["bytes"]
        od = None
        if len(parts) >= 3:
            cand = parts[-2]
            if cand in tok_dir:
                od = cand
        ot = None
        for t in toks:
            if t in stem:
                ot = t
                break
        g["dir_owner"] += 1 if od else 0
        g["tok_owner"] += 1 if (ot and not od) else 0
        owner = od or (next((b for b in tok_dir if b.endswith("_" + ot)), None) if ot else None)
        if owner:
            g["owners"][owner] += 1
            owner_all[owner] += 1
        if od:
            owner_dir_all[od] += 1
        suf = stem.split("_")[-1] if "_" in stem else ""
        if suf:
            g["suf"][suf] += 1
            suf_all[suf] += 1
        root = stem
        if ot:
            root = root.replace(ot, "")
        if suf and suf_all[suf] >= 3 and root.endswith("_" + suf):
            root = root[: -len(suf) - 1]
        root = root.strip("_") or stem
        g["roots"][root] += 1
        root_all[root] += 1
        if owner:
            g["root_by_owner"][owner].add(root)
            root_owners[root].add(owner)
        if not owner:
            noowner[r["group"]] += 1
        r["_owner"] = owner
        r["_root"] = root

    have = {b: owner_all.get(b, 0) for b in bases}
    zero = [b for b, v in have.items() if v == 0]
    dir_top = collections.Counter()
    dir_nonunit = collections.Counter()
    for r in rows(ADDR):
        parts = r["addr"].split("/")
        if len(parts) >= 2:
            d = parts[-2]
            dir_top[d] += 1
            if d not in tok_dir:
                dir_nonunit[d] += 1
    fac_zero = collections.Counter(fac_of[b] for b in zero)
    fac_tot = collections.Counter(fac_of[b] for b in bases)
    fac_have = collections.Counter(fac_of[b] for b, v in have.items() if v)
    shared_root = [(k, len(v), root_all[k]) for k, v in root_owners.items() if len(v) > 1]
    shared_root.sort(key=lambda x: (-x[1], -x[2]))
    only1 = sum(1 for k, v in root_owners.items() if len(v) == 1)
    suf_ge3 = [(k, v) for k, v in suf_all.most_common() if v >= 3]
    n_all = sum(v["n"] for v in per_group.values())
    fac_owner = collections.Counter(fac_of[o] for o in owner_all if o in fac_of)
    sub_only = collections.Counter()
    for r in rows(ADDR):
        parts = r["addr"].split("/")
        if len(parts) < 2 or parts[-2] in bases:
            continue
        for b in tok_dir:
            if b in parts[-2]:
                sub_only[b] += 1
                break
    out = {"unit_bases": len(bases), "owner_tok_uniq": len(toks),
           "fx_rows_total": n_all,
           "owner_hit_pct": round(100.0 * sum(owner_all.values()) / max(1, n_all), 1),
           "dir_uniq": len(dir_top), "dir_is_unit": sum(1 for d in dir_top if d in bases),
           "dir_top": dir_top.most_common(30),
           "dir_nonunit_top": dir_nonunit.most_common(30),
           "owner_faction": fac_owner.most_common(),
           "groups": {g: {"n": v["n"], "mb": round(v["bytes"] / 1048576.0, 1),
                          "dir_owner": v["dir_owner"], "tok_owner": v["tok_owner"],
                          "owner_uniq": len(v["owners"]),
                          "owners_top": v["owners"].most_common(12),
                          "root_uniq": len(v["roots"]), "roots_top": v["roots"].most_common(14),
                          "suf_top": v["suf"].most_common(12)}
                      for g, v in sorted(per_group.items(), key=lambda x: -x[1]["n"])},
           "owners_total_bundles": sum(owner_all.values()),
           "owners_uniq": len(owner_all),
           "owners_top": owner_all.most_common(20),
           "dir_tier_bundles": sum(owner_dir_all.values()),
           "dir_tier_uniq": len(owner_dir_all),
           "dir_tier_faction": collections.Counter(fac_of[o] for o in owner_dir_all).most_common(),
           "dir_tier_top": owner_dir_all.most_common(20),
           "owners_all": owner_all.most_common(),
           "dir_sub_only_units": len(sub_only),
           "dir_sub_only_bundles": sum(sub_only.values()),
           "dir_sub_only_top": sub_only.most_common(20),
           "units_with_fx": len([1 for v in have.values() if v]),
           "units_zero_fx": len(zero),
           "fx_per_unit": {"p50": sorted(have.values())[len(have) // 2],
                           "max": max(have.values()) if have else 0},
           "faction_have": {k: "%d/%d" % (fac_have[k], fac_tot[k]) for k in fac_tot},
           "faction_zero_top": fac_zero.most_common(10),
           "roots_uniq": len(root_all), "roots_single_owner": only1,
           "roots_shared_by_owner": len(shared_root),
           "roots_shared_top": shared_root[:20],
           "suffix_ge3": suf_ge3[:40], "no_owner_by_group": no_owner(noowner)}
    json.dump(out, open(O_JS, "w", encoding="utf-8", newline="\n"), ensure_ascii=False, indent=1)

    L = ["# F5 归属面（谁专属／谁横切・现算于地址命名）", ""]
    L.append("> unit base %d 个・owner 词 %d 个・**命名归属与资源依赖是两条不同的证据链**"
             "（依赖见 `f5_graph.md`）。" % (out["unit_bases"], out["owner_tok_uniq"]))
    L.append("")
    L.append("## 1 逐组归属结构")
    L.append("")
    L.append("| group | 册 | MB | 目录即 owner | 文件名含 owner | 唯一 owner | 唯一 root |")
    L.append("|---|---|---|---|---|---|---|")
    for g, v in out["groups"].items():
        L.append("| `%s` | %d | %.1f | %d | %d | %d | %d |"
                 % (g, v["n"], v["mb"], v["dir_owner"], v["tok_owner"], v["owner_uniq"],
                    v["root_uniq"]))
    L.append("")
    L.append("## 2 角色覆盖")
    L.append("")
    L.append("- 有专属特效的 unit base **%d／%d**・零专属的 **%d**・归属命中的特效册共 %d（唯一 owner %d）・"
             "每角色专属数 p50=%s／max=%s。"
             % (out["units_with_fx"], out["unit_bases"], out["units_zero_fx"],
                out["owners_total_bundles"], out["owners_uniq"], out["fx_per_unit"]["p50"],
                out["fx_per_unit"]["max"]))
    L.append("- 派系覆盖：%s" % "、".join("%s %s" % (k, v) for k, v in out["faction_have"].items()))
    L.append("- 零专属最多的派系：%s" % "、".join("%s×%d" % e for e in out["faction_zero_top"]))
    L.append("- 专属册数 Top owner：%s" % "、".join("`%s`×%d" % e for e in out["owners_top"][:12]))
    L.append("")
    L.append("## 2b 目录词表（特效放在什么名字的目录下）")
    L.append("")
    L.append("- 父目录唯一名 **%d** 个・其中等于某个 unit base 的 **%d** 个・"
             "归属命中占全组特效册 **%s%%**。"
             % (out["dir_uniq"], out["dir_is_unit"], out["owner_hit_pct"]))
    L.append("- 目录 Top：%s" % "、".join("`%s`×%d" % e for e in out["dir_top"][:16]))
    L.append("- 不是 unit 名的目录 Top：%s"
             % "、".join("`%s`×%d" % e for e in out["dir_nonunit_top"][:16]))
    L.append("- 有专属特效的 owner 按派系：%s"
             % "、".join("%s×%d" % e for e in out["owner_faction"]))
    L.append("- **只按强档（目录整段＝unit base）**：%d 册／%d 个 owner・派系＝%s・Top＝%s"
             % (out["dir_tier_bundles"], out["dir_tier_uniq"],
                "、".join("%s×%d" % e for e in out["dir_tier_faction"]),
                "、".join("`%s`×%d" % e for e in out["dir_tier_top"][:6])))
    L.append("- 放宽到「目录名**包含** unit base」（非整段相等）另可再挂 %d 个 unit・%d 册・"
             "例：%s・**本表不采用这条口径**・只作漏检量级。"
             % (out["dir_sub_only_units"], out["dir_sub_only_bundles"],
                "、".join("`%s`×%d" % e for e in out["dir_sub_only_top"][:6])))
    L.append("- 全部 owner（%d 个・按专属册数）：%s"
             % (len(out["owners_all"]),
                "、".join("%s×%d" % e for e in out["owners_all"])))
    L.append("")
    L.append("## 3 特效本体的复用杠杆（root 被几个 owner 共用）")
    L.append("")
    L.append("- 唯一 root **%d** 个・只属于 1 个 owner 的 %d 个・被≥2 owner 共用的 %d 个。"
             % (out["roots_uniq"], out["roots_single_owner"], out["roots_shared_by_owner"]))
    L.append("- 共用榜：%s" % "、".join("`%s`（%d 主/%d 册）" % (k, n, b)
                                       for k, n, b in out["roots_shared_top"][:14]))
    L.append("")
    L.append("## 4 变体后缀（≥3 次・同 F2 §2.8 相对口径）")
    L.append("")
    L.append("、".join("`%s`×%d" % e for e in out["suffix_ge3"][:40]))
    L.append("")
    L.append("## 5 逐组明细")
    L.append("")
    for g, v in out["groups"].items():
        L.append("### `%s`" % g)
        L.append("")
        L.append("- owner Top：%s" % "、".join("`%s`×%d" % e for e in v["owners_top"][:8]))
        L.append("- root Top：%s" % "、".join("`%s`×%d" % e for e in v["roots_top"][:10]))
        L.append("- 后缀 Top：%s" % "、".join("`%s`×%d" % e for e in v["suf_top"][:8]))
        L.append("")
    open(O_MD, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
    print("-> %s / %s" % (O_MD, O_JS))
    print("units_with_fx=%d/%d zero=%d roots=%d shared=%d owner_bundles=%d"
          % (out["units_with_fx"], out["unit_bases"], out["units_zero_fx"], out["roots_uniq"],
             out["roots_shared_by_owner"], out["owners_total_bundles"]))


def no_owner(x):
    return dict(x)


if __name__ == "__main__":
    main()
