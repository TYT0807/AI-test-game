# F2 角色/怪物全量档案（S47・票F）

> 源锚＝`D:/Create/Game/_distill_raw/202612041634122_com.chillyroom.zhmr.aligames.apk`・md5 全值 `b312b34d7bb1c1922b92e164e4ddbffc`・1,090,405,026 B（`anchor.json` 已核）・⛔ 写该目录・只读流式取 entry。
> 元数据面＝票E 五张 jsonl（同字节源）・色板面＝`f2_palette.jsonl`（自写 ASTC 解码・T6 同口径・只落聚合数）。

## 2.1 总览

- unit bundle **533**・其中带动作册 **491**（92.1%）・无册 **42**。
- clip **4773**・帧引用 **39757**・每 clip 帧数 p10=4／**p50=8**／p90=14／max=96。
- 帧数量级档（按 clip）：微≤3=8.5%／短4-6=33.1%／中7-12=42.2%／长13-24=15.0%／极长25+=1.3%。
- 派系（`unit_<派系>_`）分布：`hero`×226（动画214）、`forest`×26（动画26）、`jpn`×26（动画25）、`ger`×23（动画20）、`pet`×23（动画16）、`arab`×22（动画20）、`magic`×21（动画18）、`nordic`×17（动画16）、`west`×17（动画16）、`nw`×15（动画15）、`machine`×14（动画12）、`moye`×12（动画12）、`rl`×12（动画12）、`cn`×11（动画10）、`firedance`×10（动画9）、`asura`×9（动画8）、`tinybot`×6（动画6）、`bat`×4（动画4）

## 2.2 动作覆盖矩阵（派系 × 词根・单元＝含该词根的册数）

| 派系 | 册数 | idle | run | beHit | defaultDeath | combo | cutDeath | attack | skill | backJump | backAvoid | frontAvoid | forwardJump | backRoll | forwardRoll |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `hero` | 214 | 210 | 211 | 204 | 176 | 82 | 0 | 71 | 43 | 43 | 45 | 45 | 43 | 34 | 34 |
| `forest` | 26 | 25 | 23 | 25 | 22 | 22 | 20 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `jpn` | 25 | 25 | 20 | 21 | 22 | 16 | 9 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| `ger` | 20 | 16 | 13 | 12 | 8 | 11 | 7 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `pet` | 16 | 16 | 13 | 9 | 5 | 4 | 4 | 6 | 3 | 1 | 0 | 0 | 1 | 0 | 0 |
| `arab` | 20 | 20 | 16 | 15 | 16 | 7 | 11 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| `magic` | 18 | 18 | 15 | 16 | 13 | 1 | 0 | 12 | 6 | 0 | 0 | 0 | 0 | 0 | 0 |
| `nordic` | 16 | 16 | 15 | 15 | 12 | 15 | 12 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| `west` | 16 | 16 | 12 | 14 | 13 | 12 | 13 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `nw` | 15 | 15 | 15 | 15 | 12 | 8 | 11 | 6 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| `machine` | 12 | 6 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `moye` | 12 | 12 | 5 | 5 | 6 | 4 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| `rl` | 12 | 12 | 9 | 12 | 11 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| `cn` | 10 | 10 | 10 | 10 | 10 | 8 | 9 | 0 | 0 | 6 | 0 | 0 | 0 | 0 | 0 |
| **全体** | 491 | 475 | 422 | 405 | 358 | 218 | 109 | 102 | 66 | 51 | 48 | 48 | 44 | 34 | 34 |

- 必备集（≥50% 册）：`idle`、`run`、`beHit`、`defaultDeath`・次常见（25%–50%）：`combo`×218

## 2.3 轴心／尺寸惯例

- `m_PixelsToUnits`：100.0×462、None×28、75.0×1（`None`＝该册无可解 Sprite・非另一档位）
- 众数 pivot（x,y）分布：(0.5,0.0)×43、(0.52,0.0)×22、(0.58,0.0)×20、(0.48,-0.0)×17、(0.56,0.0)×17、(0.59,-0.0)×12
- 帧尺寸量级：帧宽 p50=42.0／帧高 p50=47.0（逐册中位的全局中位）・长宽比 p50=0.87／p90=1.61。
- 页尺寸档位：p50=480×640・最大页=`unit_forest_mandolin`(1440x3152)、`unit_hero_adira_wolf`(2004x1916)、`unit_magic_bossDemonForm`(1552x2452)（按贴图名去重・`b5m_page_frames.jsonl`）。
- 剪影稳定度（逐册）：w_rng p50 全局中位=11.0・h_rng=5.0・帧间位移 p50 中位=2.0・整段同尺寸占比中位=0.0%。

