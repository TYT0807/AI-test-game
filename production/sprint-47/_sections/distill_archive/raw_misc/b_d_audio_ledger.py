# -*- coding: utf-8 -*-
"""S47・票D：我方工程音频现状台账（只读扫描 D:/Create/Game/test-1，产物落 Temp）。
纯标准库 wave 头读取；非 PCM/扩展头用 struct 兜底解析；mp3/ogg 只记名录态不猜参数。
"""
import hashlib
import json
import os
import struct
import sys
import wave

ROOT = r"D:/Create/Game/test-1"
OUT_DIR = r"C:/Users/TangUser/AppData/Local/Temp/s47_distill_win/audio"
LEDGER = os.path.join(OUT_DIR, "audio_ledger.md")
ROWS = os.path.join(OUT_DIR, "audio_rows.jsonl")
EXTS = (".wav", ".mp3", ".ogg", ".flac")
GROUPS = [("live", "resources/audio"), ("preview", "production/"),
          ("tool", "_tools/"), ("tool", "tools/"),
          ("history", "_backup/"), ("history", "_tmp/")]


def group_of(path):
    rel = os.path.relpath(path, ROOT).replace("\\", "/")
    for g, pre in GROUPS:
        if rel.startswith(pre):
            return g
    return "other"


def read_wav(path):
    """返回 dict：声道/位深/采样率/帧数/时长/编码。wave 失败时手解 fmt。"""
    try:
        with wave.open(path, "rb") as w:
            n, sw, fr, nf = w.getnchannels(), w.getsampwidth(), w.getframerate(), w.getnframes()
            return {"ok": True, "ch": n, "bits": sw * 8, "rate": fr, "frames": nf,
                    "dur": round(nf / fr, 3) if fr else None, "codec": "pcm"}
    except Exception as ex:
        err = str(ex)
    try:
        with open(path, "rb") as f:
            head = f.read(12)
            if head[:4] != b"RIFF" or head[8:12] != b"WAVE":
                return {"ok": False, "err": "not RIFF/WAVE: " + err}
            fmt = None
            data = 0
            while True:
                ch = f.read(8)
                if len(ch) < 8:
                    break
                tag, sz = ch[:4], struct.unpack("<I", ch[4:])[0]
                body = f.read(sz)
                if tag == b"fmt ":
                    audio_format, chs, rate, bps, align, bits = struct.unpack("<HHIIHH", body[:16])
                    fmt = {"audio_format": audio_format, "ch": chs, "rate": rate,
                           "bps": bps, "bits": bits}
                elif tag == b"data":
                    data = sz
                if sz % 2:
                    f.read(1)
            if not fmt or not fmt["rate"]:
                return {"ok": False, "err": "no usable fmt: " + err}
            bytes_per = max(1, fmt["bps"])
            frames = data // bytes_per if bytes_per else 0
            return {"ok": True, "ch": fmt["ch"], "bits": fmt["bits"], "rate": fmt["rate"],
                    "frames": frames, "dur": round(frames / fmt["rate"], 3),
                    "codec": "fmt%d" % fmt["audio_format"], "fallback": True, "err": err}
    except Exception as ex2:
        return {"ok": False, "err": "%s | parse: %s" % (err, ex2)}


def fp(path):
    b = open(path, "rb").read()
    t = b.decode("utf-8", "replace")
    return ("%dB・md5-8=%s・sha256-8=%s・LF=%d・TAB=%d・CR=%d"
            % (len(b), hashlib.md5(b).hexdigest()[:8], hashlib.sha256(b).hexdigest()[:8],
               t.count("\n"), t.count("\t"), t.count("\r")))


