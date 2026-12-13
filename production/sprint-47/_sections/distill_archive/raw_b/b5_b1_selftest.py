# -*- coding: utf-8 -*-
"""S47・票B B1 自证：手工块单测（期望值手算）＋真解两枚 inline 样本＋数值健全＋板化 PNG。
只读 APK；纯标准库（PNG 编码＝zlib+struct 自写）；产物只落 blade5/selftest/。
结构锚说明：票面「ashigaru 480×686/330240＝120×172×16B 交叉自证」系元数据级（像素在外部
.resS 流，B3 ⛔开）；解码级结构锚＝inline 样本 blob_size==tx*ty*16（本脚本复核）＋目视闸。
"""
import collections
import hashlib
import json
import os
import struct
import sys
import time
import zipfile
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402  （import 会重绑 sys.stdout——勿自建包装器）
import b5_etc2dec as dec     # noqa: E402
from b5_scan_modes import get_blob  # noqa: E402  （已验证提取路径，只读复用）

OUT = os.path.join(HERE, "selftest")
TARGETS = ["unit_firedance_butterflyboss.asset", "unit_hero_youzi.asset"]


def fp6(path):
    b = open(path, "rb").read()
    return "%dB・%s・%s・LF=%d・TAB=%d・CR=%d" % (
        len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
        b.count(b"\n"), b.count(b"\t"), b.count(b"\r"))


def png_write(path, w, h, rgba):
    def chunk(tag, data):
        c = struct.pack(">I", len(data)) + tag + data
        return c + struct.pack(">I", zlib.crc32(c[4:]) & 0xFFFFFFFF)
    raw = b"".join(b"\x00" + bytes(rgba[y * w * 4:(y + 1) * w * 4])
                   for y in range(h))
    png = (b"\x89PNG\r\n\x1a\n"
           + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0))
           + chunk(b"IDAT", zlib.compress(raw, 9))
           + chunk(b"IEND", b""))
    with open(path, "wb") as f:
        f.write(png)


