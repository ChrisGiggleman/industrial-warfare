extends Node
class_name SpecializedDroneLogisticsE3d5c6fB2

## B2 single-mission explicit step owner. No _process, second dispatcher, or builder movement.
## The original supplier, physical drone, staging registry and escrow own all items.
@export var enable_b2_logistics: bool = false
@export var enable_c5p_automated_lifecycle: bool = false
var _c5p_mode: bool = false
@export var enable_c5p_building_power: bool = false
var _c5p_power_mode: bool = false
@export var enable_c5p_empty_suspension: bool = false
var _c5p_empty_mode: bool = false
@export var enable_c5p_loaded_suspension: bool = false
var _c5p_loaded_mode: bool = false
@export var enable_c5p_staged_custody: bool = false
var _c5p_staged_mode: bool = false
@export var enable_c5p_powered_handoff: bool = false
var _c5p_handoff_mode: bool = false
@export var enable_c5p_construction_power: bool = false
var _c5p_construction_mode: bool = false
# Foundation-only fixtures keep the execution boundary closed.
@export var enable_c5p_construction_ticks: bool = false
var _c5p_construction_ticks: bool = false

func c5p_construction_ticks() -> bool:
	return _c5p_construction_ticks


func c5p_construction_mode() -> bool:
	return _c5p_construction_mode

var _c5p_staged_site: WeakRef
var _c5p_staged_site_id: int = 0
var _c5p_terminal_proof: Dictionary = {}
var _c5p_staged_action: StringName = &""
var c5p_staged_diagnostic: StringName = &""
var _c5p_loaded_registry: WeakRef
var _c5p_loaded_staging: WeakRef
var _c5p_loaded_port: WeakRef
var _c5p_loaded_buffer: WeakRef
var _c5p_loaded_escrow: WeakRef
var _c5p_loaded_action: StringName = &""
var c5p_loaded_diagnostic: StringName = &""
const LOADED_PHASES = [&"c2_loaded", &"c2_delivery", &"c2_at_delivery", &"c5p_loaded_return", &"c5p_loaded_parked"]

func c5p_loaded_mode() -> bool:
	return _c5p_loaded_mode

func c5p_staged_mode() -> bool:
	return _c5p_staged_mode

func c5p_handoff_mode() -> bool:
	return _c5p_handoff_mode

# Original live receiver proof is not required to survive the site node, but
# its actual locked staging, port and buffer must survive unchanged.
func _c5p_staged_receiver_pinned() -> bool:
	if not _c5p_staged_mode or not _c3_configured or not _live(buffer) or not _live(_c3_staging) or not _live(_c3_port):
		return false
	if _c5p_loaded_registry == null or _c5p_loaded_staging == null or _c5p_loaded_port == null or _c5p_loaded_buffer == null or _c5p_loaded_escrow == null:
		return false
	var registry := _c5p_loaded_registry.get_ref() as BlueprintConstructionSiteStagingRegistry
	return _live(registry) and registry == _scope().get_node_or_null("StagingRegistry") and _c5p_loaded_staging.get_ref() == _c3_staging and _c5p_loaded_port.get_ref() == _c3_port and _c5p_loaded_buffer.get_ref() == buffer and _c5p_loaded_escrow.get_ref() == _c2_escrow and _c3_staging.get_staged_inventory() == buffer and _c3_port.get_bound_staging() == _c3_staging and _c3_port.inventory == buffer and _c3_staging.get_parent() == _scope() and _live(_c3_port.get_parent()) and _c3_port.get_parent().get_parent() == _scope() and registry.has_locked_pair(_c3_staging, _c3_port)

