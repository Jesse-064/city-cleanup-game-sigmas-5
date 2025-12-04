extends CharacterBody3D

# --- Enemy properties ---
@export var enemy_type: String = "plastic" # "plastic", "papier", "rest"
@export var speed: float = 3.0
@export var damage: int = 20
@export var attack_delay: float = 1.0
@export var melee_range: float = 1.5
@export var ranged_min_range: float = 5.0
@export var ranged_max_range: float = 10.0

# --- Components ---
@onready var head: Node3D = $Head
@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
@onready var bullet_scene: PackedScene = preload("res://scenes/objects/enemy_bullet.tscn")
@onready var Healthmanager: Node = $HealthManager

# --- Internal ---
var player: CharacterBody3D = null
var HealthManager: Node = null
var player_inside: bool = false
var attack_cooldown: float = 0.0
var state: String = "searching"

# --- Logging ---
func log_status(msg: String):
	print("[Enemy Log]: ", msg)

# --- Ready ---
func _ready():
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		player = players[0]
		HealthManager = player.get_node_or_null("HealthSystem")
	else:
		push_warning("Geen speler gevonden in groep 'player'!")

# --- Physics process ---
func _physics_process(delta):
	if Healthmanager.is_dead(): queue_free()
	if not player or not is_instance_valid(player) or state == "dead":
		return

	# Update cooldown
	attack_cooldown -= delta
	if attack_cooldown < 0:
		attack_cooldown = 0

	var distance_to_player = global_transform.origin.distance_to(player.global_transform.origin)

	# Update state
	if HealthManager and HealthManager.get_health() <= 0:
		state = "dead"
		log_status("Player dead, enemy stops")
		return

	if enemy_type == "papier" and distance_to_player >= ranged_min_range and distance_to_player <= ranged_max_range:
		state = "attacking"
		_shoot_at_player()
	elif distance_to_player <= melee_range:
		state = "attacking"
		_melee_attack()
	else:
		state = "searching"
		_move_towards_player(delta)

# --- Movement ---
@warning_ignore("unused_parameter")
func _move_towards_player(delta):
	if not player:
		return
	nav_agent.set_target_position(player.global_transform.origin)
	var next_pos = nav_agent.get_next_path_position()
	var dir = (next_pos - global_transform.origin)
	if dir.length() > 0.1:
		velocity = dir.normalized() * speed
		move_and_slide()

# --- Melee attack ---
func _melee_attack():
	if attack_cooldown > 0:
		return
	attack_cooldown = attack_delay
	if HealthManager:
		HealthManager.hurt(damage)
		log_status("Melee attack! Damage: %d" % damage)

# --- Ranged attack using player shooting logic ---
func _shoot_at_player():
	if attack_cooldown > 0:
		return
	attack_cooldown = attack_delay

	head.look_at(player.global_position + Vector3(0,2,0),Vector3.UP) 
	print(head.global_rotation)
	var new_bullet = bullet_scene.instantiate()
	new_bullet.global_transform = head.global_transform


	get_tree().current_scene.add_child(new_bullet)
	log_status("Ranged attack fired!")
