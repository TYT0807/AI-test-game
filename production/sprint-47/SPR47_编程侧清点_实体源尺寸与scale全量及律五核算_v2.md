# SPR47 编程侧清点 · 实体源尺寸与 scale 全量 ＋ 律五核算（S47-A 交付③・路线丁）

- 出件：编程侧・刀号 `r272`・生成件 `_tools/sp46_quality/r272_entity_scale_census.py`・扫描时刻 2026-12-10 13:16:57
- 正典：§十（路线丁）・§12.2 裁定「敌人／NPC／拾取 scale 1.0→0.5 ＋ 源图重烘 ⇒ 世界尺寸 16→32 世界px（×2）」・⚠ §10.3 原文写的「2× 重烘」**已被主理人 13:1x 更正为 `A_new = 4 × A_old × s_cfg`**（s_cfg＝该件现 scale）・本件按更正后的公式出数・本表 ⛔ 覆写 §10.3（修订请另立并存）
- 版本：**v2**・v1（`ff86db0f`/7065B/LF82）系单行正则误解析（只捞到 8 条、scale 键 0 条）・已废但 ⛔ 删除（原样入册）・v2 改块解析＋双重闭合断言
- 本件性质：**只列不改**・⛔ 构成施工依据・⛔ 给重烘方案（帧表工坊／美术侧的活）・⛔ 动 `resources/**`（只读 IHDR）

## 〇、前置件身份（现扫）

| 件 | md5_8 / B / LF / CR |
|---|---|
| `production/sprint-47/SPR47_设计实稿_世界尺度换代与真点同轴_v1.md` | c4ad6ede / 30576 B / LF 295 / CR 0 |
| `production/sprint-47/SPR47_编程侧普查_合并清单_v2.md` | 11c0a873 / 1182202 B / LF 3164 / CR 0 |
| `scripts/data.gd` | ac37e52d / 48586 B / LF 835 / CR 0 |
| `scripts/assets.gd` | 0056ac94 / 27985 B / LF 670 / CR 0 |
| `scripts/slug.gd` | 5d16310a / 47659 B / LF 1218 / CR 0 |
| `scripts/boss.gd` | 0bab1e33 / 32927 B / LF 937 / CR 0 |
| `project.godot` | eed0440a / 1280 B / LF 52 / CR 0 |

## 一、逐件全量表（37 条・⛔ 抽样）

