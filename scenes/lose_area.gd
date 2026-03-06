extends Area2D

@export var sceneName: String = 'LoseScreen'


func _on_body_entered(body: Node2D) -> void:
	if body.get_name() == "Player":
		body.queue_free()
		get_tree().call_deferred("change_scene_to_file", str("res://scenes/" + sceneName + ".tscn"))
