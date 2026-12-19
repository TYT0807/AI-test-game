# SPR51・票面・板键集漂移账 v1（帧表窗・12-19・C5-3・只报不判・候主窗裁）

- 令源＝主窗 12-19【C5-3 板键集漂移账】：残余缺口 §二.2「板键集 9 种无量」已裁「先出表再裁」・锁档口径＝并集色 ≤10／每格 ≤10（旧带 13-16 已废）。
- 落点：原草案由帧表窗于 scratch 产出（`_tools/spr42_gemini_inbox/ailine/s51_c53_板键集账/`・`a87834d3`）；主窗 12-19 誊入正位 `production/sprint-51/SPR51_票面_板键集漂移账_v1.md`（数据未动）。
- 口径（写死）：件源A＝`resources/texture/monsters/` 现读 99 枚（终面）・件源B＝`_tools/spr49_art/ai_relift/` 产物 `_strip*.png` 现读 111 枚（候选面）。格切按高定代（64/32）・不透明＝α≥128・色＝RGB 三元组・**板键集＝全格色集并集・签名＝md5-8(排序 hex)**。锁档＝并集≤10 且每格≤10・只标数不裁。

## 一・resources 全账（99 行・现读・终面）

| 族 | 动作 | 代 | W×H | 格数 | 板键签名 | 并集色 | 格色 max/min | 不透明px | 锁档(≤10/≤10) |
|---|---|---|---|---:|---|---:|---|---:|---|
| beholder | (base) | 64 | 64×64 | 1 | `9c4bfd7a` | 14 | 14/14 | 732 | VIOL |
| beholder | attack | 64 | 512×64 | 8 | `d29c2d69` | 5009 | 904/764 | 7952 | VIOL |
| beholder | combo | 64 | 512×64 | 8 | `db704ebe` | 5326 | 1006/812 | 8108 | VIOL |
| beholder | die | 64 | 512×64 | 8 | `ce19b61c` | 10 | 10/8 | 10584 | OK |
| beholder | hurt | 64 | 256×64 | 4 | `0c33c290` | 10 | 10/9 | 3416 | OK |
| beholder | idle | 64 | 512×64 | 8 | `ce19b61c` | 10 | 10/10 | 16888 | OK |
| beholder | skill | 64 | 512×64 | 8 | `d4344357` | 7159 | 1310/896 | 8834 | VIOL |
| beholder | walk | 64 | 512×64 | 8 | `6308d61f` | 9035 | 1626/1415 | 15256 | VIOL |
| demon | (base) | 32 | 32×32 | 1 | `3c55bb0b` | 13 | 13/13 | 284 | VIOL |
| dragon | (base) | 32 | 32×32 | 1 | `361c2424` | 13 | 13/13 | 327 | VIOL |
| faerie | (base) | 64 | 64×64 | 1 | `b8919a92` | 16 | 16/16 | 679 | VIOL |
| faerie | attack | 64 | 512×64 | 8 | `2492519b` | 3906 | 592/409 | 4327 | VIOL |
| faerie | combo | 64 | 512×64 | 8 | `c4dc0544` | 5646 | 887/604 | 6085 | VIOL |
| faerie | die | 64 | 512×64 | 8 | `37781fb5` | 10 | 10/4 | 3995 | OK |
| faerie | hurt | 64 | 256×64 | 4 | `f8f915df` | 9 | 9/9 | 4293 | OK |
| faerie | idle | 64 | 512×64 | 8 | `37781fb5` | 10 | 10/8 | 8239 | OK |
| faerie | skill | 64 | 512×64 | 8 | `fca6620f` | 3951 | 566/433 | 4131 | VIOL |
| faerie | walk | 64 | 512×64 | 8 | `b03cbd6a` | 8 | 8/7 | 9755 | OK |
| flameskull | (base) | 32 | 32×32 | 1 | `dc584061` | 7 | 7/7 | 103 | OK |
| flameskull | die | 32 | 128×32 | 4 | `dc584061` | 7 | 7/3 | 280 | OK |
| flameskull | idle | 32 | 32×32 | 1 | `dc584061` | 7 | 7/7 | 103 | OK |
| flameskull | walk | 32 | 128×32 | 4 | `dc584061` | 7 | 7/7 | 412 | OK |
| goblin | (base) | 32 | 32×32 | 1 | `f3517476` | 8 | 8/8 | 368 | OK |
| goblin | die | 32 | 128×32 | 4 | `f3517476` | 8 | 8/5 | 715 | OK |
| goblin | idle | 32 | 32×32 | 1 | `f3517476` | 8 | 8/8 | 367 | OK |
| goblin | walk | 32 | 128×32 | 4 | `f3517476` | 8 | 8/8 | 1455 | OK |
| imp | (base) | 32 | 32×32 | 1 | `14470f9a` | 6 | 6/6 | 331 | OK |
| imp | die | 32 | 128×32 | 4 | `14470f9a` | 6 | 6/2 | 757 | OK |
| imp | idle | 32 | 32×32 | 1 | `14470f9a` | 6 | 6/6 | 331 | OK |
| imp | walk | 32 | 128×32 | 4 | `14470f9a` | 6 | 6/6 | 1312 | OK |
| knight | (base) | 64 | 64×64 | 1 | `48239bff` | 9 | 9/9 | 1196 | OK |
| knight | die | 64 | 512×64 | 8 | `47dd767c` | 10 | 10/9 | 4806 | OK |
| knight | hurt | 64 | 512×64 | 8 | `48239bff` | 9 | 9/9 | 9677 | OK |
| knight | idle | 64 | 512×64 | 8 | `48239bff` | 9 | 9/9 | 9568 | OK |
| knight | remains | 64 | 64×64 | 1 | `47dd767c` | 10 | 10/10 | 497 | OK |
| knight | walk | 64 | 512×64 | 8 | `48239bff` | 9 | 9/9 | 9699 | OK |
| minotaur | (base) | 64 | 64×64 | 1 | `c7980902` | 16 | 16/16 | 1409 | VIOL |
| minotaur | attack | 64 | 512×64 | 8 | `3e9f19bc` | 4755 | 1063/807 | 10645 | VIOL |
| minotaur | combo | 64 | 512×64 | 8 | `9cd43436` | 6188 | 1128/1029 | 10580 | VIOL |
| minotaur | die | 64 | 512×64 | 8 | `cb5fd2d3` | 9 | 9/5 | 11623 | OK |
| minotaur | hurt | 64 | 256×64 | 4 | `ab90358a` | 10 | 10/8 | 4536 | OK |
| minotaur | idle | 64 | 512×64 | 8 | `cb5fd2d3` | 9 | 9/9 | 11559 | OK |
| minotaur | remains | 64 | 64×64 | 1 | `c399ad8c` | 16 | 16/16 | 509 | VIOL |
| minotaur | skill | 64 | 512×64 | 8 | `d2826e4d` | 4302 | 1006/711 | 9585 | VIOL |
| minotaur | walk | 64 | 512×64 | 8 | `fd983019` | 10 | 10/10 | 11085 | OK |
| mush | (base) | 32 | 32×32 | 1 | `b1b5a61c` | 7 | 7/7 | 231 | OK |
| mush | die | 32 | 128×32 | 4 | `b1b5a61c` | 7 | 7/4 | 523 | OK |
| mush | idle | 32 | 32×32 | 1 | `b1b5a61c` | 7 | 7/7 | 231 | OK |
| mush | walk | 32 | 128×32 | 4 | `b1b5a61c` | 7 | 7/7 | 921 | OK |
| ogre | (base) | 64 | 64×64 | 1 | `4304594b` | 16 | 16/16 | 1161 | VIOL |
| ogre | attack | 64 | 512×64 | 8 | `332fde25` | 6565 | 1283/1088 | 10617 | VIOL |
| ogre | combo | 64 | 512×64 | 8 | `753ba5d0` | 8627 | 1535/1381 | 12705 | VIOL |
| ogre | die | 64 | 512×64 | 8 | `c118bc79` | 9 | 9/8 | 12964 | OK |
| ogre | hurt | 64 | 256×64 | 4 | `7133ea1a` | 8 | 8/7 | 5052 | OK |
| ogre | idle | 64 | 512×64 | 8 | `c118bc79` | 9 | 9/8 | 13480 | OK |
| ogre | remains | 64 | 64×64 | 1 | `5c054a8c` | 16 | 16/16 | 875 | VIOL |
| ogre | skill | 64 | 512×64 | 8 | `c15d0079` | 5752 | 1232/1024 | 10731 | VIOL |
| ogre | walk | 64 | 512×64 | 8 | `c118bc79` | 9 | 9/9 | 11626 | OK |
| orc | (base) | 32 | 32×32 | 1 | `3b528f81` | 9 | 9/9 | 446 | OK |
| orc | die | 32 | 128×32 | 4 | `3b528f81` | 9 | 9/2 | 921 | OK |
| orc | idle | 32 | 32×32 | 1 | `3b528f81` | 9 | 9/9 | 446 | OK |
| orc | walk | 32 | 128×32 | 4 | `3b528f81` | 9 | 9/9 | 1762 | OK |
| plant | (base) | 32 | 32×32 | 1 | `452aeac3` | 10 | 10/10 | 314 | OK |
| plant | die | 32 | 128×32 | 4 | `452aeac3` | 10 | 10/4 | 621 | OK |
| plant | idle | 32 | 32×32 | 1 | `452aeac3` | 10 | 10/10 | 314 | OK |
| plant | walk | 32 | 128×32 | 4 | `452aeac3` | 10 | 10/10 | 1246 | OK |
| shadow | (base) | 32 | 32×32 | 1 | `729f4b79` | 4 | 4/4 | 88 | OK |
| shadow | die | 32 | 128×32 | 4 | `729f4b79` | 4 | 4/3 | 198 | OK |
| shadow | idle | 32 | 32×32 | 1 | `729f4b79` | 4 | 4/4 | 88 | OK |
| shadow | walk | 32 | 128×32 | 4 | `729f4b79` | 4 | 4/4 | 349 | OK |
| skeleton | (base) | 32 | 32×32 | 1 | `78019826` | 8 | 8/8 | 272 | OK |
| skeleton | die | 32 | 128×32 | 4 | `78019826` | 8 | 8/3 | 566 | OK |
| skeleton | idle | 32 | 32×32 | 1 | `78019826` | 8 | 8/8 | 271 | OK |
| skeleton_king | (base) | 32 | 32×32 | 1 | `afa7f380` | 13 | 13/13 | 262 | VIOL |
| skeleton | walk | 32 | 128×32 | 4 | `78019826` | 8 | 8/8 | 1082 | OK |
| slime | (base) | 64 | 64×64 | 1 | `fd51ce41` | 16 | 16/16 | 767 | VIOL |
| slime | attack | 64 | 512×64 | 8 | `c53e3444` | 3285 | 760/492 | 5752 | VIOL |
| slime | combo | 64 | 512×64 | 8 | `59f4f5e6` | 2596 | 503/446 | 5842 | VIOL |
| slime | die | 64 | 512×64 | 8 | `eeeb77a2` | 7 | 7/4 | 13000 | OK |
| slime | hurt | 64 | 256×64 | 4 | `6392a587` | 10 | 9/7 | 4352 | OK |
| slime | idle | 64 | 512×64 | 8 | `8f13d05e` | 8 | 7/6 | 14610 | OK |
| slime | skill | 64 | 512×64 | 8 | `f43d2440` | 3038 | 545/431 | 4576 | VIOL |
| slime | walk | 64 | 512×64 | 8 | `8f13d05e` | 8 | 8/7 | 11410 | OK |
| vampire | (base) | 32 | 32×32 | 1 | `adb00244` | 5 | 5/5 | 93 | OK |
| vampire | die | 32 | 128×32 | 4 | `adb00244` | 5 | 5/3 | 214 | OK |
| vampire | idle | 32 | 32×32 | 1 | `adb00244` | 5 | 5/5 | 93 | OK |
| vampire | walk | 32 | 128×32 | 4 | `adb00244` | 5 | 5/5 | 372 | OK |
| wolf | (base) | 32 | 32×32 | 1 | `ea28f86e` | 9 | 9/9 | 253 | OK |
| wolf | die | 32 | 128×32 | 4 | `ea28f86e` | 9 | 9/3 | 538 | OK |
| wolf | idle | 32 | 32×32 | 1 | `ea28f86e` | 9 | 9/9 | 253 | OK |
| wolf | walk | 32 | 128×32 | 4 | `ea28f86e` | 9 | 9/9 | 1004 | OK |
| wraith | (base) | 32 | 32×32 | 1 | `b81ad1eb` | 8 | 8/8 | 337 | OK |
| wraith | die | 32 | 128×32 | 4 | `b81ad1eb` | 8 | 8/3 | 673 | OK |
| wraith | idle | 32 | 32×32 | 1 | `b81ad1eb` | 8 | 8/8 | 336 | OK |
| wraith | walk | 32 | 128×32 | 4 | `b81ad1eb` | 8 | 8/8 | 1343 | OK |
| zombie | (base) | 32 | 32×32 | 1 | `c1f5b04c` | 5 | 5/5 | 84 | OK |
| zombie | die | 32 | 128×32 | 4 | `c1f5b04c` | 5 | 5/2 | 125 | OK |
| zombie | idle | 32 | 32×32 | 1 | `c1f5b04c` | 5 | 5/5 | 84 | OK |
| zombie | walk | 32 | 128×32 | 4 | `c1f5b04c` | 5 | 5/5 | 332 | OK |

