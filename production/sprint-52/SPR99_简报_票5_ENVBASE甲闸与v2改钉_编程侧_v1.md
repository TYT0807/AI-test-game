# SPR99・简报・票5 ENVBASE 甲闸推在册（N=1500）＋v2 改钉（c91e3ea4）・编程侧 v1（编程侧・12-25 17:15）

- 令面＝`production/sprint-52/SPR99_主理人令_票5_ENVBASE物理拍推在册与v2改钉_编程侧_v1.md`（23 行・§A／§B／§验与交）。
- 命名卫生：本件是**编程侧票5**。同目录 `SPR99_主理人核验_票5判收与取乙候补裁_v1.md`＝帧表窗那条票5（乙路 9 格＋草稿图集），与本票无关，勿混。
- **交：** A・9 枚现役腿 `WANT_V2` ffdc99fc→**c91e3ea4**；B・5 枚现役腿 ENVBASE 串尾挂 **`SMOKE_TICK_BUDGET=1500`**；先验＝S99K 四变体俱吃满 N=1500；抽跑＝`run_s99h.sh` 改后**全绿**（E1 `a67ff557`×5・problems=0・done 段齐・`[SMOKE-BUDGET]` 收据在盘・同码双跑同指纹）；静态复验＝S99L **绿・硬红枚=0**（零夹带行级 diff 对照 `_backup`）。⛔ 未 commit／push／刷冻（交主窗）。
- **产品侧零改**：player `8a93d525`／assets `c22a45c3`／game_main `387ec15d`／atlas `2d96e35f`／atlas.import `457f3272`；`git status --porcelain -- scripts`＝**0 行**。冻结表不刷（39 枚 .gd 零改＝仍五十五取 `439b9735`）。

## §A・WANT_V2 改钉（令面 10 枚 → 实改 9 枚）

令面点 10 枚，但 `spr99/run_s99j.sh` 的 `WANT_V2` **在票4 就已是 c91e3ea4**，它另有的 3 处 `ffdc99fc` 全是自证文本（103 FACE／218 OLDV2PIN／222 PEND）＝令面明禁动。逐处看过 ⇒ 净授权改动＝**9 枚钉行**，与 §7-3 裁「9 枚在册腿一行替换」一致。

| 件 | 钉行 | 改前面 | 改后面 |
|---|---|---|---|
| `spr98/run_s98a.sh` | 49 | befafb47 | **09f84f96** |
| `spr98/run_s98b.sh` | 66 | ab17d208 | **23e2ddff** |
| `spr98/run_s98c.sh` | 66 | 4ebd34a4 | **3ae9d3b7** |
| `spr99/run_s99a.sh` | 26 | e2fd4faa | **6cb3ff9b** |
| `spr99/run_s99b.sh` | 44 | ac393e18 | **8010691d** |
| `spr99/run_s99e.sh` | 31 | bc5e3b5d | **847ad0fd** |
| `spr99/run_s99f.sh` | 41 | a9fae07a | **1d477324** |
| `spr99/run_s99g.sh` | 31 | 647ca0e7 | **742e6780** |
| `spr99/run_s99h.sh` | 35 | 08125f19 | **2048f81a** |

- 禁动件对照（现读）：`run_s99i.sh` **1f3af4e1**（＝票4 交件面）・`run_s99j.sh` **2f83539e**（＝票4 交件面）＝与改前备份**逐字节等・差异行 0/0**（S99L §SEC4 证）。
- 真窗腿（s98c／s99b／s99f）只改钉、**未重跑**（令面「⛔ 重跑（不烧窗）」照办）。
- 改后 census：`^WANT_V2="c91e3ea4"` 在点名 9 枚各 1 处＝OK；全仓残留 `^WANT_V2="ffdc99fc"`＝**0 枚**。

## §B・在册 ENVBASE 挂甲闸（5 枚・历史 48 枚零改）

5 枚 `^ENVBASE=` 行原文（行号 s98a:42／s99a:23／s99e:28／s99g:24／s99h:27），改前→改后逐字节：

```
改前＝ENVBASE="SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=$RULER"
改后＝ENVBASE="SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_START_BUFFER=1 SMOKE_ATTACH=1 SMOKE_DIE=1 SMOKE_RESIDUE=1 SMOKE_RESIDUE_RULER=$RULER SMOKE_TICK_BUDGET=1500"
```

- 只在既有行内追加、**不增删行**（S99L：全书差异行合计 改前侧 14＝4×1＋5×2・改后侧 14・非点名差异行 **0**＝零夹带）。
- 全局账：在册 `^ENVBASE=` 总 **53** 枚・带甲闸 **5** 枚・不带 **48** 枚＝89 枚历史腿的 ENVBASE **一枚未动**。
- `token` 每枚恰 1 处（⛔ 双挂）；`FPBASE="a67ff557"`／`RULER=9000`／段枚预期行（20 枚）改前后逐件等＝判据面未随改动。

