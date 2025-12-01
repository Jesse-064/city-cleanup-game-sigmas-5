extends CharacterBody3D

@onready var rng = RandomNumberGenerator.new()
@onready var multiplier: float = 20.0
@onready var spread = 0.1


func _process(delta: float) -> void:
	process_movement(delta)
	if multiplier <=0:
		queue_free()

func process_movement(delta):
	var direction = -global_transform.basis.z
	velocity = direction*multiplier
	velocity.y -= 100 * delta
	multiplier -= 0.1
	move_and_slide()