- resources 锁档违规＝**26 枚**：`beholder.png`(14色)・`beholder_attack.png`(5009色)・`beholder_combo.png`(5326色)・`beholder_skill.png`(7159色)・`beholder_walk.png`(9035色)・`demon.png`(13色)・`dragon.png`(13色)・`faerie.png`(16色)・`faerie_attack.png`(3906色)・`faerie_combo.png`(5646色)・`faerie_skill.png`(3951色)・`minotaur.png`(16色)・`minotaur_attack.png`(4755色)・`minotaur_combo.png`(6188色)・`minotaur_remains.png`(16色)・`minotaur_skill.png`(4302色)・`ogre.png`(16色)・`ogre_attack.png`(6565色)・`ogre_combo.png`(8627色)・`ogre_remains.png`(16色)・`ogre_skill.png`(5752色)・`skeleton_king.png`(13色)・`slime.png`(16色)・`slime_attack.png`(3285色)・`slime_combo.png`(2596色)・`slime_skill.png`(3038色)
- resources 并集色值域＝4-9035・板键签名种数（去重）＝**53**

## 二・relift 产物口录（111 枚 strip・候选面・非仓）

| 目录 | strip | 族 | 动作 | 代 | W×H | 板键签名 | 并集色 | 格色max | 锁档 |
|---|---|---|---|---|---|---|---:|---:|---|
| out_d8_beholder_die | `_strip_beholder_die_relift8.png` | beholder | die | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_d8_beholder_die_r2 | `_strip_beholder_die_relift8.png` | beholder | die | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_d8c_beholder_die | `_strip_beholder_die_relift8.png` | beholder | die | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_d8c_beholder_die_r2 | `_strip_beholder_die_relift8.png` | beholder | die | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_d8f_beholder_die | `_strip_beholder_die_relift8.png` | beholder | die | 64 | 512×64 | `ce19b61c` | 10 | 10 | OK |
| out_d8f_beholder_die_r2 | `_strip_beholder_die_relift8.png` | beholder | die | 64 | 512×64 | `ce19b61c` | 10 | 10 | OK |
| out_f_beholder_die | `_strip_beholder_die_relift.png` | beholder | die | 64 | 256×64 | `0c33c290` | 10 | 10 | OK |
| out_f_beholder_die_r2 | `_strip_beholder_die_relift.png` | beholder | die | 64 | 256×64 | `0c33c290` | 10 | 10 | OK |
| out_f_beholder_die_v2 | `_strip_beholder_die_relift.png` | beholder | die | 64 | 256×64 | `0c33c290` | 10 | 10 | OK |
| out_f_beholder_die_v2_r2 | `_strip_beholder_die_relift.png` | beholder | die | 64 | 256×64 | `0c33c290` | 10 | 10 | OK |
| out_f_beholder_hurt | `_strip_beholder_hurt_relift.png` | beholder | hurt | 64 | 256×64 | `0c33c290` | 10 | 10 | OK |
| out_f_beholder_hurt_r2 | `_strip_beholder_hurt_relift.png` | beholder | hurt | 64 | 256×64 | `0c33c290` | 10 | 10 | OK |
| out_f8_beholder_idle | `_strip_beholder_idle_relift8.png` | beholder | idle | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_f8_beholder_idle_r2 | `_strip_beholder_idle_relift8.png` | beholder | idle | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_f8d_beholder_idle | `_strip_beholder_idle_relift8.png` | beholder | idle | 64 | 512×64 | `ce19b61c` | 10 | 10 | OK |
| out_f8d_beholder_idle_r2 | `_strip_beholder_idle_relift8.png` | beholder | idle | 64 | 512×64 | `ce19b61c` | 10 | 10 | OK |
| out_f8_beholder_run | `_strip_beholder_run_relift8.png` | beholder | run | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_f8_beholder_run_r2 | `_strip_beholder_run_relift8.png` | beholder | run | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_f8c_beholder_run | `_strip_beholder_run_relift8.png` | beholder | run | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_f8c_beholder_run_r2 | `_strip_beholder_run_relift8.png` | beholder | run | 64 | 512×64 | `0c33c290` | 10 | 10 | OK |
| out_f8d_beholder_run | `_strip_beholder_run_relift8.png` | beholder | run | 64 | 512×64 | `ce19b61c` | 10 | 10 | OK |
| out_f8d_beholder_run_r2 | `_strip_beholder_run_relift8.png` | beholder | run | 64 | 512×64 | `ce19b61c` | 10 | 10 | OK |
| out_d8_faerie_die | `_strip_faerie_die_relift8.png` | faerie | die | 64 | 512×64 | `37781fb5` | 10 | 10 | OK |
| out_d8_faerie_die_r2 | `_strip_faerie_die_relift8.png` | faerie | die | 64 | 512×64 | `37781fb5` | 10 | 10 | OK |
| out_d8b_faerie_die | `_strip_faerie_die_relift8.png` | faerie | die | 64 | 512×64 | `37781fb5` | 10 | 10 | OK |
| out_d8b_faerie_die_r2 | `_strip_faerie_die_relift8.png` | faerie | die | 64 | 512×64 | `37781fb5` | 10 | 10 | OK |
| out_f_faerie_die_v2 | `_strip_faerie_die_relift.png` | faerie | die | 64 | 256×64 | `9aeeb867` | 10 | 10 | OK |
| out_f_faerie_die_v2_r2 | `_strip_faerie_die_relift.png` | faerie | die | 64 | 256×64 | `9aeeb867` | 10 | 10 | OK |
| out_r5 | `_strip_die_relift.png` | faerie | die | 64 | 256×64 | `9aeeb867` | 10 | 10 | OK |
| out_r5tmp | `_strip_die_relift.png` | faerie | die | 64 | 256×64 | `9aeeb867` | 10 | 10 | OK |
| out_f_faerie_hurt | `_strip_faerie_hurt_relift.png` | faerie | hurt | 64 | 256×64 | `f8f915df` | 9 | 9 | OK |
| out_f_faerie_hurt_r2 | `_strip_faerie_hurt_relift.png` | faerie | hurt | 64 | 256×64 | `f8f915df` | 9 | 9 | OK |
| out_r1 | `_strip_hurt_relift.png` | faerie | hurt | 64 | 256×64 | `5d952353` | 10 | 10 | OK |
| out_r2tmp | `_strip_hurt_relift.png` | faerie | hurt | 64 | 256×64 | `5d952353` | 10 | 10 | OK |
| out_r3 | `_strip_hurt_relift2.png` | faerie | hurt | 64 | 256×64 | `9aeeb867` | 10 | 10 | OK |
| out_r3tmp | `_strip_hurt_relift2.png` | faerie | hurt | 64 | 256×64 | `9aeeb867` | 10 | 10 | OK |
| out_r4 | `_strip_hurt_relift3.png` | faerie | hurt | 64 | 256×64 | `efba5c7b` | 8 | 8 | OK |
| out_r4tmp | `_strip_hurt_relift3.png` | faerie | hurt | 64 | 256×64 | `efba5c7b` | 8 | 8 | OK |
| out_f8_faerie_idle | `_strip_faerie_idle_relift8.png` | faerie | idle | 64 | 512×64 | `9aeeb867` | 10 | 10 | OK |
| out_f8_faerie_idle_r2 | `_strip_faerie_idle_relift8.png` | faerie | idle | 64 | 512×64 | `9aeeb867` | 10 | 10 | OK |
| out_f8b_faerie_idle | `_strip_faerie_idle_relift8.png` | faerie | idle | 64 | 512×64 | `37781fb5` | 10 | 10 | OK |
| out_f8b_faerie_idle_r2 | `_strip_faerie_idle_relift8.png` | faerie | idle | 64 | 512×64 | `37781fb5` | 10 | 10 | OK |
| out_f8_faerie_run | `_strip_faerie_run_relift8.png` | faerie | run | 64 | 512×64 | `1fb36794` | 8 | 8 | OK |
| out_f8_faerie_run_r2 | `_strip_faerie_run_relift8.png` | faerie | run | 64 | 512×64 | `1fb36794` | 8 | 8 | OK |
| out_f8b_faerie_run | `_strip_faerie_run_relift8.png` | faerie | run | 64 | 512×64 | `b03cbd6a` | 8 | 8 | OK |
| out_f8b_faerie_run_r2 | `_strip_faerie_run_relift8.png` | faerie | run | 64 | 512×64 | `b03cbd6a` | 8 | 8 | OK |
| out_d8_minotaur_die | `_strip_minotaur_die_relift8.png` | minotaur | die | 64 | 512×64 | `cb5fd2d3` | 9 | 9 | OK |
| out_d8_minotaur_die_r2 | `_strip_minotaur_die_relift8.png` | minotaur | die | 64 | 512×64 | `cb5fd2d3` | 9 | 9 | OK |
| out_d8b_minotaur_die | `_strip_minotaur_die_relift8.png` | minotaur | die | 64 | 512×64 | `cb5fd2d3` | 9 | 9 | OK |
| out_d8b_minotaur_die_r2 | `_strip_minotaur_die_relift8.png` | minotaur | die | 64 | 512×64 | `cb5fd2d3` | 9 | 9 | OK |
| out_f_minotaur_die | `_strip_minotaur_die_relift.png` | minotaur | die | 64 | 256×64 | `c1cd29cb` | 9 | 9 | OK |
| out_f_minotaur_die_r2 | `_strip_minotaur_die_relift.png` | minotaur | die | 64 | 256×64 | `c1cd29cb` | 9 | 9 | OK |
| out_f_minotaur_die_v2 | `_strip_minotaur_die_relift.png` | minotaur | die | 64 | 256×64 | `c1cd29cb` | 9 | 9 | OK |
| out_f_minotaur_die_v2_r2 | `_strip_minotaur_die_relift.png` | minotaur | die | 64 | 256×64 | `c1cd29cb` | 9 | 9 | OK |
| out_f_minotaur_hurt | `_strip_minotaur_hurt_relift.png` | minotaur | hurt | 64 | 256×64 | `c1cd29cb` | 9 | 9 | OK |
| out_f_minotaur_hurt_r2 | `_strip_minotaur_hurt_relift.png` | minotaur | hurt | 64 | 256×64 | `c1cd29cb` | 9 | 9 | OK |
| out_f_minotaur_hurt_v2 | `_strip_minotaur_hurt_relift.png` | minotaur | hurt | 64 | 256×64 | `ab90358a` | 10 | 10 | OK |
| out_f_minotaur_hurt_v2_r2 | `_strip_minotaur_hurt_relift.png` | minotaur | hurt | 64 | 256×64 | `ab90358a` | 10 | 10 | OK |
| out_f8_minotaur_idle | `_strip_minotaur_idle_relift8.png` | minotaur | idle | 64 | 512×64 | `ab90358a` | 10 | 10 | OK |
| out_f8_minotaur_idle_r2 | `_strip_minotaur_idle_relift8.png` | minotaur | idle | 64 | 512×64 | `ab90358a` | 10 | 10 | OK |
| out_f8b_minotaur_idle | `_strip_minotaur_idle_relift8.png` | minotaur | idle | 64 | 512×64 | `cb5fd2d3` | 9 | 9 | OK |
| out_f8b_minotaur_idle_r2 | `_strip_minotaur_idle_relift8.png` | minotaur | idle | 64 | 512×64 | `cb5fd2d3` | 9 | 9 | OK |
| out_f8_minotaur_run | `_strip_minotaur_run_relift8.png` | minotaur | run | 64 | 512×64 | `ab90358a` | 10 | 10 | OK |
| out_f8_minotaur_run_r2 | `_strip_minotaur_run_relift8.png` | minotaur | run | 64 | 512×64 | `ab90358a` | 10 | 10 | OK |
| out_f8b_minotaur_run | `_strip_minotaur_run_relift8.png` | minotaur | run | 64 | 512×64 | `fd983019` | 10 | 10 | OK |
| out_f8b_minotaur_run_r2 | `_strip_minotaur_run_relift8.png` | minotaur | run | 64 | 512×64 | `fd983019` | 10 | 10 | OK |
| out_d8_ogre_die | `_strip_ogre_die_relift8.png` | ogre | die | 64 | 512×64 | `c118bc79` | 9 | 9 | OK |
| out_d8_ogre_die_r2 | `_strip_ogre_die_relift8.png` | ogre | die | 64 | 512×64 | `c118bc79` | 9 | 9 | OK |
| out_f_ogre_die | `_strip_ogre_die_relift.png` | ogre | die | 64 | 256×64 | `04ed6f73` | 8 | 8 | OK |
| out_f_ogre_die_r2 | `_strip_ogre_die_relift.png` | ogre | die | 64 | 256×64 | `04ed6f73` | 8 | 8 | OK |
| out_f_ogre_die_v2 | `_strip_ogre_die_relift.png` | ogre | die | 64 | 256×64 | `04ed6f73` | 8 | 8 | OK |
| out_f_ogre_die_v2_r2 | `_strip_ogre_die_relift.png` | ogre | die | 64 | 256×64 | `04ed6f73` | 8 | 8 | OK |
| out_f_ogre_hurt | `_strip_ogre_hurt_relift.png` | ogre | hurt | 64 | 256×64 | `7133ea1a` | 8 | 8 | OK |
| out_f_ogre_hurt_r2 | `_strip_ogre_hurt_relift.png` | ogre | hurt | 64 | 256×64 | `7133ea1a` | 8 | 8 | OK |
| out_f8_ogre_idle | `_strip_ogre_idle_relift8.png` | ogre | idle | 64 | 512×64 | `c118bc79` | 9 | 9 | OK |
| out_f8_ogre_idle_r2 | `_strip_ogre_idle_relift8.png` | ogre | idle | 64 | 512×64 | `c118bc79` | 9 | 9 | OK |
| out_f8_ogre_run | `_strip_ogre_run_relift8.png` | ogre | run | 64 | 512×64 | `c118bc79` | 9 | 9 | OK |
| out_f8_ogre_run_r2 | `_strip_ogre_run_relift8.png` | ogre | run | 64 | 512×64 | `c118bc79` | 9 | 9 | OK |
| out_d8_slime_die | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `a132ec89` | 8 | 8 | OK |
| out_d8_slime_die_r2 | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `a132ec89` | 8 | 8 | OK |
| out_d8b_slime_die | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `283b8213` | 7 | 7 | OK |
| out_d8b_slime_die_r2 | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `283b8213` | 7 | 7 | OK |
| out_d8c_slime_die | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `c64cf5c6` | 7 | 7 | OK |
| out_d8c_slime_die_r2 | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `c64cf5c6` | 7 | 7 | OK |
| out_d8d_slime_die | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `4ebd40f7` | 7 | 7 | OK |
| out_d8d_slime_die_r2 | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `4ebd40f7` | 7 | 7 | OK |
| out_d8e_slime_die | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `eeeb77a2` | 7 | 7 | OK |
| out_d8e_slime_die_r2 | `_strip_slime_die_relift8.png` | slime | die | 64 | 512×64 | `eeeb77a2` | 7 | 7 | OK |
| out_f_slime_die_v2 | `_strip_slime_die_relift.png` | slime | die | 64 | 256×64 | `27f7c5be` | 10 | 10 | OK |
| out_f_slime_die_v2_r2 | `_strip_slime_die_relift.png` | slime | die | 64 | 256×64 | `27f7c5be` | 10 | 10 | OK |
| out_f_slime_hurt | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `f57672b2` | 9 | 8 | OK |
| out_f_slime_hurt_r2 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `f57672b2` | 9 | 8 | OK |
| out_f_slime_hurt_v5 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `46d1c6dd` | 9 | 9 | OK |
| out_f_slime_hurt_v5_r2 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `46d1c6dd` | 9 | 9 | OK |
| out_f_slime_hurt_v6 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `985eb809` | 10 | 9 | OK |
| out_f_slime_hurt_v6_r2 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `985eb809` | 10 | 9 | OK |
| out_f_slime_hurt_v7 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `6392a587` | 10 | 9 | OK |
| out_f_slime_hurt_v7_r2 | `_strip_slime_hurt_relift.png` | slime | hurt | 64 | 256×64 | `6392a587` | 10 | 9 | OK |
| out_f8_slime_idle | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `a132ec89` | 8 | 8 | OK |
| out_f8_slime_idle_r2 | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `a132ec89` | 8 | 8 | OK |
| out_f8b_slime_idle | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `6faa1e52` | 8 | 7 | OK |
| out_f8b_slime_idle_r2 | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `6faa1e52` | 8 | 7 | OK |
| out_f8c_slime_idle | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `8f13d05e` | 8 | 7 | OK |
| out_f8c_slime_idle1 | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `8f13d05e` | 8 | 7 | OK |
| out_f8c_slime_idle_r2 | `_strip_slime_idle_relift8.png` | slime | idle | 64 | 512×64 | `8f13d05e` | 8 | 7 | OK |
| out_f8_slime_run | `_strip_slime_run_relift8.png` | slime | run | 64 | 512×64 | `a132ec89` | 8 | 8 | OK |
| out_f8_slime_run_r2 | `_strip_slime_run_relift8.png` | slime | run | 64 | 512×64 | `a132ec89` | 8 | 8 | OK |
| out_f8b_slime_run | `_strip_slime_run_relift8.png` | slime | run | 64 | 512×64 | `6faa1e52` | 8 | 8 | OK |
| out_f8b_slime_run_r2 | `_strip_slime_run_relift8.png` | slime | run | 64 | 512×64 | `6faa1e52` | 8 | 8 | OK |
| out_f8c_slime_run | `_strip_slime_run_relift8.png` | slime | run | 64 | 512×64 | `8f13d05e` | 8 | 8 | OK |
| out_f8c_slime_run_r2 | `_strip_slime_run_relift8.png` | slime | run | 64 | 512×64 | `8f13d05e` | 8 | 8 | OK |

