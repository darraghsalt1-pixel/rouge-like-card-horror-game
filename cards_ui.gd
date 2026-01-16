extends Control

@onready var mainMenu: Control = $"../../main menu"


# Called when the node enters the scene tree for the first time.
func _ready():
	hide()




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if mainMenu.visible == false:
		if Input.is_action_just_pressed("cards"):
			visible = !visible  # Toggles between true/false
