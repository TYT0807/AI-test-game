# -*- coding: utf-8 -*-
"""S47・票B B1 目视闸诊断7：块序假设扫描。指标＝相邻块边界列像素全等率
（正确块序下相邻块共享边界颜色；错序时边界乱）。候选：行主序/列主序/超胞转置 S=2,4,8/
超胞内行主×块图列主等。只读；纯标准库。"""
import json
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
for p in (HERE, os.path.join(HERE, "..", "phase3")):
    if p not in sys.path:
        sys.path.insert(0, p)
import phase3_extract as pe  # noqa: E402
from b5_scan_modes import get_blob  # noqa: E402

CORE = "unit_hero_youzi.asset"


def boundary_score(order, tx, ty):
    """order(ty,tx)->src_index；比较重排后相邻块右/左列 RGB8 源位是否同色近似——
    简化：直接比较块首字节+次字节+diff/flip 字节近似？太粗。
    改为：对重排后的 blob 用最小解码（仅 diffflip 两色近似）不划算——
    这里用『同块内容重复率』代理：相邻块 16B 完全相同或首 2 字节相同的比例？
    最终采用：重排后整块序列的『相邻块 alpha8 首字节(base) 差值≤8 比例』——
    真实图像相邻块 alpha base 接近；错序则乱。"""
    same = tot = 0
    for tyy in range(ty):
        for txx in range(tx - 1):
            i = order(tyy, txx)
            j = order(tyy, txx + 1)
            a = blob[i * 16 + 8]
            b = blob[j * 16 + 8]
            if a > 127:
                a -= 256
            if b > 127:
                b -= 256
            tot += 1
            if abs(a - b) <= 8:
                same += 1
    v = 100.0 * same / tot
    same = tot = 0
    for tyy in range(ty - 1):
        for txx in range(tx):
            i = order(tyy, txx)
            j = order(tyy + 1, txx)
            a = blob[i * 16 + 8]
            b = blob[j * 16 + 8]
            if a > 127:
                a -= 256
            if b > 127:
                b -= 256
            tot += 1
            if abs(a - b) <= 8:
                same += 1
    return round(v, 1), round(100.0 * same / tot, 1)


def main():
    global blob
    zf = zipfile.ZipFile(pe.APK, "r")
    bundles = pe.list_unit_bundles(zf)
    probe = {r["core"]: r for r in
             json.load(open(os.path.join(HERE, "b5_probe1.json"), encoding="utf-8"))}
    blob = get_blob(zf, CORE, bundles[CORE])
    zf.close()
    w, h = probe[CORE]["w"], probe[CORE]["h"]
    tx = (w + 3) // 4
    ty = (h + 3) // 4

    cands = {
        "rowmajor(cur)": lambda r, c: r * tx + c,
        "colmajor": lambda r, c: c * ty + r,
    }
    for S in (2, 4, 5, 8):
        if tx % S or ty % S:
            continue
        cands["sup%dT" % S] = (lambda S: lambda r, c:
                               ((r // S) * (tx // S) + (c // S)) * S * S + (c % S) * S + (r % S))(S)
        cands["sup%dT2" % S] = (lambda S: lambda r, c:
                                ((r // S) * (tx // S) + (c // S)) * S * S + (r % S) * S + (c % S))(S)
    # 列主序超胞（先 y 后 x 的超胞平铺）
    for S in (4, 5, 8):
        if tx % S or ty % S:
            continue
        cands["sup%dC" % S] = (lambda S: lambda r, c:
                               ((c // S) * (ty // S) + (r // S)) * S * S + (r % S) + (c % S) * S)(S)
    for name, fn in cands.items():
        hh, vv = boundary_score(fn, tx, ty)
        print("%-14s h=%s v=%s" % (name, hh, vv))


if __name__ == "__main__":
    main()