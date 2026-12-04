# R114 s508 s507 独立复核锁

> 本件钉死 s507 六件交付并在内存复现真实 s507 checker；s507 两趟红证真实保留，本件不伪造 red_initial、未删除任何红证，s486 首趟红证继续真实保留；W-1 动态写口自 s507 站起即为进程内审计钩子实测，本件承前。

## 当前门

- 结论：GREEN
- 钉值：s507 6/6；s506 6/6；s505 6/6；s504 6/6；s503 6/6；s502 6/6；s501 6/6；s500 6/6；s499 6/6；s498 6/6；s497 6/6；s496 6/6；s495 6/6；s494 6/6；s493 6/6；s492 6/6；s491 6/6；s490 6/6；s489 6/6；s488 6/6；s487 6/6；s486 6/6；s485 6/6；s484 6/6；s483 6/6；s482 6/6；s481 6/6；s480 6/6；s479 6/6；s478 6/6；s477 6/6；s476 6/6；s475 6/6；s474 6/6；s473 6/6；s472 6/6；s471 6/6；s470 6/6；s469 6/6；s468 6/6；s467 6/6；s466 6/6；s465 6/6；s464 6/6；s463 6/6；s462 6/6；s461 6/6；s460 6/6；s459 6/6；s458 6/6；s457 2/2。
- 索引复算：14 站／13 候选／4 携带／5 回归／10 负臂；闭包 0/3/17；作者票 39/39 未选。
- 保护面：files=482 agents=True import=135 uid=39（排除 s455—s508 五十四报告）；旧五十三报告排除把 s508 计入得 483。
- s507 终证：12/12 CHECK OK（口径已排除 CHECK rollback）；s507 两趟红证真实保留，不伪造 red_initial；s486 首趟红证继续真实保留。

## s507 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s507_s506_independent_review_lock.md` | `f0d7e5f227a3634cecf75fe643bcbc233269983731ba9de930bb8d30de038380` | 53299 | PIN-OK |
| `_tools/spr42_r114/s507_s506_independent_review_lock_candidate.py` | `50e7436dc93916f4c7f99e13b3a1702c7aa25accb24f126b62508a08dfedf7b5` | 215115 | PIN-OK |
| `_tools/spr42_r114/s507_check_s506_independent_review_lock_static.py` | `c792e3641b25ac08e76bf7b092a8c510a5cf118f3eb0f2889b45736a2ea974af` | 188639 | PIN-OK |
| `_tools/spr42_r114/s507_s506_independent_review_lock_car.py` | `e15dc620507a5ff65ff073354b6e13e84726ad1dec6d4f0dae6d827485645a3b` | 53165 | PIN-OK |
| `_tools/spr42_r114/s507_approval_20261130.txt` | `fa1c19c2dedd0a4078e611683b6d3527830c5c25133d4f92d447a53a55ca3146` | 245 | PIN-OK |
| `_tools/spr42_r114/s507_s506_independent_review_lock1.txt` | `278e079da4492cdcf2a6cb866e0e06932f339b6174ef493166f10b26ee4191f2` | 8756 | PIN-OK |

## s506 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s506_s505_independent_review_lock.md` | `65d04661c7523e01b86e61d18de1f0da3cc56866b5e452184fa011395605ec09` | 50201 | PIN-OK |
| `_tools/spr42_r114/s506_s505_independent_review_lock_candidate.py` | `739745421e2e6a2dd4b695e3ad76ece79d30ac233b35240a020cfa2191c29897` | 200283 | PIN-OK |
| `_tools/spr42_r114/s506_check_s505_independent_review_lock_static.py` | `45d529d7206cc8f44a181215f58ab261f072e8562686a79ebac0709555e5d6ff` | 178791 | PIN-OK |
| `_tools/spr42_r114/s506_s505_independent_review_lock_car.py` | `322726e2f8762de02d9ad9404704f9061ed10b1b02a2a72e1fb954d51d247e4d` | 44276 | PIN-OK |
| `_tools/spr42_r114/s506_approval_20261130.txt` | `838e40fee555bd68639c4bc797c2c5b14af9b00cd5a0fbdb88df981cf7fe15cb` | 245 | PIN-OK |
| `_tools/spr42_r114/s506_s505_independent_review_lock1.txt` | `dd5e87cd62c93231f12648497f806041ac9f05cafe94dd3b390b8ccb2bb6c49b` | 5961 | PIN-OK |

## s505 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s505_s504_independent_review_lock.md` | `6a4c8cb4b4fdbc5fe7041a23e20d688c1978509eb678d0cb8a3d8f5ce38ddd05` | 48981 | PIN-OK |
| `_tools/spr42_r114/s505_s504_independent_review_lock_candidate.py` | `6b9f89b64cf0c8834cff7eb9f1048742e02cbb76562164e110e71bd7f3d02e1a` | 197234 | PIN-OK |
| `_tools/spr42_r114/s505_check_s504_independent_review_lock_static.py` | `0987bb4f22f245d4c8d06f7a9e69352ae6c62519775038bbd5266d65ca491006` | 176361 | PIN-OK |
| `_tools/spr42_r114/s505_s504_independent_review_lock_car.py` | `a6c551352356cea477213aa3e9261b92a71ab8f45c8365dc9cf1d13de5329e40` | 43063 | PIN-OK |
| `_tools/spr42_r114/s505_approval_20261130.txt` | `ff738c47a9465f2beecf8346451550967873c10f7eae6ca3ca129e46f2ff1c29` | 245 | PIN-OK |
| `_tools/spr42_r114/s505_s504_independent_review_lock1.txt` | `5de722d3f265135a3811868ad1f6aab0726b6d21a638d70a7960a1d3d5b26572` | 5900 | PIN-OK |

## s504 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s504_s503_independent_review_lock.md` | `a22c51bb6881a82e9e8504254a3330df9270fcff399a7ddd786fe0fee3b6949e` | 47982 | PIN-OK |
| `_tools/spr42_r114/s504_s503_independent_review_lock_candidate.py` | `00104b08aff85493cb72611dc2a3c38552a83daa26974e413d94669ad16b26dc` | 194480 | PIN-OK |
| `_tools/spr42_r114/s504_check_s503_independent_review_lock_static.py` | `7897e5004197f1a54ce5f68369f62cf8ae704089bb9abd557eeefa05af6eff4e` | 174095 | PIN-OK |
| `_tools/spr42_r114/s504_s503_independent_review_lock_car.py` | `b4dff4076013084415833bc150a81321906a78004ec110b719509ee1d96ba7f7` | 41889 | PIN-OK |
| `_tools/spr42_r114/s504_approval_20261130.txt` | `ed60fae51b75ff434ff3cc7134fe89f78e2930c1054b899593d00078f7d4aa4b` | 245 | PIN-OK |
| `_tools/spr42_r114/s504_s503_independent_review_lock1.txt` | `a032580fe92847ed16b407484239a8034d6da791a30e1f5efe114544e2c24881` | 5835 | PIN-OK |

## s503 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s503_s502_independent_review_lock.md` | `22231a13cbd881ce960548f740d0763e65ebd4b0c359c7fff8e8eeb644f8775c` | 46986 | PIN-OK |
| `_tools/spr42_r114/s503_s502_independent_review_lock_candidate.py` | `d09169d804f84e3903847821189c3e66d2a1839aa8da02d89f8e145ff4c30120` | 189143 | PIN-OK |
| `_tools/spr42_r114/s503_check_s502_independent_review_lock_static.py` | `875ab1ef9a8cf3dc9d489a0890b2f11d4912bdc0b884a70ffeb00e9f3fabc6d1` | 169232 | PIN-OK |
| `_tools/spr42_r114/s503_s502_independent_review_lock_car.py` | `3acc3fb4a18457243db85fd755d56982a5b0cbd5593fbd493bd15fb731ba563a` | 40756 | PIN-OK |
| `_tools/spr42_r114/s503_approval_20261130.txt` | `be0b45afb76f5ecb0c05ee9b758844186720c25db3f12ec009c1548ab3f755fa` | 245 | PIN-OK |
| `_tools/spr42_r114/s503_s502_independent_review_lock1.txt` | `0bd54647490af9b86c4d49aaf8138ffb314dc55a64f464dcdb84fe45c25e98fa` | 5776 | PIN-OK |

