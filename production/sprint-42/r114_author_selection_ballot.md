# R114 13 件候选作者选择票

> 13 项均未选择。本票只记录作者选择，不代选、不自动导入、不注册 SFX、不切片 VFX、不改生产。

## 选择说明

- 采纳：希望后续接入；仍需另行施工授权。
- 不采纳：保留在交付包内，不进入生产。
- 暂缓：保留待定，不作当前选择。
- 技术状态不是推荐：就绪仅表示槽位就绪，注册映射仍未实施；阻断表示存在前置缺口。

## 总览

- 候选：13 = 音频 8 + 时间线 2 + VFX 3
- 哈希核对：13/13
- 技术状态：就绪 5 / 阻断 7 / 待裁 1
- 候选专属生产调用：0/13
- 未选复选框：39/39

## 逐项选择

| ID | 源文件／建议落点 | SHA-256 | 技术状态 | 前置条件／携带 | 作者选择 | 作者备注 |
|---|---|---|---|---|---|---|
| A01 | `audio/boss-start.wav`<br>`resources/audio/boss-start.wav`<br>矩阵 `r114_receive_matrix.json:6`；契约 `r114_candidate_import_contract.md:22` | `86e1e9ce05563287b4ab23552aa9460f68a2dde9d12b166a2bb56a9848c73821` | **就绪** | 同类事件槽存在；Assets.SFX 注册/重定向未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A02 | `audio/coin.wav`<br>`resources/audio/coin.wav`<br>矩阵 `r114_receive_matrix.json:19`；契约 `r114_candidate_import_contract.md:23` | `e9842c631616a1aa273d8412a7456eba86e713d04aef82488b4be08f792ec1d6` | **就绪** | 同类事件槽存在；Assets.SFX 注册/重定向未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A03 | `audio/door.wav`<br>`resources/audio/door.wav`<br>矩阵 `r114_receive_matrix.json:32`；契约 `r114_candidate_import_contract.md:24` | `b9ca8af4b527800e38f08f4d6064925b0166dd116676b607ac38d718ed1a1108` | **待裁** | 过门音效槽待裁；Assets.SFX 注册未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A04 | `audio/footstep.wav`<br>`resources/audio/footstep.wav`<br>矩阵 `r114_receive_matrix.json:45`；契约 `r114_candidate_import_contract.md:25` | `173324f1b2ccfece62deabf78452e7b814e6fb2000b093c74ce25ec4a3116c7b` | **阻断** | 无 Assets.SFX 键/调用；注册未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A05 | `audio/heavy-hit.wav`<br>`resources/audio/heavy-hit.wav`<br>矩阵 `r114_receive_matrix.json:58`；契约 `r114_candidate_import_contract.md:26` | `4ac3078cd0cf27f4a8a1161131a87add1d5871002dd6171adeac84060d2ea35c` | **就绪** | 同类事件槽存在；Assets.SFX 注册/重定向未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A06 | `audio/light-hit.wav`<br>`resources/audio/light-hit.wav`<br>矩阵 `r114_receive_matrix.json:71`；契约 `r114_candidate_import_contract.md:27` | `75a4c2e4f562524365b19bc76328661ae5693f8e0c14da7e81424e171de6db75` | **就绪** | 同类事件槽存在；Assets.SFX 注册/重定向未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A07 | `audio/perfect-parry.wav`<br>`resources/audio/perfect-parry.wav`<br>矩阵 `r114_receive_matrix.json:94`；契约 `r114_candidate_import_contract.md:28` | `42e94faef6da7c880da9c51598b357a6c9502f33f10e3ef670861461d5134fb4` | **阻断** | 完美格挡无音效槽、仅火花；注册未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| A08 | `audio/upgrade.wav`<br>`resources/audio/upgrade.wav`<br>矩阵 `r114_receive_matrix.json:119`；契约 `r114_candidate_import_contract.md:29` | `1b915d825c7db8b623fcc041de414e989641b48a6c27434cc3fff22cfe6300d5` | **就绪** | 同类事件槽存在；Assets.SFX 注册/重定向未实施；携带 audio/manifest.json + audio/report.json | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| T01 | `timeline/recipes.json`<br>`tools/attack_timeline/approved/recipes.json`<br>矩阵 `r114_receive_matrix.json:319`；契约 `r114_candidate_import_contract.md:30` | `4d1eca114c6d0782a55168e7f4fa393911cafb18d9f34635b2495fa3240e8d2d` | **阻断** | 工具 verify 需 timelines.txt；生产 recipe ID/字段映射未定义 | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| T02 | `timeline/report.json`<br>`tools/attack_timeline/approved/report.json`<br>矩阵 `r114_receive_matrix.json:331`；契约 `r114_candidate_import_contract.md:31` | `6dc7bbf14dd2969751ad4fe723f66d237e8d6c859f1d400680452964e6503ecd` | **阻断** | 工具 verify 需 timelines.txt；生产 recipe ID/字段映射未定义 | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| V01 | `vfx/coin-collect.png`<br>`resources/vfx/coin-collect.png`<br>矩阵 `r114_receive_matrix.json:380`；契约 `r114_candidate_import_contract.md:32` | `e74622677851091c4fe30c3357e2469095a7c12fdeb284f57f2c091b1ed2d23e` | **阻断** | 携带 PIXELFX_LICENSE + NOTICE + 切片 JSON；需 SpriteFrames、寿命/缩放/z序/回退契约 | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| V02 | `vfx/crit-hit.png`<br>`resources/vfx/crit-hit.png`<br>矩阵 `r114_receive_matrix.json:406`；契约 `r114_candidate_import_contract.md:33` | `74bb2fe695ea4ba779f52345b27af981e576fa77b0e9b2eb8ed6ba4e39ff505c` | **阻断** | 携带 PIXELFX_LICENSE + NOTICE + 切片 JSON；需 SpriteFrames、寿命/缩放/z序/回退契约 | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |
| V03 | `vfx/heavy-cleave.png`<br>`resources/vfx/heavy-cleave.png`<br>矩阵 `r114_receive_matrix.json:419`；契约 `r114_candidate_import_contract.md:34` | `3dc02bb9aefc282a65bbe0a43d71b4dbaa592830ddc2310d125e78c6745a8047` | **阻断** | 携带 PIXELFX_LICENSE + NOTICE + 切片 JSON；需 SpriteFrames、寿命/缩放/z序/回退契约 | [ ] 采纳　[ ] 不采纳　[ ] 暂缓 | ________ |

## 边界

- 本票生成时 13 个建议生产落点均不存在，候选专属生产调用为 0/13。
- 未复制候选、未覆盖生产资源、未改 SFX 注册或 VFX 切片、未替作者选包。
- 未刷冻结表、未 commit/push、未起链、未运行 Godot。
