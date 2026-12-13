# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断15：块字节真身清点。
统计 blob 中出现频次最高的 16 字节整块，看『统一背景』在文件里长什么样，
并分别按（RGB 前 8B）与（alpha 前 8B 互换）两种读法解码同一块，对比是否均匀。
只读；纯标准库。"""
import json
import os
import sys
import zipfile
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
import b5_etc2dec as dec     # noqa: E402
from b5_scan_modes import get_blob  # noqa: E402

TARGETS = ("unit_hero_youzi.asset", "unit_hero_hillding_warrior_black.psd")


def show(blk16, label):
    a = dec.decode_block(blk16[:8], blk16[8:])
    b = dec.decode_block(blk16[8:], blk16[:8])
    ra = sorted(set(x[:3] for x in a))
    rb = sorted(set(x[:3] for x in b))
    aa = sorted(set(x[3] for x in a))
    ab = sorted(set(x[3] for x in b))
    print("   %-7s rgb-first-> %s | alpha-first-> %s" % (label, ra[:4], rb[:4]))
    print("   %-7s a(rgb-first)=%s  a(alpha-first)=%s" % ("", aa[:6], ab[:6]))


def main():
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    for core in TARGETS:
        blob = get_blob(zf, core, bundles[core])
        w, h = probe[core]["w"], probe[core]["h"]
        tx = (w + 3) // 4
        ty = (h + 3) // 4
        blocks = [blob[i * 16:i * 16 + 16] for i in range(tx * ty)]
        c = Counter(blocks)
        print("== %s %dx%d tiles=%d distinct_blocks=%d" % (core, w, h, len(blocks), len(c)))
        for blk, n in c.most_common(6):
            print("   n=%-7d %s" % (n, blk.hex()))
            show(blk, "top")
        print("   first 4 blocks:", [b.hex() for b in blocks[:4]])
        # 头尾若干块的 alpha 子块首字节分布（判是否 ff00../00.. 均匀）
        print("   rgb8==fcfd.. blocks:", c.get(bytes.fromhex("fcfdffffffffffff") + b"\x00" * 0, 0),
              " sample full:", [b.hex() for b in blocks
                                if b[:8] == bytes.fromhex("fcfdffffffffffff")][:4])
        ab0 = Counter(b[8] for b in blocks)
        ab1 = Counter(b[9] for b in blocks)
        print("   alpha byte0 top5:", ab0.most_common(5), " byte1 top5:", ab1.most_common(5))
    zf.close()


if __name__ == "__main__":
    main()
