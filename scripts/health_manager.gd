extends Node
class_name HealthSystem

@export var max_health: int = 100
var health: int

func _ready():
	health = max_health

func hurt(value: int):
	health -= value
	if health < 0:
		health = 0
	print_debug("Health:", health)

func heal(value: int):
	health += value
	if health > max_health:
		health = max_health
	print_debug("Health:", health)

func is_dead() -> bool:
	return health <= 0
