extends Node

var child_scenes := [
	preload("res://scenes/map/map_parts/part_1.tscn"),
	preload("res://scenes/map/map_parts/part_2.tscn"),
	preload("res://scenes/map/map_parts/part_3.tscn"),
	preload("res://scenes/map/map_parts/part_4.tscn"),
	preload("res://scenes/map/map_parts/part_5.tscn")
]

func fill_points_with_random_scenes(points: Array):
	for p in points:
		for child in p.get_children():
			child.queue_free()

		var inst = child_scenes.pick_random().instantiate()
		p.add_child(inst)
		inst.transform = Transform3D.IDENTITY  # resets rotation, position & scale

