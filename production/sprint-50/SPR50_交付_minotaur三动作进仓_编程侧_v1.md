# SPR50・作者直轮令・minotaur 三动作进仓（combo／attack／skill）・编程侧交付 v1

窗（全串）＝`d132347b-8276-5eb9-a379-7e9edf5ddb80`（编程侧）・主窗＝`b3c66b12-5d11-5b60-ad3e-12e36661b632`（authorityEndpointId `89e11bdc-b4f8-4a54-b1a5-95e38f9dd054`）・日期＝12-18・腿时刻＝22:44:10→22:49:30
依据＝实施单 `production/sprint-50/SPR50_实施单_minotaur三动作进仓_编程侧_v1.md`（现读面 **`0cedefed`**／2,439 B）・先例＝ogre 三动作首件 `_tools/spr50_first3/`（§H507）
额度⑲＝起窗 1 趟／返工 2・实花＝起窗 **1** 趟・返工 0・⛔ 另计额度冒
禁项遵守＝⛔ 动其它家任何件・⛔ 重编码／改像素（逐字节取 cells）・⛔ 动 `scripts/`（接线已通用＝§〇）・⛔ 刷冻结表・⛔ commit・⛔ push・⛔ 动 index・⛔ 裸跑（两腿先 `guard_instance.sh` rc=0）・⛔ 覆写旧 log・⛔ 自改断言・⛔ 活窗

## 〇・接线现读（实施单 §一 那句「若并非通用 ⇒ 停报我」的核）

- `scripts/assets.gd:107` `MONSTER_NAMES` 含 **`minotaur`**・`:187`–`:191` `_monster_attach(name, suffix)`＝`MONSTER_TEX_DIR + name + "_" + suffix + ".png"`（`ResourceLoader.exists` 即取）・`:283`–`:290` `for act in ["attack","combo","skill"]` **通用槽**（无件＝不注册・形制不合＝`push_warning` 不注册）・`:122` `MONSTER_ACTION_FPS := {"attack":12.0,"combo":16.0,"skill":16.0}` 单一出处・`loop=false`。
- ⇒ **素材面即生效面・零代码改动**（本窗 `scripts/` porcelain=0・`validate.gd` 仍 `dc8c33a3`・`assets.gd` 仍 `ccd34a3a`）・播放入口（slug.gd 触发面）＝另票（在册注 §H510 已钉），故运行期行为不变＝回归面只有计数位移。

## 一・逐格对表（24/24・⛔ 集合命中充数）

件＝`_tools/s50_min/SPR50M__build.py`（面 `0e00e027`／6,831 B）・逐格 md5 表**从实施单 §一 现读解析**（位置键 `cell_q1..q8`・⛔ 抄进代码写死）・源＝`_tools/spr42_gemini_inbox/ailine/s50_minotaur_<case>/cells/minotaur_<act>_q<N>_64.png`：

- 对表＝**24 格＝24/24 符・不合=0**（三项全核＝md5-8 ＋ 64×64 ＋ RGBA）・`M5|ALLDONE`
- 逐格 sha256-8／字节全列在 stdout（`M5|对|…`）・举两例实测：`combo q1・2400d35a・4,404B・sha256-8=f07b2367・64x64・RGBA ✓`・`attack q8・e95fc7ff・4,939B・sha256-8=40b03961 ✓`。
- 🔴 **import 后只读复验**（⛔ 写盘）＝`_tools/s50_min/SPR50M__verify.py`（面 `f2853814`）・raw `SPR50M__verify.txt`（`6b668980`）・`M5V|SUM|🔴枚=0（须0）`・三枚条带面号与 build 报数逐字同・`格对表＋回切全核＝8/8 ×3`＝**导入流程未改像素**・计数面 90/90/3/192 全合。

## 二・拼件与回切（512×64 RGBA・像素级自证）

| 目标 | md5-8 | 字节 | 形制 | 边车 md5-8 |
|---|---|---|---|---|
| `resources/texture/monsters/minotaur_combo.png` | **`f269e06f`** | 35,098 | 512×64 RGBA | `9861ea7c` |
| `resources/texture/monsters/minotaur_attack.png` | **`1a0f5066`** | 34,287 | 512×64 RGBA | `bc47ad5c` |
| `resources/texture/monsters/minotaur_skill.png` | **`09822a51`** | 28,581 | 512×64 RGBA | `4e5ac2df` |

