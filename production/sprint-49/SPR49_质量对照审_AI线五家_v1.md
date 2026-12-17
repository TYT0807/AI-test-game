# SPR49・质量对照审・AI 线五家 v1（蒸馏子窗・12-17）

- 状态＝**判件・只报不改**：本件未改任何交付件／生产件／活盘／在册工具；量刀与眼图全落 `_tools/spr47_distill/s49_quality/`。
- 令源＝主理人 S49 第二批电（作者原话「距离我要求的《战魂铭人》那种像素风格相差甚远」）・额度起窗 1/1。
- session 全串＝sessionId `b3c66b12-5d11-5b60-ad3e-12e36661b632`・sessionRef authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`・title「S45 · 主理人 · 裁定与核验」。
- 尺（现读时刻 2026-12-17 18:33:02・面号坐实）：R1 `production/sprint-47/SPR47_目视基准裁定_对方质量判据_v1.md` `52b9b80d`／4,043 B・R2 `production/sprint-47/_sections/distill_archive/motion_ledger.md` `57f053dd`／14,476 B・R3 `_tools/spr49_art/ai_relift/_relift_diag.py` `e6df8b09`／2,442 B ＋ `logs_diag.txt` `584b8d9a`／594 B・R4 `production/sprint-47/_sections/distill_archive/raw_f/f2_palette.jsonl` `59140d39`／293,287 B・R5 `production/sprint-48/SPR48_美术合规与原创规格_增补_v2.md` `b19cb857`／12,914 B・R6 `production/sprint-49/SPR49_跨帧一致性阈值书面定义_v1.md` `d653bb2f`／5,152 B・R7 `production/sprint-49/SPR49_动作帧数扩容方案_v1.md` `9aa268c8`／7,617 B。
- 量刀＝`_tools/spr47_distill/s49_quality/an_s49q_measure.py` `655c586d`（单元 35・聚合 35・落 `s49q_cells.jsonl` `9c80738b`／`s49q_summary.jsonl` `33b7955f`・mtime 18:23:04）＋卷表 `an_s49q_roll.py` `2ecbb2dd`＋D10 重算 `an_s49q_d10.py`＋目视件 `an_s49q_eye.py` `1a2fb0c2`（眼图 `eye_A_idle_3x.png` `5dde8e15`・`eye_B_die_3x.png` `5a3795ab`・`eye_D_pal_faerie_idle.png` `b19d8c91`・mtime 18:30:53）。

## 〇・三件比电文预设更重的事实（现读坐实・先报）

1. **五家 AI 线已接线进活盘・不是候选件**：`resources/texture/monsters/<fam>_{idle,walk,hurt,die}.png` 与 `out_w4/<fam>/_strip_*.png` **md5 逐字节同**（20/20 枚）⇒ 作者看到的是**在售资产**；处置须走接线票（逐字节替换先例）・⛔ 改 out_w4 了事。
2. **out_w4 的 `_strip_run` ＝活盘的 `_walk`**（五家 md5 同：beholder `0dee6cd8`・faerie `ad4e171a`・minotaur `81a05b99`・ogre `0de78b61`・slime `1c68e216`）⇒ AI 线**无独立 run**；本审「run」列即 walk 面。
3. **idle 档已锁阈被三家破**（R6 §四・阈 0.55）：D10 重算 min IoU・beholder **0.5417**・faerie **0.4946**・slime **0.4879** ⇒ 按 R6 §五红① 原文「该动作集不成立 ⇒ 拦判收表与进仓资格・打回**段1 重拍 sheet**（⛔ 段5 补像素抬 IoU）」⇒ **回炉令已在册・非本窗自裁**。

## 一・标定与刀伤（如实报）

- **标定闸**：本刀逐格 (halo, specks, cov_dark2, midbins) ＋逐动作并集色 与 R3 `logs_diag.txt` **差异＝0**（16/16 格＋4/4 并集）⇒ 覆盖扩至 5 家×4 动作骑在同一公式上。
- **D10 标定**：本窗重算 hurt 档与 R6 §三 REPORT_ONLY 行对表・ogre 0.5720／beholder 0.5122／slime 0.4381 **逐字复现**；minotaur 0.3387 vs 在册 0.3775・faerie 0.5018 vs 在册 0.5144 **两值不合** ⇒ 算法同源、源面或归一趟有差・如实报・不掩。
- **刀伤三处・修后过闸**：① BGR/RGB 接反 ⇒ cov_dark2 恒 0（修后复现 R3）；② 黑轮廓 S=0 落 H=0 灌进「红」族 ⇒ 主族判假（照 `an_f2_palette.py:48` S<0.15 入中性修）；③ 主材质族未剔 R3 dark2 ⇒ 描边冒充主材质（knight_idle 硬阶读 1・与已判收倒挂；剔 dark2 后 knight＝3）。
- **口径作废一处**：measure 件原 `adj_iou` 为裸格位・不合 R6 §二（质心对齐 round-half-up・循环含接缝・刀后 α 面）⇒ 该轴以 `an_s49q_d10.py` 为准・measure 件该值只留 trace（例：faerie/die 0.0286→D10 0.1222・slime/idle 0.3281→0.4879）。
- **本窗自定阈・未在册・只报数不判**：硬阶箱占比 `STEP_SHARE=0.05`・族展布 `0.01` ⇒ 表头带 `*`・⛔ 当判据。
- **目视射程**：我亲看 `eye_A`（idle 八行）・`eye_B`（die 八行）・`eye_D`（faerie 逐格色板）＋逐格 8× 板抽查；run 面与 slime 色板未逐看（run==walk・idle 面已覆盖读法）。

## 二・①逐条判据 达到／差距（带数）

| 档 | 尺原文（逐字摘） | AI 线五家实测 | 手绘对照 | 判 |
|---|---|---|---|---|
| D1 色板 | ≤16・目标带 13-16（R1:25・R5 §四） | 逐格 14-16（20/20 格在带内）；**并集 54-64**；`palette_shared_pct` 中位 ≈3.12%・max 15.62% | knight 87.5/87.5/86.49・12 家全 75.0 | **逐格达标・动作面不达标**（跨帧不锁） |
| D2 明暗 | 主材质族 ≥3 阶硬・≥4 目标（R1:24・R5 §四） | 硬阶 1-4（20 格）；R3 主族阶 4-7 | knight 3・B32 1-4 | **不可判（尺缺陷）・上报**（§五.1） |
| D3 密度 | ≥25% 下限・≥30% 观察（R1:28・R5 §四） | 逐格 dens 0.18-0.65；faerie/die#4＝0.1800＝**终格**（终格阈 15%）⇒ 在带内；余 ≥0.25 | knight 同口径在带内 | **达标** |
| D4 二值 alpha | α∈{0,255}（R1:28・R5 §四） | 20/20 格 α 值集⊆{0,255} | 同 | **达标** |
| D5/D10 跨帧一致 | idle 档 min IoU ≥0.55 已锁・run/die/hurt REPORT_ONLY（R6 §四） | idle：beholder 0.5417・faerie 0.4946・slime 0.4879 **破**；minotaur 0.7186・ogre 0.7218 过；run 0.3638-0.7945；die 0.4002-0.4683；hurt 0.3387-0.6446 | knight idle 0.9655・walk 0.9533・die 0.4042；B32 walk 0.6856-0.9364 | **idle 三家破已锁档⇒在册回炉令**；die/hurt 与 knight 同量级⇒**非 AI 独有** |
| D8 轮廓线族 | 专用暗色族连续描边・边缘无跳色（R1:26・R5 §四） | `cov_dark2` p50 **0.1606**（min 0.0037 beholder・max 0.7284） | knight 0.6185-0.7941・B32 p50 0.4194 | **大面积破**（三臂分布不重叠＝此轴判别） |
| D9 点缀 | ≤2 族＋每单位 ≥1 纹样（R1:27・R5 §四） | 点缀族：slime **3-4 破**・余 0-2；纹样无在册轴⇒报缺项；目视：minotaur 腰带扣一处・余无 | knight 1-2・B32 0-2 | **slime 破**（与其自身 prompt「唯一红在眼带」自相矛盾）・纹样腿缺证 |
| Q5 帧数×一致 | 帧数归帧表/管线面・**不入精灵档**（R1:31・候票E） | 恒 4 格 ⇒ idle 0.50×・run 0.444×・hurt 1.00×・die 0.364×（对 R2 p50） | knight 8 格 | **帧表面差距成立・本窗不判**（R7 已立扩容方案候批） |
| Q6 软边 | 软边只存在于发光/烟雾/粒子・本体二值（R1:16） | α 全二值⇒本体达标；`halo` faerie 1535 px 系**轴假阳**（二值件无软边可量・该轴量的是边缘浅中间饱和像素＝浅粉翼） | knight 0（idle/walk）・B32 skeleton 478 | **达标**（halo 轴口径须主理人裁）・孤碎 faerie 36／beholder 30 报 OBS |

## 三・②逐家最弱项排序（弱→强）

1. **faerie**＝最弱：D10 idle 0.4946 破・run 0.4087・die 0.1222（全场最低）・硬阶 2・孤碎 36・die 末格**溶解成碎点**（目视 eye_B）；R7 §七.4 已记「faerie 跨线身份候裁・排全批末位或剔除」⇒ 与本排序同向。
2. **slime**＝次弱：D9 点缀 3-4 破≤2・D10 idle 0.4879 破・run 0.3638（AI 内最低）・底行跳 15 px・idle **两形交替**（格1/4 扁 puddle・格2/3 高瓶形＝目视 eye_A）。
3. **beholder**＝三弱：D10 idle 0.5417 破（距 0.55 差 0.0083・薄）・cov_dark2 0.0037（几乎无描边）・淡晕 645・孤碎 30・die 末格**爆成白碎环**（目视 eye_B）；且其 v5 曾锁档（R1:35・D1 13・D3 55.9%・族闸 0.489）⇒ **回退面**。
4. **minotaur**＝中弱：D10 idle 0.7186 过但 hurt 0.3387（AI 内最低）・cov 0.0616・淡晕 373・硬阶 1（最低）・剪影稳。
5. **ogre**＝最稳：D10 idle 0.7218 过・run 0.7945・淡晕 1・孤碎 2・硬阶 4（AI 内最高）；仍弱面＝cov 0.0633・底行跳 13 px・die 0.4683。

## 四・③回炉重做级 vs 后处理可补级

**回炉重做级**（生成链结构・涂改不可补）：

1. **idle 跨帧剪影**（beholder/faerie/slime）＝**在册回炉令**（R6 §五红①：打回段1 重拍 sheet・⛔ 段5 补像素抬 IoU）。
2. **跨帧色板锁**（D1 动作面／Q3）：`trial_s48ai_w4_batch.py:155` 逐象限独立 `cv2.kmeans(op,16,…)` ⇒ 四格色板互斥（shared ≤15.62%・中位 3.12%）；后处理重聚类＝等于重画调色板且动已判收像素 ⇒ 回炉（改链：全动作一次聚类或锁母板）。
3. **帧间形状**（slime 两形交替・faerie die 溶解・beholder die 爆散）＝生成内容形状问题・非描边问题 ⇒ 回炉（重生成）。
4. **地面锚丢失**（bot_rng 9-15 px vs knight 0・B32 ≤1）：链在紧框裁切后重新居中（`chain()` 之 oy,ox）⇒ 结构上抹掉地面锚 ⇒ 回炉（改链保锚）；后处理挪格会破坏与 die 接续。
5. **描边族缺失**（D8：beholder 0.0037・ogre 0.0633 vs knight 0.78）＝画进去的一层；后处理加描边＝改剪影大形（R1 批9 锁档条款⛔ 改剪影大形）⇒ 回炉。

**后处理可补级**（不动结构・可脚本补・须先裁口径）：

1. **孤碎 ≤2px 清除**（faerie 36・beholder 30・minotaur 9）：连通域过滤・单像素级・不动大形。
2. **slime 点缀收敛**（3-4→≤2）：超族点缀像素并入主族或眼带红・逐像素。
3. **淡晕去边**（若主理人认 halo 为真缺陷）：边缘 V≥200∧S∈[13,115] 像素压回主材质族或暗族；⚠ 须先裁 halo 轴口径（faerie 1535 含假阳）。
4. **门覆盖补**：`trial_s48ai_w4_verify_final.py`（`abd9111b`）只闸 hurt/die＋5 格抽查 ⇒ 补 idle/run 全格闸＝探针面・非像素面。

**不可补・候裁**：D2 尺缺陷（§五.1）・D5 族闸跨件互异未跑（须在册探针自印・⛔ 本窗另立）・R7 die 时长 B 案（设计重裁）。

## 五・自陈・缺项・候裁

1. **D2 尺缺陷上报**：R3 主族阶轴与逐格色数**完全单调**（表3：A_AI 14-16 色⇒4-7 阶・knight 9 色⇒3 阶・B32 4-10 色⇒2-5 阶）⇒ 该轴只数色数、把 AI 线排在已判收 knight **之上**；本窗像素加权硬阶亦**不跨臂判别**（同 64 格径 knight 3・AI 1-4・B32 1-4；wolf_walk 格1 实测 7 色但 117/191 px 落单一 bin⇒硬阶 1＝真读数・手绘 32px 件本就平）⇒ **作者不满不来自明暗阶数**；候主理人裁尺。
2. **未量面（报缺项・⛔ 当绿）**：D5 族闸（跨件 vs 冻结参照集 `_tools/spr47_art/_r33_refs_v1/`・在册探针自印）・Q4 纹样（无在册轴）・R4 参考侧 fams/n_ge3 对表（其分母与条带面 1% 族闸不可比・R4 §2.9 自陈 stride=4 偏倚）。
3. **R4 侧只报数**：中性占比 AI beholder 42.6-91.2%（参考中位 20.7%）・余 AI 0-31%；暖冷比三臂不可比（None＝无冷像素）⇒ R1 无档 ⇒ 只报数。
4. **boil 窗只引不推**：R7 §四引「walk 合法 8-25%・>35% 红」・但其公式出处在 `b19cb857` grep **零命中** ⇒ 本窗不推映射・palette 面以 `palette_shared_pct` 直报。
5. **本窗自定阈两处**（0.05 硬阶・0.01 族展布）未在册 ⇒ 只报数。
6. **D10 两值不合**（minotaur/faerie hurt・§一）⇒ 已如实报・候帧表窗核源面。
7. ⛔ 未改交付件／生产件／活盘／在册工具／`scripts/*.gd`／git；本件与量刀眼图全落 `_tools/spr47_distill/s49_quality/`＋本档。
