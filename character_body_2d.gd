extends CharacterBody2D

@onready var mainmenu: TextureRect = $"../main menu/TextureRect"
@onready var animation_sprite = $Sprite2D
const SPEED = 160.0
var is_character_moving = false
@onready var MainMenu: TextureRect = $"../main menu/TextureRect"

func _physics_process(_delta):
	var input = Vector2.ZERO
	
	input.x = Input.get_axis("ui_left", "ui_right")
	input.y = Input.get_axis("ui_up", "ui_down")
	
	if input != Vector2.ZERO:
		is_character_moving = true
		velocity = input.normalized() * SPEED
		
		# Play animation based on direction
		if input.x < 0:
			animation_sprite.animation = "left"
		elif input.x > 0:
			animation_sprite.animation = "right"
		elif input.y < 0:
			animation_sprite.animation = "forward"  # Up
		elif input.y > 0:
			animation_sprite.animation = "down"
	else:
		is_character_moving = false
		velocity = Vector2.ZERO
		animation_sprite.animation = "idle"
	
	move_and_slide()

func _process(delta):
	if $"../main menu".visible == true:
		position = Vector2(0, 0)
		
		