- 拼法＝q1→q8 行主序 hstack（照 ogre 先例）・⛔ 覆写（起腿前三枚目标与其边车**皆不在盘**＝`M5I|BAND|…边车不在盘`）。
- 🔴 回切自证＝拼件逐格裁回（`crop(k*64..)`）与源格 `convert('RGBA').tobytes()` **raw 字节全等＝24/24・不合=0**（⛔ 拿重编码 md5 当判据＝PNG chunk 差异会假红）。
- `--import` rc=0・3 枚边车在盘・`source_file="res://resources/texture/monsters/minotaur_<act>.png"`・`path="res://.godot/imported/…ctex"`・`process/size_limit=0`・`detect_3d/compress_to=1`（照在册导入参）。

## 三・盘上位移（三口独立尺坐实 ⛔ 未动既有件）

| 尺 | 前 | 后 | 判 |
|---|---|---|---|
| `resources/texture/monsters/` png | 87 | **90**（+3） | ✓ 实施单期望 |
| 同目录 `.png.import` 边车 | 87 | **90**（+3） | ✓ |
| `resources/` 整面 png | 189 | **192**（+3） | ✓ |
| `*_remains.png` | 3 | **3** | ✓ 不动 |
| `git status --porcelain resources/` | 0 | **恰 6 枚 `??`**（三 png＋三边车）・`M`=0 | ✓ |
| mtime ≥ 起腿前快照 | — | resources 树内 **6 枚**＝正是三动作六件・非本票件 **0** | ✓ 第二把尺 |
| 名册差（pre 174 → post 180） | — | 新增 6・**消失 0** | ✓ |

腿件＝`_tools/s50_min/SPR50M__imp_leg.sh`（面 `a4c45de8`）・import raw log `SPR50M__import.log`＝**`af4fe703`／43,024 B／LF569**・driver `SPR50M__imp.driver.txt`（`bfe4d846`）・快照 `SPR50M__pre.txt`／`SPR50M__imp_post.txt`。

## 四・回归实测（三腿）

1. **标准 ENVBASE 回归（开关关）**＝`_tools/s50_min/SPR50M__reg_leg.sh`（面 `6166d9a0`・fork 自 T004 已判件的 `SPR50T__reg_off.sh`・唯一改点＝`resources` 闸由「==0」改「**恰 6 枚逐名白名单**」＝只加名不减判据）・raw `SPR50M__regpost.log`＝**`db2e536f`／109,085 B／LF942**・`RG|VERDICT|PASS`：

