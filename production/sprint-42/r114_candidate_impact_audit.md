# R114 13 件候选静态影响审计

> 本文件只做静态审计，不授权生产接入；13 项仍为 `PENDING_AUTHOR_SELECTION`。

- 候选：13 = 音频 8 + 时间线 2 + VFX 3
- 作者待选：13/13
- 生产落点缺席：13/13
- 规范化撞名：0
- 许可证／验证携带组：3/3

| 源文件 | 建议落点 | 作者状态 | 目标 | 撞名 | 许可证／验证携带 | SHA-256（前12） |
|---|---|---|---|---|---|---|
| `audio/boss-start.wav` | `resources/audio/boss-start.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `86e1e9ce0556` |
| `audio/coin.wav` | `resources/audio/coin.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `e9842c631616` |
| `audio/door.wav` | `resources/audio/door.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `b9ca8af4b527` |
| `audio/footstep.wav` | `resources/audio/footstep.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `173324f1b2cc` |
| `audio/heavy-hit.wav` | `resources/audio/heavy-hit.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `4ac3078cd0cf` |
| `audio/light-hit.wav` | `resources/audio/light-hit.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `75a4c2e4f562` |
| `audio/perfect-parry.wav` | `resources/audio/perfect-parry.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `42e94faef6da` |
| `audio/upgrade.wav` | `resources/audio/upgrade.wav` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `audio/manifest.json` + `audio/report.json`（project-original procedural） | `1b915d825c7d` |
| `timeline/recipes.json` | `tools/attack_timeline/approved/recipes.json` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `timeline/report.json`（GREEN） | `4d1eca114c6d` |
| `timeline/report.json` | `tools/attack_timeline/approved/report.json` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `timeline/recipes.json`（GREEN） | `6dc7bbf14dd2` |
| `vfx/coin-collect.png` | `resources/vfx/coin-collect.png` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `vfx/PIXELFX_LICENSE.txt` + `vfx/PIXELFX_NOTICE.md`（MIT） | `e74622677851` |
| `vfx/crit-hit.png` | `resources/vfx/crit-hit.png` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `vfx/PIXELFX_LICENSE.txt` + `vfx/PIXELFX_NOTICE.md`（MIT） | `74bb2fe695ea` |
| `vfx/heavy-cleave.png` | `resources/vfx/heavy-cleave.png` | `PENDING_AUTHOR_SELECTION` | ABSENT | NO | `vfx/PIXELFX_LICENSE.txt` + `vfx/PIXELFX_NOTICE.md`（MIT） | `3dc02bb9aefc` |

## 边界

- 未复制、未覆盖、未引用任何候选生产落点。
- 未替作者选包，未改冻结表，未起链，未 commit/push。
- 后续若获授权接入，必须同时携带上表所列许可证或验证文件。
