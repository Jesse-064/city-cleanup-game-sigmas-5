extends Node3D

func _ready():
	MapGenerator.fill_points_with_random_scenes([
		$point_1,
		$point_2,
		$point_3,
		$point_4
	])
