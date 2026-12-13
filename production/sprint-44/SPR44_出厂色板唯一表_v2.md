# SPR44・出厂色板唯一表 v2（主体＝归族清单・另起新件・v1 一字节未动）

取数时刻＝2026-12-07 18:28:21（本地）／2026-12-07T102821Z（UTC）・参评域＝`resources/**/*.png` 共 112 张・全文件同刻现读
v1 对照＝`production/sprint-44/SPR44_出厂色板唯一表_v1.md`（本轮未打开・写前实测 `0bf36883`／30 275 B／LF 317）
刀体＝`_tools/spr44_scene/emit_unique_palette_v2.py` md5=`f26c8911`・本件 CR=0（进家尺清单）
权威指针（**R-45-21／R-45-22・措辞改口重落**・2026-12-08 落）・权威本＝`production/sprint-44/SPR44_出厂色板唯一表_v2.md`・`_tools/spr42_gemini_inbox/` 那份＝出厂脚本工作副本（由 `emit_unique_palette_v2.py` 再生・⛔ 手改・⛔ 拿它当结论出处）・两份不一致时以权威本为准并回头补同步刀；**R-45-x 一类就地订正一律先落权威本**（副本会被刀体再生覆盖）・同步后两份逐字节同＝同步刀断言项

门控命令全文（跑法三・BAK 根／CUR 根／`--maxdelta` 三件齐）：

```
cd /d/Create/Game/test-1 && PYTHONDONTWRITEBYTECODE=1 python _tools/check_after_write.py \
  "_tools/spr42_gemini_inbox/_prewrite/BAK_<本件写前 md5-8>" . \
  "_tools/spr42_gemini_inbox/SPR44_出厂色板唯一表_v2.md" --maxdelta 60
```

尺＝`_tools/check_after_write.py` md5=`f2e57dfd`／37 423 B／LF 566／CR 0／mtime 12-07 17:34:33（现读）・新件首次落盘无写前态 ⇒ 改动范围门 N/A＋依据・结论行随交件回报给出。

## 一・归族口径（证据分级＋四条判定规则）

证据分级：`E1`＝写出级（同一脚本里「写盘调用行＋落点默认值＋目标名清单」三处齐）・`E1-B`＝参数表链（`GEN_*.json` 的 sheet/row_id ＋ `SEND_*` 发单）・`L2`＝落架记录级（`production/**` 带「（新）／新增」的张名行）・`E3`＝仅引用级（`scripts/`、`scene/` 提到名）・`L0`＝无证据。

判定规则：

1. `family=A-25|A-26`：需 E1 锚点 且 色集 ⊆ 该色表・缺一即降级 `UNPROVEN`。
2. `family=B`：需 E1-B（表＋发单）且 色集 ⊆ 65 槽・缺一即 `UNPROVEN`。
3. `family=LEGACY`：色集含「查无正典出处」的热值（本批＝`#1A1A20`）・逐件标「无正典源」、不进两栏闸、⛔ 第四栏。
4. 其余＝`UNPROVEN`。⛔ 目录名、文件名、`%s` 命名模板、mtime 当血统；⛔ 拿「色集命中」当「血统」。

锚点现读断言：`39/39` 中・drift＝无

## 二・A 栏拆子表（⛔「A 栏十色」单数口径）

| 子表 | 出处 | 不透明具名 | α≠255 |
|---|---|---|---|
| A-25 | `_tools/spr25_art_gen.py:31-41` | BONE#DCD5C4・BROWN#4A4038・COPPER#96744C・CYAN#5F8C86・GREY#2B2B33・INK#1A1A1F・LIT#E8B260・RUST#C2723A・RUST_DIM#926440・STONE#6E6960 | 无 |
| A-26 | `_tools/spr26_art_gen.py:33-42` | ASH#3A3F48・BONE#C6C5BC・COOL#96BEC4・INK#181B22・MIST#747C84・RUST#7A604C・RUST_D#56483C | HALO α=112 `#606670`・HALO2 α=64 `#4A5058` |

两子表交集＝**0** 枚（`空`）⇒ A 栏不是一张色板・v2 起一律写 `A-25`／`A-26`。

在架件 `resources/texture/浮游炮.png`＝`3a0d293a`／361 B／**384×32**／颜色类型 6／无 PLTE・总 12288 px＝透明 11828＋不透明 460＋半透明 0・六枚独色逐像素（本刀现读）：

```
#7A604C ×   318 px・十进制 122, 96, 76・A-26（RUST）
#56483C ×    51 px・十进制  86, 72, 60・A-26（RUST_D）
#181B22 ×    47 px・十进制  24, 27, 34・A-26（INK）
#747C84 ×    31 px・十进制 116,124,132・A-26（MIST）
#96BEC4 ×     8 px・十进制 150,190,196・A-26（COOL）
#3A3F48 ×     5 px・十进制  58, 63, 72・A-26（ASH）
和＝460（应等 460）・半透明 0・四角 α＝0/0/0/0
```

