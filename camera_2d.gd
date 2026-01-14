extends Camera2D

@onready var mainmenu: TextureRect = $"../../../main menu/TextureRect"


func _process(_delta):
	if mainmenu.visible == true:
		position = Vector2(0, 0)
