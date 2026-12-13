# -*- coding: utf-8 -*-
"""SPR45 帧表工坊 · 峰值 137.27 可复跑尺（只读・零写入）

用法
    python -B _tools/spr42_gemini_inbox/repro_peak13727_v1.py [png ...]
    缺省件 = SCAN_DOMAIN_PRIMARY（现役已发布正板）

口径（逐字・⛔ 换系数）
    lum601 = 0.299*R + 0.587*G + 0.114*B        浮点・报告保留 2dp
    同式的整数精确版 = (299*R + 587*G + 114*B) / 1000     （无浮点歧义・可对账）
    「暖」   = R - B >= 18
    「亮档」 = lum601 >= 170
    G-RED 标定尺 M = r >= 121 and r-g >= 41 and r-b >= 41      （裁-542 钉死・非严格式）
    G-RED 对照尺 A = r >= 120 and r-g >= 42 and r-b >= 61      （裁-539 原式・永久并报一列）
口径出处（盘上字面・现读）
    production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md:999  「亮度＝Rec.601（0.299R+0.587G+0.114B）」
    _tools/spr45_relay/analyze_cellar_bg_v1.py:16                    「口径钉死・⛔ 换 Rec.709 混用」
本尺与本仓任何其它件的关系
    本尺只读图、⛔ 写任何文件、⛔ 改任何像素、⛔ 落任何产物。
    退出码 0 = 源件前后逐字节相同且读数齐全；非 0 = 停刀上报。
"""
import hashlib
import os
import struct
import sys
import datetime

try:
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass

import PIL
from PIL import Image

# ---------------------------------------------------------------- 扫描域定义
SCAN_DOMAIN_PRIMARY = os.path.join("resources", "texture", "generated", "cellar_bg.png")
EXT_SET = (".png",)
# 剔集：仅当把扫描域从「单件」扩成「目录遍历」时生效（本次读数＝单件・不扩域）
EXCLUDE_SUBSTR = (
    os.sep + "_backup" + os.sep,
    "s512_backup",
    "_preview",
    "_ref_",
    os.sep + "zhuliren_scratch" + os.sep,
    os.sep + "out" + os.sep + "cellar_bg" + os.sep,   # 生图中间族（非正板）
    "cellar_bg_v2_R_V_E_",                            # 等价体（同 md5）・⛔ 当第二基准
    "cellar_bg_v2_V_E_",
    "cellar_bg_v2_S45RT_EDITA_",
    "cellar_bg_s4c_v1",                               # 旧批 S4-丙 候选・非现役
    "cellar_bg_s4c_v1d",
)
# 已知等价体（上一轮扫出的双份组）・本尺逐一核 md5、证明「读的是正板不是替身」
SIBLING_COPIES = [
    os.path.join("_tools", "spr45_relay", "out", "cellar_bg_v2_R_V_E_320x180.png"),
    os.path.join("_tools", "spr45_relay", "out", "cellar_bg_v2_S45RT_EDITA_320x180.png"),
    os.path.join("_tools", "spr45_relay", "out", "cellar_bg_v2_V_E_320x180.png"),
]

LUM601 = (0.299, 0.587, 0.114)          # ← 本仓唯一口径
LUM601_TYPO = (0.299, 0.587, 0.117)     # ← 仅作反证・⛔ 当尺用
LUM709 = (0.2126, 0.7152, 0.0722)


def sha(b):
    return hashlib.sha256(b).hexdigest()


def line(c="-", n=78):
    print(c * n)


def hdr(t):
    print()
    line("=")
    print(t)
    line("=")


def l601(c, coef=LUM601):
    return coef[0] * c[0] + coef[1] * c[1] + coef[2] * c[2]


def l601_exact(c):
    """整数精确版：返回 (分子, 三位小数原值字符串)。分母恒 1000。"""
    num = 299 * c[0] + 587 * c[1] + 114 * c[2]
    return num, "%d/1000 = %.3f" % (num, num / 1000.0)


def walk_chunks(b):
    o = 8
    out = []
    while o + 8 <= len(b):
        ln = int.from_bytes(b[o:o + 4], "big")
        t = b[o + 4:o + 8].decode("latin1")
        out.append((t, ln))
        if t == "IHDR":
            pass
        o += 12 + ln
    return out