## s502 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s502_s501_independent_review_lock.md` | `587f725d48511f9dd837ee8283a7fc64251eb4bf02d5b0d3e000196739cf649a` | 45987 | PIN-OK |
| `_tools/spr42_r114/s502_s501_independent_review_lock_candidate.py` | `4b185c2b01f725800d3cb3e398f68a1bc831fe06239ee7634f78f2eb8ff14086` | 183836 | PIN-OK |
| `_tools/spr42_r114/s502_check_s501_independent_review_lock_static.py` | `8e0db3acef29584af921435832706a7ace9f70730c8a72213ab9016423bb7ee5` | 164401 | PIN-OK |
| `_tools/spr42_r114/s502_s501_independent_review_lock_car.py` | `3efbe49b57a8b53352977fc31cb408094d1aaa7f54aa05e31a3c133eeb57d54a` | 39607 | PIN-OK |
| `_tools/spr42_r114/s502_approval_20261130.txt` | `8e81bf9dbad0ced59845075c5681a58f2dca4a795fd58bbdaf61a7268db34f59` | 245 | PIN-OK |
| `_tools/spr42_r114/s502_s501_independent_review_lock1.txt` | `9d1c5a21544179941a9694b399b85e7ac222074331834ea4e05d54e7b2b352b5` | 5715 | PIN-OK |

## s501 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s501_s500_independent_review_lock.md` | `1f49a04d66590ef17827391afcd33ab65cf998fed2993f038445f4abcdf2dc58` | 44988 | PIN-OK |
| `_tools/spr42_r114/s501_s500_independent_review_lock_candidate.py` | `fcf173d25991adea1fd09f6fee1e7dc92519fcb5b3e289ae6d8b9d78035c0048` | 178570 | PIN-OK |
| `_tools/spr42_r114/s501_check_s500_independent_review_lock_static.py` | `44868375392d65f178b4404ff430dced48bb14d4a79f4396092b665c867d96ae` | 159609 | PIN-OK |
| `_tools/spr42_r114/s501_s500_independent_review_lock_car.py` | `1473736787c9dbcda5c75a027f0fe84cf05d98a956f5f1eea5ab2cbc264e7c15` | 38460 | PIN-OK |
| `_tools/spr42_r114/s501_approval_20261130.txt` | `ed8cda5da4b282c8391b6a322798b1fd0b0af561cdf8ca35ac257b6a5d22991c` | 245 | PIN-OK |
| `_tools/spr42_r114/s501_s500_independent_review_lock1.txt` | `7ea15ac702202d821fb338517e0cf1af6f8cff073e47803204006f4cbf8f40f3` | 5656 | PIN-OK |

## s500 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s500_s499_independent_review_lock.md` | `cd8778eb5177a71e0ce59bdc9760cc88821f0e6c5d614b5ca3093593ec93c8eb` | 43989 | PIN-OK |
| `_tools/spr42_r114/s500_s499_independent_review_lock_candidate.py` | `0f20596053cc6a62012f6ada7b6b2b0f983468038ba9de75a8fe4a7a54c60662` | 173347 | PIN-OK |
| `_tools/spr42_r114/s500_check_s499_independent_review_lock_static.py` | `9545eff93aee6a7a6fe4195dd3fda5423ba3f167564c615d537befc809f9d79b` | 154863 | PIN-OK |
| `_tools/spr42_r114/s500_s499_independent_review_lock_car.py` | `e201dda83250249129dfb1baad5d24c32bd18dbd2fdef5e90325f34fef8c9159` | 37328 | PIN-OK |
| `_tools/spr42_r114/s500_approval_20261130.txt` | `86d5ed7bb6c0ccf6c1c1cdf7af8ec407393c43838fbbc47e454288a95f31a590` | 245 | PIN-OK |
| `_tools/spr42_r114/s500_s499_independent_review_lock1.txt` | `10d40d0bee3efb2233c7bae37a5ca20d0da3d1930dfbfad8b3828ab7521a4701` | 5591 | PIN-OK |

## s499 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s499_s498_independent_review_lock.md` | `ad2889baedc8bf4eeafd5251061443cd1881976e0e2136e09ce6ed71b7c7c962` | 42990 | PIN-OK |
| `_tools/spr42_r114/s499_s498_independent_review_lock_candidate.py` | `0a735da50ffa04329d68d12005ce414bb3ef4d9865631b63fa7eeace1822e6b7` | 168178 | PIN-OK |
| `_tools/spr42_r114/s499_check_s498_independent_review_lock_static.py` | `2d480612a74ab2b6eb11ae8a8ab74701c07cb9172b4445862ee72df26eb3ec73` | 150170 | PIN-OK |
| `_tools/spr42_r114/s499_s498_independent_review_lock_car.py` | `1ce75df8671804a533200a0a61ae46789e5bcc586fd67a08c3d2b7bdf9281e3d` | 36224 | PIN-OK |
| `_tools/spr42_r114/s499_approval_20261130.txt` | `5742cd6528d821b1038c594832aa7cadab2d231e66fd229b1628fc25d4b02d0c` | 245 | PIN-OK |
| `_tools/spr42_r114/s499_s498_independent_review_lock1.txt` | `796aed3ff7422d55e53adb1ce7024b41b8c0169e0bdb9dd4776a9837e8be939b` | 5530 | PIN-OK |

## s498 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s498_s497_independent_review_lock.md` | `05420346fcd406581f9f116b4c6a97e3657db8ff873afc505a539cf016c9668f` | 41991 | PIN-OK |
| `_tools/spr42_r114/s498_s497_independent_review_lock_candidate.py` | `2387c67f9e24f290d6d947a0c2e4bc817e2bd55b54de8e9ad1d1323056d8caf2` | 163053 | PIN-OK |
| `_tools/spr42_r114/s498_check_s497_independent_review_lock_static.py` | `2f3ac229cd5f09eb5c1cb85e43e9bb8ea1d32777a7ecc143ab6451ecab35bf6c` | 145522 | PIN-OK |
| `_tools/spr42_r114/s498_s497_independent_review_lock_car.py` | `256baa63d82710b125115165529e48b8489a2ed4878742fe5b1256799f8287a4` | 35120 | PIN-OK |
| `_tools/spr42_r114/s498_approval_20261130.txt` | `8cde143cdc5ca7071bc6695d058f2f768c47c1805ada7ff6c8c694db69dc291c` | 245 | PIN-OK |
| `_tools/spr42_r114/s498_s497_independent_review_lock1.txt` | `1ee772e0c6e9875f42b9175306e06232c6feaf8c49c2abf2096c90d3f2b22c1a` | 5456 | PIN-OK |

## s497 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s497_s496_independent_review_lock.md` | `0b8ae19bec3a39e6cdeb8c3ff11a92e9eca7b4149510a2cbeacb8f75e7e06251` | 40992 | PIN-OK |
| `_tools/spr42_r114/s497_s496_independent_review_lock_candidate.py` | `a401ca92925512b83918c860310e84ad0d534ec31892a3febc262af0587ca802` | 157974 | PIN-OK |
| `_tools/spr42_r114/s497_check_s496_independent_review_lock_static.py` | `89003b498deb455288728d7feab62a486d2ee619389826eeded3e76c26774abb` | 140917 | PIN-OK |
| `_tools/spr42_r114/s497_s496_independent_review_lock_car.py` | `1fdbfaad4d113fc4c29c18f0a1d4afba633abb4e0bd2ed0ad204c34cce7a36bc` | 34043 | PIN-OK |
| `_tools/spr42_r114/s497_approval_20261130.txt` | `6e9a6364317c860840d448a5104eea7ff93af0defe01c038c4dc7e3b765c40d4` | 245 | PIN-OK |
| `_tools/spr42_r114/s497_s496_independent_review_lock1.txt` | `70bf7344f27fae0ecb3c6f47561543cc64cd786fde17a1af331a9ab9023e5ced` | 5407 | PIN-OK |

## s496 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s496_s495_independent_review_lock.md` | `5a7012c336555c01b59e24c8ae12d70ac00c1230bd45dead8b67bf96696cf734` | 39993 | PIN-OK |
| `_tools/spr42_r114/s496_s495_independent_review_lock_candidate.py` | `5c00944ba3720e6c00b71b306d52fec468dad80fb1e1a80827d1b627061c75c6` | 152934 | PIN-OK |
| `_tools/spr42_r114/s496_check_s495_independent_review_lock_static.py` | `beae2db21f4f929373fde7409d1a21ee13b677e88d5e8d4464c0aae79619282b` | 136353 | PIN-OK |
| `_tools/spr42_r114/s496_s495_independent_review_lock_car.py` | `946e4273fab32a97a28beb5d9dbb5e17e5d3049187e84578e48d43681895b37a` | 32963 | PIN-OK |
| `_tools/spr42_r114/s496_approval_20261130.txt` | `548ee9c1caabbe2fa583d7dd46164595a86960c3f94732e316c4f622dba4729b` | 245 | PIN-OK |
| `_tools/spr42_r114/s496_s495_independent_review_lock1.txt` | `d74de382eb9e805e8bb741334b37d3f09dcd9dda379814c0ea1cfea683962adc` | 5348 | PIN-OK |

