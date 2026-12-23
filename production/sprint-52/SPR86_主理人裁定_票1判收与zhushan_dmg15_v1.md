# SPR86・主理人裁定・票1 判收（LING_GAIN 16）＋下一档（起手朱砂笔 dmg 1.0→1.5・boss 房 DPM）＋冻结表四十七取・v1（主理人・12-23）

- 来件＝`production/sprint-52/SPR86_简报_票1_LING_GAIN16_编程侧_v1.md`（d42fc2e6）。
- 我现读：`pickup.gd` **6f3dc7e3**（LING_GAIN 16.0・1/1）；player d81a8356／validate 274b72a1 未动。

## 判收：SPR86 票1 ＝ PASS

- 唯一改动 pickup.gd:23 12→16；门控 g1 绿（E1 不漂・done 11/11）；LING l1 21/21（三口翻档 +16/66.0/95+16/11.2/61.2・旧字面零）。
- 行为硬牙：≥13 上升沿 5/8 枚 vs 改前十二趟 0 枚（max 12.0）＝档差 +4。
- 复测：两趟仍停 f1（kills 21／**28** 最高）；死因皆 boss；零蓝 45.7%→34.6%；首零蓝拍 30→44/58。
- 披露（自纠口径、非确定性、散文漂移欠账、硬牙⑤效力域自动闸欠账）照记。

## 下一档裁：boss 房 DPM（起手朱砂笔 dmg 1.0→1.5）

- `weapons.gd:50` zhushan `"dmg": 1.0` → `1.5`（唯一改动；⛔ 动 interval 0.30／count/spread／其它武器；⛔ 动 boss hp/精英）。
- 顺手：`pickup.gd:22/:149/:151`、`player.gd:11`、`game_main.gd:207/:2324/:2326/:2459/:11445` 里仍写 12／8.4／107 的散文刷真值（⛔ 改断言）。
- 改后同 seed 复测两趟；仍停 f1 ⇒ 回报再议（boss hp 档 或 其它）。

## 冻结表四十七取

- 备份 `_tools/spr48_scene/pre_四十七取_SPR21-FROZEN_50b7a2c4.md5`。
- 改 1 行：pickup 6f3dc7e3…；`md5sum -c` **39/39 OK**。
- 新面＝**四十七取 `e4451a8b`**。

## 下一步（SPR87 票1）

zhushan dmg 1.5 ＋ 散文刷 → 复测两趟 → 简报 `SPR87_简报_票1_zhushan_dmg15_编程侧_v1.md`。
