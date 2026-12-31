extends Node
## OP-A/B opt-in observer. No scene autoload, enemy reference or gameplay command.
## One writer on the main thread. The clock advances at the start of physics.
## A later frame receipt belongs to the most recent simulation boundary.
signal organized_activated(event_id: String, deadline: float)

enum Phase { WAITING, PREPARING, ACTIVE }
const TRIAL := {"seconds": 120, "ingots": 40, "buildings": 6}
const INDUSTRY := ["extractor", "smelter", "press"]
const INGOT := preload("res://data/items/test_ingot.tres")
const AMMO := preload("res://data/items/prototype_ammunition.tres")

var _rules: Dictionary
var _session := ""
var _time := 0.0
var _compensation := 0.0
var _phase := Phase.WAITING
var _deadline := -1.0
var _first := {}
var _ingots := 0
var _current := 0
var _peak := 0
var _deliveries := 0
var _live := {}
var _seen := {}
var _facts := []
var _causes: Array[String] = []
var _authority: Node
var _bindings := {}
var _bindings_count := 0

func initialize(session: String, rules: Dictionary = TRIAL) -> bool:
	if not _session.is_empty() or session.strip_edges().is_empty() or rules.size() != TRIAL.size():
		return false
	for key in TRIAL:
		if typeof(rules.get(key)) != TYPE_INT or rules[key] <= 0 or rules[key] > 2147483647:
			return false
	_rules = rules.duplicate()
	_rules.make_read_only()
	_session = session
	_first.make_read_only()
	process_mode = PROCESS_MODE_PAUSABLE
	process_physics_priority = -100
	return true

func _ready() -> void:
	# Install only as an explicit child of a fresh P5C candidate.
	var world := get_parent()
	if world.scene_file_path != "res://scenes/core/main_gameplay_p5c.tscn":
		return
	var owner_node := world.get_node("OrdinaryConstructionAuthority")
	if owner_node.opening_observer == null and initialize(str(world.get_instance_id())):
		_authority = owner_node
		_authority.opening_observer = self

func _physics_process(delta: float) -> void:
	if _authority != null:
		advance(delta)

# A single immutable outbox entry, never a synchronous gameplay callback.
func advance(delta: float, paused := false) -> void:
	if paused or _session.is_empty() or not is_finite(delta) or delta <= 0 or not is_finite(_time + delta):
		return
	# Compensated addition avoids an extra physics tick at integral deadlines.
	var step := delta - _compensation
	var next := _time + step
	_compensation = (next - _time) - step
	_time = next
	if _phase == Phase.PREPARING and _time >= _deadline:
		_phase = Phase.ACTIVE
		organized_activated.emit(_session + "/organized", _deadline)

func snapshot() -> Dictionary:
	var result := {"session": _session, "phase": _phase, "time": _time, "deadline": _deadline,
		"first": _first, "ingots": _ingots, "current": _current, "peak": _peak,
		"deliveries": _deliveries, "events": _facts.size(), "rules": _rules,
		"activation": _session + "/organized" if _phase == Phase.ACTIVE else ""}
	result.make_read_only()
	return result

# Diagnostic tie context. The first fact and deadline never change.
func first_causes() -> Array[String]:
	return _causes.duplicate()

func exploration(sender: Node, kind: String, source: int) -> bool:
	if not is_instance_valid(_authority) or not is_instance_valid(sender) or not sender.is_inside_tree():
		return false
	if sender != get_parent().get_node_or_null("Exploration") or sender.is_queued_for_deletion():
		return false
	return kind in ["territory", "detection"] and _record(kind, source)