## s495 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s495_s494_independent_review_lock.md` | `6cf9e1145f320accc6e92152dddd1facd043f5b0d4ac9a125e902a0c60380338` | 38991 | PIN-OK |
| `_tools/spr42_r114/s495_s494_independent_review_lock_candidate.py` | `e3209b9a4f01bfd7c41187ce9fccaa4b1d5070894736bb2527ebe52a9c15fe9f` | 147939 | PIN-OK |
| `_tools/spr42_r114/s495_check_s494_independent_review_lock_static.py` | `04d2ba4509c709ef388ccc17fc41ba7c0aec6368f0e142133b7dbab09ae53599` | 131833 | PIN-OK |
| `_tools/spr42_r114/s495_s494_independent_review_lock_car.py` | `ba1f72e0215553e2608d09df2c815554f44ddde38e086ba07b4c552de496c306` | 31891 | PIN-OK |
| `_tools/spr42_r114/s495_approval_20261130.txt` | `90ab079d49b2dc83a26056aabd6de6c8b879ae8889685711d45f4d08fe1e0f10` | 245 | PIN-OK |
| `_tools/spr42_r114/s495_s494_independent_review_lock1.txt` | `c4bab48dc36b1ed2027e5e51ecb4ed334a7d33b205b68fd56a554890a3f1ab98` | 5287 | PIN-OK |

## s494 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s494_s493_independent_review_lock.md` | `ef2f8a717c9bc8d30cd1cffa962172586503d2284347ec993fb60cfa427defcd` | 37992 | PIN-OK |
| `_tools/spr42_r114/s494_s493_independent_review_lock_candidate.py` | `51ad7908547fd1295c6d252f09424750c4e2a984bdec9133031d9f0ffea0f8fc` | 142991 | PIN-OK |
| `_tools/spr42_r114/s494_check_s493_independent_review_lock_static.py` | `dee8f3f259eed6785d6439d34160dc937eabd28c5d584fad5cd64f8239907da7` | 127367 | PIN-OK |
| `_tools/spr42_r114/s494_s493_independent_review_lock_car.py` | `d97d92f61721193df654f85b6adea52f51e35a9d324b79ce59d672f80fffe22c` | 30864 | PIN-OK |
| `_tools/spr42_r114/s494_approval_20261130.txt` | `e316c6ea370f86b396edb09c66be87aa02eef25c191ec9d433b3269995ba4217` | 245 | PIN-OK |
| `_tools/spr42_r114/s494_s493_independent_review_lock1.txt` | `dc47acd08127013f8a45bcd3a87fe3071a9cd6a8d9a567b6d721c91c19f13c52` | 5222 | PIN-OK |

## s493 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s493_s492_independent_review_lock.md` | `38799e5401d03ff752cfc603fe45ff0b862f8071cd7bba98251693bf5a70aa51` | 36996 | PIN-OK |
| `_tools/spr42_r114/s493_s492_independent_review_lock_candidate.py` | `8fb1611af14adc37cad44b5a1f5698c9297b39c2d04181cda3b91977f2d01096` | 138117 | PIN-OK |
| `_tools/spr42_r114/s493_check_s492_independent_review_lock_static.py` | `278d36fe14d1c82956d484d6186d434d217ae59c22d71d717f24c2ff7b0eef1b` | 122965 | PIN-OK |
| `_tools/spr42_r114/s493_s492_independent_review_lock_car.py` | `54385e96f9cdb9e1e463ead60ea1f0fd5104d9bdc20493296d05f28013f6479c` | 30604 | PIN-OK |
| `_tools/spr42_r114/s493_approval_20261130.txt` | `c1a043867acc24065ccc20fa32eb159228014cde2a95017878c28cdfa5b52bc9` | 245 | PIN-OK |
| `_tools/spr42_r114/s493_s492_independent_review_lock1.txt` | `7171664c6fd1e2215347009617ed5bc01c7b41cb292ef779c5981c1203b90989` | 5163 | PIN-OK |

## s492 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s492_s491_independent_review_lock.md` | `5a4cf519be54a2ef6f0e57a35526fadde1f41117fd5e45b1b860c900428627ce` | 35997 | PIN-OK |
| `_tools/spr42_r114/s492_s491_independent_review_lock_candidate.py` | `e9313d5495b22b9d2714fde978ff52899782b41a375cc374f75ad566e83623b9` | 133270 | PIN-OK |
| `_tools/spr42_r114/s492_check_s491_independent_review_lock_static.py` | `8d88a6c11ff7c26e018d4dd7fb8aca9c582093ef4f0e28bcd36a0d0e088012ce` | 118592 | PIN-OK |
| `_tools/spr42_r114/s492_s491_independent_review_lock_car.py` | `42ede2850fd58b6f1f533d79ced5c43d38f5412c6f69596b6c2a0c6fad513bc1` | 30309 | PIN-OK |
| `_tools/spr42_r114/s492_approval_20261130.txt` | `9990fb6b96b0d7c35ab9fab8932b10ce73997f2f703fee974aef472b507451a8` | 245 | PIN-OK |
| `_tools/spr42_r114/s492_s491_independent_review_lock1.txt` | `127fd1b967299ed947ea8d8d7cd8e76782f28f0a4c9049d2afe2260543bc6549` | 5102 | PIN-OK |

## s491 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s491_s490_independent_review_lock.md` | `239383655cffbff40f454b7540d546e582cf42690ccb7d6b28ce91582aa08ba4` | 34998 | PIN-OK |
| `_tools/spr42_r114/s491_s490_independent_review_lock_candidate.py` | `63357323e78f19a8016cfd272a647df00165469358e30fc947df8b49b944ce8c` | 128464 | PIN-OK |
| `_tools/spr42_r114/s491_check_s490_independent_review_lock_static.py` | `3d6e6f5b0fd78eaf5996bf02cbb2ea80cb6941ce2b6e85f03f07f8cafac16312` | 114258 | PIN-OK |
| `_tools/spr42_r114/s491_s490_independent_review_lock_car.py` | `ee3fb81282bcefb6f4b59a87f8c90b7b92195a8d94e9fa9821eba6c8a530fce8` | 30002 | PIN-OK |
| `_tools/spr42_r114/s491_approval_20261130.txt` | `901b21fafae72414ebc8dfc565f3749392256cb3aeb7fedd432d184290441078` | 245 | PIN-OK |
| `_tools/spr42_r114/s491_s490_independent_review_lock1.txt` | `d82d78c0ba65d8c69fb740e22ac7396a901c0d7d4444019e07f7c05ee36a20f2` | 5043 | PIN-OK |

## s490 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s490_s489_independent_review_lock.md` | `abc4ad875f3b51a946f21036cbc533aeba743ff1f14165729c5b75ce01ab7f02` | 33999 | PIN-OK |
| `_tools/spr42_r114/s490_s489_independent_review_lock_candidate.py` | `5ab38ba10b3a3f6f2d0d9076d68d7eef48b40ba4b2e9644da4b143015fa48bf9` | 123701 | PIN-OK |
| `_tools/spr42_r114/s490_check_s489_independent_review_lock_static.py` | `b55470e797f3e885a28f4688a69f01f5b0e63cd18311a17358936616a9b57347` | 109970 | PIN-OK |
| `_tools/spr42_r114/s490_s489_independent_review_lock_car.py` | `38de6deb1ef18586abbbcceed4b182c53e6300a8813d35ea8299a54145b9370b` | 29696 | PIN-OK |
| `_tools/spr42_r114/s490_approval_20261130.txt` | `aa669ed9a30e3bc7b2fa94397f5e9ea8c264a43bf0a355f546abb07f2ff73f29` | 245 | PIN-OK |
| `_tools/spr42_r114/s490_s489_independent_review_lock1.txt` | `191004e497ba43958a653ce6642e7de64199599262ec002981dc18175fcf9f73` | 4978 | PIN-OK |

