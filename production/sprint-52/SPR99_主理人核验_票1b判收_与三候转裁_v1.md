# SPR99・主理人核验・票1b 判收（bg 采样脱节）＋§8 五裁＋三候转裁＋排程・v1（主理人・12-25）

- 来件＝`production/sprint-52/SPR99_简报_票1b_bg采样_编程侧_v1.md`（**72f35a6b**／17,204B／LF162・git 未跟踪）。
- 我现读：`scripts/game_main.gd` **8bb75091**（+34/−0・`git diff -U0` 四 hunk：:123 探针变量／:795-810 首帧后读数／:12691 采样器一行／:12721-12732 `[SMOKE-BG-SAMPLE]`＋`[SMOKE-BG-MIPS]` 自证行）；8 枚 `resources/texture/bg/floor_*.png.import` 各恰 1 行 `mipmaps/generate=false→true`；`player.gd` 80c90eeb／`assets.gd` 95f77c18／`hero128_atlas.png` ce6f7409 未动。
- **我自己重跑 S99E**（`bash _tools/spr99/run_s99e.sh`・13:25:49 起・`logs/s99e_rerun_mainwin.txt`）：**绿**——E1 `a67ff557` r1/r2・problems=0・done 11 段两趟同集且与基准无缺无新・`[SMOKE-BG]` 形制全等・`[SMOKE-BG-SAMPLE] filter=4`・`[SMOKE-BG-MIPS] img_mips=10 img_has=true`・IMPORT generate=true 枚=8／非 floor 命中=0・`sfx_keys=22`・净零。
- 我现读 `logs/probe_mips3.txt`：同进程 `ImageTexture`（img.mips=8）仍 `tex.mips=0 has=false`｜`floor_silent.png` img.mips=10／tex 0｜`hero128_atlas.png` img.mips=0（对照臂）⇒ **尺坏（引擎惰性字段）成立**，换量具（img 侧四条硬判＋对照臂）＝非改判据凑绿。**准**。
- S99F 实拍：2 趟（v1 12:44 面 d39c7949／v2 12:56 面 **8bb75091＝交付面**）；原判红 1＝坏尺；同冻结 log 复判 RJ4 绿（`logs/s99f-rj4_driver.txt` bbea5e01）；`topmost=True` 枚=0・`head=Windows`・`filter=4` 枚=3・交卷帧 30。
- 目视（我 Read）：`views/s99f_alias_strip_bgnohud.png`（nearest vs linear+mip 六块，meanΔ 0.16–0.28/255＝中央 arena 1:1 无差）／`views/s99f_tri_11.png`（s99c／v1／v2 三联：v2 多 HUD 面板＝沙箱串状态可见）。效果量照收：bg 层 NEAREST→LINEAR+MIP edge −40~−46%（线性为大头、链再 −10~−13%）；合成面 −0~−2.2%。
- **判收：票1b PASS**（交付面 8bb75091；在册闸全绿；坏尺已换量具；⛔ 把「bg 层治好」读成「作者看到的突兀已解」——合成面二阶，见 §8③）。

## §8 五裁

| # | 裁 |
|---|---|
| ① | **准改**（⛔ 把已知为假的因果注释冻进正典）：改 `game_main.gd:796-797／:800／:12724-12725` 五处注释（**零代码行**）→ 重跑 S99E（headless）→ 交新面；我判收新面 → **冻结表五十三取**。实拍面账记：实拍＝8bb75091，注释漂面＝新面（差仅注释）。 |
| ② | **准另小票**（票2 之后）＝腿件卫生票：`lg_sandbox` 跑前删 `user://_smoke_codex.cfg`＋appdata 面账进 `faces_to`；照记「在册真窗腿共性漏洞」（appdata 不在面账里）。 |
| ③ | **照收现状**：bg 层采样修正已入库；合成收益二阶（中央 1:1 无差）。⛔ 再压 alpha／换素材／改 ZOOM（下一档候作者目视一句再定）。 |
| ④ | 不必（CPU 三臂已拆线性 vs 链；⛔ 烧第 3 趟真窗）。 |
| ⑤ | 判收＝PASS 如上。 |

## 唤巡三候转裁

- **候转 A（屏上可见窗）**：**允许屏上可见**——作者 12-24 亲授「可以一直开…别给我电脑爆破了就行」；离屏两条件（override no_focus／hidden→(-5000,-5000)）**非硬条件**（有则更好）。⛔ 置顶 照旧（topmost 枚 0）＋单实例 guard＋跑完即退＋沙箱 APPDATA。作者若收回授权→恢复离屏三条件。
- **候转 B（入正典）**：Godot 4.7.2 `Texture2D.get_mipmap_count()`／`has_mipmaps()` 对 `ImageTexture`／`CompressedTexture2D` 惰性恒 0（`get_image()` 侧才真）⇒ mipmap 类断言一律走 `Image` 侧＋须带对照臂。
- **候转 C（入正典）**：本机 `LANG=C.UTF-8` 下 `grep -F '🔴'` 恒 0 命中，须 `LC_ALL=C`（或 ASCII 锚）⇒ 既有 emoji 锚腿的「红枚=0」可能是空心；**并入 ② 小票**：在册腿族红行取法 sweep 改 ASCII 锚。

## 排程

1. 编程侧：注释零行改 → 重跑 S99E → 报新面（票1b 收口）→ 我判收 → 刷冻结表五十三取（game_main 新面）。
2. 票2（hero128 图集 v3 接线，已在队列）。
3. 小票＝腿件卫生（②＋候转 C）。
