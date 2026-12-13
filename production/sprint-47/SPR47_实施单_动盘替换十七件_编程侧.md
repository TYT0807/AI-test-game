# SPR47・实施单・动盘替换十七件・编程侧（v1）

> 票源＝主理人 §H133 裁定（批 10 十七件全齐・候替换）。先例口径＝`_tools/s47_wire4/`（v5 接线票・全套跑通）＋§H125／§H130／§H131 三条新铁律。
> 本票＝**纯美术面逐字节替换**：⛔ 动任何 `.gd`・⛔ 动 data.gd・⛔ 刷冻结表・⛔ git・⛔ 给新件加 tint・⛔ 续采样。

## 〇・🔴 硬前置（违一条即整票作废重开）

1. **逐字抄环境变量**（§H125 铁律）：SMOKE 趟 env＝`SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1 SMOKE_OATH_GRANT=1`＋`--quit-after 3200`・跑前 `rm -f "$ISO"/_smoke_*.cfg*`；census 趟＝`-s res://_tools/s47_wire17/s47w17_wire_census.gd --quit-after 400`。⛔ 凭记忆拼。
2. **E1 九行禁并集**（§H130）：比对＝行内容＋出现顺序逐字；做形状统计时按行宽分形（174＝12345 血统×5・205＝777 血统×4・序 B A A B B B B A A），登记一律行宽＋血统名双记・⛔ 裸字母。
3. **moving_ticks 不逐字比对**（§H131）：只判区间 [480,483]＋failed=0；[SMOKE-NAV]／[SMOKE-CAM]／[SMOKE-E]／[SMOKE-LOOP]／[SMOKE-STALL] 与时间戳同族不比对。
4. **pre/ 必带 .gdignore**（车 127 事故＋§H125 乙裁定扩展）：`_tools/s47_wire17/pre/` 落空 .gdignore・即便快照全是非 .gd 尾。
5. **版本隔离**（坑二十七）：SFX=__$STAGE・重跑换新名・⛔ 覆写⛔ 删旧件・崩证留盘。
6. 隔离 APPDATA＝`_tools/_appdata_wire17/$STAGE`・作者真实档前后 ISO-CHECK 逐字同・⛔ 沾。

## 一・十七件清单（源指纹＝判收时我亲验值・动盘前现读再对一遍）

| # | 活盘目标（resources/texture/monsters/） | 源件（_tools/spr47_art/） | bytes | md5-8 |
|---|---|---|---|---|
| 1 | imp.png | s47_r33_body10/body_imp_v1.png | 231 | fe15496a |
| 2 | skeleton.png | s47_r33_body10/body_skeleton_v1.png | 342 | 0c4f5602 |
| 3 | knight.png | s47_r33_body10/body_knight_v7.png | 330 | b8f833a8 |
| 4 | zombie.png | s47_r33_body11/body_zombie_v1.png | 275 | 6f23bdf6 |
| 5 | orc.png | s47_r33_body11/body_orc_v1.png | 269 | 5824031e |
| 6 | wraith.png | s47_r33_body11/body_wraith_v1.png | 295 | b814d89e |
| 7 | slime.png | s47_r33_body11/body_slime_v1.png | 332 | 5e1efd10 |
| 8 | ogre.png | s47_r33_body11/body_ogre_v1.png | 304 | 886a74ef |
| 9 | demon.png | s47_r33_body11/body_demon_v1.png | 276 | 6d05cd75 |
| 10 | vampire.png | s47_r33_body11/body_vampire_v1.png | 227 | 19756e0d |
| 11 | wolf.png | s47_r33_body12/body_wolf_v1.png | 316 | fcdc7d31 |
| 12 | mush.png | s47_r33_body12/body_mush_v1.png | 316 | d37c22a2 |
| 13 | dragon.png | s47_r33_body12/body_dragon_v1.png | 303 | e40151de |
| 14 | skeleton_king.png | s47_r33_body12/body_skeleton_king_v1.png | 249 | 42586584 |
| 15 | flameskull.png | s47_r33_body12/body_flameskull_v1.png | 393 | c0dd992c |
| 16 | faerie.png | s47_r33_body12/body_faerie_v1.png | 378 | 8f4d025f |
| 17 | minotaur.png | s47_r33_body12/body_minotaur_v1.png | 301 | 31826a0a |

现读若与表内任何一格不合＝**停手上报**（可能美术侧判收后有手滑），⛔ 自行取现盘值续跑。

## 二・步骤

1. 建仓 `_tools/s47_wire17/{pre,logs}`＋空 `.gdignore`（根与 pre/ 各一）；十七件 `cp -p` 活盘现值入 pre/（`<名>_PRE.png`・含 .import 快照）＋逐件 md5 入 RUNLOG。
2. **STAGE=base**：跑 gate（照 wire4 结构・件数扩到 17）⇒ E1 九行基线落盘＋census 的 PX 段「替换前应红」有牙证据（每件 load 侧不透明计数 vs 源件计数・两口径 alpha≥0.5／alpha>0）。
3. 替换＝逐件 `cp` 源件→活盘（⛔ 改名・⛔ 动 .import 文本）。
4. `--headless --import` 重导入（引擎自跑・⛔ 手写 uid）・.import 的 uid 行 PRE⇄现逐字同。
5. **STAGE=post**：同口径复跑全套。
6. 回件六字段指纹表＋RUNLOG append-only・非注释行零反引号。

## 三・门控断言（post 全绿才算完）

1. 两趟 rc=0・[ERR]=0・ok=false=0・SCRIPT ERROR=0・Parse Error=0・validate problems=0・四探针 done checked=declared（43/5/7/8 同集）。
2. **E1 九行 base⇄post 逐字＋顺序同**（png 替换不触楼层元数据・v5 先例）；三向自证：post 九行 ⇄ 盘上 wpick__post_r2.log 九行 ⇄ wire4__post.log 九行 逐字合（代码面自那以后零改动・data.gd／五件脚本现读 md5 不动＝前置证据随票印）。
3. **每件不透明计数替换前后不变**：掩膜锁已证十七件 mask==活盘（§H129／§H133 我亲验）⇒ 逐件 load 侧 opaque 枚数 base＝post 逐字等＝本票最强的「没夹带形状改动」机检；任何一枚不等＝红・停手上报。
4. cmp 源件⇒活盘逐字节同×17・data.gd cmp=同・冻结表 cmp=同且现读仍 OK=30／FAILED=9（本票零脚本面・漂了就是动了码）・monsters/*.import 计数仍 25・真面六件（s47_r5）md5 未动。
5. ISO-CHECK 前后同・_smoke 清档只落隔离根。

## 四・禁止与承前

- ⛔ 动重画候补七件（skeleton/wraith/slime/mush/flameskull/faerie/imp 形状类＝归批末或批 11 裁・本票只换色板产物）；⛔ 动 man_lei／goblin／plant／beholder（已接／共用底形）；⛔ 顺手清跨局 slot 残留（承器选页候裁）。
- 目视小票（shot_wpick）与本票无依赖・各自跑；若值守窗撞车＝按 §H132 新主判据让路。
- 判收＝我亲读＋自跑门控第三签（wire4 先例三向 diff 法）＋抽三件目视活盘实装（真窗截图・⛔ 拿 pre 板冒充 live）。