## s489 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s489_s488_independent_review_lock.md` | `806f898842cec93de0c128ea3b1f70cbba318d69ca9390c1b83dd9366967d6c1` | 33000 | PIN-OK |
| `_tools/spr42_r114/s489_s488_independent_review_lock_candidate.py` | `f8379a5fad79e0d78117854784d10e70ca9ce32cfd0e6cc05796ac8eeeddd04f` | 118992 | PIN-OK |
| `_tools/spr42_r114/s489_check_s488_independent_review_lock_static.py` | `349b34ad920b1913a2ee28e126ac16d957e8483de357a6c6b3c744069a64df18` | 105735 | PIN-OK |
| `_tools/spr42_r114/s489_s488_independent_review_lock_car.py` | `f4770b36a100d7cc7656aae2fc520e15f0ee2948b7f782ecfab539045ffd4d36` | 29404 | PIN-OK |
| `_tools/spr42_r114/s489_approval_20261130.txt` | `ee248cbd7f11a0b7d50d36d4ed7dc3c8ba532a4108deb49e18ed312e89e9d6bd` | 245 | PIN-OK |
| `_tools/spr42_r114/s489_s488_independent_review_lock1.txt` | `7a72ab7bc378dfc9b7b29ec715322d1e6bc1a588a6d930f5f056fecb97d12e0e` | 4917 | PIN-OK |

## s488 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s488_s487_independent_review_lock.md` | `46d1f4651def734c32258b85c31070f2e79fd7a14ec12ab44602f702a94d9218` | 32001 | PIN-OK |
| `_tools/spr42_r114/s488_s487_independent_review_lock_candidate.py` | `847443bd595c74d546f0cb7e7add23152a4a64756122c0e84f21d19248cde133` | 114327 | PIN-OK |
| `_tools/spr42_r114/s488_check_s487_independent_review_lock_static.py` | `c7def2ee1d7e554365068253850cd4408d24f85158329684f29dede0ed2a5e3b` | 101545 | PIN-OK |
| `_tools/spr42_r114/s488_s487_independent_review_lock_car.py` | `bac239eecaa818dbd7ed25438932698477d6ceccf48230a25508481a4e41d0e4` | 29102 | PIN-OK |
| `_tools/spr42_r114/s488_approval_20261130.txt` | `6bda7cd2e6d69865079367149275462f08d507da673350357e61d2e906b3cda7` | 245 | PIN-OK |
| `_tools/spr42_r114/s488_s487_independent_review_lock1.txt` | `c0fe9afd87985c2f84d307052377cae06a09063c312ac061a2d72f186e53d72c` | 4848 | PIN-OK |

## s487 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s487_s486_independent_review_lock.md` | `030c976b48fb4b4cb062418ab9eff086c681fb035929388a7282b884466266b6` | 30915 | PIN-OK |
| `_tools/spr42_r114/s487_s486_independent_review_lock_candidate.py` | `34356700320621347599f7dfac7bb967f46836866f4800ea294e123191791b3d` | 109600 | PIN-OK |
| `_tools/spr42_r114/s487_check_s486_independent_review_lock_static.py` | `a9431e8090ffbda6a4be7ba6e8e7a71bb9af308551e2e322008e2ffdbba483aa` | 97393 | PIN-OK |
| `_tools/spr42_r114/s487_s486_independent_review_lock_car.py` | `156501a6b4da81246701b96b2ac143fb04d53acc1afeb664421044e074093655` | 28789 | PIN-OK |
| `_tools/spr42_r114/s487_approval_20261130.txt` | `85b13f6d949c4964a6ae6246ea8166986d0353ea9df8dbc949d04f737fc5e3c2` | 245 | PIN-OK |
| `_tools/spr42_r114/s487_s486_independent_review_lock1.txt` | `6a04f72b1373899b8b3c23ebbf4aac07b9d74fcd38146c06355e34385614cde6` | 4779 | PIN-OK |

## s486 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s486_s485_independent_review_lock.md` | `47833f01d8f489444641757a68f414ee8a08478daa9c127828fd973a4d2c10f5` | 29653 | PIN-OK |
| `_tools/spr42_r114/s486_s485_independent_review_lock_candidate.py` | `fd139b7550d7925dd0500a74523acab62ed2538ca556df6dd9a9f42ce197ca10` | 103698 | PIN-OK |
| `_tools/spr42_r114/s486_check_s485_independent_review_lock_static.py` | `8a534c115cfd67683f0165a7c2061fda8afb7ded760a9e4ec29de993ae65f5df` | 92133 | PIN-OK |
| `_tools/spr42_r114/s486_s485_independent_review_lock_car.py` | `77a1a758654226da157393072f3e9befe4508c6a58e61fca6eac6c72c9a36d22` | 28354 | PIN-OK |
| `_tools/spr42_r114/s486_approval_20261130.txt` | `2caf2d2b5d2850a2cda5abd099948f45c5d9dc996d38fb1b693a173dbe4f0a7e` | 245 | PIN-OK |
| `_tools/spr42_r114/s486_s485_independent_review_lock1.txt` | `4cca06af8195f057250f710bcd65d985bf984624595b4096cbda31b72506634a` | 4681 | PIN-OK |

## s485 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s485_s484_independent_review_lock.md` | `bbc1dfe1ce06d9a1be3f3c268ae401c113732a888cf7fb976415705738d1cc7f` | 28653 | PIN-OK |
| `_tools/spr42_r114/s485_s484_independent_review_lock_candidate.py` | `ffe140c72882583a7ed8e04a6e85a0a3149e977487667593e2aa4f9a7a63f4d9` | 99165 | PIN-OK |
| `_tools/spr42_r114/s485_check_s484_independent_review_lock_static.py` | `374b6b3821a81b8247e15987fa41affbcdaad67d5b1c293647a426fec0af061f` | 88073 | PIN-OK |
| `_tools/spr42_r114/s485_s484_independent_review_lock_car.py` | `27a3e6c3b59f3e01293fb29ac2f970613abc2f4b654119acb3331db324705b19` | 28037 | PIN-OK |
| `_tools/spr42_r114/s485_approval_20261130.txt` | `001d248d485c0667719b3129d291dd75b9d3e326cbea9880f9199fe0e5a980c6` | 245 | PIN-OK |
| `_tools/spr42_r114/s485_s484_independent_review_lock1.txt` | `c3059a61156ebab2c602fa52cf52c4ff114a8b9d16a06c06d5b576e784655faf` | 4620 | PIN-OK |

## s484 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s484_s483_independent_review_lock.md` | `ef39276f46270207a660c0011e256a3257b0167acc2a4d8e8d01d12a998108d7` | 27655 | PIN-OK |
| `_tools/spr42_r114/s484_s483_independent_review_lock_candidate.py` | `15f7a91d28a880132c61b2230b505e89a563d39eb2898031906f201665b3bc0d` | 94677 | PIN-OK |
| `_tools/spr42_r114/s484_check_s483_independent_review_lock_static.py` | `865badff211d39dc7a876fed57ab13322cd4c2eb05a226bd0993611435f119c4` | 84036 | PIN-OK |
| `_tools/spr42_r114/s484_s483_independent_review_lock_car.py` | `e03a8b39cc470116f560b8414ee78dba3dd5df7add8c6d3a135f5d8b06400dae` | 27719 | PIN-OK |
| `_tools/spr42_r114/s484_approval_20261130.txt` | `a29d88219f7c4afd1f2c8972f8f4c67c9e59dfd0bf005b0c1b6806fbb36eee2c` | 245 | PIN-OK |
| `_tools/spr42_r114/s484_s483_independent_review_lock1.txt` | `9536712750927e056f92757e4bad3fc59f626f43a096bf2db3aed56636e18d3f` | 4555 | PIN-OK |

## s483 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s483_s482_independent_review_lock.md` | `993e8633642a7f6e0a752f75ad9698d17d04e34df5d4702bd1e75f407a1cc48a` | 26662 | PIN-OK |
| `_tools/spr42_r114/s483_s482_independent_review_lock_candidate.py` | `46fcaa699f0659f3034066554be2a58d1ca76079caeb287fd7c8ed93d92b2f3c` | 90263 | PIN-OK |
| `_tools/spr42_r114/s483_check_s482_independent_review_lock_static.py` | `d51642895a6bd9d6a4c16b1f7c64c9b78c95b607879f8ba54c8692d1d1e8d3f5` | 80046 | PIN-OK |
| `_tools/spr42_r114/s483_s482_independent_review_lock_car.py` | `3d47c9ed8f18d6ab720afe2bf223cf2351c6c302560e6dadc1dac46b1492fa4e` | 27454 | PIN-OK |
| `_tools/spr42_r114/s483_approval_20261130.txt` | `a53f4c5e1538f4fd84d6d5c0e0a9335c2256425e33ccd19f67e2cf3703325455` | 245 | PIN-OK |
| `_tools/spr42_r114/s483_s482_independent_review_lock1.txt` | `51099714cf7234b0c3e6902e176fe9efe4143f4dc1204ccec5ec98bc3b3e5d92` | 4495 | PIN-OK |

