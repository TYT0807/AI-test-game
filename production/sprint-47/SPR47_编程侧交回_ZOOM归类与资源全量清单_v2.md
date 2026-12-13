# SPR47 编程侧交回・ZOOM 归类与资源全量清单 v2

- 出件：编程侧・刀号 `r274e`・生成件 `_tools/sp46_quality/r274e_classify_and_inventory.py`・扫描时刻 2026-12-10 15:08:30
- 本件号由「已存在的前序件数 ＋ 1」自动派生・⛔ 手写版本串
- 承件（现扫 pin）：口径对账件 v4 `4cf2cb59`・合并清单 v3 `9bf2de88`（只 pin・⛔ 动表体）・本件补 v4 遗留的两格：§一 的「注释/打印」判定・§资源段的「逐件清单」

## 一、ZOOM 归类（主理人 13:4x §一 判定口径落实）

判定口径原文：**看 `ZOOM`/`zoom` 是否出现在字符串字面量或注释里**——在＝注释/打印；作为标识符参与运算、赋值或作实参＝语义。

实现＝逐行三态字符扫描（码区 `c`／字符串字面量 `s`／注释 `m`，逐字符推进・处理引号与反斜杠转义），再对每次命中取其所处状态；行级取「任一命中落在码区即语义」。命令原文（同 v4）・`grep -rniE '\bzoom\b' --include='*.gd' --include='*.tscn' scripts scene tests project.godot` 与把 `'\bzoom\b'` 换成 `'zoom'`。

| 口径 | 行数 | 注释/打印 | 语义 |
|---|---|---|---|
| 字面・词边界 | 7 | **3** | **4** |
| 字面・子串（不设边界） | 8 | **4** | **4** |

- 与主理人自纠后的判断逐字对上（词边界 **3＋4**・子串 **4＋4**）・原「2 行」作废・⛔ 沿用；
- 承件 r274d_v4 §一 用的是「整行是否 `#` 开头／是否含 `print(`」的启发式——结论巧合相同，但 `game_main.gd:1486` 的 zoom 在**字符串字面量内部**而非行首注释，启发式站不住；本件以三态扫描为准，r274d_v4 §一 的注释/打印数按本件读；
- 子串比词边界多的那 1 行＝`scripts/validate.gd:785`・归**注释/打印**・原因＝zoom 夹在标识符里，`\b` 左侧是下划线（词字符）故词边界抓不到；
- 逐行（子串 8 行・含命中位置；「词边界」列标该行是否也在 7 行集合内）：

| 文件:行 | 类（本口径） | zoom 出现处 | 也在词边界 7 行 | 原句 |
|---|---|---|---|---|
| `scripts/game_main.gd:67` | 语义 | 码区@7 | 是 | `const ZOOM := 3.0` |
| `scripts/game_main.gd:1242` | 注释/打印 | 注释@45 | 是 | `## V-12 拍摄几何（s514 D-7）：靶 sprite 的显示区换算到画框像素（ZOOM=3.0 已在 viewport 的 canvas 变换里）。` |
| `scripts/game_main.gd:1486` | 注释/打印 | 字符串@103 | 是 | `print("[SMOKE-V12] CAL frame=%d seed=%d fps=pinned60 delta_smoothing=disable window=300 ` |
| `scripts/game_main.gd:1487` | 语义 | 码区@46 | 是 | `_smoke_frame, int(Game.rng.seed), v12_vp, ZOOM, str(hud.visible), _v12_pose(v12_t),` |
| `scripts/game_main.gd:5423` | 语义 | 码区@9・码区@24・码区@30 | 是 | `camera.zoom = Vector2(ZOOM, ZOOM)` |
| `scripts/game_main.gd:5436` | 语义 | 码区@8・码区@23・码区@29・注释@58 | 是 | `_pcam.zoom = Vector2(ZOOM, ZOOM) # pcam 会接管 Camera2D 的 zoom` |
| `scripts/player.gd:706` | 注释/打印 | 注释@85 | 是 | `## 主角显示缩放双态（源格 128 现依 SPR45 **v4 §一·五**・此开关沿自上一代施工单、该单已由主理人删除）：128 vs 现网 `TILE=16`／`ZOOM` |
| `scripts/validate.gd:785` | 注释/打印 | 注释@43 | 否（多出的那行） | `## 生产闸 ⛔ 携带「这批故意不管」的名单——归档宣告留在 _tools/s46_zoom128/gate_asset_registry.py 人工维护。` |

