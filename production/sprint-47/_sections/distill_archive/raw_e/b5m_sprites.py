# -*- coding: utf-8 -*-
"""S47・票E 主提取：533 个 unit bundle 里逐对象走 Sprite(213)/SpriteAtlas(687078895)/
Texture2D(28)/MonoScript(115)/PreloadData(142)，落三张 jsonl：
  b5m_sprites.jsonl   每帧一条（名・rect・pivot・所属贴图 path_id・图集・网格线索）
  b5m_atlases.jsonl   每图集对象一条（tag・打包帧数・帧名）
  b5m_bundles.jsonl   每 bundle 一条（对象计数・MonoScript 类名・对账失败数）
纪律：只读 APK・零执行・产物只落 blade5_motion/。"""
import json
import os
import sys
import time
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for _p in (HERE, os.path.join(HERE, "..", "phase3")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
import phase3_extract as pe  # noqa: E402
import b5m_typetree as mt  # noqa: E402

F_SPR = os.path.join(HERE, "b5m_sprites.jsonl")
F_ATL = os.path.join(HERE, "b5m_atlases.jsonl")
F_BUN = os.path.join(HERE, "b5m_bundles.jsonl")


def gn(d, name, idx=None):
    """按 'i:name' 键取值：优先名字匹配（内联名可信），退回位置索引。"""
    if not isinstance(d, dict):
        return None
    for k, v in d.items():
        if k.split(":", 1)[1] == name:
            return v
    if idx is not None:
        for k, v in d.items():
            if k.split(":", 1)[0] == str(idx):
                return v
    return None


def gi(d, idx):
    """纯位置寻址（字段名是 CommonString 索引时用）。"""
    if not isinstance(d, dict):
        return None
    for k, v in d.items():
        if k.split(":", 1)[0] == str(idx):
            return v
    return None


def num(v):
    if isinstance(v, tuple) and v[0] in ("v4", "v8", "v2", "v1", "f4", "f8", "string"):
        return v[1]
    return None


def fnum(v):
    """float 语义取值：f4 已是 float；v4 的第 3 元是同一 4 字节的 float 重解。"""
    if isinstance(v, tuple):
        if v[0] == "f4":
            return v[1]
        if v[0] == "v4":
            return v[2]
        if v[0] in ("f8", "v8"):
            return v[2]
    return None


def vec(d, idx):
    v = gi(d, idx)
    if not isinstance(v, dict):
        return None
    return [fnum(gi(v, 0)), fnum(gi(v, 1))]


def rect(d):
    v = gn(d, "m_Rect", 1)
    if not isinstance(v, dict):
        return None
    return [fnum(gi(v, 0)), fnum(gi(v, 1)), fnum(gi(v, 2)), fnum(gi(v, 3))]


def pptr(v):
    return num(gn(v, "m_PathID", 1)) if isinstance(v, dict) else None


def items(v):
    return v[2] if isinstance(v, tuple) and v[0] == "array" else []


def count(v):
    return v[1] if isinstance(v, tuple) and v[0] in ("array", "array-scalar") else 0


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    fs = open(F_SPR, "w", encoding="utf-8", newline="\n")
    fa = open(F_ATL, "w", encoding="utf-8", newline="\n")
    fb = open(F_BUN, "w", encoding="utf-8", newline="\n")
    t0 = time.time()
    n_ok = n_err = n_spr = n_walkerr = 0
    for core, entry in sorted(bundles.items()):
        rec = {"core": core}
        try:
            data, table, files, cab, sf = mt.open_cab(zf, entry)
        except Exception as ex:
            rec["err"] = "%s: %s" % (type(ex).__name__, str(ex)[:140])
            fb.write(json.dumps(rec, ensure_ascii=False) + "\n")
            n_err += 1
            continue
        tex, sprites, atlases, scripts, preload = {}, [], [], [], {}
        errs = []
        for o in sf["objects"]:
            cid = sf["types"][o["type_id"]]["class_id"]
            if cid not in (28, 213, 687078895, 142, 115):
                continue
            try:
                v = mt.read_obj(cab, sf, o)
            except Exception as ex:
                errs.append("%d@%s %s:%s" % (cid, o.get("path_id", 0), type(ex).__name__,
                                             str(ex)[:90]))
                continue
            pid = o.get("path_id", 0)
            if cid == 28:
                tex[pid] = {"name": num(gi(v, 0)) or "", "w": num(gn(v, "m_Width", 1)),
                            "h": num(gn(v, "m_Height", 2)),
                            "fmt": num(gn(v, "m_TextureFormat", 4)),
                            "img": num(gn(v, "m_ImageCount", 6)),
                            "csize": num(gn(v, "m_CompleteImageSize", 3))}
            elif cid == 213:
                rd = gi(v, 11) or {}
                ib = gn(rd, "m_IndexBuffer")
                sprites.append({
                    "pid": pid, "core": core,
                    "name": num(gi(v, 0)) or "",
                    "rect": rect(v),
                    "offset": vec(v, 2),
                    "ptu": fnum(gn(v, "m_PixelsToUnits", 4)),
                    "pivot": vec(v, 5),
                    "extrude": num(gn(v, "m_Extrude", 6)),
                    "is_poly": num(gn(v, "m_IsPolygon", 7)),
                    "atlas": pptr(gi(v, 10)),
                    "atlas_tags": count(gi(v, 9)),
                    "tex": pptr(gn(rd, "texture", 0)),
                    "alpha_tex": pptr(gn(rd, "alphaTexture", 1)),
                    "submeshes": count(gn(rd, "m_SubMeshes")),
                    "idxbuf": count(ib),
                    "vdata": count(gn(rd, "m_VertexData")),
                })
            elif cid == 687078895:
                atlases.append({"pid": pid, "core": core,
                                "tag": num(gn(v, "m_Tag", 3)) or "",
                                "n_packed": count(gn(v, "m_PackedSprites", 0)),
                                "names": [num(x) for x in items(gn(v, "m_PackedSpriteNamesToIndex", 1))],
                                "variant": num(gn(v, "m_IsVariant", 4))})
            elif cid == 115:
                scripts.append(num(gn(v, "m_ClassName", 18)) or "")
            elif cid == 142:
                for it in items(gn(v, "m_Container", 1)):
                    nm = num(gn(it, "first", 0))
                    if isinstance(nm, str):
                        preload[pptr(gn(it, "second", 1))] = nm
        rec.update({"n_obj": len(sf["objects"]), "n_tex": len(tex), "n_spr": len(sprites),
                    "n_atlas_obj": len(atlases), "n_preload": len(preload),
                    "scripts": [s for s in scripts if s][:40],
                    "walk_err": len(errs), "walk_err_sample": errs[:4]})
        fb.write(json.dumps(rec, ensure_ascii=False) + "\n")
        for sp in sprites:
            t = tex.get(sp["tex"]) or {}
            sp["tex_name"] = t.get("name")
            sp["tex_wh"] = [t.get("w"), t.get("h")]
            sp["preload_name"] = preload.get(sp["pid"])
            fs.write(json.dumps(sp, ensure_ascii=False) + "\n")
        n_spr += len(sprites)
        for at in atlases:
            at["tex"] = {str(k): vv for k, vv in tex.items()}
            fa.write(json.dumps(at, ensure_ascii=False) + "\n")
        n_walkerr += len(errs)
        n_ok += 1
        if n_ok % 100 == 0:
            print("[%d ok/%d err] %.0fs sprites=%d walkerr=%d"
                  % (n_ok, n_err, time.time() - t0, n_spr, n_walkerr), flush=True)
    fs.close(); fa.close(); fb.close()
    zf.close()
    print("done ok=%d err=%d sprites=%d walkerr=%d in %.0fs"
          % (n_ok, n_err, n_spr, n_walkerr, time.time() - t0))


if __name__ == "__main__":
    main()
