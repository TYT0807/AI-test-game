# -*- coding: utf-8 -*-
"""S47・票B B1 解码器自证：ASTC 已知答案对拍（纯标准库）。

参照物＝astc-decode 0.3.1 crate 自带 test-data：14 种 footprint、5 种 rgb 图、
4 种 atlas（24bpp BI_RGB 无 alpha 与 32bpp BI_BITFIELDS 带 alpha 两类已知答案）。
本脚本不导入任何图像库，自己解析 BMP 头 / 位域掩码 / 像素阵列。

判据与参照 crate 的测试一致：每通道 |diff| <= 1 视为符合。
行序另做两种映射（ASTC 行 y ↔ BMP 行 y / ↔ BMP 行 h-1-y）各记一次，因为参照
harness 自身做了 `y = height - y - 1` 翻行；取更优者为结论，两者都记入 json。
产物 b5_astc_selftest.json。
"""
import json
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac  # noqa: E402

DATA = os.path.join(HERE, "ref", "astc_rs", "astc-decode-0.3.1", "src", "test-data")
OUT = os.path.join(HERE, "b5_astc_selftest.json")
TOL = 1
MAGIC_STD = b"\x13\xab\x20\x3d"
MAGIC_DRAFT = b"\x13\xab\xa1\x5c"


def astc_header(path):
    """.astc 容器头：magic 4B + blockDimX,Y,Z + imgSizeX/Y/Z（各 3B 小端）。"""
    with open(path, "rb") as f:
        hdr = f.read(16)
    if hdr[:4] not in (MAGIC_STD, MAGIC_DRAFT):
        raise ValueError("bad astc magic %s" % hdr[:4].hex())
    bx, by = hdr[4], hdr[5]
    ax = hdr[7] | (hdr[8] << 8) | (hdr[9] << 16)
    ay = hdr[10] | (hdr[11] << 8) | (hdr[12] << 16)
    return bx, by, ax, ay, ("std" if hdr[:4] == MAGIC_STD else "draft")


def read_bmp(path):
    """→ (w, h, bottom_up, has_alpha, [(r,g,b,a) × w*h] 视觉自上而下)。"""
    with open(path, "rb") as f:
        raw = f.read()
    if raw[:2] != b"BM":
        raise ValueError("not a BMP: %s" % path)
    off = struct.unpack_from("<I", raw, 10)[0]
    w = struct.unpack_from("<i", raw, 18)[0]
    h = struct.unpack_from("<i", raw, 22)[0]
    bpp = struct.unpack_from("<H", raw, 28)[0]
    comp = struct.unpack_from("<I", raw, 30)[0]
    bottom_up = h > 0
    w, h = abs(w), abs(h)
    if bpp == 24 and comp == 0:
        masks = None
    elif bpp == 32 and comp == 0:
        masks = (0x00FF0000, 0x0000FF00, 0x000000FF, 0)
    elif bpp == 32 and comp == 3:
        masks = struct.unpack_from("<IIII", raw, 54)
        if not masks[3] and all(masks[:3]):
            masks = masks[:3] + (0xFF000000,)
    else:
        raise ValueError("unsupported BMP bpp=%d comp=%d" % (bpp, comp))
    ch = bpp // 8
    stride = ((w * ch) + 3) // 4 * 4
    has_a = bool(masks)
    if has_a:
        sh = [((m & -m).bit_length() - 1) if m else 0 for m in masks]
        fm = [(m >> s) if m else 0 for m, s in zip(masks, sh)]
    px = [None] * (w * h)
    for y in range(h):
        sy = (h - 1 - y) if bottom_up else y        # 统一成视觉自上而下
        base = off + sy * stride
        for x in range(w):
            i = base + x * ch
            if has_a:
                v = int.from_bytes(raw[i:i + 4], "little")
                r0 = (v >> sh[0]) & fm[0]
                g0 = (v >> sh[1]) & fm[1]
                b0 = (v >> sh[2]) & fm[2]
                a0 = ((v >> sh[3]) & fm[3]) if masks[3] else 255
            else:
                r0 = raw[i + 2]
                g0 = raw[i + 1]
                b0 = raw[i]
                a0 = 255
            px[y * w + x] = (r0, g0, b0, a0)
    return w, h, bottom_up, has_a, px


