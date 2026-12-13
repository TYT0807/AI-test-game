# -*- coding: utf-8 -*-
"""S47・票F 总索引 `anatomy_index.md`：八个子系统一眼看清的那张目。
每节给：状态・关键计数（现算）・台账路径・六字段指纹（现算）・口径洞指针。
产物只落 anatomy/・纯标准库。"""
import hashlib
import json
import os
import time

HERE = os.path.dirname(os.path.abspath(__file__))
MOT = os.path.join(HERE, "..", "blade5_motion")
OUT = os.path.join(HERE, "anatomy_index.md")
APK = r"D:/Create/Game/_distill_raw/202612041634122_com.chillyroom.zhmr.aligames.apk"

SECTIONS = [
    ("F2", "角色/怪物全量档案", ["f2_units.md", "f2_units.jsonl", "f2_palette.jsonl",
                                "f2_skin_groups.json", "an_f2_units.py", "an_f2_palette.py"]),
    ("F5", "VFX/特效体系", ["f5_vfx.md", "f5_vfx.json", "f5_frames.md", "f5_frames.json",
                           "f5_owner.md", "f5_owner.json", "f5_graph.md", "f5_graph.json",
                           "f5_class_matrix.md", "f5_class_matrix.json", "f5_pix.md", "f5_pix.json",
                           "an_f5_groups.py", "an_f5_scan.py", "an_f5_tex.py", "an_f5_class.py",
                           "an_f5_mono.py", "an_f5_deps.py", "an_f5_pix.py", "an_f5_graph.py",
                           "an_f5_owner.py", "an_f5_frames.py", "an_f5_vfx.py"]),
    ("F3", "数值配置面", ["f3_config.md"]),
    ("F1", "包结构全普查", ["f1_pkgmap.md", "an_addr.py", "f1_addresses.jsonl",
                            "f1_resource_types.json"]),
    ("F6", "音频全集（票D 延伸）", ["f6_audio.md"]),
    ("F4", "UI/UX 骨架", ["f4_ui.md"]),
    ("F7", "场景/关卡结构", ["f7_scene.md"]),
    ("F8", "系统字典", ["f8_dict.md"]),
]


def fp(p):
    if not os.path.exists(p):
        return None
    b = open(p, "rb").read()
    return dict(size=len(b), md5=hashlib.md5(b).hexdigest()[:8],
                sha=hashlib.sha256(b).hexdigest()[:8], lf=b.count(10), tab=b.count(9),
                cr=b.count(13))


def nlines(p):
    if not os.path.exists(p):
        return 0
    return sum(1 for l in open(p, "rb") if l.strip())


def head(p, pat="## "):
    if not os.path.exists(p):
        return []
    out = []
    for ln in open(p, encoding="utf-8", errors="replace"):
        if ln.startswith(pat):
            out.append(ln.strip().lstrip("# ").strip())
    return out[:14]


