extends PointLight2D

func _ready():
	hide()

func _process(delta):
	if $"../../main menu".visible == false:
		show()

func _physics_process(_delta):
	pass
