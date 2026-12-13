# -*- coding: utf-8 -*-
"""S47・票B 自证调试9：绕开「反推真实分区图」这步，直接端到端穷举 partition_index。
把 _select_partition 的 seed 强制换成候选值，跑真正的 decode_block，
与已知答案逐像素比对。若某候选让本块完全对上 => 只是 pidx 位提取错；
若 1024 个候选（含各种调用约定）都对不上 => select_partition 本体错。
只读，纯标准库。"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
if HERE not in sys.path:
    sys.path.insert(0, HERE)
import b5_astcdec as ac          # noqa: E402
import b5_astc_selftest as st    # noqa: E402

ORIG = ac._select_partition


def forced(cand, mode):
    def f(seed, x, y, z, nparts, small):
        if mode == "swap":
            return ORIG(cand, y, x, z, nparts, small)
        if mode == "nosmall":
            return ORIG(cand, x, y, z, nparts, False)
        if mode == "swap_nosmall":
            return ORIG(cand, y, x, z, nparts, False)
        return ORIG(cand, x, y, z, nparts, small)
    return f


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else "rgb_4x4"
    maxblk = int(sys.argv[2]) if len(sys.argv) > 2 else 6
    ap = os.path.join(st.DATA, name + ".astc")
    bp = os.path.join(st.DATA, name + ".bmp")
    bx, by, aw, ah, _m = st.astc_header(ap)
    blob = open(ap, "rb").read()[16:]
    bw, bh, _bu, has_a, ref = st.read_bmp(bp)
    tx = (aw + bx - 1) // bx
    ty = (ah + by - 1) // by
    # 先找几个「当前实现超差」的多分区块
    targets = []
    for tyy in range(ty):
        for txx in range(tx):
            off = (tyy * tx + txx) * 16
            b16 = blob[off:off + 16]
            mode = int.from_bytes(b16, "little") & 0x7FF
            if (mode & 0x1FF) == 0x1FC:
                continue
            n_parts = ((int.from_bytes(b16, "little") >> 11) & 3) + 1
            if n_parts < 2:
                continue
            cols = ac.decode_block(b16, None, bx, by)
            bad = 0
            for j in range(by):
                yy = ah - 1 - (tyy * by + j)
                for i in range(bx):
                    xx = txx * bx + i
                    if xx >= bw or yy < 0 or yy >= bh:
                        continue
                    r, g, b, a = cols[j * bx + i]
                    rr, gr, br, ar = ref[yy * bw + xx]
                    if max(abs(r - rr), abs(g - gr), abs(b - br)) > 1:
                        bad += 1
            if bad:
                targets.append((bad, txx, tyy, off, n_parts))
    targets.sort(reverse=True)
    print("%s: %d failing multi-partition blocks (showing %d)"
          % (name, len(targets), min(maxblk, len(targets))))
    for bad, txx, tyy, off, n_parts in targets[:maxblk]:
        b16 = blob[off:off + 16]
        best = []
        for mode in ("std", "swap", "nosmall", "swap_nosmall"):
            ac._select_partition = forced(0, mode)
            for cand in range(1024):
                ac._select_partition = forced(cand, mode)
                cols = ac.decode_block(b16, None, bx, by)
                nb = 0
                for j in range(by):
                    yy = ah - 1 - (tyy * by + j)
                    for i in range(bx):
                        xx = txx * bx + i
                        if xx >= bw or yy < 0 or yy >= bh:
                            continue
                        r, g, b, a = cols[j * bx + i]
                        rr, gr, br, ar = ref[yy * bw + xx]
                        if max(abs(r - rr), abs(g - gr), abs(b - br)) > 1:
                            nb += 1
                if nb < bad:
                    best.append((nb, mode, cand))
        ac._select_partition = ORIG
        best.sort()
        print("blk(%d,%d) nparts=%d 当前超差=%d -> 改善候选 %s"
              % (txx, tyy, n_parts, bad, best[:6]), flush=True)


if __name__ == "__main__":
    main()
