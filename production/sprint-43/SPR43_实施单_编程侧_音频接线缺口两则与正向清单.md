# SPR43 · 实施单 · 编程侧 · 音频接线缺口两则与正向清单

> 读者是队友 agent（编程侧）。设计⛔ 你改、断言⛔ 你改、门控⛔ 你判绿；量到与本文不符就报我。
> 本单**只动音频注册与接线**，⛔ 动数值、⛔ 动 rng、⛔ 生图、⛔ 碰 `D:\大纲`。
> 依据：作者令「音频那条线现在到哪一步了，⛔ 又只挂在帧表工坊上」＋ `SPR43_主理人裁定_音频线五条_双尺制与短件口径.md` 六条。

---

## 〇、我为什么现在写这份（一句话）

**门是绿的，但游戏里有两只声音是哑的。** 音频闸这几轮量的是**素材本身**（响度、真峰、频带、可关性），**没有一条量"这个声音接上了没有"**——所以 C1—C8 全绿与"玩家听不到"这两件事**同时成立**。这是我这套闸的一个**覆盖面洞**，不是谁报假。

我 21:3x 自己盘的（命令与结果全在下面，⛔ 抄我的数，可复跑）：

```
python: 从 assets.gd 的 const SFX 块取注册键 ＝ 17 键
        从 scripts/*.gd 里所有 sfx("…") 字面量取调用键 ＝ 18 键
        集合差 = 1 个 → ['suffix']
        盘上 wav 未被 SFX 块 preload 的 = 1 支 → ['sfx_footstep.wav']
```

---

## 一、缺口 ①：`suffix` 被调用，但从未注册 ⇒ **每次词缀触发都是静音**

**证据（现场 `grep -n` 坐实，本枚取的行号）**：

| 位置 | 原文 |
|---|---|
| `scripts/player.gd:1528` | `	Game.sfx("suffix", 0.9, -6.0)` |
| `scripts/game_state.gd:868` | `func sfx(name: String, pitch := 1.0, volume_db := 0.0) -> void:` |
| `scripts/game_state.gd:869` | `	if not Assets.SFX.has(name):` |
| `scripts/game_state.gd:870` | `		return` |
| `scripts/assets.gd:18` | `const SFX := {`（块内 17 键：`shoot reload boom hit die player_die pickup powerup secret boss_intro boss_phase boss_skill shrine calamity melee_sw melee_hit melee_heavy`——**无 `suffix`**） |

⇒ 播放函数在 `:869` 处 **静默 return**：⛔ 日志、⛔ 探针、⛔ 报错。这一句在**词缀效果结算末尾**（`player.gd` 里紧接 `apply_slow`／`brief_shield` 分支之后），也就是说——**本作核心机制"词缀触发"的那一下反馈，玩家从来没有声音**。

🔴 **它为什么躲过了所有既有闸**：`assets.gd:35` 那条注释写着「引用先于注册＝静默失败隐患族，**V-C3 闸＝三键在 `Assets.SFX.keys()` 现读集合内**」——可 **V-C3 在册的实际内容根本不是这件事**（现读 `SPR43_验证口径.md` C3 ＝「门限法写明：相对门 −10 LU ＋ 绝对门 −70 LUFS」）。**注释里的"V-C3"和口径里的 C3 是两回事**，这条隐患从登记那天起就没人守。
⚠ 同一条注释还把 `melee_heavy` 说成"别名复用"（`assets.gd:38`），我核过它是**真在用的**：`player.gd:888` `Game.sfx("melee_sw" if not heavy else "melee_heavy", pitch, -8.0 if not heavy else 0.0)`（三元式，**纯字面量正则抓不到它**——我第一遍就漏了，差点记它一条"死键"，见 §五）。

### 落法（二选一，我裁：**取甲**）

- **甲｜注册别名**（本批做，5 分钟）：`assets.gd` 的 `const SFX` 追加一行 `"suffix": preload("res://resources/audio/sfx_powerup.wav"),`
  ⚠ 我指定复用 `sfx_powerup.wav` 而⛔ `sfx_secret.wav`：词缀触发在玩家认知里属"**获得了什么**"一族（与 `powerup`／`pickup` 同族），而 `secret` 是**空间发现**族（房间开门），串族会让玩家去找不存在的密道。**⛔ 自换成别的 wav**，要换报我。
  🔴 硬前置：`pitch 0.9 / volume −6.0 dB` 是调用方已有的参数，⛔ 顺手调（牵 C2 对齐口径与新断言基准）。