同名不同件旁注：`_backup/spr18_p1/sandbox/resources/texture/浮游炮.png`＝`f81e7eca`（384×32）・与在架 `3a0d293a` **不同字节**・⇒ 文件级也存在「同名多值」・工单一律带 md5-8。

## 三・归族清单（逐件一行・机读）

等义件：`_tools/spr44_scene/out/lineage_v2.tsv`（md5 `971e3735`）／`lineage_v2.json`（md5 `1095fa2e`）

分账：`A-25` 0・`A-26` 1・`B` 0・`LEGACY` 57・`UNPROVEN` 54・`UNREADABLE` 0・零色件 1（`shadow.png`）・合计 112

```tsv
relpath	md5-8	family	色表来源件:行	色集命中	producer	取证口径	取数时刻
resources/texture/generated/boss_prism_core.png	fccb1e55	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/boss_prism_death_shard.png	8fa6523a	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/boss_prism_shard.png	b7d94b5e	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/cellar_bg.png	e02568f0	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=是	R-45-15 件一收编 V_E・7 347 B・出厂链 _tools/spr45_relay/postquant_bg_v1.py --route edit・原 1 526 B／c386f9f4（逐字节同 production/sprint-44/scene/cellar_bg_s4c_v1.png）・旧 producer＝落架记录 production/sprint-13/SPR13_交付_阶段一.md:4・⛔ 非写出级	L2	2026-12-08T10:14:34Z（R-45-15 就地翻正・⛔ 非 12-07 同刻现读）
resources/texture/generated/chest_closed.png	32997077	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/chest_open.png	0d31a7bf	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/door_closed.png	2488f051	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/door_open.png	47db7ccd	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_armor.png	ee30aa7f	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_boom.png	ad0025d9	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_death.png	86d30bea	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_mender.png	987a87d5	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_ranged.png	647d7176	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_shield.png	8f1ca34d	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_affix_swift.png	fe4b0a63	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_chain.png	fcac2433	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_codex.png	8eb33820	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_crit.png	39b572ea	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_dice.png	8523b6fe	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_guard.png	cc412fd4	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_mod_barren.png	73fa7f6f	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_mod_glass.png	01abd335	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_mod_overload.png	2ac33c06	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_mod_rage.png	1685e65e	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_mod_silent.png	1cc356fa	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_mod_swarm.png	5c78f2ab	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_pierce.png	0ec66d04	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_resonance.png	289bdebe	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_suffix.png	82904f8c	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/icon_venom.png	25f272c0	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/merchant_0.png	28e394b2	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/merchant_1.png	0c03f64b	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/merchant_2.png	2d20de90	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/pedestal.png	ad157e0e	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/prop_barrel.png	75cd2770	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/prop_barrel_hit.png	d49af37f	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/prop_pillar.png	91525c78	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/prop_spike.png	c5aa0c49	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/prop_totem.png	23e185ea	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/prop_vine.png	f309af65	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_bigbullet.png	e402ccaf	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_bounce.png	47b2730c	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_drone.png	cb70b987	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_eye.png	c5501826	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_fang.png	a4cb6074	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_frost.png	71e15258	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_heart.png	b39cb745	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_mag.png	01f00817	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_radar.png	ea8dd35f	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/relic_thorn.png	18607aef	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/secret_wall.png	ef796222	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/stairs.png	0381d731	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_arc.png	b3329bdc	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_beat.png	e236757a	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_dial.png	11c060d5	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_fang.png	e4e84ac0	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_hammer.png	0b4712e4	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_key.png	063a8536	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_latch.png	d24719ba	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_ledger.png	d4a0b521	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_quiet.png	5f9d932a	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_rake.png	96f80f23	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_ring.png	be7ce843	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_seam.png	666768a8	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_silt.png	8b9bba8b	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_slack.png	e1d94513	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_bw_tide.png	7b78156c	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_fushe.png	56768808	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_guanglei.png	285b6017	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_launcher.png	98d26a49	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_liechi.png	aa534dc9	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_ml_cleaver.png	d7aaf2f9	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_ml_needle.png	82205762	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_railgun.png	e6785606	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_rifle.png	874a419f	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_sh_bulwark.png	df8f9983	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_shotgun.png	9e22cd0b	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_sp_thorn.png	cdb7a9e6	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_swarm.png	afbba697	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/generated/wpn_th_kunai.png	db8061ad	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_wd_whisper.png	04fecb04	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/wpn_zhushan.png	00c5513a	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=是 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/generated/虫群2.png	70e07de2	LEGACY	无正典源	A25=否 A26=否 B=否	查无	L0(近黑无出处)	2026-12-07T10:28:18Z
resources/texture/icon.png	5786de5f	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/jie_shou_overlay.png	6c9b98ca	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/beholder.png	4339cf5e	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/demon.png	20ffcf24	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/dragon.png	32a6ae08	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/faerie.png	ba04a4dc	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/flameskull.png	04cd8117	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/goblin.png	2d203821	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/imp.png	b302d545	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/knight.png	4dcfc910	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/minotaur.png	aedc5b92	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/mush.png	d4e7e554	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/ogre.png	d263e51f	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/orc.png	4c571a70	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/plant.png	7f1ae4fc	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/shadow.png	025672bf	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/skeleton.png	11fc8cb1	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/skeleton_king.png	d74138ca	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/slime.png	8c7f4354	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/vampire.png	45479a3a	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/wolf.png	3f631663	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/wraith.png	ab21df0e	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/monsters/zombie.png	a791796d	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/wraithswarm.png	9910b7c6	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=是 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/动态瓦片.png	14ca9c33	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	落架记录 production/sprint-44/SPR44_编程侧_128全局迁移_切片方案.md:540・⛔ 非写出级	L2	2026-12-07T10:28:18Z
resources/texture/浮游炮.png	3a0d293a	A-26	_tools/spr26_art_gen.py:34-42	A25=否 A26=是 B=否	_tools/spr26_art_gen.py:492＋_tools/spr26_art_gen.py:400＋_tools/spr26_art_gen.py:482	E1	2026-12-07T10:28:18Z
resources/texture/爆炸特效.png	38eeba29	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
resources/texture/瓦片.png	fabc85c1	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	落架记录 production/sprint-44/SPR44_编程侧_128全局迁移_切片方案.md:540・⛔ 非写出级	L2	2026-12-07T10:28:18Z
resources/texture/道具ui.png	5b0c316e	UNPROVEN	-（色表命中见 hit 列）・⛔ 据此定族	A25=否 A26=否 B=否	查无	L0	2026-12-07T10:28:18Z
```

