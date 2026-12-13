# -*- coding: utf-8 -*-
"""_land_section_v2.py — 通用落档件（v2・参数化节号・⛔ 覆盖 _land_s61_v1.py）
次序硬口径（正稿 §61.7 生效版）：**改正文 → 跑尺 → 最后刷镜像**。本件只做「落档＋刷镜像＋字节同值自检」。
自检每趟先印四个数（§58.2-3 同族）：盘上镜像件 M／节号查无／同值不符／已刷。
用法：python _land_section_v2.py <中文节号> <草稿件路径>
"""
import hashlib
import io
import os
import re
import sys

S47 = r"D:\Create\Game\test-1\production\sprint-47"
LEDGER = os.path.join(S47, u"SPR47_设计实稿_世界尺度换代与真点同轴_v1.md")
SECDIR = os.path.join(S47, u"_sections")
P = re.compile(u"^## ([^\\s、]+)、")


def ident(p):
    b = open(p, "rb").read()
    t = b.decode("utf-8")
    return u"%d B／md5-8 `%s`／LF %d／CR %d／%s" % (
        len(b), hashlib.md5(b).hexdigest()[:8], t.count("\n"), b.count(b"\r"),
        __import__("time").strftime("%H:%M:%S", __import__("time").localtime(os.path.getmtime(p))))


def slice_of(lines, num):
    start = None
    for i, l in enumerate(lines):
        m = P.match(l)
        if m and m.group(1) == num:
            start = i
        elif start is not None and m:
            return u"\n".join(lines[start:i]).rstrip("\n") + "\n"
    if start is None:
        return None
    return u"\n".join(lines[start:]).rstrip("\n") + "\n"


def main():
    if len(sys.argv) != 3:
        print(u"LAND|用法＝python _land_section_v2.py <中文节号> <草稿件路径>")
        return 2
    num, src = sys.argv[1], sys.argv[2]
    if not os.path.isfile(src):
        print(u"LAND|🔴 草稿件盘上查无＝%s" % src)
        return 1
    led = io.open(LEDGER, encoding="utf-8").read()
    body = io.open(src, encoding="utf-8").read().lstrip("\n").rstrip("\n") + "\n"
    head = P.match(body.split("\n")[0].strip()) or P.match(body.lstrip().split("\n")[0])
    if not body.startswith(u"## "):
        print(u"LAND|🔴 草稿首行不是 `## ` 节标题")
        return 1
    got_num = P.match(body).group(1)
    if got_num != num:
        print(u"LAND|🔴 草稿节号＝%s・与命令行 %s 不符" % (got_num, num))
        return 1
    if u"## %s、" % num in led:
        print(u"LAND|⚠ 正稿已有 §%s・本轮只刷镜像・⛔ 重复落档" % num)
        merged = led
    else:
        merged = led.rstrip("\n") + "\n" + body
        io.open(LEDGER, "w", encoding="utf-8", newline=u"").write(merged)
        print(u"LAND|正稿落档后＝" + ident(LEDGER))
    lines = merged.split("\n")
    nums = set(m.group(1) for m in map(P.match, lines) if m)
    disks = [f for f in os.listdir(SECDIR)
             if f.endswith(u".md") and f.startswith(u"##") and not f.startswith(u"##_")]
    miss, bad, fixed = 0, 0, 0
    for f in sorted(disks + [u"##%s.md" % num]):
        n = f[2:-3]
        if n not in nums:
            miss += 1
            print(u"LAND|🔴 镜像件无对应节＝%s" % f)
            continue
        want = slice_of(lines, n)
        p = os.path.join(SECDIR, f)
        cur = io.open(p, encoding="utf-8").read() if os.path.isfile(p) else None
        if want != cur:
            if cur is not None:
                bad += 1
                print(u"LAND|🔴 镜像不同值＝%s・在盘＝%s" % (f, ident(p)))
            io.open(p, "w", encoding="utf-8", newline=u"").write(want)
            fixed += 1
            print(u"LAND|  ✔ 写出／重写＝%s・%s" % (f, ident(p)))
    again = 0
    for f in sorted(disks + [u"##%s.md" % num]):
        n = f[2:-3]
        if n in nums and slice_of(lines, n) != io.open(os.path.join(SECDIR, f), encoding="utf-8").read():
            again += 1
            print(u"LAND|🔴 刷后仍不同值＝%s" % f)
    print(u"LAND|SUM・盘上镜像件 M＝%d（含新写＝1）・节号查无＝%d・刷前不符＝%d・已刷＝%d・刷后仍不符＝%d・"
          u"正稿节总数 N＝%d・rc＝%d"
          % (len(disks), miss, bad, fixed, again, len(nums), 1 if (again or miss) else 0))
    return 1 if (again or miss) else 0


if __name__ == "__main__":
    sys.exit(main())
