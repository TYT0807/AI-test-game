#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""spr43_row_consumption.py ｜ W8 八向页「实际被取用的行」只读审计（裁-77-3 问的答复件）

判据不是「图集有 20 行」，而是**运行时能不能走到那一行**。本件只读，⛔ 写任何生产件。

路径口径：相对路径按仓根解析（仓根＝本文件上三级）。

退出码
  0 ＝ 审计自洽（在册常量、specs 表、取格代码三处平），清单有效
  2 ＝ 审计锚点失效（本件读不到应有的结构），**清单不成立**，⛔ 当已答

跑法
  python production/sprint-43/tools/spr43_row_consumption.py
  python production/sprint-43/tools/spr43_row_consumption.py --json
"""
import json
import os
import re
import sys

sys.stdout.reconfigure(encoding="utf-8", errors="replace")
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
ASSETS = os.path.join(ROOT, "scripts", "assets.gd")
PLAYER = os.path.join(ROOT, "scripts", "player.gd")
PAGE_ROWS_FALLBACK = 20
FAILS = []


def load(rel):
    abs_path = os.path.join(ROOT, rel) if not os.path.isabs(rel) else rel
    if not os.path.isfile(abs_path):
        FAILS.append("锚点文件读不到：%s" % rel)
        return []
    with open(abs_path, encoding="utf-8", errors="replace") as fh:
        return fh.read().split("\n")


def span(lines, pat, group):
    """返回 [(行号, 捕获值)]——行号是磁盘行号（1 起）。"""
    rx = re.compile(pat)
    out = []
    for i, ln in enumerate(lines, 1):
        m = rx.search(ln)
        if m:
            out.append((i, m.group(group)))
    return out


def func_body(lines, name):
    """取 GDScript 函数体（含签名行）：签名行起，到下一个顶格 `func `／非空顶格行为止。"""
    start = None
    for i, ln in enumerate(lines):
        if ln.startswith("func %s(" % name):
            start = i
            break
    if start is None:
        FAILS.append("函数体定位失败：%s() 不在盘上（⛔ 凭记忆推它的返回集）" % name)
        return []
    end = len(lines)
    for j in range(start + 1, len(lines)):
        if lines[j].strip() and not lines[j][0].isspace():
            end = j
            break
    return [(k + 1, lines[k]) for k in range(start, end)]


def main():
    asm = load(ASSETS)
    ply = load(PLAYER)
    rel_a = os.path.relpath(ASSETS, ROOT).replace("\\", "/")
    rel_p = os.path.relpath(PLAYER, ROOT).replace("\\", "/")

    print("== W8 八向页行消费审计（只读）==")
    print("%s %d 行 ｜ %s %d 行" % (rel_a, len(asm), rel_p, len(ply)))

    # 1) 页规格与在册行号常量
    page_rows = span(asm, r"^const\s+W8_PAGE_ROWS\s*:=\s*(\d+)", 1)
    page_cols = span(asm, r"^const\s+W8_PAGE_COLS\s*:=\s*(\d+)", 1)
    consts = span(asm, r"^const\s+(W8_ROW_[A-Z_]+)\s*:=\s*(\d+)", 0)
    row_consts = {}
    for lineno, txt in consts:
        m = re.search(r"W8_ROW_([A-Z_]+)\s*:=\s*(\d+)", txt)
        row_consts[m.group(1)] = (int(m.group(2)), "%s:%d" % (rel_a, lineno))
    n_rows = int(page_rows[0][1]) if page_rows else PAGE_ROWS_FALLBACK
    if not page_rows:
        FAILS.append("`W8_PAGE_ROWS` 锚读不到 ⇒ ⛔ 用兜底值 %d 数行集" % PAGE_ROWS_FALLBACK)
    if not page_cols:
        FAILS.append("`W8_PAGE_COLS` 锚读不到 ⇒ 行→朝向拆分（÷列数）不成立")
    # 网格命名口径的正典出处＝assets.gd 的注释行（facing_base／pose_offset），⛔ 我手搓词表
    grid_note = [("%s:%d" % (rel_a, i), ln) for i, ln in enumerate(asm, 1) if "facing_base" in ln or "pose_offset" in ln]
    facings, poses = [], []
    for _, ln in grid_note:
        if "facing_base" in ln and "pose_offset" in ln and "：" in ln:
            head, tail = ln.split("pose_offset", 1)
            if "facing_base" not in head:
                continue
            facings = [m.group(1) for m in re.finditer(r"([a-z]+)\s*=\s*\d+", head.split("facing_base", 1)[1])]
            poses = [m.group(1) for m in re.finditer(r"([a-z]+)\s*=\s*\d+", tail)]
    if facings and len(facings) != 5:
        FAILS.append("facing 序现读出 %d 个（预期 5）：%s ⇒ 网格口径已漂，行名拆法⛔ 沿用" % (len(facings), facings))
    if poses and len(poses) != 4:
        FAILS.append("pose 序现读出 %d 个（预期 4）：%s" % (len(poses), poses))
    if not facings or not poses:
        FAILS.append("网格口径注释读不到（facing_base=%d／pose_offset=%d）⇒ ⛔ 用我手搓的词表拆行名"
                     % (len(facings), len(poses)))
    print("网格口径出处：%s" % (" ＋ ".join(p for p, _ in grid_note) or "缺"))
    print("facing 序（注释现读）=%s ｜ pose 序=%s" % (facings, poses))
    print("页尺：W8_PAGE_COLS=%s ｜ W8_PAGE_ROWS=%s ⇒ 行号域 0..%d"
          % (page_cols[0][1] if page_cols else "?", n_rows, n_rows - 1))
    print("在册行号常量 %d 个：%s"
          % (len(row_consts), {k: "%d@%s" % (v[0], v[1].split(":")[-1]) for k, v in sorted(row_consts.items(), key=lambda x: x[1][0])}))

    # 2) specs 表（w8_frames 内），anim 名 → 行号
    body = func_body(asm, "w8_frames")
    specs = []
    for lineno, ln in body:
        m = re.search(r'^\s*\[\s*"([a-z_]+)"\s*,\s*(W8_ROW_[A-Z_]+|[0-9]+)\s*,\s*(\d+)\s*,', ln)
        if m:
            name, rowref, frames = m.group(1), m.group(2), int(m.group(3))
            if rowref.startswith("W8_ROW_"):
                key = rowref[len("W8_ROW_"):]
                if key not in row_consts:
                    FAILS.append("specs 引用未登记的常量 %s（%s:%d）" % (rowref, rel_a, lineno))
                    continue
                row = row_consts[key][0]
            else:
                row = int(rowref)
            specs.append({"anim": name, "row": row, "frames": frames, "site": "%s:%d" % (rel_a, lineno)})
    if not specs:
        FAILS.append("specs 表定位失败：w8_frames() 里读不到任何 [name, ROW, frames, ...] 行（清单不成立）")
    print("\nspecs 表 %d 条（动画名 → 取用的行）" % len(specs))
    for s in sorted(specs, key=lambda x: x["row"]):
        print("  row %-2d  anim=%-10s 帧数=%d  ← %s" % (s["row"], s["anim"], s["frames"], s["site"]))

    # 3) 运行时可达性：朝向集与动画选择
    df = func_body(ply, "_dir_to_facing")
    # 朝向串要连 `return "up" if v.y < 0 else "down"` 这种条件式一起抓，⛔ 只抓 return 后第一个串
    producible = sorted({s for _, ln in df if re.match(r'^\s*return\b', ln) for s in re.findall(r'"([a-z_]+)"', ln)})
    if not producible:
        FAILS.append("_dir_to_facing() 读不到 return 常量串（⛔ 凭「八向」这个词推朝向集）")
    anim_pick = []
    for i, ln in enumerate(ply, 1):
        m = re.search(r'var\s+anim\s*:?=\s*"([a-z_]+)"', ln)
        if m:
            anim_pick.append(("%s:%d" % (rel_p, i), "默认 anim=%s" % m.group(1)))
        m = re.search(r'^\s*"([a-z_]+)"\s*:\s*anim\s*=\s*"([a-z_]+)"', ln)
        if m:
            anim_pick.append(("%s:%d" % (rel_p, i), "朝向 %s ⇒ anim=%s" % (m.group(1), m.group(2))))
    flips = ["%s:%d" % (rel_p, i) for i, ln in enumerate(ply, 1) if "flip_h" in ln and not ln.strip().startswith("#")]
    plays = sorted({s for ln in ply for s in re.findall(r'sprite\.(?:play|animation\s*=)\s*\(?\s*"([a-z_]+)"', ln)})
    dyn = ["%s:%d" % (rel_p, i) for i, ln in enumerate(ply, 1) if re.search(r"sprite\.play\(\s*[a-z_]+\s*\)", ln)]
    print("\n运行时可达性（全部现读，⛔ 按图集网格反推）")
    print("  `_dir_to_facing` 能返回的朝向串 %d 个：%s  ← %s:%d-%d"
          % (len(producible), producible, rel_p, df[0][0] if df else 0, df[-1][0] if df else 0))
    print("  动画选择点：")
    for site, what in anim_pick:
        print("    %s  %s" % (site, what))
    print('  字面量播放点（`sprite.play("x")`／`sprite.animation = "x"` 现读）：%s' % (sorted(plays) or "无"))
    print("  变名播放点（`sprite.play(anim)`，anim 由上面选择点定）：%s" % (dyn or "无"))
    print("  水平镜像落点：%s" % (flips or "无"))
    print("  ⚠ 盘上没有「按行计数」的运行期遥测（`grep -rn facing` 无计数器），"
          "故本件只能答「代码能否走到」，⛔ 答「玩家实际看到过」")

    # 4) 清单
    consumed = sorted({s["row"] for s in specs})
    unreachable_pose_rows = []
    for r in range(n_rows):
        if r in consumed:
            continue
        facing_idx, pose_idx = divmod(r, 4)
        unreachable_pose_rows.append((r, facings[facing_idx] if facing_idx < len(facings) else "?%d" % facing_idx,
                                      poses[pose_idx] if pose_idx < len(poses) else "?%d" % pose_idx))
    print("\n== 答复：实际被取用的行 ==")
    print("被取用 %d／%d 行：%s" % (len(consumed), n_rows, consumed))
    print("未被取用 %d 行（按 row = facing_idx*4 + pose_idx 拆名）：" % len(unreachable_pose_rows))
    groups = {}
    for r, f, p in unreachable_pose_rows:
        groups.setdefault(p, []).append("%d(%s)" % (r, f))
    for p in (poses or ["idle", "walk", "attack", "die"]):
        if p in groups:
            print("  %-6s：%s" % (p, " ".join(sorted(groups[p], key=lambda x: int(x.split("(")[0])))))
    print("\n结构性原因（逐条带出处）：")
    n_diag = sum(1 for r, f, p in unreachable_pose_rows if f.endswith("right") and f != "right")
    print("  1) 运行时代码只能产出 %d 个朝向桶（%s，出处 `player.gd:620-625`），网格有 %d 个 ⇒ 未被取用的行里 %d 行属斜向（downright/upright），无任何取格路径。"
          % (len(producible), "/".join('"%s"' % x for x in producible), len(facings) or 5, n_diag))
    print("  2) idle／attack／die 在 `player.gd` 里与朝向无关（单一动画名，不带朝向分支）⇒ 各朝向的这三类行只能落到 row 0/2/3。")
    print("  3) left 侧靠 `sprite.flip_h`（%s）纯翻转，不出表也不取新行。" % (flips[0] if flips else "无落点"))
    print("  4) 行号常量与 specs 平账：在册 %d 个常量，specs 用 %d 条，差集 %s。"
          % (len(row_consts), len(specs), sorted({v[0] for v in row_consts.values()} ^ {s["row"] for s in specs}) or "平"))
    const_rows = {v[0] for v in row_consts.values()}
    spec_rows = {s["row"] for s in specs}
    unused = sorted(const_rows - spec_rows)
    ghost = sorted(spec_rows - const_rows)
    if unused:
        FAILS.append("在册行号常量未被 specs 取用：%s ⇒ ⛔ 默默缩集（清单仍会把它算进「未取用」，但那可能是接线漏了而不是有意不取）"
                     % unused)
    if ghost:
        FAILS.append("specs 用了未登记为常量的行号：%s" % ghost)
    if len(spec_rows) != len(specs):
        FAILS.append("两条动画指向同一行：%s ⇒ 行消费清单不唯一"
                     % sorted({r for r in spec_rows if sum(1 for s in specs if s["row"] == r) > 1}))

    if FAILS:
        print("\n== 审计失效项（本件红，清单⛔ 当已答）==")
        for f in FAILS:
            print("  闸失效[%s] %s" % ("G", f))
        print("结论：**审计失效 —— 本轮未对行消费作出有效判定**（退出码 2）")
        return 2
    print("\n结论：**清单有效** ｜ 被取用 %d 行 ／ 未被取用 %d 行" % (len(consumed), n_rows - len(consumed)))
    if "--json" in sys.argv:
        print(json.dumps({"consumed": consumed, "specs": specs, "facings": producible,
                          "played": sorted(plays), "flips": flips}, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