## 2.4 换皮组（动作骨架复用）

- **clip 名＋帧数全序列一致**的组：**69 组**、涉及 **230 册**。
  - 12 册・clip=13・`unit_hero_penhaligon.asset`、`unit_hero_penhaligon_gianthead.asset`、`unit_hero_penhaligon_gianthead_separation.asset`、`unit_hero_penhaligon_infantry.asset`、`unit_hero_penhaligon_infantry_separation.asset`、`unit_hero_penhaligon_separation.asset`
  - 7 册・clip=17・`unit_hero_gangdan.asset`、`unit_hero_gangdan_christmas.asset`、`unit_hero_gangdan_dragonarmor.asset`、`unit_hero_gangdan_gianthead.asset`、`unit_hero_gangdan_gladiatus.asset`、`unit_hero_gangdan_skeleton.asset`
  - 7 册・clip=8・`unit_hero_hannahrevolver.asset`、`unit_hero_hannahrevolver_blackhat.asset`、`unit_hero_hannahrevolver_detective.asset`、`unit_hero_hannahrevolver_exorcist.asset`、`unit_hero_hannahrevolver_exorcist_ex.asset`、`unit_hero_hannahrevolver_movie.asset`
  - 7 册・clip=8・`unit_hero_hannahshotgun.asset`、`unit_hero_hannahshotgun_blackhat.asset`、`unit_hero_hannahshotgun_detective.asset`、`unit_hero_hannahshotgun_exorcist.asset`、`unit_hero_hannahshotgun_exorcist_ex.asset`、`unit_hero_hannahshotgun_movie.asset`
  - 7 册・clip=8・`unit_hero_hannahsniper.asset`、`unit_hero_hannahsniper_blackhat.asset`、`unit_hero_hannahsniper_detective.asset`、`unit_hero_hannahsniper_exorcist.asset`、`unit_hero_hannahsniper_exorcist_ex.asset`、`unit_hero_hannahsniper_movie.asset`
  - 7 册・clip=14・`unit_hero_hillding.asset`、`unit_hero_hillding_flowerman.asset`、`unit_hero_hillding_gianthead.asset`、`unit_hero_hillding_inferno.asset`、`unit_hero_hillding_inferno_red.asset`、`unit_hero_hillding_warrior.asset`
  - 7 册・clip=7・`unit_hero_katherine.asset`、`unit_hero_katherine_assistant.asset`、`unit_hero_katherine_bloodymary.asset`、`unit_hero_katherine_honey.asset`、`unit_hero_katherine_magician.asset`、`unit_hero_katherine_professor.asset`
  - 7 册・clip=14・`unit_hero_seebee.asset`、`unit_hero_seebee_ashloo.asset`、`unit_hero_seebee_asura.asset`、`unit_hero_seebee_evilslash.asset`、`unit_hero_seebee_ghostface.asset`、`unit_hero_seebee_gianthead.asset`
- 词根集合一致的组：**74 组**、涉及 **366 册**（较宽口径・含帧数不同的换皮）。
- **贴图页复用**（页名＋尺寸被多册引用）：**14 组**・涉及 30 册次・其中**跨派系 6 组**：`unit_fireDance_glitterBall`→firedance/moye；`unit_forest_mandolin`→forest/moye；`unit_grandknight_axasheir`→grandknight/moye；`unit_grandknight_axasheirMelee`→grandknight/moye；`unit_hero_ruthven_god_crazy`→hero/ruthven；`unit_witch_cheap`→moye/witch
- **色板指纹全等**（尺寸＋12 族分布＋可见 RGB＋抽样数）跨册相同：**15 组**（＝同一张解码结果被多册引用或同素材二次打包）・例：512x1024→unit_moye_breaktarget_ju.asset/unit_moye_breaktarget_luo.asset/unit_moye_breaktarget_nian.asset/unit_moye_breaktarget_yuan.asset；896x852→unit_asura_tianrendao.asset/unit_asura_tianrendao_max.asset；128x72→unit_firedance_glitterball.asset/unit_moye_breaktarget.asset；1440x3152→unit_forest_mandolin.asset/unit_moye_mandolin.asset；600x2476→unit_grandknight_axasheir.asset/unit_moye_axasheir.asset；544x1828→unit_grandknight_axasheirmelee.asset/unit_moye_axasheirmelee.asset
- 判读（供批 11）：对方并非每怪独占美术——骨架靠换皮（上两条）、页面靠跨派系复用；风格差异主要体现在 **色板族・帧数档・装扮词素** 三处（见 2.6／2.7／2.8）。

