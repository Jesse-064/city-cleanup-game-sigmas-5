extends Node
class_name PlayerUpgradeManager

# Alle upgrades + hun huidige level
var upgrades: Dictionary = {}

# Optioneel: max levels per upgrade
var max_levels := {
	"movement_speed": 5,
	"movement_jump": 3,
	"movement_air_control": 3,

	"weapon_shooter": 5,
	"weapon_sniper": 5,
	"weapon_hammer": 5,
}

# Voeg een upgrade toe
func add_upgrade(upgrade_id: String, amount: int = 1) -> void:
	var current_level = upgrades.get(upgrade_id, 0)
	var max_level = max_levels.get(upgrade_id, -1)

	if max_level != -1:
		current_level = min(current_level + amount, max_level)
	else:
		current_level += amount

	upgrades[upgrade_id] = current_level

	print("Upgrade gekregen:", upgrade_id, "Level:", current_level)


# Haal het level van een upgrade op
func get_upgrade_level(upgrade_id: String) -> int:
	return upgrades.get(upgrade_id, 0)


# Check of speler een upgrade heeft
func has_upgrade(upgrade_id: String) -> bool:
	return upgrades.has(upgrade_id)


# Reset upgrades (bijv. bij nieuwe run)
func reset_upgrades() -> void:
	upgrades.clear()