def run_one(name):
    ap = os.path.join(DATA, name + ".astc")
    bp = os.path.join(DATA, name + ".bmp")
    bx, by, aw, ah, magic = astc_header(ap)
    with open(ap, "rb") as f:
        f.read(16)                        # 参照测试同样跳过 16B 容器头
        blob = f.read()
    bw, bh, bottom_up, has_a, ref = read_bmp(bp)
    w, h = aw, ah                         # 真图尺寸取 .astc 头
    if w <= 0 or h <= 0 or \
            ((w + bx - 1) // bx) * ((h + by - 1) // by) * 16 > len(blob):
        w, h = bw, bh
    tx = (w + bx - 1) // bx
    ty = (h + by - 1) // by
    need = tx * ty * 16
    if len(blob) < need:
        raise ValueError("blob short %d < %d" % (len(blob), need))

    stats = {}
    per_orient = {}
    for tag in ("noflip", "flip"):
        nbad = nbad_a = maxdiff = 0
        worst = None
        for tyy in range(ty):
            for txx in range(tx):
                off = (tyy * tx + txx) * 16
                cols = ac.decode_block(blob[off:off + 16], stats, bx, by)
                for j in range(by):
                    y = tyy * by + j
                    if y >= h:
                        continue
                    ry = (h - 1 - y) if tag == "flip" else y
                    if ry >= bh:
                        continue
                    for i in range(bx):
                        x = txx * bx + i
                        if x >= w or x >= bw:
                            continue
                        r, g, b, a = cols[j * bx + i]
                        rr, gr, br, ar = ref[ry * bw + x]
                        d = max(abs(r - rr), abs(g - gr), abs(b - br))
                        if d > maxdiff:
                            maxdiff = d
                            worst = [x, y, ry, [r, g, b, a], [rr, gr, br, ar]]
                        if d > TOL:
                            nbad += 1
                        if has_a and abs(a - ar) > TOL:
                            nbad_a += 1
        per_orient[tag] = {"over_tol_rgb": nbad, "over_tol_a": nbad_a,
                           "max_diff_rgb": maxdiff, "worst": worst}
    key = lambda k: per_orient[k]["over_tol_rgb"] + per_orient[k]["over_tol_a"]
    best = min(per_orient, key=key)
    b = per_orient[best]
    return {"name": name, "magic": magic, "footprint": "%dx%d" % (bx, by),
            "astc_hdr_dims": "%dx%d" % (aw, ah), "bmp": "%dx%d" % (bw, bh),
            "bmp_has_alpha": has_a, "blocks": tx * ty, "pixels": w * h,
            "orient": best, "over_tol_rgb": b["over_tol_rgb"],
            "over_tol_a": b["over_tol_a"], "max_diff_rgb": b["max_diff_rgb"],
            "worst": b["worst"], "by_orient": per_orient, "stats": stats,
            "pass": b["over_tol_rgb"] == 0}


def main():
    names = sorted({fn[:-5] for fn in os.listdir(DATA) if fn.endswith(".astc")})
    if len(sys.argv) > 1:
        names = [n for n in names if any(a in n for a in sys.argv[1:])]
    res = []
    allok = True
    for n in names:
        try:
            r = run_one(n)
        except Exception as ex:
            r = {"name": n, "error": "%s: %s" % (type(ex).__name__, ex), "pass": False,
                 "footprint": "?", "blocks": -1, "pixels": 0, "over_tol_rgb": -1,
                 "over_tol_a": -1, "max_diff_rgb": -1, "orient": "-", "by_orient": {}}
        res.append(r)
        allok = allok and r.get("pass", False)
        print("%-18s %-6s blk=%-6d px=%-7d rgb+=%-6d a+=%-5d maxd=%-4d %-7s %s"
              % (r["name"], r.get("footprint", "?"), r.get("blocks", -1),
                 r.get("pixels", -1), r.get("over_tol_rgb", -1), r.get("over_tol_a", -1),
                 r.get("max_diff_rgb", -1), r.get("orient", "-"),
                 "PASS" if r.get("pass") else "FAIL " + str(r.get("error", r.get("worst")))),
              flush=True)
        for k, v in sorted(r.get("by_orient", {}).items()):
            print("       %-7s rgb+=%-6d a+=%-6d maxd=%d"
                  % (k, v["over_tol_rgb"], v["over_tol_a"], v["max_diff_rgb"]), flush=True)
    tot_px = sum(r.get("pixels", 0) for r in res)
    tot_bad = sum(max(0, r.get("over_tol_rgb", 0)) for r in res)
    json.dump({"tol": TOL, "all_pass": allok, "total_pixels": tot_px,
               "total_over_tol_rgb": tot_bad, "cases": res},
              open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("cases=%d px=%d over_tol_rgb=%d all_pass=%s -> %s"
          % (len(res), tot_px, tot_bad, allok, OUT))
    return 0 if allok else 1


if __name__ == "__main__":
    sys.exit(main())
