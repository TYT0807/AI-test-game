# R114 s460 s443—s459 静态链终树封条

> 本件在终树上钉死 s459/s458/s457 交付与保护面，并记录三个旧 checker 的内存复现口径；不授权任何候选生产接入。

## 当前门

- 结论：GREEN
- 钉值：s459 6/6；s458 6/6；s457 2/2。
- 索引复算：14 站／13 候选／4 携带／5 回归／10 负臂；闭包 0/3/17；作者票 39/39 未选。
- 保护面：files=482 agents=True import=135 uid=39（排除 s455—s460 六报告）；旧五报告排除把 s460 计入得 483。
- 终证：s459 12/12 CHECK OK；s458 红证／回滚证成立。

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

## 终树复现顺序

1. s457 真实 checker：内存追加 s458/s459/s460 排除。
2. s458 真实 checker：内存对齐 current 六报告／old 五报告排除。
3. s459 真实 checker：内存追加 s460 排除。
4. 写入 s460 唯一报告。
5. s460 静态 checker。

## 边界

- 未改 s443—s459 任何报告、证书、工具、矩阵、契约或作者票。
- 未在磁盘修改旧 checker 排除集合；只允许内存包装。
- 未复制、导入、注册、切片或接入 13 件候选；未代作者选择或推断意图。
- 未改 scripts/scene/resources/project.godot/README/冻结表/AGENTS。
- 未运行 Godot、未起链、未联网、未 commit/push、未刷新冻结表。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
