# -*- coding: utf-8 -*-
"""_gen_light_vote_ticket_v1.py — 作者票面：地砖「左上受光」三选项（§64.4／64.6）
⛔ 用 % 格式化拼 HTML（模板里有裸百分号）・一律 @@TOKEN@@ 替换。
格图＝两侧 png 各 NEAREST 折回 16×16・亮片判据 lum>=200・红框＝亮 px。
"""
import hashlib
import io
import os

import numpy as np
from PIL import Image

S47 = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), u"..", u".."))
ROOT = os.path.abspath(os.path.join(S47, u"..", u".."))
V1 = os.path.join(ROOT, u"_tools", u"spr47_art", u"trials_s47_floor_route_a_v1", u"png", u"tile_v3_b_x8.png")
V2 = os.path.join(ROOT, u"_tools", u"spr47_art", u"trials_s47_floor_route_a_v2", u"png", u"tile_rr1_b_x8.png")
OUTDIR = os.path.join(S47, u"_sections", u"_draft")
CS = 16


def ident(p):
    b = open(p, "rb").read()
    return len(b), hashlib.md5(b).hexdigest()[:8]


def grid(rel):
    im = Image.open(rel).convert(u"RGB")
    w, h = im.size
    a = np.asarray(im.resize((16, 16), Image.NEAREST), dtype=int)
    lum = 0.2126 * a[:, :, 0] + 0.7152 * a[:, :, 1] + 0.0722 * a[:, :, 2]
    mask = lum >= 200
    n = int(mask.sum())
    ys, xs = np.nonzero(mask)
    cells = []
    for y in range(16):
        for x in range(16):
            r, g, b = a[y, x]
            ring = u"box-shadow:inset 0 0 0 2px #ff5c5c;" if mask[y, x] else u""
            cells.append(u'<i style="width:%dpx;height:%dpx;display:block;background:rgb(%d,%d,%d);%s"></i>'
                         % (CS, CS, r, g, b, ring))
    rows = u"".join(u'<div style="display:flex;">%s</div>' % u"".join(cells[y * 16:(y + 1) * 16]) for y in range(16))
    box = u'<div style="width:%dpx;line-height:0;border:1px solid #4a4a4a;border-radius:4px;overflow:hidden;">%s</div>' % (16 * CS, rows)
    return {
        u"box": box, u"px": n, u"cx": round(float(xs.mean()), 2), u"cy": round(float(ys.mean()), 2),
        u"tl": round(100.0 * int(((xs < 8) & (ys < 8)).sum()) / n, 1),
        u"src": os.path.relpath(rel, ROOT).replace("\\", "/"), u"size": ident(rel)[0], u"md5": ident(rel)[1],
        u"paper": u"%d×%d" % (w, h),
    }


old = grid(V1)
new = grid(V2)

