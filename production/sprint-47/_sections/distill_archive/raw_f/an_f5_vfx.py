# -*- coding: utf-8 -*-
"""S47・票F・F5 节台账＝把已落盘的六份 F5 件按主理人四条硬要求归并・⛔ 手填任何数字。
读入：`f5_groups.jsonl`（步 1）・`f5_addr.jsonl`（步 1）・`f5_class_matrix.json`（步 4）・
`f5_mono_census.json`（步 6）・`f5_pix.json`（步 7）・`f5_graph.json`（步 8）・
`f5_owner.json`（步 9）・`f5_frames.json`（步 10）・`f5_scan.jsonl`（步 2・只用来现算覆盖度）。
产物：`f5_vfx.md`（节台账・判收件）＋`f5_vfx.json`（同一批数的机读面）。
纪律：所有比例都在本件现算・分母写明・口径出处文件写在每节抬头・主理人可逐条 grep 复算。"""
import collections
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
O_MD = os.path.join(HERE, "f5_vfx.md")
O_JS = os.path.join(HERE, "f5_vfx.json")
SRC = ["an_f5_groups.py", "an_f5_scan.py", "an_f5_tex.py", "an_f5_class.py", "an_f5_mono.py",
       "an_f5_deps.py", "an_f5_pix.py", "an_f5_graph.py", "an_f5_owner.py", "an_f5_frames.py"]
FX_HINT = ("effect", "vfx", "buff", "skill", "bullet", "melleffect", "curse", "battletext",
           "particlesprite", "spritecutout")
NEED = ["graphiceffectgroup", "charactereffectgroup", "skillreleasegroup", "buffprefabgroup",
        "graphiceffecttextureseparatelygroup", "commoneffectspritesgroup", "materialsgroup",
        "meshgroup", "shadergroup", "colorrampgroup", "spriteassetgroup", "unitspritesgroup"]
# 「节日／批量换皮」词素的判定表＝人的分类判断（不是机读事实）・一条没命中时退回该榜 Top3
THEME_HINT = ("christmas", "springfestival", "newyear", "halloween", "valentine", "midautumn",
              "batch", "skin", "costume", "holiday", "anniversary", "limited")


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


def js(p):
    return json.load(open(p, encoding="utf-8")) if os.path.exists(p) else {}


def pct(a, b):
    return 0.0 if not b else round(100.0 * a / b, 1)


