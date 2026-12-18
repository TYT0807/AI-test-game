# SPR51・实施单・beholder 三件替换进仓（idle／walk／die）（编程侧）・v1（主理人・12-19）

- 依据：idle `47345bd1`／die `ee230f94`＝换板件判收 PASS（§H502）；walk＝run8-v3 乙案重切判收 PASS（§H591、终面 summary `28518f89`、D10 min 0.7840、touch_edge 0）。
- 🔴 生效条件（⑭ 成对）：票面随电直达即具生效条件・**⛔ 未获电令不得动工**。
- 额度⑲ 分写：起窗 **1**／返工 **2**。

## 一・替换三件（`resources/texture/monsters/`・各 512×64 RGBA・替换非新增）

| 目标 | 现面 | 新面 | 源 |
|---|---|---|---|
| `beholder_idle.png` | `f02ce3d4` | **`47345bd1`** | `_tools/spr49_art/ai_relift/out_f8d_beholder_idle/_strip_beholder_idle_relift8.png`（逐字节复制） |
| `beholder_die.png` | `f7cac897` | **`ee230f94`** | `_tools/spr49_art/ai_relift/out_d8f_beholder_die/_strip_beholder_die_relift8.png`（逐字节复制） |
| `beholder_walk.png` | `b669b706` | **新** | cells `_tools/spr42_gemini_inbox/ailine/s51_run8v2_recheck/cells_r3v3_a/beholder_run_q1..q8_64.png` 行主序 hstack → 512×64 |

- walk 逐格 md5-8（q1→q8）：dd31537b 3c932821 535a7efc d8e4eb27 008829c7 187aa053 9424708d 28f07845
- ⛔ 动 `beholder_hurt.png`（`9622f219` 照旧）・⛔ 动其它家任何件・⛔ 重编码（idle／die 逐字节复制）。
- ⛔ 用换板 run `dcd37a99`（D10 0.6033 不合闸，不用）。
- 改前先备旧三枚（㊓）。`--import` 刷新三枚边车；png 99 不变・remains 3 不动。

## 二・期望

- 三枚新面：idle `47345bd1`／die `ee230f94`（逐字节同源）；walk 逐格 8/8 与 cells 字节等（回切自证）。
- `--import` rc=0；全套件无新增红：`[ERR]`=0・problems=0・E1 指纹 `a67ff557` 不漂・九段 checked==declared；ATTACH png=99 不变。
- 若 SMOKE-DIE／GSHADOW／DIE 探针因 beholder 三件换代而对不上 ⇒ **停报我**（⛔ 自改断言；beholder die 换板件 §H458 硬数过 0.181）。
- 变面白名单（按现读报）：beholder_idle／die／walk 三面 md5 变；边车三枚 uid 若变照报。
- 交件带 session 全串＋实测数 → 我独验 → 判收 → 我刷冻结表＋commit＋push（⛔ 你动冻结表／git）。

## 三・说明

- 本票＝补 S50 遗留：换板三件 §H502 已判收 PASS 但未及进仓；walk 改用 run8-v3（乙案重切）。
