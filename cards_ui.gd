extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	hide()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("cards"):
		show()
	if Input.is_action_just_released("cards"):
		hide()
