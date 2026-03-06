extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Player/Camera2D.enabled = false
	Gamemanager.bees_killed_updated.connect(_on_bees_killed_updated)

func _on_bees_killed_updated(value: int) -> void:
	$bees_killed.text = str(value)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == 'Player':
		get_tree().change_scene_to_file("res://scenes/LoseScreen.tscn")
