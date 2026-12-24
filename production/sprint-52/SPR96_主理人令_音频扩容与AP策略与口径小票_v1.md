# SPR96・主理人令・票1 音频扩容／票2 AP 策略层／票3 口径小票・编程侧 v1（主理人・12-24）

- 依据＝作者 12-24 判断栏三选全选（SPR93 综合评价：感官产量 C 最大产能差＝音频 13 对 76；SPR94 遗留 AP 策略层；房型枚数三数并存）。
- 现读基：HEAD 9a8b72e（已推）／冻结表 四十八取 7c6572a2（39/39）／`玩法说明.md` f1d30d12。

## 票1 音频扩容（先做）

- 现状：`resources/audio/` 13 件（3 BGM＋10 wav）；`Assets.SFX` 里 9 键是**别名复用**：`boss_intro`(→secret)／`boss_phase`(→powerup)／`boss_skill`(→reload)／`shrine`(→secret)／`calamity`(→boom)／`melee_sw`(→shoot)／`melee_hit`(→hit)／`melee_heavy`(→hit)／`suffix`(→powerup)。
- 做：用程序化合成（照 S26 先例：纯标准库、自合成 wav、无 ID3）给这 **9 键各造一枚独立 wav**（`sfx_boss_intro.wav` 等命名自定），`Assets.SFX` 改指向新件；`--import` 边车；⛔ 改调用点/玩法逻辑/其它音效。
- 验收：ENVBASE 全套（E1 a67ff557 不漂）；`sfx_missing_hits`=0；新件 9 枚面号自报；音量归一（-20 LUFS 口径照 S26，或近似）；简报。

## 票2 AP 策略层（不改数值）

- 依据＝SPR94 票1 三条（零蓝最上游／`_nearest_enemy` 无 boss 偏好／围杀分型）。
- 候选（自选最小集，改 autopilot 支路）：① 零蓝期行为（逃离/贴脸投雷/保留）；② boss 优先（在 boss 房优先打 boss 本体而非最近杂兵）；③ 其它 AP 侧小改进。
- ⛔ 改数值/机制/武器/boss；同 seed 复测两趟；报最远层/死因/kills（如果仍停 f1 就照实报）。

## 票3 口径小票

- 房型枚数三数并存（README:8 写 11／玩法说明 10／validate.gd:7=`KNOWN_ROOM_KINDS` 12）→ 统一为 12 类（以 validate.gd:7 现读为准）；顺手扫 README／玩法说明里其它明显不一致的计数（自报）。
- `玩法说明.md` 改后同轮改三钉（leg_t041 :98／leg_bossgram :69／leg_t045 :105 → 新面）。

## 验收／交付

- 简报 `production/sprint-96/…` → 落 `production/sprint-52/SPR96_简报_票123_编程侧_v1.md`（面号同一次 md5sum）；⛔ 刷冻／commit／push。
