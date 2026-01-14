extends Button

func _ready():
	hide()

func _procces(delta):
	pressed.connect(_on_pressed)

func _on_pressed():
	$"../..".visible = false
	print("hello")
