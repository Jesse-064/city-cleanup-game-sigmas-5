extends CharacterBody3D

@onready var nav_agent = $NavigationAgent3D
@export var delay: float = 3.0

var player: CharacterBody3D = null
var player_inside: bool = false
var HealthManager: Node = null
var SPEED = 3.0

func _ready() -> void:
	var players = get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		player = players[0]
	else:
		push_warning("Geen speler gevonden in groep 'player'!")

func _physics_process(_delta):
	if player and is_instance_valid(player):
		update_target_location(player)
		var current_location = global_transform.origin
		var next_location = nav_agent.get_next_path_position()
		var new_velocity = (next_location - current_location).normalized() * SPEED
	
		velocity = new_velocity
		print(current_location, next_location)
		move_and_slide()

func update_target_location(target_node: Node3D):
	if target_node and is_instance_valid(target_node):
		nav_agent.set_target_position(target_node.global_transform.origin)

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		HealthManager = body.get_node_or_null("HealthManager")
		player_inside = true
		_start_damage_loop()

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		player_inside = false

func _start_damage_loop() -> void:
	while player_inside:
		if HealthManager:
			HealthManager.hurt(30)
		await get_tree().create_timer(delay).timeout
