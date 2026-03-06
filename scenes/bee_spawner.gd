extends Node2D

@export var bees: Array[PackedScene]
@onready var marker: Marker2D = $Marker2D

func _on_timer_timeout() -> void:
	print("timer triggered, bees count: ", bees.size())
	if bees.is_empty():
		print("ARRAY KOSONG!")
		return
	var random_bees: PackedScene = bees.pick_random()
	var random_bees_instance: Node = random_bees.instantiate()
	add_child(random_bees_instance)
	random_bees_instance.global_position = marker.global_position
	random_bees_instance.position.y = randf_range(150, 600)
	print("bee spawned at: ", random_bees_instance.position)