- 乙｜补一条真·词缀专用音：走 §三正向清单排期，⛔ 本批插队（本批音频新件为零是**在册状态**，别为了填洞破口径）。

## 二、缺口 ②：`sfx_footstep.wav` 是**孤儿资产**——入库、被量、无人放

- `resources/audio/sfx_footstep.wav` **在盘上、有 `.import`、被我的音频闸量过**（它正是 13 件里**真峰最高**那支 **−2.03 dBTP**——我上一枚抓编程侧报 `−2.92` 时顺手量到的）；
- 但 `grep -rn "footstep" scripts/` = **0 命中**，且它**不在 `const SFX` 块内**；
⇒ **它既没接线、也没注册，只躺在仓库里当"交付件"被验收**。这是**交付口径**在替一只哑巴资产签绿字。

**落法（我裁：取甲，先接线再说音质）**
- **甲**：注册 `"footstep"` ＋ 在**行走状态**里低频触发（⛔ 每帧播）：候选挂点由你定，但必须满足——只在 `is_moving` 且步频门到点时播、**同一帧多只脚不叠声**、⛔ 影响 rng／物理（`player.gd:111 _heavy_hold_t` 那族累计计时是现成范式）。
  ⚠ 量级先说：步频若做成 4 Hz 以上，玩家会听成机关枪；**我的判据是"数得清、但不抢战斗音"**——具体阈值你实测后报我，我把它钉进口径。
- 乙｜作废这支 wav 并从交付清单划掉。**⛔ 我不取**：`AGENTS.md`／G-A7 的 provenance 台账刚立，删一件已入库件要写作废声明，成本比接线高，而且脚步声对**roguelike 走位手感**是真收益。

## 三、正向清单（按"玩家每局听到次数"排，⛔ 按好做排）

现读调用次数（我数的**字面量** `sfx()` 调用点数，非运行时次数）：`secret` 21／`powerup` 19／`shoot` 6／`reload` 6／`pickup` 4／`melee_sw` 4／`hit` 4／`boss_phase` 4／`melee_hit` 3／`die` 3／`player_die` 2／`boss_skill` 2／`boom` 2／`shrine` 1／`calamity` 1／`boss_intro` 1／`suffix` 1。

| 档 | 要做的事 | 判据（怎么算做了） |
|---|---|---|
| **P0 接线**（本批） | §一 `suffix` ＋ §二 `footstep` | 新探针 `checked==declared` 且 §四那三条全绿 |
| **P1 拆族**（下批，⛔ 插 P0） | 别名复用**不是缺陷**（音频导演先例在册），但 `secret`（21 处）与 `powerup`（19 处）**共用一支 `sfx_secret`／`sfx_powerup` 且又被 `boss_intro`／`shrine`／`calamity` 借用** ⇒ 玩家分不清"密道／圣所／首领登场／灾祸"是**同一声**。要拆的是**这四处**，⛔ 一次拆七个 | 每处一条"该事件独有 wav"断言；拆几个我按局测反馈拍，⛔ 你自己加 |
| **P2 缺件**（排期） | 按设定族补：**悬铃**（炮台开火／调音，现复用 `shoot`／`hit`）、**手记**（拾取 FLAVOR 条，现无独立声）、**净化／代价结算**（本作母题"皆代价"的听觉锚，现无独立声） | 每件走 G-A1…A9 ＋ C 系列全闸，⛔ 半件入库 |
| **⛔ 不做** | 环境音床、音乐动态分层、8-bit chiptune 化 | 这些是**范围扩张**，作者未拍；有人提议就上"待裁" |

## 四、配套口径（我来落字，你按此跑）

🔴 **新增 V-C9｜注册↔调用集差必须为空**（正本落 `SPR43_验证口径.md`，我随本单一起写）：

