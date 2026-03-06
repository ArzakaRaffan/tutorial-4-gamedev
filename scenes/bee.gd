extends CharacterBody2D
@export var speed: int = 350
var gravity: float = 800
var is_falling: bool = false

func _physics_process(delta: float) -> void:
	if is_falling:
		velocity.y += gravity * delta
		move_and_slide()
	else:
		position.x -= delta * speed

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		is_falling = true
		die()
		velocity.x = -speed
		velocity.y = 100
		await get_tree().create_timer(1.5).timeout  
		queue_free()

func die():
	Gamemanager.add_kill()
	queue_free()
