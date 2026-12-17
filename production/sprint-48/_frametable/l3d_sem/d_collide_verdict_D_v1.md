# S48・单 D・BOSS 掩膜越线对判定表 v1（2 对 × 3 pose 槽・帧表窗 12-14）

- 目视板＝`out/clipboard_d/`（渲板器 s48_d_clipboard_v1・重渲 log 909301fe）・读板底账＝`out/d_visual_obs_v1.md`（批 D-1~D-6・读板当场落账）。
- 掩膜旁证＝`logs/s48_d_iou_probe_v2.log`（dda0c0c6・运行时校验）・尺同源闸＝代表帧复算 A1c 面值差 0.0000（0.5197／0.5071）。
- v1 探针（board alpha・4440f9cb）读数作废：board PNG 为烘死 checker 底的不透明件・alpha 不可当掩膜。
- 判定枚举＝真互撞／pose 选择伪象／不可分・本表按**掩膜面口径**赋「真互撞」（剪影重叠跨 pose 持续越头目线）；
  按「目视同造物」口径则六槽皆判非同一造物・两对不落前两档——口径取舍候主理人裁（上报项 4）。
- ⛔ 语义列不入本表・⛔ IoU 数字当判定・⛔ 动正典（A1c 面与正典 B1c 归主理人）。

| 对 | 槽 | A／clip | B／clip | 目视同造物 | 判定 | 置信 | 板下注记A1c | 掩膜旁证（逐槽 min/med/max） | 板图 |
|---|---|---|---|---|---|---|---|---|---|
| pair1 | slot1_idle代表 | `unit_firedance_butterflyboss.asset`／idle | `unit_magic_bosswitchform.asset`／idle | 否 | 真互撞 | 中 | 0.5197 | A=idle(8帧)×B=idle(10帧)・对数 80・IoU min 0.3180 med 0.4742 max 0.5928（峰帧对 1×2） | `out/clipboard_d/D__pair1__slot1_idle_vs_idle.png` |
| pair1 | slot2_攻击1 | `unit_firedance_butterflyboss.asset`／skill1 | `unit_magic_bosswitchform.asset`／cast | 否 | 真互撞 | 中 | 0.5197 | A=skill1(12帧)×B=cast(10帧)・对数 120・IoU min 0.3741 med 0.5264 max 0.5938（峰帧对 10×7） | `out/clipboard_d/D__pair1__slot2_skill1_vs_cast.png` |
| pair1 | slot3_攻击2 | `unit_firedance_butterflyboss.asset`／skill2 | `unit_magic_bosswitchform.asset`／spawnDemon | 否 | 真互撞 | 中 | 0.5197 | A=skill2(8帧)×B=spawnDemon(12帧)・对数 96・IoU min 0.3365 med 0.4916 max 0.6535（峰帧对 3×5） | `out/clipboard_d/D__pair1__slot3_skill2_vs_spawnDemon.png` |
| pair2 | slot1_idle代表 | `unit_firedance_butterflybosswaterball.asset`／idle | `unit_magic_bosswitchform.asset`／idle | 否 | 真互撞 | 高 | 0.5071 | A=idle(8帧)×B=idle(10帧)・对数 80・IoU min 0.5071 med 0.5426 max 0.5467（峰帧对 7×0） | `out/clipboard_d/D__pair2__slot1_idle_vs_idle.png` |
| pair2 | slot2_攻击1代位 | `unit_firedance_butterflybosswaterball.asset`／run | `unit_magic_bosswitchform.asset`／cast | 否 | 真互撞 | 高 | 0.5071 | A=run(8帧)×B=cast(10帧)・对数 80・IoU min 0.5926 med 0.6294 max 0.6352（峰帧对 7×3） | `out/clipboard_d/D__pair2__slot2_run_vs_cast.png` |
| pair2 | slot3_攻击2代位 | `unit_firedance_butterflybosswaterball.asset`／run | `unit_magic_bosswitchform.asset`／hover1 | 否 | 真互撞 | 高 | 0.5071 | A=run(8帧)×B=hover1(6帧)・对数 48・IoU min 0.4893 med 0.4992 max 0.5129（峰帧对 7×0） | `out/clipboard_d/D__pair2__slot3_run_vs_hover1.png` |

## 汇总（现算）

- **行数**＝6
- **判定分布**＝{'真互撞': 6}
- **目视同造物**＝["否"]
- **置信分布**＝{'中': 3, '高': 3}

## 上报项

1. **waterball 零攻击 clip**＝全片仅 defaultDeath／idle／run 三 clip・死亡帧⛔口径剔除后・票面「各 ≥2 攻击 pose」在 waterball 侧不可满足 ⇒ slot2／slot3 以 run（位移）代槽对 cast／hover1・如实报。
2. **v1 探针败因**＝board PNG 烘死 checker 底不透明 ⇒ alpha 全 255 ⇒ 掩膜整框全占・代表帧复算 0.9138／0.8281 与 A1c 面差 0.39／0.32；v1 读数作废（log 留档 4440f9cb）・v2 改走 bundle→ASTC→region_mask 同解码路・尺同源闸差 0.0000。
3. **bosswitchform 纹理出处**＝真纹理在姊妹 `unit_magic_bosswitchform.psd`（644×612 ASTC 4x4）・sprite core 挂 .psd・⛔ .asset 空壳（2,906 B spritereference・0 纹理）；板面注记已写。
4. **定义张力（候裁）**＝目视三层可分（配色／体构／limb・六槽皆非同一造物）而掩膜越线跨 pose 持续（非 pose 选择伪象）——「真互撞」按掩膜面口径成立・按目视同造物口径不成立；本表按掩膜面口径赋值并逐行注明目视读数・取哪一口径进正典 A1 证据面候主理人裁。
5. **落点**＝本窗 `out/`；`production/sprint-48/_frametable/l3d_sem/` 由主理人代移（12-14 短唤口径③）。
