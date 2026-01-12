extends PointLight2D

@onready var character = $".."

func _physics_process(_delta):
	var direction := Input.get_axis("ui_left", "ui_right")
	
	if character.is_character_moving:
		rotate(direction * 0.1)  # Added multiplier to slow rotation
