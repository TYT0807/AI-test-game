# SPR44 切片一 · 裁-144 蓝耗表落盘核对 + 满蓝可发射次数

出单：编程侧　　日期：2026-12-05　　批次：S44
依据：`SPR44_裁定_裁141至150_切片一阻塞项.md` §四 裁-144
数据源：`scripts/weapons.gd`（**实读磁盘**，非自报）
生成器：`production/sprint-44/tools/spr44_ling_cost_check.py`

## 〇、总量核对

- 磁盘武器总数：**29** 把（裁定 §〇 实测 29 ✅）
- 近战（melee/spear/shieldbash）：**5** 把 → `ml_cleaver`、`ml_needler`、`sp_thorn`、`sh_bulwark`、`ml_frostbite`
- 弹幕（projectile/throw/wand）：**24** 把

| kind | 把数 |
|---|---|
| `projectile` | 21 |
| `melee` | 3 |
| `wand` | 2 |
| `spear` | 1 |
| `shieldbash` | 1 |
| `throw` | 1 |

## 一、🔴 裁定表与磁盘的差异

- ✅ id 集合完全对齐：裁定 24 把弹幕 id 全部存在于磁盘且 kind 属弹幕；磁盘 24 把弹幕全部有蓝耗；5 把近战对齐。

## 二、逐把核对（磁盘实值 vs 裁定表）

| id | 名称(磁盘) | kind | dmg 磁盘/裁定 | count 磁盘/裁定 | interval 磁盘/裁定 | 蓝耗/发 | 满蓝可发射次数 |
|---|---|---|---|---|---|---|---|
| `zhushan` | 朱砂笔 | `projectile` | 1 / 1 | 1 / 1 | 0.3 / 0.3 | **2** | **50** |
| `liechi` | 裂髓杵 | `projectile` | 0.7 / 0.7 | 5 / 5 | 0.72 / 0.72 | **5** | **20** |
| `guanglei` | 光雷尺 | `projectile` | 3.5 / 3.5 | 1 / 1 | 0.9 / 0.9 | **9** | **11** |
| `fushe` | 焚舍符匣 | `projectile` | 1.6 / 1.6 | 1 / 1 | 0.85 / 0.85 | **6** | **16** |
| `mw_swarm` | 逐臭蜂 | `projectile` | 0.8 / 0.8 | 1 / 1 | 0.16 / 0.16 | **3** | **33** |
| `mw_arc` | 引雷幡 | `projectile` | 0.6 / 0.6 | 1 / 1 | 0.45 / 0.45 | **4** | **25** |
| `mw_cluster` | 集束榴弹 | `projectile` | 1.6 / 1.6 | 1 / 1 | 0.85 / 0.85 | **8** | **12** |
| `bw_prism_latch` | 定相闩 | `projectile` | 5 / 5 | 1 / 1 | 1.1 / 1.1 | **14** | **7** |
| `bw_seam_light` | 缝光尺 | `projectile` | 1 / 1 | 1 / 1 | 1 / 1 | **5** | **20** |
| `bw_core_hammer` | 敲核槌 | `projectile` | 1.5 / 1.5 | 1 / 1 | 2.4 / 2.4 | **10** | **10** |
| `bw_sixfold_ring` | 六相轮 | `projectile` | 0.35 / 0.35 | 6 / 6 | 0.62 / 0.62 | **6** | **16** |
| `bw_quiet_gauge` | 静默计量表 | `projectile` | 0.5 / 0.5 | 1 / 1 | 0.8 / 0.8 | **3** | **33** |
| `bw_tide_gauge` | 涨潮表 | `projectile` | 0.55 / 0.55 | 1 / 1 | 0.35 / 0.35 | **3** | **33** |
| `bw_clinkant_fang` | 嗔火钤 | `projectile` | 2 / 2 | 1 / 1 | 1.4 / 1.4 | **8** | **12** |
| `bw_slack_half` | 半 slack 铳 | `projectile` | 0.9 / 0.9 | 1 / 1 | 1.1 / 1.1 | **4** | **25** |
| `bw_cinder_rake` | 燼齿耙 | `projectile` | 0.7 / 0.7 | 1 / 1 | 0.85 / 0.85 | **4** | **25** |
| `bw_red_dial` | 红盘指针 | `projectile` | 0.85 / 0.85 | 1 / 1 | 1 / 1 | **4** | **25** |
| `bw_abyss_ledger` | 渊簿 | `projectile` | 4.5 / 4.5 | 1 / 1 | 1.3 / 1.3 | **12** | **8** |
| `bw_half_beat` | 半拍椎 | `projectile` | 0.9 / 0.9 | 3 / 3 | 0.9 / 0.9 | **6** | **16** |
| `bw_black_silt` | 黑泥栓 | `projectile` | 0.6 / 0.6 | 1 / 1 | 0.9 / 0.9 | **3** | **33** |
| `bw_third_key` | 第三钥 | `projectile` | 0.65 / 0.65 | 1 / 1 | 1 / 1 | **4** | **25** |
| `th_kunai` | 三枚锥 | `throw` | 2.2 / 2.2 | 1 / 1 | 0.9 / 0.9 | **7** | **14** |
| `wd_whisper` | 低语法杖 | `wand` | 0.45 / 0.45 | 2 / 2 | 0.9 / 0.9 | **4** | **25** |
| `wd_cinnifuse` | 燃符匣 | `wand` | 2.6 / 2.6 | 1 / 1 | 0.78 / 0.78 | **9** | **11** |