## 四・RETIRED 具名 ×「值是否仍活在某栏」（先决①・现测 7 组）

口径（主理人裁定）：**退场只对（口径 × 具名）成立・值允许集只由 A／B 两栏定**。

| 具名 | 值 | 出处口径 | 是否仍活在 B 栏 | B 栏槽行 |
|---|---|---|---|---|
| CLAY | `#A97D60` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:216` |
| OBSIDIAN | `#0B080A` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:195` |
| ROBE | `#D4B79B` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:111` |
| ROBE_LIT | `#E1C4A8` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:972` |
| VERMILION | `#922A2A` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:90` |
| VERMILION_DIM | `#602022` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:909` |
| VERMILION_LIT | `#9F2F2E` | P4 | 是 | `_tools/spr42_gemini_inbox/_palette/project_baseline_v3.json:132` |

## 五・同名多值（6 组）・正式表以值为第一主键

工单引用一律 `#RRGGBB`＋`文件:行`・⛔ 裸色名。

| 具名 | 值的个数 | 值清单（各值出处见 §一–§三 口径列） |
|---|---|---|
| BONE | 3 | `#C6C5BC`・`#CAB097`・`#DCD5C4` |
| BROWN | 2 | `#4A4038`・`#564D41` |
| INK | 2 | `#181B22`・`#1A1A1F` |
| RED | 2 | `#923130`・`#C63430` |
| RUST | 2 | `#7A604C`・`#C2723A` |
| STONE | 2 | `#6E6960`・`#7C5B4A` |

## 六・§五-5 订正：纯 A-26 件＝**2** 张（v1 写 1 张・少数一张）

算式（现算・⛔ 从别的命中表数行）：`色集 ⊆ A-26 ∪ HALO/HALO2 且 色集 ⊄ A-25 且 色集 ⊄ 65 槽`。

| 件 | md5-8 | 不透明独色数 | 值清单 | 血统 |
|---|---|---|---|---|
| `resources/texture/wraithswarm.png` | `9910b7c6` | 3 | `#3A3F48` `#747C84` `#C6C5BC` | UNPROVEN |
| `resources/texture/浮游炮.png` | `3a0d293a` | 6 | `#181B22` `#3A3F48` `#56483C` `#747C84` `#7A604C` `#96BEC4` | A-26 |

## 七・表注

1. 颜色类型分布＝`{6: 112}`・带 PLTE 张数＝0 ⇒「10 色索引」从来是**值集合约束**、不是文件格式・⛔ 顺手转索引色。（**R-45-18 就地订正・取数时刻 2026-12-08 18:11 换件后**＝111 ct6 ＋ 1 ct3・`cellar_bg.png` PLTE 256・distinct 10・无 tRNS・自 2026-12-08 18:11・原 `{6: 112}` 是美术侧 15:29 普查当时的盘上事实・⛔ 读成口径错）
2. 四角全透闸按**血统**适用（⛔ 按尺寸字面适用）：`A-*` 一律判・`B` N/A・`LEGACY`／`UNPROVEN` 不判只挂账・登记在册本批 ⛔ 修。
3. 热值反查双口径（hex ∪ 十进制）・本域出现最多的三枚：

