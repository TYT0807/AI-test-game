# F5 归属面（谁专属／谁横切・现算于地址命名）

> unit base 513 个・owner 词 318 个・**命名归属与资源依赖是两条不同的证据链**（依赖见 `f5_graph.md`）。

## 1 逐组归属结构

| group | 册 | MB | 目录即 owner | 文件名含 owner | 唯一 owner | 唯一 root |
|---|---|---|---|---|---|---|
| `graphiceffectgroup` | 2814 | 277.8 | 1469 | 783 | 157 | 2022 |
| `skillreleasegroup` | 569 | 40.0 | 7 | 406 | 141 | 409 |
| `graphiceffecttextureseparatelygroup` | 252 | 28.1 | 10 | 108 | 77 | 216 |
| `charactereffectgroup` | 156 | 2.8 | 0 | 17 | 13 | 147 |
| `buffprefabgroup` | 148 | 4.6 | 0 | 77 | 40 | 147 |
| `battletexteffectgroup` | 1 | 0.1 | 0 | 0 | 0 | 1 |
| `commoneffectspritesgroup` | 1 | 0.1 | 0 | 0 | 0 | 1 |
| `curseprefabgroup` | 1 | 0.0 | 0 | 0 | 0 | 1 |
| `meleffectprefabgroup` | 1 | 0.0 | 0 | 0 | 0 | 1 |

## 2 角色覆盖

- 有专属特效的 unit base **215／513**・零专属的 **298**・归属命中的特效册共 2876（唯一 owner 215）・每角色专属数 p50=0／max=105。
- 派系覆盖：arab 5/20、asura 6/8、bat 2/4、blackgrandknight 1/1、cn 0/10、doge 0/1、erdene 0/1、eu 0/1、evil 1/2、ex 0/4、final 2/2、firedance 5/9、flash 0/1、forest 11/26、ger 3/23、ghost 0/1、grandknight 1/2、hero 112/221、jpn 14/25、knight 1/1、machine 2/12、magic 8/19、moye 6/12、nordic 4/16、nw 3/15、other 0/1、pet 10/23、rl 9/12、ruthven 0/3、saint 0/1、skeleton 0/4、slime 0/2、tinybot 0/6、twins 1/2、vampire 0/1、vehicle 0/2、west 8/16、witch 0/1、yudao 0/1、zombie 0/1
- 零专属最多的派系：hero×109、ger×20、arab×15、forest×15、pet×13、nordic×12、nw×12、jpn×11、magic×11、cn×10
- 专属册数 Top owner：`hero_adira`×105、`hero_seebee`×102、`hero_quanhuying`×87、`hero_hayfa`×77、`hero_feiyu`×76、`hero_katherine`×76、`hero_gangdan`×72、`hero_alessia`×68、`hero_hannah`×64、`hero_uliana`×56、`hero_linxiao`×54、`hero_youzi`×53

## 2b 目录词表（特效放在什么名字的目录下）

