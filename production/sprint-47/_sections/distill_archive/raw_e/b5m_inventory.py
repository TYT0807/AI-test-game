# -*- coding: utf-8 -*-
"""S47・票E ①②④ 前置：unit bundle 对象类别清点（只读 APK・只解 BlocksAndInfo＋序列化头）。
产物：b5m_class_index.jsonl（逐 bundle）＋b5m_class_summary.json。
纯标准库・零第三方・零执行包内字节。"""
import collections
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402

OUT_J = os.path.join(HERE, "b5m_class_index.jsonl")
OUT_S = os.path.join(HERE, "b5m_class_summary.json")
CLASS = {28: "Texture2D", 213: "Sprite", 687090445: "SpriteAtlas", 74: "AnimationClip",
         91: "AnimatorController", 95: "Animator", 90: "Avatar", 114: "MonoBehaviour",
         1: "GameObject", 4: "Transform", 21: "Material", 43: "Mesh", 48: "Shader",
         101: "UnityGuiTexture", 64: "AudioClip", 82: "AudioMixer", 205: "VideoClip",
         222: "BindingMap", 223: "Variant", 245: "PrefabInstance", 1001: "PreloadData"}


def field_names(node, depth=0, out=None):
    out = out if out is not None else []
    if depth > 2 or not isinstance(node, dict):
        return out
    for ch in node.get("children", []) or []:
        nm = pe.name_of(ch)
        if not nm.startswith("<c"):
            out.append(nm)
        field_names(ch, depth + 1, out)
    return out


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    fh = open(OUT_J, "w", encoding="utf-8", newline="\n")
    per_class = collections.Counter()
    cores_with = collections.defaultdict(list)
    ref_names = collections.Counter()
    n = 0
    t0 = time.time()
    for core, entry in sorted(bundles.items()):
        try:
            data = zf.read(entry)
            hdr = pe.parse_bundle(data)
            if hdr["enc"]:
                continue
            bi = pe.decompress_any(data[hdr["bi_off"]:hdr["bi_off"] + hdr["cbs"]],
                                   hdr["ubs"], hdr["comp"])
            blocks, files = pe.parse_blocks_info(bi)
            table, total = pe.build_block_table(data, hdr, blocks)
            cabs = [f for f in files if f[3].startswith("CAB-") and not f[3].endswith(".resS")]
            if not cabs:
                continue
            off, size, _fl, _nm = cabs[0]
            cab = pe.read_stream_range(data, table, off, off + size)
            sf = pe.parse_serialized_file(cab, size)
        except Exception as ex:
            fh.write(json.dumps({"core": core, "err": "%s: %s" % (type(ex).__name__, str(ex)[:120])},
                                ensure_ascii=False) + "\n")
            continue
        cnt = collections.Counter()
        for o in sf["objects"]:
            cid = sf["types"][o["type_id"]]["class_id"]
            cnt[cid] += 1
            per_class[cid] += 1
            cores_with[cid].append(core)
        for rt in sf.get("ref_types", []) or []:
            ref_names[rt.get("m_ClassName") or "?"] += 1
        types = [{"cid": t["class_id"], "n": cnt.get(t["class_id"], 0),
                  "fields": field_names(t.get("node"))[:40]} for t in sf["types"]]
        fh.write(json.dumps({"core": core, "sf_ver": sf["version"], "endian": sf["endian"],
                             "n_obj": len(sf["objects"]), "types": types},
                            ensure_ascii=False) + "\n")
        n += 1
        if n % 100 == 0:
            print("[%d] %.0fs" % (n, time.time() - t0), flush=True)
    fh.close()
    zf.close()
    top = [(CLASS.get(c, "?%d" % c), c, k) for c, k in per_class.most_common(40)]
    summary = {"bundles_parsed": n, "per_class": {CLASS.get(c, str(c)): k for c, k in per_class.items()},
               "top": top, "ref_class_names": ref_names.most_common(30),
               "cores_with_animationclip": sorted(set(cores_with.get(74, [])))[:400],
               "cores_with_spriteatlas": sorted(set(cores_with.get(687090445, []))),
               "cores_with_sprite": len(set(cores_with.get(213, []))),
               "cores_with_mono": len(set(cores_with.get(114, [])))}
    with open(OUT_S, "w", encoding="utf-8", newline="\n") as f:
        json.dump(summary, f, ensure_ascii=False, indent=1)
    print("bundles=%d" % n)
    for name, cid, k in top:
        print("  %-18s %-10d %d" % (name, cid, k))
    print("animclip cores=%d  spriteatlas cores=%s  sprite cores=%d"
          % (len(set(cores_with.get(74, []))), summary["cores_with_spriteatlas"],
             summary["cores_with_sprite"]))
    print("-> %s / %s" % (OUT_J, OUT_S))


if __name__ == "__main__":
    main()