## §先验・S99K 四变体 @ N=1500（全 headless・12 趟累计）

`out/s99k_pretain.txt`（表原文・每行一趟）・`logs/s99k_budget_rows.txt`：

| 变体 | rc | tick_budget | phys（漂） | game_time | fp行 | floors | done 段 | problems | 三族 | fp9 | 吃满 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 裸 | 0 | 1500 | 1500（+0） | 50.000 | 3 | 1,1,2 | 11（须11） | 0 | 0/0/0 | a67ff557 | yes |
| +SMOKE_FACING8=1 | 0 | 1500 | 1500（+0） | 50.000 | 3 | 1,1,2 | 12（须12） | 0 | 0/0/0 | a67ff557 | yes |
| +SMOKE_STANCE=1 | 0 | 1500 | 1500（+0） | 50.000 | 3 | 1,1,2 | 11（须11） | 0 | 0/0/0 | a67ff557 | yes |
| +SMOKE_ANIM_PROBE=1 | 0 | 1500 | 1500（+0） | 50.000 | 3 | 1,1,2 | 12（须12） | 0 | 0/0/0 | a67ff557 | yes |

- 四变体探针俱过：FACING8 `checked=21 declared=21`／STANCE `leaks=0・checked=7 declared=7`／ANIM-PLAY `checked=9 declared=9` ⇒ **令面无需另取 N**，1500 全吃满、无「硬塞」。
- S99K 面链：`cfce741e`（绿趟・本表出处）→ `319c52a0`（表序修）→ **`20fd5fcb`**（现读：自锁闸置于截表之前）。
- **自锁已证**：B 落地后再跑 S99K ⇒ `rc=6・ABORT-STATE・0 趟引擎`（该腿只在改前态有效・复跑会双挂 token），且改前表**没被截空**。绿趟 driver 原文在 `logs/s99k_driver.txt.prev-20261225-170118`。
- 证据卫生：`lg_pre_archive` 是 **mv 不是 copy**，自锁腿只归档不重建 ⇒ `out/s99k_pretain.txt`／`logs/s99k_budget_rows.txt` 的现路径曾在盘上缺席。已按 **md5 逐字节等**（`d57015fc…`／`c4903887…`）从 `.prev-20261225-170246`（≡`.prev-20261225-170118`）**复制**回现路径，归档件一律保留、⛔ 删除。

## §抽跑・`run_s99h.sh` 改后全绿（令面「至少一枚全绿」）

`logs/s99h_driver.txt`（RC=0）・`S99H|VERDICT|绿・硬红枚=0`・5 趟全 headless・每趟墙钟 ∼50s 档：

```
r1      [SMOKE-BUDGET] idle_frame=3446 physics_frame=1500 ratio=2.297 game_time=50.000 playing_false_ticks=0 tick_budget=1500 idle_cap=9000
r2      [SMOKE-BUDGET] idle_frame=3480 physics_frame=1500 ratio=2.320 game_time=50.000 playing_false_ticks=0 tick_budget=1500 idle_cap=9000
r3probe [SMOKE-BUDGET] idle_frame=3328 physics_frame=1500 ratio=2.219 game_time=50.000 playing_false_ticks=0 tick_budget=1500 idle_cap=9000
r4stance[SMOKE-BUDGET] idle_frame=3481 physics_frame=1500 ratio=2.321 game_time=50.000 playing_false_ticks=0 tick_budget=1500 idle_cap=9000
r5f8    [SMOKE-BUDGET] idle_frame=3444 physics_frame=1500 ratio=2.296 game_time=50.000 playing_false_ticks=0 tick_budget=1500 idle_cap=9000
```

- `|E1|本腿指纹=a67ff557・须=a67ff557`＝**5 枚逐趟报**；`SEG|r1 段枚=11・r2 段枚=11（须 11）・两趟 done 段集合相同=yes`；r3probe 12／r4stance 11／r5f8 12・新开段与丢失段逐条对上；problems=0・三族归零。
- **定长性质首次在在册腿上成立**：idle 漂 3328↔3481（跨 153 拍）而 `physics_frame` 恒 **1500**・`game_time` 恒 **50.000**＝甲闸吃的是物理拍、与空转计数解耦。同码双跑 r1／r2 段集合逐字节等＝E1 未随漂移动。
- 另一枚抽跑 `run_s99a.sh`：停于**起程钉**（未进引擎・0 趟）・`S99A|VERDICT|红・硬红枚=1`＝`player.gd` 钉 `80c90eeb`（票1 时态）vs 现读 `8a93d525`。**非本票造成**（票3 改 player.gd 后该腿钉未随刷）・⛔ 本窗自改在册钉 ⇒ 照记候主窗裁（S99L J6）。