## 三、近战 5 把（裁-144：一律蓝耗 0）

| id | 名称 | kind | mag | reload | 蓝耗 | 满蓝可发射次数 |
|---|---|---|---|---|---|---|
| `ml_cleaver` | 断水阔刃 | `melee` | 4 | 0.9 | **0** | **∞（不耗蓝）** |
| `ml_needler` | 密针 | `melee` | 7 | 0.8 | **0** | **∞（不耗蓝）** |
| `sp_thorn` | 荆刺 | `spear` | 3 | 1.1 | **0** | **∞（不耗蓝）** |
| `sh_bulwark` | 稳壁 | `shieldbash` | 3 | 1.3 | **0** | **∞（不耗蓝）** |
| `ml_frostbite` | 寒髓杵·霜枝 | `melee` | 4 | 0.95 | **0** | **∞（不耗蓝）** |

## 四、满蓝可发射次数（floor(100 ÷ 蓝耗)，供主理人校准）

| 蓝耗/发 | 满蓝可发射次数 | 武器 |
|---|---|---|
| **2** | **50** | `zhushan` |
| **3** | **33** | `mw_swarm`、`bw_quiet_gauge`、`bw_tide_gauge`、`bw_black_silt` |
| **4** | **25** | `mw_arc`、`bw_slack_half`、`bw_cinder_rake`、`bw_red_dial`、`bw_third_key`、`wd_whisper` |
| **5** | **20** | `liechi`、`bw_seam_light` |
| **6** | **16** | `fushe`、`bw_sixfold_ring`、`bw_half_beat` |
| **7** | **14** | `th_kunai` |
| **8** | **12** | `mw_cluster`、`bw_clinkant_fang` |
| **9** | **11** | `guanglei`、`wd_cinnifuse` |
| **10** | **10** | `bw_core_hammer` |
| **12** | **8** | `bw_abyss_ledger` |
| **14** | **7** | `bw_prism_latch` |

⚠️ 上表是**纯算术**（`floor(100 ÷ 蓝耗)`），⛔ 不含任何实跑。
   「满蓝可发射次数」在实机里还受 `interval` / `count` / 换弹等影响，本单不改这些。

## 五、🔴 裁定表 dmg/count/interval 与磁盘不符项

- ✅ 24 把的 dmg / count / interval 与磁盘**逐字一致**，无转录错。

## 六、⚠️ 名称口径提示

裁-144 表用的是**切片四的新名**（朱砂符／直尺／散火符／闷铃／连珠符／朱砂针／双响铳），
磁盘现名仍是旧名（朱砂笔／光雷尺／集束榴弹／静默计量表／涨潮表／红盘指针／半 slack 铳）。
**本单不做武器改名**（切片四），故上表「名称(磁盘)」列一律填磁盘现名，id 为准。