| # | 件 key | 中文名 | data.gd 行 | 源图（现扫路径） | A_old 源 texel | s_cfg 现 scale | 现世界px（A_old×s_cfg） | 现占格（÷16） | 倍率 4×s_cfg | **A_new 目标 texel**＝round(4×A_old×s_cfg) | 丁档世界px（A_new×0.5） | 需人判 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | `rusher` | 红虫 | :8 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 2 | `brute` | 黑甲虫 | :10 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 1.15 | 36.80×36.80 | 2.300 格高 | 4.6 | **147×147** | 73.50×73.50 | 是・倍率非整（4.6×）⇒ 目标取整破比例・round 位移 W-0.20／H-0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 3 | `spitter` | 紫酸虫 | :12 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 4 | `bomber` | 自爆虫 | :14 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 0.95 | 30.40×30.40 | 1.900 格高 | 3.8 | **122×122** | 61.00×61.00 | 是・倍率非整（3.8×）⇒ 目标取整破比例・round 位移 W+0.40／H+0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 5 | `elite` | 巨岩虫 | :16 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 1.5 | 48.00×48.00 | 3.000 格高 | 6 | **192×192** | 96.00×96.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 6 | `boss` | 巨岩虫之王 | :18 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 2.4 | 76.80×76.80 | 4.800 格高 | 9.6 | **307×307** | 153.50×153.50 | 是・倍率非整（9.6×）⇒ 目标取整破比例・round 位移 W-0.20／H-0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 7 | `splitter` | 分裂虫 | :20 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 1.1 | 35.20×35.20 | 2.200 格高 | 4.4 | **141×141** | 70.50×70.50 | 是・倍率非整（4.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 8 | `mini` | 幼体 | :22 | `resources/texture/wraithswarm.png（图集格）` | 32x32 | 0.6 | 19.20×19.20 | 1.200 格高 | 2.4 | **77×77** | 38.50×38.50 | 是・倍率非整（2.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 9 | `goblin` | 地精 | :26 | `resources/texture/monsters/goblin.png` | 32x32 | 0.95 | 30.40×30.40 | 1.900 格高 | 3.8 | **122×122** | 61.00×61.00 | 是・倍率非整（3.8×）⇒ 目标取整破比例・round 位移 W+0.40／H+0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 10 | `skeleton` | 骷髅兵 | :29 | `resources/texture/monsters/skeleton.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 11 | `zombie` | 腐尸 | :32 | `resources/texture/monsters/zombie.png` | 32x32 | 1.05 | 33.60×33.60 | 2.100 格高 | 4.2 | **134×134** | 67.00×67.00 | 是・倍率非整（4.2×）⇒ 目标取整破比例・round 位移 W-0.40／H-0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 12 | `orc` | 兽人 | :35 | `resources/texture/monsters/orc.png` | 32x32 | 1.1 | 35.20×35.20 | 2.200 格高 | 4.4 | **141×141** | 70.50×70.50 | 是・倍率非整（4.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 13 | `imp` | 小鬼 | :37 | `resources/texture/monsters/imp.png` | 32x32 | 0.85 | 27.20×27.20 | 1.700 格高 | 3.4 | **109×109** | 54.50×54.50 | 是・倍率非整（3.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 14 | `wraith` | 怨灵 | :40 | `resources/texture/monsters/wraith.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 15 | `flameskull` | 火骷髅 | :43 | `resources/texture/monsters/flameskull.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 16 | `faerie` | 妖精 | :46 | `resources/texture/monsters/faerie.png` | 32x32 | 0.8 | 25.60×25.60 | 1.600 格高 | 3.2 | **102×102** | 51.00×51.00 | 是・倍率非整（3.2×）⇒ 目标取整破比例・round 位移 W-0.40／H-0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 17 | `vampire` | 吸血鬼 | :48 | `resources/texture/monsters/vampire.png` | 32x32 | 1.05 | 33.60×33.60 | 2.100 格高 | 4.2 | **134×134** | 67.00×67.00 | 是・倍率非整（4.2×）⇒ 目标取整破比例・round 位移 W-0.40／H-0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 18 | `plant` | 食人花 | :51 | `resources/texture/monsters/plant.png` | 32x32 | 1.1 | 35.20×35.20 | 2.200 格高 | 4.4 | **141×141** | 70.50×70.50 | 是・倍率非整（4.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 19 | `mush` | 蘑菇人 | :54 | `resources/texture/monsters/mush.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 20 | `slime` | 史莱姆 | :57 | `resources/texture/monsters/slime.png` | 32x32 | 0.95 | 30.40×30.40 | 1.900 格高 | 3.8 | **122×122** | 61.00×61.00 | 是・倍率非整（3.8×）⇒ 目标取整破比例・round 位移 W+0.40／H+0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 21 | `wolf` | 狼 | :60 | `resources/texture/monsters/wolf.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 22 | `knight` | 盾骑士 | :65 | `resources/texture/monsters/knight.png` | 32x32 | 1.35 | 43.20×43.20 | 2.700 格高 | 5.4 | **173×173** | 86.50×86.50 | 是・倍率非整（5.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 23 | `ogre` | 食人魔 | :68 | `resources/texture/monsters/ogre.png` | 32x32 | 1.5 | 48.00×48.00 | 3.000 格高 | 6 | **192×192** | 96.00×96.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 24 | `minotaur` | 牛头人 | :71 | `resources/texture/monsters/minotaur.png` | 32x32 | 1.45 | 46.40×46.40 | 2.900 格高 | 5.8 | **186×186** | 93.00×93.00 | 是・倍率非整（5.8×）⇒ 目标取整破比例・round 位移 W+0.40／H+0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 25 | `beholder` | 眼魔 | :74 | `resources/texture/monsters/beholder.png` | 32x32 | 1.28 | 40.96×40.96 | 2.560 格高 | 5.12 | **164×164** | 82.00×82.00 | 是・倍率非整（5.12×）⇒ 目标取整破比例・round 位移 W+0.16／H+0.16 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 26 | `skeleton_king` | 骷髅王 | :79 | `resources/texture/monsters/skeleton_king.png` | 32x32 | 2.0 | 64.00×64.00 | 4.000 格高 | 8 | **256×256** | 128.00×128.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 27 | `demon` | 炎魔 | :81 | `resources/texture/monsters/demon.png` | 32x32 | 2.1 | 67.20×67.20 | 4.200 格高 | 8.4 | **269×269** | 134.50×134.50 | 是・倍率非整（8.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 28 | `dragon` | 黑龙 | :83 | `resources/texture/monsters/dragon.png` | 32x32 | 2.3 | 73.60×73.60 | 4.600 格高 | 9.2 | **294×294** | 147.00×147.00 | 是・倍率非整（9.2×）⇒ 目标取整破比例・round 位移 W-0.40／H-0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 29 | `echo` | 回响 | :85 | `resources/texture/monsters/shadow.png` | 20x8 | 1.0 | 20.00×8.00 | 0.500 格高 | 4 | **80×32** | 40.00×16.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 30 | `jie_shou` | 借寿鬼 | :87 | `resources/texture/monsters/wraith.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 31 | `xiang_hui` | 香灰童 | :88 | `resources/texture/monsters/skeleton.png` | 32x32 | 0.9 | 28.80×28.80 | 1.800 格高 | 3.6 | **115×115** | 57.50×57.50 | 是・倍率非整（3.6×）⇒ 目标取整破比例・round 位移 W-0.20／H-0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 32 | `dou_zhai` | 斗债鬼 | :92 | `resources/texture/monsters/imp.png` | 32x32 | 0.95 | 30.40×30.40 | 1.900 格高 | 3.8 | **122×122** | 61.00×61.00 | 是・倍率非整（3.8×）⇒ 目标取整破比例・round 位移 W+0.40／H+0.40 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 33 | `tun_sheng` | 吞声鬼 | :96 | `resources/texture/monsters/wraith.png` | 32x32 | 1.0 | 32.00×32.00 | 2.000 格高 | 4 | **128×128** | 64.00×64.00 | 是・scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 34 | `hui_jin` | 灰烬匠 | :100 | `resources/texture/monsters/knight.png` | 32x32 | 1.1 | 35.20×35.20 | 2.200 格高 | 4.4 | **141×141** | 70.50×70.50 | 是・倍率非整（4.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 35 | `jing_tong` | 镜童 | :105 | `resources/texture/monsters/shadow.png` | 20x8 | 0.9 | 18.00×7.20 | 0.450 格高 | 3.6 | **72×29** | 36.00×14.50 | 是・倍率非整（3.6×）⇒ 目标取整破比例・round 位移 W-0.00／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 36 | `fu_dai` | 负袋鬼 | :110 | `resources/texture/monsters/zombie.png` | 32x32 | 1.15 | 36.80×36.80 | 2.300 格高 | 4.6 | **147×147** | 73.50×73.50 | 是・倍率非整（4.6×）⇒ 目标取整破比例・round 位移 W-0.20／H-0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |
| 37 | `man_lei` | 蔓傀 | :114 | `resources/texture/monsters/plant.png` | 32x32 | 1.1 | 35.20×35.20 | 2.200 格高 | 4.4 | **141×141** | 70.50×70.50 | 是・倍率非整（4.4×）⇒ 目标取整破比例・round 位移 W+0.20／H+0.20 texel／scale 落 **self** ⇒ 受击框随 0.5 一起缩（承 r270b `CS|SELF-SCALE-WARN`）／内容高折扣未测（敌侧无主角那个 83/128 目视数）・需工坊目视 |