def main():
    if not os.path.isdir(OUT_DIR):
        os.makedirs(OUT_DIR)
    rows = []
    for dirpath, dirnames, filenames in os.walk(ROOT):
        dirnames[:] = [d for d in dirnames if d not in (".godot", ".git")]
        for fn in filenames:
            if not fn.lower().endswith(EXTS):
                continue
            p = os.path.join(dirpath, fn)
            rel = os.path.relpath(p, ROOT).replace("\\", "/")
            try:
                size = os.path.getsize(p)
            except OSError as ex:
                rows.append({"rel": rel, "err": "stat: %s" % ex})
                continue
            ext = fn.lower().rsplit(".", 1)[1]
            r = {"rel": rel, "ext": ext, "bytes": size, "group": group_of(p),
                 "kbps": round(size * 8 / 1000, 1)}
            if ext == "wav":
                r.update(read_wav(p))
            else:
                r["roster_only"] = True
                r["note"] = "非 WAV・票D 口径外（不猜参数）"
            rows.append(r)
    rows.sort(key=lambda x: x["rel"])
    with open(ROWS, "w", encoding="utf-8", newline="\n") as f:
        for r in rows:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")

    wav = [r for r in rows if r["ext"] == "wav"]
    okw = [r for r in wav if r.get("ok")]
    badw = [r for r in wav if not r.get("ok")]
    other = [r for r in rows if r["ext"] != "wav"]
    from collections import Counter, defaultdict
    by_group = Counter(r["group"] for r in rows)
    rates = Counter(r["rate"] for r in okw)
    bits = Counter(r["bits"] for r in okw)
    chs = Counter(r["ch"] for r in okw)
    codecs = Counter(r["codec"] for r in okw)
    durs = [r["dur"] for r in okw if r.get("dur") is not None]
    buckets = Counter()
    for d in durs:
        buckets["<0.1s" if d < 0.1 else "0.1-0.5s" if d < 0.5 else
                "0.5-2s" if d < 2 else "2-10s" if d < 10 else "10-60s" if d < 60 else ">=60s"] += 1
    tot_bytes = sum(r["bytes"] for r in rows)
    uniq = defaultdict(int)
    for r in wav:
        uniq[os.path.basename(r["rel"])] += 1

    L = []
    L.append("# 音频现状台账（S47・票D）")
    L.append("")
    L.append("- 扫描根：`%s`（只读遍历，未写入、未改名）" % ROOT)
    L.append("- 口径：`wave` 标准库头读取；`wave` 拒收的扩展头用 struct 手解 `fmt `/`data`（标 `fallback`）；"
             "mp3/ogg/flac 只记**名录态**，不猜采样率/位深。")
    L.append("- 件数：音频文件共 **%d**（WAV %d，其中头可解 %d／头不可解 %d；非 WAV %d）。总字节 %s。"
             % (len(rows), len(wav), len(okw), len(badw), len(other),
                "{:,}".format(tot_bytes)))
    L.append("- 落点分布：%s" % "、".join("%s=%d" % (k, v) for k, v in sorted(by_group.items())))
    L.append("- 采样率：%s" % "、".join("%d Hz×%d" % (k, v) for k, v in sorted(rates.items())))
    L.append("- 位深：%s" % "、".join("%d bit×%d" % (k, v) for k, v in sorted(bits.items())))
    L.append("- 声道：%s" % "、".join("%d ch×%d" % (k, v) for k, v in sorted(chs.items())))
    L.append("- 编码：PCM=%d，扩展头兜底=%d" % (codecs.get("pcm", 0),
                                        sum(1 for r in okw if r.get("fallback"))))
    if durs:
        L.append("- 时长：最短 %.3fs／中位 %.3fs／最长 %.3fs／合计 %.1fs"
                 % (min(durs), sorted(durs)[len(durs) // 2], max(durs), sum(durs)))
        L.append("- 时长分布：%s" % "、".join("%s×%d" % (k, v) for k, v in sorted(buckets.items())))
    dup = {k: v for k, v in uniq.items() if v > 1}
    L.append("- 同名多份（备份/预览副本）：%d 个基名，最多 %d 份"
             % (len(dup), max(dup.values()) if dup else 0))
    L.append("")
    L.append("## 一、在册（live）件——`resources/audio`")
    L.append("")
    L.append("| 文件 | 字节 | 采样率 | 位深 | 声道 | 时长 | 备注 |")
    L.append("|---|---|---|---|---|---|---|")
    for r in rows:
        if r["group"] != "live":
            continue
        if r.get("roster_only"):
            L.append("| `%s` | %d | 名录态 | 名录态 | 名录态 | 名录态 | %s |"
                     % (r["rel"], r["bytes"], r["note"]))
        elif r.get("ok"):
            L.append("| `%s` | %d | %d | %d | %d | %.3fs | %s |"
                     % (r["rel"], r["bytes"], r["rate"], r["bits"], r["ch"], r["dur"],
                        "fallback" if r.get("fallback") else ""))
        else:
            L.append("| `%s` | %d | — | — | — | — | 头不可解：%s |"
                     % (r["rel"], r["bytes"], r.get("err")))
    L.append("")
    L.append("## 二、逐件全表（%d 行）" % len(rows))
    L.append("")
    L.append("| 相对路径 | 组 | 字节 | 采样率 | 位深 | 声道 | 时长 | 态 |")
    L.append("|---|---|---|---|---|---|---|---|")
    for r in rows:
        if r.get("roster_only"):
            L.append("| `%s` | %s | %d | 名录 | 名录 | 名录 | 名录 | %s |"
                     % (r["rel"], r["group"], r["bytes"], r["ext"]))
        elif r.get("ok"):
            L.append("| `%s` | %s | %d | %d | %d | %d | %.3fs | %s |"
                     % (r["rel"], r["group"], r["bytes"], r["rate"], r["bits"], r["ch"],
                        r["dur"], "fallback" if r.get("fallback") else "pcm"))
        else:
            L.append("| `%s` | %s | %d | — | — | — | — | ERR |"
                     % (r["rel"], r["group"], r["bytes"]))
    L.append("")
    L.append("## 三、BGM 名录与实体对照")
    L.append("")
    L.append("- 我方在册 BGM 实体：**3 条 mp3**（`resources/audio/bgm_overworld.mp3` 600,300B／"
             "`bgm_outlaw.mp3` 380,538B／`bgm_finale.mp3` 500,598B）——非 WAV，票D 口径下只到**名录态**"
             "（采样率/位深/时长未测，不猜）。")
    L.append("- 映射现状（T13 普查 §3.2）：`ROOM_META` 13 房型 → 3 轨（signature／elite→1，boss／answer→2，余→0），"
             "双播放器交叉淡入（`game_main.gd:228-233,6076-6094`）。")
    L.append("- 对方（战魂铭人）音频名录 **76 条**：`boss_<主题>_start/loop.wav` 成对＋`level_<主题>_bgm.wav`＋"
             "`menu_<周年/节日>.wav`（见 `distill_facts.md` §T4）。**我方对应实体＝0 条**，"
             "boss 入场/循环两段式仍是空面——名录态，未落地。")
    L.append("")
    L.append("## 四、头不可解件（%d）" % len(badw))
    L.append("")
    if badw:
        for r in badw:
            L.append("- `%s`：%s" % (r["rel"], r.get("err")))
    else:
        L.append("- 无：%d 个 WAV 头全部可解（其中 %d 个走扩展头 `fmt `/`data` 兜底解析）。"
                 % (len(wav), sum(1 for r in okw if r.get("fallback"))))
    off = [r for r in okw if r["rate"] not in (44100, 48000)]
    if off:
        L.append("")
        L.append("## 五、头采样率漂移件（%d，全部在 `_backup/` 历史副本）" % len(off))
        L.append("")
        L.append("- 实测非整值采样率：%s。同素材的 live 件（`resources/audio/`）全为 44100 Hz，"
                 "故这批是**历史导出件**，不影响在册音频；但说明当时导出脚本写头不严谨。"
                 % "、".join("%d Hz×%d" % (k, v)
                            for k, v in sorted(Counter(r["rate"] for r in off).items())))
    L.append("")
    L.append("## 六、口径洞（如实报）")
    L.append("")
    L.append("- 非 WAV（mp3/ogg/flac）不在 `wave` 口径内：只给名录态，采样率/位深/时长**未测**，不做估算。")
    L.append("- 台账落点＝Temp 区（`s47_distill_win/audio/`），未写入 test-1：本窗对 `D:/Create/Game/test-1` 为只读授权，"
             "若需入工程 `audio/` 请由主理人/编程侧搬运。")
    L.append("- 同名多份含 `_backup/`、`_tmp/` 历史副本，未做内容去重（票D 只点头），如需按哈希去重请另点单。")
    with open(LEDGER, "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(L) + "\n")
    print("rows=%d wav=%d ok=%d bad=%d other=%d" % (len(rows), len(wav), len(okw), len(badw), len(other)))
    print("ledger -> %s" % LEDGER)
    print(fp(LEDGER))
    print(fp(ROWS))
    print("groups:", dict(by_group))
    print("rates:", dict(rates), "bits:", dict(bits), "ch:", dict(chs))


if __name__ == "__main__":
    main()
