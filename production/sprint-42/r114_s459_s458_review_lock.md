# R114 s459 s458 复核锁

> 本件把 s458 独立复核固化为可复现封条；真实作者票仍 39/39 未选，不授权任何候选生产接入。

## 当前门

- 结论：GREEN
- s458 六件钉值：6/6；s457 双钉值：保持。
- 索引复算：14 站／13 候选／4 携带／5 回归／10 负臂；闭包 0/3/17。
- 保护面：files=482 agents=True import=135 uid=39（排除 s455—s459 五报告）；旧四报告排除把 s459 计入得 483。
- s458 安全车：12/12 CHECK OK；初始红证与回滚证：OK。

## s458 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s458_pre_author_handoff.md` | `26e9fcd55544f17d0f49cd143845d8d39e4e3f85e560d58cc5c6b85cfa3bfc50` | 11005 | PIN-OK |
| `_tools/spr42_r114/s458_pre_author_handoff_candidate.py` | `5fd22aa476b9406087e397ef3e461ec65b2a6c9c2d63fe96396b9465aa743711` | 22286 | PIN-OK |
| `_tools/spr42_r114/s458_check_pre_author_handoff_static.py` | `271f3307b91c691f3d367cf3027c02ed3bce769feaa8f67254c3fa099d50f422` | 17045 | PIN-OK |
| `_tools/spr42_r114/s458_pre_author_handoff_car.py` | `baf38ab3e9531a6df868536e1bb23e1da09af7a2955358b62cd8a29b89ee2e05` | 18652 | PIN-OK |
| `_tools/spr42_r114/s458_approval_20261130.txt` | `7536d12c53e8144e30fd61880225ffce235e6af700adba77eb17d7bff0fe31a0` | 1037 | PIN-OK |
| `_tools/spr42_r114/s458_pre_author_handoff1.txt` | `c794eeb47a928bcf6c6b88fddd09275e1eeedbc4b3ce5eb8fbdc12b0e4dabee7` | 2659 | PIN-OK |

## s457 双钉值

| 文件 | SHA-256 | 字节 |
|---|---|---|
| `production/sprint-42/r114_s443_s456_closeout.md` | `64f1d0350dba55fa4c30628439fc412a0ea1e36e65612c2fed847807c27ad461` | 6337 |
| `_tools/spr42_r114/s457_s443_s456_closeout1.txt` | `1bfa773da7290f49a3675922f62cf1b7d7c4c5368c13a3c42934b34fc978dec0` | 3216 |

## s458 终态与红证

- 精确静态串：`S458-R114-PRE-AUTHOR-HANDOFF-STATIC MATCH stations=14 candidates=13 carries=4 closures=0/3/17 unchecked=39/39 regressions=5/5 negative_arms=10/10 protected=482 zero_copy=OK s457=OK`
- 终态串：`S458-R114 DONE stage=pre_author_handoff trip=1 checks=12 failed=0 production_writes=0 report_writes=1 godot_started=0`
- 12 个 CHECK 全 OK；`changed=[] readme_unchanged=True`；冻结表 MD5 保持。
- 初始红证：`_tools/spr42_r114/s458_car_runtime_20261130T012109Z_pid23536/trip1_red_initial.txt`（4 项 `FAIL output-carry`，`ROLLBACK restored=True`）。
- 回滚证：`_tools/spr42_r114/s458_backup_20261130T012112_377661Z/_rollback_certificate.json`（`all_restored=true`）。

## 复现顺序

1. s457 静态回归。
2. s458 静态 checker。
3. 写入 s459 唯一报告。
4. s459 静态 checker。

## 边界

- 未改 s443—s458 任何报告、证书、矩阵、契约、作者票或 s458 工具。
- 未复制、导入、注册、切片或接入 13 件候选；未代作者选择或推断意图。
- 未改 scripts/scene/resources/project.godot/README/冻结表/AGENTS。
- 未运行 Godot、未起链、未联网、未 commit/push、未刷新冻结表。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
