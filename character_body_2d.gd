extends CharacterBody2D

const SPEED = 160.0
var is_character_moving = false

func _physics_process(_delta):
	var input = Vector2.ZERO
	
	input.x = Input.get_axis("ui_left", "ui_right")
	input.y = Input.get_axis("ui_up", "ui_down")
	
	if input != Vector2.ZERO:
		is_character_moving = true
		velocity = input.normalized() * SPEED
	else:
		is_character_moving = false
		velocity = Vector2.ZERO
	
	move_and_slide()