| 口 | 实测 |
|---|---|
| E1 指纹 | `a67ff557`・漂=**0** |
| validate | `[SMOKE] validate problems=0`（枚=1） |
| 错误面 | `^[ERR]`=0・含 `[ERR]`=0・`SCRIPT ERROR`=0・`Parse Error`=0・`UNEXECUTED`=0・`ok=false`=0・`红=非零枚`=0・`seed钉住`=2 |
| 九段 | 段枚=9・不符枚=**0**（CELL 8／ATTACH 11／S43-BELL 7／HERO-ATLAS 5／START-BUFFER 15／DIE 19／GSHADOW 19／S43-AUDIO 9／RESIDUE 18） |
| 白名单位移 | `[SMOKE-ATTACH] done checked=11 declared=11 failed=0 png=90 ids=37`・P4：`png 87→90`・`attack 1→2`・`combo 1→2`・`skill 1→2`・**`walk/idle/die/hurt/remains/base/orphans 逐字不动**（`orphans=0`＝新件被名册认得） |
| 其它探针 | `[SMOKE-CELL] 家=minotaur` 族行全绿・`[SMOKE-DIE] 19/19`・`[SMOKE-GSHADOW] 19/19`・`[SMOKE-RESIDUE] done 18/18 failed=0 灰版枚数=18 家数=18` ⇒ **无探针因新 3 png 变红**（实施单 §二 停报条款未触发） |
| 卫生 | 真档内新于起程文件枚=0・沙箱 `appdata_imp`／`appdata_reg`・`[SMOKE-BREAK]`=0・`拍=落空`=0 |

2. **T004 留痕层臂在新素材面复验**＝`_tools/s50_min/SPR50M__tier_leg.sh`（面 `74a8d10e`・同一改点）・raw `SPR50MT__tierpost.log`＝**`6f9a31d4`／115,767 B／LF880**・`SP50T|VERDICT|PASS`・`[SMOKE-RESIDUE-TIER] done checked=72 declared=72 failed=0・家集=18・档R=3・档B=15・不入痕=11・双档数=0`・`GATE|T7 png总增量==0=true|本趟增量=0（基准 **192**・现读 192）`・`GATE|T7 灰版命名件==0=true`・`GATE|T1 档R==盘上 _remains.png 枚=true|R=3 盘上=3` ⇒ 三动作件不污染档位定义面。

3. **冻结表现读（只读）**＝`md5sum -c production/sprint-21/SPR21-FROZEN.md5`＝**rc=0・39/39 OK・FAILED=0**（表内 png 条目=0 ⇒ 素材面号不在本表）・`_tools/s50_min/logs/SPR50M__md5check.txt`。

## 五・噪声逐条归因（⛔ 未解释项）

- `--import` 日志内 `ERROR/FAILED`=**18 枚**＝`6× "Format not supported for WAVE file (not PCM)"` ＋ `6× 'Condition "f.is_null()" is true. Continuing.'` ＋ `6× "Can't save empty resource to path 'res://.godot/imported/bgm_{overworld,outlaw,finale}.wav-….sample'"`＝**全 BGM 导入族**・涉 `minotaur` 枚=**0**・涉 png 枚=0。🔴 对上了 ogre 先例同一把尺：`_tools/spr50_first3/logs/SPR50F3__import.log`（`45,709 B`）＝同 **18 枚・6/6/6**・minotaur 0 枚 ⇒ 本腿零新增族。
- `^ERROR` 枚＝regpost 腿 0・tierpost 腿 1（`resources still in use at exit`）＝引擎退出期计数族（reg4 2／offreg5 1／本处 0–1），与素材无关。
- `WARNING` 12 枚（regpost）＝`[S4?-XICON-FALLBACK]` 回落栈族＋`ObjectDB instances leaked`，随自动驾驶走到哪一屏抖＝§H516 已归因族。
- 行数 942（reg4 941／offreg5 888）＝差在死亡枚数与回落栈行数；E1 三行逐字合（漂=0）＝尺本身未动。

## 六・自曝（本窗自己的工序瑕疵）

1. 🔴 **`--import` 的射程副作用（候您处置・⛔ 我自删）**：全项目 `--import` 除三枚边车外，还在 **`production/sprint-50/boss_ref/` 新建 3 枚 untracked 边车**（`RAW_gen_TRIAL84/87/89.png.import`・mtime 22:45）・原因＝§H507 那三枚参考 png 是**在 ogre 腿 import 之后**才落进 `production/` 的，其边车从未生成，本腿整仓 import 顺手补上。影响＝零内容改动（png 本体未动）・`git status --porcelain resources/` 不受影响・但 `git status --porcelain` 多出 3 枚 untracked。清理一行＝`rm production/sprint-50/boss_ref/RAW_gen_TRIAL8{4,7,9}.png.import`・**候您点单再删**（`production/` 非本窗落点）。
2. 快照件 `SPR50M__pre.txt` 首轮**只剩名册**（照抄 ogre 先例那行 `md5sum … | sed 's@.*/@@'` 把 hash 一并切掉＝面漂检测空转）・已修为 `snap_md5`（hash＋basename）、并补三口独立尺（§三）。⛔ 用坏快照冒充证据＝改以 mtime／git／名册三尺互证。
3. 起 import 腿后我误用 `source /dev/stdin` 抽测 helper，令 fork 的部分 echo 段重跑（纯只读・无写盘）；坐实＝`SPR50M__import.log` 面仍 `af4fe703`／mtime 22:45:40 未被覆写、期间无第二台 godot 实例（guard 事前 rc=0・事后 `真档新于起程=0`）。

## 七・卫生与候裁

- 交件面＝素材 6 枚（3 png＋3 边车）・腿件 4 枚全在 `_tools/s50_min/`（gitignore 内）・raw log 3 份＋快照 3 份・⛔ 覆写旧件（`pre`／`imp_post`／`import`／`regpost`／`tierpost` 并存）。
- 🔴 **候您 add**＝6 枚 untracked 资源件（⛔ 本窗动 git）・⛔ 刷冻结表（表内无 png 条目，若要刷素材面号请点单）・⛔ commit／push。
- ⛔ 本窗自宣通过・判收权在主理人（新规②）。
- 下一件＝**T015 slime 三动作进仓**（实施单 `b98e4934`）・已接令、本窗即起（png 90→93）。

## 八・复现

```bash
cd /d/Create/Game/test-1
python _tools/s50_min/SPR50M__build.py                          # 对表 24/24・拼 3 枚・回切 24/24
bash _tools/s50_min/SPR50M__imp_leg.sh                          # guard＋--import＋三口尺
TAG=post bash _tools/s50_min/SPR50M__reg_leg.sh                 # 标准 ENVBASE 回归（png=90）
TAG=post RULER=3200 VFACE=dc8c33a3 bash _tools/s50_min/SPR50M__tier_leg.sh   # T004 臂复验
md5sum -c production/sprint-21/SPR21-FROZEN.md5 | tail -3       # 39/39 OK
```