## 2.5 附属特效面（三条客观线索・不含名字猜测）

- **线索 A・特效名 clip**（词根落在 43 个特效名集合内）：册 **36/491（7.3%）**・clip 总数 **43**・高频：`born`×23、`laser`×10、`portal`×4、`drop`×4、`summon`×1、`flash`×1
- **线索 B・特效名图集页**（页名含 effect/particle/gradient/laser…）：册 **6**・页 **9**・例：`unit_flash_bat`、`unit_ger_laserUFO`、`unit_ger_laserUFO_plus`、`unit_hero_katherine_bloodymary`、`geisha_summon_fan_death_blue`、`unit_west_boomFat`
- **线索 C・跨包帧引用**（该册 Sprite 名前缀不在自己的页名集合内＝帧来自别包/特效页）：册 **33/491**・帧 **2592/38094（6.8%）**。
- 逐册明细见 `f2_units.jsonl` 的 `eff_roots`／`eff_pages`／`n_ext_frames` 字段。

## 2.6 色板族（自写 ASTC 解码・T6 同口径・聚合数）

- 覆盖：贴图 **541** 张・抽样不透明像素 **10,622,709** 个（stride=4）。
- 全局色相族占比：红=26.5%、绿=8.0%、青=7.8%、橙=7.5%、柠檬=7.3%、紫=7.3%、蓝=7.1%、黄=7.0%、蓝紫=6.4%、青绿=6.0%、蓝青=5.2%、品红=3.8%
- 暖冷比（暖像素/冷像素）全局中位=1.45・中性（低饱和）占比中位=20.7%。
- 明度分布（8 档・暗→亮）全局：9／15／14／12／10／12／11／18

### 逐怪风格卡片（按单 clip 最大帧数排序・前 14 册・全 491 册逐册字段见 jsonl）

| 册 | 派系 | clip | 帧数 p50/max | 档 | 主色族(占比) | 中性% | 暖冷 | 可见RGB | 页×帧 |
|---|---|---|---|---|---|---|---|---|---|
| `unit_jpn_geisha_main.asset` | jpn | 10 | 16/96 | 长13-24 | 红=28%／紫=27% | 11.8 | 2.31 | 5809 | 2×212 |
| `unit_jpn_geishasummonfan.asset` | jpn | 3 | 32/58 | 极长25+ | 红=25%／蓝=9% | 36.7 | 2.08 | 195 | 5×90 |
| `unit_hero_annice.asset` | hero | 8 | 6/51 | 短4-6 | 红=26%／紫=7% | 21.1 | 1.71 | 3879 | 1×97 |
| `unit_hero_annice_christmas.asset` | hero | 8 | 6/51 | 短4-6 | 红=24%／柠檬=8% | 22.7 | 1.62 | 4781 | 1×97 |
| `unit_arab_stoneboss.asset` | arab | 10 | 12/48 | 中7-12 | 蓝紫=24%／红=21% | 1.5 | 0.78 | 2842 | 1×147 |
| `unit_asura_xiuluodao.asset` | asura | 7 | 16/48 | 长13-24 | 蓝紫=24%／红=19% | 9.3 | 0.75 | 8246 | 1×144 |
| `unit_rl_heartlessknight.asset` | rl | 24 | 10/41 | 中7-12 | 红=18%／柠檬=16% | 4.6 | 1.96 | 3832 | 3×298 |
| `unit_asura_rendao.asset` | asura | 8 | 15/40 | 中7-12 | 红=27%／柠檬=13% | 33.0 | 3.81 | 2382 | 1×151 |
| `unit_hero_seebee_dracula.asset` | hero | 15 | 5/40 | 短4-6 | 红=24%／紫=15% | 25.5 | 3.66 | 3430 | 1×145 |
| `unit_asura_tianrendao_max.asset` | asura | 8 | 17/39 | 长13-24 | 红=30%／青绿=12% | 4.5 | 2.23 | 7468 | 1×147 |
| `unit_asura_xiuluodao_max.asset` | asura | 9 | 15/38 | 长13-24 | 青绿=10%／紫=9% | 76.3 | 0.98 | 391 | 1×157 |
| `unit_jpn_tengo1.asset` | jpn | 16 | 10/36 | 中7-12 | 红=25%／蓝青=18% | 22.0 | 0.81 | 5860 | 1×178 |
| `unit_moye_tengu.asset` | moye | 17 | 8/36 | 中7-12 | 红=25%／蓝青=18% | 21.6 | 0.81 | 5750 | 1×169 |
| `unit_nw_major.asset` | nw | 9 | 12/36 | 短4-6 | 红=11%／青=7% | 48.0 | 1.32 | 4175 | 1×112 |

