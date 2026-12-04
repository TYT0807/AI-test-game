# R114 s458 作者选择前交接索引

> 本件只做 s457 总收官的磁盘指纹索引与只读复现；当前作者票 39/39 未选，不授权任何候选生产接入。

## 当前门

- 结论：GREEN
- 交接状态：`WAITING_AUTHOR_SELECTION`
- 索引面：14 站证书／13 候选／4 携带／5 回归／10 负臂
- 保护面：files=482 agents=True import=135 uid=39（排除 s455/s456/s457/s458 四报告）
- 旧三报告排除反证：若把 s458 报告计入，files=483。

## s457 钉值

| 文件 | SHA-256 | 字节 |
|---|---|---|
| `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| `_tools/spr42_r114/s457_s443_s456_closeout1.txt` | `1bfa773da7290f49a3675922f62cf1b7d7c4c5368c13a3c42934b34fc978dec0` | 3216 |

## 14 站证书索引

| 站 | 路径 | SHA-256 | 字节 | 终态 | 检查 | 历史 Godot |
|---|---|---|---|---|---|---|
| s443 | `_tools/spr42_r114/s443_receive_matrix3.txt` | `76fa79f1dc0af4ef665a3ed988d24d937af4a4a750371f7d3acfd0f8c1663fac` | 23994 | DONE | 17/0 | 20 |
| s444 | `_tools/spr42_r114/s444_candidate_rehearsal6.txt` | `cb1af2a350bdd96bbe3d6e2c031fd7a27aa30a98a32eac03492fcc6de7f9a7ed` | 24087 | DONE | 17/0 | 20 |
| s445 | `_tools/spr42_r114/s445_candidate_impact_audit3.txt` | `fd9bf1809187c8e59b41a10410eddf4a2aca92ddfd31488615f8f0bca38e041f` | 2299 | DONE | 15/0 | 0 |
| s446 | `_tools/spr42_r114/s446_candidate_import_contract8.txt` | `19aec43af9e1efe6e0a50d57aceac033d515669346ade95df86ca44e72a40b0e` | 2417 | DONE | 15/0 | 0 |
| s447 | `_tools/spr42_r114/s447_author_selection_ballot3.txt` | `19c653c486aadf444ec46873e3c8a7092b3145ba13bb67cb4e2de4c52796070d` | 2343 | DONE | 15/0 | 0 |
| s448 | `_tools/spr42_r114/s448_s443_s448_closeout3.txt` | `052ba471abc86c22cfc527ead82bc7de4e3072e5c162f05b185882fcce4ab5fc` | 2377 | DONE | 15/0 | 0 |
| s449 | `_tools/spr42_r114/s449_subset_gate9.txt` | `1caa93a9640a28490ba7dbfdfe5b957f9071ac21554b4ac871b5c0b7998bf31a` | 2460 | DONE | 15/0 | 0 |
| s450 | `_tools/spr42_r114/s450_static_plan3.txt` | `80468ed96a7c62201aef99b5608650c3dc8ce6e5ea31144a451e02b5f9349001` | 2382 | DONE | 15/0 | 0 |
| s451 | `_tools/spr42_r114/s451_static_work_orders12.txt` | `38ad2e7adb5904d7a6c37a24587192b37b9a8c7c351050b8ba8af440e22c0e45` | 2511 | DONE | 15/0 | 0 |
| s452 | `_tools/spr42_r114/s452_validation6.txt` | `334c2f657d9f85eda3be2a017f3bd70368d10b22eccc4233faed50c2e1791ad7` | 2532 | DONE | 15/0 | 0 |
| s453 | `_tools/spr42_r114/s453_gate6.txt` | `be36eb8802436b7f613a375f65bfb60cc72f2927ceedcf3b30f1431f81187996` | 2536 | DONE | 15/0 | 0 |
| s454 | `_tools/spr42_r114/s454_s443_s453_closeout3.txt` | `962c36796e9ec44f10403e2292d879392f0058434b3d486d65f7b84f0fb5e0f0` | 2495 | DONE | 15/0 | 0 |
| s455 | `_tools/spr42_r114/s455_selection_intake6.txt` | `cd84663d5795156c28f8f613e2b69d7cd15b93f1051dc4785bb2f1bd4195feae` | 2819 | DONE | 15/0 | 0 |
| s456 | `_tools/spr42_r114/s456_s455_regression5.txt` | `5dd117eab5ba3512103de6bd566f06099773566ff0e393531bd2491e20a0c847` | 2951 | DONE | 15/0 | 0 |

## 13 候选索引

| ID | 路径 | SHA-256 | 字节 | 技术状态 | 建议落点 | 作者状态 |
|---|---|---|---|---|---|---|
| A01 | `production/sprint-42/r114_showcase/audio/boss-start.wav` | `86e1e9ce05563287b4ab23552aa9460f68a2dde9d12b166a2bb56a9848c73821` | 79424 | 就绪 | `resources/audio/boss-start.wav` | `PENDING_AUTHOR_SELECTION` |
| A02 | `production/sprint-42/r114_showcase/audio/coin.wav` | `e9842c631616a1aa273d8412a7456eba86e713d04aef82488b4be08f792ec1d6` | 19448 | 就绪 | `resources/audio/coin.wav` | `PENDING_AUTHOR_SELECTION` |
| A03 | `production/sprint-42/r114_showcase/audio/door.wav` | `b9ca8af4b527800e38f08f4d6064925b0166dd116676b607ac38d718ed1a1108` | 44144 | 待裁 | `resources/audio/door.wav` | `PENDING_AUTHOR_SELECTION` |
| A04 | `production/sprint-42/r114_showcase/audio/footstep.wav` | `173324f1b2ccfece62deabf78452e7b814e6fb2000b093c74ce25ec4a3116c7b` | 14156 | 阻断 | `resources/audio/footstep.wav` | `PENDING_AUTHOR_SELECTION` |
| A05 | `production/sprint-42/r114_showcase/audio/heavy-hit.wav` | `4ac3078cd0cf27f4a8a1161131a87add1d5871002dd6171adeac84060d2ea35c` | 28268 | 就绪 | `resources/audio/heavy-hit.wav` | `PENDING_AUTHOR_SELECTION` |
| A06 | `production/sprint-42/r114_showcase/audio/light-hit.wav` | `75a4c2e4f562524365b19bc76328661ae5693f8e0c14da7e81424e171de6db75` | 15920 | 就绪 | `resources/audio/light-hit.wav` | `PENDING_AUTHOR_SELECTION` |
| A07 | `production/sprint-42/r114_showcase/audio/perfect-parry.wav` | `42e94faef6da7c880da9c51598b357a6c9502f33f10e3ef670861461d5134fb4` | 24740 | 阻断 | `resources/audio/perfect-parry.wav` | `PENDING_AUTHOR_SELECTION` |
| A08 | `production/sprint-42/r114_showcase/audio/upgrade.wav` | `1b915d825c7db8b623fcc041de414e989641b48a6c27434cc3fff22cfe6300d5` | 57374 | 就绪 | `resources/audio/upgrade.wav` | `PENDING_AUTHOR_SELECTION` |
| T01 | `production/sprint-42/r114_showcase/timeline/recipes.json` | `4d1eca114c6d0782a55168e7f4fa393911cafb18d9f34635b2495fa3240e8d2d` | 842 | 阻断 | `tools/attack_timeline/approved/recipes.json` | `PENDING_AUTHOR_SELECTION` |
| T02 | `production/sprint-42/r114_showcase/timeline/report.json` | `6dc7bbf14dd2969751ad4fe723f66d237e8d6c859f1d400680452964e6503ecd` | 381 | 阻断 | `tools/attack_timeline/approved/report.json` | `PENDING_AUTHOR_SELECTION` |
| V01 | `production/sprint-42/r114_showcase/vfx/coin-collect.png` | `e74622677851091c4fe30c3357e2469095a7c12fdeb284f57f2c091b1ed2d23e` | 56514 | 阻断 | `resources/vfx/coin-collect.png` | `PENDING_AUTHOR_SELECTION` |
| V02 | `production/sprint-42/r114_showcase/vfx/crit-hit.png` | `74bb2fe695ea4ba779f52345b27af981e576fa77b0e9b2eb8ed6ba4e39ff505c` | 16678 | 阻断 | `resources/vfx/crit-hit.png` | `PENDING_AUTHOR_SELECTION` |
| V03 | `production/sprint-42/r114_showcase/vfx/heavy-cleave.png` | `3dc02bb9aefc282a65bbe0a43d71b4dbaa592830ddc2310d125e78c6745a8047` | 48248 | 阻断 | `resources/vfx/heavy-cleave.png` | `PENDING_AUTHOR_SELECTION` |

## 4 携带索引

| 路径 | SHA-256 | 字节 | 状态 |
|---|---|---|---|
| `production/sprint-42/r114_showcase/audio/manifest.json` | `d8c8d5eac42e08dff012660c77dbe750d0d904e6192c707785afd170378a7bee` | 3833 | 存在且 SHA 匹配 |
| `production/sprint-42/r114_showcase/audio/report.json` | `a38d59e98db490ae30ede87f435744161613ecceea6aa42b9faa1c56580b1c3b` | 3803 | 存在且 SHA 匹配 |
| `production/sprint-42/r114_showcase/manifest.json` | `5383a8a8d8e4dafdebbaf8b40b86640912fcdd150e4362d45a94179957b83e12` | 7096 | 存在且 SHA 匹配 |
| `production/sprint-42/r114_showcase/vfx/PIXELFX_LICENSE.txt` | `0a77565a50c3462831244452f129c38d2adc4fd07897cbeba8adc943f958604e` | 1093 | 存在且 SHA 匹配 |

## 5 回归索引

| 站 | 证书路径 | SHA-256 | 字节 | 精确标记 | 终态 |
|---|---|---|---|---|---|
| s452 | `_tools/spr42_r114/s452_validation6.txt` | `334c2f657d9f85eda3be2a017f3bd70368d10b22eccc4233faed50c2e1791ad7` | 2532 | `S452-VALIDATION-STATIC MATCH items=13 carry=4 closures=0/3/17 crit=true/false sources=5 rejects=8/8 zero_copy=OK s448=OK` | DONE |
| s453 | `_tools/spr42_r114/s453_gate6.txt` | `be36eb8802436b7f613a375f65bfb60cc72f2927ceedcf3b30f1431f81187996` | 2536 | `S453-GATE-STATIC MATCH arms=21/21 positive=3/3 subset=9/9 reverse=9/9 zero_copy=OK` | DONE |
| s454 | `_tools/spr42_r114/s454_s443_s453_closeout3.txt` | `962c36796e9ec44f10403e2292d879392f0058434b3d486d65f7b84f0fb5e0f0` | 2495 | `S454-CLOSEOUT-STATIC MATCH stations=11 candidates=13 carries=4 closures=0/3/17 arms=8/8 zero_copy=OK` | DONE |
| s455 | `_tools/spr42_r114/s455_selection_intake6.txt` | `cd84663d5795156c28f8f613e2b69d7cd15b93f1051dc4785bb2f1bd4195feae` | 2819 | `S455-SELECTION-INTAKE-STATIC MATCH actual=WAITING_AUTHOR_SELECTION unchecked=39/39 fixtures=8/8 rejects=12/12 zero_copy=OK s454=OK` | DONE |
| s456 | `_tools/spr42_r114/s456_s455_regression5.txt` | `5dd117eab5ba3512103de6bd566f06099773566ff0e393531bd2491e20a0c847` | 2951 | `S456-S455-REGRESSION-STATIC MATCH first_match=OK checker_teeth=OK protected=OK fixtures=8/8 rejects=12/12 negative_arms=9/9 regressions=4/4 zero_copy=OK` | DONE |

## 10 负臂索引

| 负臂 | 期望首条 | 实际首条 | 结论 | 来源路径 | 来源 SHA-256 | 来源字节 |
|---|---|---|---|---|---|---|
| station-cert-missing | `station-cert-missing` | `station-cert-missing:s455` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| station-cert-red | `station-cert-red` | `station-cert-red:s454` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| candidate-hash | `candidate-hash` | `candidate-hash:audio/coin.wav` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| carry-missing | `carry-missing` | `carry-missing:audio/manifest.json` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| ballot-selected | `ballot-selected` | `ballot-selected` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| production-call | `production-call` | `production-call:audio/coin.wav` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| target-exists | `target-exists` | `target-exists:audio/boss-start.wav` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| freeze-drift | `freeze-drift` | `freeze-drift` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| readme-drift | `readme-drift` | `readme-drift` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| s456-marker-drift | `s456-marker-drift` | `s456-marker-drift` | REJECT-OK | `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |

## 只读复现

- 生成器：`python _tools/spr42_r114/s458_pre_author_handoff_candidate.py --check`
- checker：`python _tools/spr42_r114/s458_check_pre_author_handoff_static.py`
- 两命令均只读；不得把静态 GREEN 当生产授权。

## 边界

- 未改 s443—s457 任何报告、证书、矩阵、契约或作者票。
- 未复制、导入、注册、切片或接入 13 件候选；未代作者选择或推断意图。
- 未改 scripts/scene/resources/project.godot/README/冻结表/AGENTS。
- 未运行 Godot、未起链、未联网、未 commit/push、未刷新冻结表。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