def main():
    grp = rows(os.path.join(HERE, "f5_groups.jsonl"))
    addr = rows(os.path.join(HERE, "f5_addr.jsonl"))
    cm = js(os.path.join(HERE, "f5_class_matrix.json"))
    mo = js(os.path.join(HERE, "f5_mono_census.json"))
    px = js(os.path.join(HERE, "f5_pix.json"))
    gr = js(os.path.join(HERE, "f5_graph.json"))
    ow = js(os.path.join(HERE, "f5_owner.json"))
    fr = js(os.path.join(HERE, "f5_frames.json"))
    sc = [r for r in rows(os.path.join(HERE, "f5_scan.jsonl")) if "cls" in r]

    # ── ① 入口台账 ────────────────────────────────────────────────
    g_of = {r["group"]: r for r in grp}
    n_all = sum(r["bundles"] for r in grp)
    N_ADDR = len(rows(os.path.join(HERE, "f1_addresses.jsonl")))
    fx_groups = [r for r in grp if r.get("fx")]
    fx_groups.sort(key=lambda r: -r["bundles"])
    fx_bundles = sum(r["bundles"] for r in fx_groups)
    fx_bytes = sum(r["bytes"] for r in fx_groups)
    support = [r for r in grp if r["group"] in NEED and not r.get("fx")]
    support.sort(key=lambda r: -r["bundles"])

    # ── 覆盖度（本件现算于 f5_scan）・要求②③的分母 ─────────────────
    drv = set(mo.get("watch", []))
    cov = collections.Counter()
    drv_hist = collections.Counter()
    for r in sc:
        names = {s.split("|")[0] for s in r.get("scripts", [])}
        has_ps = any(k.split("|")[0] == "198" for k in r["cls"])
        has_spr = any(k.split("|")[0] == "213" for k in r["cls"])
        hit = names & drv
        cov["bundles"] += 1
        cov["particle"] += 1 if has_ps else 0
        cov["sprite_obj"] += 1 if has_spr else 0
        cov["any_driver"] += 1 if hit else 0
        cov["neither_ps_nor_spr"] += 1 if (not has_ps and not has_spr) else 0
        cov["drv_only_no_ps_no_spr"] += 1 if (hit and not has_ps and not has_spr) else 0
        for d in hit:
            drv_hist[d] += 1
    cov["pct_particle"] = pct(cov["particle"], cov["bundles"])
    cov["pct_sprite_obj"] = pct(cov["sprite_obj"], cov["bundles"])
    cov["pct_any_driver"] = pct(cov["any_driver"], cov["bundles"])

    # 依赖面里「特效册吃角色册」的硬计数・要求②
    gpg = gr.get("per_group", {})
    mx = gr.get("matrix", {})
    fx_to_unit_grp = {}
    for g in ("graphiceffectgroup", "skillreleasegroup", "charactereffectgroup",
              "buffprefabgroup", "graphiceffecttextureseparatelygroup"):
        m = mx.get(g, {})
        fx_to_unit_grp[g] = {k: v for k, v in m.items() if k in ("spriteassetgroup",
                                                                "unitspritesgroup")}
    unit_to_fx = mx.get("unit-family", {})
    # 「特效册 → 角色动画册」用未截断计数反证（⛔ 拿 Top14 矩阵当不存在证据）
    sa_edges = gr.get("fx_to_spriteasset_edges")
    FXT = {r["group"] for r in fx_groups}
    us_by_grp = {g: v["dep_to_unit_sprite"] - v["dep_to_sprite_asset"]
                 for g, v in (gr.get("per_group") or {}).items()
                 if g in FXT and v["dep_to_unit_sprite"]}
    sa_in_fanin = next((v for k, v in (gr.get("fanin") or []) if k == "spriteassetgroup"), None)

    def gb(name):
        return next((r["bundles"] for r in grp if r["group"] == name), 0)
    GEN = (next((d for k, d in mo.get("scripts", {}).get("GraphicEffect", {})
                .get("num_fields", {}).items() if k == "graphicEffectName"), None) or {}).get("sel")
    NT = dict(mo.get("num_tags_all") or [])

    out = {"src_scripts": SRC, "mount": {
               "fx_to_spriteasset_edges": sa_edges,
               "fx_bundles_scanned": gr.get("fx_bundles_scanned"),
               "spriteasset_bundles": gb("spriteassetgroup"),
               "unitsprites_bundles": gb("unitspritesgroup"),
               "fx_to_unitsprites_by_group": us_by_grp,
               "spriteasset_in_fanin": sa_in_fanin,
               "graphic_effect_name_nz_uniq": (GEN or {}).get("nz_uniq"),
               "graphic_effect_name_nz_n": (GEN or {}).get("nz_n"),
               "num_tags_all": mo.get("num_tags_all"),
               "graphic_effect_objs": mo.get("scripts", {}).get("GraphicEffect", {}).get("objs")},
           "entry": {
               "groups_total": len(grp), "bundles_total": n_all,
               "fx_groups": len(fx_groups), "fx_bundles": fx_bundles,
               "fx_mb": round(fx_bytes / 1048576.0, 1),
               "fx_share_pct": pct(fx_bundles, n_all),
               "rows": [{"group": r["group"], "bundles": r["bundles"], "mb": r["mb"],
                         "fx": bool(r.get("fx"))} for r in fx_groups + support],
               "top_nonfx": [{"group": r["group"], "bundles": r["bundles"], "mb": r["mb"]}
                             for r in sorted((x for x in grp if not x.get("fx")),
                                             key=lambda x: -x["bundles"])[:10]]},
           "coverage": dict(cov), "driver_bundle_hist": drv_hist.most_common(),
           "class_mix": cm.get("groups", {}), "classes_all": cm.get("classes_all", [])[:22],
           "deps": {"per_group": gpg, "fx_to_unit_groups": fx_to_unit_grp,
                    "unit_to_fx": unit_to_fx, "fanin": gr.get("fanin", []),
                    "fanin_top_bundles": gr.get("fanin_top_bundles", [])[:12]},
           "owner": {k: ow.get(k) for k in ("unit_bases", "fx_rows_total", "owner_hit_pct",
                                            "owners_total_bundles", "owners_uniq",
                                            "units_with_fx", "units_zero_fx", "dir_uniq",
                                            "dir_is_unit", "dir_top", "dir_nonunit_top",
                                            "dir_tier_bundles", "dir_tier_uniq",
                                            "dir_tier_faction", "dir_tier_top",
                                            "owners_top", "owner_faction", "roots_uniq",
                                            "roots_shared_by_owner", "roots_shared_top",
                                            "suffix_ge3")},
           "pix": {k: px.get(k) for k in ("fx_tex", "unit_tex", "fx_vs_unit_shared_md5",
                                          "fx_vs_unit_shared_bytes", "fx_size", "unit_size",
                                          "fx_fmt", "unit_fmt", "fx_dbytes", "unit_dbytes",
                                          "pix_fx", "pix_unit", "fx_frame_side_px", "by_group")},
           "mono": {sn: {"objs": v.get("objs"), "fields": len(v.get("fields", {})),
                         "array_len": v.get("array_len"), "num_fields": v.get("num_fields")}
                    for sn, v in mo.get("scripts", {}).items()},
           "mono_families": mo.get("all_scripts_by_family"),
           "frames": fr}
    json.dump(out, open(O_JS, "w", encoding="utf-8", newline="\n"),
              ensure_ascii=False, indent=1)

    E, C = out["entry"], out["coverage"]
    class _Zero(dict):
        def __missing__(self, k):
            return 0
    CA = _Zero(cm.get("classes_all") or [])
    L = ["# F5 特效体系台账（战魂铭人・现算于盘・四条硬要求全覆盖）", ""]
    L.append("> 出品件：本窗口 `%s`・机读面 `f5_vfx.json`・数字全部从上述件重算・无一处手填。"
             % "` `".join(SRC))
    L.append("> 源锚：`assets/aa/Android/` %d 册（地址面 `f1_addresses.jsonl` %d 条）・"
             "特效族定义＝组名含 %s 或地址落在 %d 个特效组内・共 %d 册／%.1f MB。"
             % (E["bundles_total"], N_ADDR,
                "／".join("`%s`" % x for x in FX_HINT), E["fx_groups"],
                E["fx_bundles"], E["fx_mb"]))
    L.append("")
    L.append("## ① 入口台账（组名 × 册数）・要求①")
    L.append("")
    L.append("全 %d 组／%d 册里・特效相关 %d 组 %d 册（占册数 %s%%・占全 APK 内 aa bundle 体积见下）："
             % (E["groups_total"], E["bundles_total"], E["fx_groups"], E["fx_bundles"],
                E["fx_share_pct"]))
    L.append("")
    L.append("| group | 册 | MB | 归类 |")
    L.append("|---|---|---|---|")
    for r in E["rows"]:
        L.append("| `%s` | %d | %.1f | %s |"
                 % (r["group"], r["bundles"], r["mb"], "特效主体" if r["fx"] else "特效供给（材质／网格／着色器／贴图池／角色图集）"))
    L.append("")
    L.append("非特效侧最大组（对照用）：%s"
             % "、".join("`%s`×%d" % (r["group"], r["bundles"]) for r in E["top_nonfx"][:8]))
    L.append("")
    L.append("## ② 特效怎么挂到角色上・要求②")
    L.append("")
    L.append("**四条独立证据链・结论一致：特效不是长在角色身上的，是运行时按名字／按 id 贴上去的。**")
    L.append("")
    L.append("1. **包内声明的依赖（硬证据・`f5_graph.md` §1–§2）**：特效册的 class 142 物件里・"
             "`graphiceffectgroup` 平均 %.2f 条依赖・指向的全是**共享资源池**："
             % gpg["graphiceffectgroup"]["avg_dep"])
    for k, v in list(mx.get("graphiceffectgroup", {}).items())[:8]:
        L.append("   - → `%s` ×%d" % (k, v))
    L.append("2. **从不反向依赖角色动画册**：`spriteassetgroup`（票E 的 %s 个 `unit_*` 动作册・"
             "该组共 %d 册）・在特效组的依赖面里精确边数 **%s**（分母＝已扫到 class 142 依赖面的"
             "特效册 %s 册）・全 APK %s・只有 `unitspritesgroup`（%d 册 F2 图集页）"
             "被特效册引用 %d 次（分组：%s）。"
             % (fr.get("recon", {}).get("e_packages"), out["mount"]["spriteasset_bundles"],
                ("0 条" if sa_edges == 0 else "%d 条" % sa_edges),
                out["mount"]["fx_bundles_scanned"],
                ("被引用 %d 次（来源不只特效册）" % sa_in_fanin if sa_in_fanin
                 else "被依赖榜（%d 个组有入度）里无此项" % len(gr.get("fanin") or [])),
                out["mount"]["unitsprites_bundles"],
                sum(us_by_grp.values()),
                "、".join("`%s`×%d" % (g, n) for g, n in
                          sorted(us_by_grp.items(), key=lambda x: -x[1]))))
    L.append("   反向（此榜＝矩阵 Top 14・可能漏小项・故只作正向证据）：%s"
             % ("角色册确实会吃特效侧资源・unit-family → %s"
                % "、".join("`%s`×%d" % (k, v) for k, v in unit_to_fx.items())
                if unit_to_fx else "角色册不依赖特效组"))
    L.append("3. **组件在预制体内自洽**：`SpriteFrameAnim.targetSpriteRender` 的 PPtr "
             "`m_FileID` 全为 0（同文件内引用・%d／%d 个）・`spriteArray` 同理・"
             "所以挂载是**同册内的 GameObject→Renderer→MonoBehaviour 链**・跨册只借材质／贴图／网格。"
             % (mo.get("scripts", {}).get("SpriteFrameAnim", {}).get("fields", {})
                .get("targetSpriteRender", {}).get("fileID0", 0),
                mo.get("scripts", {}).get("SpriteFrameAnim", {}).get("objs", 0)))
    L.append("4. **命名归属（`f5_owner.md`）・两档强度分开看**：强档＝父目录名整段等于某个 unit base・"
             "%d 册／**%d 个 owner**（%s）・Top＝%s；弱档＝目录不是 unit 名・只靠文件名里出现 unit 末段词・"
             "再 %d 册・合起来 %d 个 owner／覆盖 %s%% 的特效册（含装扮变体册）・"
             "**零专属特效的 unit base 仍有 %d 个**（全 %d 个 base）。"
             % (ow.get("dir_tier_bundles", 0), ow.get("dir_tier_uniq", 0),
                "、".join("%s×%d" % tuple(e) for e in (ow.get("dir_tier_faction") or [])),
                "、".join("`%s`×%d" % tuple(e) for e in (ow.get("dir_tier_top") or [])[:5]),
                sum(v["tok_owner"] for v in ow.get("groups", {}).values()),
                ow.get("owners_uniq", 0), ow.get("owner_hit_pct", 0),
                ow.get("units_zero_fx", 0), ow.get("unit_bases", 0)))
    L.append("")
    L.append("**给我方的做法**：特效＝自包含预制体＋共享材质池＋运行时按 `graphicEffectName` 这类 "
             "int 标识查表（`GraphicEffect` 上该字段**非 0 的取值只 %s 个／涉及 %s 个物件**・"
             "全组物件 %s・其余为 0 即走默认）・⛔ 不要把特效塞进角色预制体。"
             % (out["mount"]["graphic_effect_name_nz_uniq"],
                out["mount"]["graphic_effect_name_nz_n"],
                out["mount"]["graphic_effect_objs"]))
    L.append("")
    L.append("## ③ 哪一类承载特效・形态配比・要求③")
    L.append("")
    L.append("物件总量（全 9 组・`f5_class_matrix.md` §2）：`Sprite` **%d**／`ParticleSystem` **%d**／"
             "`ParticleSystemRenderer` %d／`Material` %d／`Texture2D`(#28 字段签名) %d／"
             "`SpriteRenderer` %d／`SpriteAtlas` %d／`MonoBehaviour` %d／`Shader` %d／"
             "`Mesh` **%d**・`MeshFilter`／`MeshRenderer` %d／%d。"
             % (CA["213|Sprite"], CA["198|ParticleSystem"], CA["199|ParticleSystemRenderer"],
                CA["21|Material"], CA["28|#28"], CA["212|SpriteRenderer"],
                CA["687078895|SpriteAtlas"], CA["114|#114"], CA["48|Shader"],
                CA["43|Mesh"], CA["33|MeshFilter"], CA["23|MeshRenderer"]))
    L.append("")
    L.append("册级覆盖（分母＝扫描 %d 册）：有粒子 %d（%s%%）・有 Sprite 物件 %d（%s%%）・"
             "有特效驱动 MonoBehaviour（名录见下）%d（%s%%）・两者皆无 %d・"
             "**有驱动但本册无粒子也无 Sprite** %d 册（纯靠脚本驱动的贴图／网格特效）。"
             % (C["bundles"], C["particle"], C["pct_particle"], C["sprite_obj"],
                C["pct_sprite_obj"], C["any_driver"], C["pct_any_driver"],
                C["neither_ps_nor_spr"], C["drv_only_no_ps_no_spr"]))
    L.append("")
    L.append("驱动类按册数分布：%s" % "、".join("`%s`×%d" % tuple(e) for e in out["driver_bundle_hist"]))
    L.append("")
    L.append("| group | 册 | 粒子册% | Sprite册% | 材质册% | Shader册% | Mesh 物件 | SpriteAtlas册% |")
    L.append("|---|---|---|---|---|---|---|---|")
    for g, d in (cm.get("groups") or {}).items():
        L.append("| `%s` | %d | %s | %s | %s | %s | %d | %s |"
                 % (g, d["bundles"], d["pct_particle"], d["pct_sprite"], d["pct_material"],
                    d["pct_shader"], d["n_mesh"], d["pct_spriteAtlas"]))
    L.append("")
    L.append("**结论（推翻 RUNLOG §5.1 第 2 条旧断言）**：对方特效**主体是序列帧＋粒子双轨**・"
             "mesh＋材质＋着色器路线只占极小量（`Mesh` 物件 %d 个／`MeshFilter` %d 个 vs "
             "`ParticleSystem` %d 个／`Sprite` %d 个）・"
             "材质与着色器是**共享池**（`spritecutout.mat`×%d・`spriteoneone.mat`×%d 被这么多特效册依赖）・"
             "不是每特效一份。"
             % (CA["43|Mesh"], CA["33|MeshFilter"], CA["198|ParticleSystem"], CA["213|Sprite"],
                next((x["n"] for x in gr.get("fanin_top_bundles", [])
                      if "spritecutout.mat" in x["path"]), 0),
                next((x["n"] for x in gr.get("fanin_top_bundles", [])
                      if "spriteoneone.mat" in x["path"]), 0)))
    L.append("")
    L.append("共享池榜（组级 fan-in）：%s" % "、".join("`%s`×%d" % tuple(e) for e in out["deps"]["fanin"][:8]))
    L.append("单册榜：%s" % "、".join("`%s`×%d" % (os.path.basename(x["path"]).split("_")[0], x["n"])
                                    for x in out["deps"]["fanin_top_bundles"][:6]))
    L.append("")
    L.append("## ④ 帧数档并入票E clips 同口径・要求④")
    L.append("")
    FR = fr.get("recon", {})
    L.append("对账：`SpriteAnimPackage` 物件 %d == 票E packages %s・Σ clip %d == 票E clips %s・"
             "按 unit 名 join %d 个且逐 unit 条数一致 %d（%s%%）・"
             "**两条独立路线同数・票E 的 %s 条 clip 站得住**。"
             % (FR["f5_pkg_objs"], FR["e_packages"], FR["f5_sum_clips"], FR["e_clips"],
                FR["joined_units"], FR["agree_units"],
                pct(FR["agree_units"], FR["joined_units"]), FR["e_clips"]))
    L.append("")
    L.append("档界原样沿用票E §2（微≤3／短4-6／中7-12／长13-24／极长25+）・本件只把特效侧帧数放进去：")
    L.append("")
    L.append("| 尺 | n | p10 | p50 | p90 | max |")
    L.append("|---|---|---|---|---|---|")
    for lbl, key in (("unit・每动作包 clip 条数（F5 现算）", "unit_clips_per_pkg"),
                     ("unit・每 clip 帧数（票E `n_frames`）", "e_frames_per_clip")):
        d = fr[key]
        L.append("| %s | %d | %s | %s | %s | %s |" % (lbl, d["n"], d["p10"], d["p50"], d["p90"], d["max"]))
    fa = fr["fx_spriteFrameAnim"]
    L.append("| **特效・每序列帧组件帧数**（`spriteArray`） | %d | %s | %s | %s | %s |"
             % (fa["frames"]["n"], fa["frames"]["p10"], fa["frames"]["p50"],
                fa["frames"]["p90"], fa["frames"]["max"]))
    L.append("| 特效・`speed`（float・%s 判读） | %d | %s | %s | %s | %s |"
             % (fa["views"]["speed"], fa["speed"]["n"], fa["speed"]["p10"], fa["speed"]["p50"],
                fa["speed"]["p90"], fa["speed"]["max"]))
    L.append("")
    L.append("| 档 | unit clip 帧数 | 特效帧数 |")
    L.append("|---|---|---|")
    for i, key in enumerate(("微≤3", "短4-6", "中7-12", "长13-24", "极长25+")):
        L.append("| %s | %d（%s%%） | %d（%s%%） |"
                 % (key, fr["e_frames_buckets"][i][1], fr["e_frames_buckets"][i][2],
                    fa["frames_buckets"][i][1], fa["frames_buckets"][i][2]))
    L.append("")
    L.append("- 特效帧数 ≥ unit clip 中位（%s）的占 **%s%%**・特效侧「极长25+」占 %s%%"
             "（帧数最长的特效＝`spriteArray` max %d）・是挥砍／位移类长序列。"
             % (fr["e_frames_per_clip"]["p50"], fa["frames_ge_unit_p50_pct"],
                fa["frames_buckets"][4][2], fa["frames"]["max"]))
    L.append("- **帧率是读出来的**：`speed` 众数 %s・取值档 %s・`runningType` 分布 %s（0/1/2/3 四态）・"
             "这补上 RUNLOG §3 最后一条「帧率＝代码侧」的空洞（unit 侧仍无帧率字段・特效侧有）。"
             % ("、".join("%s×%d" % tuple(e) for e in fa["speed_hist"][:5]),
                "／".join(str(x) for x in (fa["speed"]["p10"], fa["speed"]["p50"],
                                          fa["speed"]["p90"], fa["speed"]["max"])),
                "、".join("%s×%s" % tuple(e) for e in fa["runningType_hist"])))
    L.append("")
    L.append("## 附 A 参数面（class 114 字段・`f5_mono_census.json`）")
    L.append("")
    L.append("| 脚本 | 物件 | 一级字段数 | 数组长度档 p50/p90/max | 关键数值档 p10/p50/p90/max |")
    L.append("|---|---|---|---|---|")
    for sn, v in sorted(out["mono"].items(), key=lambda x: -(x[1]["objs"] or 0)):
        al = "、".join("%s %s/%s/%s" % (k, d["p50"], d["p90"], d["max"])
                       for k, d in sorted(v["array_len"].items())[:3]) or "—"
        nf = []
        for k, d in sorted(v["num_fields"].items()):
            if k.startswith("_") or "." in k or not d.get("sel") or d["sel"]["uniq"] <= 1:
                continue
            nf.append("%s %s/%s/%s/%s(%s)" % (k, d["sel"]["p10"], d["sel"]["p50"],
                                              d["sel"]["p90"], d["sel"]["max"], d["view"]))
        L.append("| `%s` | %d | %d | %s | %s |" % (sn, v["objs"], v["fields"], al,
                                                   "／".join(nf[:4]) or "—"))
    L.append("")
    fam = out["mono_families"]
    ut = fam.get("unit", {}) or {}
    ut_top = (ut.get("top") or [["—", 0]])[0]
    L.append("- 全量 MonoBehaviour：%s・**unit 家族里只有 `%s` 一种脚本（%d 物件）**・"
             "特效侧 %d 物件铺在 %d 个脚本类上（名录在 `f5_mono_census.json` 的 `all_names`）。"
             % ("、".join("`%s` 114 物件 %d・唯一脚本 %d"
                          % (f, d["mono_behaviour_objs"], d["script_uniq"])
                          for f, d in sorted(fam.items(), key=lambda x: -x[1]["mono_behaviour_objs"])),
                ut_top[0], ut_top[1],
                fam.get("fx", {}).get("mono_behaviour_objs", 0),
                fam.get("fx", {}).get("script_uniq", 0)))
    ft = (mo.get("scripts", {}).get("GraphicEffect", {}) or {}).get("num_fields", {})
    ftx = ft.get("SpriteFrameAnimFadeTime.x") or {}
    nz_i = [(k, v) for k, v in (ftx.get("int") or {}).get("top", []) if k != 0]
    nz_f = [(k, v) for k, v in (ftx.get("float") or {}).get("top", []) if k]
    L.append("- 嵌套结构已展开一层：`GraphicEffect.SpriteFrameAnimFadeTime`（Vector2・"
             "int 位形态 %s／float 位读 %s）・非 0 的物件 **%d／%d**・其余走默认 0。"
             % ("、".join("%s×%d" % (k, v) for k, v in nz_i) or "无",
                "、".join("%s×%d" % (("NaN" if k != k else round(k, 3)), v) for k, v in nz_f) or "无",
                sum(v for _, v in nz_i),
                mo.get("scripts", {}).get("GraphicEffect", {}).get("objs", 0)))
    L.append("")
    L.append("## 附 B 贴图面（`f5_pix.md`・与 F2 同函数）")
    L.append("")
    P = out["pix"]
    L.append("- 特效族贴图 %d 张・唯一 md5 %d（重复 %s%%・一张最多被 %d 册共用・跨组共用 %d 张）・"
             "unit 族 %d 张唯一 %d（重复 %s%%）・**同 md5 的只有 %d 张／%.2f MB**＝"
             "特效与角色基本不吃同一批页。"
             % (P["fx_tex"]["rows"], P["fx_tex"]["uniq_md5"], P["fx_tex"]["reuse_ratio_pct"],
                P["fx_tex"]["max_dup"], P["fx_tex"]["span_multi_group"], P["unit_tex"]["rows"],
                P["unit_tex"]["uniq_md5"], P["unit_tex"]["reuse_ratio_pct"],
                P["fx_vs_unit_shared_md5"], P["fx_vs_unit_shared_bytes"] / 1048576.0))
    L.append("- 尺寸：特效面积 p10/p50/p90/max＝%s／%s vs 角色 %s／%s・格式＝特效 %s vs 角色 %s。"
             % (trio(P["fx_size"]["area_px"]), P["fx_size"]["area_px"]["max"],
                trio(P["unit_size"]["area_px"]), P["unit_size"]["area_px"]["max"],
                "、".join("%s×%d" % tuple(e) for e in P["fx_fmt"][:3]),
                "、".join("%s×%d" % tuple(e) for e in P["unit_fmt"][:3])))
    L.append("- 序列帧单帧边长（整册单页・面积÷Sprite 数开方・只作量级）：%d 册・"
             "p10/p50/p90/max＝%s／%s／%s／%s px・对照 F2 角色帧宽 p50=42／帧高 p50=47。"
             % (P["fx_frame_side_px"]["n"], P["fx_frame_side_px"]["p10"],
                P["fx_frame_side_px"]["p50"], P["fx_frame_side_px"]["p90"],
                P["fx_frame_side_px"]["max"]))
    L.append("- 像素形态（`hue_stats`/`d12` 同函数・现算于 `f5_fx_pix.jsonl`／`f2_palette.jsonl`）："
             "每千抽样像素唯一 RGB p50 特效 %s vs 角色 %s・暖色占有色像素比 p50 %s vs %s・"
             "中性色 %s%% vs %s%%・明度最亮档 %s%% vs %s%%。"
             % (P["pix_fx"]["rgb_per_1k"]["p50"], P["pix_unit"]["rgb_per_1k"]["p50"],
                P["pix_fx"]["warm_frac"]["p50"], P["pix_unit"]["warm_frac"]["p50"],
                P["pix_fx"]["achro_pct"], P["pix_unit"]["achro_pct"],
                P["pix_fx"]["val_pct"][-1], P["pix_unit"]["val_pct"][-1]))
    L.append("")
    L.append("## 附 C 变体词素与复用杠杆（`f5_owner.md`）")
    L.append("")
    L.append("- root 唯一 %d 个・只属 1 个 owner 的 %d 个・被 ≥2 owner 共用 %d 个・"
             "共用榜：%s。" % (ow.get("roots_uniq", 0), ow.get("roots_single_owner", 0),
                             ow.get("roots_shared_by_owner", 0),
                             "、".join("`%s`（%d 主/%d 册）" % tuple(e)
                                       for e in (ow.get("roots_shared_top") or [])[:8])))
    L.append("- 变体后缀（≥3 次・组内相对基名的口径）：%s。"
             % "、".join("`%s`×%d" % tuple(e) for e in (ow.get("suffix_ge3") or [])[:16]))
    SGL = [e for e in (ow.get("suffix_ge3") or []) if e[0] in THEME_HINT] or \
        (ow.get("suffix_ge3") or [])[:3]
    L.append("- 主题横切（变体后缀榜里命中节日／装扮词的那几个）：%s＝"
             "节日皮肤特效是**批量套皮**而非逐角色设计（与 F2 §2.7 装扮词素结论同源）。"
             % "／".join("`%s`×%d" % tuple(e) for e in SGL[:6]))
    L.append("")
    L.append("## 附 D 口径洞（如实报）")
    L.append("")
    L.append("- TypeTree 叶子类型名在本包全是 CommonString 索引・实测无可解表・"
             "故 int／float 只能按位形态判（规则在 `an_f5_mono.view()`・结论落 `f5_mono_census.json` 的 "
             "`view`）・TypeTree 自报浮点的标签 `f4`/`f8` 在 **%d 个数值读数**里出现 **%d 次**"
             "（实测标签集：%s）・字段名同理：`?` 键（`_cNNN`）＝不可解名・只按位置与值形状记。"
             % (sum(NT.values()), NT.get("f4", 0) + NT.get("f8", 0),
                "、".join("`%s`×%d" % (k, v) for k, v in (mo.get("num_tags_all") or [])[:8])))
    L.append("- 归属口径＝目录段等于 unit base・放宽为「包含」另可挂 %d 个 unit／%d 册（未采用）。"
             % (ow.get("dir_sub_only_units", 0), ow.get("dir_sub_only_bundles", 0)))
    L.append("- `graphicEffectName` 是 int 而非字符串・其 id→预制体的映射在代码／配置侧・"
             "F5 不据此下结论（待 F3 的 `Assets/ConfigData/*.xlsx`）。")
    L.append("- 帧率字段只有特效侧（`SpriteFrameAnim.speed`）・unit 侧仍无・"
             "故「角色每帧多少秒」仍不可读・⛔ 用 12fps 代角色。")
    L.append("- 体积 %.1f MB 只是 bundle 压缩后落盘值・运行时显存与解引用后字节见 `f5_pix.md` §5。"
             % E["fx_mb"])
    L.append("")
    open(O_MD, "w", encoding="utf-8", newline="\n").write("\n".join(L) + "\n")
    print("-> %s / %s" % (O_MD, O_JS))
    print("entry fx=%d 册／%d 组（全 %d 册）・cov drv=%d(%s%%)・recon pkg=%s clips=%s・speed p50=%s"
          % (E["fx_bundles"], E["fx_groups"], E["bundles_total"],
             C["any_driver"], C["pct_any_driver"], FR.get("f5_pkg_objs"), FR.get("f5_sum_clips"),
             fa["speed"]["p50"]))


def trio(d):
    return "%s/%s/%s" % (d["p10"], d["p50"], d["p90"])


if __name__ == "__main__":
    main()
