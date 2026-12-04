class_name MerchantLedger
extends RefCounted
## 独立商人账簿：只记可观察事实，schema1，FIFO24；坏档忽略且不反控游戏机制。

const PATH := "user://merchant_ledger.cfg"
const SCHEMA := 1
const LIMIT := 24
const FACT_KEYS := ["run_seed", "floor", "signature_id", "event", "result"]


static func record(run_seed: int, floor_num: int, signature_id: String, event: String,
		result: String, path: String = PATH) -> bool:
	if OS.get_environment("SMOKE") != "":
		return false
	var fact := _make_fact(run_seed, floor_num, signature_id, event, result)
	if fact.is_empty():
		return false
	var facts := load_facts(path)
	facts.append(fact)
	while facts.size() > LIMIT:
		facts.pop_front()
	return _save_facts(path, facts)


static func load_facts(path: String = PATH) -> Array[Dictionary]:
	var cfg := ConfigFile.new()
	if not FileAccess.file_exists(path) or cfg.load(path) != OK:
		return []
	if int(cfg.get_value("ledger", "schema", 0)) != SCHEMA:
		return []
	var raw = cfg.get_value("ledger", "facts", [])
	if not raw is Array:
		return []
	var facts: Array[Dictionary] = []
	for item in raw:
		if not item is Dictionary:
			continue
		var seed_value = item.get("run_seed", null)
		var floor_value = item.get("floor", null)
		var signature_value = item.get("signature_id", "")
		var event_value = item.get("event", "")
		var result_value = item.get("result", "")
		if not _valid_int(seed_value) or not _valid_int(floor_value):
			continue
		if not (signature_value is String) or not (event_value is String) or not (result_value is String):
			continue
		var fact := _make_fact(int(seed_value), int(floor_value), signature_value, event_value, result_value)
		if not fact.is_empty():
			facts.append(fact)
	while facts.size() > LIMIT:
		facts.pop_front()
	return facts


static func _make_fact(run_seed: int, floor_num: int, signature_id: String,
		event: String, result: String) -> Dictionary:
	var signature := _clean_string(signature_id, true)
	var observed_event := _clean_string(event, false)
	var observed_result := _clean_string(result, false)
	if signature_id.strip_edges() != "" and signature == "":
		return {}
	if observed_event == "" or observed_result == "":
		return {}
	return {
		"run_seed": run_seed,
		"floor": floor_num,
		"signature_id": signature,
		"event": observed_event,
		"result": observed_result,
	}


static func _clean_string(value: String, allow_empty: bool) -> String:
	var cleaned := value.strip_edges()
	if cleaned.length() > 80 or "\n" in cleaned or "\r" in cleaned:
		return ""
	if cleaned == "" and not allow_empty:
		return ""
	return cleaned


static func _valid_int(value) -> bool:
	if value is int:
		return true
	if value is float:
		return not is_nan(float(value)) and not is_inf(float(value)) and float(value) == roundf(float(value))
	return false


static func _save_facts(path: String, facts: Array[Dictionary]) -> bool:
	var cfg := ConfigFile.new()
	cfg.set_value("ledger", "schema", SCHEMA)
	cfg.set_value("ledger", "facts", facts)
	return cfg.save(path) == OK