## 2.7 逐怪风格档案（派系级汇总・逐册见 `f2_units.jsonl`）

> 一张表看三件：帧数量级档（供帧表 spec v2 定档）・轮廓／尺寸特征（供剪影参照）・色板族（供批 11「怪物各有自己的风格」）・色板面＝541 页全解码（0 件失败）、无未就绪派系。

| 派系 | 动画册 | clip | 帧p50 | 微≤3 | 短4-6 | 中7-12 | 长13-24 | 极长25+ | 帧宽×高 p50 | 长宽比 p50 | 位移 p50 | 同尺寸% | 主色族(占比) | 中性% | 暖冷比 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| `hero` | 214 | 2782 | 8 | 12% | 33% | 42% | 13% | 0% | 42x47 | 0.9 | 2.5 | 0 | 红=29%／青=9% | 20.2 | 1.51 |
| `forest` | 26 | 203 | 8 | 0% | 39% | 45% | 15% | 1% | 42x46 | 0.82 | 1.58 | 0 | 红=16%／黄=15% | 6 | 0.97 |
| `jpn` | 25 | 190 | 9 | 2% | 40% | 35% | 20% | 4% | 49x58 | 0.81 | 1.58 | 0 | 红=31%／紫=13% | 20.6 | 1.82 |
| `ger` | 20 | 101 | 8 | 6% | 45% | 39% | 10% | 1% | 42x48 | 0.88 | 1.12 | 0 | 红=27%／蓝=14% | 34.9 | 1.4 |
| `pet` | 16 | 105 | 8 | 5% | 40% | 50% | 6% | 0% | 45x47 | 1 | 1.58 | 0 | 红=18%／绿=11% | 22.9 | 1.48 |
| `arab` | 20 | 159 | 9 | 1% | 33% | 47% | 17% | 2% | 34x45 | 0.82 | 1.41 | 0 | 红=19%／蓝紫=14% | 24.7 | 1.02 |
| `magic` | 18 | 124 | 7 | 3% | 41% | 48% | 8% | 0% | 36x57 | 0.61 | 1.12 | 0 | 红=31%／青=13% | 6.3 | 1.69 |
| `nordic` | 16 | 126 | 8 | 0% | 36% | 43% | 21% | 1% | 54x45 | 1.24 | 1.12 | 0 | 红=23%／黄=10% | 16.6 | 1.49 |
| `west` | 16 | 127 | 9 | 1% | 30% | 38% | 30% | 2% | 39x48 | 0.81 | 1.12 | 0 | 红=28%／蓝=16% | 24 | 1.37 |
| `nw` | 15 | 127 | 8 | 1% | 35% | 44% | 20% | 1% | 46x53 | 0.83 | 1.5 | 0 | 红=29%／青=9% | 49.6 | 1.32 |
| `machine` | 12 | 24 | 12 | 0% | 50% | 46% | 0% | 4% | 28x41 | 0.7 | 3.04 | 0 | 红=38%／柠檬=8% | 15.7 | 1.83 |
| `moye` | 12 | 61 | 12 | 2% | 23% | 43% | 26% | 7% | 42x49 | 0.95 | 2.06 | 0 | 红=21%／黄=18% | 21.6 | 1.95 |
| `rl` | 12 | 126 | 8 | 12% | 24% | 48% | 12% | 4% | 39x55 | 0.79 | 1.41 | 0 | 红=23%／紫=12% | 9 | 1.91 |
| `cn` | 10 | 111 | 10 | 5% | 32% | 32% | 29% | 3% | 38x44 | 0.8 | 1.41 | 0 | 红=26%／青=10% | 30.5 | 1.17 |
| `firedance` | 9 | 43 | 8 | 9% | 23% | 49% | 14% | 5% | 49x49 | 1 | 1 | 0 | 绿=21%／红=21% | 22.1 | 0.85 |
| `asura` | 8 | 70 | 15 | 0% | 16% | 29% | 39% | 17% | 95x88 | 0.94 | 3.04 | 0 | 红=22%／柠檬=16% | 9.3 | 2.23 |
| `tinybot` | 6 | 14 | 8 | 50% | 0% | 50% | 0% | 0% | 22x27 | 0.81 | — | 0 | 红=20%／绿=11% | 25.7 | 1.34 |
| `bat` | 4 | 30 | 6 | 7% | 57% | 37% | 0% | 0% | 27x46 | 0.62 | 2.24 | 0 | 红=54%／蓝=19% | 20.9 | 1.43 |
| `其余小派系` | 32（22 派系） | 250 | 8 | 11% | 26% | 40% | 20% | 3% | 54x55 | 0.95 | 1.8 | 0 | 红=27%／绿=15% | 19.6 | 1.41 |
| `全体` | 491 | 4773 | 8 | 8% | 33% | 42% | 15% | 1% | 42x47 | 0.87 | 2 | 0 | 红=26%／绿=8% | 20.7 | 1.45 |

