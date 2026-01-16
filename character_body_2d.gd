extends CharacterBody2D

@onready var mainmenu: TextureRect = $"../main menu/TextureRect"
@onready var animation_sprite = $Sprite2D
var SPEED = 160.0
var is_character_moving = false
@onready var MainMenu: TextureRect = $"../main menu/TextureRect"
var sprint_left = 100
var max_sprint = 100
var is_sprinting = false

func _physics_process(_delta):
	sprinting(_delta)
	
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
	
		
func sprinting(delta):
	# Start sprinting
	if Input.is_action_pressed("sprint") and sprint_left > 0:
		SPEED = 200.0
		is_sprinting = true
		sprint_left -= 50 * delta  # Drains over time, not instantly
	else:
		SPEED = 160.0
		is_sprinting = false
	
	# Recharge when not sprinting
	if not is_sprinting and sprint_left < max_sprint:
		sprint_left += 25 * delta  # Recharges slowly
	
	
