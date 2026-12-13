# -*- coding: utf-8 -*-
"""S47・票F・F5 步 4：类面聚合＝配比／挂载骨架／序列帧档（全部现算于 `f5_scan.jsonl`）。
输出 `f5_class_matrix.md`＋`f5_class_matrix.json`・口径全部写死在此、供主理人 grep 复算。
类名可解度只有 inline 那批（`ParticleSystem`／`Sprite`…）・`#1 #4 #28 #114 #115` 走 CommonString
索引本包不可全局解・只以 **root 的一级字段签名** 代替类名（`f5_class_census.json` 的
`id_field_sig`）・⛔ 凭记忆贴类名表。"""
import collections
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
SCAN = os.path.join(HERE, "f5_scan.jsonl")
CEN = os.path.join(HERE, "f5_class_census.json")
O_MD = os.path.join(HERE, "f5_class_matrix.md")
O_JS = os.path.join(HERE, "f5_class_matrix.json")

# class_id 直取（id 是盘上事实・名字只在 inline 可解时用作展示）
PS, PSR, SPR, TEX, MAT, SHD, SPRR = "198", "199", "213", "28", "21", "48", "212"
MESH, MF, MR, SPA, MB, MS = "43", "33", "23", "687078895", "114", "115"
FLAGS = [("particle", PS), ("sprite", SPR), ("spriteRenderer", SPRR), ("texture", TEX),
         ("material", MAT), ("shader", SHD), ("mesh", MESH), ("meshFilter", MF),
         ("meshRenderer", MR), ("spriteAtlas", SPA), ("monoBehaviour", MB)]


def pct(a, b):
    return 0.0 if not b else round(100.0 * a / b, 1)


def q(vals, p):
    if not vals:
        return None
    v = sorted(vals)
    i = min(len(v) - 1, int(round(p * (len(v) - 1))))
    return v[i]


def cnt(r, cid):
    c = cid if isinstance(cid, str) else str(cid)
    return sum(v for k, v in r["cls"].items() if k.split("|")[0] == c)