- 派系切分＝`unit_<派系>_<名>` 的第一段・共 40 段・单列门槛取动画册 ≥4・小派系（1–3 册）合并成一行以免看不清・逐册档案在 `f2_units.jsonl`（含每册 `palette` 字段）。
- 位移 p50＝clip 内相邻帧包围盒中心位移的中位（px）・同尺寸%＝该派系 clip 中「全帧同尺寸」占比的中位。

## 2.8 换皮变体特征词频（按骨架实测・非命名猜测）

- 组内相对基名（同骨架最短信件名）的变体词素：69 个不同词素・来自 43/69 个换皮组。
- 高频词素（出现册数・跨几基名）：`christmas`×11/11基、`gianthead`×7/6基、`separation`×7/2基、`exorcist`×6/3基、`blackhat`×5/5基、`groot`×5/5基、`officer`×5/5基、`sailor`×5/5基、`timewalker`×5/5基、`detective`×4/4基、`movie`×4/4基、`police`×4/4基、`ex`×3/3基、`warrior`×3/2基、`infantry`×2/1基、`soul`×2/1基、`starwar`×2/1基、`wonderbrush`×2/1基、`inferno`×2/1基、`red`×2/2基、`magician`×2/2基、`zombie`×2/2基、`technology`×2/2基、`ninja`×2/2基
- 跨基名复用的词素（＝通用装扮／形态集）：`christmas`、`gianthead`、`exorcist`、`blackhat`、`groot`、`officer`、`sailor`、`timewalker`、`detective`、`movie`、`police`、`ex`

## 2.9 口径洞

- 59 个 Sprite type-tree walk 失败（6 bundle）・未计入帧统计。
- 460 个 Sprite 的贴图在 `unit_` 之外的 bundle・页归属不可解（1.2% 帧）。
- 无动作册的 42 个 bundle＝机器件/场景件/纯静态件・其 clip 面为空是事实、不是漏读。名录（前 20）：`unit_arab_fatstatue.spriteatlas`、`unit_arab_lamp.psd`、`unit_asura_guidao.psd`、`unit_cn_chen.psd`、`unit_ex_halloweenrobot_defaultdeatheffect.prefab`、`unit_firedance_firesoldier.png`、`unit_ger_doctormachines.spriteatlas`、`unit_ger_greenrobot_defaultdeatheffect.prefab`、`unit_ger_silverrobot_defaultdeatheffect.prefab`、`unit_hero_akaisha.psd`、`unit_hero_hillding_warrior.psd`、`unit_hero_hillding_warrior_black.psd`、`unit_hero_oliviatransformed_defaultdeatheffect.prefab`、`unit_hero_oliviatransformed_defaultdeatheffect_christmas.prefab`、`unit_hero_oliviatransformed_defaultdeatheffect_groot.prefab`、`unit_hero_oliviatransformed_defaultdeatheffect_officer.prefab`、`unit_hero_oliviatransformed_defaultdeatheffect_sailor.prefab`、`unit_hero_oliviatransformed_defaultdeatheffect_timewalker.prefab`、`unit_hero_quanhuying.psd`、`unit_hero_ruthven.png`
- 色板族为 **stride=4 抽样**（每行每 4 列取一・仅 alpha≥128 像素计族）・可见RGB 计数在抽样口径下偏小・只用于横向比较、不作绝对色数结论。

