# SPR99・主理人令・票2 hero128 图集 v3 接线（assets＋探针口径）・编程侧 v1（主理人・12-25）

- 令源＝SPR99 票6 判收 PASS（`SPR99_主理人核验_票6判收_终版图集v3_v1.md`）＋票2/票3 裁定（案 A 6 列×8 行）。
- **排程**：票1b（bg 采样 LINEAR＋mipmap）之后接本票；⛔ 并趟。
- 来料（现读钉）：`_tools/spr42_gemini_inbox/ailine/s99_hero_frames/r5_build/hero128_atlas_v3.png` **2d96e35f**（120,211B・768×1024 RGBA）；`hero128_atlas_v3.json` a752b5b4（status FINAL_v3）。回退路径＝`_tools/spr42_gemini_inbox/ailine/s99_hero_frames/hero128_atlas_PRE_ce6f7409.png`（ce6f7409・85,459B）。
- 现读基：`resources/texture/hero128_atlas.png` ce6f7409（+ `.import` 在 git）；`scripts/assets.gd` 95f77c18；`scripts/game_main.gd` 2eb226f3（票1 后）。

## A・图集置换（`resources/`）

- 逐字节 copy v3 → `resources/texture/hero128_atlas.png`（md5 须 **2d96e35f**）＋`--import` 重生边车（`.import` 参数不变）；⛔ 动其它资源。

## B・`scripts/assets.gd`（语义照此・名可自定）

- `HERO_ATLAS_ROW` 增 `"hurt": {"_": 6}`、`"dash": {"_": 7}`（walk 朝向映射照旧）。
- `HERO_ATLAS_SPREAD_ROWS` → `[0, 1, 2, 3, 4, 5, 6, 7]`（🔴 **idle 行 0 也须加**：新 idle c0..c3 四 region 互异）。
- 新图集槽表（有图集时 `hero_frames()` 注册 **6 族 × 5 朝向＝30 槽**）：idle 4 帧 @3.0 loop／walk 6 帧 @**18.0** loop／attack 4 @12.0 不循环／die 4 @6.0 不循环／hurt 4 @12.0 不循环／dash 4 @16.0 不循环。
  - walk 6@18 = 0.3333s＝步声周期照旧（`_walk_cycle_len()` 自动跟）。
- 🔴 **占位页回退路径原样不动**：`HERO_FAMS`（4 族）／`HERO_ROWS`=20／`HERO_COLS`／`_hero_placeholder_tex()`／`_hero_disp()`／`HERO_CELL` 均 ⛔ 碰；无图集时仍出 20 槽（⛔ 扩 30 页）。⇒ 有图集 30 槽、无图集 20 槽＝有意不对称（回退路径只保证不崩）。
- ⛔ 动 `player.gd`（hurt/dash 播放＝票3 另票）；⛔ 改数值／机制／rng／其它脚本。

## C・`scripts/game_main.gd` 两探针口径（主窗改断言裁定・逐条）

**hero-atlas（`_smoke_hero_atlas_probe`）**
- `fams` → 6 族（idle/walk/attack/die/hurt/dash）。
- S1：尺寸 512×768 → **768×1024**。
- S2：70 帧 → **130 帧**（5 朝向 × 26）。
- S3：真 15／静 5／20 → **真 30／静 0／30**（idle 4 帧四 region 互异 → 转真逐帧；静帧槽归零）。
- S4：`_HA_REAL_SLOTS`＝30 槽全列（写死・⛔ 从表反推）；`_HA_STATIC_SLOTS := []`。
- S5 尺自检：旧「同图对照物 idle_down c0/c1 同 region」已不成立 ⇒ 改写为合成同 region 对照 vs `walk_right` c0/c1 异 region（一真一假活体对照，写法自定）。
- `_HA_DECLARED`＝5 不动。

**facing8（`_smoke_facing8_probe`）**
- B1：槽 20 → **30**；帧数 idle 4／walk 6／attack 4／die 4／hurt 4／dash 4；左三向零槽照旧。
- B2：fps／loop — idle 3.0 loop／walk **18.0** loop／attack 12.0 不循环／die 6.0 不循环／hurt 12.0 不循环／dash 16.0 不循环。
- B3：walk 周期 `4.0/12.0` → `6.0/18.0`（数值同 0.3333）；attack 4/12 照旧。
- C3-b：6 族 → **130 帧**；越界闸 `cr.x>3 或 cr.y>5` → `cr.x>5 或 cr.y>7`；r3/r4 用格两两不同照旧。
- 🔴 `f8_fams`（4 族・占位页口径）与 hero_frames 新 6 族别混用：占位页三腿（C1 128×640／C2b 四族首帧／C3-a 70 对）一字不动。`F8_DECLARED` 21 不动。
- ⛔ 改判据凑绿；别处连带破（STANCE／AUDIO 步声周期等）报主窗裁，⛔ 自改。

## D・验收

- ENVBASE：E1 `a67ff557` 不漂・validate problems=0・`^[ERR]`=0・ok=false=0・done 11 段。
- `[SMOKE-HERO-ATLAS] done checked=5 declared=5 failed=0 real=30 static=0 degenerate=0 static_names=`（空）。
- `[SMOKE-FACING8]` 绿（B1/B2/B3/C3-b 新值）。
- 交：`assets.gd`／`game_main.gd`／`hero128_atlas.png` 新面号＋简报（票2・面号同一次 md5）→ 主窗判收 → 冻结表；⛔ commit／push／刷冻。
- 额度⑲：起窗次数上限＝0（全 headless）；返工额度＝2。

## 备注（票3 预告・⛔ 本票做）

- 票3＝`player.gd` 播放 hurt／dash（受伤播 hurt・`_dash_t>0` 播 dash；⛔ 切走未挥完的 attack＝STANCE 探针 `_sp_leaks` 会咬）。