- relift 锁档违规＝**0／111 枚**・relift 板键签名种数＝28

## 三・漂移账（同族×同动作・多板键集）・只报不判

| 族×动作 | 件数 | 板键种数 | 各签名列（件源×枚数・★＝resources 终面） | 终面是否在候选集内 |
|---|---:|---:|---|---|
| beholder×die | 11 | 2 | `0c33c290`×8・`ce19b61c`×3★ | 是 |
| beholder×idle | 5 | 2 | `0c33c290`×2・`ce19b61c`×3★ | 是 |
| beholder×run | 6 | 2 | `0c33c290`×4・`ce19b61c`×2 | 否 |
| faerie×die | 9 | 2 | `37781fb5`×5★・`9aeeb867`×4 | 是 |
| faerie×hurt | 9 | 4 | `5d952353`×2・`9aeeb867`×2・`efba5c7b`×2・`f8f915df`×3★ | 是 |
| faerie×idle | 5 | 2 | `37781fb5`×3★・`9aeeb867`×2 | 是 |
| faerie×run | 4 | 2 | `1fb36794`×2・`b03cbd6a`×2 | 否 |
| minotaur×die | 9 | 2 | `c1cd29cb`×4・`cb5fd2d3`×5★ | 是 |
| minotaur×hurt | 5 | 2 | `ab90358a`×3★・`c1cd29cb`×2 | 是 |
| minotaur×idle | 5 | 2 | `ab90358a`×2・`cb5fd2d3`×3★ | 是 |
| minotaur×run | 4 | 2 | `ab90358a`×2・`fd983019`×2 | 否 |
| ogre×die | 7 | 2 | `04ed6f73`×4・`c118bc79`×3★ | 是 |
| slime×die | 13 | 6 | `27f7c5be`×2・`283b8213`×2・`4ebd40f7`×2・`a132ec89`×2・`c64cf5c6`×2・`eeeb77a2`×3★ | 是 |
| slime×hurt | 9 | 4 | `46d1c6dd`×2・`6392a587`×3★・`985eb809`×2・`f57672b2`×2 | 是 |
| slime×idle | 8 | 3 | `6faa1e52`×2・`8f13d05e`×4★・`a132ec89`×2 | 是 |
| slime×run | 6 | 3 | `6faa1e52`×2・`8f13d05e`×2・`a132ec89`×2 | 否 |

