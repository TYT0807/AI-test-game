class_name TraceRank
extends RefCounted
## M2 痕阶·唯一判定入口：手段族 × 异常阶 → 能不能打、打多少、玩家看见什么现象。
## ⛔ 在任何第二处重算阶（实稿 §1.8／口径 V-06）——别的脚本只许调用本件。

const RANKS_ENEMY := {
	"ogre": "丙", "knight": "丙", "minotaur": "丙",
	"boss": "乙", "skeleton_king": "乙", "demon": "乙", "dragon": "乙",
}
const RANKS_CODEX := {"prism_warden": "乙", "pyrothalassian": "乙", "third_boss": "乙"}
const FACELESS_RANK := "甲"
const POLARITY := {
	"skeleton": "阴", "skeleton_king": "阴", "boss": "阴", "demon": "阴", "dragon": "阴",
	"faceless": "阴", "rusher": "阴", "brute": "阴", "spitter": "阴",
}
const FAMILY := {"zhushan": "俗", "wd_cinnifuse": "俗"}
const DEFAULT_RANK := "丁"
const DEFAULT_POLARITY := "阳"
const DEFAULT_FAMILY := "器"
const RULE_SENTENCE := "手里的东西灵不灵，不看它有多强，看它配不配眼前这桩异常：民俗压得住小邪，撞见大人物只剩一下僵直；术法能削大人物，碰见不可说的就散成烟；兵刃谁见都能伤，对不可说的也只留浅浅一道；唯有喊出它的名字，才什么都拦不住。"


static func rank_of(target_id: String, _space := "enemy", _at_position := Vector2.ZERO) -> String:
	if _space == "faceless" or target_id == "faceless":
		return FACELESS_RANK
	var table := RANKS_CODEX if _space == "codex" else RANKS_ENEMY
	return table.get(target_id, DEFAULT_RANK)


static func polarity_of(target_id: String) -> String:
	return POLARITY.get(target_id, DEFAULT_POLARITY)


static func family_of(weapon_id: String) -> String:
	return FAMILY.get(weapon_id, DEFAULT_FAMILY)


static func gate(method_family: String, target_id: String, amount: float, space := "enemy") -> Dictionary:
	var rank := rank_of(target_id, space)
	if method_family == "讳":
		return _hit(amount, "full")
	if method_family == "俗":
		if rank == "丁":
			return _hit(amount, "full")
		if rank == "丙":
			return _hit(min(amount, 1.0), "cap")
		return _void("silent" if rank == "甲" else "dissipate")
	if method_family == "术":
		if rank == "丁" or rank == "丙":
			return _hit(amount, "full")
		if rank == "乙":
			var halved: float = floor(amount / 2.0)
			return _void("dissipate") if halved <= 0.0 else _hit(halved, "dissipate")
		return _void("silent")
	return _hit(amount, "full") if rank != "甲" else _hit(min(amount, 1.0), "cap")


static func _hit(amt: float, feel: String) -> Dictionary:
	return {"ok": true, "amount": amt, "feel": feel}


## 恒 0 ＝ 不产生命中事件（实稿 §1.4）：调用方拿到 ok=false 时必须整条跳过，⛔ 打一条 0 点伤害进管线。
static func _void(feel: String) -> Dictionary:
	return {"ok": false, "amount": 0.0, "feel": feel}
