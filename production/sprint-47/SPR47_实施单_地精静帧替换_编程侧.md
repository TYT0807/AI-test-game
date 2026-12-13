# SPR47・实施单・地精静帧替换（G-2 采案）・编程侧

> 票源＝主理人 §H200 裁定（美术窗 goblin 定案交件・判收 PASS：候选 `_tools/spr47_art/s47_c1b/goblin.png` 7416c4aa／541 B・册外 0 色・与 walk c0 逐像素同源；旧件 `resources/texture/monsters/goblin.png` 2d203821／402 B・册外 9/9・Jaccard 0.000＝REJECTED）。
> 本票＝**动盘件**・照十七件票范式执行；落地回指票面号（§H192 新约定）。

## 一・动作（唯一一件）
用 **python 二进制复制**（⛔ Godot 编辑器拖放・⛔ 手敲字节）把
`_tools/spr47_art/s47_c1b/goblin.png`（7416c4aa／541）拷为
`resources/texture/monsters/goblin.png`（前态 2d203821／402）。
- 拷前断言源 md5==7416c4aa・的 md5==2d203821，任一不合即停票上报；
- 拷后同趟现读的 md5==7416c4aa・字节==541 双对脸；
- `.png.import` sidecar **⛔ 动**（路径绑定不变即无需改）・前后 md5 同趟上报（预期不变，变了如实报）；
- 前态件先落 `production/sprint-47/_sections/pre_snapshot/goblin.2d203821.png`（47 号规・判收级正档同趟备份）。

## 二・门控（全绿才算落地）
env：`SMOKE=1 SMOKE_SEED=12345 SMOKE_META_FINGERPRINT=1`；`--quit-after 3200` 腿照挂。
1. validate `problems=0`・各探针 `done checked=N declared=N`・`[ERR]`=0・`ok=false`=0；
2. **E1 指纹三档不漂移**（goblin 不在 39 枚冻结 .gd 内・但 E1 若含怪物贴图聚合项须逐字对旧值——漂移即停票上报，⛔ 自刷指纹）；
3. 跑一趟带 `SMOKE=1` 的完整冒烟・log 存 `_tools/s47_goblin_swap/logs/`；
4. 交件＝RUNLOG 六字段指纹逐件（构建／门 log／sidecar 前后）＋回指「§H200／本票 §一」。

## 三・禁止
⛔ 顺手动其它 monsters png／⛔ 动 scripts／⛔ 碰 git（提交范围归收官票）／⛔ 为「模式统一」把 PNG 转 Indexed（主理人已裁⛔ 强行统模）。