- 无漂移（单一板键集）之（族×动作）＝88 组。
- 仅 resources 一枚、无 relift 候选可对者＝84 组（不计漂移）。

## 四・跨族同种（同板键签名跨家出现）

- 无：全 210 件（99＋111）板键签名无跨家同种。

- 其中限 resources 口径（两家以上终面同键）＝无

## 五・同族跨动作键集归一观察（只报）

| 族 | resources 件数 | 家内键种数 | 键清单（件数） |
|---|---:|---:|---|
| beholder | 8 | 7 | `ce19b61c`×2・`9c4bfd7a`×1・`d29c2d69`×1・`db704ebe`×1・`0c33c290`×1・`d4344357`×1・`6308d61f`×1 |
| demon | 1 | 1 | `3c55bb0b`×1 |
| dragon | 1 | 1 | `361c2424`×1 |
| faerie | 8 | 7 | `37781fb5`×2・`b8919a92`×1・`2492519b`×1・`c4dc0544`×1・`f8f915df`×1・`fca6620f`×1・`b03cbd6a`×1 |
| flameskull | 4 | 1 | `dc584061`×4 |
| goblin | 4 | 1 | `f3517476`×4 |
| imp | 4 | 1 | `14470f9a`×4 |
| knight | 6 | 2 | `48239bff`×4・`47dd767c`×2 |
| minotaur | 9 | 8 | `cb5fd2d3`×2・`c7980902`×1・`3e9f19bc`×1・`9cd43436`×1・`ab90358a`×1・`c399ad8c`×1・`d2826e4d`×1・`fd983019`×1 |
| mush | 4 | 1 | `b1b5a61c`×4 |
| ogre | 9 | 7 | `c118bc79`×3・`4304594b`×1・`332fde25`×1・`753ba5d0`×1・`7133ea1a`×1・`5c054a8c`×1・`c15d0079`×1 |
| orc | 4 | 1 | `3b528f81`×4 |
| plant | 4 | 1 | `452aeac3`×4 |
| shadow | 4 | 1 | `729f4b79`×4 |
| skeleton | 4 | 1 | `78019826`×4 |
| skeleton_king | 1 | 1 | `afa7f380`×1 |
| slime | 8 | 7 | `8f13d05e`×2・`fd51ce41`×1・`c53e3444`×1・`59f4f5e6`×1・`eeeb77a2`×1・`6392a587`×1・`f43d2440`×1 |
| vampire | 4 | 1 | `adb00244`×4 |
| wolf | 4 | 1 | `ea28f86e`×4 |
| wraith | 4 | 1 | `b81ad1eb`×4 |
| zombie | 4 | 1 | `c1f5b04c`×4 |

