extends Node

var child_scenes := [
	preload("res://scenes/map/map_parts/part_1.tscn"),
	preload("res://scenes/map/map_parts/part_2.tscn"),
	preload("res://scenes/map/map_parts/part_3.tscn"),
	preload("res://scenes/map/map_parts/part_4.tscn"),
	preload("res://scenes/map/map_parts/part_5.tscn"),
	preload("res://scenes/map/map_parts/part_1.tscn"),
	preload("res://scenes/map/map_parts/part_2.tscn"),
	preload("res://scenes/map/map_parts/part_3.tscn"),
	preload("res://scenes/map/map_parts/part_4.tscn"),
	preload("res://scenes/map/map_parts/part_5.tscn")
]

func fill_points_with_random_scenes(points: Array):
	# Maak een kopie en shuffle die
	var scenes_copy := child_scenes.duplicate()
	scenes_copy.shuffle()

	# Neem zoveel unieke scenes als er punten zijn
	var selected := scenes_copy.slice(0, points.size())

	for i in range(points.size()):
		var p = points[i]
		

		# verwijder oude
		for child in p.get_children():
			child.queue_free()

		# spawn unieke scene
		var inst = selected[i].instantiate()
		p.add_child(inst)

		# Zet de instance perfect op het punt
		inst.transform = Transform3D.IDENTITY