## s482 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s482_s481_independent_review_lock.md` | `f277b682fd2b667dd35a61dd798ee09353d8d72a95fbbd607626c523c0919d4e` | 25664 | PIN-OK |
| `_tools/spr42_r114/s482_s481_independent_review_lock_candidate.py` | `7b7e83e74d49120392a0407bee8b30333ae1c18fc14c4fac7aef68ed1d00d952` | 85877 | PIN-OK |
| `_tools/spr42_r114/s482_check_s481_independent_review_lock_static.py` | `946e952b8b8f3fc69804663f18bab11f26ff49ee1708dca782fefde959d936fc` | 76106 | PIN-OK |
| `_tools/spr42_r114/s482_s481_independent_review_lock_car.py` | `497ab92005704085381cdd0cc99aa6b766420aee5b115f20933990c6cb5cffd8` | 27140 | PIN-OK |
| `_tools/spr42_r114/s482_approval_20261130.txt` | `34190acacf092b744ded2af951f44cfa5ba4a0445028d9a57fe0e8a2ea304a7b` | 245 | PIN-OK |
| `_tools/spr42_r114/s482_s481_independent_review_lock1.txt` | `38e6588e8085eccd33577c0b2aded1c7a47863b118f9e0301ffcf68bd77375b6` | 4435 | PIN-OK |

## s481 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s481_s480_independent_review_lock.md` | `505e83d50a372576446eaea1478ce3c9dd776990ca843e59395816e710fabbd0` | 24668 | PIN-OK |
| `_tools/spr42_r114/s481_s480_independent_review_lock_candidate.py` | `6db74aa79f3b8fb76450cec79ba4f50248008bab21b1b7895433fc354a9b7f0b` | 81553 | PIN-OK |
| `_tools/spr42_r114/s481_check_s480_independent_review_lock_static.py` | `fd64d8a9d67e4776f85ce08b23e1cdf4352ebb14716995cf1286c9be537d0279` | 72226 | PIN-OK |
| `_tools/spr42_r114/s481_s480_independent_review_lock_car.py` | `63da69955254b92935443b906621336961aa95d1a1325565034c495c9f6a2fc9` | 26833 | PIN-OK |
| `_tools/spr42_r114/s481_approval_20261130.txt` | `ea24fee0d0d8e1bc51dcdd0c78041e32032276552323109e6ac20369bd96f890` | 245 | PIN-OK |
| `_tools/spr42_r114/s481_s480_independent_review_lock1.txt` | `f8175be58349dfe1ec1e44348c8a7eef42d4c05632a8893fc9143e90e99d96dd` | 4375 | PIN-OK |

## s480 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s480_s479_independent_review_lock.md` | `c90290e7ebf5d88c10c0a5d88fcf10ea76324efe0914980ba24ff25af10f2e34` | 23671 | PIN-OK |
| `_tools/spr42_r114/s480_s479_independent_review_lock_candidate.py` | `ad63fa30b8e5c2234a039332e684e49faee3e777a8d6448ec10efa047d8d9a0b` | 77271 | PIN-OK |
| `_tools/spr42_r114/s480_check_s479_independent_review_lock_static.py` | `92d5a5040e12f8898cdd2ba4c658f26d54b0e0f61c895fbefc71e8386a4616b1` | 68391 | PIN-OK |
| `_tools/spr42_r114/s480_s479_independent_review_lock_car.py` | `39c119fcdc8f134ea52f2e487a7ee3817e458315ad1a8c6a119af9b3281e8b91` | 26527 | PIN-OK |
| `_tools/spr42_r114/s480_approval_20261130.txt` | `91168604bb61a3f8172d75d7899fe14b5647cffad4fae97608be00bf45bbe061` | 245 | PIN-OK |
| `_tools/spr42_r114/s480_s479_independent_review_lock1.txt` | `64604c8094dabe76123903191665fbf5722da22c9fd2affd8a5d930389300f06` | 4311 | PIN-OK |

## s479 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s479_s478_independent_review_lock.md` | `38b619e217da27c6ed5d752a596b73afbaca4b412a1e495d3bc12ebcfc259af7` | 22674 | PIN-OK |
| `_tools/spr42_r114/s479_s478_independent_review_lock_candidate.py` | `d8dcb53324a9a5b1de577b0748c5215279e225d629db2271e93a571b9ef00275` | 73043 | PIN-OK |
| `_tools/spr42_r114/s479_check_s478_independent_review_lock_static.py` | `92bbe7378272a9931a61fb04aaefd865ad34b8a3f42be790469058b9ab24cceb` | 64609 | PIN-OK |
| `_tools/spr42_r114/s479_s478_independent_review_lock_car.py` | `8d34fb958618538598c2deaa500c20140146607c40ef21cd49a4184347bf5e90` | 26216 | PIN-OK |
| `_tools/spr42_r114/s479_approval_20261130.txt` | `4540a1cf1ca022dde237071be03dbee66bb4dcb0881db5683993ac26814f4a30` | 245 | PIN-OK |
| `_tools/spr42_r114/s479_s478_independent_review_lock1.txt` | `98373c8b3ed3a9159685940ebd8c5c35a22cb6880ce371517b7ebdbd3593d350` | 4250 | PIN-OK |

## s478 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s478_s477_independent_review_lock.md` | `e3f6da3a014db82385b174c7cec9848b9f2651736c0152f1d8b8719a1315a1a0` | 21677 | PIN-OK |
| `_tools/spr42_r114/s478_s477_independent_review_lock_candidate.py` | `9967c4fe89af3c979a803986158fa00e8c12888563f44eab89cb05150e959511` | 68859 | PIN-OK |
| `_tools/spr42_r114/s478_check_s477_independent_review_lock_static.py` | `02fdf757a96c6f029896feb71f6adca29bd607c3192495d4995f76c767a8b31e` | 60852 | PIN-OK |
| `_tools/spr42_r114/s478_s477_independent_review_lock_car.py` | `faddd36ac70d7ba3269f52a4fcea8af8606399aeee141c57c5e37280610b9568` | 25914 | PIN-OK |
| `_tools/spr42_r114/s478_approval_20261130.txt` | `e2ec457361c9f6421015e530fde8b7aa93248d89b249c9ce8886e4038d3f26f7` | 245 | PIN-OK |
| `_tools/spr42_r114/s478_s477_independent_review_lock1.txt` | `9aada311f2e45953842fcb3b9ac483b16ea42273dbdc682f7e7079e44dd04f11` | 4181 | PIN-OK |

## s477 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s477_s476_independent_review_lock.md` | `38f080883757062371238791ea108c249d61b147e8de6ce350300f6fc6bddca0` | 20680 | PIN-OK |
| `_tools/spr42_r114/s477_s476_independent_review_lock_candidate.py` | `23b2a95dd2bdbef8a5919e954ed5d3793cb5393c6783a7044290b0e526735fa8` | 64721 | PIN-OK |
| `_tools/spr42_r114/s477_check_s476_independent_review_lock_static.py` | `f9cae3e0169cb42e282552540e3443b3b2529f7abacd6ad1d286c466a3fcaa80` | 57158 | PIN-OK |
| `_tools/spr42_r114/s477_s476_independent_review_lock_car.py` | `e2f5089b25aa210e4adeff892cd4c8fcf87ef1b00c81cb480af6f43b4af26763` | 25594 | PIN-OK |
| `_tools/spr42_r114/s477_approval_20261130.txt` | `29ec4d40ba8f8f296c4a6749228a01bd4f211b7c860629f861b7ac9eb1cf394a` | 245 | PIN-OK |
| `_tools/spr42_r114/s477_s476_independent_review_lock1.txt` | `0880384e49def5af3907ae9165dc62004fddc7b5033f984dba97c2dfe097fec8` | 4124 | PIN-OK |

## s476 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s476_s475_independent_review_lock.md` | `e30cfab812fed177116b04ddcc689bdc12e9e227604632a75190dbf4d2f37807` | 19682 | PIN-OK |
| `_tools/spr42_r114/s476_s475_independent_review_lock_candidate.py` | `f0977a31fd20e85f0e270b6cce6b9de81434d8f79b540dec62384284cdf41ee5` | 60963 | PIN-OK |
| `_tools/spr42_r114/s476_check_s475_independent_review_lock_static.py` | `4959723cdc4030dcfb86dd13ee2d91c55aebae1dfe4605bc5855731a43607886` | 53499 | PIN-OK |
| `_tools/spr42_r114/s476_s475_independent_review_lock_car.py` | `fda7c31a981f002bcf7b89c8392bfe4b17ee63b0815475e757776c50a8af330d` | 25282 | PIN-OK |
| `_tools/spr42_r114/s476_approval_20261130.txt` | `5812b5ec1f1bd6e756767957bb4cfa5e62c8c74a26ec9fc9753a1da60b1ce108` | 1241 | PIN-OK |
| `_tools/spr42_r114/s476_s475_independent_review_lock1.txt` | `c23ac3768fe6169e343c087d951daf14cb153ea6d08246359285bb7d61333735` | 4063 | PIN-OK |

