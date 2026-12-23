# SPR71・主理人补拍・多分辨率与切页（离屏无感）・v1（主理人・12-23）

- 器具＝`_tools/spr71/mr_shot.gd`（主窗自写・§二形制：hidden→过拍→(−5000,−5000)→show→set_size→装 game.tscn→show_page→取图；临时 override.cfg 跑完即删、git status 无它）。
- 四趟（各 rc=0・`_tools/spr71/out_mr/`）：
  - `mr_main_1920x1080.png`：window=(1920,1080)・visible_rect=(960,540) 逻辑不变・img 1920×1080・colors 1570
  - `mr_main_2560x1440.png`：window=(2560,1440)・img 2560×1440・colors 1883
  - `mr_codex_1600x900.png`：window=(1600,900)・img 1600×900・colors 1251
  - `mr_weapon_pick_1280x720.png`：window=(1280,720)・img 1280×720・colors 1047
- 目视（主理人 Read）：
  - 1600×900 codex：标题/排架底图/滚动条/正文清楚，缩放比例正确（无裁切新增）。
  - 1920×1080 main：见痕＋标题图＋按钮列等比放大正常；顶部「开始游戏」半截＝**主菜单既有 27.5 上裁**（与 1280 一致・E2 前原样・S71 未动・照记）。
- 判：多分辨率（16:9 预设 1280/1600/1920/2560）stretch 成立（逻辑 960×540 恒・像素随窗缩放）；切页照旧；无新缺陷。