```
仓根跑：
python - <<'EOF'
import re,glob,os
a=open('scripts/assets.gd',encoding='utf-8').read()
i=a.find('const SFX :=');j=a.find('\n}',i)
reg=set(re.findall(r'^\t"([a-z0-9_]+)":',a[i:j],re.M))
lit=set()
for g in glob.glob('scripts/*.gd'):
    for line in open(g,encoding='utf-8',errors='ignore'):
        s=line.strip()
        if s.startswith('#'): continue
        for m in re.finditer(r'\bsfx\(([^)]*)\)',line):
            lit.update(re.findall(r'"([a-z0-9_]+)"',m.group(1).split(',')[0]))
lit.discard('name')                       # func sfx(name: String…) 是定义不是调用
print("LITERAL-NOT-REGISTERED:",sorted(lit-reg))
disk=set(f[:-4] for f in os.listdir('resources/audio') if f.endswith('.wav'))
print("DISK-UNREGISTERED:",sorted(disk-{re.sub(r'^sfx_','',x) for x in reg}))
EOF
```
**基准值：两行都是 `[]`。任一非空＝红。** 边界态：⛔ 用"我知道它在别处播"过关；⛔ 把 `sfx_footstep.wav` 留在盘上不注册也不删（**孤儿资产算红**）。

🔴 **V-C10｜静默 return 必须可见**：`game_state.gd:869` 那条 `return` 前加一条 `Dev.check(false, "sfx_missing_key", …)` 形态的**探针计数**（或 `push_warning` ＋ smoke 里计数打印），**⛔ 让"没接上的声音"继续以零成本通过全部门**。
⚠ 代价先说清：这条**会立刻红**（`suffix` 就是它的第一条证据）——那正是目的。**⛔ 为了让它绿而把 `has()` 判断删掉**（那是把尺子砸了）。

⚠ **静态集差只覆盖字面量键**。凡走变量／三元式／拼接的调用，静态判不了（本枚实测：`player.gd:888` 的三元式让纯字面量正则**漏掉 `melee_heavy`**）。⇒ V-C9 旁边必须写一句：「**⛔ 拿静态零命中证明某键没被用**」；要证"没在用"，看 V-C10 的运行时计数。

## 五、我这一枚自己差点犯的错（就地记，⛔ 藏）

我第一遍脚本按 `sfx\(\s*"` 抓，**只匹字面量开头的调用**，于是得出三个"发现"：
- `suffix` 未注册 ✅（复跑用宽式正则仍成立，坐实）
- `sfx_footstep.wav` 孤儿 ✅（同上）
- **`melee_heavy` 是死键 ❌ ——假的**。真调用在 `player.gd:888`，写成 `"melee_sw" if not heavy else "melee_heavy"`，我的正则吃不到三元式的第二段。
⇒ 升成口径：**集合差型判据必须写清"抽取式"并附一条反例自测**（本枚起我的脚本已改成"取整段第一参数再抽全部字符串字面量"，并额外印 `DYNAMIC call sites` 一栏把抓不到的形态**显式列出来**，⛔ 沉默漏掉）。这条同时补进 V-F：**⛔ 拿"我的正则没命中"当"盘上没有"**。

## 六、必须跑的门控

1. §四 那段脚本（新 V-C9）**跑给我看原样输出**；
2. `SMOKE=1` 主车：validate `problems=0`／每探针 `done checked=N declared=N failed=0`／`[ERR]`=0／`ok=false`=0；
3. **E1 三指纹逐字不漂移**（seed 12345／777／42）——基线我 21:2x 已复现并钉在 `SPR43_主理人核验_悬铃正名我自跑与三指纹.md` §二；本单**名义上只动注册表与新增播点**，指纹若漂＝你把音频接到了会影响状态的地方，**停下报我**；
4. 音频新断言⛔ 动 rng、⛔ 改 `pitch`／`volume_db` 既有值；
5. 冻表⛔ 你刷（⚠ 本单若动 `assets.gd`／`game_state.gd`／`player.gd`，它们**现属 FAILED 槽**，⛔ 拿基线位移当新事故，⛔ 报"我没动"）。

## 七、报告格式

```
A. 两键落地   before/after 逐字原文 ＋ 落地后 md5
B. V-C9 输出  两行原样（应为 []／[]）
C. 步频实测   你选的挂点、触发频率 Hz、同一帧叠声保护怎么写、我给的"数得清不抢战斗音"怎么满足
D. V-C10      新增可见性的形态（探针名／计数行原文）
E. 门控       validate／探针／[ERR]／ok=false／三指纹
F. 与本单不符  有就写，⛔ 自行裁
```
