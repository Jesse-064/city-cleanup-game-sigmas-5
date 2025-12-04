extends Area3D

@export var wall: Node3D   # Sleep je muur-node hierheen in de editor

var enemies_in_area: Array = []

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body):
	if body.is_in_group("enemy"):
		enemies_in_area.append(body)

func _on_body_exited(body):
	if body.is_in_group("enemy"):
		enemies_in_area.erase(body)

		if enemies_in_area.size() == 0:
			disable_wall_collision()

func disable_wall_collision():
	# Vind CollisionShape3D binnen de muur
	var collision_shape = wall.get_node_or_null("CollisionShape3D")
	var mesh = wall.get_node_or_null("MeshInstance3D")
	if collision_shape:
		collision_shape.disabled = true
		print("Muur collision is uit — player kan er nu doorheen!")
	if mesh:
		mesh.visible = false
		print("Mesh is uit -- player kan nu er doorheen!")