## §连带破・3 处（⛔ 自改已判收腿的闸・只报＋一行补丁候选候裁）

| # | 现读 | 后果 | 一行补丁候选 |
|---|---|---|---|
| 1 | `run_s99j.sh:220`「钉旧 v2 面的在册腿枚（须9）」现读＝**0** | 该腿复跑此闸必红 1 枚（＝A 落地之必然） | 须9→**须0**・标签改「票5-A 后仍钉旧面的在册腿枚（须0）」 |
| 2 | `run_s99i.sh:116`「本腿基串逐字节≡在册行」现读＝**DIFF** | 该腿（票4③ 改前试行腿）复跑必红 1 枚 | 删该闸或改成只报；其「⛔ 动在册」前提已被令面 B 作废 |
| 3 | `run_s99i.sh:117-119`「在册 ENVBASE 带甲闸的枚（须0）」现读＝**5** | 同上・复跑必红 1 枚 | 须0→**须5** 或改成只报 |
| 4 | `s99a:55`／`s99e:60`／`s99g:66`／`s99h:76` BEGIN 只报行注脚「ENVBASE 枚…（须8）」现读打印 **9** | echo・不判红・陈旧声称 | 注脚（须8）→（须9）（说明行・非判据） |
| 5 | `s99j` 3 处 `ffdc99fc` 自证文本・`s98c` 头注 1 处 `v2=ffdc99fc` | 令面明禁动 ⇒ **未动** | 无（照记） |

## §额度自计＋自我纠错（如实报・⛔ 拿额度当挡箭牌）

- 起窗次数＝**0**（令面上限 0）・全 headless。趟账：S99K 12 趟（粗扫＋四变体绿趟）＋ s99h 抽跑 5 趟＋ S99K 自锁 0 趟＋ s99a 0 趟（起程钉停）＋ S99L 0 趟＝**17 趟**。
- 返工额度＝2，实测**踩 3 轮（超 1 轮）**：轮1 S99K 盘符冒号列拆（`grep -rc | awk -F:` 恒 0・在册 G1 同源）・轮2 S99K f8 漂幅（对 `game_main.gd:717` 坐实后按实测放宽）・轮3 **S99L 首轮判红 13 枚全是我这把尺自己的 bug**（A 段路径拼成 `_tools/_tools`・旧钉 census 未锚定又没排除本件⇒吃进本件变量行・E1 锚串写错・段枚 glob 多拼 `spr`・CONC 汇总行当数据行）。三轮皆**腿侧 probe**、⛔ 未因此动任何在册件或产品件；红趟 driver 保在 `logs/s99l_driver.txt.prev-20261225-171118`・⛔ 抹红迹。超额度 1 轮候主窗处，⛔ 再踩须另批。
- G6 口径本轮再吃一坑（照记入口径）：**全角括号落代码位**（`$((N + DRIFT_MAX））`）＝`bash -n` 报 looking for matching `)'、静默改语义；本轮已按 ASCII 收。

## §交件（三样）

- **简报**＝本件 `production/sprint-52/SPR99_简报_票5_ENVBASE甲闸与v2改钉_编程侧_v1.md`。
- **面**（新写件现读）：`_tools/spr99/_mk_s99k_ab.py`＝**f9dfa7c9**（施工件・写前断言全过・`OK pins=9 envs=5 files=9`）・`_tools/spr99/run_s99k.sh`＝**20fd5fcb**・`_tools/spr99/run_s99l.sh`＝**c29a8400**・`_tools/spr99/_mk_brief_p5_check.py`＝**fcdc429a**（本简报自证件・只读・`CHECK_FAILS=0`＝19 枚面号＋14 处章:行锚＋5 趟收据逐字节子串对盘）；改后 9 枚现役腿面见 §A 表；未动件 `run_s99i.sh 1f3af4e1`／`run_s99j.sh 2f83539e`。
- **日志**：`_tools/spr99/logs/s99l_driver.txt`（绿・硬红枚=0）・`logs/s99l_faces.txt`（11 件逐件差异行与夹带）・`logs/s99h_driver.txt`（抽跑绿）・`logs/s99k_driver.txt.prev-20261225-170118`（先验绿趟原文）・`logs/s99k_driver.txt`（自锁 rc=6 原文）・`logs/s99a_driver.txt`（存量钉红）・`out/s99k_pin_before_after.txt`／`out/s99k_envbase_before_after.txt`／`out/s99l_ab_diffcheck.txt`／`out/s99l_stale_claims.txt`／`out/s99k_pretain.txt`・改前基准=`_backup/_backup_register_20261225T090011Z/sprint-52/`（11 件＋`_manifest.txt`・hashbad=0）。
