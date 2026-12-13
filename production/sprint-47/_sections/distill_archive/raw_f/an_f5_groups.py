# -*- coding: utf-8 -*-
"""S47・票F・F5 步 1：Addressables 组×册数×字节 的入口台账（作者硬要求①・口径＝bundle 家族名×册数）。
取数只走 zip 目录项＋catalog 地址・⛔ 解压・⛔ 读包体・⛔ 写 _distill_raw・纯标准库。
口径定义（写死在此・供主理人 grep）：
  组名 ＝ 包内路径 `assets/aa/Android/<组>_assets_<源路径>/<名>_<32hex>.bundle` 里 `_assets_` 之前那段；
  无 `_assets_` 者记 `(flat)`・组内册数＝该前缀下的 bundle 文件数（同组多张＝多册）・
  字节＝zip 里的**压缩态** file_size（本包 bundle 全部 stored・故＝真实体积）・另给解压前 entry 计数。
产物：`f5_groups.jsonl`（每组一行）・`f5_addr.jsonl`（特效族逐件地址・供步 2 扫）。"""
import collections
import json
import os
import re
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
import an_source as an  # noqa: E402

PRE = "assets/aa/Android/"
FX_GROUPS = ["graphiceffectgroup", "charactereffectgroup", "skillreleasegroup",
             "buffprefabgroup", "graphiceffecttextureseparatelygroup",
             "battletexteffectgroup", "commoneffectspritesgroup", "meleffectprefabgroup",
             "curseprefabgroup"]
OUT_G = os.path.join(HERE, "f5_groups.jsonl")
OUT_A = os.path.join(HERE, "f5_addr.jsonl")


def group_of(path):
    r = path[len(PRE):]
    return r.split("_assets_")[0] if "_assets_" in r else "(flat)"


def main():
    an.check()
    pe = an.apply()
    zf = zipfile.ZipFile(pe.APK, "r")
    it = [i for i in zf.infolist() if i.filename.startswith(PRE)
          and i.filename.lower().endswith(".bundle")]
    fam = collections.defaultdict(lambda: [0, 0, collections.Counter(), 0])
    unit_by_group = collections.Counter()
    fx = []
    for i in it:
        g = group_of(i.filename)
        rec = fam[g]
        rec[0] += 1
        rec[1] += i.file_size
        rec[2][os.path.splitext(i.filename)[1].lower() or "(noext)"] += 1
        m = re.search(r"_assets_(?P<path>.+?)_[0-9a-f]{32}\.bundle$", i.filename)
        rec[3] += 1 if m else 0
        if os.path.basename(i.filename).startswith("unit_"):
            unit_by_group[g] += 1
        if g in FX_GROUPS:
            stem = m.group("path") if m else os.path.basename(i.filename)
            fx.append({"group": g, "path": i.filename, "addr": stem,
                       "ext": os.path.splitext(stem)[1].lower(), "bytes": i.file_size,
                       "csize": i.compress_size, "ctype": i.compress_type})
    zf.close()
    rows = sorted(((g, v[0], v[1], v[2], v[3]) for g, v in fam.items()), key=lambda x: -x[1])
    with open(OUT_G, "w", encoding="utf-8", newline="\n") as f:
        for g, n, b, exts, matched in rows:
            f.write(json.dumps({"group": g, "bundles": n, "bytes": b, "mb": round(b / 1048576.0, 1),
                                "ext": exts.most_common(6), "path_parsed": matched,
                                "unit_files": unit_by_group.get(g, 0),
                                "fx": g in FX_GROUPS}, ensure_ascii=False) + "\n")
    with open(OUT_A, "w", encoding="utf-8", newline="\n") as f:
        for r in sorted(fx, key=lambda x: (x["group"], x["addr"])):
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
    print("bundle=%d groups=%d fx_files=%d fx_bytes=%.1fMB -> %s / %s"
          % (len(it), len(rows), len(fx),
             sum(r["bytes"] for r in fx) / 1048576.0, OUT_G, OUT_A))
    print("unit_* 文件按组分布：%s" % "、".join("%s×%d" % (g, n)
          for g, n in unit_by_group.most_common()))
    for g, n, b, exts, matched in rows[:26]:
        print("%-38s %5d 册 %7.1fMB 路径可解 %5d  ext=%s"
              % (g, n, b / 1048576.0, matched,
                 ",".join("%s×%d" % e for e in exts.most_common(3))))


if __name__ == "__main__":
    main()
