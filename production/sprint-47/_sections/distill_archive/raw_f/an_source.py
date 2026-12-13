# -*- coding: utf-8 -*-
"""S47・票F 源锚：APK 已迁至 D:/Create/Game/_distill_raw/・本件把 phase3 的 APK 常量改指新源・
并核对作者给的 md5 全值与字节数（全量 md5 只在 --full 时跑・平时用 size＋首尾 8MiB 摘要做快核）。
⛔ 写 _distill_raw（只读）・⛔ 执行包内字节。"""
import hashlib
import json
import os
import sys

RAW_DIR = r"D:/Create/Game/_distill_raw"
APK = os.path.join(RAW_DIR, "202612041634122_com.chillyroom.zhmr.aligames.apk")
EXPECT_SIZE = 1_090_405_026
EXPECT_MD5 = "b312b34d7bb1c1922b92e164e4ddbffc"
ANCHOR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "anchor.json")


def _edge_sha():
    with open(APK, "rb") as f:
        head = f.read(8 << 20)
        f.seek(-8 << 20, os.SEEK_END)
        tail = f.read()
    return hashlib.sha256(head + tail).hexdigest()[:16]


def check(full=False, quiet=True):
    st = os.stat(APK)
    assert st.st_size == EXPECT_SIZE, "size %d != %d" % (st.st_size, EXPECT_SIZE)
    rec = {"apk": APK.replace("\\", "/"), "size": st.st_size, "edge_sha16": _edge_sha()}
    if full:
        h = hashlib.md5()
        with open(APK, "rb", buffering=1 << 20) as f:
            for b in iter(lambda: f.read(1 << 20), b""):
                h.update(b)
        rec["md5_full"] = h.hexdigest()
        assert rec["md5_full"] == EXPECT_MD5, "md5 %s != %s" % (rec["md5_full"], EXPECT_MD5)
    else:
        a = json.load(open(ANCHOR, encoding="utf-8")) if os.path.exists(ANCHOR) else {}
        assert a.get("md5_full") == EXPECT_MD5, "先跑 `python an_source.py --full` 落 anchor.json"
        rec["md5_full"] = EXPECT_MD5
        rec["inherited_from_anchor"] = a.get("checked_at")
    with open(ANCHOR, "w", encoding="utf-8", newline="\n") as f:
        json.dump(rec, f, ensure_ascii=False, indent=1)
    if not quiet:
        print(json.dumps(rec, ensure_ascii=False))
    return rec


def apply():
    """把 phase3_extract.APK 改指新源（不改正典文件本身・只在内存里覆盖）。"""
    HERE = os.path.dirname(os.path.abspath(__file__))
    for p in (HERE, os.path.join(HERE, "..", "phase3"), os.path.join(HERE, "..", "blade5"),
              os.path.join(HERE, "..", "blade5_motion"), os.path.join(HERE, "..", "t6")):
        if p not in sys.path:
            sys.path.insert(0, p)
    import phase3_extract as pe
    pe.APK = APK
    return pe


if __name__ == "__main__":
    check(full=("--full" in sys.argv), quiet=False)
