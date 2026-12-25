# SPR99・主理人核验・票1b 收口（注释零行・面 f958f22c）＋冻结表五十三取・v1（主理人・12-25）

- 依裁①（`SPR99_主理人核验_票1b判收_与三候转裁_v1.md`）：编程侧改 5 处假因果注释（零代码行）→ `game_main.gd` 8bb75091 → **f958f22c**（`git diff --stat` 仍 +34/−0・diff 全为 `#` 注释行／原两处代码行未动）。
- **S99E 复跑**（编程侧 13:39 起・headless）：两趟 **E1=`a67ff557`**・problems=0・done 11 段同集・`[SMOKE-BG]` 形制等・`SAMPLE filter=4`・`MIPS img_mips=10 img_has=true`・IMPORT 8／非 floor 0・净零 → **绿**。
- ⚠ 照记（假红一例）：13:34 那一趟 r2 判红（E1=`9f929281`）——根因＝该趟 r2 烟雾**多走了一层**（r2 log 4 条 `[SMOKE-META] fingerprint`，多一行 `floor=3 …`；r1 3 条），而 `lg_fp9` 是对**全部** fingerprint 行拼串 md5 ⇒ 趟走得更远即漂。非产品回归（注释改动零代码行），照记「E1 指纹对趟长敏感」这一尺性脆弱点，候后议。
- **冻结表五十三取**：五十二取 `8ae1bb66` → **`20d84972`**（39/39 OK；恰漂 1 行 `scripts/game_main.gd` 2eb226f3→**f958f22c**；8 枚 `floor_*.png.import` 不在 39 枚 .gd 表内）。备份 `_tools/spr48_scene/pre_五十三取_SPR21-FROZEN_8ae1bb66.md5`。
- 下一手＝票2（hero128 图集 v3 接线・已在队列）→ 判收 → 五十四取。