TPL = u"""<div style="font:14px/1.6 -apple-system,'Segoe UI',system-ui,sans-serif;color:#e8e8ea;background:#17181c;padding:18px;border-radius:10px;max-width:1180px;">
  <div style="font-size:17px;font-weight:700;margin-bottom:4px;">S47 待裁票面②・地砖「左上受光」——判据要不要改口径</div>
  <div style="color:#9a9aa4;font-size:12.5px;margin-bottom:14px;">出处：§64.4／§64.6・主理人独立复算・绑定时刻 @@NOW@@・⛔ 我自拍（全项目光照口径＝方向级）</div>

  <div style="display:flex;gap:22px;flex-wrap:wrap;align-items:flex-start;">
    <div>
      <div style="font-weight:700;margin-bottom:6px;">对照图 A・<span style="color:#8fd3a0;">乙档砖・旧几何（19:15 批＝重出的基线）</span></div>
      @@OLD_BOX@@
      <div style="font-size:12px;color:#9a9aa4;margin-top:6px;">亮 px <b>@@OLD_N@@</b>・质心 <b>(@@OLD_CX@@, @@OLD_CY@@)</b>・<span style="color:#8fd3a0;">落在左上象限 <b>@@OLD_TL@@</b> %</span><br/>&#160;&#160;&#160;&#160;&#160;&#160;<code>@@OLD_SRC@@</code>（@@OLD_PAPER@@・@@OLD_SIZE@@ B／<code>@@OLD_MD5@@</code>）</div>
    </div>
    <div>
      <div style="font-weight:700;margin-bottom:6px;">对照图 B・<span style="color:#f0b46a;">乙档砖・新几何（S47-FLOOR-A2/1 重出批）</span></div>
      @@NEW_BOX@@
      <div style="font-size:12px;color:#9a9aa4;margin-top:6px;">亮 px <b>@@NEW_N@@</b>・质心 <b>(@@NEW_CX@@, @@NEW_CY@@)</b>・<span style="color:#f0b46a;">落在左上象限 <b>@@NEW_TL@@</b> %</span><br/>&#160;&#160;&#160;&#160;&#160;&#160;<code>@@NEW_SRC@@</code>（@@NEW_PAPER@@・@@NEW_SIZE@@ B／<code>@@NEW_MD5@@</code>）</div>
    </div>

    <div style="flex:1;min-width:340px;">
      <div style="background:#1f2027;border:1px solid #33343d;border-radius:8px;padding:13px 15px;">
        <div style="font-weight:700;margin-bottom:7px;">盘上事实（不是我的判读）</div>
        <ul style="margin:0 0 0 18px;padding:0;">
          <li>亮片计数<b>不变</b>（@@OLD_N@@ ⇄ @@NEW_N@@）＝美术侧只改了<b>几何</b>、没动取色。</li>
          <li>口径＝乙档<b>单枚砖</b> 128×128 折回 16×16（每素材格取代表像素・NEAREST 点采样）・阈值 <b>lum ≥ 200</b>（Rec.709 分数系数）・格心＝7.5。<b>⛔ 与 §64.3 那张「256 枚逐色差值表」同对象</b>（那是整窗按档聚合）・也 ⛔ 拿均值折算冒充同口径（均值法下亮片塌成 1／0 枚・只有点采样复现 §64.4 在册数）。</li>
          <li>x 向质心 <b>@@OLD_CX@@ → @@NEW_CX@@</b>＝从中线左偏 <b>2.25</b> 掉到只剩左偏 <b>0.08</b>（格心＝7.5）＝<span style="color:#f0b46a;">「左」这一半事实上没了</span>；左上象限占比 <b>@@OLD_TL@@ → @@NEW_TL@@</b> %。</li>
          <li>y 向质心 <b>@@OLD_CY@@ → @@NEW_CY@@</b>（中线＝7.5）＝<span style="color:#8fd3a0;">「上」这一半还在</span>。</li>
          <li>⇒ 美术侧⑤-1 自报「乙档 criterion 末段『左上受光』与新几何不相容・<b>逐字未改判据</b>」——<b>描述准确</b>，且它守了「⛔ 自己改判据」。</li>
        </ul>
      </div>

      <div style="background:#231f2a;border:1px solid #4a3f5c;border-radius:8px;padding:13px 15px;margin-top:12px;">
        <div style="font-weight:700;margin-bottom:7px;">为什么这票不归我、也不归美术侧</div>
        <div style="font-size:13px;">「受光方向」是<b>全项目光照口径</b>：地砖一改，其余已定稿资产（墙／台／祭坛／卡面）与未来的层光就分叉。这是<b>方向级取舍</b>，不是算术——按我的纪律，作者未裁的方向级问题<b>列待裁、不自己拍</b>。</div>
      </div>
    </div>
  </div>

  <div style="margin-top:18px;font-weight:700;">三选项（红框＝亮片所在格）</div>
  <div style="display:flex;gap:12px;flex-wrap:wrap;margin-top:8px;">
    <div style="flex:1;min-width:280px;background:#1f2027;border:1px solid #33343d;border-left:3px solid #6b7280;border-radius:8px;padding:12px 14px;">
      <div style="font-weight:700;">甲・守「左上」</div>
      <div style="font-size:13px;color:#c8c8d0;">把乙档亮片打回聚在左上 → <b>再一趟重出</b>。几何最便宜、<b>目视最贵</b>（又要一轮回执轮）。判据文字不动。</div>
      <div style="font-size:12px;color:#8f8f98;margin-top:6px;">代价：S47-FLOOR-A2 本批作废一半・多一趟 run。</div>
    </div>
    <div style="flex:1;min-width:280px;background:#1f2027;border:1px solid #33343d;border-left:3px solid #6b7280;border-radius:8px;padding:12px 14px;">
      <div style="font-weight:700;">乙・作废「左上」</div>
      <div style="font-size:13px;color:#c8c8d0;">criterion 只要求「方向可读」，不指定方位。本批<b>直接可用</b>。但地砖会与其余资产<b>光照不同源</b>，日后拼图穿帮。</div>
      <div style="font-size:12px;color:#8f8f98;margin-top:6px;">代价：跨资产一致性・不可逆（旧判据文字要进史账）。</div>
    </div>
    <div style="flex:1;min-width:280px;background:#1a2620;border:1px solid #2f5a41;border-left:3px solid #8fd3a0;border-radius:8px;padding:12px 14px;">
      <div style="font-weight:700;">丙・<span style="color:#8fd3a0;">我推荐</span>：拆向</div>
      <div style="font-size:13px;color:#d6e8dc;">判据改为「<b>y 向偏上（亮 px 质心 y ≤ 5.5）・x 向不作要求</b>」，并在正稿立一条：<b>平铺地砖的受光方向由「层光」承载、不由砖体承载</b>。</div>
      <div style="font-size:12px;color:#9ec9ad;margin-top:6px;">理由：地砖是<b>周期性平铺单元</b>，方位焊死在砖内 → 四格铺装必然「每格各自打光」的假感（正是 §43 一族要防的形状）。丙<b>同时</b>保住「读得出方向」与「铺得开」。<br/>按丙口径实测：新几何 y 质心 <b>@@NEW_CY@@ ≤ 5.5 ⇒ 本批直接过门・免重出</b>。判据文字改写权在我（美术侧⛔）。</div>
    </div>
  </div>

  <div style="display:flex;gap:12px;flex-wrap:wrap;margin-top:14px;">
    <div style="flex:1;min-width:320px;background:#1f2027;border:1px solid #33343d;border-radius:8px;padding:12px 14px;">
      <div style="font-weight:700;margin-bottom:6px;">选丙之后发生什么</div>
      <div style="font-size:13px;color:#c8c8d0;">① 我在正稿改写乙档 criterion＋立「层光承载」条 → ② 美术侧拿新判据<b>不必重出</b>、只补自印「逐色像素差值表」（§64.3 新章法）→ ③ A7 生效令随作者轮投递。</div>
    </div>
    <div style="flex:1;min-width:320px;background:#26201a;border:1px solid #5a4a2f;border-radius:8px;padding:12px 14px;">
      <div style="font-weight:700;margin-bottom:6px;">与另一票的关系</div>
      <div style="font-size:13px;color:#e0d2bd;">本票<b>不阻塞</b>、也<b>不被阻塞</b>于待裁票面①（<code>D_final</code> 按 <b>65 槽</b>还是 <b>68 槽</b>出图・我推荐<b>乙</b>）。丙只动<b>判据文字</b>，65/68 只动<b>图与色板</b>。两票可分先后落。</div>
    </div>
  </div>

  <div style="margin-top:14px;font-size:12px;color:#8f8f98;">
    量具身份：`_tile_intra_recount_v1.py` <b>@@RC_PY@@</b>・落盘读数 `_tile_intra_recount_v1.json` <b>@@RC_JSON@@</b>・本票面 <b>@@SELF@@</b>。<br/>
    本票两图均为<b>同一 16×16 折法・同一 Rec.709 分数系数・同一 lum≥200 阈值</b>；⛔ 拿缩略图目测当判据・⛔ 在作者裁前动 `TILE_FLOORS` 或接生产。
  </div>
</div>"""

