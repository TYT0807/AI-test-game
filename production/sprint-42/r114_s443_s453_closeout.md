# R114 s443—s453 收官

> 本文件静态收口 s443—s453 十一站证据、13 件候选状态与 4 件携带附件；当前停在等待作者填写选择票，不授权生产接入。

## 当前门

- 结论：GREEN
- 交接状态：`WAITING_AUTHOR_SELECTION`；作者票 39/39 未选。
- 不变量：34 = 13 候选 + 14 预览 + 7 证据；13+4 闭包；空/单选/全13 = 0/3/17。
- 技术状态：就绪 5 / 阻断 7 / 待裁 1；候选生产调用 0/13；建议生产落点存在 0/13。

## 十一站最终证书

| 站 | 最终证书 | 终态 | 检查（通过/失败） | 门禁／变异证据 | 历史 Godot | 结论 |
|---|---|---|---|---|---|---|
| s443 | `_tools/spr42_r114/s443_receive_matrix3.txt` | DONE | 17/0 | `package_knives=6/6 matrix_knives=4/4` | 20 | GREEN |
| s444 | `_tools/spr42_r114/s444_candidate_rehearsal6.txt` | DONE | 17/0 | `rehearsal_knives=5/5` | 20 | GREEN |
| s445 | `_tools/spr42_r114/s445_candidate_impact_audit3.txt` | DONE | 15/0 | `knives=5/5` | 0 | GREEN |
| s446 | `_tools/spr42_r114/s446_candidate_import_contract8.txt` | DONE | 15/0 | `knives=7/7` | 0 | GREEN |
| s447 | `_tools/spr42_r114/s447_author_selection_ballot3.txt` | DONE | 15/0 | `knives=5/5` | 0 | GREEN |
| s448 | `_tools/spr42_r114/s448_s443_s448_closeout3.txt` | DONE | 15/0 | `knives=7/7` | 0 | GREEN |
| s449 | `_tools/spr42_r114/s449_subset_gate9.txt` | DONE | 15/0 | `rejects=8/8 zero_copy=OK` | 0 | GREEN |
| s450 | `_tools/spr42_r114/s450_static_plan3.txt` | DONE | 15/0 | `rejects=8/8 zero_copy=OK` | 0 | GREEN |
| s451 | `_tools/spr42_r114/s451_static_work_orders12.txt` | DONE | 15/0 | `rejects=8/8 zero_copy=OK` | 0 | GREEN |
| s452 | `_tools/spr42_r114/s452_validation6.txt` | DONE | 15/0 | `rejects=8/8 zero_copy=OK` | 0 | GREEN |
| s453 | `_tools/spr42_r114/s453_gate6.txt` | DONE | 15/0 | `arms=21/21 positive=3/3 subset=9/9 reverse=9/9 zero_copy=OK` | 0 | GREEN |

## 13 件候选状态

