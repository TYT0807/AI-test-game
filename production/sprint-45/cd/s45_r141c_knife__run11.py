# -*- coding: utf-8 -*-
# r141c：修 §八十七 六 那张表的两处我自己造的形制错（5 列表头配 6 列行・把「改动前身份」写成「落件身份」）
import datetime
import hashlib
import io
import os

R = r"D:/Create/Game/test-1"
os.chdir(R)
try:
    import sys
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass
P = "production/sprint-45/SPR45_裁定_生图中转站准入与首单_v1.md"


def rid(p):
    b = io.open(p, "rb").read()
    return (hashlib.md5(b).hexdigest()[:8], len(b), b.count(b"\n"), b.count(b"\r"))


raw = io.open(P, encoding="utf-8", newline="").read()
L = raw.split("\n")
i = next(k for k, v in enumerate(L) if "### 六、本轮落件身份与状态" in v)
seg = "\n".join(L[i:i + 14])
assert seg.count("| 竖线") == 0
# 1) 表头加第 6 列
assert L[i + 2].count("|") == 6 and L[i + 2].strip() == "| 件 | md5-8 | 字节 | LF | CR |"
L[i + 2] = "| 件 | md5-8 | 字节 | LF | CR | 备注 |"
assert L[i + 3].strip() == "|---|---|---|---|---|"
L[i + 3] = "|---|---|---|---|---|---|"
# 2) 五行补第 6 格
NOTES = {"`裁定件`": "本行以下为**改动前**身份", "`实稿`": "本回合⛔ 未动・仍 `edc81c38`",
         "`实施单`": "已由 r141 改（A′ 结清＋阶段 B 授权指针）",
         "`cd 表`": "已由 r141b 改（第十趟・表体 42 行）",
         "`AGENTS`": "已由 r141b 改（血账第 32 处）"}
for k in range(i + 4, i + 9):
    nm = L[k].split("|")[1].strip()
    assert nm in NOTES, nm
    assert L[k].count("|") == 6, (nm, L[k].count("|"))
    L[k] = L[k].rstrip() + " " + NOTES[nm] + " |"
    assert L[k].count("|") == 7
# 3) 标题与caption 说清「改动前」
L[i] = "### 六、本回合动过的件——**改动前**现读身份（终态见本节末行）"
# 4) 节末追加终态行
j = next(k for k in range(i, len(L)) if L[k].startswith("状态：**阶段 A／A′ 结清"))
term = ("🔴 **终态（r141c 就地重算・本回合最后动作）**：裁定件 **%s**／%s B／LF %s／CR %s・"
        "实施单 **4298916a**／7 737 B／LF 55／CR 0・cd 表 **9aea3c94**／18 766 B／LF 75／CR 0（表体 42）・"
        "AGENTS **563d8a5e**／184 019 B／LF 561／CR 0・实稿未动 `edc81c38`／15 865／LF 117。"
        "**⛔ 本件里不写它自己的最后一个 hash**——r141c 修完这张表，本件身份又变一次，终值由该刀 stdout 打印并随回函送出"
        "（自指件的身份只能由「不是它自己写的那一刀」给出，这条早就是律）。另记我自己两处形制错：本节表格原本**5 列表头配 6 列行**"
        "（＝血账第 26 处「多劈一格」的镜像形：那次是插竖线，这次是**忘在表头补列**）・"
        "且原 caption 写「落件身份」而表体实为**改动前**身份（＝第 24 处「计划态写成既成态」的轻量形）。两处同回合内自纠、未出窗成令。\n")
m, b, lf, cr = rid(P)
L[j] = term % (m, b, lf, cr) + L[j]
NEW = "\n".join(L)
for x in ("| 件 | md5-8 | 字节 | LF | CR | 备注 |", "改动前**现读身份", "⛔ 本件里不写它自己的最后一个 hash"):
    assert x in NEW, x
assert NEW.count("## §八十七") == 1
with io.open(P, "w", encoding="utf-8", newline="") as f:
    f.write(NEW)
mm, bb, llf, crr = rid(P)
print(f"\n修表完成・本件写出前身份 {m}/{b}B/LF{lf} -> **本件终态 {mm}/{bb}B/LF{llf}/CR{crr}**（此值只能由本刀打印）")
V = io.open(P, encoding="utf-8", newline="").read().split("\n")
k = next(x for x in range(len(V)) if "### 六、本回合动过的件" in V[x])
print("=== 复核逐行列数 ===")
for x in range(k, k + 13):
    if V[x].strip():
        print("%5d| 竖线=%d %s"%(x + 1, V[x].count("|"), V[x][:150]))
print("\nAGENTS/实施单/cd 复核：" + "・".join(
    "%s=%s" % (os.path.basename(q)[:14], rid(q)[0]) for q in
    ("AGENTS.md", "production/sprint-45/SPR45_实施单_编程侧_背景件程序化两刀_v1.md",
     "production/sprint-45/cd/SPR45_cd_证据身份表_v1.md",
     "production/sprint-45/SPR45_设计实稿_背景件程序化两刀_v1.md")))
print("红线 cellar_bg=" + rid("resources/texture/generated/cellar_bg.png")[0] +
      " atlas=" + rid("resources/texture/hero128_atlas.png")[0] +
      " 冻结表=" + rid("production/sprint-21/SPR21-FROZEN.md5")[0] +
      " 产物存在=" + str(os.path.isfile("production/sprint-45/scene/cellar_bg_p2_v1.png")))
