# SPR95・简报・真窗实机实拍・编程侧・v1（编程侧・12-24）

- 起工授权＝主窗 `production/sprint-52/SPR94_主理人核验_票1判收与SPR95起工_v1.md` §「下一步：SPR95 票1 真窗实机实拍（起工）」＋作者 12-24 判断栏真窗开禁原话「可以一直开，我后续一段时间要去考试，你别给我电脑爆破了就行」。
- 照令执行：真窗（正常显示、⛔ 离屏无感）、⛔ 置顶、单实例串行不叠跑、`--fixed-fps 60` 钉帧（限幅）、跑完即退不空转、两趟之间留 20 s 空档。⛔ 改数值／机制／代码；⛔ force-clear。
- 判收权在主窗。本件只报实测，⛔ 自宣通过。

## 〇 交付件面号表（现读・`_tools/` 在 gitignore 外⇒面号即身份）

| 件 | 面 md5-8 | 字节 |
|---|---|---|
| `_tools/spr95/run_s95.sh`（腿件・v3） | `4b730460` | 8521 |
| `_tools/spr95/parse_s95.py`（只读映射器） | `4575107a` | 5553 |
| `_tools/spr95/logs/driver_s95_try1_abort.txt`（失败尝试①driver） | `79612352` | 1485 |
| `_tools/spr95/logs/driver_s95_try2_s95a_only.txt`（失败尝试②driver・含 s95a 全量） | `1a69785c` | 2977 |
| `_tools/spr95/logs/driver_s95_menu.txt`（menu 腿 driver） | `b1efd899` | 2385 |
| `_tools/spr95/logs/real_s95a.log`（campaign-real 真窗引擎 log） | `1f3ca453` | 44295 |
| `_tools/spr95/logs/real_s95b.log`（menu 真窗引擎 log） | `97d43a5b` | 23833 |
| `_tools/spr95/logs/real_guard_s95a.txt` / `_s95b.txt` / `_s95a_try1.txt` | `74a6a3b3` / `bf608120` / `19f0ffa5` | 190 ×3 |
| `_tools/spr95/logs/shots_map_s95.txt`（shot↔态映射＋IHDR） | `2dd89eca` | 7583 |
| `_tools/spr95/logs/manifest_s95.txt`（全件面号表・55 行） | 写后现读 | — |
| `_tools/spr95/shots/s95a/`（34 枚 png＋produced.txt） | 见 manifest | — |
| `_tools/spr95/shots/s95b/`（4 枚 png＋produced.txt） | 见 manifest | — |

本简报自身面号＝写后现读，随回电报主窗。

## 一 额度⑲ 与闸（如实入账）

- **额度⑲＝2 趟**：`s95a`（campaign-real・autopilot・真窗）、`s95b`（menu・真窗）。串行，间隔 20 s（`S95|GAP` 行）。
- 起前 guard rc=0 ×2：s95a 面 `74a6a3b3`、s95b 面 `bf608120`，尺件 `guard_instance.sh`＝`51cb89e3`（⛔ 动）。
- 进程计数收口口径＝PowerShell `Get-Process` 精确计数：两趟 BEFORE/AFTER 皆 `godot-exact-ps=0 godot-substr-tasklist=0`。
- **两次未花额度的失败尝试**（证据另存、⛔ 覆写）：
  1. try1＝腿件 `set -u` 陷阱：`local tag="$1" dir="$SHOTS/_foreign_$tag"` 同行右引左，bash 先展开后赋值 ⇒ `tag: unbound variable`，**引擎未起**（driver `79612352`）。
  2. try2 的 s95b＝env 闸拦下：menu 臂 ENVN 漏 `SMOKE_SEED` ⇒ `sd=0≠1`，闸红退 5、**引擎未起**（driver `1a69785c`）。修＝menu 臂补 seed、`WANTN=4`。
- s95a 首跑（try2）已花额度 1 趟并留全量证据；本件 §二–§四 的 s95a 数据即该趟（log `1f3ca453`），**⛔ 重跑补拍**。

## 二 窗口分辨率／fps／仿真时间（实测）

| 量 | 值 | 来源 |
|---|---|---|
| 捕获帧 IHDR | **1280×720**（38 枚全同） | `shots_map_s95.txt` 逐枚 IHDR |
| project.godot 声明 | viewport 960×540、stretch `canvas_items`/`keep`、无 window override | `project.godot:29-32` |
| OS 逻辑桌面 | 1707×960（物理 2560×1440@150%） | `Screen.PrimaryScreen.Bounds` 现读 |
| idle/render 帧／实秒 | ≈**1.35×10²**（s95a：死亡帧≈4200 于 ~31 s 实；杀前 9600 帧于 ~69 s 实）；s95b ≈9.4×10¹（1500 帧／16 s・含启动） | driver 时刻＋repro trace 帧号 |
| 物理步 | 60 Hz（`--fixed-fps 60` 钉） | 腿件 launch 行 |
| 仿真时间／实秒 | ≈4.4–4.5（s95a：t=139.1 于 ~31 s 实） | `[SMOKE]`/DONE 行 |
| 帧↔sim 斜率 | 30.2 帧／sim 秒＝(1/60)×time_scale(2.0) 的倒数 | repro trace 9300 帧↔129.1 sim 秒 |

- 1280×720 与 960×540 同宽高比、纯放大 1.3333×。**该放大由哪一级产生（OS 缩放／Godot content-scale）本票未坐实，⛔ 猜**；只报「声明 960×540、实测捕获 1280×720」两数。

## 三 五态实拍（目视坐实・⛔ 只看文件名）