## 六・候裁要点（本窗 ⛔ 自裁・列面候主窗）

1. 「板键集 9 种无量」复现：见 §三 漂移组数与 §二 候选种数——现读实测数字以本表为准（本窗不改口径）。
2. 锁档（≤10/≤10）违规枚数：resources 26・relift 0・violation 全列 §一/§二 行内标注。
3. 终面不在候选集＝§三 末列「否」者（若有）＝该（族×动作）进仓面与 relift 链面不同键・出处需主窗另核。
4. 跨族同种与家内多键＝§四/§五・是否定性为「无量」候主窗裁。
5. 🔴 违规两簇（§一 26 枚的构成）：①**16 枚新代条带**＝5 家 attack／combo／skill（15 枚）＋beholder_walk——并集色 2596-9035＝**连续色扩散原样・从未过再量化道**；②图标类＝5 家 64×64 图标（14-16 色）＋minotaur／ogre remains（16 色）＋demon／dragon／skeleton_king（13 色）＝旧带 13-16 一族。对照：6 家 idle／die 终面与 relift 候选全 111 枚皆 ≤10。
6. ⚠ 如实自曝：`beholder_walk.png`（`7615d182`・T021 新进仓）＝本窗 v3 乙案重切产物——v3 配方保留 RAW65 原始 RGB（当时闸门＝band／D10／touch・⛔ 无色数闸）・故该面在锁档口径下 VIOL(9035 色)。若主窗裁锁档为收口口径・该面需补量化道再替换・本窗 ⛔ 擅动。

## 七・面账

- 件源A＝`resources/texture/monsters/` 99 png・只读・⛔ 动。
- 件源B＝`_tools/spr49_art/ai_relift/` `_strip*.png` 111 枚・只读・⛔ 动・⛔ 入 board/view/cells 目录件（board 为同格并集・键同 strip）。
- 刀＝`s51_boardkey_ledger.py`・草案＝本件・面皆见交卷电（写定现算）。