| 值 | 含它的张数 | 非判定链字面命中数 | 样例行（件:行） | 判定链自命中 |
|---|---|---|---|---|
| `#1A1A20` | 57 | 0 | **无** | 7 |
| `#1A1A1F` | 23 | 4 | `_tools/spr34_pixel.py:36`・`_tools/spr34_pixel.py:320`・`_tools/spr42_r114/s512_backup_20261202T023639Z/spr42_concept_sandbox/s512_bg_sandbox_gen.py:38`・`_tools/spr42_r114/_build/pixelfx_pipeline_candidate.py:197` | 7 |
| `#4A4038` | 21 | 2 | `_tools/spr34_pixel.py:36`・`_tools/spr42_r114/s512_backup_20261202T023639Z/spr42_concept_sandbox/s512_bg_sandbox_gen.py:38` | 3 |

4. 已知口径洞：**算式产色**（如 `x-1`、循环调色、`clamp()`）不在 hex／十进制字面口径内・需逐像素反查才能定血统・本表 ⛔ 声称覆盖・也 ⛔ 覆盖 `resources/` 之外存量（`_backup/**` 里 `W.png 5bee2d0f`／`源石虫.png f7907740` 只进 §八 待补）。
5. `#1A1A20` 命中 **57** 张、全部在 `resources/texture/generated/`・并集 **100** 值 ⇒ 记 LEGACY＋逐件「无正典源」・⛔ 第四栏（100 值不叫色板）。

6. 双跑自证（尺子坏没坏）：本刀连渲两次・归一化掉逐行取数时刻后差异行数＝**1**・两轮行数 240＝240・分账与 SENTINEL 全同值 ⇒ 取数无隐式随机（本轮实测・非引用旧数）。⇒ `lineage_v2.tsv`／`.json` 的 md5 **每跑必变**（内含时间戳）・⛔ 当回归锚・要锚就锚列内容。复跑＝`cp 本件 _tools/spr44_scene/out/_v2_render1.md` → 再跑本刀 → `cp 本件 _tools/spr44_scene/out/_v2_render2.md` → 以正则 `2026-12-07T[0-9:]+Z` 与 `2026-12-07 [0-9:]{8}` 归一化后逐行比对。

7. 索引件色数口径（**R-45-18**）・色数＝**按像素引用下标计**（逐行解码后的 index 值域・即 `histogram()` 非零项）・⛔ `len(PLTE)/3`——PLTE 条数与实到色数无关（现网 `cellar_bg.png`＝PLTE 256 条・distinct 10）・与 R-45-9-1／R-45-16 ① 同口径。

## 八・待补锚点（单列・⛔ 混进 §三 已判定行）

要把 `UNPROVEN` 54 件收敛成族属，需要下列任一外部锚点（我只列需求、⛔ 自行补证）：

1. 各批次 RUNLOG 里「产了哪张、落到哪个目录」的行（8–10 条即可覆盖主力批）
2. `_tools/spr42_gemini_inbox/` 里若启用 `GEN_*.json` 参数表（本轮实测该前缀 **0 命中**・我 §取证方案 行2 的表侧证据落空、已按实报）
3. `SEND_*` 发单与被产张名的对应关系（现只找到 4 份 SEND 件・内含 `浮游炮.png`、`cellar_bg.png`、`wpn_arc.png` 与 4 枚参考图名）
4. `_backup/spr18_p1`／`spr19_p1` 内 `W.png 5bee2d0f`（160×288）、`源石虫.png f7907740`（96×192）的产线归属（在架 `resources/texture/` 无此二名）
5. `resources/texture/generated/` 下 57 枚含 `#1A1A20` 件的原始产线（若作者决定按 A 栏重画，需先给基准）
6. ⚠ 口径相撞待你定（⛔ 我自裁）：你 §十七 把 `secret_wall ef796222`／`chest_closed 32997077`／`chest_open 0d31a7bf` 归 **A 族**（故四角全透判真红），而本表按取证口径分别得 `UNPROVEN`（三表全否・L0）与 `LEGACY`（含 `#1A1A20`）⇒ 三件的 family 先按你的裁定还是先按证据走・你定了我才改
7. 家尺清单登记：本件＋`lineage_v2.tsv`／`.json` 均 CR=0 现读为证・但 `_tools/spr21_eol_sidecar.tsv` 在 `_tools/` 根（我 ⛔ 写）・请由有权限窗口登记