## s475 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s475_s474_independent_review_lock.md` | `0a389ca3279dce18bd6e429b20b4be4c85b6c1d4c947da1dad388756a47a1ed9` | 18681 | PIN-OK |
| `_tools/spr42_r114/s475_s474_independent_review_lock_candidate.py` | `57ea8ec968259b5e5c22c55f23a840603a442ab7f2dd277569d6f3eea0ef46cf` | 57273 | PIN-OK |
| `_tools/spr42_r114/s475_check_s474_independent_review_lock_static.py` | `b060f55738f01811c927841cd8af8bd72e9f658e9dc2c74f4ac40fab3e7ab3e1` | 49938 | PIN-OK |
| `_tools/spr42_r114/s475_s474_independent_review_lock_car.py` | `1c4d69c9b19e397dce3559e3479c1fd2a43f33e555563b385f846b2217ece475` | 24964 | PIN-OK |
| `_tools/spr42_r114/s475_approval_20261130.txt` | `fca46be5425fc0fa51e5ee1f0321ef51afc080486669017cc86c94325b31b937` | 1227 | PIN-OK |
| `_tools/spr42_r114/s475_s474_independent_review_lock1.txt` | `c9bfc2c7c4fcc7d3786d35c59c604bba5c9eeae08fc4f5c71dab77418c5e9920` | 4004 | PIN-OK |

## s474 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s474_s473_independent_review_lock.md` | `f272f11d9ce98ecbd376ad7912d1fefc98feecb3a4b91ba56b30633b21798f34` | 17680 | PIN-OK |
| `_tools/spr42_r114/s474_s473_independent_review_lock_candidate.py` | `b3051d00c6ceb234747a1fbdf33d145700392c5971945a17290dde3f289a83b9` | 53600 | PIN-OK |
| `_tools/spr42_r114/s474_check_s473_independent_review_lock_static.py` | `c9f6acfc84a47b211e0586071c68fd3b6f59f9c91d3d0f44bf1dd2412d0bea02` | 46393 | PIN-OK |
| `_tools/spr42_r114/s474_s473_independent_review_lock_car.py` | `1575f62c365efa0f289ec062d944d7550394ea31c7f16567ae8bd1fe290e9e26` | 24654 | PIN-OK |
| `_tools/spr42_r114/s474_approval_20261130.txt` | `4a238eb877ca28382f7f944e37a739c5b992c8ef59eab667596699190be1071e` | 1215 | PIN-OK |
| `_tools/spr42_r114/s474_s473_independent_review_lock1.txt` | `9ddedd501a4e1f425744c55eddd6e243445127ec82c664422d88ca062504c2d0` | 3939 | PIN-OK |

## s473 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s473_s472_independent_review_lock.md` | `9b846c36d366afc2141af3cd02bc9d7f4d4260f5a363c2eaad7a0654dd870f67` | 16682 | PIN-OK |
| `_tools/spr42_r114/s473_s472_independent_review_lock_candidate.py` | `75d26920c772eb421a06e01cf02acef892c7f4a7c9681fda336a2ff17986b11f` | 49992 | PIN-OK |
| `_tools/spr42_r114/s473_check_s472_independent_review_lock_static.py` | `a5b6288a4f41ed6240ae5406fb300525c488842c28a7a2b8af9900612851ce1b` | 42894 | PIN-OK |
| `_tools/spr42_r114/s473_s472_independent_review_lock_car.py` | `5e4182e61fe31be229dcee3315ae00b0e8dc7f4bed1ef25830eab796205773f1` | 24348 | PIN-OK |
| `_tools/spr42_r114/s473_approval_20261130.txt` | `f987113d491061e9efb86ed0769bf50a956ed697fe59fd6ec7b148456a31aa2d` | 1207 | PIN-OK |
| `_tools/spr42_r114/s473_s472_independent_review_lock1.txt` | `a05f9895d6f1448119639ea49864929f3e5ed91ec2ad2f89111d2b9af59805d4` | 3878 | PIN-OK |

## s472 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s472_s471_independent_review_lock.md` | `7145e989fcad72c8b3cb68246fe9f22eff58e7b8b320f776cc935fa2f2140c95` | 15798 | PIN-OK |
| `_tools/spr42_r114/s472_s471_independent_review_lock_candidate.py` | `71164f763fc19de2448538bf0fdefd5defe6a13cd3aae7f9dc17205682ae7c77` | 46583 | PIN-OK |
| `_tools/spr42_r114/s472_check_s471_independent_review_lock_static.py` | `66381ba848e0ee53c11d7d384cac03b272642277ad81c1a633b3d6241d488c04` | 39579 | PIN-OK |
| `_tools/spr42_r114/s472_s471_independent_review_lock_car.py` | `d18567e46fb2d88b03c3dcc8689281e6bb8fd5cc039fb58669fd1c9221383579` | 24056 | PIN-OK |
| `_tools/spr42_r114/s472_approval_20261130.txt` | `d648845d424096c59dbf67ff6c5ba4dd6a15e7474793035a853166f578208dc3` | 1211 | PIN-OK |
| `_tools/spr42_r114/s472_s471_independent_review_lock1.txt` | `958f08e67b1be8f3c17cb5edf3438a304b98776965452dd631438f7008431d08` | 3819 | PIN-OK |

## s471 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s471_s470_independent_review_lock.md` | `45ff284a4dd8730642f2ce61adc187ad93ba92bbf7811e0b2d4c2732c071c53c` | 14642 | PIN-OK |
| `_tools/spr42_r114/s471_s470_independent_review_lock_candidate.py` | `fcb1d7c6ffe189761edb54c61d44f8218ddd9f31763077cb40d1ed38336b38c7` | 42881 | PIN-OK |
| `_tools/spr42_r114/s471_check_s470_independent_review_lock_static.py` | `49dc38e361b41424daef9abcef3a52a36d58caebcdc4eea2be7330e9dd7aa819` | 36065 | PIN-OK |
| `_tools/spr42_r114/s471_s470_independent_review_lock_car.py` | `1221b9e91e847c63b843223cff9492f9b5757dc668b797a89e132d7cf52f76e9` | 23732 | PIN-OK |
| `_tools/spr42_r114/s471_approval_20261130.txt` | `68a3ae4d450ad1ca973fdb256341897425a3db14cd6c468f3376d6063b1deede` | 1195 | PIN-OK |
| `_tools/spr42_r114/s471_s470_independent_review_lock1.txt` | `b88f2d132d6aac0ee6d861dc8048a3632bb4d3400a3e5d851d0319684bca7eb3` | 3756 | PIN-OK |

## s470 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s470_s469_independent_review_lock.md` | `a221d75da5a272ef6c228efe7a4897c3190aea1f3b91aead73e1ffb78fd5d05d` | 14166 | PIN-OK |
| `_tools/spr42_r114/s470_s469_independent_review_lock_candidate.py` | `de83180ce12e7462c1107f6af9ed6d8333cbf1abc00a0ea7e9444e2280cd5c86` | 40006 | PIN-OK |
| `_tools/spr42_r114/s470_check_s469_independent_review_lock_static.py` | `4e5edb83f7de08d0cfc7716bcd86b3194ee6b0f0ecabbb7ab5295593b2826ff0` | 32990 | PIN-OK |
| `_tools/spr42_r114/s470_s469_independent_review_lock_car.py` | `035a13cf865247648c639c795fc7266c3b9a0edd70081755fbf76076ac9126fd` | 23458 | PIN-OK |
| `_tools/spr42_r114/s470_approval_20261130.txt` | `0d77fdbf4b5fa26e9ffd7a96ea82df4a46be24d088319ce0c45828f9f9f32062` | 1150 | PIN-OK |
| `_tools/spr42_r114/s470_s469_independent_review_lock1.txt` | `9a4171d9bc34beff68499f1c9c27e6fdb298a255f3a6cb8a5dca78bc9a61874b` | 3693 | PIN-OK |

