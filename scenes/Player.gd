extends CharacterBody2D

@export var speed: int = 400
@export var gravity: int = 800
@export var jump_speed: int = -500
var jump_num: int = 2
var original_parent: Node
var in_platform_area: bool = false

func get_input():
	velocity.x = 0
	
	if is_on_floor():
		jump_num = 2
	
	if Input.is_action_just_pressed("jump") and jump_num > 0:
		velocity.y = jump_speed
		jump_num -= 1

	if Input.is_action_pressed("right"):
		velocity.x += speed
	if Input.is_action_pressed("left"):
		velocity.x -= speed
	

func _physics_process(delta):
	velocity.y += delta * gravity
	get_input()
	move_and_slide()

func _process(_delta):
	if not is_on_floor():
		$Animator.play("Jump")
	elif velocity.x != 0:
		$Animator.play("Walk")
	else:
		$Animator.play("Idle")

	if velocity.x != 0:
		$Sprite2D.flip_h = velocity.x < 0


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "platform_area":
		in_platform_area = true
		original_parent = get_parent()
		var platform = area.get_parent()
		global_position
		var gpos = global_position
		original_parent.remove_child(self)
		platform.add_child(self)
		global_position = gpos

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.name == "platform_area":
		in_platform_area = false
		var gpos = global_position
		get_parent().remove_child(self)
		original_parent.add_child(self)
		global_position = gpos
