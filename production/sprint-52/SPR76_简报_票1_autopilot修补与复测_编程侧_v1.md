# SPR76 简报・票1・autopilot 乙1+乙3 修补与复测两趟・编程侧 v1

- 令面＝`production/sprint-52/SPR75_主理人裁定_死局诊断判收与修法裁向_v1.md`（现读 **5820e5bd**・HEAD **07c9cac** 已推；本轮无另立实施单＝令即裁定件 §裁向＋主窗委派文本）
- 改动面＝**仅 `scripts/player.gd`**：票前 **163a94d5** → 票后 **d77048db**（+76/−1）；`game_main c746105f`／`game_state 43c7b65a`／`hud c6bfc5fb` **在册面逐字未动**
- 射程＝⛔ 改数值/机制・⛔ 动 ogre 正面甲・⛔ 动 project 配置・⛔ 新 env・⛔ 刷冻/commit/push（归主窗）
- ⛔ 本窗自宣通过；判收与甲裁触发权在主窗。

## 1. 一句话结论

**乙1＋乙3 全部被执行到、账面生效（kills 8→10/12・stall 冻结型消失），但两趟仍死第 1 层精英房 ⇒ 按裁定件「复测仍不通层＝回报」，候主窗裁甲。** 死因收敛为几何账：**门开时机×ogre 合围速度×房侧三壁**，傀儡走位修补救不动（§5）。

## 2. 补丁落点（全在 `_autopilot_move` 支路＝⛔ 手打路径零变化・现读 `elif autopilot:` :643 独调）

| 件 | 锚点（票后面号） | 形制 |
|---|---|---|
| 乙1・灵光经济闸 | `_autopilot_move` :2859 内重写段 | `not skill_active() and mana < 2×cost` ⇒ ①场上有 ling→`_nearest_ling()`（:2951・沿用 `_ling_all_count` entities 扫描形制）就近踩（`_nav_steer` 现成防卡）；②无光且 `skill_cd>6` ⇒ away 脱离拉远（切向摆＋**零 rng**）等免费窗；cd≤6 回场照旧绕环 |
| 乙3・多目标加权退向 | 同上 threat 段 | away＝150px 内全体敌人按 (150−d) 加权和（旧法只读 nearest＝r2 撞簇围杀根） |
| 乙3・贴边切突进 | `_ap_edge_dash` :2931 | 场边 60px 内且 ≥2 威胁 且 `_dash_t≤0`（＋现成 `control_locked/relic_suppress_t` 闸）⇒ `_activate_relic("dash_dodge")` 后覆写 `_dash_dir`＝escape 向（消费点 :645 在 autopilot 之后＝同拍生效）；fight/away 两态都挂 |
| 账具 | `_ap_eco_note` :2922・字段 :97-98 | `[SMOKE-AP] eco=/edge_dash` 切换沿才印・⛔ 判据・⛔ 每拍刷屏 |

**等价披露**：dash_dodge 现码本就 ⛔ 所有权闸（`_update_relic_input` 全表循环＝手打开局也能闪），傀儡调用**非特权**；`_activate_relic` 内 `oath_count("dashes")`/反应词缀触发＝玩法侧既有联动照走（只 autopilot 局可见）。

## 3. 复测两趟（同 seed 12345・同 env 白名单 3 枚・新尺件 `leg_t76_real.sh` **d1a974d1**）

| 趟 | 终局 | 死点 | 四门 | 乙组账 |
|---|---|---|---|---|
| **r3**（driver=30443fed・log=fd9d2d86） | `DONE died floor=1 kills=10 t=24.7` | ctx elite **alive=10** pos=(84,421)＝**下左角** | problems=0・三族=0・引擎族红=0・rc=1＝DONE 早停产物（只报） | eco 行 21・**grab=0・away=1**・edge_dash=1 |
| **r4**（driver=36c8249c・log=a0b0856b） | `DONE died floor=1 kills=12 t=25.1` | ctx elite **alive=8** pos=(55,19)＝**上左角** | 同上全零・DONE 恰 1・裸 CAMPAIGN/forced_clear/faceless_parry/gate=0・stall=0 | eco 行 26・**grab=3・away=1**・edge_dash=1 |

- 对照在册：r2＝kills 8/t=20.2；r1＝kills 18 后血量冻结空转（t=110.4）。**本轮两趟零 stall 冻结型**＝乙1 生效面（见底后不再原地空转，改踩光/脱离循环，r4 grab→+8→fight→打干→grab 循环实走）。
- 最远层＝1・**两趟皆不通层**・零作弊硬门全中・E1 指纹行缺失＝与 r2 在册同形（探针腿不在场）・G9 退出账 0 枚只报。
- grab 与 r3=0 不矛盾＝账面事项：`_enter_room` :4948 过门 `queue_free` 全体临时实体（含 ling）⇒ 前房光不跨房；(0,2) 头几分钟杀得晚＝场上没光可吃，away 等窗是正解分支。