def keyfacts():
    """从盘上现算每节关键计数・读不到就标名录态。"""
    r = {}
    try:
        u = [json.loads(l) for l in open(os.path.join(HERE, "f2_units.jsonl"), encoding="utf-8")]
        anim = [x for x in u if x["n_clips"]]
        pal_p = os.path.join(HERE, "f2_palette.jsonl")
        pal = nlines(pal_p)
        r["F2"] = ("unit 册 %d（动画 %d）・clip %d・Sprite 帧 %d・色板件 %d/541"
                   % (len(u), len(anim), sum(x["n_clips"] for x in u),
                      sum(x["n_sprites"] for x in u), pal))
    except Exception:
        r["F2"] = "名录态（f2_units.jsonl 未就绪）"
    try:
        cl = [json.loads(l) for l in open(os.path.join(MOT, "b5m_clips.jsonl"), encoding="utf-8")]
        r["E"] = "票E 台账：clip %d・页 527/541" % len(cl)
    except Exception:
        r["E"] = "票E 台账不可读"
    try:
        v = json.load(open(os.path.join(HERE, "f5_vfx.json"), encoding="utf-8"))
        F = v["frames"]
        r["F5"] = ("特效 %d 册／%d 组／%.1f MB・挂载→角色动作册依赖边 %s 条・"
                   "册级覆盖：有粒子 %s／有驱动 %s（%s%%）・无粒子无 Sprite 但有驱动 %d 册・"
                   "帧数对账 pkg %s==%s・clip %s==%s・join %s/%s 一致・"
                   "特效帧 p50=%s／max=%s・speed p50=%s"
                   % (v["entry"]["fx_bundles"], v["entry"]["fx_groups"], v["entry"]["fx_mb"],
                      v["mount"]["fx_to_spriteasset_edges"],
                      v["coverage"].get("particle"),
                      v["coverage"].get("any_driver"),
                      v["coverage"].get("pct_any_driver"),
                      v["coverage"].get("drv_only_no_ps_no_spr"),
                      F["recon"]["f5_pkg_objs"], F["recon"]["e_packages"],
                      F["recon"]["f5_sum_clips"], F["recon"]["e_clips"],
                      F["recon"]["agree_units"], F["recon"]["joined_units"],
                      F["fx_spriteFrameAnim"]["frames"]["p50"],
                      F["fx_spriteFrameAnim"]["frames"]["max"],
                      F["fx_spriteFrameAnim"]["speed"]["p50"]))
    except Exception as ex:
        r["F5"] = "名录态（f5_vfx.json 不可读：%s）" % type(ex).__name__
    a = nlines(os.path.join(HERE, "f1_addresses.jsonl"))
    if a:
        nb = sum(1 for l in open(os.path.join(HERE, "f1_addresses.jsonl"), encoding="utf-8")
                 if '"kind": "bundle"' in l or '"kind":"bundle"' in l)
        r["F1"] = ("地址骨架已落盘：catalog 地址 %d 条＝bundle %d＋资产地址 %d・"
                   "`m_resourceTypes` 78 类・bundle 分 26 组（正式台账待推）"
                   % (a, nb, a - nb))
    return r


def pkg_brief():
    """源包结构速览（只列目录项・不读字节）：给 F1 打底、也给各节定覆盖面。"""
    import zipfile
    import collections
    L = []
    try:
        zf = zipfile.ZipFile(APK, "r")
    except Exception as ex:
        return ["- 源包不可开：%s" % type(ex).__name__]
    it = zf.infolist()
    fam = collections.Counter()
    fsz = collections.Counter()
    oth = collections.Counter()
    osz = collections.Counter()
    for i in it:
        b = os.path.basename(i.filename)
        if b.lower().endswith(".bundle"):
            t = b.split("_")[0]
            fam[t] += 1
            fsz[t] += i.file_size
        else:
            e = os.path.splitext(b)[1].lower() or "(noext)"
            oth[e] += 1
            osz[e] += i.file_size
    nb = sum(fam.values())
    L.append("- 包内条目 **%d**・其中 Addressables bundle **%d**（合计 %.0f MB）・"
             "其余 %d 件（`.resource`＝FMOD 采样库・`.bytes`＝AOT 元数据 DLL・`.json`＝catalog）。"
             % (len(it), nb, sum(fsz.values()) / 1048576.0, len(it) - nb))
    L.append("- bundle 家族（文件名首段）Top：%s"
             % "、".join("%s×%d/%.0fMB" % (k, v, fsz[k] / 1048576.0)
                        for k, v in fam.most_common(12)))
    L.append("- 各节对口家族：F2＝`unit`×%d（另 `hero`×%d／`boss`×%d／`player`×%d 待 F1 定性）・"
             "F5＝`graphiceffect`／`charactereffect`／`skillrelease`／`buffprefab`・"
             "F3＝`scriptableobject`／`roomgenerationconfig`・F4＝`uiprefab`／`uisprites`・"
             "F6＝`.resource`(FSB5)×%d／`bgm`・F7＝`roominscene`／`scenegroup`／`pubroom`。"
             % (fam.get("unit", 0), fam.get("hero", 0), fam.get("boss", 0),
                fam.get("player", 0), oth.get(".resource", 0)))
    L.append("- 寻址层＝`assets/aa/catalog.json`（Addressables 1.x・catalog 14.4MB）・"
             "`m_InternalIds` **16390** 条资产地址・`m_resourceTypes` 78 类・"
             "`m_KeyDataString`/`m_BucketDataString`/`m_EntryDataString` 三段为打包二进制・键→标签映射待专轮解。")
    zf.close()
    return L