- 父目录唯一名 **196** 个・其中等于某个 unit base 的 **50** 个・归属命中占全组特效册 **72.9%**。
- 目录 Top：`graphiceffects`×1300、`skillreleaseprefabs`×558、`buffprefabs`×148、`charactereffects`×139、`hero_adira`×102、`hero_seebee`×80、`hero_hayfa`×71、`hero_feiyu`×68、`hero_alessia`×66、`hero_hannah`×64、`hero_quanhuying`×56、`hero_katherine`×53、`hero_linxiao`×46、`hero_gangdan`×44、`hero_lionknight`×44、`hero_youzi`×43
- 不是 unit 名的目录 Top：`graphiceffects`×1300、`skillreleaseprefabs`×558、`buffprefabs`×148、`charactereffects`×139、`relicsbond`×28、`effectseparateuse`×19、`autochesscharactereffects`×18、`_particletextureresources`×15、`effects_textures`×14、`sprites`×13、`effect`×13、`train`×11、`other`×10、`unit_character_effect`×7、`unit_jpn_tengo1_effect`×6、`perlin`×5
- 有专属特效的 owner 按派系：hero×112、jpn×14、forest×11、pet×10、rl×9、magic×8、west×8、asura×6、moye×6、firedance×5、arab×5、nordic×4、nw×3、ger×3、bat×2、final×2、machine×2、knight×1、twins×1、grandknight×1、evil×1、blackgrandknight×1
- **只按强档（目录整段＝unit base）**：1486 册／50 个 owner・派系＝hero×46、moye×4・Top＝`hero_adira`×102、`hero_seebee`×80、`hero_hayfa`×71、`hero_feiyu`×68、`hero_alessia`×66、`hero_hannah`×64
- 放宽到「目录名**包含** unit base」（非整段相等）另可再挂 7 个 unit・12 册・例：`jpn_tengo1`×6、`magic_bossdemonform`×1、`asura_guidao`×1、`asura_shoudao`×1、`asura_tianrendao`×1、`asura_xiuluodao`×1・**本表不采用这条口径**・只作漏检量级。
- 全部 owner（215 个・按专属册数）：hero_adira×105、hero_seebee×102、hero_quanhuying×87、hero_hayfa×77、hero_feiyu×76、hero_katherine×76、hero_gangdan×72、hero_alessia×68、hero_hannah×64、hero_uliana×56、hero_linxiao×54、hero_youzi×53、hero_lionknight×52、hero_yoiko×51、hero_akaisha×50、hero_ruthven×50、hero_oliviatransformed_defaultdeatheffect_christmas×48、hero_yangkyi×47、hero_vesper×46、hero_hillding×45、hero_penhaligon×43、hero_annice×43、magic_jack_attack×41、hero_erdene×40、hero_bunny×40、hero_adeline×36、hero_hualing×36、hero_yufeng×34、hero_wufei×33、hero_linxiao_springfestival×33、hero_quanhuying_asura×31、hero_brunhild×30、hero_ixchel×30、asura_guidao×30、hero_licco×28、hero_sakari×27、hero_qifeng×26、bat_poison×25、hero_dragon×25、hero_rosilia×24、hero_clara×23、hero_dolly×23、hero_penhaligon_wonderbrush×22、rl_heartlessknight×20、hero_heyao_crystal×20、hero_gangdan_dragonarmor×20、hero_gangdan_skeleton×19、asura_tianrendao×19、hero_olivia×19、hero_selenis×18、hero_uliana_captain×18、firedance_firesoldier×17、hero_kilulu×16、hero_uliana_springfes×15、hero_hillding_flowerman×15、hero_anibella_astronaut×15、hero_feim×15、hero_adeline_magicboss×14、asura_xiuluodao×13、hero_sawra×13、firedance_stoneeye×13、hero_yangkyi_queen×13、asura_shoudao×12、jpn_geisha_yellow×11、hero_xuanshe_technology×11、hero_aimi×11、hero_xuanshe×11、hero_hannahrevolver_blackhat×10、hero_katherine_assistant×9、asura_rendao×9、hero_hayfa_protector×9、hero_heyao×9、hero_hillding_warrior_black×8、jpn_geisha_green×8、hero_katherine_purple×8、hero_katherine_magician×8、hero_penhaligon_infantry×8、hero_rana×8、forest_wolfman×8、hero_heyao_unicorn×8、moye_mandolin×8、rl_birdknight×8、hero_anibella×7、forest_mandolin×7、hero_hillding_warrior×7、hero_youzi_exosuit_swimsuits×7、hero_annice_springfestival_scythe×6、firedance_butterflyboss×6、hero_penhaligon_musketeer×6、hero_oliviatransformed_defaultdeatheffect_sailor×6、hero_lionknight_dragon×6、hero_qifeng_cowboy×6、rl_stonemonster×6、rl_wolfwarrior×6、hero_seebee_ghostface×6、hero_hannahrevolver×6、hero_hannah_xiangliu×5、hero_annice_springfestival_hammer×5、nw_commando×5、jpn_yamato×5、hero_xuanshe_snake×5、hero_katherine_cowgirl×5、hero_katherine_professor×5、hero_gangdan_soldier×5、magic_bossdemonform×5、nw_mortar×5、moye_axasheir×5、moye_tengu×5、hero_seebee_evilslash×5、hero_sakari_taisyou×5、asura_yudao×5、hero_sakari_zombie×5、pet_erdeneeagle×4、hero_annice_springfestival_sword×4、knight_libeluece×4、hero_annice_springfestival_normal×4、hero_hannahrevolver_detective×4、pet_firegod×4、firedance_remote×4、magic_witchkiller×4、moye_witchcheap×4、machine_aerobat×4、pet_ghost×4、hero_seebee_dracula×4、hero_adeline_blueberry×4、hero_hannahsniper×4、pet_kilulubroom×4、magic_bosswitchform×3、nordic_ferret×3、pet_livingcat×3、hero_yoiko_ninja×3、hero_xuanshe_jinyiwei×3、arab_purplerobe×3、machine_bunker×3、final_asura2×3、firedance_glitterball×3、jpn_gokou×3、hero_hannahrevolver_police×3、nw_sapper×3、hero_adira_fireknight×3、hero_hayfa_android×3、hero_oliviatransformed_defaultdeatheffect_officer×3、hero_oliviatransformed_defaultdeatheffect_timewalker×3、bat_bite_joker×3、hero_hannahrevolver_exorcist×3、pet_erdeneeagle_huntingdragon×3、nordic_octopus×3、rl_lizardalchemist×3、pet_robothagaren×2、hero_akaisha_skull×2、hero_katherine_honey×2、west_eagle×2、twins_abubu×2、ger_gunguy×2、ger_laserufo×2、magic_armorstatue×2、nordic_dwarffighter×2、jpn_tengo1×2、forest_whiteelvessacrifice×2、hero_yufeng_yinyang×2、nordic_werwolf×2、hero_penhaligon_starwar×2、hero_oliviatransformed_defaultdeatheffect_groot×2、pet_fatcat×2、forest_swordsbear×2、grandknight_axasheirmelee×2、jpn_kappa×2、magic_whitewitch×2、forest_rabbitfather×2、hero_seebee_nutcracker×2、forest_darkelvessacrifice×1、final_asura1×1、jpn_behemothblue×1、jpn_behemothred×1、hero_akaisha_princess×1、forest_darkelvesbattlemage×1、hero_penhaligon_gianthead×1、jpn_umbrella×1、moye×1、moye_breaktarget×1、hero_oliviatransformed×1、rl_rapierrooster×1、rl_stoneheart×1、west_sheriff×1、arab_stoneman×1、jpn_tanagashima×1、forest_wolfleader×1、arab_fatstatue×1、pet_25boy×1、pet_realnursingbot×1、arab_wizard×1、ger_doctormachines×1、arab_whiterobe×1、forest_darkcentaur×1、forest_darkunicorn×1、hero_hannahshotgun×1、jpn_toudninja×1、jpn_shinobi×1、magic_ancientwitch×1、magic_broomwitch×1、evil_princessdragon×1、hero_quanhuying_kongfumaster×1、rl_birdmistress×1、rl_nobellizard×1、hero_akaisha_robin×1、jpn_samurai×1、blackgrandknight_axasheir×1、jpn_tengo0×1、west_boomfat×1、west_firewoman×1、west_manicminer×1、west_morgan×1、west_shotgunman×1、west_swordsman×1、forest_whitecentaur×1