| ID | 源文件 | 技术状态 | 建议生产落点 | 作者状态 |
|---|---|---|---|---|
| A01 | `audio/boss-start.wav` | 就绪 | `resources/audio/boss-start.wav` | `PENDING_AUTHOR_SELECTION` |
| A02 | `audio/coin.wav` | 就绪 | `resources/audio/coin.wav` | `PENDING_AUTHOR_SELECTION` |
| A03 | `audio/door.wav` | 待裁 | `resources/audio/door.wav` | `PENDING_AUTHOR_SELECTION` |
| A04 | `audio/footstep.wav` | 阻断 | `resources/audio/footstep.wav` | `PENDING_AUTHOR_SELECTION` |
| A05 | `audio/heavy-hit.wav` | 就绪 | `resources/audio/heavy-hit.wav` | `PENDING_AUTHOR_SELECTION` |
| A06 | `audio/light-hit.wav` | 就绪 | `resources/audio/light-hit.wav` | `PENDING_AUTHOR_SELECTION` |
| A07 | `audio/perfect-parry.wav` | 阻断 | `resources/audio/perfect-parry.wav` | `PENDING_AUTHOR_SELECTION` |
| A08 | `audio/upgrade.wav` | 就绪 | `resources/audio/upgrade.wav` | `PENDING_AUTHOR_SELECTION` |
| T01 | `timeline/recipes.json` | 阻断 | `tools/attack_timeline/approved/recipes.json` | `PENDING_AUTHOR_SELECTION` |
| T02 | `timeline/report.json` | 阻断 | `tools/attack_timeline/approved/report.json` | `PENDING_AUTHOR_SELECTION` |
| V01 | `vfx/coin-collect.png` | 阻断 | `resources/vfx/coin-collect.png` | `PENDING_AUTHOR_SELECTION` |
| V02 | `vfx/crit-hit.png` | 阻断 | `resources/vfx/crit-hit.png` | `PENDING_AUTHOR_SELECTION` |
| V03 | `vfx/heavy-cleave.png` | 阻断 | `resources/vfx/heavy-cleave.png` | `PENDING_AUTHOR_SELECTION` |

## 4 件携带附件

| 携带件 | SHA-256 | 字节 | 状态 |
|---|---|---|---|
| `audio/manifest.json` | `d8c8d5eac42e08dff012660c77dbe750d0d904e6192c707785afd170378a7bee` | 3833 | 存在且 SHA 匹配 |
| `audio/report.json` | `a38d59e98db490ae30ede87f435744161613ecceea6aa42b9faa1c56580b1c3b` | 3803 | 存在且 SHA 匹配 |
| `manifest.json` | `5383a8a8d8e4dafdebbaf8b40b86640912fcdd150e4362d45a94179957b83e12` | 7096 | 存在且 SHA 匹配 |
| `vfx/PIXELFX_LICENSE.txt` | `0a77565a50c3462831244452f129c38d2adc4fd07897cbeba8adc943f958604e` | 1093 | 存在且 SHA 匹配 |

## 子集闭包

| 合成子集 | 选中 | 闭包 | 结论 |
|---|---|---|---|
| empty | 0 | 0 | ACCEPT-OK |
| single A01 | 1 | 3 | ACCEPT-OK |
| full 13 | 13 | 17 | ACCEPT-OK |

## s452／s453 回归

- `S452-VALIDATION-STATIC MATCH items=13 carry=4 closures=0/3/17 crit=true/false sources=5 rejects=8/8 zero_copy=OK s448=OK`
- `S453-GATE-STATIC MATCH arms=21/21 positive=3/3 subset=9/9 reverse=9/9 zero_copy=OK`

## 八个反向变异臂

| 变异 | 期望拒绝 | 实际首条 | 结论 |
|---|---|---|---|
| candidate-hash | `candidate-hash` | `candidate-hash:audio/coin.wav` | REJECT-OK |
| carry-missing | `carry-missing` | `carry-missing:audio/manifest.json` | REJECT-OK |
| ballot-selected | `ballot-selected` | `ballot-selected` | REJECT-OK |
| production-call | `production-call` | `production-call:audio/coin.wav` | REJECT-OK |
| target-exists | `target-exists` | `target-exists:audio/boss-start.wav` | REJECT-OK |
| readme-drift | `readme-drift` | `readme-drift` | REJECT-OK |
| freeze-drift | `freeze-drift` | `freeze-drift` | REJECT-OK |
| zero-copy | `zero-copy-static` | `zero-copy-static:s454_closeout_candidate.py` | REJECT-OK |

## 边界

- 未代作者选包，未改选择票、矩阵、契约、README 或冻结表。
- 未复制或导入候选，未注册 SFX、未切片 VFX、未接时间线、未安排生产接入。
- 未改 scripts/scene/resources/tools，未 commit/push，未起链，未联网。
- s454 本车 Godot=0；安全车写前写后保护快照不变，以 s454 最终证书为准。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