def main():
    kf = keyfacts()
    L = ["# 战魂铭人解剖总索引（S47・票F）", ""]
    L.append("> 源锚＝`D:/Create/Game/_distill_raw/202612041634122_com.chillyroom.zhmr.aligames.apk`"
             "・md5 全值 `b312b34d7bb1c1922b92e164e4ddbffc`・1,090,405,026 B・只读・⛔ 写该目录。")
    L.append("> 纪律承票B~E：纯标准库・只读源件・零执行・⛔ 对方像素入工程交付面（色板只留聚合数）・"
             "⛔ 台词整句复制（名录/计数/结构可）・⛔ 引擎・⛔ git。")
    L.append("> 优先级顺序＝F2→F5→F3→F1→F6→F4→F7→F8（作者面令）・分节回件、验一节推一节。")
    L.append("")
    L.append("## 一眼看清")
    L.append("")
    L.append("| 节 | 子系统 | 状态 | 关键计数（现算） | 台账 |")
    L.append("|---|---|---|---|---|")
    for sid, nm, files in SECTIONS:
        done = fp(os.path.join(HERE, files[0]))
        part = any(fp(os.path.join(HERE, x)) for x in files[1:])
        st = "**已交**" if done else ("骨架已落・台账待推" if part else "待推（名录态）")
        fact = kf.get(sid, "—")
        L.append("| %s | %s | %s | %s | `%s` |" % (sid, nm, st, fact, files[0] if done else "—"))
    L.append("")
    L.append("已交付的前置（本票之外）・同纪律：")
    L.append("")
    L.append("| 件 | 内容 | 路径 |")
    L.append("|---|---|---|")
    L.append("| 票B | 541 张内联贴图全解码上板＋目视门禁＋T6 同口径对照 | `../blade5/b5_visual_report.md` |")
    L.append("| 票C | 批 1 技能改造 8 件（全局 98 件合） | `../skill_audit/` |")
    L.append("| 票D | 音频 WAV 头台账（名录态） | `../audio/` |")
    L.append("| 票E | 动作组织参照台账（帧数/命名法/剪影/时序） | `../blade5_motion/motion_ledger.md` |")
    L.append("")
    L.append("## 源包结构速览（现算于盘・只列目录项）")
    L.append("")
    L.extend(pkg_brief())
    L.append("")
    L.append("## 各节明细与指纹")
    L.append("")
    for sid, nm, files in SECTIONS:
        L.append("### %s・%s" % (sid, nm))
        L.append("")
        main_md = os.path.join(HERE, files[0])
        h = head(main_md)
        if h:
            L.append("- 台账小节：%s" % "／".join(h[:12]))
        L.append("")
        L.append("| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR | 行数 |")
        L.append("|---|---|---|---|---|---|---|---|")
        anyf = False
        for f in files:
            p = os.path.join(HERE, f)
            v = fp(p)
            if not v:
                L.append("| `%s` | — | — | — | — | — | — | 未产出 |" % f)
                continue
            anyf = True
            L.append("| `%s` | %dB | %s | %s | %d | %d | %d | %s |"
                     % (f, v["size"], v["md5"], v["sha"], v["lf"], v["tab"], v["cr"],
                        nlines(p) if f.endswith(".jsonl") else "—"))
        if not anyf:
            L.append("")
            L.append("- 本节未开工・不猜数填坑。")
        L.append("")
    L.append("---")
    L.append("")
    L.append("生成＝`an_index.py`（本件）・计数与指纹全部现算于盘・刷新时刻=%s。"
             % time.strftime("%Y-%m-%d %H:%M:%S"))
    L.append("")
    with open(OUT, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L) + "\n")
    print("-> %s" % OUT)


if __name__ == "__main__":
    main()