## s469 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s469_s468_independent_review_lock.md` | `9f7a762f6d0eefb3ce34d2a408f5146b6d19342f4986025f3a1bc753b712cd10` | 12368 | PIN-OK |
| `_tools/spr42_r114/s469_s468_independent_review_lock_candidate.py` | `9fb6b25d16429a9a5db9b636ea0d62a607d3e2d0f9b35fee537ed1d992a47871` | 35224 | PIN-OK |
| `_tools/spr42_r114/s469_check_s468_independent_review_lock_static.py` | `f47f648cf8a0809bc0429507329042eb056596940c42e17472f7154ee8de9f98` | 28870 | PIN-OK |
| `_tools/spr42_r114/s469_s468_independent_review_lock_car.py` | `d6190973d238b01593b54dc9f5962cb8f08c174051624ccb343103b2ebc9aae4` | 23059 | PIN-OK |
| `_tools/spr42_r114/s469_approval_20261130.txt` | `75277b9fa80c6a651f25ee53fd3011b032b4b771e955f81778b9466e9550b360` | 1043 | PIN-OK |
| `_tools/spr42_r114/s469_s468_independent_review_lock1.txt` | `97275a76ee8a4fd578db4fdedac79e878df512a55af79600aeb1674a811b72d6` | 3632 | PIN-OK |

## s468 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s468_s467_independent_review_lock.md` | `3410a7e6ac3625a4f73c9f6f03b7eb71de4efc47aa9fb6032086dfa4d7c75917` | 11370 | PIN-OK |
| `_tools/spr42_r114/s468_s467_independent_review_lock_candidate.py` | `8234888e29f23bb66af7d5e2cb00f7a283288dbbeea424e457afbdc42a975831` | 33950 | PIN-OK |
| `_tools/spr42_r114/s468_check_s467_independent_review_lock_static.py` | `5cb977e89c86ddb2546163b5153f7fbb9abd6b26dc0a9a37a1569ae95022fc3b` | 27925 | PIN-OK |
| `_tools/spr42_r114/s468_s467_independent_review_lock_car.py` | `9ec8d8bb89495d8f6a23d8b9383a3b55f7e548d5f25374a582d5432520c5e3a8` | 22729 | PIN-OK |
| `_tools/spr42_r114/s468_approval_20261130.txt` | `6f4fe1a6311593c0ad8996f263653770e19cd866b95a9a57547dc723186f8637` | 1034 | PIN-OK |
| `_tools/spr42_r114/s468_s467_independent_review_lock1.txt` | `75051560b4748c24fe87720ff6f2cc842d65336ea33bafa8e61a2368bced56e5` | 3571 | PIN-OK |

## s467 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s467_s466_independent_review_lock.md` | `93a63fd9f2270bfcfaff9f2dd626e07f1b67cae3645028d6d3101c79c303c5f4` | 10372 | PIN-OK |
| `_tools/spr42_r114/s467_s466_independent_review_lock_candidate.py` | `1ee1660febffb652250286ee9870c463990b645682f3ef84f873177eb57255c6` | 32652 | PIN-OK |
| `_tools/spr42_r114/s467_check_s466_independent_review_lock_static.py` | `e5159867961d6effb704fe3f2244da5ced1db4e5c36c0ac42a4607fe674143cb` | 26650 | PIN-OK |
| `_tools/spr42_r114/s467_s466_independent_review_lock_car.py` | `a12c00f553e4521beb0eef9660d435bead69202cbf31fc19d0a2f58a8c6fbd7d` | 22396 | PIN-OK |
| `_tools/spr42_r114/s467_approval_20261130.txt` | `b018a05b55356c020f2addd0d2095def523a88a1bb9ea95388fb60d547374266` | 1022 | PIN-OK |
| `_tools/spr42_r114/s467_s466_independent_review_lock1.txt` | `520133d58ef8ad45fcc5df7d05e6caec7e784902dd807f097928198fb256c1dd` | 3503 | PIN-OK |

## s466 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s466_s465_independent_review_lock.md` | `6201537a624236ad6ff8acbd25b1e511f56e0a9b9a2195a374eec5bc99907511` | 9375 | PIN-OK |
| `_tools/spr42_r114/s466_s465_independent_review_lock_candidate.py` | `63e42d9ad2763c5a205a9c53a1c9092f2ee68fad9a1ba3c586320bd94240e54c` | 31393 | PIN-OK |
| `_tools/spr42_r114/s466_check_s465_independent_review_lock_static.py` | `1c53a19eb7af96309aa8762c77e3ecaeedc307c29bb50cbe74ba0a3cf3bfc1df` | 25387 | PIN-OK |
| `_tools/spr42_r114/s466_s465_independent_review_lock_car.py` | `617dd22744f90326b45c0cd3fad2defc5638cf1eceb3e3c3cebbebc5c2d75c2a` | 22085 | PIN-OK |
| `_tools/spr42_r114/s466_approval_20261130.txt` | `f33c3a168a2fcb358e13188ec068fe9baeaea80f2b88a514ccfbfcaa999a14bb` | 1010 | PIN-OK |
| `_tools/spr42_r114/s466_s465_independent_review_lock1.txt` | `0efdd47828fd69551937c86e902daa0880323c0f78be4ea78bf8292ef5152171` | 3443 | PIN-OK |

## s465 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s465_s464_independent_review_lock.md` | `3dd3f676f7daa85ca1b225c2ffe7311aefdebadda94a273b6e1a314aaf1e4979` | 8376 | PIN-OK |
| `_tools/spr42_r114/s465_s464_independent_review_lock_candidate.py` | `c8167c0c77acd37c23321b83e34d98dd8145bc228b2d173fbbb92a2fbb300167` | 30112 | PIN-OK |
| `_tools/spr42_r114/s465_check_s464_independent_review_lock_static.py` | `cc4e11db7ec4ae19e7a48260ed47b21f7fb80f11d143498ad71c749dbd39be31` | 24155 | PIN-OK |
| `_tools/spr42_r114/s465_s464_independent_review_lock_car.py` | `8c96c75b5adeffe7a0e99865790a552c149736d2349f17375e42189420b9a9e0` | 21775 | PIN-OK |
| `_tools/spr42_r114/s465_approval_20261130.txt` | `a6cdeb61dcbe1c4eb56fa47c8638828b0b6b2862ca842a0c5ff8a959ae506ecb` | 997 | PIN-OK |
| `_tools/spr42_r114/s465_s464_independent_review_lock1.txt` | `e88d228d653325c300f3205e9783f25d46bb2c13a336a7ec0a2bf91635cfb9d5` | 3383 | PIN-OK |

## s464 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s464_s463_independent_review_lock.md` | `3d55c41004cf372a3b6c071cd519c31733fb78706e3851920c47ce107f34f740` | 7377 | PIN-OK |
| `_tools/spr42_r114/s464_s463_independent_review_lock_candidate.py` | `bedf5b393ec4d2035aedca9fb1e6452c2e7aa4671f56be21c0301b4ba7509cba` | 28826 | PIN-OK |
| `_tools/spr42_r114/s464_check_s463_independent_review_lock_static.py` | `838e0a46377bf374b840b4333c68a2b00fd05d35618be9d7bff38a5a352c9ca0` | 22848 | PIN-OK |
| `_tools/spr42_r114/s464_s463_independent_review_lock_car.py` | `c9d1932aa9e9c0cf8b8a16cc28723fdcf2705c03bd7e8284358375751191494e` | 21446 | PIN-OK |
| `_tools/spr42_r114/s464_approval_20261130.txt` | `00373dfcc98ccd6c899671411c244b01a7491b28f396384233cfbf01494d54fb` | 985 | PIN-OK |
| `_tools/spr42_r114/s464_s463_independent_review_lock1.txt` | `e952d7d86baa099270cc7351f38625a313c803066fa2c6f4fbb1c33addf514c9` | 3323 | PIN-OK |

## s463 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s463_s462_independent_review_lock.md` | `2d82fd2decd826489207fd4fccc1074e28eb824044d029ef0b7d33fb2cd2872c` | 6381 | PIN-OK |
| `_tools/spr42_r114/s463_s462_independent_review_lock_candidate.py` | `2d72f9202a8b37e451952bc3e4f1de33094c4b106126e6e71a0e00e40787e251` | 27555 | PIN-OK |
| `_tools/spr42_r114/s463_check_s462_independent_review_lock_static.py` | `2d2bf889ea6ac6a87b40d7bbe3efdbe7eeb4697d53604ae83e6e3c5d1d8b31d8` | 21627 | PIN-OK |
| `_tools/spr42_r114/s463_s462_independent_review_lock_car.py` | `9042c033f8d562c1cd328f89d980001c75c2fb6aac0c1861402d88bb1d5c936e` | 21155 | PIN-OK |
| `_tools/spr42_r114/s463_approval_20261130.txt` | `ae7753c9e6af18b917c6f6448c700aab005da3c6657432e73cf1bc64c46b3084` | 977 | PIN-OK |
| `_tools/spr42_r114/s463_s462_independent_review_lock1.txt` | `05c1cfc531afeb03644337783f9843d998581b422e79114af70ae8faac20c2f7` | 3258 | PIN-OK |

