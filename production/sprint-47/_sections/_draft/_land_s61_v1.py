# -*- coding: utf-8 -*-
"""_land_s61_v1.py — 落 §六十一 到正稿＋刷镜像＋全镜像同值自检（一次性施工件・⛔ 入在册件）"""
import hashlib
import io
import os
import re
import sys

S47 = r"D:\Create\Game\test-1\production\sprint-47"
LEDGER = os.path.join(S47, u"SPR47_设计实稿_世界尺度换代与真点同轴_v1.md")
SECDIR = os.path.join(S47, u"_sections")
SRC = os.path.join(SECDIR, u"_draft", u"_tmp_s47_sec61.md")
P = re.compile(u"^## ([^\\s、]+)、")


def ident(p):
    b = open(p, "rb").read()
    t = b.decode("utf-8")
    return u"%d B／md5-8 %s／LF %d／CR %d" % (len(b), hashlib.md5(b).hexdigest()[:8],
                                              t.count("\n"), b.count(b"\r"))


def slice_of(text, num):
    lines = text.split("\n")
    start = None
    for i, l in enumerate(lines):
        m = P.match(l)
        if m and m.group(1) == num:
            start = i
            break
    if start is None:
        return None
    end = len(lines)
    for j in range(start + 1, len(lines)):
        if P.match(lines[j]):
            end = j
            break
    return u"\n".join(lines[start:end]).rstrip("\n") + "\n"


def main():
    led = io.open(LEDGER, encoding="utf-8").read()
    body = io.open(SRC, encoding="utf-8").read().rstrip("\n") + "\n"
    if u"## 六十一、" in led:
        print(u"LAND|⚠ 正稿里已有 §六十一・**本轮只刷镜像・⛔ 重复落档**")
        merged = led
    else:
        if u"## 六十一、" not in body:
            print(u"LAND|🔴 源件里没找到 §六十一 的节标题")
            return 1
        merged = led.rstrip("\n") + "\n" + body
        io.open(LEDGER, "w", encoding="utf-8", newline=u"").write(merged)
        print(u"LAND|正稿落档后＝" + ident(LEDGER))
    mir = slice_of(merged, u"六十一")
    if mir is None:
        print(u"LAND|🔴 切不出 §六十一")
        return 1
    dst = os.path.join(SECDIR, u"##六十一.md")
    io.open(dst, "w", encoding="utf-8", newline=u"").write(mir)
    print(u"LAND|镜像写出＝%s・%s" % (os.path.basename(dst), ident(dst)))

    # 全镜像同值自检：预期 M **由盘上镜像件现数**（⛔ 用同一次节扫描当预期＝自我循环・§58.2-3）
    disks = [f for f in os.listdir(SECDIR)
             if f.endswith(u".md") and f.startswith(u"##") and not f.startswith(u"##_")]
    nums = set()
    for l in merged.split("\n"):
        m = P.match(l)
        if m:
            nums.add(m.group(1))
    miss_sec, bad, fixed = 0, 0, 0
    for f in sorted(disks):
        n = f[2:-3]
        p = os.path.join(SECDIR, f)
        if n not in nums:
            miss_sec += 1
            print(u"LAND|🔴 镜像件在正稿里找不到对应节＝%s" % f)
            continue
        want = slice_of(merged, n)
        if want != io.open(p, encoding="utf-8").read():
            bad += 1
            print(u"LAND|🔴 镜像不同值＝%s・在盘＝%s・应然＝%d B" % (f, ident(p), len(want.encode("utf-8"))))
            io.open(p, "w", encoding="utf-8", newline=u"").write(want)
            fixed += 1
            print(u"LAND|  ✔ 已按正稿重写＝%s・%s" % (f, ident(p)))
    print(u"LAND|镜像自检・盘上镜像件 M＝%d・节号查无＝%d・同值不符＝%d・已刷＝%d・正稿节总数 N＝%d"
          % (len(disks), miss_sec, bad, fixed, len(nums)))
    again = 0
    for f in sorted(disks):
        n = f[2:-3]
        if n in nums and slice_of(merged, n) != io.open(os.path.join(SECDIR, f), encoding="utf-8").read():
            again += 1
            print(u"LAND|🔴 刷后仍不同值＝%s" % f)
    print(u"LAND|SUM・刷后复扫仍不符＝%d・节号查无＝%d・rc＝%d" % (again, miss_sec, 1 if (again or miss_sec) else 0))
    return 1 if (again or miss_sec) else 0


if __name__ == "__main__":
    sys.exit(main())
