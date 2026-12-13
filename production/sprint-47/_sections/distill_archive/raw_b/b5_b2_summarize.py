# -*- coding: utf-8 -*-
"""S47・票B B2 汇总：读 b5_board_manifest.jsonl → 快统（T6 同口径）＋板台账 md＋目视抽样清单。
纯标准库，只读 jsonl，产物落 Temp。"""
import collections
import hashlib
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
MF = os.path.join(HERE, "b5_board_manifest.jsonl")
OUT_MD = os.path.join(HERE, "b5_board_manifest.md")
OUT_JS = os.path.join(HERE, "b5_board_stats.json")


def fp(path):
    b = open(path, "rb").read()
    t = b.decode("utf-8", "replace")
    return ("%dB・md5-8=%s・sha256-8=%s・LF=%d・TAB=%d・CR=%d"
            % (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
               t.count("\n"), t.count("\t"), t.count("\r")))


def main():
    rows, fails = [], []
    for ln in open(MF, encoding="utf-8"):
        ln = ln.strip()
        if not ln:
            continue
        r = json.loads(ln)
        (fails if "fail" in r else rows).append(r)
    n = len(rows)
    st = {"boards": n, "fails": len(fails)}
    st["fmt"] = dict(collections.Counter(r["fmt"] for r in rows))
    st["blk"] = dict(collections.Counter(r.get("blk") for r in rows))
    st["scale"] = dict(collections.Counter(r.get("scale") for r in rows))
    st["dims"] = dict(collections.Counter("%dx%d" % (r["w"], r["h"]) for r in rows).most_common(15))
    st["px_total"] = sum(r["stats"]["n_px"] for r in rows if r.get("stats"))
    st["blocks_total"] = sum(r.get("dec_blocks") or 0 for r in rows)
    st["void_blocks"] = sum(r.get("dec_void") or 0 for r in rows)
    st["error_blocks"] = sum(r.get("dec_error") or 0 for r in rows)
    hf = [r["stats"]["hf_ratio"] for r in rows if r.get("stats")]
    uq = [r["stats"]["uniq_rgb6b"] for r in rows if r.get("stats")]
    ap = [r["stats"]["alpha_part"] / max(1, r["stats"]["n_px"]) for r in rows if r.get("stats")]
    az = [r["stats"]["alpha_zero"] / max(1, r["stats"]["n_px"]) for r in rows if r.get("stats")]
    sd = [r["stats"]["lum_std"] for r in rows if r.get("stats")]

    def q(xs, k):
        xs = sorted(xs)
        return round(xs[min(len(xs) - 1, int(len(xs) * k))], 4) if xs else None
    st["hf_ratio"] = {"p10": q(hf, .1), "p50": q(hf, .5), "p90": q(hf, .9), "max": q(hf, 1.0)}
    st["uniq_rgb6b"] = {"p10": q(uq, .1), "p50": q(uq, .5), "p90": q(uq, .9), "max": q(uq, 1.0)}
    st["alpha_part_share"] = {"p50": q(ap, .5), "p90": q(ap, .9), "max": q(ap, 1.0)}
    st["alpha_zero_share"] = {"p50": q(az, .5), "min": (round(min(az), 4) if az else None)}
    st["lum_std"] = {"p50": q(sd, .5), "p90": q(sd, .9)}
    st["suspect_noise"] = [r["key"] for r in rows if r.get("stats")
                           and r["stats"]["hf_ratio"] > 0.30]
    st["no_alpha_at_all"] = [r["key"] for r in rows if r.get("stats")
                             and r["stats"]["alpha_zero"] == 0
                             and r["stats"]["alpha_part"] == 0]
    st["palette_cap_hit"] = sum(1 for x in uq if x >= 4096)

    # 目视抽样清单：分层取件
    pick = []
    def add(tag, cand, k=1):
        for r in sorted(cand, key=lambda x: -x["stats"]["n_px"])[:k]:
            pick.append((tag, r))
    add("最大件", rows)
    add("最小件", [r for r in rows if r.get("stats")], 0)
    add("最小件", [r for r in rows if r.get("stats") and r["stats"]["n_px"] < 20000])
    add("ASTC6x6", [r for r in rows if r.get("blk") == 6])
    add("ASTC8x8", [r for r in rows if r.get("blk") == 8])
    add("RGBA32", [r for r in rows if r["fmt"] == 4])
    add("spriteatlas", [r for r in rows if "spriteatlas" in r["core"]])
    add("atlas命名ASTC", [r for r in rows if "ASTC" in str(r.get("name")).upper()])
    add("无透明", [r for r in rows if r["key"] in st["no_alpha_at_all"]])
    add("疑似噪点", [r for r in rows if r["key"] in st["suspect_noise"]])
    for kw in ("icon", "ui", "bg", "effect", "boss", "hero", "pet", "vehicle", "weapon"):
        add("关键词·" + kw, [r for r in rows if kw in r["core"].lower()
                             or kw in str(r.get("name")).lower()])
    st["pick"] = ["%s|%s" % (t, r["key"]) for t, r in pick]

    L = ["# 内联贴图目视板台账（S47・票B B2）", ""]
    L.append("- 板目录：`blade5/boards/`（RGBA8 纯标准库 PNG，棋盘底合成透明）")
    L.append("- 解码器：`b5_astcdec.py`（自证 `b5_astc_selftest.json`：23 例／599,040 px／over_tol=0／all_pass=True）")
    L.append("- 件数：板 %d，失败 %d；块合计 %d（void %d／error %d）；texel 合计 %s"
             % (n, len(fails), st["blocks_total"], st["void_blocks"], st["error_blocks"],
                "{:,}".format(st["px_total"])))
    L.append("- 序列化 m_TextureFormat 分布：%s（48→ASTC 4×4、50→ASTC 6×6、51→ASTC 8×8、4→RGBA32 原样）"
             % st["fmt"])
    L.append("- 放大倍率分布：%s（板最长边上限 2048px）" % st["scale"])
    L.append("- 高频比 hf_ratio（相邻像素亮度跳变>24 的占比；噪点件会飙高）：p10=%s p50=%s p90=%s max=%s"
             % (st["hf_ratio"]["p10"], st["hf_ratio"]["p50"], st["hf_ratio"]["p90"],
                st["hf_ratio"]["max"]))
    L.append("- 调色板容量 uniq_rgb6b（6bit 量化去重，4096 为计数上限）：p10=%s p50=%s p90=%s；触顶件=%d"
             % (st["uniq_rgb6b"]["p10"], st["uniq_rgb6b"]["p50"], st["uniq_rgb6b"]["p90"],
                st["palette_cap_hit"]))
    L.append("- 半透明像素占比 alpha_part/n：p50=%s p90=%s max=%s；全不透明件=%d"
             % (st["alpha_part_share"]["p50"], st["alpha_part_share"]["p90"],
                st["alpha_part_share"]["max"], len(st["no_alpha_at_all"])))
    L.append("- 疑似噪点件（hf_ratio>0.30）：%d" % len(st["suspect_noise"]))
    L.append("")
    L.append("## 目视抽样清单（分层）")
    L.append("")
    L.append("| 层 | 件 | 尺寸 | fmt | 倍率 | hf | uniq | alpha0/part/full | 板 |")
    L.append("|---|---|---|---|---|---|---|---|---|")
    seen = set()
    for tag, r in pick:
        if r["key"] in seen:
            continue
        seen.add(r["key"])
        s = r["stats"]
        L.append("| %s | `%s` | %dx%d | %s | x%s | %s | %s | %d/%d/%d | `%s` |"
                 % (tag, r["name"], r["w"], r["h"], r["fmt"], r.get("scale"),
                    s["hf_ratio"], s["uniq_rgb6b"], s["alpha_zero"], s["alpha_part"],
                    s["alpha_full"], r["board"]))
    L.append("")
    L.append("## 逐件（板名・尺寸・fmt・倍率・六字段指纹）")
    L.append("")
    for r in sorted(rows, key=lambda x: x["key"]):
        L.append("- `%s` %dx%d fmt=%s x%s %s" % (r["board"], r["w"], r["h"], r["fmt"],
                                                 r.get("scale"), r["fp"]))
    if fails:
        L.append("")
        L.append("## 失败件")
        L.append("")
        for r in fails:
            L.append("- `%s` %s -> %s" % (r["core"], r.get("name"), r["fail"]))
    with open(OUT_MD, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L) + "\n")
    with open(OUT_JS, "w", encoding="utf-8", newline="\n") as f:
        json.dump(st, f, ensure_ascii=False, indent=1)
    print("boards=%d fails=%d noise_suspects=%d no_alpha=%d"
          % (n, len(fails), len(st["suspect_noise"]), len(st["no_alpha_at_all"])))
    print("md -> %s" % OUT_MD)
    print(fp(OUT_MD))
    print(fp(OUT_JS))


if __name__ == "__main__":
    main()
