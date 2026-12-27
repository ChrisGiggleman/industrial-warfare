extends ItemPortComponent

const AMMO := preload("res://data/items/prototype_ammunition.tres")

func can_accept_item(item: ItemDefinition, amount: int = 1) -> bool:
	var health := get_parent().get_node_or_null("BuildingHealthComponent") as BuildingHealthComponent
	return item == AMMO and not get_parent().is_queued_for_deletion() and is_instance_valid(health) and health.is_intact() and super.can_accept_item(item, amount)
