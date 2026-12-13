# S47・票E（动作组织蒸馏）・RUNLOG

> 纪律回放：只读 APK・流式取 entry・⛔执行包内字节・⛔pip/网络・⛔图像解码库・⛔对方像素入交付物・
> ⛔引擎渲染・⛔git・产物只落 `Temp/s47_distill_win/blade5_motion/`。
> 本文件 append-only・只追加不改写历史节。

## §1 工序与产物链

| 步 | 脚本 | 产物 | 实测耗时 | 结果 |
|---|---|---|---|---|
| 0 类普查 | `b5m_inventory.py` | `b5m_class_index.jsonl`／`b5m_class_summary.json` | ~7s | 533 bundle・Sprite 39725／Texture2D 541／SpriteAtlas 19／MonoBehaviour 491／MonoScript 491・**AnimationClip(74)=0** |
| 1 结构探针 | `b5m_probe.py`／`b5m_probe_anim.py` | 控制台 | 秒级 | 114＝`SpriteAnimPackage`・元素类型 `StringSpriteAnimUnit{name,sprite}` |
| 2 自写读取器 | `b5m_typetree.py` | 模块 | — | 补 array-of-struct／pair／TypelessData 分支・逐对象 `consumed==byte_size` 对账 |
| 3 帧元数据 | `b5m_sprites.py` | `b5m_sprites.jsonl`（39666）・`b5m_atlases.jsonl`（19）・`b5m_bundles.jsonl`（533） | 16s | ok=533 err=0 **walkerr=59** |
| 4 贴图编目 | `b5m_texmap.py` | `b5m_textures.jsonl`（541） | 5s | 541／541 全解・open_fail=0 walk_fail=0 |
| 5 动作册 | `b5m_clips.py` | `b5m_clips.jsonl`（4773）・`b5m_clip_fields.json` | 6s | packages=491 clips=4773 walk_fail=0・unit 形状唯一 `['name','sprite']` |
| 6 台账 | `b5m_ledger.py` | `motion_ledger.md`＋`b5m_page_frames.jsonl`(527)＋`b5m_page_index.jsonl`(527)＋`b5m_clip_sil.jsonl`(4439)＋`b5m_action_stats.json`(432 桶)＋`b5m_timing_probe.json` | ~30s | pages=527 zero=14 attrib=38472+734 clips=4773 sil=4439 roots=483 |

## §2 关键判定（对照票面四条范围）

1. **① 帧数台账**：票面要求"按格阵/尺寸均分推"估帧数——**该前提被否证**。页内互异 (x,y) 位置数中位=70
   ＝帧数中位=70、同宽帧占比中位仅 0.143、同尺寸帧占比中位 0.06 ⇒ 图集是 **tight-pack 紧打包**、
   无等距网格可推。改走 Unity `Sprite.m_Rect` 精确值：每页帧数 p50=70／p90=132／max=240；
   **每 clip 帧数 p50=8／p75=10／p90=14／max=96**（这才是"一个动作几帧"的口径）。
2. **② 命名法**：帧名＝`<图集页名/源名>_<帧号>`（92.4% 前缀严格等于该帧所属贴图名）・帧号在页内
   从 0 起连续密铺 503/527 页＝**帧号只表达打包序、不表达动作**；动作语义全在 clip 名（词根＋尾号）。
   clip 的帧引用数组＝播放序（99.7% 升序）・99.7% 帧号无空洞＝**clip 是图集帧的连续切片**・
   clip 间帧集交集仅 1.0%＝每段动作独占帧。必备动作集（≥50% 册共有）＝`idle`/`run`/`beHit`/`defaultDeath`。
3. **③ 剪影一致性**：整段同尺寸 clip 仅 2.1% ⇒ 定位靠"紧框＋逐帧 offset"、非统一画布；
   帧间 offset 位移 p50=2.0px／p90=7.5px／max=54.3px（ptu=100）；按动作分桶已落 `b5m_action_stats.json`
   （`beHit` 4 帧・位移 1.1px・`idle` 8 帧・位移 0.5px・`attack` 9 帧・位移 4.5px・`skill` 14 帧・位移 4.0px）。
