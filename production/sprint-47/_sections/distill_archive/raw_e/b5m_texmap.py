# -*- coding: utf-8 -*-
"""S47・票E 补丁：全量 Texture2D(28) 编目（含 .asset/.psd/.png/.prefab 各类 bundle）。
产物 b5m_textures.jsonl：{core, pid, name, w, h, fmt, img, csize}・供 ① 逐页归帧用。
只读 APK・零执行・纯标准库。"""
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

F_TEX = os.path.join(HERE, "b5m_textures.jsonl")
sys.argv = sys.argv[:1]


def gn(d, name, idx=None):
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
    if not isinstance(d, dict):
        return None
    for k, v in d.items():
        if k.split(":", 1)[0] == str(idx):
            return v
    return None


def num(v):
    return v[1] if isinstance(v, tuple) and v[0] in ("v4", "v8", "v2", "v1", "f4", "f8", "string") else None


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    fh = open(F_TEX, "w", encoding="utf-8", newline="\n")
    t0 = time.time()
    n = n_txt = n_err = 0
    for core, entry in sorted(bundles.items()):
        try:
            data, table, files, cab, sf = mt.open_cab(zf, entry)
        except Exception as ex:
            n_err += 1
            continue
        for o in sf["objects"]:
            if sf["types"][o["type_id"]]["class_id"] != 28:
                continue
            try:
                v = mt.read_obj(cab, sf, o)
            except Exception:
                n_txt += 1
                continue
            fh.write(json.dumps({"core": core, "pid": o.get("path_id", 0),
                                 "name": num(gi(v, 0)) or "",
                                 "w": num(gn(v, "m_Width", 1)), "h": num(gn(v, "m_Height", 2)),
                                 "fmt": num(gn(v, "m_TextureFormat", 4)),
                                 "img": num(gn(v, "m_ImageCount", 6)),
                                 "csize": num(gn(v, "m_CompleteImageSize", 3))},
                                ensure_ascii=False) + "\n")
            n += 1
        if n % 200 == 0:
            print("[%d tex] %.0fs openfail=%d walkfail=%d" % (n, time.time() - t0, n_err, n_txt),
                  flush=True)
    fh.close()
    zf.close()
    print("textures=%d in %d bundles・open_fail=%d walk_fail=%d・%.0fs"
          % (n, len(bundles), n_err, n_txt, time.time() - t0))


if __name__ == "__main__":
    main()