## 二、硬编码 `scale =` 的码行（不吃 data.gd cfg 的件・全量 25 行）

| 文件:行 | 原句 |
|---|---|
| `scripts/boss.gd:137` | `scale = Vector2(2, 2)` |
| `scripts/bullet.gd:76` | `s.scale = Vector2.ONE * 0.9` |
| `scripts/explosion.gd:22` | `sprite.scale = Vector2.ONE * scale_f` |
| `scripts/game_main.gd:5448` | `mark.scale = Vector2(0.35, 0.35)` |
| `scripts/game_main.gd:5818` | `ex.scale = Vector2.ONE * (radius / 20.0)` |
| `scripts/hud.gd:921` | `_combo.scale = Vector2(1.25, 1.25)` |
| `scripts/pickup.gd:52` | `_sprite.scale = Vector2(1.4, 1.4)` |
| `scripts/pickup.gd:59` | `_sprite.scale = Vector2(1.3, 1.3)` |
| `scripts/pickup.gd:70` | `_sprite.scale = Vector2(1.1, 1.1)` |
| `scripts/pickup.gd:80` | `_sprite.scale = Vector2(0.6, 0.6)` |
| `scripts/pickup.gd:89` | `_sprite.scale = Vector2(0.75, 0.75)` |
| `scripts/player.gd:267` | `sprite.scale = Vector2(_hero_scale(), _hero_scale())` |
| `scripts/player.gd:1641` | `s.scale = Vector2(1.1, 1.1)` |
| `scripts/secret_wall.gd:23` | `_sprite.scale = Vector2(1.5, 1.0)` |
| `scripts/shop_stand.gd:40` | `_icon.scale = Vector2.ONE` |
| `scripts/slug.gd:161` | `scale = Vector2.ONE` |
| `scripts/slug.gd:182` | `scale = Vector2.ONE * float(_cfg["scale"])` |
| `scripts/slug.gd:229` | `scale = Vector2.ONE * float(_cfg["scale"])` |
| `scripts/slug.gd:249` | `ic.scale = Vector2(0.7, 0.7)` |
| `scripts/slug.gd:387` | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| `scripts/slug.gd:442` | `_shadow.scale = Vector2.ONE * (1.0 + sin(_bob * 6.0) * 0.04)` |
| `scripts/slug.gd:1108` | `sprite.scale = Vector2(0.8, 1.0)` |
| `scripts/slug.gd:1110` | `sprite.scale = Vector2(1.0, 0.8)` |
| `scripts/slug.gd:1115` | `sprite.scale = Vector2.ONE)` |
| `scripts/toxic_cloud.gd:39` | `s.scale = Vector2(0.28, 0.28) * (0.8 + i * 0.12)` |