# Identity is scoped by session, successful construction ordinal, operation and
# committed inventory revision. There is no polling or deferred revalidation.
func _record(kind: String, source: int, revision := 0, amount := 1) -> bool:
	if _session.is_empty() or source <= 0 or amount <= 0 or amount > 2147483647:
		return false
	var key := "%s/%d/%d" % [kind, source, revision]
	if _seen.has(key):
		return false
	var category: String = _live.get(source, "")
	var qualifies := false
	if kind in ["territory", "detection"]:
		# These are separate authored namespaces, never construction ordinals.
		if source != 1 or revision != 0 or amount != 1:
			return false
		qualifies = true
	elif kind in INDUSTRY or kind == "silo":
		if revision != 0 or amount != 1 or source != _bindings_count + 1:
			return false
		_bindings_count += 1
		_live[source] = kind
		if kind in INDUSTRY:
			_current += 1
			qualifies = _peak < _rules.buildings and _current >= _rules.buildings
			_peak = maxi(_peak, _current)
	elif kind == "loss":
		if category.is_empty() or amount != 1 or revision != 0:
			return false
		_live.erase(source)
		if category in INDUSTRY:
			_current -= 1
	elif kind == "output" and category == "smelter" and revision > 0:
		qualifies = _ingots < _rules.ingots and _ingots + amount >= _rules.ingots
		_ingots += amount
	elif kind == "receipt" and category == "silo" and amount == 1 and revision > 0:
		qualifies = _deliveries == 0
		_deliveries += 1
	else:
		return false
	_seen[key] = true
	var fact := {"kind": kind, "source": source, "revision": revision, "amount": amount, "at": _time}
	fact.make_read_only()
	_facts.append(fact)
	if qualifies and (_phase == Phase.WAITING or _first.at == _time):
		_causes.append(kind)
	if _phase == Phase.WAITING and qualifies:
		_first = fact
		_deadline = _time + _rules.seconds
		_phase = Phase.PREPARING
	return true

func completed(building: Node3D, definition: BuildingDefinition) -> void:
	var id := building.get_instance_id()
	if _bindings.has(id) or building.get_parent() != get_parent():
		return
	var category := ""
	if definition == _authority.P3.EXTRACTOR:
		category = "extractor"
	elif definition == _authority.P3.SMELTER:
		category = "smelter"
	elif definition == _authority.PRESS:
		category = "press"
	elif definition == _authority.SILO:
		category = "silo"
	if category.is_empty() or not _record(category, _bindings_count + 1):
		return
	_bindings[id] = _bindings_count
	if category == "smelter":
		building.get_node("ProducerComponent").opening_observer = self
	elif category == "silo":
		building.get_node("InputPort").set_meta(&"opening_observer", self)

func lost(id: int) -> void:
	if _bindings.has(id):
		_record("loss", _bindings[id])

func manufactured(machine: ProducerComponent, outputs: Dictionary) -> void:
	var source := machine.get_parent()
	if outputs.has(INGOT) and machine._requires_grid and machine._grid == get_parent().get_node("Industry") and machine._grid._active == machine:
		_record("output", _bindings.get(source.get_instance_id(), 0), machine.output_inventory.get_mutation_revision(), outputs[INGOT])

func delivered(port: ItemPortComponent, item: ItemDefinition, belt: ConveyorSegment) -> void:
	var silo := port.get_parent()
	if item != AMMO or belt.get_parent() != get_parent() or silo.get_parent() != get_parent() or _authority._quarantined:
		return
	if silo.get_node_or_null("InputPort") != port or silo.get_node_or_null("InventoryComponent") != port.inventory or port.inventory.is_queued_for_deletion():
		return
	_record("receipt", _bindings.get(silo.get_instance_id(), 0), port.inventory.get_mutation_revision())

# Isolated value contract only. Rebuild derived state by replay, never install
# partially valid data into an existing world or recreate physical objects.
func capture() -> Dictionary:
	return {"version": 1, "snapshot": snapshot().duplicate(true), "facts": _facts.duplicate(true), "carry": _compensation}

static func restore(data: Dictionary) -> Variant:
	if data.size() != 4 or typeof(data.get("version")) != TYPE_INT or data.version != 1 or not data.get("snapshot") is Dictionary or not data.get("facts") is Array:
		return null
	var s: Dictionary = data.snapshot
	if not s.get("session") is String or not s.get("rules") is Dictionary or not s.get("time") is float or not is_finite(s.time) or s.time < 0:
		return null
	if not data.get("carry") is float or not is_finite(data.carry) or absf(data.carry) > s.time * 1e-15:
		return null
	var copy = load("res://scripts/opening_progression.gd").new()
	if not copy.initialize(s.session, s.rules):
		copy.free()
		return null
	for fact in data.facts:
		if not fact is Dictionary or not fact.get("at") is float or not is_finite(fact.at) or fact.at < copy._time or fact.at > s.time or not fact.get("kind") is String or not fact.get("source") is int or not fact.get("revision") is int or not fact.get("amount") is int:
			copy.free()
			return null
		copy._time = fact.at
		if not copy._record(fact.kind, fact.source, fact.revision, fact.amount) or copy._facts.back() != fact:
			copy.free()
			return null
	copy._time = s.time
	copy._compensation = data.carry
	if copy._phase == Phase.PREPARING and s.time >= copy._deadline:
		copy._phase = Phase.ACTIVE
	if copy.snapshot() != s:
		copy.free()
		return null
	return copy
