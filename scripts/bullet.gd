extends CharacterBody3D

@onready var InitialImpulse: float = 20.0
@onready var lifespan: float = 1.0
@onready var drag: float = 1
@onready var damage: float = 25

var local_velocity : Vector3

func _ready() -> void:
	local_velocity += Vector3(0,0,-InitialImpulse)

func _process(delta: float) -> void:
	process_movement(delta)
	if lifespan <= 0.0:
		queue_free()
	lifespan -= delta

func process_movement(delta):
	velocity = transform.basis * local_velocity
	rotate_object_local(Vector3(-1,0,0),drag*delta)
	move_and_slide()

func _on_area_3d_body_entered(body: Node3D) -> void:
	print(body)
	var HealthManager = body.get_node_or_null("HealthManager")
	if HealthManager:
		HealthManager.hurt(damage)
		print(HealthManager.health)
	queue_free()
