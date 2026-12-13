#!/usr/bin/env bash
# _tools/s45v6_gate_v9.sh・§八十七 三 约束 7・V9 门控全套（AGENTS §3 门禁七件套）
# 只读跑引擎・⛔ 落代码・⛔ 动 resources/・⛔ 刷 production/sprint-21/SPR21-FROZEN.md5（只 md5sum -c 对账・如实报 FAILED 面）
# 本批改动面＝只新增 production/sprint-45/scene/cellar_bg_p2_v1.png（在架件 cellar_bg.png 未动）・⛔ .gd 未动
set -u
GODOT="D:/SteamLibrary/steamapps/common/Godot Engine/godot.windows.opt.tools.64.exe"
PROJ="D:/Create/Game/test-1"
OUT="$PROJ/_tools"
ISO="/c/Users/TangUser/AppData/Roaming/Godot/app_userdata/test_1"
cd "$PROJ" || exit 9
echo "V9|begin=$(date +%H:%M:%S)|godot=$(basename "$GODOT")|quit_after=3200"

run_one() {
  local NAME="$1"; shift
  rm -f "$ISO"/_smoke_*.cfg*
  env SMOKE=1 "$@" "$GODOT" --headless --path "$PROJ" --quit-after 3200 > "$OUT/$NAME.log" 2>&1
  local RC=$?
  local ERR OKF SER
  ERR=$(grep -a -c '\[ERR\]' "$OUT/$NAME.log")
  OKF=$(grep -a -c 'ok=false' "$OUT/$NAME.log")
  SER=$(grep -a -c 'SCRIPT ERROR\|Parse Error' "$OUT/$NAME.log")
  echo "V9|$NAME|rc=$RC|md5_8=$(md5sum "$OUT/$NAME.log" | cut -c1-8)|bytes=$(stat -c %s "$OUT/$NAME.log")|ERR=$ERR|ok_false=$OKF|script_err=$SER"
  grep -a -E 'validate problems|\[SMOKE-[A-Z0-9_-]+\] done' "$OUT/$NAME.log" | tr -d '\r' | sed 's/^/V9|  /'
}

echo "###### 件1/2/3/6 ＝ 一支跑齐全部探针面 ######"
run_one s45v6_G1 SMOKE_FACING8=1 SMOKE_CAL_THEME=1 SMOKE_OATH_GRANT=1 SMOKE_PURIFY_COST=1 SMOKE_START_BUFFER=1 SMOKE_S32_SHRINE=1

echo "###### 件5 ＝ E1 三档（钉种子・对 SPR32 §5.4 逐字） ######"
for S in 12345 777 42; do
  run_one "s45v6_G4_$S" SMOKE_META_FINGERPRINT=1 "SMOKE_SEED=$S"
done
python _tools/spr38_fp_vs_5_4.py --dir "$OUT" --prefix s45v6_G4_ 2>&1 | tail -14
python - <<'PY'
import io, os, re
d = "_tools"
rows = {}
for s in ("12345", "777", "42"):
    line = ""
    p = os.path.join(d, "s45v6_G4_%s.log" % s)
    for l in io.open(p, encoding="utf-8", errors="replace"):
        if "[SMOKE-META] fingerprint" in l:
            line = l.strip(); break
    rows[s] = line
for s in rows:
    print("V9|E1_seed_effect|seed=%s|def=\"[SMOKE-META] fingerprint 行首个命中・逐字\"|%s" % (s, rows[s][:190]))
print("V9|E1_seed_effect|distinct=%d（判据＝三档互不相同・distinct=3）" % len(set(v for v in rows.values() if v)))
PY

echo "###### 件4 ＝ churn（钉 SMOKE_SEED=12345・白名单断言行・⛔ 整行逐字比） ######"
run_one s45v6_churn_a SMOKE_META_FINGERPRINT=1 SMOKE_SEED=12345
python - <<'PY'
import io, os, re
# 正则逐字取自已转正件 _tools/spr40_b/s20_churn_whitelist_verify.py（白名单口径・⛔ 自创）
PROBE = re.compile(r"\[(SMOKE|S38|S41|VH|MG|SW)")
AST = re.compile(r"done checked=|validate problems=|\[S38-A1\]|\[S38-K1\]|VH10 ok|SCRIPT ERROR|Could not resolve|\[S41-W1\]")
JIT = re.compile(r"(shots=|window=|moving_window=|blocks=|released=|a2_changes=|step_plays=|walk_ticks=|moving_ticks=|hz_walk=|hz_moving=|gap=|frame=)\S+")


def asrt(p):
    out = []
    for l in io.open(p, encoding="utf-8", errors="replace"):
        l = l.strip()
        if PROBE.search(l) and AST.search(l):
            out.append(JIT.sub(lambda m: m.group(1) + "<mask>", l))
    return out


pairs = [("本批同码自比 s45v6_G4_12345 vs s45v6_churn_a", "_tools/s45v6_G4_12345.log", "_tools/s45v6_churn_a.log"),
         ("对上一批 s45v5_G4_12345 vs 本批 s45v6_G4_12345", "_tools/s45v5_G4_12345.log", "_tools/s45v6_G4_12345.log")]
for tag, a, b in pairs:
    if not (os.path.exists(a) and os.path.exists(b)):
        print("V9|churn|%s|UNEXECUTED|缺件 %s/%s" % (tag, os.path.exists(a), os.path.exists(b))); continue
    A, B = asrt(a), asrt(b)
    ps, qs = set(A), set(B)
    added, removed = sorted(qs - ps), sorted(ps - qs)
    print("V9|churn|%s|def=\"只比白名单断言行・抖动族字段级掩除・⛔ 整行 cmp\"|lines_a=%d|lines_b=%d|added=%d|removed=%d" % (tag, len(A), len(B), len(added), len(removed)))
    for x in added[:8]:
        print("V9|churn|  +%s" % x[:168])
    for x in removed[:8]:
        print("V9|churn|  -%s" % x[:168])
PY

echo "###### 件7 ＝ 冻结状态如实报（⛔ 刷表・只 -c 对账） ######"
md5sum -c production/sprint-21/SPR21-FROZEN.md5 > "$OUT/s45v6_frozen_check.txt" 2>&1
echo "V9|frozen|real_rc=$?|OK=$(grep -a -c ': OK$' "$OUT/s45v6_frozen_check.txt")|FAILED=$(grep -a -c 'FAILED$' "$OUT/s45v6_frozen_check.txt")"
grep -a "FAILED$" "$OUT/s45v6_frozen_check.txt" | head -8 | sed 's/^/V9|frozen|! /'
echo "V9|end=$(date +%H:%M:%S)|cmd=bash _tools/s45v6_gate_v9.sh|cwd=$PROJ|env=SMOKE=1＋各探针开关（逐 run 见上）"
