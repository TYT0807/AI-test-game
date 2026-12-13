# SPR44 实施单 · 编程侧 · 切片外单：`_split_cluster` 分裂数与定义不符

出单：主理人　　日期：2026-12-05　　批次：S44
依据：裁-155
性质：**独立 bug 单**，不属任何切片。⏸ **排在切片一收官之后**，不要与切片一并行。

---

## 〇、bug 是什么

`scripts/bullet.gd:232-238` 逐字：

```gdscript
func _split_cluster(dmg_v: float) -> void:
	for i in 3:
		var ang := TAU * float(i) / 3.0 + Game.rng.randf() * 0.4
		var b := Bullet.new()
		b.setup(global_position, Vector2.from_angle(ang), 220.0, dmg_v * 0.4, true,
			Color(1.0, 0.75, 0.35), 0.7, 0, 0.0, 0.5, 0, 0.0)
		get_parent().add_child(b)
```

`for i in 3` 与 `/ 3.0` **硬编码**，不读 `cluster` 成员。

而 `scripts/weapons.gd:163-171`：

```gdscript
"bw_cinder_rake": {
	"kind": "projectile",
	"name": "燼齿耙", "desc": "爆后裂两枚",
	...
	"cluster": 2,
},
```

**三方不一致**：描述写「裂两枚」、定义写 `cluster: 2`、代码裂 **3** 枚。**代码是错的那一方。**

`scripts/weapons.gd:89` 的 `mw_cluster` 是 `cluster: 3`——**修完不受影响**。

---

## 一、怎么修

- ✅ `for i in 3` → `for i in cluster`
- ✅ `TAU * float(i) / 3.0` → `TAU * float(i) / float(cluster)`
- ⛔ **不许动** `Color(1.0, 0.75, 0.35), 0.7` 那两个实参。理由：它们落在裁-154（`tint`/`scale_f` 是死参位）里，归**切片四**统一处理，本单不碰。

---

## 二、🔴 代价：这个修会改 rng 消费

`_split_cluster` 每次迭代调一次 `Game.rng.randf()`（`bullet.gd:234`）。

| 武器 | 修前抽取 | 修后抽取 | 差 |
|---|---|---|---|
| `mw_cluster`（`cluster: 3`） | 3 | 3 | **0** |
| `bw_cinder_rake`（`cluster: 2`） | 3 | **2** | **−1 / 次分裂** |

**⇒ E1 指纹与任何依赖 rng 状态的冻结串都会漂。**

### 裁定：照实修，重建基线

- ⛔ **不许用「多抽一次再丢掉」的办法保 rng 消费**。理由：那是把 bug 永久刻进随机流，且让后来人读不懂。
- ✅ **改完重建 E1 基线**，并**如实报出漂移量**。
- ✅ 报告里必须写明：**这次漂移是修 bug 造成的，不是回归。**

⚠ 本项目对 rng 守恒极度敏感（`player.gd:1020-1023` 有一整段注释讲「每次有效执行恒消费 `Game.rng.randf()` 恰 1 次」）。**所以这次漂移必须留账**，不能悄悄改完就过。

---

## 三、必须跑的门控

```bash
# 环境变量：SMOKE=1 必开；churn 对比时 SMOKE_SEED 必钉
# E1 指纹开关：SMOKE_META_FINGERPRINT=1（⛔ 不是 SMOKE_META）
```

| 门 | 判据 |
|---|---|
| validate | `problems=0` |
| 每个探针 | `done checked=N declared=N` |
| 错误行 | `[ERR]`=0、`ok=false`=0 |
| E1 指纹 | **会漂**——重建基线，并报出漂移量 |

**新增断言（🔴 硬前置）**：

| 断言 | 内容 |
|---|---|
| A-S1 | `mw_cluster` 命中爆炸后分裂出 **3** 枚 |
| A-S2 | `bw_cinder_rake` 命中爆炸后分裂出 **2** 枚 |
| A-S3 | 两把武器的分裂数**都等于各自 DEFS 的 `cluster` 值**（不是硬编码 3） |

⚠ **A-S3 是防复发的关键**：只验 A-S1/A-S2 两把，修完照样可能有人写死第三把。

---

## 四、如实回报

1. 修前修后 `for i in` 的**实测行号与原文**。
2. E1 指纹的**实际漂移量**（几行、哪些行）。
3. 冻结表哪些行 FAILED，照实记。⛔ 不要刷表。
4. A-S1 / A-S2 / A-S3 的**实测值**。

---

## 五、排队

⏸ **本单排在切片一收官之后。** 理由：`bullet.gd` 与切片一（蓝条 + 弹匣）无交集，但并行改会让两批改动混在同一次门控里，出问题分不清是哪一批造成的。

**切片一收官、主理人独立核验通过后，再发本单。**