def main():
    rows = [json.loads(l) for l in open(SCAN, encoding="utf-8") if l.strip()]
    ok = [r for r in rows if "cls" in r]
    cen = json.load(open(CEN, encoding="utf-8"))
    per = collections.defaultdict(list)
    for r in ok:
        per[r["group"]].append(r)
    out = {"bundles_total": len(rows), "bundles_scanned": len(ok),
           "errors": len(rows) - len(ok), "groups": {}}
    for g, rs in sorted(per.items(), key=lambda x: -len(x[1])):
        d = {"bundles": len(rs), "mb": round(sum(r["bytes"] for r in rs) / 1048576.0, 1),
             "objs": sum(r["nobj"] for r in rs)}
        for lbl, cid in FLAGS:
            ks = [cnt(r, cid) for r in rs]
            d["has_" + lbl] = sum(1 for x in ks if x)
            d["pct_" + lbl] = pct(d["has_" + lbl], len(rs))
            d["n_" + lbl] = sum(ks)
        scr = collections.Counter()
        for r in rs:
            for s in r.get("scripts", []):
                scr[s] += 1
        d["scripts_uniq"] = len(scr)
        d["scripts_top"] = scr.most_common(14)
        sp = [cnt(r, SPR) for r in rs]
        d["sprite_per_bundle"] = {"p10": q(sp, .10), "p50": q(sp, .50), "p90": q(sp, .90),
                                  "max": max(sp) if sp else None,
                                  "ge2_bundles": sum(1 for x in sp if x >= 2),
                                  "ge2_pct": pct(sum(1 for x in sp if x >= 2), len(sp))}
        ps = [cnt(r, PS) for r in rs]
        d["ps_per_bundle"] = {"p50": q(ps, .50), "p90": q(ps, .90),
                              "max": max(ps) if ps else None}
        out["groups"][g] = d
    sp_all = [cnt(r, SPR) for r in ok if r["group"] not in
              ("graphiceffecttextureseparatelygroup", "commoneffectspritesgroup", "unitspritesgroup")]
    out["sprite_only_bundles"] = sum(1 for x in sp_all if x >= 2)
    scr_all = collections.Counter()
    for r in ok:
        for s in r.get("scripts", []):
            scr_all[s] += 1
    out["scripts_all_uniq"] = len(scr_all)
    out["scripts_all_top"] = scr_all.most_common(60)
    asm = collections.Counter()
    for s, k in scr_all.items():
        asm[s.split("|")[-1]] += k
    out["assemblies"] = asm.most_common()
    cls_all = collections.Counter()
    for r in ok:
        for k, v in r["cls"].items():
            cls_all[k] += v
    out["classes_all"] = cls_all.most_common()
    out["id_field_sig"] = cen.get("id_field_sig", {})
    json.dump(out, open(O_JS, "w", encoding="utf-8", newline="\n"),
              ensure_ascii=False, indent=1)

    L = ["# F5 类面矩阵（现算于 `f5_scan.jsonl`・⛔ 手填）", ""]
    L.append("> 扫描：%d/%d 册・err %d・类名只认 TypeTree root 的 inline 字段（`#id`＝CommonString 索引形态、"
             "本包无表可解・以一级字段签名代名）。\n" % (len(ok), len(rows), len(rows) - len(ok)))
    L.append("## 1 各组形态配比（有该类物件的册数／占比）")
    L.append("")
    L.append("| group | 册 | MB | 粒子 | 序列帧Sprite | SpriteRenderer | 贴图 | 材质 | Shader | Mesh | MeshFilter/Renderer | SpriteAtlas | MonoBehaviour |")
    L.append("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
    for g, d in out["groups"].items():
        L.append("| `%s` | %d | %.1f | %d/%s%% | %d/%s%% | %d/%s%% | %d/%s%% | %d/%s%% | %d/%s%% | %d | %d/%d | %d/%s%% | %d/%s%% |"
                 % (g, d["bundles"], d["mb"],
                    d["has_particle"], d["pct_particle"],
                    d["has_sprite"], d["pct_sprite"],
                    d["has_spriteRenderer"], d["pct_spriteRenderer"],
                    d["has_texture"], d["pct_texture"],
                    d["has_material"], d["pct_material"],
                    d["has_shader"], d["pct_shader"],
                    d["n_mesh"], d["has_meshFilter"], d["has_meshRenderer"],
                    d["has_spriteAtlas"], d["pct_spriteAtlas"],
                    d["has_monoBehaviour"], d["pct_monoBehaviour"]))
    L.append("")
    L.append("## 2 物件总量（类→物件数・全 9 组）")
    L.append("")
    L.append("| class_id|名 | 物件数 |")
    L.append("|---|---|")
    for k, v in out["classes_all"][:26]:
        L.append("| `%s` | %d |" % (k, v))
    L.append("")
    L.append("## 3 每册 Sprite 数＝特效序列帧档（与票E clip 帧数同标尺比较）")
    L.append("")
    for g, d in out["groups"].items():
        s = d["sprite_per_bundle"]
        L.append("- `%s`：p10=%s／p50=%s／p90=%s／max=%s・≥2 帧的册 %d（%s%%）"
                 % (g, s["p10"], s["p50"], s["p90"], s["max"], s["ge2_bundles"], s["ge2_pct"]))
    L.append("")
    L.append("## 4 脚本类名录（MonoScript `m_ClassName|m_AssemblyName`・盘上现读）")
    L.append("")
    L.append("- 全量唯一脚本类 **%d** 个・装配分布：%s" % (out["scripts_all_uniq"],
             "、".join("%s×%d" % (k, v) for k, v in out["assemblies"])))
    L.append("")
    for g, d in out["groups"].items():
        L.append("**%s**（唯一 %d）：%s" % (g, d["scripts_uniq"],
                 "、".join("`%s`×%d" % (s.split("|")[0], k) for s, k in d["scripts_top"][:10])))
    L.append("")
    L.append("## 5 未解类名的字段签名（`f5_class_census.json`・供判类）")
    L.append("")
    for cid, sig in sorted(out["id_field_sig"].items(), key=lambda x: -int(x[0]) if x[0].isdigit() else 0):
        L.append("- `#%s`：%s" % (cid, "／".join("`%s`×%d" % (s, k) for s, k in sig[:1])))
    L.append("")
    open(O_MD, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
    print("-> %s / %s" % (O_MD, O_JS))
    for g, d in out["groups"].items():
        print("%-34s b=%4d particle=%5.1f%% sprite=%5.1f%% mesh=%4d tex=%5.1f%% scrU=%d"
              % (g, d["bundles"], d["pct_particle"], d["pct_sprite"], d["n_mesh"],
                 d["pct_texture"], d["scripts_uniq"]))


if __name__ == "__main__":
    main()
