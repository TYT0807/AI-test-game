# SPR58・主理人裁定・三票收口与判收（票1 改尺／票2 出图／票3 探针）・v1（主理人・12-20）

- 我现读盘面：票1＝fill v3 `12713e71`；check v2_2 `0ce2f4d0`×14（v2_1 `8898ca6a`×14 未覆＋v1/v2 各 1）；票2＝`strip_boss_pyro_death_shard.png` 171B `38a458b5`／`strip_boss_third_death_shard.png` 150B `bf8be177`（log `9be3944e`・gen `913f86d3`）；票3＝`colorhist_probe.py` `2ff1bc40`（18,483B）／报表 `deae7c69`（10,214B）。唤巡核验件（`9de3a457`→更新版）逐项复算照收。

## 一・三票判收

| 票 | 判 | 裁点 |
|---|---|---|
| 票1 walk 槽入 D10 ROW | **PASS**（六家 reds 空・verdict REPORT_ONLY・R2 双跑恒等・knight 重复格只报行 +77B） | **「并列新名」＝达成裁①**（⛔ 要求旧面物理归零）；fill 侧重做T057：把 `fill_frame_table_v3.py` 在 7 份 `fill_frame_table_v2.py`（`aa5eba29`）目录各补一份（同形制）・旧面保留；基座追认 fill v2 `aa5eba29` 为 v3 之母；在册腿 v2_1 引用 ⛔ 回改；`boil` 负值候入闸前定口径；0.61 贴线无余量照记 |
| 票2 death_shard 出图 | **PASS**（D2 宽 4 ✓・D3 炭木 ✓ `石脉` 0 命中・D1 守望者 `8fa6523a` 不动 ✓・零新色 ✓） | ①**熔潮 death 与守望者剪影三项全等＝照收**（death 碎屑 1.2s 四散・色族＋焰绸横纹＋tint 已可分・⛔ 返工）；③erase 落左内列**照收**（四块一致・⛔ 改居中）；首渲作废面带 `bf99e32b` 入账一句 |
| 票3 色数直方探针 | **PASS**（99 枚复算全等・丙只报・族内调色板口径） | 通规一句：**报表内嵌负控读数须与 self-test 同面同跑**（蒸馏窗自曝）；`_tools/` gitignored 照旧（⛔ 进 git）——**在册尺件面号记档于 production 文档**即算正典 |

## 二・路由

- 委派轮内出向 `send_message_to_chat_session` 全被平台挡（唤巡 §十三 实测：代投／唤醒电皆拒）⇒ 非委派轮恢复；本裁随作者轮直投（T056→编程侧・T057→帧表窗），另记 outbox。

## 三・下一手

- **T056（编程侧）**：death_shard 两枚进仓＋`assets.gd` GEN_NAMES +2＋`boss.gd` `DEATH_TEXTURES[codex_id]`＋改两注（`:23`／`:893`）→ 判收后二十四取 → **S58 批结案**。
- **T057（帧表窗）**：fill v3 七目录补落（并列新名）。