# Immutable proof recorded only by the genuine original job cancellation signal.
func _c5p_record_terminal(drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_staged_mode or not _c5p_terminal_proof.is_empty() or drone._cargo_site == null or not _c5p_loaded_terminal_site() or site.get_instance_id() != _c5p_staged_site_id or _c5p_staged_site.get_ref() != site or not _c5p_staged_receiver_pinned():
		return false
	var lease: Dictionary = _c2_contracts._leases[_c2_lease]
	if lease["site"].get_ref() != site or lease["buffer"].get_ref() != buffer or lease["definition"] != PRESS or drone._cargo_site.get_ref() != site or drone._delivery_registry != _c5p_loaded_registry or drone._delivery_buffer != _c5p_loaded_buffer or drone._delivery_escrow != _c5p_loaded_escrow:
		return false
	_c5p_terminal_proof = {"site": _c5p_staged_site, "id": _c5p_staged_site_id, "job": _c1_job, "definition": PRESS, "lease": _c2_lease, "lease_site": lease["site"], "cargo_site": drone._cargo_site, "drone": weakref(drone), "scope": weakref(_scope()), "contracts": weakref(_c2_contracts), "supplier": weakref(_c2_supplier), "returns": weakref(_c1_returns), "registry": _c5p_loaded_registry, "buffer": _c5p_loaded_buffer, "escrow": _c5p_loaded_escrow, "staging": _c5p_loaded_staging, "port": _c5p_loaded_port, "hover": _c3_port.global_position}
	return true

func _c5p_terminal_record_valid(drone: PrototypeConstructionWorkerDrone) -> bool:
	var p := _c5p_terminal_proof
	if not _c5p_staged_mode or p.is_empty() or not _live(drone) or not _c5p_staged_receiver_pinned() or _c1_job == null or _c1_job.state != ConstructionJob.State.CANCELLED:
		return false
	if p["job"] != _c1_job or p["definition"] != PRESS or p["lease"] != _c2_lease or p["id"] != _c5p_staged_site_id or p["site"] != _c5p_staged_site or p["drone"].get_ref() != drone or p["scope"].get_ref() != _scope() or p["contracts"].get_ref() != _c2_contracts or p["supplier"].get_ref() != _c2_supplier or p["returns"].get_ref() != _c1_returns:
		return false
	if p["registry"] != _c5p_loaded_registry or p["buffer"] != _c5p_loaded_buffer or p["escrow"] != _c5p_loaded_escrow or p["staging"] != _c5p_loaded_staging or p["port"] != _c5p_loaded_port or not _c3_port.global_position.is_equal_approx(p["hover"]):
		return false
	if not _c2_contracts.c2_logistics_lease_matches(_c2_lease, _c1_job, drone, true) or _c2_contracts._leases[_c2_lease]["site"] != p["lease_site"] or drone._cargo_site != p["cargo_site"]:
		return false
	var original: Variant = _c5p_staged_site.get_ref()
	if original == null:
		return not is_instance_valid(site) and p["lease_site"].get_ref() == null and p["cargo_site"].get_ref() == null
	return is_instance_valid(site) and original == site and site.get_instance_id() == p["id"] and _c5p_loaded_terminal_site()

func _c5p_c3_identity(drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_staged_mode or not _c3_owner() or not _live(drone) or not _c5p_staged_receiver_pinned() or drone != _c2_drone.get_ref() or _c2_lease != lease_id:
		return false
	if phase in [&"c3_cancelled", &"c3_recovery"]:
		if _c3_ticket <= 0 or not _live(_c3_audit) or not _c3_audit._records.has(_c3_ticket) or not _c3_terminal_lease_matches(drone) or _c1_job.state != ConstructionJob.State.CANCELLED:
			return false
		var p: Dictionary = _c3_audit._records[_c3_ticket]
		var original: Variant = _c5p_staged_site.get_ref()
		if p["original_site"].get_ref() != original or (original == null and is_instance_valid(site)) or (original != null and (not is_instance_valid(site) or original != site or site.get_parent() != _scope())):
			return false
		return p["original_job"] == _c1_job and p["original_site_id"] == _c5p_staged_site_id and p["original_definition"] == PRESS and p["staging"].get_ref() == _c3_staging and p["port"].get_ref() == _c3_port and p["buffer"].get_ref() == buffer and bool(p["cancel_seen"]) and _c3_port.global_position.is_equal_approx(p["hover"])
	if not _c2_contracts.c3_logistics_lease_matches(_c2_lease, _c1_job, drone, false):
		return false
	var lease: Dictionary = _c2_contracts._leases[_c2_lease]
	if lease["site"].get_ref() != _c5p_staged_site.get_ref() or lease["buffer"].get_ref() != buffer or lease["registry"].get_ref() != _c5p_loaded_registry.get_ref() or lease["definition"] != PRESS:
		return false
	return _live(site) and _c5p_staged_site.get_ref() == site and site.get_instance_id() == _c5p_staged_site_id and _c5p_loaded_receiver() and drone._cargo_job == _c1_job and drone._cargo_site != null and drone._cargo_site.get_ref() == site and drone._delivery_registry == _c5p_loaded_registry and drone._delivery_buffer == _c5p_loaded_buffer and drone._delivery_escrow == _c5p_loaded_escrow and drone.cargo_amount() == 0

func c5p_staged_permitted(action: StringName, drone: PrototypeConstructionWorkerDrone) -> bool:
	return _c5p_staged_mode and _c5p_staged_action == action and _c5p_c3_identity(drone)

# Dock authority uses only custody/claim identities here, not route feasibility
# or worker enrollment, avoiding recursive motion authorization.
func c5p_staged_physical_cargo(drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_staged_mode or phase != &"c3_recovery" or not _c5p_c3_identity(drone) or drone.cargo_amount() != 5 or drone.cargo_item() != INGOT or not _live(_c3_transport):
		return false
	return drone.get_flight_state() in [PrototypeConstructionWorkerDrone.FlightState.STAGED_LOADED, PrototypeConstructionWorkerDrone.FlightState.STAGED_TO_STORAGE, PrototypeConstructionWorkerDrone.FlightState.STAGED_AT_STORAGE] and drone._staged_owner != null and drone._staged_owner.get_ref() == _c3_transport and drone._staged_token != null and drone._staged_token == _c3_transport._token and _c3_transport._ticket == _c3_ticket and _c3_transport._amount == 5 and _c3_transport._claimed_destination()

# Identity is independent of receiver capacity and electrical allocation.
func _c5p_loaded_receiver() -> bool:
	if not _c5p_loaded_mode or not _c3_configured or not _live(site) or site.job != _c1_job or site.target_definition != PRESS or not _live(buffer):
		return false
	if _c5p_loaded_registry == null or _c5p_loaded_staging == null or _c5p_loaded_port == null or _c5p_loaded_buffer == null or _c5p_loaded_escrow == null:
		return false
	var registry := _c5p_loaded_registry.get_ref() as BlueprintConstructionSiteStagingRegistry
	var staging := _c5p_loaded_staging.get_ref() as BlueprintConstructionMaterialStaging
	var port := _c5p_loaded_port.get_ref() as BlueprintConstructionStagingInputPort
	var escrow := _c5p_loaded_escrow.get_ref() as BlueprintConstructionMaterialEscrow
	if not _live(registry) or registry != _scope().get_node_or_null("StagingRegistry") or not _live(staging) or staging != _c3_staging or not _live(port) or port != _c3_port or not _live(escrow) or escrow != _c2_escrow or escrow != _scope().get_node_or_null("MaterialEscrow"):
		return false
	return _c5p_loaded_buffer.get_ref() == buffer and staging.get_staged_inventory() == buffer and port.get_bound_staging() == staging and port.global_position.is_finite() and site.global_position.is_finite() and port.global_position.is_equal_approx(site.global_position + Vector3.UP * 2.0) and registry.has_locked_pair(staging, port) and registry.matches_owned_inventory(site, buffer)

func _c5p_loaded_preflight(drone: PrototypeConstructionWorkerDrone) -> bool:
	return _c5p_loaded_mode and _c2_authorized() and _core() and _c5p_empty_lease(drone) and _c5p_loaded_receiver() and (_c5p_loaded_registry.get_ref() as BlueprintConstructionSiteStagingRegistry).can_receive_drone_delivery(site, buffer, INGOT, 5)

## A real cancellation queues the original site for deletion before our signal runs.
## Accept only that exact still-present terminal site, never a replacement or freed node.
func _c5p_loaded_terminal_site() -> bool:
	return is_instance_valid(site) and site.is_inside_tree() and site.get_parent() == _scope() and _c1_job != null and site.job == _c1_job and site.target_definition == PRESS and _c1_job.state == ConstructionJob.State.CANCELLED


func _c5p_loaded_identity(drone: PrototypeConstructionWorkerDrone, terminal: bool = false) -> bool:
	if not _c5p_loaded_mode or not _live(drone) or not ((_c5p_terminal_record_valid(drone) if _c5p_staged_mode else _c5p_loaded_terminal_site()) if terminal else _live(site)) or not drone._c5p_loaded_latched or not _c5p_empty_lease(drone, terminal) or not _c2_authorized() or _c2_lease != lease_id or drone._c5p_loaded_lease_id != lease_id or drone._cargo_job != _c1_job or drone._cargo_site == null or (not (terminal and _c5p_staged_mode) and drone._cargo_site.get_ref() != site) or drone._cargo_definition != PRESS:
		return false
	if drone._delivery_registry != _c5p_loaded_registry or drone._delivery_buffer != _c5p_loaded_buffer or drone._delivery_escrow != _c5p_loaded_escrow:
		return false
	if terminal:
		return _c1_job.state == ConstructionJob.State.CANCELLED and ((drone.cargo_amount() == 5 and drone.cargo_item() == INGOT) or (drone.cargo_amount() == 0 and drone._cargo_recovered))
	return drone.cargo_amount() == 5 and drone.cargo_item() == INGOT and drone._pickup_token == null and drone._return_token == null and _c2_supplier.reservation_count() == 0 and _c1_returns.reservation_count() == 0

func _c5p_loaded_ready(drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_loaded_identity(drone) or not _c5p_loaded_receiver() or not _core():
		c5p_loaded_diagnostic = &"invalid_custody_or_receiver"
		return false
	var status := c5p_power_snapshot()
	c5p_loaded_diagnostic = status.get("reason", &"invalid_authority")
	if not status.get("forecast_available", false):
		return false
	if not (_c5p_loaded_registry.get_ref() as BlueprintConstructionSiteStagingRegistry).can_receive_drone_delivery(site, buffer, INGOT, 5):
		c5p_loaded_diagnostic = &"receiver_wait"
		return false
	return true

func c5p_loaded_permitted(action: StringName, drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_loaded_mode or _c5p_loaded_action != action:
		return false
	if action == &"recover" or action == &"settle":
		return phase == &"c2_cancelled" and _c5p_loaded_identity(drone, true)
	if not _c5p_loaded_identity(drone) or not _c5p_loaded_receiver():
		return false
	match action:
		&"begin":
			return phase == &"c2_loaded" and _c5p_loaded_ready(drone)
		&"advance":
			return phase == &"c2_delivery" and _c5p_loaded_ready(drone)
		&"unload":
			return phase == &"c2_at_delivery" and _c5p_loaded_ready(drone)
		&"resume":
			return phase == &"c5p_loaded_parked" and _c5p_loaded_ready(drone)
		&"suspend":
			return phase in [&"c2_loaded", &"c2_delivery", &"c2_at_delivery"] and not _c5p_loaded_ready(drone)
		&"return":
			return phase == &"c5p_loaded_return"
	return false

func _c5p_loaded_suspend(drone: PrototypeConstructionWorkerDrone) -> bool:
	if not _c5p_loaded_identity(drone) or not _c5p_loaded_receiver():
		c5p_loaded_diagnostic = &"invalid_custody_or_receiver"
		return false
	_c5p_loaded_action = &"suspend"
	var suspended: bool = drone.c5p_begin_loaded_suspend(self)
	_c5p_loaded_action = &""
	if not suspended:
		c5p_loaded_diagnostic = &"berth_or_authority_invalid"
		return false
	phase = &"c5p_loaded_parked" if drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.C5P_LOADED_PARKED else &"c5p_loaded_return"
	return true

func _c5p_loaded_step(drone: PrototypeConstructionWorkerDrone, delta: float) -> StringName:
	if not _c5p_loaded_identity(drone) or not _c5p_loaded_receiver():
		c5p_loaded_diagnostic = &"invalid_custody_or_receiver"
		return &"rejected"
	if phase == &"c5p_loaded_return":
		_c5p_loaded_action = &"return"
		var moved: bool = drone.c5p_step_loaded_return(self, delta)
		_c5p_loaded_action = &""
		if not moved:
			c5p_loaded_diagnostic = &"berth_or_authority_invalid"
			return &"rejected"
		if drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.C5P_LOADED_PARKED:
			phase = &"c5p_loaded_parked"
		tick_count += 1
		return &"loaded_return"
	if phase == &"c5p_loaded_parked":
		if not drone._motion_mode_ready() or not drone.global_position.is_finite() or drone.global_position.distance_to(_c1_home) > 0.00001:
			c5p_loaded_diagnostic = &"berth_or_authority_invalid"
			return &"rejected"
		if not _c5p_loaded_ready(drone):
			tick_count += 1
			return &"loaded_wait"
		_c5p_loaded_action = &"resume"
		var resumed: bool = drone.c5p_resume_loaded(self)
		_c5p_loaded_action = &""
		if not resumed:
			return &"rejected"
		phase = &"c2_delivery"
		tick_count += 1
		return &"loaded_resume"
	if not _c5p_loaded_ready(drone):
		return &"loaded_suspended" if _c5p_loaded_suspend(drone) else &"rejected"
	return &"ready"

var _c5p_original_dock: WeakRef
var _c5p_original_supplier: WeakRef
var _c5p_original_contracts: WeakRef
var _c5p_pickup_action: StringName = &""
var c5p_empty_diagnostic: StringName = &""

func c5p_empty_mode() -> bool:
	return _c5p_empty_mode

func _c5p_empty_lease(drone: PrototypeConstructionWorkerDrone, terminal: bool = false) -> bool:
	if not _c5p_empty_mode or not _c1_owner() or not _live(drone) or drone != _scope().get_node_or_null("LogisticsDrone") or not drone._c5p_empty_latched or not drone._c5p_tick_owner_ready() or _c5p_original_contracts == null or _c1_job == null:
		return false
	var contracts := _c5p_original_contracts.get_ref() as SpecializedDroneRoleContractsE3d5c6f
	if not _live(contracts) or contracts != _scope().get_node_or_null("RoleContracts") or not contracts.c2_logistics_lease_matches(lease_id, _c1_job, drone, terminal):
		return false
	var proof: Dictionary = contracts._leases[lease_id]
	if terminal and _c5p_staged_mode and phase == &"c2_cancelled":
		return _c5p_terminal_record_valid(drone)
	return proof["site"].get_ref() == site and proof["buffer"].get_ref() == buffer and proof["definition"] == PRESS and (terminal and _c1_job.state == ConstructionJob.State.CANCELLED or not terminal and _live(site) and site.job == _c1_job and site.target_definition == PRESS and _c1_job.state == ConstructionJob.State.QUEUED)

func _c5p_empty_power() -> bool:
	var status := c5p_power_snapshot()
	c5p_empty_diagnostic = status.get("reason", &"invalid_authority")
	return bool(status.get("forecast_available", false))

# One synchronous controller operation; no caller-supplied power boolean.
func c5p_pickup_permitted(action: StringName, drone: PrototypeConstructionWorkerDrone, supplier: PrototypeDroneSupplierReservations, token: RefCounted = null, dock: PrototypeDroneStorageDock = null) -> bool:
	if not _c5p_empty_mode or _c5p_pickup_action != action or not _c5p_empty_lease(drone) or not _core() or not _c5p_empty_power() or _c5p_original_supplier == null or _c5p_original_dock == null:
		return false
	if not _live(supplier) or supplier != _c5p_original_supplier.get_ref() or supplier != _scope().get_node_or_null("SupplierReservations"):
		return false
	var original_dock := _c5p_original_dock.get_ref() as PrototypeDroneStorageDock
	if not _live(original_dock) or original_dock.get_parent() != storage or storage.get_node_or_null("InventoryComponent") != source:
		return false
	if action == &"reserve":
		return phase in [&"c1_ready", &"c5p_empty_parked"] and drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.IDLE and drone._finite_cargo_rearm_ready()
	if not supplier._claims.has(pickup_id):
		return false
	var claim: Dictionary = supplier._claims[pickup_id]
	if claim["drone"].get_ref() != drone or claim["site"].get_ref() != site or claim["job"] != _c1_job or claim["inventory"].get_ref() != source or claim["dock"].get_ref() != original_dock or claim["item"] != INGOT or int(claim["amount"]) != 5:
		return false
	if token != null and (token != claim["token"] or dock != original_dock):
		return false
	return (action == &"launch" and phase == &"c1_reserved") or (action == &"advance" and phase == &"c1_outbound") or (action == &"collect" and phase == &"c1_at_pickup")

func _c5p_empty_suspend() -> bool:
	var drone := _scope().get_node_or_null("LogisticsDrone") as PrototypeConstructionWorkerDrone
	if not _c5p_empty_lease(drone) or phase not in [&"c1_reserved", &"c1_outbound", &"c1_at_pickup"] or _c5p_empty_power():
		return false
	var supplier := _c5p_original_supplier.get_ref() as PrototypeDroneSupplierReservations
	if not _live(supplier):
		c5p_empty_diagnostic = &"claim_or_berth_invalid"
		return false
	_c5p_pickup_action = &"suspend"
	var suspended: bool = supplier.suspend_c5p_claim(pickup_id, drone, self)
	_c5p_pickup_action = &""
	if not suspended:
		c5p_empty_diagnostic = &"claim_or_berth_invalid"
		return false
	pickup_id = 0
	phase = &"c5p_empty_parked" if drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.C5P_EMPTY_PARKED else &"c5p_empty_return"
	return true

# Called only by the explicit C1 owner; one bounded movement per tick.
func _c5p_empty_step(delta: float) -> bool:
	var drone := _scope().get_node_or_null("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var terminal: bool = phase == &"c5p_empty_cancelled"
	if not _c5p_empty_lease(drone, terminal) or not is_finite(delta) or delta <= 0.0 or delta > 1.0:
		return false
	if drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.C5P_EMPTY_RETURN:
		_c5p_pickup_action = &"return"
		var moved: bool = drone.c5p_step_empty_return(self, delta, terminal)
		_c5p_pickup_action = &""
		if not moved:
			c5p_empty_diagnostic = &"berth_invalid"
			return false
		if not terminal and drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.C5P_EMPTY_PARKED:
			phase = &"c5p_empty_parked"
		tick_count += 1
		return true
	if drone.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.C5P_EMPTY_PARKED:
		return false
	if terminal:
		_c5p_pickup_action = &"finish"
		var settled: bool = drone.c5p_finish_empty_park(self, true)
		_c5p_pickup_action = &""
		if not settled:
			return false
		var coordinator := _scope().get_node_or_null("ReadinessCoordinator") as BlueprintConstructionReadinessCoordinator
		if _live(coordinator):
			coordinator.reconcile()
		phase = &"c1_complete"
		c5p_empty_diagnostic = &"cancelled"
		tick_count += 1
		return true
	if not _c5p_empty_power():
		tick_count += 1
		return true
	_c5p_pickup_action = &"finish"
	var rearmed: bool = drone.c5p_finish_empty_park(self, false)
	_c5p_pickup_action = &""
	if not rearmed:
		return false
	var supplier := _c5p_original_supplier.get_ref() as PrototypeDroneSupplierReservations
	if not _live(supplier):
		_c5p_pickup_action = &"restore"
		var restored: bool = drone.c5p_restore_empty_park(self)
		_c5p_pickup_action = &""
		c5p_empty_diagnostic = &"supplier_invalid" if restored else &"berth_invalid"
		return false
	_c5p_pickup_action = &"reserve"
	pickup_id = supplier.reserve(drone, site, INGOT, 5, 5)
	_c5p_pickup_action = &""
	if pickup_id <= 0:
		_c5p_pickup_action = &"restore"
		var restored: bool = drone.c5p_restore_empty_park(self)
		_c5p_pickup_action = &""
		if not restored:
			return false
		c5p_empty_diagnostic = &"stock_wait"
	else:
		phase = &"c1_reserved"
	tick_count += 1
	return true

var _c5p_power_authority: SpecializedDronePowerAuthorizationC5PB2A

func c5p_power_mode() -> bool:
	return _c5p_power_mode

func configure_c5p_power(pole: PrototypePowerStructure) -> bool:
	if not _c5p_power_mode or not _c5p_mode or not _c1_owner() or phase != &"c1_ready" or lease_id != 0 or _c5p_power_authority != null:
		return false
	for child: Node in _scope().get_children():
		if child is SpecializedDronePowerAuthorizationC5PB2A:
			return false
	_c5p_power_authority = SpecializedDronePowerAuthorizationC5PB2A.new()
	_scope().add_child(_c5p_power_authority)
	if not _c5p_power_authority.configure(self, pole, 7):
		_c5p_power_authority.free()
		return false
	return true

func c5p_power_snapshot() -> Dictionary:
	if not _c5p_power_mode or not _live(_c5p_power_authority):
		return {"reason": &"invalid_authority", "forecast_available": false, "actual_allocation_ready": false}
	return _c5p_power_authority.snapshot()

func c5p_automated_mode() -> bool:
	return _c5p_mode
const EXACT_SCOPE := "res://scenes/core/playable_specialized_drones_e3d5c6f.tscn"
const TICK_OWNER := &"e3d5c6f_single_tick_owner"
const INGOT := preload("res://data/items/test_ingot.tres")
const PRESS := preload("res://data/buildings/prototype_ammunition_press.tres")
var site: ConstructionSite
var storage: Node3D
var source: InventoryComponent
var buffer: InventoryComponent
var lease_id: int = 0
var pickup_id: int = 0
var receipt_id: int = 0
var phase: StringName = &"disabled"
var tick_count: int = 0

func _ready() -> void:
	set_process(false)
	set_physics_process(false)

func _live(node: Variant) -> bool:
	return is_instance_valid(node) and node is Node and node.is_inside_tree() and not node.is_queued_for_deletion()

func _scope() -> Node3D:
	return get_parent() as Node3D

func _core() -> bool:
	var scope := _scope()
	if not enable_b2_logistics or not _live(self) or not _live(scope) or scope.scene_file_path != EXACT_SCOPE:
		return false
	if scope.get_node_or_null("B2LogisticsController") != self:
		return false
	var b1 := scope.get_node_or_null("SingleTickController") as PlayableSpecializedDronesE3d5c6f
	var logistics := scope.get_node_or_null("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var builder := scope.get_node_or_null("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var contracts := scope.get_node_or_null("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	if not _live(b1) or b1.enable_b1_controller or b1.is_processing() or not _live(logistics) or not _live(builder) or logistics == builder:
		return false
	if not _live(contracts) or not contracts._scope_ok() or not _live(scope.get_node_or_null("MainHub")):
		return false
	if builder.enable_isolated_drone or builder.enable_isolated_cargo_pickup or builder.enable_isolated_cargo_delivery or builder.cargo_amount() != 0 or builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE:
		return false
	if not _live(scope.get_node_or_null("PriorityQueue")) or not _live(scope.get_node_or_null("StagingRegistry")) or not _live(scope.get_node_or_null("MaterialEscrow")) or not _live(scope.get_node_or_null("StorageDiscovery")) or not _live(scope.get_node_or_null("SupplierReservations")):
		return false
	if not _live(scope.get_node_or_null("WorkerScheduler")) or not _live(scope.get_node_or_null("ReadinessCoordinator")):
		return false
	if not _live(site) or site.get_parent() != scope or site.target_definition != PRESS or site.job == null or site.job.state != ConstructionJob.State.QUEUED:
		return false
	if not _live(storage) or storage.get_parent() != scope or not _live(source) or not _live(buffer):
		return false
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	var escrow := scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	var scheduler := scope.get_node("WorkerScheduler") as BlueprintConstructionSlotScheduler
	if queue.get_waiting_sites().size() != 1 or queue.peek_next() != site or not registry.matches_owned_inventory(site, buffer) or scheduler.get_active_count() != 0 or scheduler.has_drone_binding(logistics) or scheduler.has_drone_binding(builder):
		return false
	if site.job.get_progress() != 0.0 or site.job.get_wait_reasons().has(&"workers") == false:
		return false
	if escrow.held_count() > 1:
		return false
	var count: int = 0
	var suppliers: int = 0
	var discoveries: int = 0
	for node: Node in scope.get_children():
		if not _live(node):
			continue
		if node is SpecializedDroneLogisticsE3d5c6fB2:
			count += 1
		if node is PrototypeDroneSupplierReservations:
			suppliers += 1
		if node is PrototypeDroneStorageDiscovery:
			discoveries += 1
		if node is PrototypeDroneAutomaticDispatch or node is PrototypeConstructionDroneFleet or node is PrototypeConstructionDroneTickController:
			return false
	return count == 1 and suppliers == 1 and discoveries == 1 and not is_processing() and not is_physics_processing()

func configure_b2(original_site: ConstructionSite, original_storage: Node3D, original_staging: BlueprintConstructionMaterialStaging, original_port: BlueprintConstructionStagingInputPort, dock: PrototypeDroneStorageDock) -> bool:
	if not enable_b2_logistics or phase != &"disabled" or not _live(self) or (enable_c5p_building_power and not enable_c5p_automated_lifecycle) or (enable_c5p_empty_suspension and not (enable_c5p_building_power and enable_c5p_automated_lifecycle)) or (enable_c5p_loaded_suspension and not (enable_c5p_empty_suspension and enable_c5p_building_power and enable_c5p_automated_lifecycle)) or (enable_c5p_staged_custody and not (enable_c5p_loaded_suspension and enable_c5p_empty_suspension and enable_c5p_building_power and enable_c5p_automated_lifecycle)) or (enable_c5p_powered_handoff and not enable_c5p_staged_custody) or (enable_c5p_construction_power and not enable_c5p_powered_handoff) or (enable_c5p_construction_ticks and not enable_c5p_construction_power):
		return false
	var scope := _scope()
	if scope == null or scope.scene_file_path != EXACT_SCOPE or not _live(original_site) or original_site.get_parent() != scope or original_site.target_definition != PRESS or original_site.job.state != ConstructionJob.State.QUEUED:
		return false
	if not _live(original_storage) or original_storage.get_parent() != scope or not _live(original_staging) or not _live(original_port) or not _live(dock) or dock.get_parent() != original_storage:
		return false
	var original_source := original_storage.get_node_or_null("InventoryComponent") as InventoryComponent
	if not _live(original_source) or not original_source.enable_isolated_drone_claims or original_source.get_amount(INGOT) != 15:
		return false
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	var discovery := scope.get_node("StorageDiscovery") as PrototypeDroneStorageDiscovery
	var supplier := scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	if not _live(logistics) or logistics.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE or logistics.cargo_amount() != 0:
		return false
	if not registry.enable_isolated_site_registry or not registry.matches_owned_inventory(original_site, original_staging.get_staged_inventory()) or not queue.get_waiting_sites().has(original_site):
		return false
	if original_port.get_bound_staging() != original_staging or not original_staging.accepts_delivered_item(INGOT, 5):
		return false
	# These existing source services are default-OFF in the B1 scene.
	# Enable only after exact E3d5c6f scope and original site/stock/receiver
	# preflight; never require the F6 fixture to secretly enable them.
	if not _live(discovery) or not _live(supplier) or discovery.get_parent() != scope or supplier.get_parent() != scope:
		return false
	if discovery.enable_isolated_discovery or supplier.enable_isolated_reservations:
		return false # A caller must not preconfigure or replace these authorities.
	discovery.enable_isolated_discovery = true
	supplier.enable_isolated_reservations = true
	if not supplier.configure(discovery) or not discovery.register_dock(dock):
		return false
	site = original_site
	storage = original_storage
	source = original_source
	buffer = original_staging.get_staged_inventory()
	# Cargo permissions enabled only AFTER exact scope/material identity preflight.
	logistics.enable_isolated_drone = true
	_c5p_mode = enable_c5p_automated_lifecycle
	_c5p_power_mode = enable_c5p_building_power
	_c5p_empty_mode = enable_c5p_empty_suspension
	_c5p_loaded_mode = enable_c5p_loaded_suspension
	_c5p_staged_mode = enable_c5p_staged_custody
	_c5p_handoff_mode = enable_c5p_powered_handoff
	_c5p_construction_mode = enable_c5p_construction_power
	_c5p_construction_ticks = enable_c5p_construction_ticks
	if _c5p_staged_mode:
		_c5p_staged_site = weakref(original_site)
		_c5p_staged_site_id = original_site.get_instance_id()
	if _c5p_loaded_mode:
		_c5p_loaded_registry = weakref(registry)
		_c5p_loaded_staging = weakref(original_staging)
		_c5p_loaded_port = weakref(original_port)
		_c5p_loaded_buffer = weakref(buffer)
		_c5p_loaded_escrow = weakref(scope.get_node("MaterialEscrow"))
	if _c5p_empty_mode:
		_c5p_original_dock = weakref(dock)
		_c5p_original_supplier = weakref(supplier)
		_c5p_original_contracts = weakref(scope.get_node("RoleContracts"))
	logistics.enable_isolated_battery = not _c5p_mode
	logistics.enable_isolated_cargo_pickup = true
	logistics.enable_isolated_cargo_delivery = true
	if not (logistics.configure_c5p_automated(self) if _c5p_mode else logistics.configure_battery(40.0, 40.0, 1.0, 4.0)):
		logistics.enable_isolated_drone = false
		logistics.enable_isolated_battery = false
		logistics.enable_isolated_cargo_pickup = false
		logistics.enable_isolated_cargo_delivery = false
		return false
	phase = &"ready"
	return _core()

func start_b2() -> bool:
	if _c5p_mode or enable_c1_pre_pickup_cancel:
		return false
	if phase != &"ready" or not _core():
		return false
	var scope := _scope()
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var discovery := scope.get_node("StorageDiscovery") as PrototypeDroneStorageDiscovery
	var supplier := scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	var contracts := scope.get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	var forecast := discovery.find_pickup(logistics, site, INGOT, 5, 5, 2.0, true)
	if forecast.is_empty() or forecast.get("inventory") != source:
		return false
	# Retain the Stage A exact-site logistics lease before the material claim.
	lease_id = contracts.claim_logistics(site, logistics, queue, registry, buffer)
	if lease_id <= 0:
		return false
	pickup_id = supplier.reserve(logistics, site, INGOT, 5, 5)
	if pickup_id <= 0 or not supplier.begin_pickup(pickup_id, logistics, 2.0):
		return false # Fail closed, no early escrow or manufactured refund.
	phase = &"pickup"
	return true

func step_b2(delta: float) -> bool:
	if enable_c1_pre_pickup_cancel:
		return false
	if not is_finite(delta) or delta <= 0.0 or delta > 10.0 or not _core():
		return false
	var scope := _scope()
	if scope.has_meta(TICK_OWNER):
		var ref := scope.get_meta(TICK_OWNER) as WeakRef
		if ref == null or ref.get_ref() != self:
			return false
	else:
		scope.set_meta(TICK_OWNER, weakref(self))
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var supplier := scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	var escrow := scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	var contracts := scope.get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	match phase:
		&"pickup":
			if not supplier.advance_pickup(pickup_id, logistics, delta):
				return false
			if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.AT_PICKUP:
				if not supplier.collect_pickup(pickup_id, logistics):
					return false
				if source.get_amount(INGOT) != 10 or logistics.cargo_amount() != 5 or not logistics.begin_delivery(site, registry, escrow):
					return false
				phase = &"delivery"
		&"delivery":
			if not logistics.advance_delivery(delta):
				return false
			if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.AT_DELIVERY:
				if not logistics.unload_delivery():
					return false
				if logistics.cargo_amount() != 0 or buffer.get_amount(INGOT) != 5:
					return false
				var escrow_id: int = registry.reserve_for_site(site, escrow)
				if escrow_id <= 0 or not escrow.matches_site_source_bill(site, buffer):
					return false
				receipt_id = contracts.seal_handoff(lease_id, escrow)
				if receipt_id != lease_id or not contracts.receipt_valid(receipt_id):
					return false
				if not logistics.begin_specialized_logistics_return(contracts, receipt_id, escrow):
					return false
				phase = &"return"
		&"return":
			if not contracts.receipt_valid(receipt_id) or not logistics.advance_flight(delta):
				return false
			if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
				if not logistics.finish_specialized_logistics_return(contracts, receipt_id, escrow):
					return false
				phase = &"delivered"
		_:
			return false
	tick_count += 1
	return true

func b2_completed() -> bool:
	if phase != &"delivered" or not _core():
		return false
	var scope := _scope()
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var escrow := scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	var contracts := scope.get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	var original_id: int = escrow.reservation_for(site)
	return original_id > 0 and contracts.receipt_valid(receipt_id) and contracts.lease_count() == 1 and escrow.held_materials(original_id) == {INGOT: 5} and source.get_amount(INGOT) == 10 and buffer.get_total_amount() == 0 and logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED and logistics.cargo_amount() == 0 and not logistics.grants_worker_readiness() and site.job.state == ConstructionJob.State.QUEUED and site.job.get_progress() == 0.0


# B3: single-owner *transfer*, not another active tick driver. The B2
# controller remains frozen at delivered; only this exact new controller
# can inherit the same scene's already-owned step token.
func transfer_tick_owner_to_builder(builder_controller: Node) -> bool:
	if not b2_completed() or not _live(builder_controller) or builder_controller.get_parent() != _scope():
		return false
	if builder_controller.name != "B3BuilderController" or _scope().get_node_or_null("B3BuilderController") != builder_controller:
		return false
	if not builder_controller is SpecializedDroneBuilderE3d5c6fB3:
		return false
	var scope := _scope()
	if not scope.has_meta(TICK_OWNER):
		return false
	var current := scope.get_meta(TICK_OWNER) as WeakRef
	if current == null or current.get_ref() != self:
		return false
	scope.set_meta(TICK_OWNER, weakref(builder_controller))
	return true

# C1 opt-in: isolated pre-collection lifecycle, using the same B2 owner.
# The normal B2 successful delivery path remains unchanged when disabled.
@export var enable_c1_pre_pickup_cancel: bool = false
var _c1_job: ConstructionJob
var _c1_returns: PrototypeDroneReturnReservations
var _c1_charging: PrototypeDroneHubCharging
var _c1_home: Vector3

func _c1_owner() -> bool:
	var scope := _scope()
	if not enable_c1_pre_pickup_cancel or not _live(scope) or scope.scene_file_path != EXACT_SCOPE or scope.get_node_or_null("B2LogisticsController") != self:
		return false
	if is_processing() or is_physics_processing() or not scope.has_meta(TICK_OWNER):
		return false
	var token := scope.get_meta(TICK_OWNER) as WeakRef
	return token != null and token.get_ref() == self

func configure_c1() -> bool:
	if not enable_c1_pre_pickup_cancel or phase != &"ready" or _c1_job != null or not _core():
		return false
	var scope := _scope()
	if scope.has_meta(TICK_OWNER):
		return false
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var hub := scope.get_node("MainHub") as PrototypePowerStructure
	var network := scope.get_node("PowerNetwork") as ConstructionPowerCoverageNetwork
	var power := scope.get_node("PowerAllocator") as PrototypeConstructionPowerAllocator
	var coordinator := scope.get_node("ReadinessCoordinator") as BlueprintConstructionReadinessCoordinator
	var scheduler := scope.get_node("WorkerScheduler") as BlueprintConstructionSlotScheduler
	var escrow := scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	var registry := scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	var discovery := scope.get_node("StorageDiscovery") as PrototypeDroneStorageDiscovery
	if not _live(hub) or not _live(network) or not _live(power) or not _live(hub.get_power_node()):
		return false
	if not logistics.global_position.is_equal_approx(hub.global_position + Vector3(-0.65, 2, 0)):
		return false
	for child: Node in scope.get_children():
		if child is PrototypeDroneReturnReservations or child is PrototypeDroneHubCharging:
			return false
	if not network.register_node(hub.get_power_node()) or not power.configure(network):
		return false
	if not coordinator.configure(queue, scheduler, escrow, power, scope.get_node("StarterInventory") as InventoryComponent, 1):
		return false
	coordinator.enable_isolated_owned_staging = true
	if not coordinator.configure_owned_staging(registry):
		return false
	_c1_returns = PrototypeDroneReturnReservations.new()
	_c1_returns.enable_isolated_reservations = true
	scope.add_child(_c1_returns)
	if not _c1_returns.configure(discovery):
		return false
	_c1_charging = PrototypeDroneHubCharging.new()
	_c1_charging.enable_isolated_charging = not _c5p_mode
	_c1_charging.enable_specialized_c1_dock = true
	scope.add_child(_c1_charging)
	logistics.enable_isolated_finite_charging = not _c5p_mode
	logistics.enable_isolated_cargo_reuse = true
	logistics.enable_isolated_pre_pickup_rearm = true
	if not (_c1_charging.configure_c5p_dock(hub, power, self) if _c5p_mode else _c1_charging.configure(hub, power)) or not _c1_charging.register_drone(logistics):
		return false
	_c1_home = logistics.global_position
	_c1_job = site.job
	scope.set_meta(TICK_OWNER, weakref(self))
	_c1_job.job_cancelled.connect(_c1_on_cancelled)
	phase = &"c1_ready"
	return true

func c1_reserve() -> bool:
	if not _c1_owner() or phase != &"c1_ready" or not _core() or site.job != _c1_job or lease_id != 0:
		return false
	if _c5p_empty_mode and not _c5p_empty_power():
		return false
	var scope := _scope()
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var contracts := scope.get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	var supplier := scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	if _c5p_empty_mode:
		if not _live(supplier) or supplier != _c5p_original_supplier.get_ref() or not _live(supplier._service()):
			c5p_empty_diagnostic = &"supplier_invalid"
			return false
		var forecast := supplier._service().find_pickup(logistics, site, INGOT, 5, 5, 2.0, true)
		if forecast.is_empty() or forecast.get("dock") != _c5p_original_dock.get_ref() or forecast.get("inventory") != source:
			c5p_empty_diagnostic = &"stock_wait"
			return false
	lease_id = contracts.claim_logistics(site, logistics, scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue, scope.get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry, buffer)
	if lease_id <= 0:
		return false
	_c5p_pickup_action = &"reserve" if _c5p_empty_mode else &""
	pickup_id = supplier.reserve(logistics, site, INGOT, 5, 5)
	_c5p_pickup_action = &""
	if pickup_id <= 0:
		contracts.revoke(lease_id)
		return false
	phase = &"c1_reserved"
	return true

func c1_launch() -> bool:
	if not _c1_owner() or phase != &"c1_reserved" or not _core() or site.job != _c1_job:
		return false
	var scope := _scope()
	var supplier := scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	if _c5p_empty_mode and not _c5p_empty_power():
		_c5p_empty_suspend()
		return false
	_c5p_pickup_action = &"launch" if _c5p_empty_mode else &""
	var launched: bool = supplier.begin_pickup(pickup_id, logistics, 2.0)
	_c5p_pickup_action = &""
	if not launched:
		return false
	phase = &"c1_outbound"
	return true

func cancel_c1(original_site: ConstructionSite, drone: PrototypeConstructionWorkerDrone, original_lease: int) -> bool:
	if not _c1_owner() or phase not in [&"c1_ready", &"c1_reserved", &"c1_outbound", &"c1_at_pickup", &"c5p_empty_return", &"c5p_empty_parked"] or not _core():
		return false
	if original_site != site or site.job != _c1_job or drone != _scope().get_node("LogisticsDrone") or original_lease != lease_id or drone.cargo_amount() != 0:
		return false
	return _c1_job.cancel()

# The original supplier's cancellation signal releases its exact token.
# Signal ordering is irrelevant: the next explicit tick checks settlement.
func _c1_on_cancelled() -> void:
	if not _c1_owner() or _c1_job == null or _c1_job.state != ConstructionJob.State.CANCELLED or phase not in [&"c1_ready", &"c1_reserved", &"c1_outbound", &"c1_at_pickup", &"c5p_empty_return", &"c5p_empty_parked"]:
		return
	var suspended: bool = _c5p_empty_mode and phase in [&"c5p_empty_return", &"c5p_empty_parked"]
	if lease_id > 0:
		(_scope().get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f).revoke(lease_id)
	phase = &"c5p_empty_cancelled" if suspended else &"c1_cancelled"

func step_c1(delta: float) -> bool:
	if not _c1_owner() or not is_finite(delta) or delta <= 0.0 or delta > 1.0:
		return false
	if _c5p_empty_mode:
		if phase in [&"c5p_empty_return", &"c5p_empty_parked", &"c5p_empty_cancelled"]:
			return _c5p_empty_step(delta)
		if phase in [&"c1_reserved", &"c1_outbound", &"c1_at_pickup"] and not _c5p_empty_power():
			return _c5p_empty_suspend()
	var scope := _scope()
	var logistics := scope.get_node("LogisticsDrone") as PrototypeConstructionWorkerDrone
	var builder := scope.get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var supplier := scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	var coordinator := scope.get_node("ReadinessCoordinator") as BlueprintConstructionReadinessCoordinator
	var scheduler := scope.get_node("WorkerScheduler") as BlueprintConstructionSlotScheduler
	var escrow := scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	var queue := scope.get_node("PriorityQueue") as BlueprintConstructionPriorityQueue
	if not _live(logistics) or not _live(builder) or not _live(supplier) or not _live(coordinator) or not _live(scheduler) or not _live(escrow) or not _live(queue) or not _live(_c1_returns) or not _live(_c1_charging):
		return false
	if builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE or builder.cargo_amount() != 0 or logistics.cargo_amount() != 0 or not _live(source) or (not _c5p_empty_mode and source.get_amount(INGOT) != 15) or not _live(buffer) or buffer.get_total_amount() != 0 or escrow.held_count() != 0:
		return false
	if phase == &"c1_outbound":
		if not _core():
			if _c5p_empty_mode:
				c5p_empty_diagnostic = &"claim_or_source_invalid"
			return false
		_c5p_pickup_action = &"advance" if _c5p_empty_mode else &""
		var advanced: bool = supplier.advance_pickup(pickup_id, logistics, delta)
		_c5p_pickup_action = &""
		if not advanced:
			if _c5p_empty_mode:
				c5p_empty_diagnostic = &"claim_or_source_invalid"
			return false
		if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.AT_PICKUP:
			phase = &"c1_at_pickup" # No collection in this isolated gate.
	elif phase == &"c1_cancelled":
		if _c1_job.state != ConstructionJob.State.CANCELLED or supplier.reservation_count() != 0 or source.get_reserved_amount(INGOT) != 0 or _c1_returns.reservation_count() != 0:
			return false
		coordinator.reconcile()
		if not queue.get_waiting_sites().is_empty() or scheduler.get_active_count() != 0 or scheduler.has_drone_binding(logistics) or scheduler.has_drone_binding(builder):
			return false
		match logistics.get_flight_state():
			PrototypeConstructionWorkerDrone.FlightState.RETURNING:
				if not logistics.advance_flight(delta):
					return false
			PrototypeConstructionWorkerDrone.FlightState.DOCKED:
				if not logistics.global_position.is_equal_approx(_c1_home):
					return false
				if not _c5p_mode and logistics.battery_units() + 0.00001 < logistics.battery_capacity():
					_c1_charging.advance_charging(delta)
				elif logistics.release_docked_cargo_assignment(supplier, _c1_returns, coordinator, escrow, scheduler):
					phase = &"c1_complete"
				else:
					return false
			PrototypeConstructionWorkerDrone.FlightState.IDLE:
				# No launch occurred; no flight assignment exists to rearm.
				if not logistics.global_position.is_equal_approx(_c1_home) or not logistics._finite_cargo_rearm_ready():
					return false
				phase = &"c1_complete"
			_:
				return false
	else:
		return false
	tick_count += 1
	return true

# C2 is an additional opt-in on the original C1/B2 tick owner.
@export var enable_c2_loaded_cancel: bool = false
var _c2_configured: bool = false
var _c2_docks: Array[WeakRef] = []
var _c2_drone: WeakRef
var _c2_lease: int = 0
var _c2_contracts: SpecializedDroneRoleContractsE3d5c6f
var _c2_supplier: PrototypeDroneSupplierReservations
var _c2_discovery: PrototypeDroneStorageDiscovery
var _c2_coordinator: BlueprintConstructionReadinessCoordinator
var _c2_scheduler: BlueprintConstructionSlotScheduler
var _c2_escrow: BlueprintConstructionMaterialEscrow

func configure_c2() -> bool:
	if not enable_c2_loaded_cancel or not _c1_owner() or phase != &"c1_ready" or _c2_configured or not _core():
		return false
	var scope := _scope()
	_c2_drone = weakref(scope.get_node("LogisticsDrone"))
	_c2_contracts = scope.get_node("RoleContracts") as SpecializedDroneRoleContractsE3d5c6f
	_c2_supplier = scope.get_node("SupplierReservations") as PrototypeDroneSupplierReservations
	_c2_discovery = scope.get_node("StorageDiscovery") as PrototypeDroneStorageDiscovery
	_c2_coordinator = scope.get_node("ReadinessCoordinator") as BlueprintConstructionReadinessCoordinator
	_c2_scheduler = scope.get_node("WorkerScheduler") as BlueprintConstructionSlotScheduler
	_c2_escrow = scope.get_node("MaterialEscrow") as BlueprintConstructionMaterialEscrow
	if not _live(_c1_returns) or not _live(_c1_charging) or not _live(_c2_discovery):
		return false
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	# Original dock already registered by B2. Resolve the actual registered
	# entry, not an arbitrary caller inventory or coordinate.
	for candidate: Dictionary in _c2_discovery._entries_for(drone, INGOT, 5):
		if candidate["storage"] == storage and candidate["inventory"] == source:
			_c2_docks.append(weakref(candidate["dock"]))
	if _c2_docks.size() != 1:
		return false
	source.enable_isolated_drone_return_claims = true
	drone.enable_isolated_cargo_recovery = true
	_c1_returns.enable_isolated_cargo_recovery = true
	_c2_configured = true
	_c1_job.job_cancelled.connect(_c2_on_cancelled)
	return true

func _c2_authorized() -> bool:
	if not enable_c2_loaded_cancel or not _c2_configured or not enable_b2_logistics or not _c1_owner() or _c2_drone == null:
		return false
	var scope := _scope()
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	var builder := scope.get_node_or_null("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var b1 := scope.get_node_or_null("SingleTickController") as PlayableSpecializedDronesE3d5c6f
	if not _live(drone) or drone != scope.get_node_or_null("LogisticsDrone") or drone.get_parent() != scope or not _live(builder) or builder == drone:
		return false
	if not _live(b1) or b1.enable_b1_controller or b1.is_processing() or b1.is_physics_processing():
		return false
	if builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE or builder.cargo_amount() != 0 or builder.enable_isolated_drone or builder.enable_isolated_cargo_pickup:
		return false
	for service: Variant in [_c2_contracts, _c2_supplier, _c2_discovery, _c2_coordinator, _c2_scheduler, _c2_escrow, _c1_returns, _c1_charging]:
		if not _live(service) or service.get_parent() != scope:
			return false
	if _c2_contracts != scope.get_node_or_null("RoleContracts") or _c2_supplier != scope.get_node_or_null("SupplierReservations") or _c2_discovery != scope.get_node_or_null("StorageDiscovery") or _c2_coordinator != scope.get_node_or_null("ReadinessCoordinator") or _c2_scheduler != scope.get_node_or_null("WorkerScheduler") or _c2_escrow != scope.get_node_or_null("MaterialEscrow"):
		return false
	if _c2_supplier._service() != _c2_discovery or _c1_returns._service() != _c2_discovery or not _c2_coordinator.matches_tick_services(_c2_scheduler, _c2_escrow):
		return false
	if not _live(source) or not _live(buffer) or buffer.get_total_amount() != 0 or _c2_escrow.held_count() != 0 or receipt_id != 0:
		return false
	if _c2_scheduler.get_active_count() != 0 or _c2_scheduler.has_drone_binding(drone) or _c2_scheduler.has_drone_binding(builder) or drone.grants_worker_readiness():
		return false
	var controllers: int = 0
	var returns: int = 0
	var chargers: int = 0
	for child: Node in scope.get_children():
		if not _live(child):
			continue
		if child is SpecializedDroneLogisticsE3d5c6fB2:
			controllers += 1
		if child is PrototypeDroneReturnReservations:
			returns += 1
		if child is PrototypeDroneHubCharging:
			chargers += 1
		if child is PrototypeDroneAutomaticDispatch or child is PrototypeConstructionDroneFleet or child is PrototypeConstructionDroneTickController:
			return false
	return controllers == 1 and returns == 1 and chargers == 1

# Alternate return docks are admitted by existing discovery validation.
# Never enable their pickup permissions or touch their physical stock.
func c2_register_return_dock(dock: PrototypeDroneStorageDock) -> bool:
	if not _c2_authorized() or phase not in [&"c1_ready", &"c2_loaded", &"c2_delivery", &"c2_at_delivery", &"c2_cancelled"] or not _live(dock):
		return false
	if dock.allow_pickup:
		return false # C2 alternate is a return-only dock.
	for ref: WeakRef in _c2_docks:
		if ref.get_ref() == dock:
			return false
	if not _c2_discovery.register_dock(dock):
		return false
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	for candidate: Dictionary in _c2_discovery._entries_for(drone, INGOT, 5):
		if candidate["dock"] == dock:
			var inventory: InventoryComponent = candidate["inventory"]
			inventory.enable_isolated_drone_return_claims = true
			_c2_docks.append(weakref(dock))
			return true
	return false

func c2_collect() -> bool:
	if not _c2_authorized() or phase != &"c1_at_pickup" or not _core() or site.job != _c1_job or lease_id <= 0:
		return false
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if _c5p_empty_mode and not _c5p_empty_power():
		_c5p_empty_suspend()
		return false
	if _c5p_loaded_mode and not _c5p_loaded_preflight(drone):
		c5p_loaded_diagnostic = &"receiver_preflight_failed"
		return false
	var stock_before: int = source.get_amount(INGOT)
	if (not _c5p_empty_mode and stock_before != 15) or drone.cargo_amount() != 0 or not _c2_contracts.c2_logistics_lease_matches(lease_id, _c1_job, drone, false):
		return false
	_c5p_pickup_action = &"collect" if _c5p_empty_mode else &""
	var collected: bool = _c2_supplier.collect_pickup(pickup_id, drone)
	_c5p_pickup_action = &""
	if not collected:
		return false
	_c2_lease = lease_id
	phase = &"c2_loaded"
	return source.get_amount(INGOT) == (stock_before - 5 if _c5p_empty_mode else 10) and drone.cargo_amount() == 5 and drone.cargo_item() == INGOT and _c2_supplier.reservation_count() == 0

func c2_begin_delivery() -> bool:
	if not _c2_authorized() or phase != &"c2_loaded" or not _core() or site.job != _c1_job:
		return false
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if not _c2_contracts.c2_logistics_lease_matches(_c2_lease, _c1_job, drone, false):
		return false
	if _c5p_loaded_mode and not _c5p_loaded_ready(drone):
		_c5p_loaded_suspend(drone)
		return false
	_c5p_loaded_action = &"begin" if _c5p_loaded_mode else &""
	var begun: bool = drone.begin_delivery(site, _scope().get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry, _c2_escrow)
	_c5p_loaded_action = &""
	if not begun:
		return false
	phase = &"c2_delivery"
	return true

func cancel_c2(original_site: ConstructionSite, drone: PrototypeConstructionWorkerDrone, original_lease: int) -> bool:
	if _c5p_loaded_mode and not _c5p_loaded_identity(drone):
		return false
	if not _c2_authorized() or phase not in (LOADED_PHASES if _c5p_loaded_mode else [&"c2_loaded", &"c2_delivery", &"c2_at_delivery"]) or not _core():
		return false
	if original_site != site or site.job != _c1_job or drone != _c2_drone.get_ref() or original_lease != _c2_lease or drone.cargo_amount() != 5 or drone.cargo_item() != INGOT:
		return false
	if not _c2_contracts.c2_logistics_lease_matches(_c2_lease, _c1_job, drone, false):
		return false
	return _c1_job.cancel()

func _c2_on_cancelled() -> void:
	if not _c2_authorized() or _c1_job == null or _c1_job.state != ConstructionJob.State.CANCELLED or phase not in (LOADED_PHASES if _c5p_loaded_mode else [&"c2_loaded", &"c2_delivery", &"c2_at_delivery"]):
		return
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if drone.cargo_amount() != 5 or drone.cargo_item() != INGOT or not _c2_contracts.c2_logistics_lease_matches(_c2_lease, _c1_job, drone, false):
		return
	if _c5p_loaded_mode:
		if not _c5p_loaded_terminal_site() or drone._c5p_loaded_lease_id != _c2_lease or drone._cargo_job != _c1_job or drone._cargo_site == null or drone._cargo_site.get_ref() != site or drone._cargo_definition != PRESS:
			c5p_loaded_diagnostic = &"invalid_terminal_proof"
			return
	if _c5p_staged_mode and not _c5p_record_terminal(drone):
		c5p_loaded_diagnostic = &"invalid_terminal_proof"
		return
	if _c2_contracts.revoke(_c2_lease):
		phase = &"c2_cancelled"

# Return status is explicit: a valid blocked recovery is not an authority
# failure. Exactly one physical service advance per bounded owner tick.
func step_c2(delta: float) -> StringName:
	if not _c2_authorized() or not is_finite(delta) or delta <= 0.0 or delta > 1.0:
		if _c5p_loaded_mode and phase in LOADED_PHASES:
			c5p_loaded_diagnostic = &"invalid_custody_or_authority"
		return &"rejected"
	var drone := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if _c5p_loaded_mode and phase in LOADED_PHASES:
		var outcome := _c5p_loaded_step(drone, delta)
		if outcome != &"ready":
			return outcome
	if phase == &"c2_delivery":
		if not _core() or not _c2_contracts.c2_logistics_lease_matches(_c2_lease, _c1_job, drone, false):
			return &"rejected"
		_c5p_loaded_action = &"advance" if _c5p_loaded_mode else &""
		var advanced_delivery: bool = drone.advance_delivery(delta)
		_c5p_loaded_action = &""
		if not advanced_delivery:
			if _c5p_loaded_mode:
				if drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.CARGO_HELD:
					phase = &"c2_loaded"
				c5p_loaded_diagnostic = &"delivery_rejected"
			return &"rejected"
		if drone.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.AT_DELIVERY:
			phase = &"c2_at_delivery" # Never unload in C2.
		tick_count += 1
		return &"delivery"
	if phase != &"c2_cancelled" or _c1_job.state != ConstructionJob.State.CANCELLED or not _c2_contracts.c2_logistics_lease_matches(_c2_lease, _c1_job, drone, true):
		return &"rejected"
	if _c5p_loaded_mode and not _c5p_loaded_identity(drone, true):
		c5p_loaded_diagnostic = &"invalid_terminal_proof"
		return &"rejected"
	if _c2_supplier.reservation_count() != 0 or source.get_reserved_amount(INGOT) != 0:
		return &"rejected"
	_c2_coordinator.reconcile()
	if not (_scope().get_node("PriorityQueue") as BlueprintConstructionPriorityQueue).get_waiting_sites().is_empty():
		return &"rejected"
	var state: int = drone.get_flight_state()
	if state == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
		if drone.cargo_amount() != 0 or _c1_returns.reservation_count() != 0 or not drone.global_position.is_equal_approx(_c1_home):
			return &"rejected"
		tick_count += 1
		if not _c5p_mode and drone.battery_units() + 0.00001 < drone.battery_capacity():
			return &"charging" if _c1_charging.advance_charging(delta) > 0.0 else &"charging_wait"
		_c5p_loaded_action = &"settle" if _c5p_loaded_mode else &""
		var settled: bool = drone.release_docked_cargo_assignment(_c2_supplier, _c1_returns, _c2_coordinator, _c2_escrow, _c2_scheduler)
		_c5p_loaded_action = &""
		if not settled:
			return &"rejected"
		phase = &"c2_complete"
		return &"complete"
	if state == PrototypeConstructionWorkerDrone.FlightState.RECOVERY_HOME:
		if drone.cargo_amount() != 0 or _c1_returns.reservation_count() != 0:
			return &"rejected"
	elif drone.cargo_amount() != 5 or drone.cargo_item() != INGOT:
		return &"rejected"
	# The discovery service may only select originally admitted C2 docks.
	for candidate: Dictionary in _c2_discovery._entries_for(drone, INGOT, 5):
		var admitted: bool = false
		for ref: WeakRef in _c2_docks:
			if ref.get_ref() == candidate["dock"]:
				admitted = true
				break
		if not admitted:
			return &"rejected"
	tick_count += 1
	_c5p_loaded_action = &"recover" if _c5p_loaded_mode else &""
	if _c5p_loaded_mode and drone.get_flight_state() in [PrototypeConstructionWorkerDrone.FlightState.C5P_LOADED_RETURN, PrototypeConstructionWorkerDrone.FlightState.C5P_LOADED_PARKED]:
		var converted: bool = drone.c5p_cancel_loaded_suspend(self)
		_c5p_loaded_action = &""
		return &"recovery" if converted else &"rejected"
	var advanced: bool = _c1_returns.advance_cancelled_recovery(drone, delta)
	_c5p_loaded_action = &""
	if not advanced:
		return &"recovery_wait"
	return &"recovery"

# C3 retains C1/B2 single tick ownership; the existing staged transport is
# a subordinate service, not a dispatcher or independent simulation loop.
@export var enable_c3_staging_recovery: bool = false
var _c3_audit: PrototypeCancelledSiteCustodyAudit
var _c3_transport: PrototypeCancelledSiteRecoveryTransport
var _c3_ticket: int = 0
var _c3_escrow_id: int = 0
var _c3_staging: BlueprintConstructionMaterialStaging
var _c3_port: BlueprintConstructionStagingInputPort
var _c3_configured: bool = false
var _c3_empty_started: bool = false

func _c3_owner() -> bool:
	if not enable_c3_staging_recovery or not _c2_configured or not enable_c2_loaded_cancel or not _c1_owner() or not enable_b2_logistics or _c2_drone == null:
		return false
	var scope := _scope()
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	var builder := scope.get_node_or_null("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var b1 := scope.get_node_or_null("SingleTickController") as PlayableSpecializedDronesE3d5c6f
	if not _live(logistics) or logistics != scope.get_node_or_null("LogisticsDrone") or not _live(builder) or builder.enable_isolated_drone or builder.enable_isolated_cargo_pickup or builder.cargo_amount() != 0:
		return false
	if builder.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE and not _c4b_retired_builder_matches(builder):
		return false
	if not _live(b1) or b1.enable_b1_controller or b1.is_processing() or b1.is_physics_processing():
		return false
	for service: Variant in [_c2_contracts, _c2_supplier, _c2_discovery, _c2_coordinator, _c2_scheduler, _c2_escrow, _c1_returns, _c1_charging]:
		if not _live(service) or service.get_parent() != scope:
			return false
	if _c2_contracts != scope.get_node_or_null("RoleContracts") or _c2_supplier != scope.get_node_or_null("SupplierReservations") or _c2_discovery != scope.get_node_or_null("StorageDiscovery") or _c2_coordinator != scope.get_node_or_null("ReadinessCoordinator") or _c2_scheduler != scope.get_node_or_null("WorkerScheduler") or _c2_escrow != scope.get_node_or_null("MaterialEscrow"):
		return false
	if _c2_supplier._service() != _c2_discovery or _c1_returns._service() != _c2_discovery or not _c2_coordinator.matches_tick_services(_c2_scheduler, _c2_escrow):
		return false
	if _c2_scheduler.get_active_count() != 0 or _c2_scheduler.has_drone_binding(logistics) or _c2_scheduler.has_drone_binding(builder) or logistics.grants_worker_readiness():
		return false
	for child: Node in scope.get_children():
		if not _live(child):
			continue
		if child is PrototypeDroneAutomaticDispatch or child is PrototypeConstructionDroneFleet or child is PrototypeConstructionDroneTickController:
			return false
		if child is SpecializedDroneLogisticsE3d5c6fB2 and child != self:
			return false
		if child is PrototypeCancelledSiteCustodyAudit and child != _c3_audit:
			return false
		if child is PrototypeCancelledSiteRecoveryTransport and child != _c3_transport:
			return false
	return true

func c3_audit_authorized(audit: PrototypeCancelledSiteCustodyAudit) -> bool:
	return _c3_owner() and _live(audit) and audit == _c3_audit and audit.get_parent() == _scope()

func c3_transport_authorized(transport: PrototypeCancelledSiteRecoveryTransport, audit: PrototypeCancelledSiteCustodyAudit) -> bool:
	return _c3_owner() and c3_audit_authorized(audit) and _live(transport) and transport == _c3_transport and transport.get_parent() == _scope()

func c3_dock_admitted(dock: PrototypeDroneStorageDock) -> bool:
	if not _c3_owner() or not _live(dock):
		return false
	for ref: WeakRef in _c2_docks:
		if ref.get_ref() == dock:
			return true
	return false

func configure_c3(staging: BlueprintConstructionMaterialStaging, port: BlueprintConstructionStagingInputPort) -> bool:
	if not _c3_owner() or _c3_configured or phase != &"c1_ready" or not _core() or not _live(staging) or not _live(port):
		return false
	if staging.get_staged_inventory() != buffer or port.get_bound_staging() != staging or not port.global_position.is_equal_approx(site.global_position + Vector3.UP * 2.0):
		return false
	var registry := _scope().get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	if not registry.has_locked_pair(staging, port) or not _live(port.get_parent()) or port.get_parent().get_parent() != _scope():
		return false
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	logistics.enable_isolated_post_delivery_rearm = true
	logistics.enable_isolated_cancelled_staging_flight = true
	_c3_staging = staging
	_c3_port = port
	_c3_audit = PrototypeCancelledSiteCustodyAudit.new()
	_c3_audit.enable_isolated_custody_audit = true
	_c3_audit.enable_isolated_stage_b_source_access = true
	_c3_audit.enable_specialized_c3 = true
	_scope().add_child(_c3_audit)
	if not _c3_audit.configure(registry, _c2_escrow):
		return false
	_c3_transport = PrototypeCancelledSiteRecoveryTransport.new()
	_c3_transport.enable_isolated_physical_recovery = true
	_c3_transport.enable_specialized_c3 = true
	_scope().add_child(_c3_transport)
	if not _c3_transport.configure_specialized(self, _c3_audit):
		return false
	_c3_configured = true
	_c1_job.job_cancelled.connect(_c3_on_cancelled)
	return true

func c3_unload() -> bool:
	if not _c3_owner() or not _c3_configured or phase != &"c2_at_delivery" or not _core():
		return false
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if not _c2_contracts.c3_logistics_lease_matches(_c2_lease, _c1_job, logistics, false):
		return false
	if _c5p_loaded_mode and not _c5p_loaded_ready(logistics):
		_c5p_loaded_suspend(logistics)
		return false
	_c5p_loaded_action = &"unload" if _c5p_loaded_mode else &""
	var unloaded: bool = logistics.unload_delivery()
	_c5p_loaded_action = &""
	if not unloaded:
		if _c5p_loaded_mode:
			if logistics.cargo_amount() != 5 or buffer.get_total_amount() != 0:
				phase = &"c5p_loaded_quarantine"
				c5p_loaded_diagnostic = &"split_custody"
			elif logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.CARGO_HELD:
				phase = &"c2_loaded"
			elif logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DELIVERY_OUTBOUND:
				phase = &"c2_delivery"
		return false
	phase = &"c3_staged"
	var exact: bool = logistics.cargo_amount() == 0 and buffer.get_amount(INGOT) == 5 and buffer.get_total_amount() == 5
	if _c5p_staged_mode and (not exact or not _c5p_c3_identity(logistics)):
		phase = &"c5p_loaded_quarantine"
		c5p_staged_diagnostic = &"invalid_post_unload_custody"
		return false
	return exact

func c3_reserve_escrow() -> bool:
	if _c5p_staged_mode:
		if _c5p_staged_action != &"" or phase != &"c3_staged" or not _c5p_c3_identity(_c2_drone.get_ref() as PrototypeConstructionWorkerDrone) or _c3_escrow_id != 0 or receipt_id != 0:
			return false
		_c5p_staged_action = &"seal"
	var result: bool = _c3_reserve_escrow_impl()
	_c5p_staged_action = &""
	return result

func _c3_reserve_escrow_impl() -> bool:
	if _c5p_staged_mode and _c5p_staged_action != &"seal":
		return false
	if not _c3_owner() or phase != &"c3_staged" or not _core() or buffer.get_total_amount() != 5 or buffer.get_amount(INGOT) != 5:
		return false
	var registry := _scope().get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry
	_c3_escrow_id = registry.reserve_for_site(site, _c2_escrow)
	if _c3_escrow_id <= 0:
		return false
	receipt_id = _c2_contracts.seal_handoff(_c2_lease, _c2_escrow)
	phase = &"c3_escrow"
	var sealed: bool = receipt_id == _c2_lease and _c2_contracts.receipt_valid(receipt_id)
	if _c5p_staged_mode and not sealed:
		phase = &"c5p_staged_quarantine"
		c5p_staged_diagnostic = &"receipt_seal_failed"
	return sealed

func c3_begin_empty_return() -> bool:
	if _c5p_staged_mode:
		if _c5p_staged_action != &"" or phase != &"c3_escrow" or not _c5p_c3_identity(_c2_drone.get_ref() as PrototypeConstructionWorkerDrone):
			return false
		_c5p_staged_action = &"begin_return"
	var result: bool = _c3_begin_empty_return_impl()
	_c5p_staged_action = &""
	return result

func _c3_begin_empty_return_impl() -> bool:
	if _c5p_staged_mode and _c5p_staged_action != &"begin_return":
		return false
	if not _c3_owner() or phase != &"c3_escrow" or not _core():
		return false
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if not logistics.begin_specialized_logistics_return(_c2_contracts, receipt_id, _c2_escrow):
		return false
	phase = &"c3_return"
	return true

func cancel_c3(original_site: ConstructionSite, logistics: PrototypeConstructionWorkerDrone, original_lease: int) -> bool:
	if _c5p_staged_mode and (not _c5p_c3_identity(logistics) or _c5p_staged_action != &""):
		return false
	if not _c3_owner() or not _c3_configured or phase not in [&"c3_staged", &"c3_escrow", &"c3_return", &"c3_docked"] or not _core():
		return false
	if original_site != site or site.job != _c1_job or logistics != _c2_drone.get_ref() or original_lease != _c2_lease or logistics.cargo_amount() != 0:
		return false
	if not _c2_contracts.c3_logistics_lease_matches(_c2_lease, _c1_job, logistics, false):
		return false
	_c5p_staged_action = &"capture" if _c5p_staged_mode else &""
	_c3_ticket = _c3_audit.capture_site(site, _c3_staging, _c3_port)
	_c5p_staged_action = &""
	if _c3_ticket <= 0:
		return false
	return _c1_job.cancel()

func _c3_on_cancelled() -> void:
	if not _c3_owner() or _c3_ticket <= 0 or _c1_job.state != ConstructionJob.State.CANCELLED or phase not in [&"c3_staged", &"c3_escrow", &"c3_return", &"c3_docked"]:
		return
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if not _c2_contracts.c3_logistics_lease_matches(_c2_lease, _c1_job, logistics, false):
		return
	if _c2_contracts.revoke(_c2_lease):
		phase = &"c3_cancelled"

func c3_empty_return_authorized(logistics: PrototypeConstructionWorkerDrone) -> bool:
	return _c3_owner() and phase == &"c3_cancelled" and _c3_ticket > 0 and _c1_job.state == ConstructionJob.State.CANCELLED and logistics == _c2_drone.get_ref() and _c3_terminal_lease_matches(logistics)

func step_c3(delta: float) -> StringName:
	if _c5p_staged_mode:
		if _c5p_staged_action != &"" or phase not in [&"c3_return", &"c3_cancelled", &"c3_recovery"] or not _c5p_c3_identity(_c2_drone.get_ref() as PrototypeConstructionWorkerDrone):
			return &"rejected"
		_c5p_staged_action = &"tick"
	var result: StringName = _step_c3_impl(delta)
	_c5p_staged_action = &""
	return result

func _step_c3_impl(delta: float) -> StringName:
	if _c5p_staged_mode and _c5p_staged_action != &"tick":
		return &"rejected"
	if not _c3_owner() or not _c3_configured or not is_finite(delta) or delta <= 0.0 or delta > 0.1:
		return &"rejected"
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if phase == &"c3_return":
		if not _core() or not _c2_contracts.receipt_valid(receipt_id) or not logistics.advance_flight(delta):
			return &"rejected"
		if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
			if not logistics.finish_specialized_logistics_return(_c2_contracts, receipt_id, _c2_escrow):
				return &"rejected"
			phase = &"c3_docked"
		tick_count += 1
		return &"empty_return"
	if phase not in [&"c3_cancelled", &"c3_recovery"] or _c1_job.state != ConstructionJob.State.CANCELLED or not _c3_terminal_lease_matches(logistics):
		return &"rejected"
	if _c2_supplier.reservation_count() != 0 or _c1_returns.reservation_count() != 0:
		return &"rejected"
	_c2_coordinator.reconcile()
	if not (_scope().get_node("PriorityQueue") as BlueprintConstructionPriorityQueue).get_waiting_sites().is_empty():
		return &"rejected"
	tick_count += 1
	if phase == &"c3_recovery":
		var action: StringName = _c3_transport.tick(delta).get("action", &"blocked")
		if action == &"rearmed":
			phase = &"c3_complete"
		return action
	if not _c3_empty_started:
		if not logistics.begin_c3_cancelled_empty_return(self):
			return &"rejected"
		_c3_empty_started = true
	if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.RETURNING:
		return &"empty_return" if logistics.advance_flight(delta) else &"energy_wait"
	if logistics.get_flight_state() == PrototypeConstructionWorkerDrone.FlightState.DOCKED:
		if not _c5p_mode and logistics.battery_units() + 0.00001 < logistics.battery_capacity():
			return &"charged" if _c1_charging.advance_charging(delta) > 0.0 else &"dock_wait"
		var snapshot: Dictionary = _c3_audit.observe(_c3_ticket)
		if snapshot.get("status") == &"escrow_unsettled":
			if _c3_escrow_id <= 0 or not _c2_escrow.has_reservation(_c3_escrow_id) or not _live(buffer) or not _live(_c3_port) or not _live(_c3_staging) or _c3_staging.get_staged_inventory() != buffer or _c3_port.get_bound_staging() != _c3_staging or not (_scope().get_node("StagingRegistry") as BlueprintConstructionSiteStagingRegistry).has_locked_pair(_c3_staging, _c3_port):
				return &"source_quarantined"
			return &"escrow_settled" if _c2_escrow.recover_to(_c3_escrow_id) else &"escrow_wait"
		if snapshot.get("status") != &"ready_read_only" or _c2_escrow.held_count() != 0:
			return &"source_quarantined"
		if not logistics.release_docked_cargo_assignment(_c2_supplier, _c1_returns, _c2_coordinator, _c2_escrow, _c2_scheduler):
			return &"rejected"
		return &"ready_recovery"
	if logistics.get_flight_state() != PrototypeConstructionWorkerDrone.FlightState.IDLE:
		return &"rejected"
	if _c3_audit.observe(_c3_ticket).get("status") != &"ready_read_only":
		return &"source_quarantined"
	if not _c3_transport.begin(_c3_ticket):
		return &"destination_wait"
	phase = &"c3_recovery"
	return &"recovery_started"

# C4A transfers only the exact C3 docked delivery to the named builder
# controller. Capture the anchored custody ticket while B2 still owns tick.
func c4_transfer_to_builder(controller: SpecializedDroneBuilderE3d5c6fB3) -> bool:
	if _c5p_staged_mode:
		if not _c5p_handoff_mode or not _live(controller) or controller != _scope().get_node_or_null("B3BuilderController") or controller._c5p_handoff_action != &"transfer" or not controller.c4_admission_preflight(self) or _c5p_staged_action != &"":
			return false
		_c5p_staged_action = &"capture"
		_c3_ticket = _c3_audit.capture_site(site, _c3_staging, _c3_port)
		_c5p_staged_action = &""
		if _c3_ticket <= 0:
			return false
		if not controller._c5p_handoff_power_ready(self):
			phase = &"c5p_handoff_quarantine"
			controller._c5p_quarantine(&"power_after_capture")
			return false
		phase = &"c4_builder_owned"
		_scope().set_meta(TICK_OWNER, weakref(controller))
		return true
	if not _c3_owner() or not _c3_configured or phase != &"c3_docked" or not _core() or not _live(controller) or controller != _scope().get_node_or_null("B3BuilderController") or not controller.enable_c4a_blackout:
		return false
	if not _c2_contracts.receipt_valid(receipt_id) or _c3_ticket != 0 or not controller.c4_admission_preflight(self):
		return false
	_c3_ticket = _c3_audit.capture_site(site, _c3_staging, _c3_port)
	if _c3_ticket <= 0:
		return false
	phase = &"c4_builder_owned"
	_scope().set_meta(TICK_OWNER, weakref(controller))
	return true

var _c4b_returned_owner: WeakRef

func _c4b_retired_builder_matches(builder: PrototypeConstructionWorkerDrone) -> bool:
	if _c4b_returned_owner == null or not _live(builder):
		return false
	var controller := _c4b_returned_owner.get_ref() as SpecializedDroneBuilderE3d5c6fB3
	return _live(controller) and controller == _scope().get_node_or_null("B3BuilderController") and controller.c4b_retired_proof(self, builder, _c3_ticket)

func _c3_terminal_lease_matches(logistics: PrototypeConstructionWorkerDrone) -> bool:
	if _c4b_returned_owner == null:
		return _c2_contracts.c3_logistics_lease_matches(_c2_lease, _c1_job, logistics, true)
	var builder := _scope().get_node_or_null("ConstructionDrone") as PrototypeConstructionWorkerDrone
	return _c4b_retired_builder_matches(builder) and _c2_contracts.c4b_terminal_matches(_c2_lease, _c1_job, builder, logistics, _c2_escrow, _c3_escrow_id)

func c4b_accept_handback(controller: SpecializedDroneBuilderE3d5c6fB3) -> bool:
	if not enable_c3_staging_recovery or not _c3_configured or phase != &"c4_builder_owned" or _c4b_returned_owner != null or not _live(controller) or controller != _scope().get_node_or_null("B3BuilderController") or not controller.c4b_handback_authorized(self):
		return false
	var token := _scope().get_meta(TICK_OWNER) as WeakRef
	if token == null or token.get_ref() != controller or _c3_ticket <= 0 or _c1_job.state != ConstructionJob.State.CANCELLED:
		return false
	var builder := _scope().get_node("ConstructionDrone") as PrototypeConstructionWorkerDrone
	var logistics := _c2_drone.get_ref() as PrototypeConstructionWorkerDrone
	if not builder.c4b_is_retired() or not _c2_contracts.c4b_terminal_matches(_c2_lease, _c1_job, builder, logistics, _c2_escrow, _c3_escrow_id):
		return false
	if _c2_scheduler.get_active_count() != 0 or _c2_scheduler.has_drone_binding(builder) or _c2_scheduler.has_drone_binding(logistics):
		return false
	_c4b_returned_owner = weakref(controller)
	phase = &"c3_cancelled"
	_scope().set_meta(TICK_OWNER, weakref(self))
	return true