## 三、律五在丁档的算术后果

- 丁档 `ZOOM = T / 0.5 = 2T`（主角 scale 0.5）・同轴条件＝任一实体 `scale × ZOOM` 结果＝每 texel 物理px 数（＝T）⇒ **实体 scale 必须恒 0.5**・与件种无关；
- 现扫 `data.gd` 的 scale 取值域 **17 种**（0.6・0.8・0.85・0.9・0.95・1.0・1.05・1.1・1.15・1.28・1.35・1.45・1.5・2.0・2.1・2.3・2.4）・其中 ≠1.0 的件 **27**・⇒ 现形态下 720p／1080p／1440p／4K 四档 ⛔ 能同时同轴；
- 出路（§10.3 已写）・**scale 统一收 0.5・尺寸差搬进 texel**・逐件倍率＝`4 × s_cfg`（主理人 13:1x 更正・⛔ 我定规格）・本件 §一 的「A_new 目标 texel」列即逐件算好的尺寸（供工坊对账）；
- ⚠ 敌 scale 落 **self 本体**（`slug.gd:161/182/229`・`boss.gd:137`）・主角落 **sprite 子节点**（`player.gd:267`）⇒ 同一档换代会「主角只视觉变、敌人连碰撞一起变」・受击框是否随 0.5 缩小属需人判（承 r270b `CS|SELF-SCALE-WARN`・r274 第 272 行附近）；
- 对照：主角现网内容高 20.75 世界px／丁档 41.5 世界px（2.59 格）・若敌件按 `A_new＝4×A_old×s_cfg` 重烘＋scale 0.5・则丁档世界px **恰＝现世界px ×2**（见本表 §一 两列逐件对读）・**主角:敌人 占屏比随之保持**（§10.3 目标 2:1）.

## 四、本刀边界与自我声明

1. 只读・只新建本表与本日志・⛔ 改 `.gd`／`project.godot`／`resources/**`／`addons/**`・⛔ commit／push・⛔ 刷冻结・⛔ 实现.
2. 源尺寸＝PNG IHDR 现扫（⛔ 采信文件名／文档声称）・取不到源图的件已在表内点名・⛔ 隐没.
3. 「现世界px」＝源 texel × 现 scale・⚠ 这是**贴图外接框**・⛔ 等于剪影内容高（主角侧 83/128 那个折扣在敌件侧未测・需工坊目视）.
4. 与主理人 §12.3「32 真点」残留 N=77 不冲突：那条是**文档／注释面**的 32 残留・本件是**实体源图面**的尺寸清点・两把尺.
5. **自现缺陷登记**：本件首版（未落盘即被主理人 13:1x 截获）按 §10.3 原文写成「源图 2× 重烘」・正确为 `A_new＝4×A_old×s_cfg`・`r274_merged_census.py` 判则 L1（D带・实体图集）沿用了同一「2x」说法・该判则文本随 r274c 勘误件一并更正・⛔ 本刀覆写已交付的 `11c0a873`（修订另立并存）.

## 五、复现

```
python _tools/sp46_quality/r272_entity_scale_census.py
```