## s462 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s462_s461_independent_review_lock.md` | `05ec201df1741879eb8a42fb956004673e3ea11ade621afb86e2fd64702a816b` | 5385 | PIN-OK |
| `_tools/spr42_r114/s462_s461_independent_review_lock_candidate.py` | `0368f087bcfbc7b794f4c3e9180e2e14ff2fb94b5933a9a7fa014e63eee659f5` | 26251 | PIN-OK |
| `_tools/spr42_r114/s462_check_s461_independent_review_lock_static.py` | `2acace7533bd622d6de054ae7fadf83f7dc8ae898a454dd314a0251fe63f4a16` | 20318 | PIN-OK |
| `_tools/spr42_r114/s462_s461_independent_review_lock_car.py` | `f7cb9722cd2b39e4937156edb78a5ee8e3c8be8ac7fd37841b430d002ce39409` | 20878 | PIN-OK |
| `_tools/spr42_r114/s462_approval_20261130.txt` | `53cf8d02ccb8c604c2864918562ec0eff878435444c24dbc6f0cedd18a543539` | 968 | PIN-OK |
| `_tools/spr42_r114/s462_s461_independent_review_lock1.txt` | `c4b06fb100ab31e20713f104baa8188d4c1422157a745efa4cd0ee300cfdd488` | 3214 | PIN-OK |

## s461 六件钉值

| 文件 | SHA-256 | 字节 | 结论 |
|---|---|---|---|
| `production/sprint-42/r114_s461_s460_independent_review_lock.md` | `1f6669d5f19051c9c6d9e002838b53424788502faf030caa5bbc1e302512eaf1` | 4829 | PIN-OK |
| `_tools/spr42_r114/s461_s460_independent_review_lock_candidate.py` | `781db34412ffb07b46039a81db2f9bc81c9a845e6e1e4ce8a5644f88216e624d` | 26380 | PIN-OK |
| `_tools/spr42_r114/s461_check_s460_independent_review_lock_static.py` | `97f7707099cb2d4d3a718629935b2755759f6c3290d9d86bc870e02fe1aef5f4` | 19384 | PIN-OK |
| `_tools/spr42_r114/s461_s460_independent_review_lock_car.py` | `4344afc12763991099c65949123e2736fb1db4575701dfb8e86c7d40dc992ccf` | 20750 | PIN-OK |
| `_tools/spr42_r114/s461_approval_20261130.txt` | `cb04fd747b8abbad6f3e6746981d1d708374b0824b8e4c2361b9595719386229` | 957 | PIN-OK |
| `_tools/spr42_r114/s461_s460_independent_review_lock1.txt` | `b92328267da72369490e42cf8429f10790d39666d9694378ab5dc5eaa7e7ab0e` | 3236 | PIN-OK |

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

## s507 过程披露

- s507 两趟红证真实保留，本件不伪造 red_initial、未删除任何红证；s486 首趟红证继续真实保留。
- s507 红证磁盘实测（2 张，本件渲染时现算）：`s507_s506_independent_review_lock_red1.txt`（6818 字节，CHECK 行 12 条：OK 8／FAILED 4）；`s507_s506_independent_review_lock_red2.txt`（7951 字节，CHECK 行 12 条：OK 11／FAILED 1）；两趟红证均真实保留，未伪造也未删除，绿证按同一排除口径计数亦为 12 条。
- s486 首趟红证真实保留，红因 prior_regression 内存变量名误写，未写报告。
- s486 首趟红证：`_tools/spr42_r114/s486_s485_independent_review_lock_red1.txt`，SHA-256 `489c8445c67c78330c7b911c856c1d590dddfb0e19a9f3d686372495e7b5c676`，2782 bytes。
- 绿证运行目录（照登 s507 绿证 RUN_DIR 行）：`D:/Create/Game/test-1/_tools/spr42_r114/s507_car_runtime_20261130T152945Z_pid24076`。
- s507 backup 目录磁盘实测：3 个：s507_backup_20261130T152300_043790Z、s507_backup_20261130T152551_573144Z、s507_backup_20261130T152948_199938Z（绿趟为最后一个）。
- s507 运行目录磁盘实测：5 个目录共 25 个 stderr 日志，其中 24 个 0 字节（本件渲染时现算），非沿用 s507 报告散文。
- s507 运行目录唯一非 0 stderr 日志单独披露：`_tools/spr42_r114/s507_car_runtime_20261130T152257Z_pid21328/generator_apply.stderr.log`，390 字节，末行 `PermissionError: approval token missing`；该趟为红趟，上一句的 0 字节集合不含该件。
- s507 残留件磁盘实测（本件渲染时现算，非沿用 s507 报告散文）：派生脚本=已删除，s507 锁=已释放，本站以外存活锁=0。
- 绿证磁盘实测：CHECK 行 12/12 全 OK（口径已排除 CHECK rollback），DONE 终态行 命中，s507 self-test、dry-run、apply 全绿由该证书现算。
- W-1 处置（承前）：动态写口自 s507 站起即为进程内 CPython 审计钩子实测，本件沿用同一口径，s506 报告里的模板散文数值不在本件复述。
- 动态写口 window=render（实测，本进程从模块载入到本次渲染完成）：目标=0 其他生产=0 仓内=0 仓外=0 设备名=0 目标父目录mkdir=0 其他生产mkdir=0 字节码=0 子进程=0。
- 动态写口 window=apply_whole（照登 s507 绿证 WRITEPORT-CHILD apply 行，整趟 apply 窗）：target=1 prod_other=0 repo=0 outside=0 device=0 mkdir_target_parent=1 mkdir_prod_other=0 pyc=0 spawn=0。
- 双窗口行名照登 window=apply_whole：父侧七阶段 preflight/selftest/dryrun/apply/regression/static/verify；子侧五阶段 apply、check、dry_run、self_test、static_check（行序即证书 WRITEPORT-* 行序）。
- 两窗不合并：window=render 与 window=apply_whole 各自独立成立，本件不把两窗数值写进同一句；数值断言单点在 candidate 源码，静态 checker 只锚窗口标签。
- 写口覆盖：已听 open/os.mkdir/os.makedirs/os.remove/os.rmdir/os.rename/os.link/os.symlink/os.truncate/os.utime/shutil.move/subprocess.Popen；未触发 os.open（CPython 复用 open 事件、mode 为空、写性只看 flags）与 os.replace（审计为 os.rename）；盲区为 fd 载荷写、ftruncate、裸 syscall、子进程内钩子不可见。
- 写口收敛：本件源码实测第二写口逃生开关声明 0 处（s506 模板曾带 `--out PATH` 任意路径口，s507 站起已删除，本件沿用删除后的收敛），唯一落盘口为 `--apply`；未知参数由 argparse 拒绝且不产生写。
- 写口探针（承前，s507 站产物，本件未重跑探针）：`_tools/spr42_r114/s507_writeport_probe.py` 第 5 轮 17/17 门绿，证据目录 `s507_writeport_probe_runtime_20261130T142642467Z`；只作前置证据，不入本报告结论。
- 父侧实测：安全车自装同一钩子，逐阶段写窗与子进程自报串一并写入证书 WRITEPORT-* 行。
- W-2 处置（承前）：负臂归属见下条，本件另以源码现算闸住失配的臂名册。
- 负臂归属：10 臂名册承接 s456 站，是静态 issue 前缀臂而非本轮注入错；census 判据只查源码是否含 issues.append("<臂>")，即发射语句存在，故本件实测 9/10 臂发射语句在 gate 内（源码实测），本趟未触发；`s456-marker-drift` 是历史臂名，其现形是 regression-marker:<站>，覆盖 REGRESSIONS 5 站。

## 复现顺序

1. 本件自测：钉值 50 组、索引复算、保护面 482 与旧排除面反证 483。
2. 写入 s508 唯一报告（本轮唯一落盘动作）。
3. 真实 s507 checker：内存追加 s508 排除面，磁盘报告已存在，零占位。
4. s508 静态 checker。

## 边界

- 未改 s507 及更早任何报告、证书、工具、矩阵、契约或作者票。
- 未在磁盘修改旧 checker 排除集合；只允许内存包装。
- 未复制、导入、注册、切片或接入 13 件候选；未代作者选择或推断意图。
- 未改 scripts/scene/resources/project.godot/README/冻结表/AGENTS。
- 未运行 Godot、未起链、未联网、未 commit/push、未刷新冻结表。
- 冻结表 MD5：`80cee5cba0f64a3bd92fa687dafef463`。