## 3 特效本体的复用杠杆（root 被几个 owner 共用）

- 唯一 root **2910** 个・只属于 1 个 owner 的 1832 个・被≥2 owner 共用的 169 个。
- 共用榜：`default`（16 主/16 册）、`cut`（6 主/9 册）、`firejet`（6 主/8 册）、`unit_pet`（6 主/7 册）、`bulletrelease`（5 主/11 册）、`holyenergyhit`（5 主/7 册）、`blinkdust`（5 主/6 册）、`drillingmonkeyrelease`（5 主/6 册）、`seebee_oneslash`（5 主/5 册）、`shockwave`（4 主/8 册）、`arrowrelease`（4 主/8 册）、`slashlight`（4 主/7 册）、`grenadesrelease`（4 主/6 册）、`needlerelease`（4 主/6 册）

## 4 变体后缀（≥3 次・同 F2 §2.8 相对口径）

`christmas`×159、`batch`×69、`springfestival`×41、`effect`×41、`zombie`×39、`xiangliu`×36、`queen`×33、`magician`×32、`god`×29、`wolf`×27、`asura`×27、`omega`×27、`fireknight`×24、`ninja`×24、`rabbit`×23、`glacier`×23、`cat`×21、`exorcist`×20、`android`×20、`captain`×20、`texture`×20、`protector`×18、`dragon`×18、`dragonarmor`×17、`cowgirl`×17、`skull`×17、`blacksteel`×17、`superboss`×17、`springfes`×16、`musketeer`×16、`1`×16、`joker`×16、`rock`×16、`tennis`×16、`relics`×15、`purple`×15、`princess`×15、`swimsuits`×15、`professor`×14、`2`×14

