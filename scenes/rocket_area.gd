extends Area2D

@export var sceneName: String = "Level 1"

func (body):
	if body.get_name() == "Player":
		get_tree().change_scene_to_file(str("res://scenes/" + sceneName + ".tscn"))


func _on_rocket_area_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
