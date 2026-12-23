extends RefCounted

const LOAD := 2
const QUANTUM := 1.0
var order: Array[int] = []
var service := {}

# IDs arrive in completion order. Unserved contenders keep their place
# and partial service through preemption or a total outage.
func allocate(ready: Array[int], units: int, delta: float) -> Array[int]:
	for id in order.duplicate():
		if id not in ready:
			order.erase(id)
			service.erase(id)
	for id in ready:
		if not service.has(id):
			order.append(id)
			service[id] = 0.0
	var winners: Array[int] = []
	for id in order:
		if units < LOAD:
			break
		winners.append(id)
		units -= LOAD
	if winners.size() == order.size():
		for id in winners:
			service[id] = 0.0
	else:
		for id in winners:
			service[id] += delta
			if service[id] + 1e-9 >= QUANTUM:
				service[id] = 0.0
				order.erase(id)
				order.append(id)
	return winners
