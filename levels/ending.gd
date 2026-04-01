extends Control
@onready var endingscore: int
var calcending: bool = false
var numberofphases = 5
var numberoflevels= 4
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if calcending == false:
		if numberofphases != 0:
			if numberoflevels !=0:
				endingscore = endingscore + Settingsofsettings.ranksonlevel[numberofphases][numberoflevels]
				numberoflevels = numberoflevels - 1
			else:
					numberofphases = numberofphases - 1
					numberoflevels = 4
		else:
			print(endingscore)
			$time.text = str(endingscore)
			calcending = true
			
		


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/control.scn")
