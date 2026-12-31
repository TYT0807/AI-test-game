# SPR102・主理人令・票1 场景融洽 round2 实施（Q1–Q4）・编程侧（重建）v1（主理人・12-31）

- 令源＝S102 票面判收（`SPR102_主理人核验_票面判收_场景融洽round2_v1.md`）＋美术审查窗票面（`7ce98df5`）。
- 现读基：HEAD `b501ba6`；冻结表六十取 `d4764a75`（39/39）；`assets.gd` c29b519c／`game_main.gd` 0c0382b2／`game_state.gd` 15020507／`player.gd` ea395f0a／`boss.gd` f885646b／`slug.gd` 82dca3fe／`weapons.gd` 9cefd69c；`project.godot` eed0440a 未动。
- **四案全采（Q1+Q2+Q3+Q4 同票落）**，判据与风险条款逐条引票面 §二：
  1. **Q1 瓦片素格三分化**：`resources/texture/瓦片.png` 子格 (1,1) 底色 (105,100,89)→**(88,82,74)**；子格 (1,2) 底色 (105,100,89)→**(117,114,106)**（皆盘内已有色）；只动这两子格底色像素，其余 14 格 bit 不变，盘不透明色仍 19。
  2. **Q2 floor bg 色相轮转**：8 枚 `resources/texture/bg/floor_*.png` HSV 逐像素改 H（S/V 不变）：magma **−22°**／silent **−10°**／vines **+2°**／vein **+12°**／swamp **+4°**／toxic **+11°**／pressure **+14°**／ice 0°（\(\pm1°\)）；尺寸/文件名不变；⛔ 重生（像素级 hue-shift）。
  3. **Q3**：`game_main.gd` `FLOOR_TINTS[3]` `Color(0.85,1.14,0.88)` → **`Color(1.04,1.04,1.06)`**（只此一档；⛔ 动其余 4 档）。
  4. **Q4**：`瓦片.png` 墙格 (3,2) → 横砌错缝砖纹（仅用现盘 4 色 {C/A/B/D}・⛔ 新色；只此一格）。
- ⛔ 动：墙 `darkened(0.3)`／地板 alpha 0.55／`BG_STEADY_A` 0.78／`LINEAR_WITH_MIPMAPS`／其它 tint／数值／rng／新功能。
- **验**：
  - ENVBASE：E1 `a67ff557` 不漂・problems=0（R7 带证豁免照在册）・done 11。
  - 静态判据（票面 §二）：Q1 素格三对 mean|ΔRGB| ≥8・其余 14 格 bit diff 0・盘不透明色 19；Q2 两两色相 ≥12°・每枚 luma |Δ|≤3%・std |Δ|≤2%；Q4 墙(3,2) 与 (0,1)/(0,2) luma corr ≤0.30、(3,2) 以外 15 格 bit 差 0。
  - **真窗 1 趟（≤60s・同 s101f 帧型）**→ 复测 §三 区间：墙(mask) luma∈[100,125]・墙 std∈[15,25]・地 luma∈[140,160]・墙−地 Δluma≥25・Δhue≥10°（两口径）・地 std ≤12（若 Q1 致 >12 ⇒ 按票面风险收半档 (1,1)→(99,94,83) 或回滚 Q1 并报）・地 sat ≤0.10・floor bg 两两 ≥12°・mask-ACF 中位 ≤14。⛔ 置顶／单实例 guard／沙箱 APPDATA／跑完即退。
- ⛔ commit／push／刷冻。额度⑲：真窗 ≤1 趟（≤60s）；返工 2。交：简报 `SPR102_简报_票1_场景融洽round2_编程侧_v1.md`（面号：game_main 新面＋瓦片.png／各 bg 面）→ 主窗判收 → 冻结表六十一取。