| 态 | 件 | 帧／simT | 画面要点（目视） |
|---|---|---|---|
| 主菜单 | `s95b/dungeon_shot_0.png`（另 1–3＝frame 300/450/600 同页） | 150／t=5.0 | 「见痕」＋ROGUELIKE・六道拾痕录；九行菜单（开始游戏/每日挑战/深渊档·通关解锁/印记/器选/解锁/图鉴/设置/退出游戏）；分享码 `20261224-5A5263`；页脚「v1.1 · Sprint 11 · 按 Esc 暂停」 |
| 战斗房 | `s95a/dungeon_shot_0.png` | 300／t=10.0・room (0,1) combat | 生命 3/3・灵光 90/100・弹药·可开火 90 次·炸弹 2；击杀 7・连杀 ×7；底部操作提示行（鼠标左键 射击/右键 炸弹/空格 技能/Q 切换/E 购买/R 重抽/Esc 暂停）；右上小地图 |
| 圣所三卡 | `s95a/dungeon_shot_upgrade_1.png`（另 `_upgrade_2.png`） | 面板开瞬 | 三卡＝生命强化【生存】/雷火补给【元素】/悬铃调音【生存】，按 1/2/3；「按 R 刷新（15 残响，每次升级一次）」；HUD 灵光 52/100・第 1 层・精英・击杀 13 |
| f1 boss 房 | `s95a/dungeon_shot_12.png` | 3900／t=131.0・room (2,1) boss | 「第 1 层・BOSS」；岩岩虫之王血条近满；生命 3/4・灵光 16/100；击杀 23・连杀 ×5；「极限过载!」横幅 |
| 结算屏 | `s95a/dungeon_shot_13.png` … `_31.png`（19 枚同族） | 4200–9600／t 冻结 139.1 | 「你倒下了」；存活 02:19・击杀 25・第 1 层；最终得分 633；本局残响 22・结晶 +0；「按 R 重新开始／返回主菜单」 |

- 目视抽验 6 枚（menu×2、combat、upgrade、boss、settle）＝真合成帧、字字可读；其余 32 枚按同族尺寸/面号归族，**⛔ 逐枚目视**。
- 五态齐；「能拿多少拿多少」⇒ 共 38 枚（s95a 34＋s95b 4）。

## 四 进程起止／净零／零改动

- **s95a**：起 12-24 13:36:28；`[SMOKE-CAMPAIGN-REAL] DONE` 见 poll 32 s；postdone 持 40 s 拍结算帧；杀 13:37:38–40（leg rc=1）；`_smoke_frame` 0→9600。
- **s95b**：起 12-24 13:42:00；`--quit-after 1500` 自退（leg rc=0・跑完即退）；止 13:42:16；16 s。
- **他窗目录净零**：两趟皆 `foreign before=8 after=8 restore_mismatch=0`；本趟 38 枚按 mtime>T0 搬入 `shots/`，备份逐字节还原。
- **零改动**：scripts 十件＋`project.godot` 面 BEFORE==AFTER（`43cc35cb`/`e8aae699`/`318a62e1`/`27a57588`/`31c358d7`/`96d44e6b`/`274b72a1`/`c6bfc5fb`/`017ce106`/`43c7b65a`/`eed0440a`）；冻结核 `7c6572a2`；guard 尺件 `51cb89e3`。⛔ 改代码／数值／机制。
- 引擎 log 卫生：s95a 44295 B／574 行／CRLF 574／SCRIPT ERROR 0；s95b 23833 B／211 行／CRLF 211／SCRIPT ERROR 0。

## 五 观测面局限（只报・不裁）

1. **tasklist 截断＝空心闸病例**：Windows `tasklist` 把 IMAGE NAME 截到 25 字符，`godot.windows.opt.tools.64.exe`（30 字符）永不耐截 ⇒ 全名 grep 恒 0（实测：本机最长映像名皆 25 字符）。try1/try2 的 BEFORE/AFTER「0」**不作证据**；本票收口改用 PowerShell `Get-Process` 精确计数（runner `4b730460`）。在册 guard 用子串 `godot` 匹配、不受截断影响，**⛔ 动它**。
2. **同 seed 不同轨迹**：s95a 死于 t=139.1，远早于 SPR94 头less 趟（270–430 sim 秒）；真窗渲染改变帧交错，属正常方差。本票只拍图，**⛔ 借它下行为结论**。
3. **图外灰区**：1280×720 下相机视域宽于房间，战斗帧左/右出现大片纯灰（图外区）；只报，不裁是否要修。
4. **s95b 无 repro trace**：menu 臂未挂 `SMOKE_REPRO_TRACE` ⇒ 映射表 simT 列为 `-`，态识别靠 `[SMOKE]` 行；frame↔t 锚缺。
5. **结算屏冗余**：#13–#31 共 19 枚画面近乎全同（`Game.time` 冻结于 139.1、overlay 续渲染）；报告取 `_13` 为代表，余作冗余备份。
6. **主菜单是覆在活局上的页**：`SMOKE_MENU` 不暂停（`menu.gd:76-78`），局在遮罩下继续跑；遮罩 0.985 不透明 ⇒ 观感即主菜单，但「纯菜单静态页」本票未拍。
7. **1280×720 缩放来源未坐实**（§二）：只报声明值与实测值两数。

## 六 一句话

真窗可开、可拍、可退：两趟串行真窗、38 枚 1280×720 合成帧覆盖主菜单／战斗房／圣所三卡／f1 boss 房／结算屏五态，他窗净零、零代码改动、额度⑲ 如实 2 趟；两处闸病例（tasklist 截断、menu 臂漏 seed）如实入账并已修。