def full(p):
    if not os.path.isfile(p):
        return u"盘上查无"
    b = open(p, "rb").read()
    t = b.decode("utf-8")
    return u"%d B／<code>%s</code>／LF %d／CR %d／%s" % (
        len(b), hashlib.md5(b).hexdigest()[:8], t.count(u"\n"), b.count(b"\r"),
        __import__("time").strftime("%H:%M:%S", __import__("time").localtime(os.path.getmtime(p))))


REP = {
    u"@@NOW@@": __import__("time").strftime("%H:%M:%S", __import__("time").localtime()),
    u"@@RC_PY@@": full(os.path.join(OUTDIR, u"_tile_intra_recount_v1.py")),
    u"@@RC_JSON@@": full(os.path.join(OUTDIR, u"_tile_intra_recount_v1.json")),
    u"@@SELF@@": full(os.path.abspath(__file__)),
    u"@@OLD_BOX@@": old[u"box"], u"@@NEW_BOX@@": new[u"box"],
    u"@@OLD_N@@": str(old[u"px"]), u"@@NEW_N@@": str(new[u"px"]),
    u"@@OLD_CX@@": str(old[u"cx"]), u"@@OLD_CY@@": str(old[u"cy"]),
    u"@@NEW_CX@@": str(new[u"cx"]), u"@@NEW_CY@@": str(new[u"cy"]),
    u"@@OLD_TL@@": str(old[u"tl"]), u"@@NEW_TL@@": str(new[u"tl"]),
    u"@@OLD_SRC@@": old[u"src"], u"@@NEW_SRC@@": new[u"src"],
    u"@@OLD_SIZE@@": str(old[u"size"]), u"@@NEW_SIZE@@": str(new[u"size"]),
    u"@@OLD_MD5@@": old[u"md5"], u"@@NEW_MD5@@": new[u"md5"],
    u"@@OLD_PAPER@@": old[u"paper"], u"@@NEW_PAPER@@": new[u"paper"],
}
for k, v in REP.items():
    TPL = TPL.replace(k, v)
for a in (u"甲", u"乙", u"丙"):
    TPL = TPL.replace(u">" + a + u"・", u">选项" + a + u"・")
left = [t for t in REP if t in TPL]
out = os.path.join(OUTDIR, u"_ticket_s47_light_dir_v1.html")
io.open(out, u"w", encoding="utf-8", newline=u"").write(TPL)
print(u"旧＝%d 亮 px・质心(%s,%s)・左上 %s %%・%d B／`%s`" % (old[u"px"], old[u"cx"], old[u"cy"], old[u"tl"], old[u"size"], old[u"md5"]))
print(u"新＝%d 亮 px・质心(%s,%s)・左上 %s %%・%d B／`%s`" % (new[u"px"], new[u"cx"], new[u"cy"], new[u"tl"], new[u"size"], new[u"md5"]))
print(u"写出＝%s・%d B・未替换残留＝%s" % (out, len(TPL.encode("utf-8")), left if left else u"0"))
