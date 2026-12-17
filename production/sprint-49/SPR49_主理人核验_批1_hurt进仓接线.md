# SPR49・主理人核验・批1 hurt 段进仓＋接线（含 §H431 补丁 P1/P2/P3＋P2′）（§H440）

- 令源＝§H427 实施票（d2808e16）＋§H431 补丁裁定。执行窗 session 全串＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`。
- **判＝PASS（批1 收口・含返工 2/2）**。面链＝slug `2cc73c10→ee545bb7→8f858f4e→0957977b`／validate `2df451fe→cf25317e`／assets `d3f19a42`／game_main `2de5c8fe`／data `ac37e52d` 未动。

## 一・我刀独立验证（读盘，非转述）

| 面 | 实测 | 判 |
|---|---|---|
| 收工面 | slug `0957977b`/52,688B/LF1285・validate `cf25317e`/181,640B/LF3285 | ✅ 与交件同 |
| 两腿 `^[ERR]`／`problems` | 0／0 两腿 | ✅ |
| 段枚 ctrl／probe | 9／11・checked==declared 无违 | ✅ |
| SMOKE-HURT（probe） | `done checked=41 declared=41 failed=0`・分母=5・无件家=16・在册=21 | ✅（36＋5 新臂） |
| R2／DIE／GSHADOW／GREY2／ATTACH | 18/18・19/19・19/19・9/9・png=83 failed=0 | ✅ 与批1 逐字同 |
| E1 指纹 | 两侧 `f8f948ff` 恒等（我刀） | ✅ |
| SCRIPT/Parse/ok=false | 0 | ✅ |
| churn 断言面（对批1） | 只 2 行差异＝RESIDUE state 哈希（在册只报）＋AUDIO tick（在册抖动） | ✅ |
| 代码面亲读 | `_on_hurt_finished()` **0 参**（:182）＋`is_connected` 现读防重接（:168-169）＋`_hurt_on=false` ×4（:203/:222/:263/:286）＋FAM/DUP band 含 `"hurt"`（:2128/:2223）＋四条件触发（:1158 区）＋`⛔ 计时器` 注释 | ✅ 与 §H431 终裁一致 |
| 素材 | 5 枚 hurt png + 5 边车（png 83/边车 83/remains 3）（前轮核过 md5 表） | ✅ |

## 二・我账（⑳）

- **§H431 P2 原裁「回调 `anim_name == \"hurt\"`」签名错**：本引擎 `AnimatedSprite2D.animation_finished` 是 **0 参信号**——我照常识写成带参签名，编程侧交件实测抓出（带参 ⇒ 回调不执行 ⇒ 闩永不复位）。它按「返工 2/2」补 P2′（0 参回调＋现读 `sprite.animation`）＋加了全书信号 arity 静态机检。**我裁之误入我账**；终裁机制的实质（animation_finished 作复位源）仍成立。
- latch 旁证探针（v1–v5）因 `-s` SceneTree 不注册 autoload（裸 `Assets` 不编译）未能跑通——该项记「覆盖缺口」，不当作失败（已在册硬事实）。

## 三・收口

- 判收 PASS ⇒ 冻结表三取 **`4a9fab01→aa7ff154`**（39/39 复验）＋ commit＋push（`-c http.version=HTTP/1.1`＋`--force-with-lease`）。返工额度：批1 合计返工 2/2 已尽。
- 在途：美术窗四族 relift＋TRIAL44 风格锁版；帧表窗扩容方案（首件 ogre idle+run 已委美术窗）＋蒸馏窗质量对照审已收。