## 4. 死因几何账（r4 log 逐字上盘・给甲裁定位）

- **门开早于清场**：`[SMOKE] t=15.3 room_cleared doors open`＝**杀 4/12** 时门已开（首拍 0.4s＋1.04s/枚铺怪 vs 杀速）⇒ 后续 8 枚＋ogre×2 与玩家在**同房共存 ≥10s**，围杀网持续加密。
- **追击收网快于腿**：ogre 实速 `26×(1+floor×0.4)=36.4`＋`slug.gd:1049` 追击窗 ×1.45＝**52.8 > 玩家 42**；r4 实测 t=17.0 玩家在 (264,270)→t=19.2 被压回 (106,144)（ogre 同窗 −25px）。
- **双 ogre 不收缩**：t=19.2 两 ogre 相距 56.4、17.2（sep 36 未合拢）＝两钳钳口；**三面有壁**（top :76・left :77×2・下壁 y≥424 段）⇒ 钳形推入角后 away 加权和退向贴壁清零、edge_dash 单次 6s CD 救不出 10 只网。
- 两趟死点 (84,421)/(55,19) **皆左上/下左角**＝同型死法；多目标加权只延缓、不解除「收网＞腿速」的量级差（与 SPR75 §3 强度账「差一整层」同源）。

## 5. 请主窗（按裁定件程序）

1. **复测仍不通层 ⇒ 回报成立，候裁甲**（预列组合照旧：`zhushan.ling_cost 2→1`＋f1 elite 预算系数 1.6→1.0 或封顶 8 枚；⛔ ogre 正面甲＝本窗照旧未动）；§4 几何账可作甲值标定参考（若甲后仍角杀，候选面在怪铺节奏/房壁，不属本轮射程）。
2. 判收面：本票改动＝player.gd 一枚（测具侧）；`git status --porcelain` 全程只 ` M scripts/player.gd`＋本简报（未跟踪）。判收后刷冻/commit/push 归主窗——**player.gd 新面 d77048db 须入三十八取**。
3. 乙2（绕侧背）／乙4（缺蓝投雷）／乙5（精英房可绕）暂缓账照裁定件留置；jitter/delta 量具 ⛔ 未另立票（本窗零越权）。

## 6. 红账（append-only・留盘不回改）

| 趟 | 现象 | 处置 |
|---|---|---|
| r3 首发 | 实例闸 rc=4＝tasklist 快照瞬时回空（总行=0 自证失明・盘上实有 4 枚 godot＝他窗在跑） | 14s 后现读=12 行闸绿再发＝**闸自失明面披露**（非本窗叠跑）；建议后续在闸件立「总行过少＝失明」硬口径（⛔ 本窗擅改在册件） |
| 编译探针 | `--check-only` 单脚本解不了 autoload（`Assets` :271・h1 同族在册坑） | 改走 boot 探针 `--validate` 趟（log=7084e4c5・problems=0・三族 0・新分支实走 39 行 eco＝编译＋运行双证） |

## 7. 尺件与面号（与发送同一次 md5sum 现读＝新例㉒）

- 改动面：`scripts/player.gd`=**d77048db**（起收双读等＝跑中零并发）；⛔ 他件零动（GM/GS/hud 在册面收口复现读逐字等）。
- 尺件：`_tools/spr76/leg_t76_real.sh`=**d1a974d1**（承 T74R b0bafd22・差＝FZ 三十七取钉 **b2605203**＋DONE 早停形制＋[SMOKE-AP] 只报账＋收口双读；早停＝controller 终局不 quit 的 r1 在册教训・名杀安全＝跑前闸证零实例）。
- 证据：r3 driver=**30443fed**/log=**fd9d2d86**/guard=8f43b7a4・r4 driver=**36c8249c**/log=**a0b0856b**/guard=5439115e・探针 log=**7084e4c5**。
- 令面：裁定件=**5820e5bd**・HEAD=**07c9cac**・FZ=**b2605203**（39/39）。
- 限制：同 seed 战斗流不复现（jitter/delta 面在册）＝两趟为独立样本・非对照重复；[SMOKE-AP] 族同样出现在 plain SMOKE/菜单演示（凡 autopilot 即走）＝新族账面登记，门控腿复跑时「新族零污染」口径须把它列白或另钉（归主窗刷票）。