4. **④ 时序字段＝无**（结论级）：4773/4773 unit 字段形状唯一 `['name','sprite']`・除 name/sprite 外无其它键・
   491 个 114 type 节点内联名中 0 个命中 fps/rate/time/duration/interval/speed/delay/step/tick・
   AnimationClip=0・每 bundle 的 114 type 节点分布 `[[0,42],[1,491]]`＝unit 资产里唯一被实例化的
   MonoBehaviour 就是 `SpriteAnimPackage`。**帧率不在资产里**，只可能在 IL2CPP 代码／全局配置侧。

## §3 口径洞（如实报）

- 59 个 Sprite(213) type-tree walk 失败（6 bundle・`IndexError`・`unit_moye_breaktarget_*`／
  `unit_nw_norwegianlouis`）⇒ 39666／39725＝99.85% 提取率。
- 460 个 Sprite 的贴图归属不可解（其 sactx 页在 `unit_` 前缀之外的 bundle）＝1.2% 帧未归页。
- 字段名多为 CommonString 索引（`<cNNN>`）・libunity.so 无连续 CommonString 表 ⇒ ④ 第 3 条只对
  内联名可解字段负责；但第 1 条走 clip 实例值（内联名可信）・故"资产内无帧率字段"成立、
  **不证明**运行时实际帧率数值（本票不解码 dex・不反汇编）。
- `MonoScript` 显示每包还打进 `GameLogic` 类元数据但无实例 ⇒ 单位速度/攻击间隔等数值不在 unit bundle・
  本票未追（可作为后续票）。

## §4 产物指纹（六字段・LF-only）

| 文件 | 大小 | md5-8 | sha256-8 | LF | TAB | CR |
|---|---|---|---|---|---|---|
| `motion_ledger.md` | 14476B | 57f053dd | 1cbca532 | 184 | 0 | 0 |
| `b5m_page_frames.jsonl` | 258221B | 3e18c730 | 41c5aa01 | 527 | 0 | 0 |
| `b5m_page_index.jsonl` | 3880749B | 8e47091f | 1599edfa | 527 | 0 | 0 |
| `b5m_clip_sil.jsonl` | 1559425B | 86d6736c | cc1a06dc | 4439 | 0 | 0 |
| `b5m_action_stats.json` | 102826B | accf41e2 | 8858e0c2 | 5617 | 0 | 0 |
| `b5m_timing_probe.json` | 576B | a884e067 | 52b5ab4c | 52 | 0 | 0 |
| `b5m_sprites.jsonl` | 18533139B | 46e236d1 | e35ebdde | 39666 | 0 | 0 |
| `b5m_clips.jsonl` | 1460922B | 60e895a9 | 73f09a61 | 4773 | 0 | 0 |
| `b5m_textures.jsonl` | 88545B | 58c40094 | 217b8006 | 541 | 0 | 0 |
| `b5m_atlases.jsonl` | 34886B | e0dc7ddc | dc2f6231 | 19 | 0 | 0 |
| `b5m_bundles.jsonl` | 99645B | bfc0d70e | b00a6897 | 533 | 0 | 0 |
| `b5m_class_index.jsonl` | 979599B | d53d2de1 | b7ff714f | 533 | 0 | 0 |
| `b5m_class_summary.json` | 1001B | 3acc8219 | 0ac1e18b | 101 | 0 | 0 |
| `b5m_clip_fields.json` | 177B | bbd64b75 | bccbe4b3 | 14 | 0 | 0 |
| `b5m_typetree.py` | 5845B | a820ac30 | 7775d076 | 150 | 0 | 0 |
| `b5m_sprites.py` | 7296B | 65974ab0 | 091f8d46 | 190 | 0 | 0 |
| `b5m_clips.py` | 5021B | 4a7899b8 | f7aafdde | 130 | 0 | 0 |
| `b5m_texmap.py` | 2814B | 9e9fcbcb | 30895077 | 86 | 0 | 0 |
| `b5m_ledger.py` | 30455B | 7c85f9d3 | d9de1f04 | 545 | 0 | 0 |
| `b5m_inventory.py` | 4645B | 362ca842 | 1899f40a | 105 | 0 | 0 |
| `b5m_probe.py` | 2668B | a3935ba8 | 94fc5662 | 70 | 0 | 0 |
| `b5m_probe_anim.py` | 2338B | 88dcdfa3 | cbb5dad7 | 73 | 0 | 0 |

目录内文件类型清点：`.jsonl`×9／`.py`×8／`.json`×4／`.md`×2（本件＋台账）・**图片 0 件**（零像素入表・已核）。