## 5 逐组明细

### `graphiceffectgroup`

- owner Top：`hero_adira`×101、`hero_seebee`×95、`hero_hayfa`×74、`hero_gangdan`×71、`hero_feiyu`×68、`hero_alessia`×66、`hero_hannah`×64、`hero_quanhuying`×61
- root Top：`holylight`×14、`bigtitsangel_ball`×10、`thunder`×10、`circle_display`×9、`kow_bottom`×9、`icepiece`×9、`firejet`×8、`cut`×8、`thundercombo_zhaoguang`×8、`holyenergyhit`×7
- 后缀 Top：`christmas`×136、`zombie`×39、`springfestival`×38、`xiangliu`×32、`queen`×27、`magician`×27、`wolf`×26、`omega`×26

### `skillreleasegroup`

- owner Top：`hero_oliviatransformed_defaultdeatheffect_christmas`×23、`hero_katherine`×17、`hero_quanhuying`×17、`hero_ixchel`×14、`hero_youzi`×10、`hero_akaisha`×9、`hero_adeline`×8、`asura_guidao`×8
- root Top：`fireballrelease`×11、`bulletrelease`×11、`arrowrelease`×8、`drillingmonkeyrelease`×6、`grenadesrelease`×6、`fireballrelease_1`×6、`needlerelease`×6、`bigneedlerelease`×5、`defaultbulletrelease`×5、`leicha`×5
- 后缀 Top：`christmas`×16、`god`×7、`queen`×6、`swimsuits`×6、`astronaut`×5、`magician`×5、`blueberry`×4、`magicboss`×4

### `graphiceffecttextureseparatelygroup`

- owner Top：`hero_quanhuying`×7、`hero_bunny`×5、`hero_heyao_crystal`×5、`hero_oliviatransformed_defaultdeatheffect_christmas`×5、`hero_katherine`×5、`hero_seebee`×4、`hero_uliana`×3、`hero_katherine_assistant`×2
- root Top：`default`×16、`unit_pet`×7、`olivia`×4、`seebee`×4、`uniteffect`×4、`hannah`×2、`hayfa`×2、`asura`×2、`uliana`×2、`effectatlas`×2
- 后缀 Top：`batch`×69、`texture`×20、`effect`×15、`christmas`×7、`glow`×3、`01`×3、`1`×3、`randomtexture`×3

### `charactereffectgroup`

- owner Top：`jpn_yamato`×3、`pet_livingcat`×2、`knight_libeluece`×2、`hero_annice_springfestival_hammer`×1、`magic_jack_attack`×1、`hero_hillding_warrior_black`×1、`nw_commando`×1、`hero_heyao_crystal`×1
- root Top：`crithourglass`×2、`frozentouch`×2、`shadowman`×2、`shirenmaozhua`×2、`shouhuan`×2、`sourcefortune`×2、`trailce_rage`×2、`wuhun`×2、`jade`×2、`amber`×1
- 后缀 Top：`relics`×14、`animationonly`×3、`gold`×1、`rage`×1、`ties`×1、`jinyiwei`×1

### `buffprefabgroup`

- owner Top：`magic_jack_attack`×9、`hero_feiyu`×7、`hero_uliana`×5、`hero_kilulu`×4、`hero_adeline_magicboss`×4、`hero_akaisha`×3、`hero_hillding`×3、`hero_selenis`×3
- root Top：`speeddown05debuff`×2、`accumulateconfused`×1、`adiraalwayspowerbuff`×1、`sunmarkdebuff`×1、`airkissdebuff`×1、`trapelementaldebuff`×1、`trapenhancedbuff`×1、`trapenhanceddebuff`×1、`annciemodemark`×1、`armorpenetrationdebuff`×1
- 后缀 Top：

### `battletexteffectgroup`

- owner Top：
- root Top：`all`×1
- 后缀 Top：

### `commoneffectspritesgroup`

- owner Top：
- root Top：`all`×1
- 后缀 Top：

### `curseprefabgroup`

- owner Top：
- root Top：`all`×1
- 后缀 Top：

### `meleffectprefabgroup`

- owner Top：
- root Top：`all`×1
- 后缀 Top：