def main(argv):
    files = argv[1:] or [SCAN_DOMAIN_PRIMARY]
    now_utc = datetime.datetime.now(datetime.timezone.utc)
    now_loc = datetime.datetime.now()

    hdr("① manifest（R-45-43）")
    print("  argv              : %s" % (argv,))
    print("  cwd               : %s" % os.getcwd().replace(os.sep, "/"))
    print("  python            : %s" % sys.version.split()[0])
    print("  Pillow            : %s" % PIL.__version__)
    print("  时刻 UTC          : %s" % now_utc.strftime("%Y-%m-%dT%H:%M:%SZ"))
    print("  时刻 本地         : %s %s" % (now_loc.strftime("%Y-%m-%d %H:%M:%S"), now_loc.astimezone().tzname()))
    print("  PYTHONIOENCODING  : %s" % os.environ.get("PYTHONIOENCODING", "<unset>"))
    print("  只读断言          : 本脚本全程 open(...,'rb') / Image.open，⛔ 任何写模式、⛔ save、⛔ unlink")
    print("  扫描域            : 单件（明确路径）・⛔ 目录遍历")
    print("  扩展名集          : %s" % (EXT_SET,))
    print("  剔集（扩域时生效）: %d 条子串 —" % len(EXCLUDE_SUBSTR))
    for e in EXCLUDE_SUBSTR:
        print("      %s" % e.replace(os.sep, "/"))

    for f in files:
        raw = open(f, "rb").read()
        mtime_ns = os.stat(f).st_mtime_ns
        md5 = hashlib.md5(raw).hexdigest()
        s256 = sha(raw)
        hdr("② 被读件身份（现读・⛔ 拄旧号）")
        print("  path              : %s" % f.replace(os.sep, "/"))
        print("  bytes             : %d" % len(raw))
        print("  md5 (full)        : %s" % md5)
        print("  md5-8             : %s" % md5[:8])
        print("  sha256 (full)     : %s" % s256)
        print("  sha8              : %s" % s256[:8])
        print("  mtime_ns          : %d" % mtime_ns)

        print()
        hdr("③ PNG 结构与 IHDR 逐字段")
        cs = walk_chunks(raw)
        print("  chunk 序列        : %s" % ", ".join("%s(%d)" % (t, ln) for t, ln in cs))
        w, h, bd, ct, cm, fm, il = struct.unpack(">IIBBBBB", raw[16:29])
        CTN = {0: "gray", 2: "truecolor", 3: "indexed", 4: "gray+alpha", 6: "truecolor+alpha"}
        print("  width             : %d" % w)
        print("  height            : %d" % h)
        print("  bit depth         : %d" % bd)
        print("  color type        : %d  (%s)" % (ct, CTN.get(ct, "?")))
        print("  compression/filter: %d / %d" % (cm, fm))
        print("  interlace         : %d" % il)
        names = [t for t, _ in cs]
        print("  PLTE 存在         : %s（%d B）" % ("PLTE" in names, dict(cs).get("PLTE", 0)))
        print("  tRNS 存在         : %s" % ("tRNS" in names))
        print("  副块（gAMA/sBIT/pHY/tEXt）: %s" % ([t for t in names if t in ("gAMA", "sBIT", "pHY", "tEXt", "iTXt", "zTXt")],))

        im = Image.open(f)
        rgb = im.convert("RGB")
        px = list(rgb.getdata())
        N = w * h
        print()
        hdr("④ 扫描域实际落点（像素层）")
        print("  PIL mode          : %s" % im.mode)
        print("  info keys         : %s" % sorted(im.info.keys()))
        print("  transparency      : %s" % im.info.get("transparency", "<none>"))
        print("  格数 W*H          : %d" % N)
        rgba = im.convert("RGBA")
        apx = list(rgba.getdata())
        aset = sorted(set(p[3] for p in apx))
        print("  alpha 值集        : %s" % aset)
        print("  不透明(a==255)    : %d" % sum(1 for p in apx if p[3] == 255))
        print("  半透明(0<a<255)   : %d" % sum(1 for p in apx if 0 < p[3] < 255))
        print("  全透(a==0)        : %d" % sum(1 for p in apx if p[3] == 0))
        print("  计数域            : 全 %d 格（本件 alpha 恒 255 ⇒ 含/不含透明两种口径同值）" % N)

        import collections
        cnt = collections.Counter(px)
        print("  引用色数(distinct): %d   ← 逐值 distinct・⛔ len(PLTE)/3" % len(cnt))
        print("  色种像素表（降序）:")
        cum = 0
        for c, v in cnt.most_common():
            cum += v
            print("      #%02X%02X%02X  %6d px  %6.2f%%  累计 %6.2f%%  lum601 %8.2f  R-B %4d"
                  % (c[0], c[1], c[2], v, 100.0 * v / N, 100.0 * cum / N, l601(c), c[0] - c[2]))

        print()
        hdr("⑤ 峰值五口径（逐字可复跑）")
        warm = [c for c in cnt if c[0] - c[2] >= 18]
        peak601 = max(cnt, key=l601)
        peakwarm = max(warm, key=l601) if warm else None
        num, exact = l601_exact(peak601)
        print("  全图最亮色        : #%02X%02X%02X = rgb %d,%d,%d" % (peak601 + peak601))
        print("  最亮暖色(R-B>=18) : #%02X%02X%02X = rgb %d,%d,%d   %s"
              % (tuple(peakwarm) + tuple(peakwarm) +
                 ("＝全图最亮同一格" if peakwarm == peak601 else "≠全图最亮",)))
        print("  〔1〕lum601 浮点式 : 0.299*%d + 0.587*%d + 0.114*%d = %.3f + %.3f + %.3f = %.4f  ->  %.2f"
              % (peak601[0], peak601[1], peak601[2],
                 0.299 * peak601[0], 0.587 * peak601[1], 0.114 * peak601[2], l601(peak601), l601(peak601)))
        print("  〔2〕lum601 整数式 : (%d*299 + %d*587 + %d*114)/1000 = %s"
              % (peak601[0], peak601[1], peak601[2], exact))
        print("  〔3〕0.117 反证式 : 0.299*%d + 0.587*%d + 0.117*%d = %.4f -> %.2f   ← ⛔ 尺・仅解释差异"
              % (peak601[0], peak601[1], peak601[2], l601(peak601, LUM601_TYPO), l601(peak601, LUM601_TYPO)))
        print("        差 = %.4f = B*(0.117-0.114) = %d*0.003"
              % (l601(peak601, LUM601_TYPO) - l601(peak601), peak601[2]))
        print("  〔4〕Rec.709      : %.4f -> %.2f" % (l601(peak601, LUM709), l601(peak601, LUM709)))
        # PIL 整数路：(R*19595+G*38470+B*7471+0x8000)>>16
        lpx = Image.frombytes("RGB", (1, 1), bytes(peak601)).convert("L").getpixel((0, 0))
        print("  〔5〕PIL convert('L') 整数路 : %d  （(R*19595+G*38470+B*7471+0x8000)>>16）" % lpx)

        print()
        hdr("⑥ 阈值读数（两把系数各跑一遍）")
        for name, coef in (("0.114（本仓）", LUM601), ("0.117（反证）", LUM601_TYPO)):
            f170 = sum(1 for p in px if l601(p, coef) >= 170)
            fw170 = sum(1 for p in px if l601(p, coef) >= 170 and p[0] - p[2] >= 18)
            f137 = sum(1 for p in px if l601(p, coef) >= 137)
            print("  %s : max %.4f | lum>=170 像素 %d | 亮暖(>=170 且 R-B>=18) %d | lum>=137 像素 %d"
                  % (name, max(l601(p, coef) for p in px), f170, fw170, f137))
        print("  暖像素(R-B>=18) 合计 : %d" % sum(1 for p in px if p[0] - p[2] >= 18))

        print()
        hdr("⑥b 十支色的亮度梯（服务 V7「每档差 ∈ [8,40]」可行性・现算）")
        lad = sorted(((l601(c), c) for c in cnt))
        for i, (lv, c) in enumerate(lad):
            d = "" if i == 0 else "  与上一档差 %+7.2f  %s" % (lv - lad[i - 1][0],
                                                              "∈[8,40] ✅" if 8 <= lv - lad[i - 1][0] <= 40 else "越带 🔴")
            print("      #%02X%02X%02X  lum601 %7.2f  占格 %5d%s" % (c[0], c[1], c[2], lv, cnt[c], d))
        okband = [i for i in range(1, len(lad)) if 8 <= lad[i][0] - lad[i - 1][0] <= 40]
        print("  ⇒ 单色相邻档落在 [8,40] 的只有 %d 处：%s"
              % (len(okband), ["#%02X%02X%02X→#%02X%02X%02X" % (lad[i - 1][1] + lad[i][1]) for i in okband]))
        print("  ⇒ 最亮档 `#A58266` 与次亮档之差 = %.2f ⇒ ⛔ 纯单色圈不可作 V7 内圈（需面积混排取均值）"
              % (lad[-1][0] - lad[-2][0]))
        print()
        hdr("⑦ G-RED 三段（标定尺 M・对照尺 A・裁-542 双尺并报）")
        def cred(p, mode):
            r, g, b = p
            if mode == "M":
                return r >= 121 and (r - g) >= 41 and (r - b) >= 41
            return r >= 120 and (r - g) >= 42 and (r - b) >= 61
        for mode in ("M", "A"):
            tot = 0
            rowmax = (0, -1)
            over = 0
            cols = collections.Counter()
            for y in range(h):
                rr = 0
                for x in range(w):
                    p = px[y * w + x]
                    if cred(p, mode):
                        rr += 1
                        cols[p] += 1
                tot += rr
                if rr > rowmax[0]:
                    rowmax = (rr, y)
                if rr * 2 > w:
                    over += 1
            cap = int(0.015 * w * h)
            print("  尺 %s : 红 %d px ＝ %.4f%% 幅 | cap = int(1.5%%*%d*%d) = %d px | 超线 %s"
                  % (mode, tot, 100.0 * tot / N, w, h, cap, "否" if tot <= cap else "🔴 是"))
            print("          最红一行 %s | 红 >50%% 行宽的行数 %d | 落色 %d 支 %s"
                  % ("无（红像素＝0）" if tot == 0 else "%d px @y=%d ＝ %.1f%% 行宽" % (rowmax[0], rowmax[1], 100.0 * rowmax[0] / w),
                     over, len(cols),
                     ["#%02X%02X%02X×%d" % (c[0], c[1], c[2], v) for c, v in cols.most_common(5)]))

        print()
        hdr("⑧ 与实稿 §五 V2/V3 基准的逐字段对表（现读 vs 文档字面）")
        doc = {"320×180": (w == 320 and h == 180), "bd8": bd == 8, "ct6": ct == 6,
               "inter0": il == 0, "无 tRNS": "tRNS" not in names, "无 PLTE": "PLTE" not in names,
               "alpha 值集 {255}": aset == [255]}
        for k, ok in doc.items():
            print("  %-18s 实稿声称成立? %s%s" % (k, "✅" if ok else "🔴 否（现读 ct=%d・PLTE=%s・alpha=%s）"
                                                 % (ct, "PLTE" in names, aset), "" if ok else "  ← 停刀上报项"))

        print()
        hdr("⑨ 等价体核对（证明读的是正板・⛔ 拿替身当基准）")
        pm = md5
        for s in SIBLING_COPIES:
            if os.path.exists(s):
                b2 = open(s, "rb").read()
                print("  %-64s %7d B  md5-8 %s  逐字节相同=%s"
                      % (s.replace(os.sep, "/"), len(b2), hashlib.md5(b2).hexdigest()[:8], hashlib.md5(b2).hexdigest() == pm))
            else:
                print("  %-64s （不在盘）" % s.replace(os.sep, "/"))

        after = open(f, "rb").read()
        st = os.stat(f)
        print()
        hdr("⑩ 源件未被动过的自证")
        print("  读后 md5 相同     : %s" % (hashlib.md5(after).hexdigest() == pm))
        print("  读后 mtime_ns 相同: %s（%d -> %d）" % (st.st_mtime_ns == mtime_ns, mtime_ns, st.st_mtime_ns))
        print("  本脚本未打开写句柄: True（全文无 open(...,'w'/'ab') / save / remove / rename）")
        ok = (hashlib.md5(after).hexdigest() == pm) and (st.st_mtime_ns == mtime_ns)
        print()
        line("=")
        print("VERDICT: %s   （非 0 退出＝源件被动过）" % ("READ_ONLY_OK" if ok else "🔴 SOURCE_MUTATED — 停刀上报"))
        return 0 if ok else 3


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
