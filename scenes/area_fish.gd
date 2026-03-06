extends Area2D

@export var sceneName = "LoseScreen"

func _on_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		print(body.name)
		get_tree().change_scene_to_file(str("res://scenes/" + sceneName + ".tscn"))
