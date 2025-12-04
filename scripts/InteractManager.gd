extends CSGBox3D
class_name UpgradeObject

@export var upgrade_id: String = "movement_speed"
@export var cost: int = 50

func interact(player: Node) -> void:
	var currency_manager = player.get_node_or_null("CurrencyManager")
	var upgrade_manager = player.get_node_or_null("PlayerUpgradeManager")

	if currency_manager == null or upgrade_manager == null:
		return

	if currency_manager.spend_currency(cost):
		upgrade_manager.add_upgrade(upgrade_id)
		queue_free()
