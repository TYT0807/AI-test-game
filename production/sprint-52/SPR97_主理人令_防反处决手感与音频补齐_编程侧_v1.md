# SPR97・主理人令・票1 防反/处决手感打磨／票2 音频补齐（反馈音+两段 BGM）・编程侧 v1（主理人・12-24）

- 依据＝作者 12-24 三问（「确定可媲美战魂铭人了？防反处决的手感接近行业级了？音效接近完整了？」）＋SPR93 综合评价（感官产量 C）。
- 现读基：HEAD cda1f4c（已推）／冻结表 四十九取 1e59cb1e（39/39）／player df59eb02／assets 27872291／game_main 60b1434e。

## 票1 防反／处决手感的「反馈链」审计＋打磨（先做）

- 现读：`player.gd` 有 PARRY 窗（`_parry_frames_left`／`_shield_parry()`）、`parry_count`／`block_count`／`shield_absorbed_dmg`；`Game.hitstop_t`（HITSTOP_STEPS／HEAVY）只在 `:1240` 命中处设；⛔ 未见 parry 成功／处决的专属反馈。
- 做：① 只读审计「盾反成功／完美格挡／处决」这一刻现在发生了什么反馈（hitstop？震屏？音效？闪白/描边？慢拍？）；② 把这条反馈链补到有手感——parry 成功：hitstop（步数自定，≤ 重击档）+ 震屏（`Game.shake`）+ 专属音效键（票2 造）+ 可选短暂闪白/描边；处决（若机制在）：同套。
- ⛔ 改判定/数值/概率（手感反馈层 only）；自报改前改后；ENVBASE 全套＋E1 a67ff557 不漂。

## 票2 音频补齐（反馈音 + BGM 两段式）

- 用票1 新键（如 `parry_ok`／`exec`）补 wav（程序化合成・SFX 条款 RMS −18 dBFS／dBTP ≤−1）；可再补 2–3 枚常用缺音（如 boss 击破/升级选择）。
- BGM：现在 3 首 mp3 整曲；评估是否做「start/loop 两段式」（或至少为 loop 点标注）——若成本高，自报说明先不做。
- ⛔ 改玩法；音频文件进 `resources/audio/`＋`--import` 边车。

## 验收

- 四门＋ENVBASE＋done 11 段＋E1 a67ff557；sfx_missing_hits=0。
- 简报 `production/sprint-52/SPR97_简报_票12_防反手感与音频_编程侧_v1.md`（面号同一次 md5sum）；⛔ 刷冻／commit／push。