## 二、资源 PNG 全量清单（113 枚・⛔ 排除规则・供工坊两侧对账）

- 主口径＝**递归 `resources/**` ＝ 113**（`os.walk` 遍历与 `find` 命令同数）・本侧 ⛔ 剔除任何件・⛔ 按名字／按目录猜工坊口径；
- 待对账的两处差：总枚数 113 vs 工坊 **106**（差 7）・`32x32` 本侧 **27** vs 工坊 **26**（差 1）；
- **本侧排除规则原文＝无**。计数口径只有两条：① 后缀 `.png`（大小写不敏感）；② 起点 `resources/` 递归到底。不排 `test`／`draft`／`unused`、不排子目录、不按是否在 `data.gd` 里被引用而取舍——所以 7 枚的差只能来自工坊侧的排除规则或起点不同，逐件清单见 §二.2，两侧直接 diff 即可定位；
- 尺寸桶（共 19 桶・求和＝113）・命令原文：`find resources -name '*.png' | wc -l` ＝ 113・尺寸逐件读 IHDR 前 24 字节（`struct.unpack('>II')`）・⛔ 采信文件名：
  `16x16`＝56・`32x32`＝27・`32x16`＝9・`32x40`＝3・`20x16`＝2・`32x28`＝2・`96x192`＝2・`12x12`＝1・`16x22`＝1・`20x8`＝1・`240x48`＝1・`24x32`＝1・`320x180`＝1・`384x32`＝1・`512x512`＝1・`512x768`＝1・`64x64`＝1・`64x80`＝1・`64x96`＝1；
- `16x16`＝56・`32x32`＝27 两桶与 v4 对账件同数（自证本件与 v4 是同一批文件）。

### 二.1 `32x32` 的 27 枚（工坊差的那 1 枚最可能在这批里）

| # | 文件 |
|---|---|
| 1 | `resources/texture/generated/prop_barrel.png` |
| 2 | `resources/texture/generated/prop_barrel_hit.png` |
| 3 | `resources/texture/generated/prop_pillar.png` |
| 4 | `resources/texture/generated/prop_totem.png` |
| 5 | `resources/texture/generated/secret_wall.png` |
| 6 | `resources/texture/generated/stairs.png` |
| 7 | `resources/texture/jie_shou_overlay.png` |
| 8 | `resources/texture/monsters/beholder.png` |
| 9 | `resources/texture/monsters/demon.png` |
| 10 | `resources/texture/monsters/dragon.png` |
| 11 | `resources/texture/monsters/faerie.png` |
| 12 | `resources/texture/monsters/flameskull.png` |
| 13 | `resources/texture/monsters/goblin.png` |
| 14 | `resources/texture/monsters/imp.png` |
| 15 | `resources/texture/monsters/knight.png` |
| 16 | `resources/texture/monsters/minotaur.png` |
| 17 | `resources/texture/monsters/mush.png` |
| 18 | `resources/texture/monsters/ogre.png` |
| 19 | `resources/texture/monsters/orc.png` |
| 20 | `resources/texture/monsters/plant.png` |
| 21 | `resources/texture/monsters/skeleton.png` |
| 22 | `resources/texture/monsters/skeleton_king.png` |
| 23 | `resources/texture/monsters/slime.png` |
| 24 | `resources/texture/monsters/vampire.png` |
| 25 | `resources/texture/monsters/wolf.png` |
| 26 | `resources/texture/monsters/wraith.png` |
| 27 | `resources/texture/monsters/zombie.png` |

### 二.2 全量 113 枚（工坊可逐行对齐自己的名单）

