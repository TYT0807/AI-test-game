# SPR101・主理人令・票1 场外黑块修（PhantomCamera 限位）・编程侧 v1（主理人・12-30）

- 令源＝作者 12-30 反馈：「我对于现在的背景很不满意，游戏里面的场景是不合理不融洽的，**游戏场景外是黑块**，但是注意不要一起同质了，不然会闪眼睛」。
- 现读基：HEAD `2e0e232`（S100 全闭；冻结表五十八取 `741ea153`）／`game_main.gd` a27a5135／`player.gd` ce06a42c。
- 现读（根因）：`_build_camera()`（`game_main.gd:7050` 一带）给 `camera.limit_left/top/right/bottom` 设了 `0/0/ARENA_W*TILE/ARENA_H*TILE`，但镜头实际由 `_pcam`（`PCam2D`＝PhantomCamera2D・:7062–7066・`follow_mode=SIMPLE`・`follow_damping=false`）接管；**PhantomCamera2D 自己的 `limit_left/top/right/bottom` 默认 ±10,000,000**（addon `phantom_camera_2d.gd:445-461`）・`_set_limit_clamp_position()` 用它的 `_limit_sides`（:1070-1073）⇒ 未夹 ⇒ 玩家贴边时视域越出 arena ⇒ 露出 clear 色（深灰＝作者看到的「黑块」）。
- 做：`_build_camera()` 里给 `_pcam` 设 `limit_left = 0`／`limit_top = 0`／`limit_right = ARENA_W * TILE`／`limit_bottom = ARENA_H * TILE`（与 `camera.limit_*` 同值同源；⛔ 动 zoom／follow 参数）。
- 验：ENVBASE E1 `a67ff557` 不漂・problems=0・三族归零・done 11 段；新收据族（⛔ 动在册 `[SMOKE-CAM]` 形制）：`[SMOKE-CAM-LIMIT] l=%d t=%d r=%d b=%d`（`_smoke` 下一次）；**真窗 1 趟 ≤60s**：拍贴边/角落房（如 boss 房最左/最上缘），机检「帧最外圈 48px 带内像素 == clear 色 枚=0」（并报实测枚数）＋主窗 Read 目视。
- 约束：⛔ 置顶・单实例 guard・沙箱 APPDATA・跑完即退・⛔ 改玩法/数值/rng・⛔ commit／push／刷冻。额度⑲：起窗次数上限＝1（≤60s）；返工额度＝2。交：`game_main.gd` 新面号＋简报（票1）→ 主窗判收 → 冻结表五十九取。
