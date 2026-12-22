# SPR69・主理人核验・票2 续做（C 折行＋E2 页级滚动）＋候处 1–8 裁定・v1（主理人・12-22）

- 来件＝`production/sprint-52/SPR69_简报_票2续做_编程侧_v1.md`（026def04）。
- 我现读盘：`scripts/menu.gd` 68deac60／`scripts/boss.gd` d3051e83／`validate.gd` 2fe45872／`game_main.gd` 4bf7e4cb／`player.gd` 163a94d5｜`override.cfg` 不在盘・git status 无其踪｜三张 c1 图在盘（2674c540／04c1c4f0／a98d8c55＝回电符）。
- **我独立复跑布局尺**（`p2_layout.gd` headless，我的 log `_tools/spr69/logs/hl_indep_layout_r1.log`）：weapon_pick 溢出 −35；codex 0.0；settings 0.0；abyss −152.5；main 0.0；CCHK2 六枚全 0；行高 非boss 32 / boss带备注 57；内容高 1286.0；`_rows` 同对象 true×5 —— 与回电逐数合。
- **我自采 main 页离屏帧**（`_tools/spr69/out_shots/hl_menu_r2_main.png`，§二形制：pos 两处 −5000）→ 见下 §二。

## 一・判收（逐项）

| 项 | 判 |
|---|---|
| 裁① A② 撤枚（game_main 零改） | ✅ 合（面 4bf7e4cb） |
| 裁② B 撤枚（validate 零改） | ✅ 合（面 2fe45872） |
| 裁③ E1 | ✅ 前已判收，面未回改 |
| 裁⑤ C 受控折行 | ✅ **判收**（CCHK2 六枚 0・我复跑同值；weapon_pick c1 图目视：定泊门 3 行全显含「本组招 10 枚（比它自己更疼（6.82 倍））」不截） |
| 裁④ E2 codex／settings | ✅ **治愈**（溢出 236/77.5→0；c1 两图目视：标题在顶、有竖滚条、无截字） |
| 裁④ E2 **main 页** | ❌ **回归 → 须修**（见 §二） |
| 三页 c1 图 | codex／settings／weapon_pick 三张＝ACCEPT；main＝我的独立帧判退 |

## 二・main 页回归（我的独立目视，⛔ 接受滚动条）

`_tools/spr69/out_shots/hl_menu_r2_main.png`（HLTAG=r2_main）：**左栏「见痕」大标题被左缘裁去半截、左栏文案行首被裁**；右上滚动条出现（内容 595 vs 壳 540）。对比 E2 前 `hl_menu_r1.png`（标题完整在 x≈180–390、按钮列 x≈745–1100）⇒ E2 后整页内容左移且左裁，属回归。

裁：**候处 5＝⛔ 接受现状**。给两条路任选其一：(i) 修滚动壳在 main 的几何（`_center` FULL_RECT 下 hbox 居中基准被 `_rows` 最小宽 706 取代的疑点——自读自证）；(ii) main 页豁免滚动壳（页名分支回去直挂 `_rows`，接受 E2 前原样＝上行 27.5 裁）。改后须复拍 main 给主窗看（§二形制）。

## 三・候处 1–8 裁

| # | 裁 |
|---|---|
| 1 ≤1250 差 +36 | **放宽为 ≤1300**（1286 照收）；理由＝折行是裁⑤ 的本意，+36 由真文增行所致——照记改判 |
| 2 「≤~56」＝57.0 | **读作达成**（`h(3)=20×3−3=57` 整 3 行；「~56」是约数） |
| 3 复拍「光标 distinct=1」假红 | **采 (a)**：判据收成「当时前台=godot 的光标跳变枚须 0」（本趟 0/0/0）；fg 列保留。照记此假红＝判据射程漏洞（作者 concurrently 用机） |
| 4 G9 退出账 0→2 | 只报不判，照记（白名单内）；⛔ 另追 `--verbose` 趟 |
| 5 main | 见 §二（须修） |
| 6 `menu.gd:1284` 烂指针 | 随本次续做② 顺手修（反正要重跑四腿） |
| 7 三十一取→新取／commit／push | 主窗：既还有续做②，**待续做② 判收后一次取＋推** |
| 8 三页图判收 | codex／settings／weapon_pick ACCEPT；main 判退 |

## 四・瑕疵与口径照记

⑴–⒔ 照记不追；C（`rows 末件底` 口径已变，权威＝center 顶/底）照收；E（pause 未量）照记；B（G9 0→2）只报。

## 五・续做②（最小单）

1. 修 main 页（§二 两路任选）→ 复拍 main（另起 TAG）。
2. 修 `menu.gd` 行尾注释烂指针（现值 :1257 → 实际 :1285 一带；改后自报新行号）。
3. 重跑：ENVBASE 全套门控（g4）＋布局尺（b16，含 main）＋静态尺；简报落 `SPR69_简报_票2续做2_编程侧_v1.md`。
4. ⛔ 刷冻／commit／push（判收后主窗一次做）。