| # | 文件 | 尺寸 |
|---|---|---|
| 1 | `resources/texture/generated/boss_prism_core.png` | 24x32 |
| 2 | `resources/texture/generated/boss_prism_death_shard.png` | 16x16 |
| 3 | `resources/texture/generated/boss_prism_shard.png` | 12x12 |
| 4 | `resources/texture/generated/cellar_bg.png` | 320x180 |
| 5 | `resources/texture/generated/chest_closed.png` | 20x16 |
| 6 | `resources/texture/generated/chest_open.png` | 20x16 |
| 7 | `resources/texture/generated/door_closed.png` | 32x28 |
| 8 | `resources/texture/generated/door_open.png` | 32x28 |
| 9 | `resources/texture/generated/icon_affix_armor.png` | 16x16 |
| 10 | `resources/texture/generated/icon_affix_boom.png` | 16x16 |
| 11 | `resources/texture/generated/icon_affix_death.png` | 16x16 |
| 12 | `resources/texture/generated/icon_affix_mender.png` | 16x16 |
| 13 | `resources/texture/generated/icon_affix_ranged.png` | 16x16 |
| 14 | `resources/texture/generated/icon_affix_shield.png` | 16x16 |
| 15 | `resources/texture/generated/icon_affix_swift.png` | 16x16 |
| 16 | `resources/texture/generated/icon_chain.png` | 16x16 |
| 17 | `resources/texture/generated/icon_codex.png` | 16x16 |
| 18 | `resources/texture/generated/icon_crit.png` | 16x16 |
| 19 | `resources/texture/generated/icon_dice.png` | 16x16 |
| 20 | `resources/texture/generated/icon_guard.png` | 16x16 |
| 21 | `resources/texture/generated/icon_mod_barren.png` | 16x16 |
| 22 | `resources/texture/generated/icon_mod_glass.png` | 16x16 |
| 23 | `resources/texture/generated/icon_mod_overload.png` | 16x16 |
| 24 | `resources/texture/generated/icon_mod_rage.png` | 16x16 |
| 25 | `resources/texture/generated/icon_mod_silent.png` | 16x16 |
| 26 | `resources/texture/generated/icon_mod_swarm.png` | 16x16 |
| 27 | `resources/texture/generated/icon_pierce.png` | 16x16 |
| 28 | `resources/texture/generated/icon_resonance.png` | 16x16 |
| 29 | `resources/texture/generated/icon_suffix.png` | 16x16 |
| 30 | `resources/texture/generated/icon_venom.png` | 16x16 |
| 31 | `resources/texture/generated/merchant_0.png` | 32x40 |
| 32 | `resources/texture/generated/merchant_1.png` | 32x40 |
| 33 | `resources/texture/generated/merchant_2.png` | 32x40 |
| 34 | `resources/texture/generated/pedestal.png` | 16x22 |
| 35 | `resources/texture/generated/prop_barrel.png` | 32x32 |
| 36 | `resources/texture/generated/prop_barrel_hit.png` | 32x32 |
| 37 | `resources/texture/generated/prop_pillar.png` | 32x32 |
| 38 | `resources/texture/generated/prop_spike.png` | 32x16 |
| 39 | `resources/texture/generated/prop_totem.png` | 32x32 |
| 40 | `resources/texture/generated/prop_vine.png` | 16x16 |
| 41 | `resources/texture/generated/relic_bigbullet.png` | 16x16 |
| 42 | `resources/texture/generated/relic_bounce.png` | 16x16 |
| 43 | `resources/texture/generated/relic_drone.png` | 16x16 |
| 44 | `resources/texture/generated/relic_eye.png` | 16x16 |
| 45 | `resources/texture/generated/relic_fang.png` | 16x16 |
| 46 | `resources/texture/generated/relic_frost.png` | 16x16 |
| 47 | `resources/texture/generated/relic_heart.png` | 16x16 |
| 48 | `resources/texture/generated/relic_mag.png` | 16x16 |
| 49 | `resources/texture/generated/relic_radar.png` | 16x16 |
| 50 | `resources/texture/generated/relic_thorn.png` | 16x16 |
| 51 | `resources/texture/generated/secret_wall.png` | 32x32 |
| 52 | `resources/texture/generated/stairs.png` | 32x32 |
| 53 | `resources/texture/generated/wpn_arc.png` | 16x16 |
| 54 | `resources/texture/generated/wpn_bw_beat.png` | 16x16 |
| 55 | `resources/texture/generated/wpn_bw_dial.png` | 16x16 |
| 56 | `resources/texture/generated/wpn_bw_fang.png` | 16x16 |
| 57 | `resources/texture/generated/wpn_bw_hammer.png` | 16x16 |
| 58 | `resources/texture/generated/wpn_bw_key.png` | 16x16 |
| 59 | `resources/texture/generated/wpn_bw_latch.png` | 16x16 |
| 60 | `resources/texture/generated/wpn_bw_ledger.png` | 16x16 |
| 61 | `resources/texture/generated/wpn_bw_quiet.png` | 16x16 |
| 62 | `resources/texture/generated/wpn_bw_rake.png` | 16x16 |
| 63 | `resources/texture/generated/wpn_bw_ring.png` | 16x16 |
| 64 | `resources/texture/generated/wpn_bw_seam.png` | 16x16 |
| 65 | `resources/texture/generated/wpn_bw_silt.png` | 16x16 |
| 66 | `resources/texture/generated/wpn_bw_slack.png` | 16x16 |
| 67 | `resources/texture/generated/wpn_bw_tide.png` | 16x16 |
| 68 | `resources/texture/generated/wpn_fushe.png` | 32x16 |
| 69 | `resources/texture/generated/wpn_guanglei.png` | 32x16 |
| 70 | `resources/texture/generated/wpn_launcher.png` | 32x16 |
| 71 | `resources/texture/generated/wpn_liechi.png` | 32x16 |
| 72 | `resources/texture/generated/wpn_ml_cleaver.png` | 16x16 |
| 73 | `resources/texture/generated/wpn_ml_needle.png` | 16x16 |
| 74 | `resources/texture/generated/wpn_railgun.png` | 32x16 |
| 75 | `resources/texture/generated/wpn_rifle.png` | 32x16 |
| 76 | `resources/texture/generated/wpn_sh_bulwark.png` | 16x16 |
| 77 | `resources/texture/generated/wpn_shotgun.png` | 32x16 |
| 78 | `resources/texture/generated/wpn_sp_thorn.png` | 16x16 |
| 79 | `resources/texture/generated/wpn_swarm.png` | 16x16 |
| 80 | `resources/texture/generated/wpn_th_kunai.png` | 16x16 |
| 81 | `resources/texture/generated/wpn_wd_whisper.png` | 16x16 |
| 82 | `resources/texture/generated/wpn_zhushan.png` | 32x16 |
| 83 | `resources/texture/generated/虫群2.png` | 96x192 |
| 84 | `resources/texture/hero128_atlas.png` | 512x768 |
| 85 | `resources/texture/icon.png` | 512x512 |
| 86 | `resources/texture/jie_shou_overlay.png` | 32x32 |
| 87 | `resources/texture/monsters/beholder.png` | 32x32 |
| 88 | `resources/texture/monsters/demon.png` | 32x32 |
| 89 | `resources/texture/monsters/dragon.png` | 32x32 |
| 90 | `resources/texture/monsters/faerie.png` | 32x32 |
| 91 | `resources/texture/monsters/flameskull.png` | 32x32 |
| 92 | `resources/texture/monsters/goblin.png` | 32x32 |
| 93 | `resources/texture/monsters/imp.png` | 32x32 |
| 94 | `resources/texture/monsters/knight.png` | 32x32 |
| 95 | `resources/texture/monsters/minotaur.png` | 32x32 |
| 96 | `resources/texture/monsters/mush.png` | 32x32 |
| 97 | `resources/texture/monsters/ogre.png` | 32x32 |
| 98 | `resources/texture/monsters/orc.png` | 32x32 |
| 99 | `resources/texture/monsters/plant.png` | 32x32 |
| 100 | `resources/texture/monsters/shadow.png` | 20x8 |
| 101 | `resources/texture/monsters/skeleton.png` | 32x32 |
| 102 | `resources/texture/monsters/skeleton_king.png` | 32x32 |
| 103 | `resources/texture/monsters/slime.png` | 32x32 |
| 104 | `resources/texture/monsters/vampire.png` | 32x32 |
| 105 | `resources/texture/monsters/wolf.png` | 32x32 |
| 106 | `resources/texture/monsters/wraith.png` | 32x32 |
| 107 | `resources/texture/monsters/zombie.png` | 32x32 |
| 108 | `resources/texture/wraithswarm.png` | 96x192 |
| 109 | `resources/texture/动态瓦片.png` | 64x96 |
| 110 | `resources/texture/浮游炮.png` | 384x32 |
| 111 | `resources/texture/爆炸特效.png` | 240x48 |
| 112 | `resources/texture/瓦片.png` | 64x64 |
| 113 | `resources/texture/道具ui.png` | 64x80 |

## 三、边界声明

1. 只读＋只新建本表与本日志・⛔ 改 `.gd`／`resources/**`／`addons/**`・⛔ commit／push・⛔ 删件・⛔ 回改历史 log；
2. 写权区＝`_tools/sp46_quality/` ＋ `production/sprint-47/`・产物 ⛔ 落 `spr42_gemini_inbox/`・⛔ 落 `spr47_scene/`；
3. 资源枚数用 113 作主口径（主理人 13:4x §五）・⛔ 改数・⛔ 与工坊合并成一个数，两侧清单齐了再定主口径；
4. 归类只重算不覆写・承件 v4／r274c 原样入册・本件是 r274d_v4 §一 启发式的更准替代（主理人裁口径时已认可结论相同）。

