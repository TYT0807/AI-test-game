# R114 s461 s460 独立复核锁

> 本件钉死 s460 六件交付并在内存复现真实 s460 checker；同时锁定 s460 初始红证与 482→483 过程披露。

## 当前门

- 结论：GREEN
- 钉值：s460 6/6；s459 6/6；s458 6/6；s457 2/2。
- 索引复算：14 站／13 候选／4 携带／5 回归／10 负臂；闭包 0/3/17；作者票 39/39 未选。
- 保护面：files=482 agents=True import=135 uid=39（排除 s455—s461 七报告）；旧六报告排除把 s461 计入得 483。
- s460 终证：12/12 CHECK OK；初始红证与过程披露：OK。

## s460 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s460_s443_s459_static_chain_seal.md` | `f8f88226962ac636108da33a1c6d2c4c7a2357a4a54e25a0457804ea9d8d2aab` | 3535 | PIN-OK |
| `_tools/spr42_r114/s460_s443_s459_static_chain_seal_candidate.py` | `d4c7f395a053d5dfa7b0874fc1ea9a76cae9f1b3057bfbd57586153a07a46203` | 26203 | PIN-OK |
| `_tools/spr42_r114/s460_check_s443_s459_static_chain_seal_static.py` | `08f9a095e0c9632563f6bfd009501eb3216aef30a76e02957517f8bd28972967` | 19464 | PIN-OK |
| `_tools/spr42_r114/s460_s443_s459_static_chain_seal_car.py` | `2c1d7e8edd7fe1bba53f818e838064366ed0b13940013b534f28015e69d7ad27` | 22373 | PIN-OK |
| `_tools/spr42_r114/s460_approval_20261130.txt` | `bdb4a74f974b92da0f5418bb03196142f222cf7960cd9e200cd6de778b25ec02` | 1002 | PIN-OK |
| `_tools/spr42_r114/s460_s443_s459_static_chain_seal1.txt` | `5abef9c31509d2009a3f780250b2927f73e76d2687e8d71bffe209b58eb7b833` | 3482 | PIN-OK |

## s459 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s459_s458_review_lock.md` | `f7c2cf1eec497dab4b583b24a23f371f26e331a6576b94c21bc1d8123dec717e` | 3072 | PIN-OK |
| `_tools/spr42_r114/s459_s458_review_lock_candidate.py` | `140d89f35d41e95844b9e4d3a00cde10d3891051fc50cf1aa1b3d85033a447d5` | 23583 | PIN-OK |
| `_tools/spr42_r114/s459_check_s458_review_lock_static.py` | `fac1cae9b944026f973f22981fde134967aa8b1e80d458fb1ce23c474a338dbd` | 17403 | PIN-OK |
| `_tools/spr42_r114/s459_s458_review_lock_car.py` | `8a3386aaaa63bf3bb9ac23e880ff3772e7b539b05f3c4d1d96ce03b26f50b1fa` | 20288 | PIN-OK |
| `_tools/spr42_r114/s459_approval_20261130.txt` | `e67f71dea5f78875c9d02143b1982bcc1ada9cd6a3cc1eca0e99b39cbc726909` | 950 | PIN-OK |
| `_tools/spr42_r114/s459_s458_review_lock1.txt` | `a0cc6ba7fd71e9aa7aa92612c6c4b3fa0b56e382a3ae87c6f1fde059d71cacc6` | 3029 | PIN-OK |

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

## s460 过程披露

- 初始红证：`_tools/spr42_r114/s460_car_runtime_20261130T015109Z_pid30264/trip1_red_initial.txt`。
- 首次 apply 在写 s460 报告前运行旧排除面，旧五报告排除尚看不到 s460，得到 `old=482` 并触发 `RED-REGRESSION`。
- 未改旧 checker；s460 安全车在 s458/s459 包装器中对旧排除面做 s460 内存占位，模拟终树 `old=483`。
- 最终 s460 `trip=1 checks=12 failed=0` GREEN。

## 复现顺序

1. 真实 s460 checker：内存追加 s461 排除并对旧排除面做 s461 占位。
2. 写入 s461 唯一报告。
3. s461 静态 checker。

## 边界

- 未改 s443—s460 任何报告、证书、工具、矩阵、契约或作者票。
- 未在磁盘修改旧 checker 排除集合；只允许内存包装。
- 未复制、导入、注册、切片或接入 13 件候选；未代作者选择或推断意图。
- 未改 scripts/scene/resources/project.godot/README/冻结表/AGENTS。
- 未运行 Godot、未起链、未联网、未 commit/push、未刷新冻结表。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
