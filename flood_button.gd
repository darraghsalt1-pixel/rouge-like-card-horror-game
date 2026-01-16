extends Button

func _ready():
	hide()

func _on_pressed():
	$"../..".hide()
	print("hello")
