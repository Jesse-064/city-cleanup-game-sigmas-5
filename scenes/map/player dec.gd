extends Area3D

@export var wall: Node3D
@export var point_1: Node3D
@export var point_2: Node3D
@export var point_3: Node3D
@export var point_4: Node3D
@export var wait_before_generator: float = 0.5   # wait before MapGenerator
@export var wall_minimum_on_time: float = 2.0    # wall stays ON before turning off
@export var wall_reopen_delay: float = 10.0      # wall reopens 10s after player leaves

var points: Array = []
var reopen_timer: Timer
var player_inside := false


func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

	points = [point_1, point_2, point_3, point_4]

	# Timer for wall reopening after player leaves
	reopen_timer = Timer.new()
	reopen_timer.wait_time = wall_reopen_delay
	reopen_timer.one_shot = true
	reopen_timer.timeout.connect(_on_wall_timer_timeout)
	add_child(reopen_timer)


func _on_body_entered(body):
	if body.is_in_group("player"):
		player_inside = true
		call_deferred("_delayed_wall_sequence")


func _on_body_exited(body):
	if body.is_in_group("player"):
		player_inside = false
		# Start 10-second timer to reopen wall
		if not reopen_timer.is_stopped():
			reopen_timer.stop()
		reopen_timer.start()


func _delayed_wall_sequence() -> void:
	# Wait before calling MapGenerator
	var pre_timer = Timer.new()
	pre_timer.wait_time = wait_before_generator
	pre_timer.one_shot = true
	add_child(pre_timer)
	pre_timer.start()
	await pre_timer.timeout
	enable_wall()
	
	var pre_timer2 = Timer.new()
	pre_timer2.wait_time = wait_before_generator
	pre_timer2.one_shot = true
	add_child(pre_timer2)
	pre_timer2.start()
	await pre_timer2.timeout

	# Run MapGenerator
	run_map_generator()

	# Ensure wall stays ON for minimum time
	var min_on_timer = Timer.new()
	min_on_timer.wait_time = wall_minimum_on_time
	min_on_timer.one_shot = true
	add_child(min_on_timer)
	min_on_timer.start()
	await min_on_timer.timeout

	# Now disable wall
	disable_wall()


func run_map_generator() -> void:
	print("Running MapGenerator...")
	MapGenerator.fill_points_with_random_scenes(points)
	print("MapGenerator finished!")


func enable_wall():
	var collision_shape = wall.get_node_or_null("CollisionShape3D")
	var mesh = wall.get_node_or_null("MeshInstance3D")

	if collision_shape:
		collision_shape.call_deferred("set_disabled", false)
	if mesh:
		mesh.visible = true

	print("WALL ENABLED — player cannot pass.")


func disable_wall():
	var collision_shape = wall.get_node_or_null("CollisionShape3D")
	var mesh = wall.get_node_or_null("MeshInstance3D")

	if collision_shape:
		collision_shape.call_deferred("set_disabled", true)
	if mesh:
		mesh.visible = false

	print("WALL DISABLED — player can pass.")


func _on_wall_timer_timeout():
	# Re-enable wall 10 seconds after player leaves
	if not player_inside:
		enable_wall()
