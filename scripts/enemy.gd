extends CharacterBody3D

@export var enemy_type: String = "plastic"
@export var speed: float = 3.0
@export var damage: int = 20
@export var attack_delay: float = 1.0
@export var melee_range: float = 1.5
@export var ranged_min_range: float = 5.0
@export var ranged_max_range: float = 10.0

@onready var head: Node3D = $Head
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var bullet_scene: PackedScene = preload("res://scenes/objects/enemy_bullet.tscn")
@onready var Healthmanager: Node = $HealthManager
@onready var trashbag_plastic: PackedScene = preload("res://scenes/objects/trashbag-plastic.tscn")
@onready var trashbag_papier: PackedScene = preload("res://scenes/objects/trashbag-papier.tscn")
@onready var trashbag_rest: PackedScene = preload("res://scenes/objects/trashbag-rest.tscn")

var player: CharacterBody3D = null
var HealthManager: Node = null
var player_inside: bool = false
var attack_cooldown: float = 0.0
var state: String = "searching"


func log_status(msg: String):
	print("[Enemy Log]: ", msg)


func _ready():
	# Random enemy type kiezen
	var types = ["plastic", "papier", "rest"]
	enemy_type = types[randi() % types.size()]
	print("Random enemy type gekozen:", enemy_type)

	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		player = players[0]
		HealthManager = player.get_node_or_null("HealthSystem")
	else:
		push_warning("Geen speler gevonden in groep 'player'!")


func _physics_process(delta):
	if Healthmanager.is_dead():
		spawn_trashbag()
		queue_free()
		return

	if not player or not is_instance_valid(player) or state == "dead":
		return

	attack_cooldown = max(0, attack_cooldown - delta)

	var distance_to_player = global_transform.origin.distance_to(player.global_transform.origin)

	if HealthManager and HealthManager.get_health() <= 0:
		state = "dead"
		log_status("Player dead, enemy stops")
		return

	# Ranged
	if enemy_type == "papier" and distance_to_player >= ranged_min_range and distance_to_player <= ranged_max_range:
		state = "attacking"
		_shoot_at_player()

	# Melee only moves toward player; damage is handled by Area3D
	elif distance_to_player <= melee_range:
		state = "attacking"

	else:
		state = "searching"
		_move_towards_player(delta)


@warning_ignore("unused_parameter")
func spawn_trashbag():
	var bag_scene: PackedScene

	match enemy_type:
		"plastic":
			bag_scene = trashbag_plastic
		"papier":
			bag_scene = trashbag_papier
		"rest":
			bag_scene = trashbag_rest
		_:
			push_warning("Onbekende enemy_type: %s" % enemy_type)
			return

	var trashbag = bag_scene.instantiate()
	get_parent().add_child(trashbag)

	var new_transform = global_transform
	new_transform.origin.y += 0.5
	trashbag.global_transform = new_transform


func _move_towards_player(delta):
	if not player:
		return
	nav_agent.set_target_position(player.global_transform.origin)
	var next_pos = nav_agent.get_next_path_position()
	var dir = (next_pos - global_transform.origin)
	if dir.length() > 0.1:
		velocity = dir.normalized() * speed
		move_and_slide()


# ------------------------------
# AREA-BASED MELEE DAMAGE SYSTEM
# ------------------------------

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_inside = true
		_start_damage_loop()


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_inside = false


func _start_damage_loop() -> void:
	while player_inside:
		if HealthManager:
			HealthManager.hurt(damage)
			log_status("Melee hit via Area! Damage: %d" % damage)
		await get_tree().create_timer(attack_delay).timeout


# ------------------------------
# Ranged Attack
# ------------------------------

func _shoot_at_player():
	if attack_cooldown > 0:
		return
	attack_cooldown = attack_delay

	head.look_at(player.global_position + Vector3(0,2,0),Vector3.UP) 

	var new_bullet = bullet_scene.instantiate()
	new_bullet.global_transform = head.global_transform

	get_tree().current_scene.add_child(new_bullet)
	log_status("Ranged attack fired!")