def checker_composite(rgba, w, h, cell=8):
    out = bytearray(len(rgba))
    for y in range(h):
        for x in range(w):
            i = (y * w + x) * 4
            a = rgba[i + 3]
            bg = 200 if ((x // cell) + (y // cell)) % 2 == 0 else 140
            for k in range(3):
                out[i + k] = (rgba[i + k] * a + bg * (255 - a)) // 255
            out[i + 3] = 255
    return bytes(out)


def blk_bytes(p1, p2):
    return (p1 << 32 | p2).to_bytes(8, "big")


ALPHA_TEST = bytes([200, 16, 0, 0, 0, 0, 0, 0])   # base=200 table=16 idx全0 → a=197


def unit_tests():
    """手工构造块，期望值全部手算。返回 (全部通过?, 明细)。"""
    res = []
    ok_all = True

    def expect(name, got, want):
        nonlocal ok_all
        ok = (got == want)
        ok_all = ok_all and ok
        res.append({"test": name, "pass": ok,
                    "got_head": [list(t) for t in got[:4]],
                    "want_head": [list(t) for t in want[:4]]})

    # T1 indiv flipbit=0：c1=(1,2,3) c2=(4,5,6) table=0 p2=0xF0F0F0F0
    #   展开 c1=(17,34,51) c2=(68,85,102)；掩码位序 4x+y（两 flip 模式同）：
    #   p2 半字节模式（0xF0 低四位为 0）⇒ s%8<4 → raw0 → idx2 → mod=+2；否则 idx0 → -8；左半 x<2 用 c1
    want = []
    for y in range(4):
        for x in range(4):
            mod = 2 if (4 * x + y) % 8 < 4 else -8
            base = (17, 34, 51) if x < 2 else (68, 85, 102)
            want.append(tuple(v + mod for v in base) + (197,))
    px = dec.decode_block(blk_bytes(0x14253600, 0xF0F0F0F0), ALPHA_TEST)
    expect("T1 indiv flip0 双色左右+列主序位序", px, want)

    # T2 indiv flipbit=1：同上颜色，上半 c1 下半 c2；位序仍 4x+y
    #   ⇒ mod 仅随 x 奇偶变（x 偶 +2、x 奇 -8），可捉 2x+y 错序
    want = []
    for y in range(4):
        for x in range(4):
            mod = 2 if (4 * x + y) % 8 < 4 else -8
            base = (17, 34, 51) if y < 2 else (68, 85, 102)
            want.append(tuple(v + mod for v in base) + (197,))
    px = dec.decode_block(blk_bytes(0x14253601, 0xF0F0F0F0), ALPHA_TEST)
    expect("T2 indiv flip1 双色上下+列主序位序", px, want)

    # T3 differential：base=(16,16,16) diff=(-1,0,0) table=0 p2=全1
    #   color1 展开 (132,132,132)；color2=(15,16,16)→(123,132,132)；mod=-8
    #   左半 (124,124,124) 右半 (115,124,124)
    # T3 differential：base=(16,16,16) diff=(0,0,−1)（7 落 dB=bit42-40）table=0 p2=全1
    #   color1 展开 (132,132,132)；color2=(16,16,15)→(132,132,123)；mod=-8
    #   左半 (124,124,124) 右半 (124,124,115)
    # 字段＝64 位空间直落：5bit 基色 MSB@63/55/47、3bit diff MSB@58/50/42
    #   行主序 p=y*4+x：flipbit=0 → 左半 x<2 用 color1、右半用 color2
    blk64 = 16 << 59 | 16 << 51 | 16 << 43 | 7 << 40 | 1 << 33 | 0xFFFFFFFF
    want = []
    for y in range(4):
        for x in range(4):
            want.append(((124, 124, 124) if x < 2 else (124, 124, 115)) + (197,))
    px = dec.decode_block(blk64.to_bytes(8, "big"), ALPHA_TEST)
    expect("T3 differential 5bit基色+负diff", px, want)

    # T4 T-mode：c0=(15,15,15) c1=(0,0,0) dist=0 t=3；mask=(x&1,y&1)
    #   paint=[(255,)*3,(3,3,3),(0,0,0),(0,0,0)]
    #   直构源位（unstuff 前）：63-61=111（red=31+3 溢出→判 T）、60-59=R0a、58=0、57-56=R0b、
    #   55-52=G0、51-48=B0、47-44=R1、43-40=G1、39-36=B1、35-34=da、33=df=1、32=db
    def craft_T(c0, c1, dist):
        p1 = 0b111 << 29
        p1 |= ((c0[0] >> 2) & 3) << 27 | (c0[0] & 3) << 24
        p1 |= c0[1] << 20 | c0[2] << 16 | c1[0] << 12 | c1[1] << 8 | c1[2] << 4
        p1 |= (dist >> 1) << 2 | 1 << 1 | (dist & 1)
        return p1

    def mask_p2():
        p2 = 0
        for x in range(4):
            for y in range(4):
                p2 |= (x & 1) << (y + 4 * x + 16)
                p2 |= (y & 1) << (y + 4 * x)
        return p2

    p2 = mask_p2()
    p1 = craft_T((15, 15, 15), (0, 0, 0), 0)
    paint = [(255, 255, 255), (3, 3, 3), (0, 0, 0), (0, 0, 0)]
    want = [paint[((x & 1) << 1) | (y & 1)] + (197,)
            for y in range(4) for x in range(4)]
    px = dec.decode_block(blk_bytes(p1, p2), ALPHA_TEST)
    expect("T4 T-mode unstuff+paint", px, want)

    # T5 H-mode：直接构造 unstuff 后布局 wh，再反推源 blk
    #   c0=(15,15,15) c1=(0,0,0) dist2=3 col0>=col1 → dist=7 t=64
    #   paint=[255,191,64,0]；mask 同 T4
    wh = 15 << 54 | 15 << 50 | 15 << 46 | 0 << 42 | 0 << 38 | 0 << 34 | 3 << 32
    p1 = 0
    # 逆解 unstuff58：wh q=33..48←part2（p1 bit q−31）；q=49,50←part1（q−30）；q=51..57←part0（q−27）
    for q in range(33, 49):
        p1 |= ((wh >> q) & 1) << (q - 31)
    for q in range(49, 51):
        p1 |= ((wh >> q) & 1) << (q - 30)
    for q in range(51, 58):
        p1 |= ((wh >> q) & 1) << (q - 27)
    p1 |= (wh >> 32) & 1
    p1 |= 0b111 << 21   # 源 bit 55-53 填充位＝1 → green base=31，配 part2 高位 → g=34 溢出→判 H
    p1 |= 1 << 1        # bit33 diffbit 必须为 1（thumb 入口条件）
    paint = [(255, 255, 255), (191, 191, 191), (64, 64, 64), (0, 0, 0)]
    want = [paint[((x & 1) << 1) | (y & 1)] + (197,)
            for y in range(4) for x in range(4)]
    px = dec.decode_block(blk_bytes(p1, p2), ALPHA_TEST)
    expect("T5 H-mode unstuff+paint", px, want)

    return ok_all, res


def decode_sample(core, probe, zf, bundles):
    rec = probe[core]
    blob = get_blob(zf, core, bundles[core])
    w, h = rec["w"], rec["h"]
    tx, ty = (w + 3) // 4, (h + 3) // 4
    t0 = time.time()
    struct_ok = (len(blob) == tx * ty * 16 == rec["blob_size"])
    stats = {}
    rgba, stats = dec.decode_image(blob, w, h, stats)
    dt = time.time() - t0
    # 数值健全性
    a0 = a255 = amid = 0
    rgb_seen = set()
    for i in range(0, len(rgba), 4):
        a = rgba[i + 3]
        if a == 0:
            a0 += 1
        elif a == 255:
            a255 += 1
        else:
            amid += 1
        rgb_seen.add((rgba[i], rgba[i + 1], rgba[i + 2]))
    n = w * h
    same_h = pairs_h = 0
    same_v = pairs_v = 0
    for y in range(h):
        row = y * w * 4
        for x in range(w - 1):
            i = row + x * 4
            j = i + 4
            pairs_h += 1
            if rgba[i] == rgba[j] and rgba[i + 1] == rgba[j + 1] and rgba[i + 2] == rgba[j + 2]:
                same_h += 1
        if y + 1 < h:
            nrow = row + w * 4
            for x in range(w):
                pairs_v += 1
                if (rgba[row + x * 4] == rgba[nrow + x * 4] and
                        rgba[row + x * 4 + 1] == rgba[nrow + x * 4 + 1] and
                        rgba[row + x * 4 + 2] == rgba[nrow + x * 4 + 2]):
                    same_v += 1
    # 每模式 distinct-color 结构检查（T/H 应 ≤4）
    mode_distinct = collections.defaultdict(set)
    st2 = {}
    for tyy in range((h + 3) // 4):
        for txx in range((w + 3) // 4):
            off = (tyy * ((w + 3) // 4) + txx) * 16
            mode = None
            blk = int.from_bytes(blob[off:off + 8], "big")
            diffbit = (blk >> 33) & 1
            if diffbit == 0:
                mode = "indiv"
            else:
                r = dec._gb(blk, 63, 5) + dec._s3(dec._gb(blk, 58, 3))
                g = dec._gb(blk, 55, 5) + dec._s3(dec._gb(blk, 50, 3))
                b = dec._gb(blk, 47, 5) + dec._s3(dec._gb(blk, 42, 3))
                mode = ("T" if (r < 0 or r > 31) else
                        "H" if (g < 0 or g > 31) else
                        "planar" if (b < 0 or b > 31) else "diff")
            px = dec.decode_block(blob[off:off + 8], blob[off + 8:off + 16], st2)
            for t in px:
                mode_distinct[mode].add((t[0], t[1], t[2]))
    per_mode = {m: {"blocks": c, "distinct_rgb": len(s)}
                for m, s in ((k, v) for k, v in
                             ((m, mode_distinct[m]) for m in mode_distinct))
                for c in (st2.get(m, 0),)}
    stem = core.replace("unit_", "").replace(".asset", "").replace(".psd", "")
    p1 = os.path.join(OUT, stem + "_1x.png")
    p2 = os.path.join(OUT, stem + "_checker.png")
    png_write(p1, w, h, rgba)
    png_write(p2, w, h, checker_composite(rgba, w, h))
    return {
        "core": core, "w": w, "h": h, "blocks": tx * ty,
        "blob_size": len(blob), "struct_ok": struct_ok,
        "decode_sec": round(dt, 1),
        "mode_hist": st2, "per_mode_distinct": per_mode,
        "alpha": {"a0": a0, "a255": a255, "amid": amid,
                  "a0_pct": round(100.0 * a0 / n, 1),
                  "a255_pct": round(100.0 * a255 / n, 1),
                  "amid_pct": round(100.0 * amid / n, 1)},
        "distinct_rgb_total": len(rgb_seen),
        "adj_same_rgb_pct": {"h": round(100.0 * same_h / pairs_h, 1),
                             "v": round(100.0 * same_v / pairs_v, 1)},
        "png_1x": p1, "png_checker": p2,
        "png_fp": [fp6(p1), fp6(p2)],
    }


def main():
    os.makedirs(OUT, exist_ok=True)
    ok, res = unit_tests()
    report = {"unit_tests_all_pass": ok, "unit_tests": res,
              "decoder_fp": fp6(os.path.join(HERE, "b5_etc2dec.py")),
              "note": "ashigaru 结构锚＝元数据级（.resS 外置流，B3⛔开）；解码级结构锚＝inline 尺寸复核"}
    print("unit_tests_all_pass:", ok)
    for r in res:
        print(" ", r["test"], "PASS" if r["pass"] else "FAIL",
              r["got_head"][:2], r["want_head"][:2])
    if not ok:
        print("!! 单测未全过——停手排查，不进真解")
        with open(os.path.join(OUT, "b5_b1_selftest.json"), "w", encoding="utf-8") as f:
            json.dump(report, f, ensure_ascii=False, indent=1)
        return
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    samples = []
    for core in TARGETS:
        s = decode_sample(core, probe, zf, bundles)
        samples.append(s)
        print(core, "struct_ok=", s["struct_ok"], "decode_sec=", s["decode_sec"],
              "modes=", s["mode_hist"], flush=True)
        print("  alpha%:", s["alpha"], "distinct_rgb:", s["distinct_rgb_total"],
              "adj_same%:", s["adj_same_rgb_pct"])
        print("  per_mode_distinct:", s["per_mode_distinct"])
    zf.close()
    report["samples"] = samples
    with open(os.path.join(OUT, "b5_b1_selftest.json"), "w", encoding="utf-8") as f:
        json.dump(report, f, ensure_ascii=False, indent=1)
    print("report:", os.path.join(OUT, "b5_b1_selftest.json"))


if __name__ == "__main__":
    main()