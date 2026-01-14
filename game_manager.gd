extends Node



const character_name = "liam wilson"
const MAX_HEALTH = 100
var nightmares_completed = 0
var sanity = 100 # as it lowers the light gets dimmer

var player = null
var sprite = null

func _ready():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if sanity == 95:
		print("sanity getting lower")
